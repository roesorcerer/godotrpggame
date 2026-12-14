# Demo build list

**The demo is week 1 of the summer plus Elsie's first full ghost loop (June 11–22, 2001): about 75–105 minutes, about 615 hours of work, built in the order below. Tick items off as you go.**

*Updated Dec 14, 2026: activity voice points and beat windows added. Updated Dec 11, 2026 for GDD decisions 88–93: Oscar is out of v1.0, the year is 2001 (day 1 is Mon, Jun 11), and AIM replaces MySpace.*

## What the demo is

- **Content:** the tutorial week from docs/design/summer-calendar.md, days 1–7: Dad's letter, the move-in, the lean-to and workbench, Bruce's barn door, cans and the dump, meeting Lilith, the first therapy session with Eli, the first evening at Alder Hollow on day 1, your first trip back on day 6, and Sunday's warm dinner with Mom's "just one glass." Then days 8–12 of week 2 for the ghost loop.
- **The ghost loop:** Sunday night, Elsie shows herself at the window for every player. Mon, Jun 18 (day 8): meet her at the bathhouse. Thu, Jun 21 (day 11): the solstice, your first ritual, with Lilith's spellbook (collected from the hollow alder on Wednesday) and herbs. You choose whether to take her in, not yet knowing her lie. Fri, Jun 22 (day 12): Eli's session locks in the choice, and you feel her gift and cost for the first time. Days 9 and 10 pass as one line in the spellbook.
- **Where it ends:** on the walk out of Eli's office, with a "to be continued / wishlist on Steam" card. Tracy waits for v1.0, so the demo draws Elsie whichever voice is strongest.
- **Length:** 75–105 minutes on a first play.
- **Definition of done:**
  - A stranger plays start to finish with no help and no blocking bugs.
  - Afterward they can say in a sentence what the game is about.
  - They can say what they gave up by taking Elsie in, or by refusing her.
  - At least 3 of 5 playtesters say they want to keep playing.
  - Windows, Mac and Linux builds run; the demo is on itch.io and attached to the Steam page.

## Hours at a glance

| Area | Hours | Notes |
| --- | --- | --- |
| Phase A: core rework | 150 | Code; placeholder art |
| Maps | 103 | 5 areas on LimeZu tiles |
| Characters | 42 | 2 teen presets, 6 others, Elsie |
| Systems | 145 | Menus, rides, store, therapy, spellbook, checks, the ghost loop, ending |
| Writing | 92 | About 11,000 words |
| Audio | 15 | 2–3 loops, about 25 effects |
| Phase C: polish and ship | 70 | Two playtests, builds, store pages |
| **Total** | **about 615** | About 9–10 months at 15 hrs/week (Nov 2026 – Aug 2027) |

This matches section 11.3 (M4 and M5). Adding the ghost loop cost about 60 hours. Taking out eBay, the bingo room, the barn interior and the third preset gave back about 22. Taking out Oscar gives back a little more; re-estimate at the next monthly check-in.

## Phase A: core rework (M4, about 150 hours, Nov 2026 – Jan 2027)

Goal: the existing house and ranch play one full day of the new loop with placeholder art. Hours in brackets.

**Clean-up**

- [ ] Rename the project from `stardewclone` to Eggshells \[1\]
- [ ] Remove the homeschool `School` autoload, subjects and the schoolwork chore \[2\]
- [ ] Remove seeds and watering from `ranch.gd` and the hotbar; keep the tool-on-tile code for clearing \[3\]
- [ ] Park Oscar: take him out of scenes and data for v1.0, keep his assets for Later \[1\]

**Time and meters**

- [ ] `GameClock`: turn off the real-time tick; every action calls `advance(minutes)`; anchors at 6 PM dinner and midnight bedtime; wake at 7 AM \[12\]
- [ ] Spirit and Body replace Gas in `GameState` and the HUD; sleep resets Body to the night's cap; food restores Body \[12\]
- [ ] For the demo only: Spirit and Body can't drop below 10 (no breakdowns in week 1) \[1\]

**Voices and choices**

- [ ] Four voices (Sight, Grit, Heart, Nerve): points, levels 1–4, voice tags on actions \[12\]
- [ ] Voice-tagged dialogue options and passive voice lines through the Dialogue Manager addon \[15\]
- [ ] Raw points that settle on Friday (therapy hook) \[4\]

**The house**

- [ ] Needles: a data file of lines, triggers by room and action, and the four voice responses (reuse `ChoiceMenu`). Mom and Bruce only. \[18\]
- [ ] Needs: rework `ChoreSystem` and `MessProp` into visible needs (dishes, empties, the morning after) \[12\]
- [ ] Mom cooks unless a flag says she can't; "feed yourself" from the fridge \[6\]
- [ ] Bruce's territory: barn and recliner off-limits; walking in triggers him \[5\]
- [ ] Teen time: count hours spent on hobbies, Lilith and the trampoline (for the Self slide later) \[2\]

**Money**

- [ ] The jar and the fridge calendar: one screen showing the balance, what's due and pay-in \[10\]
- [ ] Your stash (hidden money); searches can wait until v1.0 \[3\]

**The ranch**

- [ ] Junk piles: sort into trash, cans, scrap, salvage or a find (reuse `Crate` and `ItemPickup`) \[14\]
- [ ] Zones: the lean-to and the front yard, plus a locked car graveyard for week 2 \[6\]
- [ ] Workbench: a multi-day repair with daily steps and drying overnight; 2 repairs (lamp, transistor radio) \[10\]
- [ ] Herb planter: plant cuttings, water each morning, harvest \[4\]

## Phase B: demo content (M5, about 400 hours, Feb – Jul 2027)

Goal: all ten playable days, from day 1 to day 12, work start to finish. Build each day's beat with gray boxes first, then art.

**Maps** (LimeZu tiles and props)

- [ ] Ranch exterior: the lean-to, front yard, car graveyard (locked), trampoline, barn door \[18\]
- [ ] House: add the teen's room (bed, desk, ritual corner); Bruce throws you out at the barn door \[15\]
- [ ] Woods trail between the ranch and Alder Hollow, with the hollow alder (small) \[8\]
- [ ] Alder Hollow v1: entrance, the job board, the pool and bathhouse (unrestored), the lodge from outside \[30\]
- [ ] Cobble Creek: one street with the small mall, video store, liquor store, gas station and post office, plus the one room of Eli's Clearlake office (rework the current `pine_grove.tscn` map) \[30\]

**Characters** (sprites and portraits; check whether the LimeZu license covers its character generator)

- [ ] The teen: 2 preset looks with walk, sit, work and sleep animations \[8\]
- [ ] Mom and Bruce (sprites exist: add portraits and missing animations) \[6\]
- [ ] Lilith, Eli, Benny and Dot: sprites and portraits \[16\]
- [ ] Elsie: sprite, portrait and faded shimmer \[10\]

**Systems**

- [ ] Title screen, new game and continue, options (volume, text speed, content-warning toggle), content-warning screen, resources screen \[18\]
- [ ] Light character creator: name, pronouns, preset look \[8\]
- [ ] Opening: Dad's letter and the drive-up voice choice (one voice +1) \[6\]
- [ ] Asking Mom for a ride to Clearlake, and the walk and drive transitions \[6\]
- [ ] Store: buy groceries with jar money (the budget choice) \[6\]
- [ ] The Clearlake run: a car scene, then cans to cash \[3\]
- [ ] Skip ahead: days 9 and 10 pass as one spellbook line \[6\]
- [ ] AIM: message Lilith on the family computer when the phone line is free (dial-up sound, away messages) \[10\]
- [ ] Therapy: Eli's first session, the Friday review screen with one card, points settle \[14\]
- [ ] Alder Hollow job board (one job: clear brush), one salvage pile, the bathhouse project's first step \[10\]
- [ ] Night: the day summary, in the spellbook from day 6, then autosave (rework the existing day-end summary) \[5\]
- [ ] Day 7: the scripted "just one glass" scene with the Sight passive check \[3\]
- [ ] The demo ending: Elsie's glimpse on day 7, then the end card after day 12 \[8\]
- [ ] Ritual: the ritual corner, the ritual screen, and the solstice ritual using herbs \[12\]
- [ ] Ghost system: Elsie's voice line style, internalize or refuse, gift, cost, and the voice cap \[10\]
- [ ] Activity voice points (GDD 5.3.1): the first 2 activities of 1 hour or more each day earn their voice a point. Next system after Elsie's day 8 beat. \[6\]
- [ ] Beat windows: beats get a "from day" and "until day" so a story beat can't be missed. Elsie's approach plays on the first Alder Hollow visit on days 8–10; if there's none, the jacks appear on the windowsill on the night of day 10. \[4\]
- [ ] Second therapy session: the Friday lock-in \[6\]
- [ ] Checks: the odds label on options, the two-dice screen, quick results, and a data file of difficulties and outcomes \[10\]
- [ ] Day 1: the stop in Cobble Creek and the evening at Alder Hollow, on existing maps \[4\]

**Writing** (about 11,000 words; beats and templates in the Story Workbench)

- [ ] The seven days' scenes as in week 1 of docs/design/summer-calendar.md (about 5,000 words) \[40\]
- [ ] Needles: about 40 lines across Mom and Bruce \[8\]
- [ ] Voice lines: about 15 per voice \[10\]
- [ ] Eli's first session (about 1,000 words) \[6\]
- [ ] Lilith's first 3 AIM conversations \[4\]
- [ ] Items, repairs and UI text \[6\]
- [ ] Elsie's approach and confidant beats \[8\]
- [ ] Days 8, 11 and 12 scenes \[6\]
- [ ] Eli's second session \[4\]

**Audio**

- [ ] 2–3 music loops (royalty-free or commissioned) and about 25 sound effects \[15\]

## Phase C: polish, playtest and ship (about 70 hours, Jul – Aug 2027)

- [ ] Playtest round 1 with 3–5 people: watch, don't explain, write down where they get stuck \[6\]
- [ ] Fix pass from round 1: bugs, confusing prompts, pacing \[20\]
- [ ] Playtest round 2, then a final fix pass \[12\]
- [ ] Tune the week: action costs, Spirit and Body drain, money amounts, needle frequency \[8\]
- [ ] Export Windows, Mac and Linux builds and test each \[4\]
- [ ] itch.io page: description, screenshots, content warnings \[3\]
- [ ] Steam page: capsule art, 5 screenshots, a 30–60 second trailer, description, tags; pay the $100 fee; upload the demo \[15\]
- [ ] Register the demo for the first Steam Next Fest it can make (check the deadline) \[2\]

## Not in the demo

These come in M6 (weeks 2–4) and aren't needed for the demo: the random drinking model, Tracy, Elsie's crack and truth beats, hallucinations, the walk home and sick day, searches, the bank letter and Bruce's branch point, the bike, eBay, bingo night, and the crisis night. Blackberries and jam are Later. Oscar is Later.

## If the demo runs over budget

Cut in this order, then bring it back in M6:

1. The transistor radio (ship one repair, the lamp)
2. The hair salon and pizza place (keep them as signs)
3. The car graveyard's locked gate
4. Day 9 and 10's spellbook line (jump straight to the solstice)

Never cut from the demo: the house and needles, the voices, Lilith and her messages, both of Eli's sessions, Alder Hollow's first visit, the herbs, and Elsie's full loop.
