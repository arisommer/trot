<p align="center">
  <img src="docs/icon.png" width="96" height="96" alt="">
</p>

<h1 align="center">Trot</h1>

<p align="center"><strong>Your Mac's power, running in the menu bar.</strong></p>

<p align="center"><a href="https://trotbar.vercel.app">trotbar.vercel.app</a></p>

<p align="center">
  <a href="https://github.com/arisommer/trot/releases/latest"><img src="https://img.shields.io/github/v/release/arisommer/trot?label=release&color=CC7A5C" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/macOS-26%2B-111522" alt="macOS 26 or later">
  <img src="https://img.shields.io/badge/Apple%20silicon-M1%20or%20later-111522" alt="Apple silicon">
  <img src="https://img.shields.io/badge/Homebrew-brew%20install%20trot-111522?logo=homebrew&logoColor=white" alt="Homebrew">
  <img src="https://img.shields.io/badge/price-free-111522" alt="Free">
</p>

A tiny menu-bar app for Macs with Apple silicon. A little runner lives next to your clock: it walks
when your Mac is calm, jogs when it's busy and sprints when something is draining the battery.
Click it to see exactly where the power is going.

<p align="center"><a href="https://trotbar.vercel.app"><img src="docs/banner.png" alt="The Trot website: a MacBook screen with Trot's menu open under the little runner, and a slider that changes the watts"></a></p>

## Install

Needs a Mac with Apple silicon (M1 or later) running macOS 26 or later.

**Download:** get [Trot.dmg](https://trotbar.vercel.app/download.html), open it and drag Trot onto
the Applications folder. Trot isn't notarized by Apple, so the first time you open it macOS says
"Apple could not verify Trot is free of malware". Click **Done**, open **System Settings → Privacy &
Security**, scroll down and click **Open Anyway**, then confirm with your password. You only do this
once. The [download page](https://trotbar.vercel.app/download.html) shows each step.

**With [Homebrew](https://brew.sh)** (no warning), paste this into Terminal:

```bash
brew tap arisommer/trot https://github.com/arisommer/trot
brew install trot
```

The first line adds this page to Homebrew's list of places it installs from; the second installs
Trot into `/Applications`. Homebrew checks the download's SHA-256 fingerprint against
[`Casks/trot.rb`](Casks/trot.rb) and refuses it if a single byte differs. Update with
`brew upgrade`.

**No Homebrew?** This line does the same job, checks the same fingerprint, needs no password and
skips the warning too:

```bash
curl -fsSL https://trotbar.vercel.app/install.sh | bash
```

## Why

- **Power at a glance.** The runner's pace follows how much power your whole Mac is drawing, so a
  runaway app shows up without opening anything.
- **Find the drain.** The menu lists the five apps using the most energy, in watts. Helper
  processes count toward the app they work for, so a browser's many helpers show as one browser.
- **Know how long you've got.** Time left on battery, or time to full on a charger, at the current rate.
- **Barely there.** Usually 0.2 to 0.5 in Activity Monitor's Energy tab with the menu closed.

## First run

A small runner appears in your menu bar, next to the clock. Click it to open the menu. To have Trot
open whenever you log in, choose **Start at Login** in the menu; it's off until you turn it on.

On a MacBook with a notch, a full menu bar can hide new icons behind the notch. If you don't see the
runner, quit another menu-bar app to make room.

## Features

| Pace | Whole-Mac power |
| --- | --- |
| Walking | Under 15 W |
| Jogging | 15 to 28 W |
| Sprinting, with speed lines | 28 W and up |

Within each pace the stride speeds up gradually as power rises. A small lightning bolt beside the
runner means the Mac is plugged in.

The menu shows:

- **Watts and load:** the whole Mac's power right now, with a Low, Moderate, High or Very high badge.
  On a charger, the big number is the power coming in from the charger.
- **On battery:** how the power splits into apps (processor), graphics, and the display and system,
  plus the time left at this rate.
- **On a charger:** what the Mac is using, what's going into the battery, the charger's rating and
  the time to full.
- **Last 2 minutes:** one bar per reading, with the peak and the average.
- **Top energy users:** the five apps using the most energy, with their share of the whole Mac.
- **Shortcuts:** <kbd>⌘A</kbd> opens Activity Monitor, <kbd>⌘Q</kbd> quits Trot.

## Privacy

Trot never goes online. It has no account, no analytics and no update checker, and nothing it reads
leaves your Mac.

## macOS permissions

None. Trot reads power figures macOS already measures, without administrator rights, so it never
asks for your password, Accessibility, Screen Recording or Full Disk Access.

- **Whole-Mac power** comes from the battery's own power telemetry, nudged between its 20 to 40
  second refreshes with live app and graphics readings.
- **Per-app energy** comes from each process's own energy counter. System processes owned by root
  can't be read without administrator rights, so they aren't listed.
- **Graphics power** comes from the GPU's energy counter, and each app's share of it from how much
  GPU time it used.

Trot reads these every 4 seconds while the menu is closed and every 2 seconds while it's open.

## Energy use

Trot is a native Mac app with no web views. The runner is drawn from a few pre-made frames, readings
are batched with other wake-ups, and everything stops while the screen is asleep or locked. Trot
never keeps your Mac awake.

## Removing Trot

```bash
brew uninstall trot
```

That quits Trot and removes it. If you installed it by hand, choose **Quit Trot** in its menu and
move Trot from Applications to the Trash.

## What's new

Each version's changes are on the [Releases](https://github.com/arisommer/trot/releases) page.

---

<sub>Apple, Mac, MacBook, macOS and Apple silicon are trademarks of Apple Inc., registered in the U.S. and other countries. Trot is an independent app, not made by or affiliated with Apple.</sub>
