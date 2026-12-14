# Eggshells — Game Design Doc

Oct 28, 2026 · @Rowan

## 0. Decisions & open questions

**v0.3: a narrative life sim about a teen in a poor, alcoholic home who builds a self out of four inner voices and the ghosts of a dying Northern California resort.** The core is decided: the time model, the meters, the ranch and its crops, Alder Hollow's restoration, the ghosts, and the cast. What's left is detail and scope (0.2). Rows marked "superseded" in the log were replaced by a later row.

**v0.4 (Nov 2, 2026): the 4-week v1.0 is now the main body of this doc.** Anything only for the 12-week game lives in Summer calendar. Rows 62–71 come from the design review. Their numbers are starting values for playtesting.

**v0.5 (Dec 11, 2026): Oscar is out of v1.0, the year is 2001, and the crisis night is about Mom (rows 88–93).** Story direction, beats and continuity rules live in the Eggshells Story Workbench. The Summer calendar (12-week plan) is now docs/design/summer-calendar.md, updated to 2001 without Oscar (Dec 14).

### 0.1 Decision log

| # | Decision | Replaces |
| --- | --- | --- |
| 1 | One 84-day summer | Teen, then young-adult phases |
| 2 | No school: it's summer (homeschool cut, see row 41) | Classes mapped to D&D stats |
| 3 | Mature rating; abuse and drinking shown directly | — |
| 4 | Oscar is the younger brother. He lives with you and bullies you, and you protect him anyway. (Out of v1.0 by 88) | — |
| 5 | Dad lost custody of both kids because of his own addiction and says goodbye in a letter | Vague "traumatic event" |
| 6 | **Cobble Creek** is the small town. **Alder Hollow** is a run-down resort facing a buyout that the player helps save. | Alder Hollow as the town |
| 7 | **A clock that moves only when you act, plus Spirit and Body meters** | Gas energy and the real-time clock |
| 8 | Housework appears as **visible needs plus spoken requests** | Weekday chore checklist |
| 9 | **Ghosts** replace Disco Elysium's skills and Thought Cabinet. They are taken in through **rituals**. | Skill XP as the identity system |
| 10 | Ghosts are **ambiguous**: never confirmed real or imagined | "No magic" pillar |
| 11 | Ghosts are **past people of the resort and Cobble Creek** whose lives echo a path the teen could take | — |
| 12 | Witchcraft comes from **a friend** and from a **weekly required therapist**, the only safe adult who encourages it. Therapy locks in the week's growth. | — |
| 13 | The dark path is **coping habits** that slowly take over | — |
| 14 | Farming tools and the garden are cut | Axe, shovel, watering can, seeds |
| 15 | 4 deep ghosts (springs girl, steam worker, caretaker's wife, girl on the grade); hold at most 3 | 6-ghost roster |
| 16 | The emotional meter is called Spirit | Composure |
| 17 | Therapy is court-ordered; Mom drives, so drinking nights can make you miss it | — |
| 18 | Alder Hollow is saved through one Revival score fed by restoring areas, bringing people back, laying ghosts to rest and raising money | Campaign fund only |
| 19 | Game title: Pine Grove (superseded by 68). Town: Cobble Creek (fictional) | Cobb Mountain / Cobb (real places) |
| 20 | Bruce's arc runs from cold to hostile, with one crack (no ally path) | — |
| 21 | Lilith is the witchcraft friend: funny, talks through a shared notebook, the first crush, unrequited | — |
| 22 | Modular epilogue: 4 outcomes x 3 states (superseded by 91) | Open ending count |
| 23 | Alder Hollow can be saved, partly saved or lost (Revival thresholds) | — |
| 24 | Hobbies: mix CDs, disposable camera, handheld games, MySpace, AIM and Neopets | Trampoline-only fun |
| 25 | Therapy is on Fridays | — |
| 26 | Rename the Godot project from stardewclone to What the Mountain Keeps | stardewclone |
| 27 | Ghosts are Northern California locals from Alder Hollow's eras ("What the Mountain Keeps"): a girl who died of TB, a steam worker, a caretaker's wife, a girl on the grade. All are unreliable, each has its own tone, and each loosely mirrors the family. | Independent ghosts |
| 28 | Four inner voices (Sight, Grit, Heart, Nerve) are the attributes from day 1; ghosts give them faces when a voice reaches level 3 | Ghosts on fixed weekly windows |
| 29 | Drinking nights are random: rising hazard, clustering, promises, and a pacing director | Fixed nights per week |
| 30 | Daily loop: Read, Choose, Act, Reflect (superseded by 34) | — |
| 31 | Money: the jar and fridge calendar; teen income sources taught in week 1 (sources revised in 36) | Unspecified economy |
| 32 | Bruce has no job: a spent inheritance, car repairs and guitar | Bruce "works late" |
| 33 | Disclosure tiers: no one / more time away from home / a social worker, after which home gets worse (saved for later by decision 85) | — |
| 34 | Daily loop: survive the house, escape to Alder Hollow, bring something back, write it down | Read, Choose, Act, Reflect |
| 35 | Needles: the family criticizes everything, answered by a voice; doing everything right never stops it | — |
| 36 | Teen income: job board, blackberries, eBay reselling, cans at the dump. Town trips need Mom's ride. | Helping Bruce, neighbor jobs |
| 37 | Hiding money is punishable: searches, grounding, lost rides, confiscation | Hiding as a safe option |
| 38 | Alder Hollow restoration as bundle-style projects (salvage, supplies, hands, fund) | Unspecified restoration |
| 39 | Mom's income is sex work, implied and never shown. She overshares and treats the teen as her only friend. | — |
| 40 | Mom's family in Redding is estranged; backstory only | Mom's sister in Santa Rosa |
| 41 | No school during the summer: homeschool is removed entirely | Homeschool workbooks (decision 2) |
| 42 | Golden child and scapegoat: Mom cares for Oscar unless she's drunk; she never cares for the teen (superseded by 88) | The teen feeds Oscar every day |
| 43 | The farm analogue: clear ranch junk and Bruce's hoard for salvage; mornings are ranch time | Homeschool mornings |
| 44 | Three crops: workbench repairs (main), blackberry jam (seasonal), witch's herbs (daily) | No crop |
| 45 | The teen has a small room of their own; taking from Bruce's hoard is a risky gamble | — |
| 46 | Time is a clock that moves only when you act; actions cost hours; about 8–12 actions and 10 real minutes per day | Four time slots |
| 47 | Two meters: Spirit (emotional) and Body (sleep, food, growth spurts) | Spirit only |
| 48 | Low Spirit brings Don't Starve–style shadow hallucinations built from your history; reframes from therapy counter them; zero in either meter means a sick day in bed | Shutdown day |
| 49 | At 0 Spirit or Body the teen walks home through hallucinations (or calls from a payphone in town); then a playable sick day with fever dreams that reveal backstory | Pass out and lose the day |
| 50 | Both meters at 0: the police bring you home (Disclosure +25). Repeated breakdowns build Burnout (lower caps, faster shadows). Backstory also comes from good nights, so crashing isn't rewarded. | — |
| 51 | Therapist: Eli Brightwater, an older gentle man, the first kind man in the teen's life | Unnamed therapist |
| 52 | Alder Hollow's owners: Benny and Dot (renamed from the real couple); nightly bingo with "B for what? B for BENNY!" | A generic owner |
| 53 | Lilith (Danielle): absent parents, a double-wide with Ola and tarantulas, never visits; the teen has to get there | Lilith's mom as a helper |
| 54 | Solo developer at about 15 hrs/week; Matt helps occasionally | Designer plus Matt |
| 55 | v1.0 is a 4-week summer (Jun 12 – Jul 9; dates superseded by 89), 3–5 hours, with Elsie and Tracy; the 12-week, 4-ghost game is the long-term vision | 84 days for the first release |
| 56 | Release: a free week-1 demo (about Aug 2027), Steam Next Fest, then v1.0 on Steam for PC (about fall 2028; dates superseded by 71) | No release plan |
| 57 | In v1.0 the crisis night falls on the Fourth of July and the buyout meeting on day 28 | Crisis on Aug 19, buyout on day 84 |
| 58 | Oscar is about a year younger. He bullies because he learned it, to stay the golden child, and because he misses Dad. He fears Mom will leave too. Trust grows from small daily acts plus four weekly beats. (Moved to Later by 88) | A much younger brother |
| 59 | Endings: a jump to summer 2016, 4 slides with set conditions, every ending bittersweet, and a final playable scene at the Alder Hollow pool (slides revised by 91) | 4 slides with no conditions |
| 60 | The ending is sorrow and loss: a return after years of longing where things look the same but home is gone. The 2015 fire is mentioned lightly as the theme of repeated mistakes. | Bittersweet endings; the fire undecided |
| 61 | The demo is week 1, about 570 hours in three phases, and ends Sunday night on a glimpse of Elsie or Tracy (superseded by 66) | A loosely defined vertical slice |
| 62 | This doc describes the 4-week v1.0. The 12-week plan, Ray, June and other later content move to the Later appendix (docs/design/appendix-later.md). | 12-week body with a v1.0 patch in section 11 |
| 63 | In v1.0 each ghost answers two voices: Elsie for Sight or Heart, Tracy for Nerve or Grit | Grit and Heart with no ghost |
| 64 | One arrival rule: a voice at level 3 draws its ghost. Story beats only set how the first meeting plays. | Level 3, level 2 and event triggers |
| 65 | Voice points: at most 2 a day from activities of 1 hour or more, plus 1 per scripted choice | A point for every action |
| 66 | The demo includes one full ghost loop with Elsie and ends at therapy on Fri, Jun 23 (now Jun 22, by 89). eBay, the bingo room, the barn interior and the third preset leave the demo. | Decision 61's ghost glimpse |
| 67 | Fifth pillar: Alder Hollow is where effort counts | No pillar for relief or restoration |
| 68 | The resort is now Alder Hollow and the game is What the Mountain Keeps. Both still need a Steam search and a trademark check. | The title in decision 19 |
| 69 | Drinking model for 28 days: week 1 is scripted, then a base of 4%, 18% and 34%, pressure ÷ 400, and +3 per sober day | 3%, 12%, 25%, 40%, pressure ÷ 200, +4 |
| 70 | Jar shares of $10, $20, $30 and $40 with a defined shortfall; Revival point values; blackberries move to Later | Undefined jar share and Revival values |
| 71 | Budget: about 605 hours to the demo and 1,500 to v1.0. Plan on spring 2029, a real cut list, and the first Next Fest the finished demo can make. | 570 and 1,350 hours; fall 2028; October 2027 Next Fest |
| 72 | Starting numbers live in 5.17. One paid shift a day; a restoration step costs 6 hours and $10; bed by 10 PM gives full sleep. | Unset amounts; midnight bedtime gave only 7 hours of sleep |
| 73 | Bonds for Lilith, Eli and Kevin: ranks 0–4 that never fall, with 3 asks each (found or repaired items, not gifts). Built in M6, not the demo. | Friendships with no tracked value |
| 74 | A weekly routine for each character (9.2.1), set town hours, and swaps through a hollow alder on Wednesdays and Saturdays (spellbook, see 75). Built in M6; the demo places people by script. | No schedule; swap timing undefined |
| 75 | One shared spellbook replaces Lilith's notebook, and instant messaging on the family computer returns to v1.0 for daily contact. The video store replaces the library. The dump moves outside town to Clearlake as a car scene with no map. | Notebook plus spellbook (21); a library and dump in town |
| 76 | Cobble Creek follows 2000s Cobb and is a 30-minute walk from the ranch. Rides are only for leaving town, so therapy moves to Clearlake. MySpace is the only messaging in v1.0 (now AIM, by 89), eBay stays, and in-game both get fictional names (working names: BuddyPage, BidBarn). | Town needing Mom's car; thrift store, bar, hardware store; AIM (75) |
| 77 | One hiding place under the bedroom floorboards, a 30% search chance after a bad night, and a punishment that escalates each time you're caught (5.10.2). | Several hiding places and triggers; the same punishment every time (37) |
| 78 | Bingo is a scene in v1.0, not something you play. Playable bingo moves to the Later list. The disposable camera stays because eBay listings and Tracy's crack depend on it, and eBay and searches come off the cut list. | Playable bingo as a v1.0 option; eBay, the camera and searches on the cut list |
| 79 | Check rules (5.3.2): odds always shown, ties pass, double sixes pass and double ones fail, three kinds (quick, scene, red), and a failed check always moves the story. 14 new checks, including a speech at the buyout meeting worth +5 Revival. | Undefined ties, odds and failures; a flat 25% chance for talking back; a Nerve gamble for the hoard |
| 80 | Replay support (5.11): skip seen text, mark options you've picked before, and turn tutorial prompts off after a first finish. Built in M7, with stable line IDs from the start. | No replay support |
| 81 | Sunday, day 7, is Mom's first drink at home. On day 3 she's sleeping in after Tuesday's "date," and the empties are Bruce's beer. | A hungover Mom on day 3 |
| 82 | Giving Kevin the socket set costs you the tool, so the player has to choose. Tracy's crack has two routes (the photo, or Kevin at bond rank 3), and only the first one reached plays. Citizen Sleeper joins the comparable games. | The socket set as both a tool and a gift; both crack routes playing |
| 83 | If the photo reached Tracy's crack first, Kevin's rank 3 instead saves you the easiest job on the board (shifts cost 6 Body). Mom's date pattern and the third asks are confirmed as written. | An empty rank 3 for players who took the photo route |
| 84 | After the rerun with checks: voice levels at 3, 7, 14, 26 and 42 points, one try a week to bring a regular back, difficulty 11 to get Mom to drive after a drinking night, and "go with them" as the default crisis outcome. | Levels at 3, 7, 12, 18 and 25; unlimited regular tries; difficulty 9; no outcome for some failed checks |
| 85 | Therapy becomes the Friday review (5.9): choose what the week's biggest moments meant and move their points, like talent points. Disclosure and the social worker are saved for later. The crisis night decides the family's ending slide, and Kevin's rank 2 opens Benny's lifts. | One reframe plus sharing choices (12, 33); Disclosure thresholds for lifts and endings |
| 86 | Day 1 visits Cobble Creek and Alder Hollow as story, with nothing to learn. Checks start on day 3. The first salvage and eBay listing move to week 2. | First town trip on day 4; first Alder Hollow visit on day 6 |
| 87 | The game is now Eggshells. "What the Mountain Keeps" stays as the name of the ghosts' shared mystery. The title still needs a full Steam search and a trademark check. | What the Mountain Keeps as the game's title (68), which an audiobook already uses |
| 88 | **Oscar is out of v1.0.** His arc (8.2.1) moves to Later. The teen is Mom's only child at home: her confidant on good nights and the one she blames on bad ones. Needles come from Mom and Bruce. | Oscar in v1.0 (4, 42, 58); "never cut" |
| 89 | **The year is 2001**, represented loosely through objects, not history. The summer runs Mon, Jun 11 – Sun, Jul 8, 2001. The solstice is Thu, Jun 21 (day 11), the crisis night Wed, Jul 4 (day 24) and the buyout meeting day 28. AIM replaces MySpace. | 2006 (3.4); Jun 12 – Jul 9 (55); MySpace (76) |
| 90 | **The crisis night is about Mom.** Drunk after the fireworks, she takes the car alone to drive down the grade. Bruce stays behind. | A drunk parent driving Oscar down the grade (57) |
| 91 | **Endings: 3 slides (Who you became, Mom, Alder Hollow) × 3 states**, then the pool scene | 4 slides x 3 states (22, 59) |
| 92 | **The epilogue is 15 years later:** summer 2016, the teen about 29. The 2015 fire stays. | Ten years later, about 24 |
| 93 | **The player's goal: help restore Alder Hollow, and be as much of a teen as possible in spite of the abuse.** "Be a teen" replaces "Protect Oscar" as a thread (4.1), and teen time is tracked (5.0). | Protect Oscar |
| 94 | **Week 1's jar is meant to come up short.** The only week-1 income is Mom's errand, so the first Saturday teaches what a short jar costs. | Tuning week 1 so the share can be paid |
| 95 | **Paying short means choosing the groceries.** When the jar is short, Mom buys her own things, and the teen picks what food the money they put in will buy for the week. Paying the full share brings the normal groceries. | A fixed partial delivery |
| 96 | **Demo exception: Elsie arrives on day 7 whatever the voices are.** In the demo only, she shows at the window on Sunday night and her loop runs days 8–12. v1.0 keeps the level-3 rule (5.3.3), and activity voice points (5.3.1: the first 2 activities of 1 hour or more each day) are the next system built after her day-8 beat. | The demo ghost being whichever of Sight or Nerve is higher |
| 97 | **The trail to Alder Hollow is open from day 1.** Before day 6 only Benny is there, at the gate: "Board goes up Saturday, kid. Come back then." The walk counts as teen time (on days 2–5 only: 99). | A closed trail before day 6 |
| 98 | **A normal grocery week costs about $60**, so paying short always buys less food than paying in full. Week 1's money comes from the cans: sack the empties on day 3, redeem them at the Clearlake dump on day 4 (a cans-to-cash stand-in until the dump is built). | Mom's errand as the only week-1 income (94); a $17 grocery list |
| 99 | **Walking to Alder Hollow is teen time only on days 2–5**, wandering before the board opens. From day 6 the walk is travel. **Story beats can have a window** (from_day/until_day): Elsie's approach plays on the first Alder Hollow visit on days 8–10. With no visit by the night of day 10, the jacks turn up on the windowsill instead. The solstice (day 11) plays either way. | Teen time for every walk (97); the approach on day 8 only |
| 100 | **The repo's docs/ folder is the only source of truth** (GDD, Story Workbench, Summer calendar, Demo build list, UI style guide). The Drive copies are archived. | The GDD's Google Doc tabs |

### 0.2 Still open

Ticked items are decided. Unticked items are the next round, in priority order.

- [x] **Mom's income, Lilith, Mom's family, the therapist, Alder Hollow's owners, Lilith's family.** All decided (8.2, 8.3).
- [x] **Alder Hollow's setting.** Pools, not a lake, matching the real resort.
- [x] **1. Oscar's arc.** Moved to Later (decision 88).
- [x] **2.** Ending conditions. Done (7.5): fifteen years later, 3 slides, a final scene at the pool. The 2015 fire is mentioned lightly.
- [x] **3.** Scope and production plan. Done (section 11): a 4-week, 3–5 hour v1.0 with 2 ghosts, a demo first, solo at about 15 hours a week.
- [x] **4. Week-1 vertical slice.** Done: see docs/design/demo-build-list.md (about 615 hours, ending on Elsie's first full loop).
- [ ] **5. The family's beats.** Mom's and Bruce's week-by-week beats are proposed in the Story Workbench (2.6): Mom's "promise" arc, her dates, the bank letter. Approve or change them.
- [ ] **6. Supporting cast.** Names and roles for the video store clerk, one or two townies, 4 returning regulars, and a Mayacamas rep.
- [ ] **7. UI screens.** Mockups for the spellbook, the family computer (AIM, eBay), the workbench, the ritual screen, the ghost journal and the jar.
- [ ] **8. Real people.** Benny, Dot and Lilith are renamed. If Mom, Bruce or Dad are drawn from real people too, decide how to protect them (names, details, who sees the game first).
- [ ] **9. Tuning pass.** Starting numbers are in 5.17. The simulation was run with Oscar, so rerun it, then playtest and replace the simulated results with real ones.
- [ ] 10\. Name check. Run a full Steam search and a trademark check on Alder Hollow and Eggshells (decision 87).

## 1. Introduction

### 1.1 Scope of this document

This GDD is the source of truth for a solo developer, with occasional help from Matt (art and writing). It records decisions made, flags the ones still open, and notes where the Godot build has to change to match. When code and this doc disagree, raise it and update one of them.

**Title:** *Eggshells*, after what it's like to live in this house. "What the Mountain Keeps" stays as the name of the ghosts' shared mystery (8.4.2). The resort is the fictional **Alder Hollow**. The real Pine Grove resort is a business, and the game invents deaths on its land, so the game doesn't use its name (decision 68). The town is the fictional **Cobble Creek**, which replaces the real places Cobb and Cobb Mountain, CA. Rename the Godot project from `stardewclone` to match.

### 1.2 Elevator pitch

**One summer. A family that's drowning. A resort full of ghosts. Who will you become?**

It's the summer of 2001. After Dad loses custody to his addiction, a teen moves to a run-down ranch outside the small town of Cobble Creek, with their mom Doris and her new husband Bruce. Both adults drink. Money is short.

Over one summer the teen keeps the house afloat, tries to get a real summer of being a kid, and finds escape at **Alder Hollow**, a fading mountain resort with spring-fed pools, about to be bought out. There, the ghosts of the resort's past start to speak. Through a friend, a therapist and the rituals of a budding teenage witch, the player chooses which ghosts to take in. Those choices shape who the teen becomes: a young adult who is emotionally strong, or one who sinks into the same coping habits that are drowning their family.

**Design statement (the experience goal):** the player should feel what it's like to build a self out of whatever is around you when the adults can't hold you, and see that the self they built was a choice.

## 2. MDA framing

The game is built backwards from three target aesthetics: **Narrative, Expression and Fantasy.** Every mechanic must serve at least one of them.

MDA (Hunicke, LeBlanc & Zubek, 2004) splits a game into **Mechanics** (rules and data), **Dynamics** (the behavior that comes out when a player meets those rules) and **Aesthetics** (the emotions the player feels). Designers build from M toward A; players feel A first. So we pick the feelings first, then test every system against them.

### 2.1 Target aesthetics (ranked)

| Rank | Aesthetic (MDA) | What it means here |
| --- | --- | --- |
| 1 | Narrative | A coming-of-age drama about poverty, addiction and a kid who becomes the adult. |
| 2 | Expression | Who you become. You pick the ghosts you take in, the habits you build and the person you choose to be. Like Disco Elysium, the character is the player's work. |
| 3 | Fantasy | Being a teen witch whom the dead speak to. A private power no adult can take away. |
| 4 | Fellowship (in-fiction) | Friends at Alder Hollow and the therapist: the people who see you. |
| 5 | Submission (comfort) | The rhythm of the day and the resort's lazy summer. Soothing, and also the trap. |
| — | Challenge (as pressure) | Never "hard." Too few hours for everyone's needs, and Spirit drained by home. |
| — | Discovery | The resort's history, each ghost's story, secrets in Cobble Creek. |

### 2.2 Aesthetic → Dynamic → Mechanic map

| Aesthetic | Dynamic we want | Mechanics that produce it |
| --- | --- | --- |
| Narrative | The player notices the family leaning harder on them each week | Escalating household needs and requests; random drinking nights (5.15); Mom's mood; the jar |
| Expression | Players compare "who they became" and replay to become someone else | Ghosts taken in through rituals; therapy locks them in each week; coping habits; dialogue choices |
| Fantasy | Night rituals feel private, powerful and a little dangerous | Ritual space in your room; ghost encounters at the resort; ghost voices in dialogue |
| Fellowship | Alder Hollow feels like relief | Friends, resort activities, the therapist, a few adults who notice if you let them |
| Submission | A readable daily rhythm | A clock that moves only when you act; a short morning ritual of checking the house |
| Challenge | Every hour is a trade-off between home, being a teen and the resort | Limited hours; Body and Spirit drain and recovery; money |

### 2.3 Design pillars

Use these to cut or keep features. If a feature doesn't serve a pillar, it waits.

1. **The house always needs something.** There is never enough time to meet everyone's needs, including your own.
2. **You build yourself from what's around you.** Ghosts, friends, habits: identity comes from what you choose to take in.
3. **No villains, only people.** Mom and Bruce are flawed, never cartoon monsters. Warmth and harm come from the same person.
4. **Grounded, with one door left open.** A real early-2000s small town, but the ghosts are never explained away. They might be real, or they might be you.
5. **Alder Hollow is where effort counts.** Home ignores what you do. At the resort and on the ranch, every hour of work visibly changes something.

*Source: Hunicke, LeBlanc & Zubek, "MDA: A Formal Approach to Game Design and Game Research" (AAAI Workshop on Challenges in Game AI, 2004), [PDF](https://users.cs.northwestern.edu/~hunicke/MDA.pdf). It names eight aesthetics: Sensation, Fantasy, Narrative, Challenge, Fellowship, Discovery, Expression, Submission. MDA treats Fellowship as mostly about multiplayer ([MDA framework, Wikipedia](https://en.wikipedia.org/wiki/MDA_framework)), which is why it's "in-fiction" here. Checked October 29, 2026.*

## 3. Game overview

### 3.1 Concept

A single-player, top-down 2D narrative life sim set over one summer in 2001. You play a teen raising themselves in a home shaped by poverty and alcoholism. Days are split between home, the run-down Alder Hollow resort and the teen's own inner life. Identity grows through ghosts the teen chooses to take in through rituals, a system inspired by Disco Elysium's skills and Thought Cabinet.

### 3.2 Audience

- **Primary:** adults aged 25 to 40 who grew up in the 2000s and play story-driven games (Disco Elysium, Night in the Woods, Spiritfarer) and cozy sims (Stardew Valley).
- **Secondary:** players who grew up in addicted or unstable homes, and players drawn to witchy and supernatural coming-of-age stories.
- **Rating target:** Mature (ESRB M / PEGI 16 range, to confirm). Alcohol use, verbal abuse, poverty and parentification are shown directly.

### 3.3 Genre

**Narrative life sim with an identity-building system.** It borrows farming-sim structure (a calendar, daily choices, relationships) and Disco Elysium's idea that the character is what the player chooses to internalize.

**Comparable games:** Disco Elysium (identity, inner voices), Night in the Woods (tone, small town), Spiritfarer (ghosts with stories, grief), Citizen Sleeper (dice and a tight daily budget), Persona (time pressure), Stardew Valley (structure).

### 3.4 Setting

The real world, summer 2001 (decision 89), shown loosely through objects rather than history. A rundown ranch outside **Cobble Creek**, a small mountain town. Nearby is **Alder Hollow**, a once-popular mountain resort in the pines, with spring-fed pools, that is now crumbling, and a developer wants to buy it out. The world is grounded; the ghosts are the one thing never explained.

### 3.5 World structure

An **open hub** of three main areas, reached by walking, biking or getting a ride:

- **The ranch:** home. Inside are the kitchen, living room, bathroom and halls, plus the teen's room with its ritual space. Outside are the yard, barn, stable, water tower and trampoline.
- **Cobble Creek (town):** a small shopping mall with a grocery store, hair salon and pizza place, plus the video store, liquor store, gas station, post office and elementary school. Small-town eyes that half-see what's happening at home.
- **Alder Hollow (resort):** escape, friends, summer activities and the ghosts. The place you're trying to save. Also on the map: the woods trail and the creek between the ranch and Alder Hollow, Lilith's double-wide out on open land, and the mountain grade toward the valley.

### 3.6 Player

Single-player. One teen with a light character creator: name, appearance, pronouns. The backstory is fixed (Section 7). Who the teen *becomes* is shaped by play: ghosts, habits, relationships and choices.

### 3.7 Core loop

**Every day: survive the house, escape to Alder Hollow, bring something back, write it down.** Home is a pressure cooker with things to do *and* people tearing you down while you do them. Alder Hollow is the progress loop, the "farm." Night is private: messaging Lilith, the spellbook, rituals and eBay.

| Time of day | Where | What the player does | What's at stake |
| --- | --- | --- | --- |
| **Morning** | Home | Read the house: who's hungover, what's broken, what's missing, warning signs. Feed yourself. Deal with last night's damage. Then ranch time: water the herbs, do the day's workbench step, clear a pile (5.8). | Mom's mood, Spirit; the family's needles (5.6) |
| **Afternoon** | Alder Hollow or town (both on foot) | Alder Hollow: the job board, restoration projects, salvage, Lilith, ghosts. Town: grocery store, post office (eBay shipping), video store. Clearlake, if Mom will drive: Friday therapy, the dump (cans, salvage). | Money, Revival, Lilith, the ghosts |
| **Evening** | Home | Dinner (Mom cooks if she's able; otherwise you do), the family scene (needles, Mom's confidences), the drinking-night roll, damage control, staying out of Bruce's way. Or skip all of it for bingo at Alder Hollow (5.13.3) | The house, Mom, Spirit |
| **Night** | Your room | Write in the spellbook (the day's reflection), message Lilith on AIM or list eBay finds on dial-up (if the phone line is free), a ritual, sneak out, or sleep | Spirit, Lilith, ghosts, money |

**Every day ends with something that moved:** a repair one step closer, herbs growing, a zone cleared, money in your stash, Lilith's reply, an eBay auction ticking down. That's the Stardew "one more day" pull, built from a teenager's life.

**Goals at three time scales:**

| Scale | The player is working toward |
| --- | --- |
| Today | Getting fed, getting through the needles with Spirit left, earning something, getting out |
| This week | The jar's Saturday share (or the risk of holding back), one Alder Hollow project, a ride to the Clearlake dump, Friday therapy (what the week meant) |
| The summer | Revival 60+ by July 8; a summer that had some fun in it; the ghosts' stories; who you become |

#### 3.7.1 Loop map

**Home drains what you spend on escape, and Friday decides which changes stick.** Balancing loops hold a value steady. Reinforcing loops grow it until something stops them.

&#91;embedded content: core loop · what the day spends and what it brings back\]

| Loop | Type | How it runs | What stops it |
| --- | --- | --- | --- |
| The day | Balancing | Hours go to home, money, progress or yourself | Bedtime; 13–14 hours a day |
| Spirit and Body | Balancing | Home and work drain them; friends, food, sleep and hobbies refill them | Breakdowns at 0 |
| The coping spiral | Reinforcing | Low Spirit brings a habit, which raises Reliance, which brings more offers and weaker relief | Friends, rituals and therapy |
| The ranch | Reinforcing | Clearing gives salvage, repairs give money and tools, and tools speed up clearing | Daily hours and rides to town |
| Alder Hollow | Reinforcing | Projects open jobs and bring people back, which fund more projects | The buyout on day 28 |
| Who you become | Reinforcing | Actions earn points, Friday settles them, and new levels open options and ghosts and raise your odds on checks | Point limits, voice caps and shadows |
| The drinking cycle | Not player-controlled | Pressure builds, a night breaks, and pressure falls | Nothing you do moves it by more than about 20% |

### 3.8 Look & feel

**Look:** 16x16 top-down pixel art (LimeZu Modern series), a warm summer palette with lived-in clutter at home. Ghosts are drawn in a distinct, faded style so they read as "other" at a glance.

**Feel:** comforting on the surface, heavy underneath, and quietly eerie at night. Mundane details (Bruce's ashtrays, empty fridge, the shutoff notice) carry the story.

## 4. Gameplay

### 4.1 Objectives

The player juggles **four threads**, and no single one is "the" goal. The tension between them is the game. The two the player is reaching for are saving Alder Hollow and being a teen (decision 93); the house pulls against both.

| Thread | What the player is trying to do | Measured by |
| --- | --- | --- |
| **Find yourself** | Build an identity in spite of home | Ghosts taken in, habits, friendships, Spirit trend |
| **Be a teen** | Get a real summer in spite of home: Lilith, hobbies, bingo, the trampoline, sneaking out | Teen time (5.0) |
| **Hold the family together** | Keep the house running through poverty and drinking | Household state, Mom's mood, money, utilities on or off |
| **Save Alder Hollow** | Help the resort survive the buyout on day 28 (Sun, Jul 8) | Alder Hollow Revival score (5.13) |

> Design note: the threads should collide on purpose. The resort's big night falls on a drinking night. Mom needs you the same afternoon Lilith does. Therapy is the one place the player can talk about all of it.

### 4.2 Progression

There's no overall character level; each voice has its own (5.3). The teen progresses along two tracks:

- **Who you are:** ghosts you've internalized (Section 5.3). This is the Disco Elysium-style core.
- **How you cope:** healthy coping (friends, hobbies, rituals, therapy) versus unhealthy coping habits (5.5). Over the summer this tips the teen toward an emotionally strong ending or a dark one.

Relationships with Mom, Bruce, friends, the therapist and the resort folk run alongside.

#### 4.2.1 The 4-week arc

Four phases, one a week: Honeymoon, Cracks, Parentified, then Breaking point and resolution, with the crisis night on day 24. The week-by-week plan is in 11.5. The 12-week plan is in Summer calendar.

### 4.3 Play flow

The first week is the tutorial (9.3). After that, each week gives the player one scripted home beat, one therapy session, one or two resort or Cobble Creek events, and open hours in between. Players can't meet every need, and the game is tuned so that letting something slip is a real choice, not a failure state.

### 4.4 Difficulty

**One difficulty, tuned for story.** There is no game over. Pressure comes from limited hours, Body, Spirit and money. Accessibility options: gentler Spirit drain, and a toggle that softens the harshest scenes (7.6).

## 5. Mechanics & systems

Content stays data-driven: a new ghost, need, request, recipe or quest should be a `.tres` file, never a code change. Section 10 lists what has to change in the current build.

### 5.0 Parts list

**These are the values the game tracks, and every hidden one needs an in-world signal.** Each row is one place to check before adding a new value. Starting amounts are in 5.17.

| Part | Range | Shown? | Changed by | How the player reads it |
| --- | --- | --- | --- | --- |
| Spirit, Body | 0–100 | Yes | Actions, food, sleep, needles | HUD meters |
| Money, stash | Dollars | Yes | Earning, the jar, searches | HUD, your hiding place |
| The jar | Dollars | Yes | Paying in, drinking nights | The coffee can and fridge calendar |
| Four voices | Levels 1–6 | Yes | Points that settle on Friday | Spellbook, new dialogue options |
| Four shadows | 0–6 | Partly | Coping habits, empty Spirit, therapy | The voice's lines turn dark |
| Reliance | 0–100 | Hidden | Coping habits, healthy coping | Relief text weakens, offers come more often, Eli names the pattern |
| Burnout | Breakdowns in 14 days | Hidden | Breakdowns, recovery days | Meter caps visibly drop, Lilith's worried notes |
| Drinking pressure | Open | Hidden | Money, fights, sober days | Sight's warning signs in the house |
| Mom's mood | 0–100 | Hidden | Mess, talking back, Bruce | Her tone, the morning read |
| Teen time | Hours | Hidden | Hobbies, Lilith, bingo, the trampoline, sneaking out | The spellbook's day summary; feeds the Self slide (7.5.1) |
| Bruce's stance | Cold to hostile | Hidden | Branch point, money | How he treats you and the jar |
| Revival | 0–100 | Yes | Projects, people, ghosts, fund | The resort changes; a tally on the job board |
| Bonds (Lilith, Eli, Kevin) | Ranks 0–4 | Yes | Time, honest sessions, asks | The People page in your spellbook |
| Ghosts (Elsie, Tracy) | Not drawn, drawn, internalized, laid to rest | Yes | Voice levels, rituals, story beats | The ghost journal |
| Counter-thoughts | One per reframe | Yes | Therapy reframes | Spellbook, and an option in confrontations |
| Ghost clues | Count per ghost | Yes | Exploring, photos, the hoard | Ghost journal, and the bonus on the confrontation check |
| Times caught hiding money | Count | Hidden | Searches that find money | The punishment gets worse each time |

### 5.1 Time: a clock that moves when you act

**The day is a budget of hours, spent however the player chooses.** The clock runs from wake-up to bedtime but never ticks on its own: it advances only when you do something. It's turn-based and calm, with real choice. Hours spent on one path (rituals, work, Lilith, hobbies) are hours not spent on the others, and that trade-off is how the player shapes who the teen becomes.

**Action costs (tuning):**

| Cost | Actions |
| --- | --- |
| **Free** | Walking around the house, reading the house, short talks, checking the jar or calendar |
| **15–30 min** | Water herbs, eat, write in the spellbook, a quick look at the hoard |
| **1 hour** | A workbench step, a ritual, an AIM or eBay session on dial-up, the Game Boy, the trampoline, listening to Mom |
| **2 hours** | Clear a pile, a job-board shift, salvage at Alder Hollow |
| **Travel** | Walk to Alder Hollow 45 min (bike 20 min); to Cobble Creek 30 min (bike 12 min); to Clearlake by car only, about 45 min each way (if Mom agrees) |

**Fixed anchors** frame each day:

- **Wake-up:** 7 AM, later after a short night.
- **Dinner, 6 PM:** the family scene; skipping it has a cost.
- **Night:** on drinking nights, things start around 9 PM.
- **Bedtime, midnight:** the latest normal bedtime. Going to bed by 10 PM gives the full 9 hours, and each hour later lowers tomorrow's Body cap (5.17).

That leaves about **13–14 hours of choices a day: roughly 8 to 12 actions and about 10 real minutes of play.** The four parts of the day (Morning, Afternoon, Evening, Night) remain as times of day, not as slots.

**No dead days.** Family events change *which* options are open, never *whether* there are options. On days Mom is up and cooking, you get those hours back; those are the good days. On days Bruce is guarding the garage, the hoard is closed, but the crops, the yard, Alder Hollow, hobbies, Lilith and the trail are always open. The one exception is being caught hiding money a fourth time (5.10.2).

**Code:** `GameClock` already has `advance(minutes)`. The real-time tick is turned off, and every action calls `advance`.

### 5.2 Spirit and Body

Two meters, matching a teenager's development: **Spirit** is the inner life (mood, self-esteem) and **Body** is the growing body (sleep, food, growth). Both run 0 to 100.

|  | **Spirit** (emotional) | **Body** (physical) |
| --- | --- | --- |
| **Drained by** | Needles, drinking nights, caretaking Mom, listening to her confidences, unmet needs, hallucinations | Clearing, hauling, picking, biking, salvage; skipped meals; short sleep |
| **Restored by** | Lilith, Alder Hollow friends, hobbies, rituals, therapy (a lot); coping habits (fast, at a hidden cost: 5.5) | Food (nobody cooks for you, so you have to find it); sleep, which resets Body to that night's cap |
| **When it's low (under 25)** | Calm options lock; impulsive and angry options appear; hallucinations grow (5.2.1); coping habits tempt you | Physical actions take 50% longer; Grit checks −1; cranky options |
| **Teen development** | Mood swings and self-esteem tied to how others treat you | **Sleep:** a teen needs about 9 hours, so each hour short lowers tomorrow's cap. **Growth spurts:** one or two random weeks when hunger doubles. |

#### 5.2.1 Hallucinations: the shadows

As Spirit falls, the teen's mind starts to turn on them, like Don't Starve's sanity meter. These are the **shadows**, and unlike the ghosts they're clearly the teen's own mind.

| Spirit | What happens |
| --- | --- |
| 50–30 | **Whispers:** shadow lines in the HUD in the voices' dark forms ("They'd be better off without you") |
| 30–15 | **Distortions:** the house warps. Halls stretch, Bruce's guitar plays from an empty room, the jar looks full and then empty. Ghost lines may lie. |
| Under 15 | **Confrontations:** a shadow version of a ghost blocks your way and voices a distorted thought **built from what you've done so far** |

**Confrontations draw on the player's own history.** Each one is a negative thought pattern from CBT (cognitive behavioral therapy), aimed at something real:

| If you've... | The shadow says | Thought pattern |
| --- | --- | --- |
| Been left alone on a bad night while Mom was out | Shadow-Elsie: "Nobody comes back for kids like us." | Overgeneralization |
| Been caught hiding money | "Thief. That's all you are." | Labeling |
| Leaned on coping habits | Shadow voice: "It's the only thing that helps. Just one." | Emotional reasoning |
| Had Lilith not return your feelings | "Nobody will ever want you." | Overgeneralization |
| Worked yourself to the bone | Shadow voice: "If you stop, it all falls apart." | Catastrophizing |
| Thought about leaving Mom | Shadow-Tracy: "Go. She won't even notice." | Mind reading |
| Heard Mom say you're the reason Dad's gone | "She's right. You did this." | Personalization |

**Answering a shadow:**

- **Accept it:** the shadow wins. The voice's shadow grows and Spirit drops.
- **Fight it:** a Nerve check. It costs Spirit either way, but a win pushes the shadow back.
- **Reframe it:** use a **counter-thought** earned from a therapy reframe (5.3.1). It always works if you have the right one, restores a little Spirit, and shrinks that voice's shadow. Therapy literally arms you against your own mind.

#### 5.2.2 Breaking: the walk home

**When Spirit or Body hits 0, whatever you're doing stops, and you have to get yourself home.** Nobody carries you. That's the point: there's no one to carry you.

- **The activity ends where it is.** A half-done job is paid for the hours worked, an unfinished pile stays half cleared, and a repair step is wasted.
- **The walk home is a short playable sequence (2–4 minutes)** on the real map, but distorted:
  - **Spirit at 0:** the world drains of color, and paths stretch and loop. Ghosts from the past line the trail, along with memories of Dad's house and the family's voices. Each hallucination plays a **confrontation** from your own history (5.2.1): accept, fight or reframe. Accepting a shadow makes the path loop back (a longer walk). Reframing opens the way and lights it.
  - **Body at 0:** no hallucinations unless Spirit is also low. Your vision blurs, you move slowly, and you stop to rest. A passerby may help (Kevin on the trail at bond rank 2 or more).
  - **Both at 0: the police bring you home.** You don't make it. A sheriff's deputy finds you on the roadside or the trail, confused and half-hallucinating, and drives you home in the back of the cruiser. The shadows ride with you. It's the one breakdown you can't walk off, and it has real consequences (5.2.4): a deputy at the door seeing the state of the house (and maybe Mom), and a furious Mom: "You brought cops to my house."
- **If you're in town,** you can't walk it in this state. Find the **payphone** and call home. Mom might come, angry or sweet depending on the day; she might not answer; or Bruce answers. While you wait at the curb, the shadows come anyway. At Kevin's bond rank 2 or more, you can call Alder Hollow instead, and Benny comes down in his old truck.
- **How the walk goes shapes the sick day:** each reframed confrontation shortens it and shrinks a shadow, and each accepted one lengthens it.

At the door, the teen goes straight to bed and the **sick day** begins.

#### 5.2.3 The sick day

**A sick day is a short, room-bound chapter (about 4–6 minutes of play), not a blank screen.** The clock still advances on actions, but you can't leave your room without an effort. It runs through the rest of today and until about noon tomorrow (shorter if the walk home went well).

| From bed you can... | Cost | What it does |
| --- | --- | --- |
| **Sleep** | 3 hours | The main recovery. Each sleep triggers a **fever dream** (below). |
| **Listen through the walls** | 30 min | Eavesdrop on the house: Mom on the phone, a fight about money, Mom asking Bruce whether you're "really sick." Sight reveals more. It's a source of story and warnings ("there's no food in the house"). |
| **Game Boy, a book, the radio** | 1 hour | A little Spirit; no Body |
| **Write in the spellbook** | 30 min | Spirit. Her next note is warmer if she knows you're sick. |
| **Talk to a ghost** at the bedside | 30 min | Internalized ghosts sit with you. This is where their personal stories deepen most. |
| **Get up anyway** | Spirit, Body | Needed if Mom needs you on a drinking night. It costs recovery, but it's the parentified choice. |

**Fever dreams** are short playable vignettes that unlock **backstory you can't get anywhere else:**

- **Memories of Dad's house:** the good days, his drinking, and the night custody ended. They play in order across the summer. **Sick days are not the only way to see them:** a calm night's sleep after a ritual or a good day also brings the next memory, softly. On a sick day the same memory comes as a fever dream: darker, with more detail, and harder to sit through.
- **The ghosts' last days,** seen from inside: Elsie on the sleeping porch, Tracy packing her bag.
- **When shadows are high,** dreams turn into nightmares, the same confrontations in dream form, with one more chance to reframe.

**Visitors at the door:**

- **Mom** mostly says "You're faking." Rarely, after a drinking night, she sits on the bed and apologizes for everything, which is worse.
- **Bruce** never comes.
- **Lilith's** spellbook waits at the hollow alder with a get-well note in the margin, since she never comes to the house.

**When you wake up,** Spirit and Body are partly restored (depending on how much you slept, and on the walk home), and the house shows what it went through without you.

#### 5.2.4 Pushing too far: burnout

*v1.0 uses only the first row and the police row below. The higher tiers are Later (11.4).*

**One sick day is a hard lesson. Repeated crashes are a spiral.** A hidden **Burnout** track counts breakdowns over the last 14 days.

| Breakdowns in 14 days | Consequence |
| --- | --- |
| **1** | The sick day itself. Needs pile up, one crop step is lost (a repair's glue cures crooked, herbs wilt), and a Alder Hollow shift goes to someone else. |
| **2** | **Caps drop:** Spirit and Body can only refill to 80 for a week. Shadows grow twice as fast. Coping habits are offered more. Mom's "faking" needle becomes daily. |
| **3 or more** | **Burnout week:** caps drop to 60, all physical tasks are slower, a ghost you internalized starts speaking only in its shadow form, and Lilith writes "I'm worried about you." Each further crash adds Reliance. |
| **Any police pickup** | Everything above, plus a day in your room and a week of doubled needles |

**Recovery:** Burnout falls by one for every 4 days without a breakdown. Therapy, a full night's sleep and a day with Lilith speed it up.

**Why it's balanced:**

- **The repair is real:** a sick day gives partial recovery, unique scenes and backstory.
- **The consequences are real:** lost hours, crop setbacks, needles, and lower caps if it happens again.
- **Backstory isn't a reward for crashing**, since good nights bring the same memories more gently. Players who crash learn the lesson the teen has to learn: you can't carry everything, and running yourself into the ground costs you the summer you were trying to have.
- **The Self epilogue tracks it:** a summer of repeated burnout pulls the ending toward the dark path.

### 5.3 Inner voices and ghosts: the attribute system

**The teen has four inner voices from the first minute of the game. They are the attributes.** Like Disco Elysium's skills, they speak up in dialogue, offer options, and pass or fail checks. The ghosts don't replace them; each ghost is what its voice looks like once it has a face. So the system works on day 1, and the ghosts arrive as the voices grow.

| Voice | What it is | Its ghost | Shadow side (when it goes wrong) |
| --- | --- | --- | --- |
| **Sight** | Noticing, intuition, reading people and signs, the spiritual | Elsie, the girl at the springs | Paranoia and isolation: "everyone's lying" |
| **Grit** | Working, fixing, providing, enduring | Tracy in v1.0 (Ray later) | Numbness and overwork: "just keep going" |
| **Heart** | Empathy, caretaking, keeping the peace | Elsie in v1.0 (June later) | Despair: "close the curtains" |
| **Nerve** | Defiance, risk, standing up, getting out | Tracy, the girl on the grade | Recklessness and running: "leave them" |

#### 5.3.1 How voices grow

**You become what you do.** Activities and dialogue choices are tagged with a voice. Each day, your first 2 activities of 1 hour or more earn their voices a point, and each scripted choice earns its voice a point (about 5 a week). Free and short actions earn nothing.

| You do this | Voice it grows | It also changes |
| --- | --- | --- |
| Act on what you read in the house, take photos, explore, do rituals | Sight | Spots drinking signs; ghost discovery |
| Work jobs (Alder Hollow board, blackberries, cans), salvage and restore Alder Hollow, keep the house running | Grit | Money, Revival, the house |
| Cook for the family, caretake Mom, keep the peace at dinner | Heart | Mom's mood |
| Sneak out, refuse a request, stand up to Bruce, talk back | Nerve | Freedom; family trust drops |
| Dialogue choices in events (each option is voiced, e.g. "\[Nerve\] Tell Bruce to back off") | That voice | The scene's outcome |

- **Start:** every voice is at level 1. In the opening, the player answers "How did you get through living with Dad?", which gives one voice +1. That's the teen's starting personality.
- **Levels 1 to 6.** About 3, 7, 14, 26 and 42 points reach levels 2 through 6.
- **Points settle on Friday.** A week's points are "raw" until the Friday review (5.9), where you choose what the week's biggest moments meant. A **reframe** moves a moment's points to a different voice ("I didn't run because I was scared, I ran to get help"). That's the core idea of real therapy as a mechanic, and it works like spending talent points. Each reframe also gives the teen a **counter-thought** to use against the shadows (5.2.1). If therapy is missed, points settle Sunday night with no review.
- **Voices never go down. Their shadow can go up.** Each voice has a shadow meter, 0 to 6:
  - **It grows from:** coping habits (5.5) and acting while Spirit is empty.
  - **It shrinks from:** therapy reframes and friends.
  - **When a voice's shadow is at or above its level, it speaks in its shadow form.** Its lines turn dark and a failed check raises that shadow by 1 (5.3.2). The dark ending is the shadows taking over.

#### 5.3.2 Checks

- **Passive:** if a voice is high enough, an extra line appears. For example, Sight 3: *"There's a paper bag in Bruce's truck."*
- **Active:** roll 2d6 and add the voice's level and any modifiers. Meeting or beating the difficulty passes. Double sixes always pass, and double ones always fail.

**Checks are how who you've become decides what happens.** Every active check shows the voice and your chance before you commit, such as \[Nerve 58%\], so a failure feels like a risk you took.

| Kind | How it plays | Can you try again? |
| --- | --- | --- |
| **Quick** | A result line in the text, with no dice screen. For things that happen often. | Yes, whenever it comes up |
| **Scene** | Two dice roll on screen. | After that voice levels up, or when the moment comes around again |
| **Red** | The same screen, marked in red. For moments that decide the story. | No, you get one try |

**Difficulty and your chance of passing (before modifiers):**

| Difficulty | Level 1 | Level 2 | Level 3 | Level 4 | Level 5 | Level 6 |
| --- | --- | --- | --- | --- | --- | --- |
| 7, easy | 72% | 83% | 92% | 97% | 97% | 97% |
| 9, medium | 42% | 58% | 72% | 83% | 92% | 97% |
| 11, hard | 17% | 28% | 42% | 58% | 72% | 83% |
| 13, very hard | 3% | 8% | 17% | 28% | 42% | 58% |

Most checks sit at 7 or 9 so a new player has a real chance. Use 13 only for something the player has clearly chosen to reach for.

**Modifiers:**

| Modifier | Effect |
| --- | --- |
| Spirit 70 or more | +1 |
| Spirit 30 or less | −1 |
| Body under 25 | −1 on Grit checks |
| Something you learned in play, such as a clue or a Sight read | +1 each, up to +2 |
| Bonds (5.7.1) | Lilith at rank 4 and Eli at rank 3 each give +1 on the crisis night's red check |

If a voice is in shadow form, a failed check also raises that shadow by 1.

**A failed check always moves the story.** Each one has its own written outcome that changes something, so nothing just says "you failed." No check can block the ending or lock a ghost's story. If a check guards a story beat, failing still gets you there, by a worse road.

**Where checks happen:**

| Moment | Voice | Difficulty | Kind | Pass | Fail |
| --- | --- | --- | --- | --- | --- |
| See what's under a needle | Sight | 7 | Quick | −1 Spirit, and you learn the reason | −5 Spirit |
| Talk back to a needle | Nerve | 7 | Quick | −4 Spirit | It escalates: −8 Spirit |
| Steer Mom away from oversharing | Sight | 9 | Quick | You get out with no Spirit loss | You're stuck listening: −5 Spirit |
| Save a repair after a skipped day | Grit | 7 | Quick | The day isn't lost | The repair slips a day |
| Spot what a find is worth | Sight | 9 | Quick | You learn its true value | It looks like junk |
| Keep a ritual hidden | Sight | 7 | Quick | Nobody notices | Someone walks in: a fight and −5 Spirit, but the ritual still counts |
| Ask Mom for a ride on another day | Heart | 7 when she's warm, 9 in between, 11 when she's mean | Scene | She drives | She says no, or says yes if you sit and listen first |
| Get Mom to drive to therapy after a drinking night | Heart or Nerve | 11 | Scene | She drives | You miss the session, unless Benny can take you (5.10.1) |
| Sneak out at night | Nerve | 9 | Scene | You're out unseen | You're caught at the door: a needle, and Mom's mood −5 |
| Take from Bruce's hoard | Nerve | 9, or 7 with Sight 3 or more | Scene | You get the item | He notices (5.8.3) |
| Stay for Bruce's song | Heart | 9 | Scene | He plays you one song: his crack | He shuts the door, and you can try the next time he plays |
| Fight a shadow | Nerve | 9 | Quick | You push it back | It still costs Spirit, and the shadow stays |
| Win over a donor | Heart | 9 | Scene | They give salvage | They say no, and you can ask again later |
| Find a hidden part | Sight | 9 | Scene | The project step gets the part | You spend the hours and find nothing |
| Salvage the fenced Mayacamas lot | Nerve | 11 | Scene | You get the salvage | You're run off with nothing |
| Bring a regular back at bingo (one try a week) | Heart | 9 | Scene | They come back: Revival +3 | Not this time, and you can try next week |
| Haggle with a guest | Heart or Nerve | 7 | Quick | The price goes up 25% | They pay the listed price |
| Confront a ghost's lie | Elsie: Sight or Heart. Tracy: Nerve or Grit | 11 | Scene | They admit the truth | They change the subject. Each clue you've found gives +1, and the ghost can still be internalized |
| Stop Mom on the crisis night | Nerve or Grit | 11 | Red | You get the keys (7.2.1) | You get in the car with her (7.2.1) |
| Speak at the buyout meeting | Your strongest voice | 11 | Red | The room turns: Revival +5 | They hear you out, and the vote stands on what you've done |

**No check can change** whether Mom drinks tonight, whether she gets better, whether Lilith returns your feelings, whether the ghosts are real, or whether Mom lives. Those stay out of the player's hands on purpose (5.15, 7.2.1).

#### 5.3.3 When the ghosts arrive

- **A voice that reaches level 3 draws its ghost.** This is the only arrival rule. The ghost shows itself briefly that night, then waits at its Alder Hollow area.
- **Demo exception (decision 96):** in the demo only, Elsie arrives on day 7 whatever the voices are, so her loop (days 8–12) always plays. The level-3 rule holds in v1.0.
- **v1.0 has two ghosts for four voices.** Elsie answers Sight or Heart. Tracy answers Nerve or Grit. The first voice in each pair to reach level 3 draws that ghost.
- **Ghosts come in the order you build your voices.** A focused player usually draws one at the end of week 1 and the other in week 2 or 3, if they use that pair's voices at all. A player who stays in one pair can finish the summer with one ghost. A player who spreads out usually draws both in week 2.
- **Before a ghost appears,** its voices speak as plain inner voices (italic text, no portrait). Once you meet the ghost, the voice that drew it speaks with their face and personality.
- **Internalize (night ritual, then locked in on Friday):** the cap of the voice that drew the ghost rises from 4 to 6, and you gain the ghost's gift and cost (8.4). You don't need to know their truth first, so you can take in a ghost with their lie intact. Once you know a ghost's truth, its voice speaks more honestly.
- **Lay to rest:** the voice stays capped at 4 with no gift, but its shadow resets to 0 and can never grow again. Its Alder Hollow area heals (5.13). In v1.0, the choice for each ghost is internalize or lay to rest.

**Other attributes:** Spirit (daily state, 5.2), money, relationships (5.7) and Revival (5.13). Hidden: Reliance (5.5) and drinking pressure (5.15). The build's homeschool system (subjects, grades, the answer key, Honesty) is cut, because it's summer.

### 5.4 Rituals & witchcraft

The ritual space is a corner of your room that grows over the summer: candles, herbs, Lilith's tarot deck, found tokens.

- **Sources:** your friend (practice, items, witch culture of the time like *The Craft* and *Charmed*) and the therapist, the only adult who treats it as a healthy way to express yourself.
- **Rituals:** take in a ghost, release a ghost, protection for the house (fewer needles for a day), calm (restores Spirit), and seasonal rites tied to story beats.
- **Ingredients:** herbs from your own planters (5.8.2), candles from the grocery store, tokens found at the resort, or things taken from home. Taking from home is noticed.
- **Risk:** caught by Mom or Bruce means a fight and lost Spirit.

### 5.5 Coping habits: the dark path

Habits are offered as relief when Spirit is low. Each one restores a lot of Spirit right away and adds to a hidden **Reliance** track.

| Habit | Offered when | Fast relief | Hidden cost |
| --- | --- | --- | --- |
| Sneaking Bruce's beer | After a drinking night | Big Spirit boost | Reliance up; Heart's shadow grows; risk of being caught |
| All-nighters | Low Spirit at Night | Spirit up tonight | Lose tomorrow's Morning |
| Isolating (skip everything) | Any time | Spirit up a little | Relationships fade; needs pile up |
| Lashing out at Mom | After a needle | Spirit up | Mom's mood crashes; mirrors Bruce |

As Reliance rises, habits are offered more often and give less relief, the classic tolerance curve. It is shown honestly and never glamorized. Healthy coping (friends, hobbies, rituals, therapy) lowers Reliance over time. **Reliance plus your internalized ghosts decide whether the epilogue shows an emotionally strong young adult or one following their family.**

### 5.6 The house: needs and needles

**The house asks for everything and thanks you for nothing.** Its needs are concrete and visible. Meeting them never stops the criticism; it only takes away the family's ammunition.

#### 5.6.1 What the house needs

| Need | What the player does | If it's ignored |
| --- | --- | --- |
| **Yourself** | Nobody cooks for you reliably. Eat what Mom makes when she's able, make a sandwich before Bruce finishes the bread, buy your own food, or trade herbs at the lodge kitchen. | Going hungry lowers Spirit and makes checks harder. |
| **The morning after** | Water, aspirin and curtains for Mom; sweep the broken glass; get the bottles out before Bruce wakes | Mom stays in bed longer and wakes up meaner |
| **Mom's confidences** | Late at night she treats you as her best friend: her "dates," money, Bruce, her regrets. Listen \[Heart\], steer it away \[Sight check\], or leave \[Nerve\]. | Listening drains Spirit and lifts Mom's mood. Leaving leaves her hurt and cold, and leaves you guilty. |
| **The mess** | Dishes, ashtrays, empties, laundry; the old chore data, now visible mess props | Needles get sharper and more frequent |
| **Damage control** | After a bad night: clean up, get Mom to bed, stay out of Bruce's sight | Mom's mood, Spirit |
| **Bills and water** | The jar, the fridge calendar, the power bill (the well pump is electric: no power means no water) | A shutoff, then no showers. Townies notice. |
| **The phone line** | One landline. Mom's calls come first; dial-up (AIM, eBay) and calling for help need it free. | A missed eBay listing; in a crisis, no line |

**Bruce's territory:** the barn workshop, his recliner, his guitar and his tools are off limits. He refuses all help ("you wouldn't understand it"). Getting caught in his space on a bad night is the most dangerous thing in the house, so evening movement becomes light stealth: know where Bruce is.

#### 5.6.2 Needles: the family as a bully system

**Everyone at home criticizes everything you do.** Any action at home, and sometimes just walking into a room, can draw a **needle**: a short, sharp line from Mom or Bruce. Each one is a quick exchange, answered by one of your voices:

| Response | Voice | Effect |
| --- | --- | --- |
| **Take it** ("Sorry, I'll redo it") | Heart | Smooths things over. Spirit takes the hit, and your shadow grows if you take it too often. |
| **Talk back** | Nerve | Less Spirit loss now, but it can escalate (Bruce is dangerous to escalate with) |
| **Tune out**, keep working | Grit | Blocks most of the damage; overuse grows numbness (Grit's shadow) |
| **See what's under it** | Sight | On a passed check you see the real reason ("She's scared about money"), which takes almost no damage and gives insight |

| Who | Style | Typical needle |
| --- | --- | --- |
| **Mom** | Best friend and scapegoat: you're her confidant on good nights and the one to blame on bad ones. Hot and cold, praise that turns into blame. When she's drunk: "You're the reason your dad's gone." | "You're the only one who gets me. So why can't you do one thing right?" |
| **Bruce** | Contempt; treats you as beneath him | "Don't touch that. Go do whatever it is you do." |

**The rule that matters:** how often needles come depends on the critic's state (hangover, money, mood), not on how well you did. Unmet needs give them more ammunition, but doing everything right never makes it stop. Players learn what the teen has to learn: it isn't your fault.

### 5.7 Family meters

- **Mom's mood (built):** 0 to 100 with tiers from Warm to Mean. Lifted by a clean house, you listening to her, and Bruce being away. Dropped by mess, talking back, and Bruce being around. A **random drinking model (5.15)** sets which mornings she's hungover or passed out.
- **Bruce:** a Stance from cold to hostile (set by the calendar's branch points), plus temper and mess. Home some days, away at gigs on others.

#### 5.7.1 Bonds: Lilith, Eli and Kevin

**The three people who choose you each have a bond rank from 0 to 4, shown on a "People" page in your spellbook.** Points come from spending time, telling the truth and meeting what each person needs, so every point costs hours you could spend at home or at work. Bonds never fall: people outside the family don't punish you for being overwhelmed. Ranks arrive at 3, 6, 10 and 15 points.

| Person | Earn points | Rank 1 | Rank 2 | Rank 3 | Rank 4 |
| --- | --- | --- | --- | --- | --- |
| **Lilith** | An afternoon together +2; a spellbook swap +1; an ask +3 | Messaging her gives +5 Spirit, not +4 | Each herb harvest gives one extra bundle | Sleepovers open, and her postcard reaches the final scene | +1 on the crisis night's red check |
| **Eli** | A session +2; using every card +1; an ask +3 | Therapy gives +4 more Spirit | A reframe also lowers a second shadow by 1 | He writes his home number on your card: you can call him from the payphone, and you get +1 on the crisis night's red check | At the final session, one shadow drops to 0 |
| **Kevin** | Your first day at Alder Hollow each week +1; a finished restoration step +2; an ask +3 | He shows you a shortcut: the walk there takes 35 minutes | He picks you up on the walk home after a breakdown, and Benny starts giving you lifts | He talks about Tracy, if you haven't reached her crack through the photo (8.4.4). If you have, he starts saving you the easiest job on the board: your shifts cost 6 Body, not 12. | He works beside you: restoration steps take 5 hours |

**Asks:** nobody here buys presents. Each person mentions something they need, and it goes on their page in your spellbook. You find it in the junk piles or Bruce's hoard, fix it at the workbench if it's broken, and bring it to them for +3 and a short scene. Each person has 3 asks, and the next one opens at ranks 1, 2 and 3, so you have to spend time with someone before they ask. Asks have no deadline and no guessing. Sight 2 or more marks piles that hold an item you need. Items from the hoard follow the rules in 5.8.3, so helping someone may mean stealing from Bruce.

| Person | First ask | Second ask | Third ask |
| --- | --- | --- | --- |
| **Lilith** | A heat lamp for a tarantula tank (a lamp repair) | A mended buckle for Ola's halter (car graveyard scrap) | A radio for Ola's stall (a transistor radio repair) |
| **Eli** | His broken window bird feeder (workbench) | An old book of local stories (the hoard) | The 1911 springs brochure for his shelf (the hoard) |
| **Kevin** | Your socket set for the lodge pipes (the hoard). Giving it to him means losing it. | A part for his old truck (car graveyard) | A fixed chair for his porch (a chair repair) |

**The third ask pays off the theme.** When you bring it, Lilith or Eli says some version of "You didn't have to fix anything." It's the first time being useful isn't the price of being cared about. Lilith's scenes stay friendly: fixing her lamp says what the teen can't say out loud, and she thanks them as a friend.

**Expected ranks after 28 days (simulated before asks, which add up to 9 points each):**

| Play style | Lilith | Eli | Kevin |
| --- | --- | --- | --- |
| Balanced | 3 | 3 | 3 |
| Caretaker | 2 | 3 | 1 |
| Worker | 0 | 3 | 4 |
| Escapist | 4 | 3 | 2 |
| Coper | 0 | 3 | 3 |

### 5.8 The ranch: clearing, salvage and crops

**This is the game's farm.** In Stardew you clear debris, plant seeds, tend them over days and harvest. Here you **clear the junk and the hoard** for salvage, then turn that salvage into things that grow over days. Those are the "crops": **workbench repairs and herbs**. Mornings belong to the ranch, since it's summer and there's no school. The build's `School` system is removed (10.1).

**v1.0 has two crops:** workbench repairs and herbs. Jam needs July and August, so it's Later (decision 70).

#### 5.8.1 Clearing the ranch

Decades of junk surround the house, and Bruce's late parents' hoard fills the garage and attic. Clearing works like Stardew's debris: each zone has piles to sort. Every pile turns into **trash** (bagged to the roadside for a dump run), **cans and bottles** (money), **scrap metal** (sold by the pound at the dump), **salvage** (inputs for crops and Alder Hollow), or a **find** (eBay, history, a ghost clue).

| Zone | What's there | Clearing it gives | Opens |
| --- | --- | --- | --- |
| **The lean-to** (first goal, week 1) | Rotten boxes over an old workbench | Basic tools | **Your workbench** |
| **Front yard** | Tires, bottles, a dead washing machine | Cans, scrap, tires (planters) | The herb bed; the trampoline |
| **Car graveyard** | Three rusted cars, appliances | Scrap metal, bike and radio parts | Bigger repairs |
| **Creek bank** | Dumped junk in a blackberry thicket | Salvaged jars, scrap | **The berry patch**; a quiet spot (Spirit) |
| **Garage hoard** (Bruce's) | Boxes of his parents' things | Antiques, broken treasures, repair "seeds" | Big eBay value, at a risk (5.8.3) |
| **Attic** (Bruce's) | Letters, photos, his father's records | History and clues | The Bruce "crack"; ghost tokens |
| **The barn** | Bruce's workshop | Off limits | — |

**Tools are found or fixed, never bought:** gloves and bags at first, then a wheelbarrow (fixed at the workbench) that doubles each haul, a socket set and a glue clamp from the hoard, and a soldering iron from the car graveyard. Every tool speeds up clearing and repairs, like Stardew's tool upgrades. There's only one socket set, so if you give it to Kevin (5.7.1), you lose its speed boost for the rest of the summer.

#### 5.8.2 The crops

| Crop | Planting | Tending | Harvest | Rhythm |
| --- | --- | --- | --- | --- |
| **Workbench repairs** (main crop) | Put a broken salvage item on the bench | One step a day: strip, glue (dries overnight), sand, paint, rewire. A skipped day slows it; a Grit check can save a day. | Sell it (eBay, Alder Hollow guests, a roadside stand), furnish Alder Hollow (Revival), or keep it for your room (Spirit) | 1–7 days per item, all summer |
| **Blackberry jam (Later)** | Pick berries (2 hours at Alder Hollow or the creek) | Cook a batch in the kitchen in the evening, when Mom isn't in it (expect needles), in salvaged jars. It sets overnight. | Six jars a batch: the stand, the lodge kitchen, guests | July–August only |
| **Witch's herbs** | Cuttings from Lilith (rosemary, sage, lavender, mugwort) in tire planters and salvaged pots | Water every morning. In a power outage the well pump stops, so you have to haul water. | Every 3–5 days: ritual ingredients (rituals need herbs), and bundles to sell to Dot's bingo crowd or the restored bathhouse | All summer |

**Example repairs:**

| Item | Found in | Days | Best use |
| --- | --- | --- | --- |
| Lamp, wooden chair | Front yard, garage | 1–3 | Furnish Alder Hollow cabins (Revival) |
| Transistor radio | Car graveyard | 2 | Your room: music (Spirit), or eBay ($15) |
| Cast iron, Pyrex (just cleaning) | Garage hoard | 1 | eBay ($20–40); a Sight check spots the valuable ones |
| **A bicycle** | Car graveyard parts | 4 | **Independence:** faster trips to Alder Hollow, Cobble Creek and Lilith's place |
| Lodge jukebox | Alder Hollow (hauled to the ranch) | 7 | Restores the lodge stage (June's area) |

**Every morning has something to check:** the herbs, the repair at its current step, and a zone half cleared. That's the "one more day" pull, built from salvage.

#### 5.8.3 Bruce's hoard

Outside junk is fair game; Bruce calls it "crap." **The garage and attic are his parents' things, and therefore his.**

- **Taking from the hoard** is a Nerve check (5.3.2). At Sight 3 or more you can tell which boxes he keeps track of ("He counts those records"), which makes it easier.
- **Selling it on eBay** is theft, with big money and big shadow (Nerve's shadow grows).
- **If he notices:** he rages, searches your room (5.10.2), and confiscates your workbench tools for days.
- **Reading the attic letters** (no taking) is safe if you aren't seen. It's how you learn who Bruce was before the money ran out, and it can unlock his one crack.

Ghost tokens can turn up in the hoard. Bruce's family has been in the county for generations, and his parents kept everything: a 1911 Alder Hollow springs brochure, a 1974 steam-field newspaper clipping, and so on.

### 5.9 Therapy: the Friday review (weekly, required)

**Therapy is where you decide what the week meant.** It happens on Friday afternoons at Eli's office in Clearlake. It's court-ordered as part of the custody change, and Mom has to drive you. After a drinking night that takes a Heart or Nerve check (5.3.2). A missed session means no review that week, a call from the court, and a furious Mom.

**The Friday review:** Eli goes back over the week's biggest moments, shown as cards. Each card shows what happened and the voice points it earned, with two or three ways to read it. For example:

| The moment | How you read it | Where the points go |
| --- | --- | --- |
| You left Mom alone on Tuesday night | "I was scared" | They stay in Nerve |
|  | "I was protecting myself" | They move to Grit |
|  | "I was trying to get help" | They move to Heart |

- **How many cards:** one, plus one for each Eli bond rank (5.7.1).
- **What a new reading does:** this is a **reframe**. It moves that moment's points to another voice, gives you a counter-thought (5.2.1), and changes a line or two later in the game.
- **The limit:** only this week's points can move. Past weeks stay as they settled, so your choices stay permanent.
- **Cards you don't review** keep the points they earned.

**Therapy also:**

- **Settles the week:** all raw voice points lock in (5.3.1).
- **Locks in settling ghosts** (5.3.3).
- **Restores a lot of Spirit** and lowers shadows.
- **Encourages the witchcraft** as healthy self-expression, and from week 3 points you to **Alateen**: Tuesday evenings in a Cobble Creek church basement, for teens with a family member who drinks. (Later; not in v1.0.)

**What Eli hears:** in the first session he explains that what you say stays private unless someone is in danger. In v1.0 the teen keeps the details of home vague, so the cards are about what a moment meant, not a full account, and nothing gets reported. What adults find out and do about it is saved for later (5.16).

### 5.10 Economy

**Dollars, with poverty as pressure. The household runs on a coffee-can jar on the fridge, and the fridge calendar shows every bill before it's due.** The adults bring in little and spend it on drinking. The teen is expected to make up the difference, and every way of handling money costs something.

**Where the household money comes from:**

- **Mom:** a small, irregular income from sex work. It's never shown. She leaves for "dates" and comes back with cash on the counter. When she's flush, she puts a little in the jar and spends more, and drinking pressure jumps (5.15).
- **Bruce:** guitar tips and the occasional car job. He keeps what he makes and treats his work as too important to be bothered with a kid.

#### 5.10.1 How the teen earns

| Source | Where | When | How it works | Pay (tuning) |
| --- | --- | --- | --- | --- |
| **Alder Hollow job board** | Alder Hollow (on foot) | All summer | Short jobs (5.13.2). Take the wage, or donate it to the resort fund. | $5–15 a shift |
| **Blackberries** | Creek banks and roadsides | Later (July and August) | Pick wild blackberries (thorns: a Grit task). Sell them to the lodge kitchen, or at a weekend stand at the highway turnout. Jam made with Lilith sells for more. | $2–4 a basket; jam $5 a jar |
| **eBay reselling** | Finds anywhere; sold at home | All summer | Find items at the dump, in Alder Hollow's junk rooms and lost-and-found, or in the hoard. Sight spots what's valuable ("collectors want that Pyrex"). Photograph with your disposable camera, develop the film in town, list on dial-up at night when the phone line is free, wait for the 7-day auction, then ship from the post office. | $3–60 per item, after a delay |
| **Cans and bottles** | Home, Alder Hollow | All summer | Sack the empties (Mom and Bruce's drinking keeps the supply coming) and redeem them at the Clearlake **dump's recycling center**. | $3–6 a sack |

**Rides:** Alder Hollow is a walk or bike ride through the woods. **Cobble Creek is a 30-minute walk, about a mile and a half. Clearlake (therapy and the dump) needs Mom's car.**

- **Fridays:** Mom drives you to therapy, if she's able.
- **Any other day:** you have to ask, and that's a Heart check that gets harder as her mood drops (5.3.2). A yes may still mean you have to "keep me company." Rides cost emotional labor. On a good day, Mom may also drive you into town to rent a movie for the night, just because.
- **At Kevin's bond rank 2 or more,** Benny sometimes gives you a lift when he drives to Clearlake (9.2.1).

#### 5.10.2 The jar, and what holding back costs

Every Saturday the jar needs about $60 for groceries, plus whatever bill is due, and the teen owes a rising share: $10, $20, $30, then $40. If you pay short, Mom buys her own things and you choose what food your money buys for the week (decision 95), so the fridge runs out by midweek, food costs you time, and the "freeloader" needle comes daily until the next Saturday. Week 1 is meant to come up short (decision 94). Every choice hurts:

| Choice | Upside | Cost |
| --- | --- | --- |
| **Pay into the jar** | Groceries happen; a moment of approval | Jar money can vanish on a drinking night. Paying in doesn't stop the needles. |
| **Hold back** (pay less) | Money for yourself or the resort | A daily needle: "freeloader," "after everything I do for you" |
| **Hide money** under your bedroom floorboards | Safe until someone searches | After a Sad, Mean or Frightening drinking night, there's a **30% chance of a search** if you have money hidden. Sight warns you that evening, so you can spend it or pay it into the jar. If they find it, you lose it all and pay for it (see below). |
| **Pay a bill directly** in town | The money can't be stolen | Mom finds the receipt: "You think you're better than me?" Mom's mood crashes. |

**Getting caught hiding money.** Each time, the money is taken and you're called a thief. The punishment depends on how many times it has happened:

| Time caught | What happens |
| --- | --- |
| First | Mom calls Eli and cancels your next session. You can't leave your room for a day. |
| Second | Mom cancels your next session again. You can't leave your room for a day, and something you own is taken for the rest of the summer. |
| Third | Eli isn't called. You can't leave your room for a day, and you get no dinner. |
| Fourth and after | A cut scene: your room has been stripped to a mattress on the floor. You can do nothing, and the day skips. |

- **A day in your room** uses the sick-day menu (5.2.3), without the visitors or fever dreams. You can't reach the family computer.
- **A cancelled session** counts as missed (5.9): no reframe, no lock-in, and your points settle on Sunday.
- **What gets taken** is the handheld first, then a repair you kept. It's never the spellbook or a ghost's item.
- **Scripted days come first.** If the punishment lands on a scripted beat such as the crisis night, it moves to the next free day.
- **After a stripped room,** your things are back the next morning.
- **Bruce counts too:** if he searches your room over the hoard (5.8.3) and finds your money, that's a time caught.

**Money out:** the jar, the power bill, film developing and postage, stand supplies, ritual items, Alder Hollow supplies (or donations), and things for yourself.

### 5.11 Movement, interaction, menus, saving

- **Movement:** WASD, 4 directions, walk. A bike speeds travel between areas.
- **Interact:** E on people and objects. Seats open choice menus (eat, read, listen to Mom).
- **HUD:** day, clock and calendar (top right), Body, Spirit, money, prompts, a speech box with portrait. Ghost lines appear in a distinct style.
- **Backpack:** kept for tokens, ritual items and food. Farming tools removed; clearing tools (gloves, wheelbarrow, socket set) are found or fixed (5.8.1).
- **Saving:** autosave each morning; one slot.
- **Replays:** the game is built to be played more than once, so a second run moves faster. Hold a key to fast-forward through text you've already seen. It stops at new text and at every choice or check. Options you've picked before are marked, and tutorial prompts stay off after your first finish. What you've seen is stored outside the save, so it carries into a new game. Every line needs a stable ID in Dialogue Manager from the first scene written.

### 5.12 Teen development research → mechanics

| Research theme | Where it lives in play |
| --- | --- |
| Sleep shift (needs 8–10 h, later melatonin) | Late-night trade-offs; all-nighters cost tomorrow's Morning |
| Identity search | Ghosts and rituals: choosing what to take in |
| Metacognition, self-reflection | Therapy sessions; ghost voices commenting on your choices |
| Autonomy vs. boundaries | Sneaking out, refusing requests, talking back |
| Peer orientation | Resort friends compete with family for your hours |
| Value formation | Each ghost's gift and cost; gray dialogue choices |
| Mood fluctuation, risk-taking | Low Spirit unlocks impulsive options and coping habits |
| Self-esteem vulnerability | Spirit; what Mom and Bruce say about you |

Puberty, sexual maturation and body changes stay out of the mechanics. The player character is a minor.

### 5.13 Saving Alder Hollow

**Alder Hollow is restored project by project, like Stardew's Community Center bundles.** Each project needs materials, hands and sometimes money. Every finished project visibly changes the resort, raises **Revival**, opens new jobs and activities, and moves the story of that area's ghost forward.

The buyout meeting on day 28 compares Revival (0 to 100) against two thresholds. At 60 or more Alder Hollow is saved. From 30 to 59 it's partly saved: sold, but one restored area is protected. Under 30 it's lost. These are starting numbers for tuning.

#### 5.13.1 What restoration takes

| Ingredient | How you get it |
| --- | --- |
| **Salvage**: lumber, hardware (nails, hinges, pipe), fixtures (lamps, chairs, signs) | Search Alder Hollow's junk piles, collapsed cabins and storage sheds (free, takes hours); dump runs (needs Mom's ride); townies' donations (a Heart check) |
| **Supplies**: paint, chlorine, glass, wiring | Bought with the **resort fund** |
| **Hands** | Your hours, plus helpers: Lilith, resort kids, Kevin, recruited townies (each helper speeds a project) |
| **The resort fund** | Event takings (the Fourth of July), the snack shack, donated wages, eBay sales of junk the resort can't use |
| **Voice checks** (some projects) | Grit to rebuild, Sight to find the hidden part, Heart to win over a donor, Nerve to salvage somewhere you shouldn't (Mayacamas's fenced lot) |

**Example projects:**

| Area (ghost) | Projects in order | Opens |
| --- | --- | --- |
| Bathhouse (Elsie) | Clear the debris → fix the plumbing → retile → reopen the warm spring pool | Pool scrubbing job; guests; Elsie's grave plot |
| Lodge (June) | Clean the great room → rewire the lights → restore the stage → reopen the kitchen | Kitchen jobs; berry pies; events and movie night |
| Workers' cabins (Ray) | Patch the roofs → rebuild the porches → furnish them for summer renters | Cabin cleaning job; renters (fund income) |
| Staff cabins and trail (Tracy) | Clear the trail as a firebreak → fix the pool deck → rebuild the snack shack | Snack shack job; pool parties; the turnout cross |

v1.0 builds the bathhouse and the staff cabins area; the lodge stage and workers' cabins are Later.

**Revival sources in v1.0 (starting values):**

| Source | Points each | Most available |
| --- | --- | --- |
| A finished project step (4 bathhouse, 3 staff area) | 6 | 42 |
| The Fourth of July event | 10 | 10 |
| Laying a ghost to rest | 10 | 20 |
| A regular who comes back | 3 | 12 |
| The resort fund | 1 per $10 | 10 |
| Your speech at the buyout meeting | 5 | 5 |

The total is 99 and saving the resort takes 60, so no player needs everything. The tension stays the same: laying a ghost to rest heals its area, but you give up that voice's growth.

#### 5.13.2 The job board

Each job is a 2-hour shift, and you can take one paid shift a day. Take the wage, or **donate it to the resort fund** (Revival goes up, your money doesn't).

| Job | Unlocks | Pay (tuning) | Voice |
| --- | --- | --- | --- |
| Clear brush for fire safety | From day 6 (urgent in fire season) | $8 | Grit |
| Scrub the bathhouse and pool | From day 6 | $6 | Grit |
| Sort the lost-and-found and junk rooms | From day 6 | Keep one item to sell on eBay | Sight |
| (Later) Pick blackberries for the lodge's pies | July and August | Per basket | Grit |
| Hand out event flyers in Cobble Creek | Before each event (on foot) | $5, and brings people back | Heart |
| Set up and tear down events | Event days | $10 | Grit |
| Dish duty on guest weekends | Kitchen restored | $10 | Heart |
| Clean cabins after renters | Cabins restored | $8 | Grit |
| Run the snack shack by the pool | Snack shack restored | $5 plus tips | Heart or Nerve |

#### 5.13.3 Bingo night

**Every summer evening, Benny calls bingo in the lodge** for locals and vacationers: card tables, Dot's pie by the slice, folding chairs, the ceiling fans. On every B the whole room shouts **"B for what? B for BENNY!"**

- **It's an evening choice:** bingo means missing dinner at home, which brings needles, and Mom may be left drinking alone.
- **It gives:** Spirit, teen time, small prizes (sometimes useful ones), and townies to meet. Each regular you befriend can come back to Alder Hollow (Revival).
- **Bingo nights are where the community feels real:** the buyout gossip, the ghost stories, and Benny and Dot at their best.

**In v1.0, bingo is a scene.** You choose to go, the evening plays out in dialogue, and you get the results above. There's no card to mark, but a Heart check can bring a regular back (5.3.2). Playable bingo is on the Later list (11.4).

### 5.14 Hobbies

Four early-2000s hobbies (v1.0 keeps handheld games, the camera and AIM, see 11.4), each a healthy way to cope that restores Spirit, counts as teen time, and ties into another system:

| Hobby | Where | What it does | Ties to |
| --- | --- | --- | --- |
| **Burning mix CDs** | The family computer | Make mixes as gifts. Each mix sets a mood. | Relationships: a mix for Lilith says what you can't |
| **Disposable camera** | Anywhere, mostly the resort | Take photos. Developed prints sometimes show a ghost (or a smudge). | Ghost discovery, Discovery aesthetic, the resort journal |
| **Handheld games** | Your room, anywhere | A quick escape: a lot of Spirit in a short time. A Game Boy Color you have; the brand-new Game Boy Advance you want. | Too much counts as isolating (5.5) |
| **AIM** | The family computer, at Night | Your main line to Lilith at night, and to resort kids. Away messages and buddy icons say how you're doing; whether Lilith is online when you sign on matters more than it should. | Resort friendships; a private outlet when the house is loud. Ties up the phone line, which Mom hates. |

### 5.15 Drinking nights: the unpredictability model

**Drinking nights are random, but not fair: they cluster, they lull you into calm, and the signs are there if you've learned to read them.** That's the experience children of alcoholics describe: unpredictability, then hypervigilance. The model combines three known game techniques:

- **A rising hazard** (like the "pseudo-random distribution" in Warcraft III and Dota 2): each sober day makes the next drinking night more likely. Calm stretches feel safe, and that's when they break.
- **Clustering** (a simple Markov chain): one drinking night raises the odds of another the next day. Binges happen.
- **A pacing director** (like Left 4 Dead's AI Director): guardrails keep drama from stacking up and keep each phase near its target.

**Each evening:**

```
pressure += 3 per sober day
          + money stress (jar short, bill due)   +5 to +10
          + a Mom–Bruce fight today             +8
          + Friday or Saturday                  +5
          + Mom comes home with cash +8
          − a calm day (house clean, jar full, Mom listened to)  up to −5
chance  = phase base + pressure / 400
          × 1.5 if last night was a drinking night (binge)
          × 0.3 during a "promise" (see below)
roll    → drinking night? if yes: pressure −= 30
```

- **Phase base:** week 1 = none (the calendar scripts it, and pressure starts at 0 on day 8), week 2 = 4%, week 3 = 18%, week 4 = 34%.
- **The director's guardrails:**
  - It never overrides a scripted beat; crisis night is fixed.
  - At most 3 nights in a row.
  - Each phase's weekly average stays within its target: about 0, 1, 2 and 3 nights a week. Once a week reaches its target plus one, no more random nights happen that week.
- **Promises:** after a very bad night, Mom swears she's done. Drinking almost stops for 3 to 5 random days, then rebounds. Players will believe her, as kids do.
- **What kind of night:** Fun (Mom loving and silly; confusing warmth), Sad, Mean or Frightening. The roll depends on Mom's mood, Bruce's stance and money.
- **The player can't control it.** Everything the teen does can shift pressure by only about ±20%. That's Al-Anon and Alateen's "three Cs": I didn't cause it, I can't control it, and I can't cure it. Players discover it by trying.
- **Reading the signs (Sight):** on days with high odds, warning signs appear in the house: bottles in the recycling, a paper bag in Bruce's truck, Mom humming too brightly, cash gone from the jar. Higher Sight shows more and truer signs, and with Sight 4 or more the teen can hide the jar money or get out of the house in time.

Sources, checked October 29, 2026: [pseudo-random distribution](https://liquipedia.net/dota2/Random_Distribution) (it began in Warcraft III; each failed roll raises the next chance, then resets), [Left 4 Dead's Director](https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Director_Scripts) (build-up, sustained peak and relax phases), and [Al-Anon's three Cs](https://al-anon.org/blog/al-anons-three-cs/).

### 5.16 When someone steps in: Disclosure (Later)

**Disclosure is saved for later.** v1.0 doesn't track what the adults around the teen know, and it has no social worker. The full design is in docs/design/appendix-later.md (5.16, written before decisions 88–100). In v1.0, the crisis night decides the Mom ending slide (7.5.2), and Kevin's bond opens Benny's lifts (5.10.1).

### 5.17 Starting numbers

**Every value here is a starting point for playtests, checked only in a rough 28-day simulation of five play styles.** Change them here first, so the build has one source. Each Spirit restore works once a day, which stops players from grinding the same hobby.

**Starting values**

| Value | Start |
| --- | --- |
| Spirit | 70 |
| Body | 100 |
| Mom's mood | 65 |
| Money, Reliance, Revival, shadows, teen time | 0 |

**Spirit**

| Source | Change |
| --- | --- |
| Daily strain of the house | −3, −4, −5, −6 in weeks 1–4 |
| Needle: take it | −5 |
| Needle: talk back | −4, or −8 if a Nerve check fails and it escalates (5.3.2) |
| Needle: tune out | −3 |
| Needle: see what's under it | −1 on a pass, −5 on a fail |
| Drinking night: Fun, Sad, Mean, Frightening | −3, −8, −13, −18 |
| Staying with Mom on a drinking night | −2 |
| Listening to Mom | −5 |
| Clearing a pile | −2 |
| A hungry day | −3 |
| Paying the jar short | −6 |
| A job-board shift | +1 |
| A workbench step | +1 |
| Overnight sleep | +3 |
| Messaging Lilith | +4 |
| Trampoline | +5 |
| Time with resort friends | +6 |
| Handheld game | +7 |
| Calm ritual | +8 |
| An afternoon with Lilith | +10 |
| Bingo | +10 |
| Therapy | +22 |

**Body and sleep**

| Source | Change |
| --- | --- |
| Clearing a pile, a shift, salvage | −12 |
| Housework, a workbench step | −4, −3 |
| Walking to Alder Hollow | −3 each way |
| Breakfast, lunch, dinner | +15, +15, +20 |
| Pie at bingo | +8 |
| Sleep | Sets Body to its cap: 100, minus 8 for each hour under 9 |

**Needles:** each action at home has a 35% chance of drawing one, plus 15% after a drinking night and 10% when Mom's mood is under 40. Dinner has a 70% chance, and a second needle has a 50% chance after a drinking night. No day has more than 6. With two critics instead of three, check in playtests whether these odds still feel right.

**Coping habits:** each one gives 22 Spirit × (1 − Reliance ÷ 150), and never less than 30% of that. Each adds 10 Reliance. Habits are offered when Spirit is under 50 + Reliance ÷ 2. Reliance falls by 1 on a day without a habit and by 6 at each therapy session.

**Family and adults**

| Value | Rises | Falls |
| --- | --- | --- |
| Mom's mood | Housework +2; paying the jar +3; listening +5 | Skipping dinner −2; a missed therapy session −5; paying short −5; a drinking night −6; lashing out at her −10 |

**Shadows** rise by 1 for a habit tied to that voice or for acting at Spirit under 15, and fall by 1 for a therapy reframe or a day with friends. In a confrontation, accepting costs 8 Spirit, fighting costs 5, and reframing gives 5.

**Work limits:** you can take one paid shift a day. A restoration step takes 6 hours of work and $10 of supplies. Cleared piles average $1.50 in cans and scrap, and a finished three-step repair sells for about $12.

**Simulation results (28 days, 4,000 runs per style). Run before decisions 88–93, with Oscar in the game; rerun before tuning.**

| Play style | Breakdowns | Days under 25 Spirit | Reliance | Revival before ghosts | Money left |
| --- | --- | --- | --- | --- | --- |
| Balanced | 0 | 0.6 | 0 | 49 | $52 |
| Caretaker | 3.2 | 9.4 | 0 | 22 | $18 |
| Worker | 2.5 | 10.1 | 0 | 56 | $156 |
| Escapist | 0 | 0 | 0 | 31 | $61 |
| Coper | 0 | 0.2 | 48 | 39 | $105 |

No style gets everything: caretaking costs the resort, and both carers and workers burn out. Revival here includes the average value of the buyout speech. Laying a ghost to rest adds 10, so a balanced player saves the resort about 45% of the time with one ghost laid to rest and about 90% with both. A worker usually draws only one ghost and needs to lay it to rest to pass 60. A coper needs about 8 habits to reach the Shadowed ending. The jar never failed for most styles, so test whether money feels too easy. The rerun should also report teen time per style and how often each crisis outcome happens under the new rules (7.2.1).

## 6. Graphics & audio

### 6.1 Visual system

2D top-down pixel art on a 16 px tile grid. Godot 4.7, GL Compatibility renderer, integer scaling. Base art comes from the LimeZu Modern series on itch.io (already in `art_library/limezu`). Custom sprites cover characters, ghosts and key props.

**Art rules:**

- **The house tells the story.** Clutter, bottles, ashtrays and an empty fridge change through the summer.
- **Ghosts look like their era.** Each is drawn in a faded, desaturated palette with a soft shimmer and period clothes (1910s, 1950s, 1970s, 1980s) so they read as "other" at a glance.
- **The resort is faded glamour:** peeling paint, a drained pool, a lodge with a dusty stage, pine needles over everything.
- **Camera:** follows the player with smoothing, clamped to room bounds (`player_camera.gd`).
- **Time of day:** each part of the day has its own tint. Night has a cool, quiet palette.
- **License check:** confirm the LimeZu license covers a commercial release and Matt's edits.

### 6.2 Interface

Framed panels in the shared `ui_theme.tres`. Minimal HUD: day, clock and calendar; Spirit and Body; money; prompts; speech box with portrait. **Ghost voices** get their own text style (italic, faded color, a small era icon), like Disco Elysium's skill lines. A **ritual screen** and a **ghost journal** show who you've drawn, who's settling and who's internalized.

### 6.3 Audio

- **Music:** lo-fi acoustic and indie-folk for days. At the resort, warped old records from the ghosts' eras: 1910s parlor piano, 1950s radio ballads, 1970s country AM, 1980s cassette pop. Sparse ambient pads at night.
- **Audio look & feel:** warm and nostalgic, with dread underneath. On drinking nights the music drops out, leaving the TV through the wall, ice in a glass, a door. Ghosts arrive with a faint period song bleeding in.
- **SFX priorities:** home sounds (dishes, fridge hum, screen door), resort ambience (pool splashes, wind in the pines, cicadas), ritual sounds (match strike, candle, pages), the dial-up modem.
- **Voice:** none. Text only.

## 7. Story & narrative

Story direction, the beat list and the continuity rules are in the Eggshells Story Workbench. This section keeps the decided story.

### 7.1 Backstory

Mom and Dad divorced. The teen lived with Dad, seeing Mom on scheduled weekends. Dad's own addiction cost him custody in the spring of 2001. He couldn't hold on, so he writes a goodbye letter to the teen, and the teen moves in with Mom. She has just married Bruce, and the two of them bought a cheap, run-down ranch outside Cobble Creek. The teen arrives already used to taking care of things, hoping, finally, for stability.

*Proposed (Story Workbench 2.2):* the night custody ended, the teen was the one who called for help when Dad passed out. When she's drunk, Mom tells it as "you're the reason your dad's gone." A fever dream shows what really happened.

### 7.2 Main plot

The summer starts warm. Mom is happy, the ranch is new, and Alder Hollow is a sun-faded wonderland where the teen makes friends. The resort is about to be bought out. At the same time Mom and Bruce drink more, the money runs out, and Mom leans on the teen as her only friend and blames them for everything else.

At the resort the ghosts begin to appear, each a person who once faced a version of the teen's choices. With a friend's spellbook and a therapist who listens, the teen starts building a self out of them, and tries to grab a real summer while they can. On the Fourth of July, on a red-flag night, a drunk Mom takes the car to drive down the mountain grade alone, and everything the teen has become is tested. By the end of summer the resort's fate is decided, the family has a reckoning, and the teen walks into their future as whoever they chose to become.

#### 7.2.1 Crisis night (Wed, Jul 4, day 24)

**After the fireworks at Alder Hollow, Mom is drunk and fighting with Bruce. She grabs the keys to drive down the grade alone: "I'm going to Redding," to the family she hasn't spoken to in years.** Bruce stays behind. It's red-flag fire weather, with smoke on the ridge. Tracy has spent the summer telling the teen to leave; now the teen is the one being left, which is Elsie's side of the story. How the night goes depends on who the teen has become:

| Outcome | Requires (starting rules, tune in playtests) | What happens |
| --- | --- | --- |
| **Stop her** | Spirit above 0, you're at the fireworks, and a passed red check with Nerve or Grit (11; +1 each for Lilith rank 4 and Eli rank 3, +1 if Sight read the signs that afternoon) | You get the keys and call for help from the lodge phone. Mom: "You brought cops to my house." The pattern breaks, and she doesn't forgive you. |
| **Go with her** | Everything else, including a failed red check | You get in the car so she isn't alone. It goes off the road at the turnout by Tracy's cross. You both walk away, shaken. No one is told. |
| **Not there** | High Reliance, sneaked out, or isolating | You find out the next morning. Mom is hurt (not killed) and in the hospital. Nobody in the house says what happened. |

Mom never dies. The game is about breaking a pattern, not punishing the player with a death. All three outcomes feed the epilogue (7.5).

### 7.3 Plot progression

Progress is driven by the **calendar** (scripted beats on fixed days), **flags** (choices and requests) and **ghost stories** (each ghost has 3 to 4 story beats that unlock as you spend time with them). Story beats land through gameplay changes first, like an empty fridge, a locked door, or Mom asleep on the couch at noon, and only then in dialogue.

### 7.4 Cutscenes

No cinematic cutscenes. Short in-engine scenes using the Dialogue Manager addon (already installed). Big beats happen at dinner, at night and at the fade between days. Dad's letter is the opening scene.

### 7.5 Endings

**The ending is about sorrow and loss. Fifteen years later, in the summer of 2016, the teen (now about 29) comes back to Cobble Creek after years of longing for home. Most things are the same, but the feeling of home is gone.** Three slides (Who you became, Mom, Alder Hollow), each in one of 3 states, lead into a final scene at the Alder Hollow pool. The states change what the teen carries back, never the feeling: every version is a homecoming that doesn't come home.

**How it plays:** each slide is a still illustration with a short narration in the adult teen's voice (about 120–150 words), voiced by the teen's strongest voice. The 9 slides combine into 27 summers.

#### 7.5.1 Slide 1: Who you became

| State | Conditions (checked in order) | 2016 | What's lost |
| --- | --- | --- | --- |
| **Steady** | Reliance under 30, at most one voice in shadow form, and at least one ghost whose truth you learned (internalized or laid to rest) | Working, renting a small place, still writing in a notebook. Has a therapist of their own. Can say "I'm not okay" out loud. | Doesn't go home for holidays. Steadiness came from leaving. |
| **Guarded** | Everything else, including a summer with almost no teen time | Capable, independent, the one everyone calls in a crisis. Never asks anyone for anything. | Close to no one. The calm in a crisis never switched off, and the summer they never got to be a kid. |
| **Shadowed** | Reliance 60 or more, or 3 or more voices in shadow form, or 3 or more breakdowns in the last two weeks | Drinking more than they admit, or not getting out of bed. The family's pattern, carried forward. | Almost everything, but Eli's card is still in their wallet. The slide ends on that door. |

#### 7.5.2 Slide 2: Mom

| State | Conditions | 2016 | What's lost |
| --- | --- | --- | --- |
| **Someone saw** | You stopped her on the crisis night and called for help | A record exists. Mom went to treatment twice and still drinks, less. She's angry at you and calls anyway. | Mom's trust in you. The summer is the thing nobody in the family talks about. |
| **Same house** | You went with her on the crisis night | Nothing changed until you left at 18. Mom calls on your birthday, sometimes the right day. Neither of you has ever mentioned the turnout. | The years you stayed. |
| **Nobody knew** | You weren't there on the crisis night | You left without a word. The ranch looks the same from the road. | Any version where someone helped. |

**Bruce's line:** Hostile Bruce left after the crisis night, and Mom blames you. Cold Bruce is still in the recliner. If you saw his one crack, the slide adds that you still have the song in your head.

#### 7.5.3 Slide 3: Alder Hollow

| State | Conditions | 2016 | What's lost |
| --- | --- | --- | --- |
| **Saved** | Revival 60 or more | Still open. Kevin runs it now. Bingo still runs every summer night, and someone else calls it. | Benny and Dot are gone. A bench by the pool reads "B for Benny." |
| **Partly saved** | Revival 30–59 | Sold to Mayacamas. The area you restored most (the pool or the staff cabins) was kept as a community space. | The rest is steam wells behind a fence. |
| **Lost** | Revival under 30 | Steam wells, a chain-link fence, and the old sign rusting in the brush. | All of it. |

**Ghosts on this slide:** a ghost you laid to rest is gone, and their area is at peace. An internalized ghost is still with you. In the shadowed ending, the shadows are here too.

#### 7.5.4 The final scene: the pool

A short, quiet playable scene, the game's last. Summer 2016, evening. The adult teen drives back up the grade they never stopped thinking about.

- **The drive in:** the same turnouts, the same store, the same smell of pines and sulfur. The burned ridge from the 2015 fire is still black in places, with new houses where old ones stood (see below).
- **The walk:** past the ranch from the road (they don't stop), then the woods trail to Alder Hollow. Familiar things trigger memories: the trampoline frame, the jar's coffee can in a yard sale box, the bingo call drifting from somewhere.
- **The pool:** open and full of strangers' kids (saved), the one place the fence didn't take (partly saved), or drained, behind chain-link you climb (lost). Either way, nobody knows your name.
- **Mom:** sitting on the bingo bench, sober and awkward (someone saw), a voicemail you do play (same house), or not there, with a voicemail from a number you don't recognize (nobody knew). Even at best, you talk like people who used to live together.
- **Lilith:** she moved away years ago. A postcard in your pocket at bond rank 3 or more; nothing below that.
- **Ghosts:** internalized ghosts sit on the far side of the water, quieter now, the only ones who feel the same. Laid-to-rest ghosts aren't there. In the shadowed ending, the shadows stand at the fence.
- **The last line** comes from your strongest voice, something like: "It all looks the same. That's the hardest part." Then the screen fades on the water. The longing doesn't resolve; the game ends on it.

**The 2015 fire, lightly.** In reality, the 2015 Valley Fire burned much of Cobb, destroying 1,955 structures and resorts like Hoberg's and Harbin Hot Springs ([Valley Fire](https://en.wikipedia.org/wiki/Valley_Fire)). The epilogue mentions it only lightly: a blackened ridge on the drive in, rebuilt houses, one line of narration. It isn't a plot event. It echoes the fire season of 2001 and the game's theme: the mountain keeps repeating what people don't learn from. No real victims, places or details are depicted.

### 7.6 Sensitive content

Alcohol use, verbal and emotional abuse, and parentification are central, and the game **shows them directly** (Mature). Rules for writing these scenes:

- Show the harm and its aftermath honestly. Never play abuse for laughs and never make it a reward.
- No physical or sexual violence against the teen on screen. The fear comes from anticipation, sound and aftermath.
- The player always has a coping action (leave the room, go outside, call a friend, lock the bedroom door) even when it can't fix anything. The one exception is being caught hiding money a fourth time (5.10.2), which is meant to feel that way.

**Teen coping habits (5.5):** show them as relief that turns into a trap. Never reward them with upgrades or humor. Always leave a path back through friends, therapy and rituals.

**Witchcraft:** portray it respectfully as a teen's real practice and self-expression, not as a horror trope or a joke.

**Mom's sex work:** implied, never shown. The teen's exposure is emotional: Mom's oversharing, strangers' trucks in the drive, cash on the counter, the phone. There is never sexual content involving or around the teen. Write it with the same care as the drinking: it shows Mom's desperation and isolation, and it's never a joke or titillation.

Required: a content warning on launch, an options toggle that softens or skips the harshest scenes, a helpline and resources screen (reachable from the pause menu and the credits), and an outside reader with lived experience of these themes.

## 8. Characters

### 8.1 The player ("the teen")

- **Backstory:** see 7.1. An only child at home, raised by an addicted father to be self-sufficient. About 14.
- **Personality (starting voice):** independent, constantly worried about others. Quick to anger over small things, eerily calm in a real crisis. That calm is a sign of parentification, not a strength the game celebrates. Ghosts and habits reshape this voice over the summer.
- **Appearance:** set in a light character creator (skin, hair, outfit palette; pronouns).
- **Activities (instead of stats):**

| Activity | Where | Ties to |
| --- | --- | --- |
| Reading | Couch, bed | Sight or Heart; ritual recipes |
| Rituals | Your room, at Night | Ghosts, Spirit |
| Cooking | Kitchen | Body, Mom's mood (built) |
| Odd jobs, restoration | Resort, Cobble Creek | Money, saving Alder Hollow |
| Trampoline | Yard | Spirit, teen time |
| Early-2000s hobbies | Varies | Spirit, teen time, friends: a handheld game, disposable-camera photos, AIM (5.14) |

### 8.2 Family

| Character | Role | Core tension |
| --- | --- | --- |
| **Doris (Mom)** | The parent you live with now | Loving and fun on good days, cruel on bad ones, and her criticism is constant. She earns a small, irregular income from sex work. It's never shown, but she half-hides it and half-overshares about it. With no other kid in the house, the teen is everything to her: her best and only friend, told far too much about her dates, money and Bruce, and the one she blames when things go wrong. She doesn't take care of the teen. Mocks Bruce behind his back. Estranged from her family in Redding, which leaves her isolated and ashamed, and which is where she tries to drive on the Fourth. |
| **Bruce** | Mom's new husband | Eccentric and contemptuous. He inherited some money when his parents died in his 20s, and it's nearly gone. He repairs cars and plays guitar, considers both far too skilled to be "bothered with a kid," and won't let the teen help with anything or touch his things. Neither pays much, and money is the core of his fights with Mom. Messy, smokes, drinks with her. Truly loves Doris in his way. His arc runs from **cold** (dismissive, ignores you) to **hostile** (rages, takes money, makes the Fourth more dangerous), with **one crack**: a rare night when you hear him playing his late father's guitar alone, and he lets you listen to one song before he shuts the door. |
| **Dad** | Lost custody to his addiction | Appears only in the opening letter: simple, sweet, saying goodbye. His addiction foreshadows the teen's dark path. |

#### 8.2.1 Oscar (Later)

Oscar, the younger brother, is out of v1.0 (decision 88). His arc, trust meter and four beats move to docs/design/appendix-later.md for the 12-week game (8.2.1 there, written before decisions 88–100).

### 8.3 Supporting characters

| Character | Where | Role |
| --- | --- | --- |
| **Eli Brightwater** (the therapist) | Office in Clearlake | Elias "Eli" Brightwater, late 60s, a retired high-school English teacher who became a counselor. **The first kind man in the teen's life.** He talks gently and slowly, never raises his voice, and lets silences sit. His small office in Clearlake has a bird feeder at the window and a shelf of mythology and folklore. He's the first adult to ask about *your* interests (witchcraft, your repairs, your photos) and remember them next week. He's honest about his limits: he must report danger, and he can't fix your home. He can only be there. At first the teen doesn't trust him (Nerve options), and trusting him is earned. He's what a safe man looks like, set against Dad and Bruce. |
| **Lilith** | Her double-wide out of town; Alder Hollow | Real name Danielle; "Lilith" is the nickname you gave each other (she gives the player theirs too, which is how she signs the spellbook). Your age, goth and moody like you, funny, rebellious and spoiled: she gets anything she asks for except attention. Her parents are almost never home, off on motorcycle trips and their own adventures, and she hates them. She lives in a **double-wide on a big piece of land** with her horse **Ola** and her **tarantulas**. She never comes to your house (you won't let her see the chaos), so **getting to hers is always your problem**: a long walk, the bike, or begging Mom for a ride. You mostly talk through a **spellbook you pass back and forth, and AIM at night**. She's your first crush, and the love is unrequited. She's neglected from the other direction: too much freedom and nobody watching. |
| **Benny and Dot** | Alder Hollow | A sweet old couple whose family has run Alder Hollow for generations. **Benny** grew up there. As a boy he remembers the night the old lodge burned (June, 1958) and the steam workers in the cabins (Ray, 1974). He runs the job board, fixes what his knees allow, and **calls bingo every summer night at the lodge**. On every B, the room shouts "B for what? B for BENNY!" **Dot** runs the snack bar and the kitchen, bakes the pies, and knows everyone's business kindly. They can't keep up the work anymore, and their kids moved to the city. The steam company's offer would pay for their retirement and Dot's medical bills, so they're torn, not villains. The teen isn't fighting them; the teen is giving them a reason to hold on. |
| **Kevin** | Alder Hollow | The quiet handyman, 20 in 2001. Tracy's little brother (8.4.4). Won't drive the grade. |
| **Resort regulars (2–3)** | Alder Hollow | Summer kids and odd adults; friendships and activities. |
| **Cobble Creek townies (2–3)** | Cobble Creek | Store clerk, video store clerk, a liquor store clerk who sells to Mom and Bruce. They half-see what's happening. Some help if you let them. |

**Real people, renamed:** Benny and Dot are inspired by the real couple who ran the real Pine Grove resort near Cobb. Their names and identifying details are changed because the game invents tragedies on the land. Lilith is based on a real friend; her in-game given name (Danielle) is invented.

### 8.4 Ghosts

*v1.0 has Elsie and Tracy. Ray and June stay in the lore below, and their full write-ups are in docs/design/appendix-later.md (8.4.4 and 8.4.5 there, written before decisions 88–100).*

#### 8.4.1 Rules for every ghost

**Every ghost is unreliable.** Each wants something from the teen, and each tells their own story in a way that serves that want. The truth comes out in pieces: their own slips, the resort's records, photos, and townies' memories.

- **An agenda:** what the ghost wants the teen to do. It always sounds like help.
- **A lie:** the central untruth in how they tell their story. Exposing it is the ghost's last beat.
- **A tell:** a verbal habit that shows up when they're lying, for players who pay attention.
- **A family echo:** a loose resemblance to someone at home that the game never states.
- **Drawn by:** the choices that grow the ghost's voices to level 3 (5.3.3).
- **Two endings for each ghost:**
  - **Internalized:** you take in their gift and cost, lie and all.
  - **Laid to rest:** you confront their lie, finish their business, and heal their part of Alder Hollow. You lose their path.
- Once the lie is exposed, an internalized ghost's voice becomes **more honest**, and its cost softens a little. Knowing someone's truth changes how you carry them.

**Tone varies by ghost:** the springs girl is eerie and childlike, the steam worker warm and tired, the caretaker's wife faded and sad, the girl on the grade sharp and cool.

#### 8.4.2 The shared mystery: "What the Mountain Keeps"

**All four ghosts lived at Alder Hollow in different eras, and each was trapped there: by illness, poverty, isolation or family.** The ground under the resort is volcanic and always warm. Hot springs, steam vents and sulfur creeks are part of every scene. The mountain seems to keep the people who can't get out.

**Real lore we draw on (fictional people only):**

- **Springs and "the cure" (1870s–1920s):** Lake County's springs drew city people to "take the cure" in rustic campgrounds and cabins. Highland Springs was advertised as "an excellent place for consumptives" (people with tuberculosis) ([Highland Springs](https://en.wikipedia.org/wiki/Highland_Springs,_Lake_County,_California); [Springs of Lake County](https://en.wikipedia.org/wiki/Springs_of_Lake_County,_California)).
- **The Geysers:** the steam field in the Mayacamas Mountains. A resort owner lit his resort with geothermal power in 1921. PG&E's Unit 1 produced the nation's first commercial geothermal electricity in 1960, and by the mid-1980s it was the world's largest geothermal field ([The Geysers](https://en.wikipedia.org/wiki/The_Geysers); [ASME landmark #109](https://www.asme.org/about-asme/engineering-history/landmarks/109-geysers-unit-1)). Ray's blowout is invented; no source documents a specific accident.
- **Winter isolation:** resorts closed for the season, leaving caretaker families alone, snowed in on mountain roads.
- **The real Pine Grove:** on Bottle Rock Road in Cobb. It began as a **campground in the late 1800s**. Its spring-fed pool was **built in 1923** with water from the property's own spring, and it has about 24 cabins, a main house and an event center. It was **recently listed for sale** as a legacy business with over 100 years of history, which echoes the game's buyout ([LoopNet listing](https://www.loopnet.com/Listing/15960-Bottle-Rock-Rd-Cobb-CA/39149825/); [Pine Grove Cobb](https://www.pinegrovecobb.com/); [sale site](https://www.pinegrovesale.com/)).
- **The mountain grade:** the steep, winding highway over Mount St. Helena toward Calistoga and the Napa Valley, the route everyone takes to "get out."
- **Fire season:** dry summers, red-flag days, smoke on the horizon. The 2001 summer has a fire threat on the ridge.

*Checked by web search on October 29, 2026. The sources are listing and summary pages, not primary history, so confirm with the Lake County Historical Society before writing in-game text. The nightly bingo comes from the designer's own memory.*

| Era | Alder Hollow was | Ghost | How they were trapped | How they died |
| --- | --- | --- | --- | --- |
| 1911 | A summer campground where city families came for mountain air and spring water, consumptives among them | The girl at the springs | Illness, and a family that left her | Tuberculosis, alone on a sleeping porch |
| 1958 | Closed every winter, with one caretaker family | The caretaker's wife | Isolation, snow, a drinking husband | Set fire to herself in the lodge, which burned |
| 1974 | Cheap off-season housing for steam-field workers | The steam worker | Poverty: double shifts to feed his family | A steam-well blowout at The Geysers |
| 1989 | A fading summer resort with teen staff | The girl on the grade | Her family | Went off the mountain grade at night, trying to get to the Napa Valley |

**Two readings, never resolved (pillar 4):**

- **Supernatural:** the hot ground keeps the ones who can't escape. Fever, fire, steam, and a road that won't let you leave.
- **Grounded:** a poor, remote mountain county with no doctors, no money, no way out, and neighbors who look away.

**The buyout (revised):** the buyer is **Mayacamas Steam & Power** (fictional), which wants Alder Hollow's land for new steam wells. It's the same company whose unsafe well killed the steam worker in 1974. In the later game, his story uncovers the company's old safety records, and exposing them is a major way to raise Revival and stop the sale.

**The climax:** the crisis night (7.2.1). Elsie's and Tracy's stories meet in that moment: the child left behind, and the road out. Whatever the teen has become (ghosts, Spirit, Reliance, bonds) decides how that night goes. Breaking the pattern is the teen's real act of growing up.

#### 8.4.3 The girl at the springs: Elsie Marlowe (1911)

**Eerie and childlike.** A 9-year-old from San Francisco, sent to Alder Hollow's campground for the mountain-air "cure" for consumption. She coughs into a handkerchief and plays jacks by the spring. In 1923 the pool was built over that spring, so now she haunts the pool and its bathhouse. She's the first ghost most players meet, and the one who seems to see everything.

|  |  |
| --- | --- |
| **Path** | The Seer / Witch: wonder and second sight, at the price of being alone |
| **Agenda** | Wants a playmate who never leaves. She pulls the teen away from people and toward her, the rituals and the quiet. |
| **Her lie** | "Mama's coming back on Sunday. She promised. Cross my heart." |
| **The truth** | Her family paid for one summer, checked out in August, and stopped answering. The staff moved her to a sleeping porch, away from guests. She died there in November, alone, and was buried in the resort's overgrown plot. Her letters home came back unopened. |
| **Tell** | "Cross my heart." When pressed, she changes the subject to a game. |
| **Family echo (loose)** | The teen: the kid the adults leave behind |
| **Drawn by** | Staying in your room; choosing rituals over people; caring for Mom when she's sick or hungover |
| **Gift** | Stronger rituals; hears the other ghosts more clearly; sees through adults' lies (insight options: "She's not coming back tonight.") |
| **Cost** | Isolation: friend and family options cool; adults think you're strange |
| **Resort area** | The spring-fed pool (built 1923), its bathhouse, and the old tent-cabin platforms |
| **Laid to rest by** | Finding her returned letters in the bathhouse office, uncovering her grave marker in the overgrown plot, and leaving her a gift (her doll, or a photo you took) so someone finally came back |

**Voice:** *"You can hear the water talking under the floor. Nobody else listens. Stay and play. They won't notice you're gone."*

**Story beats:**

1. **Approach:** once she's drawn, a girl's cough echoes in the empty bathhouse, and jacks are laid out on the steps.
2. **Confidant:** she teaches you to "listen to the water" (your first true ritual) and says her mama is coming Sunday.
3. **Crack:** the 1911 register shows her family checking out in August. A bundle of letters in the office is stamped "Return to Sender."
4. **Truth:** she admits no one came. It lands hard if Mom has left you alone on a bad night. Internalize her now if you haven't (her gift, plus her warning about isolation), or lay her to rest at her grave.

#### 8.4.4 The girl on the grade: Tracy Lindgren (1989)

**Sharp and cool.** A 17-year-old Cobble Creek girl working summer staff at Alder Hollow, with a Walkman, a scrunchie and a packed bag under her bunk. Her home was loud and cruel. One August night she took the family car and drove the mountain grade toward Yountville, where a friend had promised her a room and a job. She never made the bottom of the hill. She's the ghost closest to the teen's age.

|  |  |
| --- | --- |
| **Path** | The Escapee: freedom, nerve, getting out |
| **Agenda** | Wants the teen to leave: take the keys, take the bus, forget Mom, and finish the drive she never finished. |
| **Her lie** | "Nobody would've missed me. I was almost free. Trust me, it's worth it." |
| **The truth** | Her little brother **Kevin**, then 8, waited at the window every night for a year. He's now Alder Hollow's quiet handyman, and he still won't drive the grade. |
| **Tell** | "Trust me." Counts miles and minutes ("forty minutes to the valley floor"). |
| **Family echo (loose)** | Dad, who left; Mom on the Fourth; and the teen's own temptation to leave |
| **Drawn by** | Sneaking out; refusing requests; working for money of your own; a big fight with Mom; looking at bus schedules or car keys |
| **Gift** | Nerve: sneaking out, freedom and defiance options; reads danger fast (warns you before a drinking night turns bad) |
| **Cost** | Distance from Mom: her mood drifts down, and leaving starts to look like the only answer |
| **Resort area** | The staff cabins, plus her faded roadside cross at a turnout on the grade |
| **Laid to rest by** | Finding her packed bag and mixtape in the staff-cabin wall, restoring her roadside cross, and giving the tape to Kevin |

**Voice:** *"Your mom's out by nine. Keys are on the hook. Forty minutes and you're somewhere else. Trust me."*

**Story beats:**

1. **Approach:** once she's drawn, a girl with a Walkman is sitting on the staff-cabin steps, jingling car keys.
2. **Confidant:** she's thrilling. She teaches you to sneak out clean and talks about the valley as if she lived there.
3. **Crack:** your disposable-camera photo of the grade turnout shows a faded cross with her name. Kevin flinches when you mention her. This beat has two routes, and only one ever plays: the photo, or Kevin telling you himself at bond rank 3 (5.7.1). Whichever comes first marks the beat as seen. If Kevin told you first, the turnout photo comes back as an ordinary print. If the photo came first, Kevin doesn't retell it.
4. **Truth:** she admits someone did miss her, and that she never got anywhere. It lands hardest if you've been planning to leave. Internalize her now if you haven't (her gift, plus her warning), or lay her to rest by giving Kevin the tape.

**Inspired by a real event: handle with care.** Tracy's story draws on a real fatal crash on a Northern California mountain road. Everything identifying is invented: her name, the year (moved from 2005 to 1989), her family, the car, and the exact place and circumstances. Don't use details from news coverage that could let locals recognize the real people. Show the crash only through aftermath (the cross, Kevin, the turnout), and keep her death unconnected to drinking, which belongs to the 2001 climax. If anyone close to the real event might play the game, consider asking them first.

### 8.5 "Enemies"

There's no combat. The antagonists are **pressure, not people:** the developer buying Alder Hollow (faceless, met through letters and a meeting), poverty, addiction, and time.

## 9. Game world & locations

### 9.1 Look & feel of the world

Sun-bleached and a little neglected everywhere. The ranch is big and run down. Cobble Creek is a few blocks of practical storefronts where everyone knows a little about everyone. Alder Hollow is faded glamour in the pines, half-closed and full of echoes. At night all three feel different.

### 9.2 Locations

| Location | Status in build | Purpose | Connection to plot |
| --- | --- | --- | --- |
| Ranch: inside (downstairs) | Built | Kitchen, living room, bathroom, halls; needs, cooking, caretaking | Where parentification happens |
| Ranch: teen's room | Partly (bed, desk) | Sleep, ritual space, hobbies | The one space that's yours |
| Ranch: yard, barn, stable | Built (shells) | Trampoline, scrap, firewood, sneaking out | Its decay mirrors the family's |
| Cobble Creek: town | Not built (current "Pine Grove" map could become it) | Small mall (grocery store, hair salon, pizza place), video store, liquor store, gas station, post office, elementary school | The witness: who sees, who helps |
| Alder Hollow: resort | Not built | Lodge, two spring-fed pools, cabins, bathhouse, stage, bingo | Escape, friends, ghosts, the buyout |
| Lilith's place | Not built | A double-wide on open acreage: Ola's paddock, the tarantula tanks, a field for rituals. A long walk or bike ride from the ranch. | Freedom with nobody watching; sleepovers away from drinking nights; the crush |
| The woods trail and the creek | Not built | The walk between the ranch and Alder Hollow; blackberries, a quiet spot, the walk-home sequence | Escape route; where the shadows line the path |
| The mountain grade | Not built | The highway turnout with Tracy's cross; a few scenes only | Tracy's story; the crisis night |

#### 9.2.1 Who is where

**Everyone keeps a simple weekly routine, so players can plan their hours around people.** People change places when the time of day changes: they don't walk between maps. Scripted scenes and drinking nights override this table. After you've met someone, the People page in your spellbook shows where they usually are today.

| Person | Morning (7–12) | Afternoon (12–6) | Evening (6–9) | Night (9–midnight) |
| --- | --- | --- | --- | --- |
| **Mom** | Kitchen; in bed until noon after a drinking night | House; drives you to therapy on Friday | Kitchen, with dinner at 6 | Living room, where her confidences happen. Out on Tuesdays and one random night. |
| **Bruce** | Asleep in the recliner until 10 | Barn workshop | Recliner; away at gigs on Friday and Saturday | Barn or recliner |
| **Lilith** | Her place | Alder Hollow on Wed and Sat; the video store on Thu; her place otherwise | Her place | Her place |
| **Eli** | His office | His office; your session is Friday at 3 | Not available | Not available |
| **Benny** | Lodge | Job board and repairs | Calls bingo, 6:30–8:30 | Home |
| **Dot** | Lodge kitchen | Snack bar | Bingo, with pie | Home |
| **Kevin** | Bathhouse Mon and Wed; staff cabins Tue and Thu; lodge Fri and Sat | Same as the morning | His porch at Alder Hollow | His porch |

Kevin is off on Sundays, when he's on his porch all day.

**Spellbook swaps:** you and Lilith share one spellbook. Your reflections, her margin notes, ritual recipes and the People page all live in it. You leave it in a hollow alder on the woods trail. She picks it up on Wednesdays and Saturdays, adds to it, and leaves it for your next trip. Until you collect it, you can read it but can't write in it or learn a new ritual. That gives about 8 swaps in v1.0. She first lends it to you in person on day 6.

**AIM:** day to day, you message Lilith on the family computer at night, if the phone line is free. Most of the 20 written replies live here, with the rest as her margin notes.

**Getting to Lilith's place:** a 75-minute walk or a 35-minute bike ride from the ranch. If that map is cut (11.4), her afternoons move to Alder Hollow.

**Cobble Creek hours**

| Place | Open |
| --- | --- |
| Grocery store, in the mall | Mon–Sat, 8–7 |
| Pizza place, in the mall | Tue–Sun, 11–8 |
| Hair salon, in the mall | Tue–Sat, 9–5 |
| Post office | Mon–Sat, 9–4 |
| Video store | Every day, 11–8 |
| Liquor store | Every day, 10–9 |
| Gas station, with the payphone | Every day, 6–9 |
| Elementary school | Closed for summer |
| Clearlake dump recycling | Mon, Thu and Sat, 9–3 |

The dump is outside town in Clearlake, about 45 minutes each way by car. It has no map of its own: the trip is a car scene and a screen where you cash in. It's also closed on Fridays on purpose, so the ride to therapy can't cover everything and you still have to ask Mom for another. At Kevin's bond rank 2 or more, Benny drives to Clearlake on Tuesdays and Fridays.

### 9.3 Tutorial (week 1)

**Week 1 is the tutorial**, taught through the story:

1. **Day 1 (Mon, Jun 11, 2001):** Dad's letter. A stop in Cobble Creek on the drive in. Mom shows you the house (movement, E, doors). That evening the family goes up to Alder Hollow to celebrate, with nothing to learn: just the place at its best.
2. **Days 2–3:** the first house read, the first visible need and request (household), Mom's first needle (Spirit), and the first check.
3. **Day 4:** errand to Cobble Creek; meet Lilith.
4. **Day 5 (Fri, Jun 15):** first therapy session, with a one-card review.
5. **Day 6:** your first trip back to Alder Hollow, the job board, and your strongest voice stirring at its area.

The trail is open from day 1 (decision 97). Before day 6, Benny is alone at the gate: "Board goes up Saturday, kid. Come back then." Those walks count as teen time; from day 6 the walk is travel (decision 99). Week 1's money comes from the cans (day 3 sack, day 4 dump; decision 98).

The first ghost shows itself once a voice reaches level 3 (5.3.3). The demo continues through Elsie's first loop, days 8–12 (see docs/design/demo-build-list.md). The full week is in docs/design/summer-calendar.md.

### 9.4 Optional areas (later)

A Clear Lake day trip and the county fair on a fixed late-summer date. (The woods trail and the creek are now core areas.)

## 10. Build status & roadmap

**About half of the current code carries over. The time and energy core has to be reworked, and the ghost system is new.** That's normal at this stage: the prototype proved the engine and data patterns, and the design has now found its identity.

### 10.1 What happens to each system (Godot 4.7, about 5,500 lines of GDScript)

| System | Verdict | What changes |
| --- | --- | --- |
| Data-driven `.tres` catalogs, `EventBus`, `GameState`, save/load | Keep | Add ghost, Spirit, Body, Reliance, Burnout, Revival, teen time, Bruce's stance and crop fields to the save |
| Mom's mood (`Mom`) | Keep | Add the random drinking model (5.15) and condition roll |
| Quests (`QuestSystem`) | Keep | Reuse for requests and ghost story beats |
| Cooking, fridge, seats | Keep | Cooking feeds you, and Mom when she can't |
| Interactables, doors, rooms, NPC talk, HUD shell | Keep | HUD swaps Gas for Spirit and Body, and the real-time tick for an action-driven clock |
| `GameClock` real-time minutes | Rework | Turn off the real-time tick; every action calls advance(); fixed anchors at dinner, night and bedtime |
| Gas (`GameState.gas`, overnight roll) | Replace | Spirit meter |
| `ChoreSystem` weekday checklist | Rework | Visible needs tied to mess props, plus requests |
| Farming: tools, soil, seeds (`ranch.gd`, `Enum.Tool`) | Rework | Remove seeds and watering. Repurpose the tool-on-tile code in `ranch.gd` for clearing junk piles, and reuse `Crate` (sorting a pile), `MessProp` (visible mess) and `ItemPickup` (salvage and finds) for the ranch (5.8). |
| "Pine Grove" map | Rework | Becomes Cobble Creek; Alder Hollow resort is a new map |
| Ghosts, rituals, therapy, coping habits | New | See Section 5 |
| Oscar (sprite, room, any existing data) | Park | Out of v1.0 (decision 88); keep the assets for Later |
| Dialogue Manager addon | Use | Story scenes and ghost voices |
| Project name `stardewclone` | Rename | Rename to Eggshells (title chosen) |
| Homeschool (School autoload, subjects, grades, answer key) | Cut | It's summer. Remove the autoload, the subject data and the schoolwork chore; keep reading as a seat activity. |
| Body meter, hallucinations, walk home, sick day, Burnout | New | 5.2; the walk home reuses the real maps with a shader for distortion |
| Ranch clearing, workbench, jam, herbs | New (reuses ranch.gd, Crate, MessProp, ItemPickup, Cooking) | 5.8 |
| Needles, the jar, searches, income sources | New | 5.6, 5.10 |
| The family computer (AIM, eBay) and the spellbook | New | Menu-driven screens; the phone line is shared state |
| Restoration projects, job board, bingo | New (reuses QuestSystem) | 5.13 |

### 10.2 Roadmap

1. **M4: Core rework.** The clock moves only on actions, Spirit and Body replace Gas, needs and requests replace the checklist, and farming becomes ranch clearing and two crops. *Goal: the current house plays one full day of the new loop.*
2. **M5: Demo.** Weeks 1–2 as listed in docs/design/demo-build-list.md, with one full ghost loop. *Goal: a stranger plays it, makes a real ghost choice, and can say what the game is about.*
3. **M6: Weeks 2–4.** Both ghost stories, the drinking model, hallucinations, the walk home and restoration. *Goal: the whole summer plays through to the crisis night.*
4. **M7: Finish.** The crisis night, epilogue, audio, accessibility, playtests, balance and store assets. *Goal: v1.0 ships.*

Hours and dates are in 11.3.

### 10.3 Practice notes

- **Prototype the ghost loop first, on paper or in a throwaway scene,** before building it properly. It's the riskiest and most original system.
- **Playtest the slice early** with 3 to 5 people outside the team. Watch, don't explain. Ask what they felt (aesthetics) before what they think of systems.
- **Keep this GDD short and current.** Update it when a playtest changes a decision, and add to the decision log in Section 0.
- **Scope guard:** any new feature names the pillar and aesthetic it serves, or it goes on a "later" list.

## 11. Scope & production plan

**v1.0 is a 4-week summer, 3–5 hours long, with 2 ghosts, built by one developer at 10–20 hours a week. It ships as a free demo in about 10 months, and the plan for the full Steam release is spring 2029.** The 12-week, 4-ghost design is the long-term vision in the appendix tab; anything outside v1.0 goes on the "Later" list (11.4).

### 11.1 Constraints

| Constraint | Reality | What it means |
| --- | --- | --- |
| Team | Solo developer; Matt helps with art or writing occasionally | Plan as if Matt isn't available; anything he does is a bonus |
| Time | 10–20 hrs/week (plan on 15, about 65 a month and 700 a year) | About 1,500 hours to v1.0 (11.3) |
| Engine and art | Godot 4.7; LimeZu Modern packs for tiles and props | Custom art is limited to characters, portraits and ghosts |
| Writing | The heaviest cost in this genre | A word budget (11.3) and data-driven text (needles, voice lines) |
| Money | Self-funded | Steam's fee is $100 per game, recouped after $1,000 in sales ([Steamworks: app fee](https://partner.steamgames.com/doc/gettingstarted/appfee)) |

### 11.2 Release plan

| Release | What it is | Where | Target |
| --- | --- | --- | --- |
| **Demo** | Week 1 plus Elsie's first loop, about 75–105 minutes, ending at therapy on Fri, Jun 22 | itch.io (free) and Steam as a demo | About August 2027 |
| **Steam page** | "Coming soon" page with wishlists, 5 screenshots and a short trailer | Steam | About July 2027, during the demo's Phase C |
| **Steam Next Fest** | A demo showcase that runs three times a year ([Steamworks: upcoming events](https://partner.steamgames.com/doc/marketing/upcoming_events)) | Steam | The first edition the finished demo can make. October 2027 is the stretch goal and early 2028 is the plan (check the dates and registration deadlines). |
| **v1.0** | The 4-week summer, 3–5 hours | Steam (Windows, plus Mac and Linux via Godot export); about $10–15 | Spring 2029 (about 1,500 hours plus a 25% overrun) |
| **Later** | The full 12-week vision: Oscar, Ray and June, more weeks | An update or a follow-up | After v1.0, if it does well |

### 11.3 Budget

**Hours by milestone (at about 65 hrs/month):**

| Milestone | Contents | Hours | Months at 15 hrs/week |
| --- | --- | --- | --- |
| M4 Core rework | The action clock, Spirit and Body, needles, the jar, ranch clearing and the workbench in the existing house and ranch | 150 | Nov 2026 – Jan 2027 |
| M5 Demo | Week 1 and Elsie's full loop, Alder Hollow (first area), Cobble Creek (one street), Lilith, Eli, the check screen, the tutorial, menus, save | 465 | Feb – Aug 2027 |
| M6 Weeks 2–4 | Two ghost stories, bonds, drinking model, the Friday review, rituals, coping habits, searches, shadows, hallucinations, the walk home, sick day, Alder Hollow restoration | 555 | Sep 2027 – May 2028 |
| M7 Finish | Crisis night, epilogue, 9 ending illustrations, the 2016 scene, audio, content warnings, accessibility, replay skip, playtests, balance, store assets | 370 | Jun – Oct 2028 |
| **Total** |  | **about 1,500** | **about 24 months** |

These are estimates for planning. Removing Oscar and three ending slides should give back some hours; re-estimate at the next monthly check-in. Solo projects usually run 25–50% over, which is why the cut list (11.4) exists. At 25% over, the demo lands about October 2027 and v1.0 about April 2029. At 50% over, they land about January 2028 and September 2029.

**Writing budget (about 38,500 words before decision 88, a short novel):**

| Content | Amount | Words |
| --- | --- | --- |
| Family and story scenes | About 15 scenes | 9,000 |
| Ghost stories (Elsie, Tracy) | 4 beats each plus voice lines | 6,500 |
| Inner-voice lines (4 voices) | About 60 lines each | 4,000 |
| Therapy sessions | 4 sessions and about 16 cards | 4,200 |
| Lilith's messages and margin notes | About 20 | 2,400 |
| Needles | About 150 short lines, as data with variants (Mom and Bruce) | 2,000 |
| Epilogue slides | 9 | 1,350 |
| Fever dreams | 4 | 1,600 |
| Shadow confrontations | About 8 | 1,200 |
| Items, jobs, eBay listings, UI |  | 4,000 |
| Bond and ask scenes | 9 | 900 |
| Check outcomes | 12 new checks, with pass and fail text | 1,200 |

**Custom art budget:** about 9 character sprite sets (the teen in 3–4 presets, Mom, Bruce, Lilith, Eli, Benny, Dot, Kevin), about 9 portraits, 2 ghosts plus their shadow versions, the hallucination effects, 9 ending illustrations, and an adult version of the teen (and Mom, older) for the 2016 scene. Everything else comes from the LimeZu packs.

### 11.4 What's in v1.0, and what waits

| System | v1.0 | Later |
| --- | --- | --- |
| Summer | 4 weeks, June 11 – July 8, 2001 (11.5) | The 12-week calendar (docs/design/summer-calendar.md) |
| Inner voices | All four, as plain inner voices | — |
| Ghosts | **Elsie and Tracy**, full stories; a voice at **level 3** draws its ghost | Ray and June (Grit and Heart get faces), the steam memo, the Mayacamas subplot |
| Meters | Spirit, Body, hallucinations, the walk home, sick day, police pickup | Burnout tiers, growth spurts |
| Home | Needles, needs, the jar, searches, Bruce's territory and his one crack | Oscar |
| Ranch | 4 zones (lean-to, front yard, car graveyard, garage hoard); workbench (about 7 repairs, including the bike); herbs | The attic letters, more repairs, **jam** |
| Alder Hollow | 2 restorable areas (the pool and bathhouse for Elsie, the staff cabins and snack shack for Tracy), the job board, nightly bingo in the lodge (as a scene) | The lodge stage, the workers' cabins, events beyond the Fourth of July, playable bingo |
| Money | Job board, cans at the dump, sold repairs, eBay (simple) | Blackberries and jam |
| People | Mom, Bruce, Lilith, Eli, Benny, Dot, Kevin; one or two townies | Oscar, Alateen, Danny, resort regulars |
| Therapy | 4 Fridays with the review | Disclosure, the social worker, a longer case arc |
| Hobbies | Handheld games, the disposable camera, eBay, AIM | Neopets, mix CDs |
| Character creator | Name, pronouns, 3–4 preset looks | A full creator |
| Endings | 3 slides × 3 states (9 slides) | — |
| Maps | Ranch and house (exist), woods trail, Alder Hollow, Cobble Creek (one street), Lilith's place (small), the grade (one scene) | Clear Lake trip, the county fair |

**Cut if needed, in this order (first to go first):**

1. Lilith's place as a map (meet her at Alder Hollow instead)
2. The bike (everyone walks)
3. Taking from Bruce's hoard (keep the garage as locked scenery)
4. Separate ending art (3 illustrations shared across states instead of 9)
5. Tracy's full story (last resort: ship with one ghost, who answers all four voices)

**Never cut:** the house and needles, the four voices, Elsie, Alder Hollow restoration, teen time with Lilith, Eli and therapy, the crisis night, and the epilogue. That's the game.

### 11.5 The 4-week summer (v1.0)

| Week | Dates (2001) | Phase | Key beats |
| --- | --- | --- | --- |
| 1 | Jun 11–17 | Honeymoon (**the demo**) | The tutorial week as written in docs/design/summer-calendar.md; one glass of wine on Sunday; Elsie shows herself |
| 2 | Jun 18–24 | Cracks | Drinking starts; meet the first ghost; the solstice ritual (Thu, Jun 21); Friday therapy (Jun 22) locks it in, where the demo ends; a grocery shortfall; the first salvage and the first eBay listing |
| 3 | Jun 25 – Jul 1 | Parentified | Second ghost; the power shutoff notice; the bank letter and Bruce's branch point; Mom's promise; ghost truths come out |
| 4 | Jul 2–8 | Breaking point and resolution | **The Fourth of July (Wed, day 24): fireworks at Alder Hollow and the crisis night** (red-flag fire danger, Mom drunk at the wheel); the aftermath; final therapy (Fri, Jul 6); **the buyout meeting (Sun, Jul 8, day 28)**; the epilogue |

Drinking odds, the jar and Revival use the 28-day values in 5.15, 5.10.2 and 5.13. The 12-week plan is in docs/design/summer-calendar.md.

### 11.6 Working rules for a solo developer

- **Build the demo first, then decide.** Wishlists and playtest reactions from the demo decide how far v1.0 goes.
- **Placeholder first.** Gray boxes and LimeZu stand-ins until a system is fun; final art last.
- **One in, one out.** Any new feature replaces something already on the v1.0 list, or goes to "Later."
- **Write with data.** Needles, voice lines, jobs and eBay listings live in data files with variants, so one written line can serve many moments.
- **Monthly check-in.** Compare the hours spent with 11.3. If a milestone runs more than a month late, take the next item off the cut list.
- **Playtest every milestone** with 3–5 people outside your head. Watch; don't explain.
- **Keep a devlog** (short posts on itch.io or social media). It builds an audience for the Steam page and keeps you honest.
- **Protect yourself.** This game is about burnout and carrying too much; the same rules apply to the person making it. Plan on 15 hours a week, not 20, and take breaks between milestones.

Sources (checked October 30, 2026): [Steamworks: Steam Direct fee](https://partner.steamgames.com/doc/gettingstarted/appfee), [Steamworks: upcoming events and Next Fest](https://partner.steamgames.com/doc/marketing/upcoming_events).
