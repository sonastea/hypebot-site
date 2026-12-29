---
name: HypeBot
description: Broadcast cue deck for a Discord entrance-song bot
colors:
  ground: "#0d0e11"
  panel: "#16181d"
  recess: "#08090b"
  ink: "#f2efe9"
  muted: "#aaa8a3"
  edge: "#74767c"
  signal: "#ff5500"
  signal-hover: "#ff6a1f"
  signal-side: "#9c3400"
  gold: "#f0b94a"
typography:
  display:
    fontFamily: "Anton, Impact, sans-serif"
    fontSize: "clamp(4.5rem, 29cqi, 12rem)"
    fontWeight: 400
    lineHeight: 1.02
  headline:
    fontFamily: "Anton, Impact, sans-serif"
    fontSize: "clamp(2.5rem, 4.6vw, 4.25rem)"
    fontWeight: 400
    lineHeight: 1.1
  title:
    fontFamily: "Space Grotesk Variable, sans-serif"
    fontSize: "1.4rem"
    fontWeight: 700
    letterSpacing: "-0.03em"
  body:
    fontFamily: "Space Grotesk Variable, sans-serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: 1.5
  readout:
    fontFamily: "JetBrains Mono Variable, monospace"
    fontSize: "0.85rem"
    fontWeight: 600
rounded:
  key: "3px"
  panel: "4px"
  housing: "5px"
components:
  action:
    backgroundColor: "{colors.signal}"
    textColor: "{colors.ground}"
    rounded: "{rounded.key}"
    padding: "0.7em 1.4em"
  action-hover:
    backgroundColor: "{colors.signal-hover}"
    textColor: "{colors.ground}"
  builder-panel:
    backgroundColor: "{colors.panel}"
    textColor: "{colors.ink}"
    rounded: "{rounded.panel}"
  text-field:
    backgroundColor: "{colors.recess}"
    textColor: "{colors.ink}"
    rounded: "{rounded.key}"
    height: "3.5rem"
---

# Design System: HypeBot

## Overview

**Creative North Star: "The Cue Deck"**

Broadcast soundboard meets game operation drop. The page is a piece of equipment: matte charcoal surfaces, a visible 1px grid, recessed controls and one orange lamp color. The beach artwork is the only full-color element, shown on the deck's monitor.

**Key Characteristics:**

- One bordered frame, joined by details taken from HypeBot himself
- Condensed Anton headlines, monospace readouts
- Orange only where something can be pressed or is live
- Every lit segment, wire and label describes how HypeBot really works

## Colors

Matte charcoal, warm off-white and a single orange lamp. Custom properties live in `src/styles/global.css`.

### Primary

- **Signal** (#ff5500): Primary actions and active states. Hover lightens to Signal Hover (#ff6a1f), and Signal Side (#9c3400) is the key's side edge.

### Accent

- **Gold** (#f0b94a): Knob rims, a brighter take on the ring of his camera lens. The visor seam's lens ring uses a deeper #c9963f, so it never reads as a control.

### Neutral

- **Ground** (#0d0e11): Page surface, and text on Signal.
- **Panel** (#16181d): Monitor, builder, dialog and hover fill.
- **Recess** (#08090b): Anything cut into a panel, such as fields, key housings and the meter.
- **Ink** (#f2efe9): Text, focus rings and the playhead.
- **Muted** (#aaa8a3): Help text, labels and tags.
- **Edge** (#74767c): Control outlines and unlit meter segments, 3.9:1 on Panel.
- **Line** (white at 10%): Architectural grid. Decorative only, never a control outline.

### Named Rules

**The Signal Rule.** Orange means press me or live now. Errors use Ink, a heavier border and a "!" instead.

## Typography

- **Anton** (`--display`): Headlines only, uppercase.
- **Space Grotesk Variable**: Body, titles, labels and buttons.
- **JetBrains Mono Variable** (`--mono`): Commands, times, status and step tags. Ligatures are off so `//` stays two strokes.

## Layout

- **Frame:** `.frame` is the viewport less 2rem, up to 90rem, with 1px side borders. `--gutter` pads every cell.
- **Hero:** 5fr / 7fr split of pitch and monitor, nearly even at 60rem and below, stacked at 42rem and below.
- **Builder:** Link and start time, then duration keys and timeline, then LCD and copy key. Cells stack at 42rem; the copy key drops below the LCD at 60rem.
- **Signal flow:** Three columns joined by one wire. At 42rem it becomes a vertical run down the left.

## Elevation & Depth

Depth is mechanical. Keys have a hard side edge and travel down onto it. Recesses have an inner shadow. There are no soft drop shadows or blurs, and the only gradient draws the LCD's scan rows.

**Grain** (`src/textures/grain.svg`) sits in the ground and panels, never over the artwork. **Volume knobs** (`knobs.astro`) sit where section lines meet the frame.

## Shapes

Machined corners, never pills: 3px on keys, fields and the LCD, 4px on panels, 5px on key housings. Sections and grid cells are square. Only status lamps, knobs and the visor lens are round.

### Artwork

The original PNGs were supplied by the project owner. Astro generates the served sizes and formats.

- `src/hypebot_landing.png` (1672 x 941): Original artwork and the source for the dusk version.
- `src/hypebot_landing_dusk.png` (1672 x 941): Monitor and social image. The same artwork with only the sky and sea regraded from teal to charcoal, so it sits on the page surface. Keep the raised hand and both shoes in every crop.
- `src/hypebot_portrait.png` (1254 x 1254): Header avatar.

## Components

### Action key

Orange cap with a 5px side edge, pressing down 4px. In the hero it sits in a recessed housing. After copying, the copy key stays down until the cue changes.

### Monitor

Status badge, bezel, artwork and three facts. The badge states the real 15 second limit.

### Duration keys and meter

The 8s and 15s keys are presets for the range input, and neither is pressed at other lengths. The meter has 30 half-second segments, taller on each whole second. It shows clip length, not audio, because the page never reads the song. The script lights `.wave rect`, so keep exactly 30.

### LCD

Off-white until the link and start time are valid, then Signal with a glow. One click selects the whole command.

### Volume knobs

A 31px dial at each end of a section line: a plain dark cap with a Gold rim, a hard side edge (#80601f) like the action key's, one Ink pointer and eleven marks. Keep the cap free of holes or slots, which read as a screw head at this size. They turn up from low at the header to full above the footer. Decorative, static and hidden from assistive technology.

### Visor seams

`visor-seam.astro` replaces a stretch of each section's bottom line with the three crests and camera lens from HypeBot's visor, traced from the portrait. It steps across the guide's three columns (the first shifts right on tablets to clear the hero link) and grows on the way down. The wave and inner ring are gray and only the outer lens ring is gold. Static and never orange.

### Signal flow icons

Add, configure and broadcast, in 1.5px strokes. His raised hand appears once, beside the walkout tag. All are decorative and hidden from assistive technology.

### Community dialog

Panel with a recessed title bar. The Discord widget loads when it opens and cannot be restyled.

## Do's and Don'ts

### Do:

- **Do** use Ground text on Signal (6:1).
- **Do** give controls an Edge outline and a visible Ink focus ring.
- **Do** wrap motion in `prefers-reduced-motion: no-preference`.
- **Do** keep textures as files. The production CSP is strict about sources.

### Don't:

- **Don't** use Signal for decoration.
- **Don't** invent telemetry, serial numbers or audio data.
- **Don't** use Anton for instructions, labels or buttons.
- **Don't** tint, redraw or cover the robot in the artwork.
- **Don't** repeat the raised hand or add another seam motif.
