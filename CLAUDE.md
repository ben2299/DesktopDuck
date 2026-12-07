# DesktopDuck — Agent Guidelines

## After every code change, verify the build

Run a Swift parse/type-check before committing. This catches crashes and type errors without needing a GUI:

```bash
swiftc -parse main.swift Enums.swift AppDelegate.swift Views/*.swift Sketches/*.swift
```

If `swiftc` is available with SDK support, also run a full type-check:

```bash
swiftc -typecheck main.swift Enums.swift AppDelegate.swift Views/*.swift Sketches/*.swift -framework Cocoa -target arm64-apple-macosx13.0
```

**Do not push or open a PR if either command reports errors or warnings about force-unwrapped optionals.**

## Codebase patterns — follow these exactly

Every feature follows this structure:

1. **Enum** near the top of the file with phase cases (e.g. `enum LightsaberPhase`)
2. **NSView subclass** that draws the animation using `NSBezierPath` and `NSColor`
3. **State property** in `AppDelegate` to track the current phase
4. **Timer or event handler** in `AppDelegate` that advances phases
5. **Menu item** to trigger it (under Sketches submenu for user-triggered animations)

Study at least two existing features before writing a new one.

## Common crash to avoid

`AppDelegate.setupStatusItem()` runs **before** `duckView` is initialised. Any menu-building code that reads from `duckView` must use a nil-safe access:

```swift
// WRONG — crashes on launch
if colour == duckView.duckColour { ... }

// CORRECT
if colour == (duckView?.duckColour ?? .yellow) { ... }
```

## Drawing rules

- All drawing is procedural — `NSBezierPath` and `NSColor` only, no image assets
- Use `NSColor(calibratedRed:green:blue:alpha:)`, not `NSColor(red:green:blue:alpha:)`
- Colours must look good on both light and dark desktop wallpapers
- Keep the duck whimsical, funny, and endearing

## File structure

- `main.swift`, `Enums.swift`, `AppDelegate.swift` — stay at the repo root
- `Views/` — NSView subclasses that draw animations (e.g. `DuckView.swift`, `UfoOverlayView.swift`)
- `Sketches/` — `AppDelegate` extension files, one per feature (e.g. `AppDelegate+UFO.swift`)

## Code style

- No comments unless the reason is non-obvious
- Follow the naming conventions already in the file
- New features: add the view subclass to `Views/`, the `AppDelegate` extension to `Sketches/`, and the enum to `Enums.swift`

## Registering a new sketch — two places, both required

Every new sketch **must** be added in **two places** inside `Sketches/AppDelegate+Helpers.swift`:

### 1. `runDemoSketch(named:)` — required for CI previews

The CI detects changed `Sketches/AppDelegate+*.swift` files, extracts the name (e.g. `AppDelegate+MySketch.swift` → `"mysketch"`), and calls `runDemoSketch(named: "mysketch")` to capture the preview video. If the case is missing the app boots but no animation plays and the video will just show the idle duck.

```swift
case "mysketch": startMySketch()
```

The case string must be the filename suffix lowercased exactly (e.g. `AppDelegate+RainDance.swift` → `"raindance"`).

### 2. `allSketches` array in `startScheduledSketch()` — required for the random sequence

This is the list the app draws from every 7 minutes (70% chance). **If a sketch is not in this array it will never appear automatically** — it will only run when triggered manually from the menu.

```swift
let allSketches = ["romance", "lightsaber", ..., "mysketch"]
```

Add the same lowercased name string here as you used in `runDemoSketch`.

## Updating the README — required for every new sketch

When you add a new sketch, **update `README.md`** in the same PR:

1. Add a row to the **Sketches** table in `README.md` with the sketch name and a one-line description of what happens
2. Keep the description brief, funny, and written for a non-technical reader
3. The table lives under `## What can the duck do?` → `### Sketches (mini-animations)`
