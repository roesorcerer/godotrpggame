# Eggshells: UI style guide

*v0.1 · Dec 11, 2026 · rules for every screen, panel and line of UI text*

**Labels:** Decided comes from the GDD. **Proposed** means it's a suggestion for Rowan to approve or change.

## 1. What's wrong now

Taken from `ui/hud/hud.tscn` and the Dec 11 screenshots:

| Problem | Where | Effect |
| --- | --- | --- |
| Mixed pixel scale | `ClockPanel`, `Speech`, `Hotbar`, `Backpack` and `GasBox` use `scale = Vector2(2, 2)`; `ChoreList`, `Prompt`, `Notice` and `Summary` are at 1× | Borders and pixels are two different sizes on one screen |
| Three fonts, six sizes | Two pixel fonts (`3_8qguk`, `4_136eg`) plus Godot's default font on `Prompt`, the chore rows and `Info`; sizes 7, 8, 9, 10, 13, 16 | Some text is crisp, some is blurry; the prompt looks pasted on |
| Baked panels, hand-placed text | Each panel is its own `AtlasTexture` (`clockart`, `questlist`, `backpack`, `dialogue`, `quickbar`), with labels at fixed offsets and `theme_override_*` on most nodes | Panels can't resize, don't match, and break when text gets longer |
| Two UI kits | Lavender-gray HUD frames; navy-and-cream backpack | Reads as two games |
| Overlaps | The prompt draws on top of the dialogue box; the chore list covers the play area | Clutter |
| Old design | Gas meter, an axe-and-shovel hotbar, the chore checklist, a "Phone" tab | Doesn't match the GDD or the year 2001 |

## 2. Direction

**The world tells the story; the UI stays quiet.** The GDD puts story in objects (the empty fridge, the jar, the ashtrays), so the HUD should be small and calm and never compete with the scene.

**When the UI does show up, it's the teen's stuff from 2001** (Proposed):

| Screen | Looks like | Why |
| --- | --- | --- |
| HUD clock | A cheap digital watch face | Time matters every minute of the day |
| Menus (inventory, People, ghost journal, rituals, day summary) | **The spellbook:** a composition notebook with taped-in photos and Lilith's margin notes | GDD 9.2.1 already puts the People page and reflections in it. One themed frame instead of a new kit per menu. |
| The jar and bills | The coffee can and the fridge calendar | Already in GDD 5.10 |
| AIM and eBay | A CRT monitor window, only at the family computer | 2001, and it ties up the phone line |
| Dialogue | A plain, readable box | Reading comes first |

That's three looks: plain frame, notebook paper, and the CRT (used in one place only). Anything new uses one of the three.

## 3. Rules

### 3.1 One pixel grid

- **Everything is drawn at 1× on one base resolution.** Proposed: 640×360, with `display/window/stretch/mode = "viewport"` and `scale_mode = "integer"`. That gives 2× at 720p, 3× at 1080p and 4× at 1440p. The camera zoom then goes to 1, and the world and UI share one grid.
- **No `scale` on UI nodes.** Size things with containers, not by scaling them.
- Texture filter is **Nearest** project-wide (Rendering → Textures → Default Texture Filter), so per-node `texture_filter` isn't needed.
- Turn on **Snap 2D Transforms to Pixel** and **Snap 2D Vertices to Pixel**.
- Every UI measurement is a whole number of base pixels. Spacing comes in steps of 2 px: 2, 4, 6, 8, 12, 16.

*Switching to viewport mode changes how the whole game is drawn. Do it on a branch, check the ranch and the house, then fix the camera and HUD in one pass.*

### 3.2 Typography

- **One pixel font family** for all UI and dialogue. Keep whichever of the two current pixel fonts reads best at its native size, and drop the other. Godot's default font appears nowhere.
- **Two sizes only:** body (the font's native size, e.g. 8 or 16) and large (exactly 2× body) for titles and the clock. Never in-between sizes.
- Font import settings: antialiasing **None**, hinting **None**, subpixel positioning **Disabled**.
- Line height is a whole number of pixels; no negative line spacing.
- The spellbook may use a second, handwritten-style pixel font for Lilith's and the teen's notes (Proposed). That's the only exception.
- Text color is always the theme's ink color on paper, or paper on a dark panel. No new colors per label.

### 3.3 Color

Proposed palette. Sample the final values from the LimeZu tiles so the UI and the world match.

| Role | Proposed hex | Use |
| --- | --- | --- |
| Ink | `#2B2129` | All body text, outlines |
| Paper | `#F2E6CF` | Panel fill, notebook page |
| Paper shade | `#D9C4A0` | Slots, dividers, inactive tabs |
| Wood | `#8A5A3B` | Frame border |
| Wood dark | `#5B3A29` | Frame shadow, dark panels |
| Spirit | `#7C8FC4` | Spirit meter only |
| Body | `#D9824F` | Body meter only |
| Warning | `#B8433A` | Low meters, a failed check, red checks |
| Ghost | `#9FB3C8` at 80% opacity | Ghost voice lines |

- Never use color alone to carry meaning: low meters also flash or show an icon.
- Lavender-gray and navy go away.

### 3.4 Frames

- **One 9-slice frame set** in `ui_theme.tres`, as `StyleBoxTexture` resources: `Panel` (paper with a wood border), `PanelDark` (notices, tooltips), `Slot` (inventory cell), `Paper` (spellbook page), `Button` with normal / hover / pressed / disabled states.
- Panels are `PanelContainer` + `MarginContainer` (8 px) + `VBoxContainer` / `HBoxContainer`, never a fixed-size image with labels at hand-typed offsets.
- Scenes use **theme type variations** (`theme_type_variation = &"HudBox"`); avoid `theme_override_*` in scenes. A change to the theme should restyle the whole game.
- One border thickness everywhere (Proposed: 2 px at 1×).

### 3.5 Layout

Proposed HUD zones at 640×360, with a 4 px safe margin:

```
+----------------------------------------------------------+
| [Mon Jun 11 · 7:00 AM]                [Spirit ▮▮▮▮▮▯▯]   |
| [$12]                                 [Body   ▮▮▮▮▮▮▯]   |
|                                                          |
|                       (the world)                        |
|                                                          |
|                  [E] Talk to Mom                         |
|              [ ][ ][ ][ ]  hotbar                        |
+----------------------------------------------------------+
```

- **Top left:** day, date and time on the watch face; money under it.
- **Top right:** Spirit and Body as two short horizontal bars with icons. They replace the Gas meter.
- **Bottom center:** the prompt sits just above the hotbar. **It hides while dialogue is open** (`EventBus.dialogue_started` / `dialogue_finished`).
- **Hotbar:** 4 slots (Proposed) for the clearing tools (gloves, wheelbarrow, socket set) and one carried item. Farming tools go.
- **Dialogue:** a bottom box at full width minus margins, about 72 px tall, with the portrait **inside** the frame on the left and the name above the text. It replaces the hotbar and prompt while it's open.
- **Menus** open as the spellbook, centered, and pause the clock.
- **The chore checklist goes** (GDD decision 8: needs are visible in the house, and requests are spoken). Mom's open requests can live on an "On my mind" page in the spellbook (Proposed).
- Nothing in the HUD covers the middle third of the screen.

### 3.6 Components

| Component | Rule |
| --- | --- |
| Prompt | `[E] verb + thing`, body size, ink on a small `PanelDark` pill. One line. |
| Dialogue | Max 3 lines visible, then advance. Voice options start with the voice tag: `[Nerve] Tell Bruce to back off`. A check shows `[Nerve 58%]`; red checks use the warning color. |
| Inner voices | Italic isn't available in a pixel font, so a voice line has a small voice icon and no portrait (GDD 5.3.3). |
| Ghost lines | Ghost color, a small era icon, faded portrait (GDD 6.2). |
| Needles | Appear in the dialogue box, one line, with the four voice responses as options. |
| Notices | One line in `PanelDark` above the hotbar, gone after about 3 seconds. |
| Meters | Bar plus icon; under 25 the bar flashes and shows the warning color. |
| Day summary | A spellbook page, not a pop-up. |

### 3.7 Period dressing (2001)

- No phone UI for the teen. The backpack's "Phone" tab goes. AIM lives on the family computer.
- Fine to use: a digital watch, a composition notebook, sticky notes, a disposable camera, CRT windows with 1990s-style system buttons on the computer only.
- Avoid: smartphone icons, notification badges, swipe gestures, flat modern UI.

### 3.8 Accessibility

- An option to scale text by 2× (it fits on the same pixel grid).
- Every action has a key, not just a mouse click; focus is visible on every button.
- Body text always has strong contrast (ink on paper, or paper on wood dark).
- The content-warning toggle and the resources screen use the same frame set (GDD 7.6).

## 4. Fix order

Do these one at a time, testing in the editor after each:

1. **Grid:** switch to viewport stretch at the chosen base resolution; set Nearest filtering and the pixel snapping options; set the camera zoom to 1. (On a branch.)
2. **Font:** pick one pixel font; set it and the two sizes in `ui_theme.tres`; remove the font overrides from `hud.tscn`.
3. **Frames:** cut one 9-slice frame set; add `Panel`, `PanelDark`, `Slot`, `Paper` and `Button` to the theme.
4. **HUD:** rebuild the clock, Spirit and Body, money, prompt and hotbar with containers in the layout zones; remove all `scale = Vector2(2, 2)`; hide the prompt during dialogue.
5. **Dialogue box:** rebuild it with the portrait inside the frame.
6. **Remove the old pieces:** Gas, the chore checklist, the Phone tab and the farming tools.
7. **Spellbook:** turn the backpack into the spellbook frame (M5, with the spellbook system in the demo build list).
