---
name: HypeBot
description: Beach gig poster for a Discord entrance-song bot
colors:
  ink: "#081c30"
  cream: "#fff3d9"
  sun: "#ffbf56"
  sun-hover: "#ffda85"
  pulse: "#53f6ed"
  deep-teal: "#006c7a"
  sky: "#035f7a"
  mist: "#c4dbe1"
  slate: "#344d57"
  field: "#fffdf6"
  error: "#952913"
typography:
  display:
    fontFamily: "Anton, Impact, sans-serif"
    fontSize: "8.4cqw"
    fontWeight: 400
    lineHeight: 0.99
  headline:
    fontFamily: "Anton, Impact, sans-serif"
    fontSize: "clamp(3rem, 5.6vw, 5rem)"
    fontWeight: 400
    lineHeight: 1.1
  title:
    fontFamily: "Hanken Grotesk Variable, sans-serif"
    fontSize: "1.3rem"
    fontWeight: 850
    letterSpacing: "-0.02em"
  body:
    fontFamily: "Hanken Grotesk Variable, sans-serif"
    fontSize: "1.1rem"
    fontWeight: 400
    lineHeight: 1.45
  label:
    fontFamily: "Hanken Grotesk Variable, sans-serif"
    fontSize: "1rem"
    fontWeight: 800
rounded:
  field: "0.5rem"
  preview: "0.65rem"
  panel: "1rem"
  pill: "2em"
components:
  action:
    backgroundColor: "{colors.sun}"
    textColor: "{colors.ink}"
    rounded: "{rounded.pill}"
    padding: "0.84em 1.45em"
  action-hover:
    backgroundColor: "{colors.sun-hover}"
    textColor: "{colors.ink}"
  action-on-sun:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.cream}"
    rounded: "{rounded.pill}"
    padding: "0.84em 1.45em"
  action-on-sun-hover:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.sun}"
  builder-panel:
    backgroundColor: "{colors.cream}"
    textColor: "{colors.ink}"
    rounded: "{rounded.panel}"
    padding: "clamp(1.25rem, 3vw, 2.5rem)"
  text-field:
    backgroundColor: "{colors.field}"
    textColor: "{colors.ink}"
    rounded: "{rounded.field}"
    height: "3rem"
  command-preview:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.cream}"
    rounded: "{rounded.preview}"
    padding: "1rem 1.15rem"
---

# Design System: HypeBot

## Overview

**Creative North Star: "The Beach Gig Poster"**

The robot artwork sets the palette: dark blue ink, surf teal, sun gold and coconut cream. Slanted Anton headlines carry the poster voice. Hanken Grotesk handles everything people need to read or operate.

Full-bleed art and flat color bands alternate with ink. The visor's cyan pulse marks command text, and its waveform returns as the duration slider.

**Key Characteristics:**

- Navigation in the shaded sky, with the robot unobstructed
- One slanted headline per section
- Gold actions, cyan command values
- Flat panels and bands

## Colors

Sunset colors against a dark blue ground, matched to the artwork. `--ink`, `--sky`, `--cream`, `--sun` and `--pulse` are custom properties in `src/styles/global.css`. The rest are literals in the component that uses them.

### Primary

- **Sun** (#ffbf56): Primary action, step numbers, link hover, avatar ring, closing band.
- **Sun Hover** (#ffda85): Hover fill for the gold action and hover text for the navigation.

### Secondary

- **Pulse** (#53f6ed): Command names and values on ink, and the focus ring on gold actions that sit on ink or teal.
- **Deep Teal** (#006c7a): Pulse's counterpart on cream. Fills active waveform bars; the duration readout uses the slightly darker #00616c.
- **Sky** (#035f7a): Background behind the hero image, shared by the navigation and the stacked mobile hero.

### Neutral

- **Ink** (#081c30): Page ground, and text on cream, gold and open sky.
- **Cream** (#fff3d9): Text on ink, hero lettering, builder panel.
- **Mist** (#c4dbe1): Instruction copy on ink. Footer metadata uses #bad4df.
- **Slate** (#344d57): Help text on cream.
- **Field** (#fffdf6): Text input fill, with a #857c6c border.
- **Error** (#952913): Validation messages on cream, weight 700.

### Named Rules

**The Pulse on Ink Rule.** Pulse and Sun are text colors on ink only. On cream they fall to 1.2:1 and 1.5:1, so use Deep Teal or Ink there.

## Typography

**Display Font:** Anton (Impact, sans-serif)
**Body Font:** Hanken Grotesk Variable (sans-serif)
**Command Font:** Tailwind's default monospace stack, set on `code`

### Hierarchy

- **Display** (400, 8.4cqw, 0.99): Hero only. Uppercase cream with `rotate(-5deg) skewX(-7deg)`, a 0.022em ink stroke and a hard ink offset. Scales with the poster; min(18cqw, 6rem) when stacked.
- **Headline** (400, clamp(3rem, 5.6vw, 5rem), 1.1): Section headings, uppercase with `skewX(-7deg)`. The closing band uses clamp(2.6rem, 5vw, 6rem). Step numbers use the same face and slant at 2.4rem, with a dotted line between steps.
- **Title** (850, 1.3rem, -0.02em): Step titles. The builder title grows to 1.95rem.
- **Body** (400, 1.1rem, 1.45): Instructions. Builder help text is 0.95rem.
- **Label** (800, 1rem): Form labels.

The wordmark is Hanken Grotesk italic at weight 950, clamp(1.4rem, 2.2vw, 2.25rem) with -0.04em tracking, dropping to 1.35rem on phones.

### Named Rules

**The Slant Rule.** Only Anton gets the -7deg skew. Only the hero also rotates.

## Layout

- **Page gutter:** `.wrap` is 88% wide up to 105.6rem, or 91% at 36rem and below. The commands section stops at 80rem; the hero and closing band stop at 120rem.
- **Hero:** Full image with copy placed over the open sky at 14.5% top, 6% left. At 68rem and below, the headline shrinks to 7.7cqw and moves down to 15.5%. At 56rem it shrinks to 7.25cqw. At 48rem and below, centered copy stacks above a square crop positioned at 76% center.
- **Commands:** 1fr / 1.1fr columns with a clamp(2rem, 7vw, 7rem) gap and clamp(3.5rem, 7.4vw, 8rem) vertical padding. One column, 36rem maximum, at 55rem and below.
- **Closing band:** 40% portrait beside the gold panel. Stacks and centers at 40rem and below.
- **Header:** Transparent over the upper left sky, clamp(3.5rem, 6.5vw, 7.5rem) tall. At 48rem and below, it takes up 4rem above the headline. The GitHub icon drops out at 36rem and the avatar at 22rem.

## Elevation & Depth

Panels and bands are flat; contrast between ink, cream and gold separates them. Shadows are limited to these two:

### Shadow Vocabulary

- **Headline offset** (`text-shadow: -0.028em 0.045em 0 #081c30`): Hard print offset on the hero headline.
- **Action lift** (`box-shadow: 0 0.2em 0.1em #071c3099`): Default on the gold action, used in the hero and community dialog. Removed in the builder and closing band.

The community dialog uses a rgb(2 20 34 / 75%) backdrop.

## Shapes

Actions are full pills (2em). The builder and community dialog have 1rem corners, the command preview 0.65rem and text fields 0.5rem. Hero and closing band stay square and run edge to edge. The brand avatar is a circle with a 2px gold ring.

### Artwork

Both PNGs were supplied by the project owner. Astro generates the served sizes and formats.

- `src/hypebot_landing.png` (1672 x 941): Hero and social image. Keep the raised hand and both shoes visible in the wide layout.
- `src/hypebot_portrait.png` (1254 x 1254): Header avatar and closing band, cropped at 50% 23% to keep the visor in frame.

## Components

### Actions

Heavy pill with a leading icon, weight 850 at clamp(1.06rem, 1.4vw, 1.45rem).

- **Gold:** Ink on Sun. Hover changes the fill to Sun Hover; press moves down 2px. Transitions run 0.16s and only without a reduced-motion preference.
- **Ink:** Cream on Ink, for the gold band. Hover keeps the fill and turns the text Sun.
- **Focus:** 3px outline, 4px offset. Pulse on ink or teal, Ink on the beach artwork, cream or gold.

### Navigation

Cream links at weight 750 over the shaded sky, turning Sun Hover on hover. Community opens a dialog and falls back to the support invite without JavaScript.

### Text fields

3rem tall with a 1px border and a label above. Help sits below. Errors appear as text on blur or submit and set `aria-invalid`, with a thicker red border. A teal outline shows keyboard focus.

### Duration waveform

A native range input over 30 SVG bars. Each bar is half a second, filled Deep Teal up to the chosen length and #b6b5a8 after it. The thumb is a vertical ink bar with a light border. The clip’s start and end times appear below. Forced-colors mode hides the bars and restores the native slider.

### Command preview

Ink inset on the cream builder. The command is Cream, parameter names are Mist and values are bold Pulse. The timing options sit below the YouTube link. One click selects the whole command. The copy button confirms success with a checkmark until the next edit.

### Community dialog

Ink panel, min(26rem, 94vw) wide, with a gold support-server action. The Discord widget loads when it opens.

## Do's and Don'ts

### Do:

- **Do** use Ink text on Sun (10.5:1) and Cream text on Ink (15.6:1).
- **Do** set commands and parameter names in `code`.
- **Do** put new controls on the cream panel with visible labels and Ink focus rings.
- **Do** wrap new motion in `prefers-reduced-motion: no-preference`.

### Don't:

- **Don't** set Pulse or Sun text on Cream.
- **Don't** use Anton for instructions, labels or buttons.
- **Don't** add shadows to panels, or to actions outside the hero and community dialog.
- **Don't** tint, redraw or cover the robot.
