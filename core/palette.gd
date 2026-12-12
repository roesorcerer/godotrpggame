class_name Palette
extends RefCounted

## The one UI palette, sampled from the LimeZu interior tiles (warm wood,
## paper and brick). ui/theme/ui_theme.tres uses the same values: change
## a color in both places.

const INK := Color(0.329, 0.227, 0.145, 1)   ## #543a25: text, borders
const SHADOW := Color(0.420, 0.314, 0.322, 1)   ## #6b5052: muted text, empty bars
const PAPER := Color(0.816, 0.745, 0.612, 1)   ## #d0be9c: panels
const PAPER_DARK := Color(0.725, 0.620, 0.525, 1)   ## #b99e86: slots, buttons
const HIGHLIGHT := Color(0.949, 0.741, 0.478, 1)   ## #f2bd7a: selected slot, hover, world text
const AMBER := Color(0.929, 0.576, 0.118, 1)   ## #ed931e: Body bar
const ROSE := Color(0.808, 0.373, 0.408, 1)   ## #ce5f68: Spirit bar
const RED := Color(0.620, 0.169, 0.176, 1)   ## #9e2b2d: warnings
