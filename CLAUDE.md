# DesktopDuck — Agent Guidelines

## After every code change, verify the build

Run a Swift parse/type-check before committing. This catches crashes and type errors without needing a GUI:

```bash
swiftc -parse *.swift
```

If `swiftc` is available with SDK support, also run a full type-check:

```bash
swiftc -typecheck *.swift -framework Cocoa -target arm64-apple-macosx13.0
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

## Code style

- No comments unless the reason is non-obvious
- Follow the naming conventions already in the file
- New features go in a new `AppDelegate+FeatureName.swift` extension file, with the enum in `Enums.swift`
