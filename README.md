# 🦆 DesktopDuck

A whimsical little duck that lives on your Mac desktop — waddling around, sharing motivational quotes, and occasionally getting abducted by a UFO.

## What is DesktopDuck?

DesktopDuck is a free, open-source macOS app that places an animated duck directly on your desktop. The duck wanders around your screen on its own, bouncing off the edges, changing hats, and popping up encouraging messages when you click it. Every few minutes it surprises you with a funny sketch.

It's part productivity nudge, part digital companion, and part absurdist comedy show.

![DesktopDuck waddling on the desktop](https://raw.githubusercontent.com/ben2299/DesktopDuck/ci-screenshots/47823271087-Helpers-screenshot.png)

## What can the duck do?

### Always-on behaviour

- **Wanders your desktop** — the duck bounces around your screen continuously, changing direction at random
- **Wears different hats** — cowboy hat, top hat, santa hat, fez, beanie, and more; it rotates every 10 minutes
- **Shares motivational tips** — click the duck and it quacks an encouraging message at you
- **Throws a paper ball at you** — if you haven't moved your mouse in 10 minutes, the duck tries to wake you up
- **Complains when dragged** — pick the duck up and it will loudly object

### Sketches (mini-animations)

The duck performs these sketches automatically every 7 minutes (70% chance each interval). You can also trigger any of them manually from the menu bar icon.

| Sketch | What happens |
|---|---|
| **UFO Abduction** | A UFO descends, locks on with a tractor beam, and whisks the duck away. It returns later, limping. |
| **Shield Throw** | The duck winds up and hurls a Captain America–style shield directly at your screen. |
| **Lemonade Stand** | The duck waddles up to a lemonade stand and asks if they have any grapes. They do not. |
| **Leaf Pile Jump** | The duck spots an autumn leaf pile and leaps in with a joyful *Wheeeeeee!* |
| **Muddy Footprint Trail** | The duck leaves a trail of muddy footprints across your desktop as it walks. |
| **Romance** | A female duck walks in; your duck shows off and tries a pickup line. It goes either very well or very badly. |
| **Lightsaber Duel** | Darth Vader strolls in with a red lightsaber. The duck ignites a blue one and duels back. |
| **Master Yoda** | Yoda visits, force-grabs the duck, and flings it off-screen. The duck returns exhausted. |
| **Laptop Typing** | The duck produces a tiny laptop and silently types on it for about two minutes. |
| **Snow Duck** | A snow hut slides in beside the duck, buries it in an avalanche, and the duck pops back up as a snowman. |
| **Snowball Chase** | A giant snowball rolls in and chases the duck off-screen. The duck returns covered in snow. |
| **Play in Autumn Leaves** | A big fluffy mound of autumn leaves appears on the desktop. The duck spots it, sprints over, and dives in headfirst — completely vanishing beneath the pile, then popping out for one more look. |

### Duck colours

You can change the duck's colour from the menu bar icon: yellow (default), blue, green, red, white, or black.

## Installation

DesktopDuck is a macOS app built in Swift. To run it you need:

- **macOS 13 (Ventura) or later**
- **Xcode** (free from the Mac App Store) — needed to build from source

Steps:
1. Clone or download this repository
2. Open a Terminal in the project folder
3. Run `swift build` or open the folder in Xcode and press **Run**
4. The duck will appear on your desktop

> There is no pre-built download yet — you build it from source.

## Contributing

Contributions are very welcome, and you don't need to be a confident programmer to get involved. Here's how:

### Have a new sketch idea?

Open an issue on GitHub or reach out directly to **[@ben2299](https://github.com/ben2299)** — they love hearing new ideas for things the duck could do. No coding experience required; a plain-English description of a funny scenario is plenty.

### Want to code a new sketch?

1. Read `CLAUDE.md` in this repo — it describes the exact pattern every sketch follows
2. Look at two or three existing files in `Sketches/` to get a feel for the style
3. Keep the duck whimsical, funny, and endearing
4. Open a pull request; every new sketch needs a short description in this README under the **Sketches** table above

### Other ways to help

- Report bugs or weird behaviour as a GitHub issue
- Suggest new hat styles, duck colours, or motivational quotes
- Improve this README or the in-code documentation

### Ground rules

- All drawing is done with code (no image files)
- Sketches should work on both light and dark desktop wallpapers
- One sketch per pull request keeps reviews quick and easy

---

Made with 🦆 by [@ben2299](https://github.com/ben2299) and [@olalala3](https://github.com/olalala3). Questions or ideas? Open an issue or reach out directly on GitHub.
