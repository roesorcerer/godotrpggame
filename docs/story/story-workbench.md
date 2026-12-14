# Eggshells: Story Workbench

*v0.2 · Dec 11, 2026 · story direction and writing structure for v1.0 (4-week summer)*

This is where the story gets written. The GDD is still the source of truth for systems. Where this doc's **decisions from Dec 11** (section 0) disagree with the GDD, this doc is newer, and the GDD needs the change logged (section 0.2).

The sections come from the story tools in `mockGenerators.js`:

| Generator in the repo | Section here | What it's for |
| --- | --- | --- |
| `generateMockAgentFeedback` (6 agents) | 1. Writers' room | Six questions to run against every scene |
| `generateMockStoryBible` | 2. Story bible | Facts that every scene must agree with |
| `generateMockQuest` | 3. Beat workshop | One template per story beat |
| `generateChoiceConsequenceMatrix` | 4. Choice–consequence matrix | What every big choice changes, and what it writes back into the bible |
| `checkContinuity` | 5. Continuity checker | Rules to check a draft against before it goes into Dialogue Manager |
| `generateMockPitchPackage` | 6. Story pitch | The short version for the Steam page, devlog and playtesters |

Labels: **Decided** is from the GDD or from your answers on Dec 11. **Proposed** is my suggestion as story writer. **Open** still needs you.

---

## 0. Decisions

### 0.1 Decided on Dec 11, 2026

| # | Decision | What it changes |
| --- | --- | --- |
| D1 | **Oscar is out of v1.0.** | The teen is Mom's only child at home. His beats, meters, needles and ending slide are cut. Elsie's family echo moves to the teen. |
| D2 | **The year is 2001.** It should loosely represent Northern California in 2001, not as a history lesson. | The calendar moves (2.6). MySpace becomes AIM. |
| D7 | **On the crisis night, Mom takes the car alone.** Bruce stays behind. | The scene is only about her leaving. Bruce's stance changes what happens before and after, not who drives. |
| D6 | **The epilogue is 15 years later: summer 2016.** | The teen is about 29. The 2015 Valley Fire stays on the drive in, a year old (GDD 7.5.5 as written). |
| D3 | **The crisis night is about Mom.** | New crisis night (2.6, 4.2). The ending slides become Self, Mom and Alder Hollow. |
| D4 | **The player's goal: help restore Alder Hollow, and get to be as much of a teen as possible in spite of the abuse.** | The beat designer's question now asks about both (1.1). Hobbies, Lilith and fun are a goal in their own right, not only a way to recover Spirit. |
| D5 | Central question, speech patterns and continuity rules are approved. | — |

### 0.2 GDD changes these decisions need (Done, Dec 11)

All applied to the GDD (decision log rows 88–93) and the Demo build list. The Summer calendar (12-week plan) was updated on Dec 14: docs/design/summer-calendar.md, 2001 dates, Oscar removed.

- [x] Decision log: add rows for D1–D4.
- [x] 1.2 pitch, 3.7 core loop, 4.1 objectives: remove "Protect Oscar"; add "Be a teen."
- [x] 5.6 needs and needles: needles come from Mom and Bruce only; the "golden child" dynamic goes.
- [x] 7.2.1 crisis night and 7.5 endings: replace with 2.6 and 4.2 here.
- [x] 8.2.1 Oscar's arc: move to the Later appendix (docs/design/appendix-later.md).
- [x] 11.4 "never cut" list: remove Oscar.
- [x] 11.5 and the Demo build list: the new 2001 dates (2.6).
- [x] 5.14 hobbies, 9.2.1: MySpace becomes AIM.
- [x] 7.5: "ten years later" becomes fifteen; the teen is about 29, not 24. The 2016 year and the fire stay.
- [x] The resort is **Alder Hollow** in game text, not Pine Grove (decision 68).

### 0.3 Decided on Dec 14, 2026

| # | Decision | What it changes |
| --- | --- | --- |
| D8 | **Demo only: Elsie arrives on day 7 whatever the voices are.** | The demo always plays her loop (days 8–12). v1.0 keeps the level-3 rule; activity voice points are built next (GDD decision 96). |
| D9 | **The trail to Alder Hollow stays open.** Before day 6, only Benny is there: "Board goes up Saturday, kid. Come back then." | The walk counts as teen time on days 2–5 (GDD decisions 97, 99). |
| D10 | **A normal grocery week costs about $60; week 1's money comes from the cans** (day 3 sack, day 4 Clearlake dump). | Short always means less food (GDD decision 98). |
| D11 | **Elsie beat 1 has two decisions:** how you approach, and how you answer the jacks. At most 2 voice points. Playing jacks with her is not teen time. | 3.4 beat 7. |
| D12 | **The walk to Alder Hollow is teen time only on days 2–5.** From day 6 it's travel. | GDD decision 99. |
| D13 | **Elsie's approach plays on the first Alder Hollow visit on days 8–10.** No visit by the night of day 10: the jacks turn up on the windowsill. The solstice plays either way. | 3.4; beat 8 can't depend on `elsie_approached`. GDD decision 99. |
| D14 | **docs/ in the repo is the only source of truth.** The Drive copies are archived. | GDD decision 100. |

### 0.4 Still open

- [ ] Does the custody secret still fit without Oscar? (Proposed version in 2.2.)
- [ ] Names: the video store clerk, 1–2 townies, 4 regulars, the Mayacamas rep.
- [ ] Real people: if Mom, Bruce or Dad come from your own life, decide how to protect them before their scenes are written.

---

## 1. Writers' room

### 1.1 The six questions

Read each scene six times, once per role. A "no" means another pass.

| Role | The question |
| --- | --- |
| **Narrative director** | Does this scene test the central question (1.2) and tie what's going on outside to the teen's inner need? |
| **Worldbuilder** | Does it obey the world rules (2.5) and suggest Northern California in 2001 through objects, not exposition? |
| **Beat designer** | Does it give the player a chance to restore Alder Hollow or to just be a teen, and does home push back on it? Is there a choice voiced by one of the four voices, a consequence, and a pointer to the bigger story? |
| **Dialogue editor** | Could you tell who's talking with the names hidden? Does anyone explain something they wouldn't actually say? |
| **Continuity checker** | Does it pass every rule in section 5? |
| **Pitch producer** | Could a playtester tell someone about this moment in one sentence? |

### 1.2 Story direction

**The central question (Decided):**

> **Do you have to earn being loved?**

Everything in the house says yes. Each ghost offers a wrong way out:

- **Elsie: stop needing anyone.** Go inward, where nobody can leave you.
- **Tracy: leave.** If they won't love you, go.
- **The answer the game builds toward:** stay, and let someone help. That's Eli, Lilith's third ask ("you didn't have to fix anything") and, on the crisis night, calling for help.

**The two player goals (Decided, D4):**

- **Restore Alder Hollow:** the place where effort counts.
- **Be a teen:** AIM with Lilith, the Game Boy, the trampoline, photos, bingo, sneaking out. The house steals this time and the game counts it as a loss. A summer with no fun in it is the parentified ending, even if the resort is saved.

The two goals pull against each other and against the house. That's the daily trade-off.

**Without Oscar, the crisis night becomes the story's mirror.** The teen is now the only kid, so Mom leans on them completely: best friend, confidant, caretaker. On the Fourth, Mom tries to do what Tracy did, and what Dad did in his way: leave by the grade. Tracy's ghost has been telling the teen to leave all summer. Now the teen watches what leaving looks like from the other side, the side of the one left behind, which is Elsie's side. Both ghosts meet in that scene.

**Two places about to be lost (Proposed, as before):** the bank letter is about the ranch loan. Home and Alder Hollow both face loss, and only the resort repays effort.

**Writing order (Proposed):** Elsie, Lilith, Eli, Benny and Dot first; Mom and Bruce as one-line needles first, and their big scenes once the tone is set.

### 1.3 Speech patterns (Decided)

| Character | Pattern |
| --- | --- |
| Mom (Doris) | Turns every subject back to herself. "Babe" when she needs something. Warmth and blame in the same sentence. |
| Bruce | Short statements, not questions. Talks past the teen to the room. "Go do whatever it is you do." |
| Eli | Asks, waits, repeats your words back. Never says "I understand." |
| Lilith | Easier in writing than out loud: AIM away messages and margin notes. Jokes to dodge feelings. |
| Benny | Answers with a story from the old days. |
| Dot | Feeds you before she asks anything. |
| Kevin | Few words. Talks about what's broken instead of what he feels. |
| Elsie | "Cross my heart." Asks questions like a child; turns things into a game when pushed. |
| Tracy | "Trust me." Counts minutes and miles. Talks about the valley as if she's been there. |

---

## 2. Story bible

### 2.1 Theme and tone

- **Design statement (GDD 1.2):** feel what it's like to build a self out of whatever is around you when the adults can't hold you, and see that the self you built was a choice.
- **Central question:** do you have to earn being loved?
- **Player goals:** restore Alder Hollow; be a teen.
- **Tone:** comforting on the surface, heavy underneath, quietly eerie at night.
- **Ending feeling:** a homecoming that doesn't come home.

### 2.2 Characters

**The teen**

- An only child at home now. Raised by an addicted father to be self-sufficient.
- Wants: stability, and a normal summer.
- Needs: to be cared for without having to earn it.
- Wound: Dad's goodbye letter. *Proposed:* the teen made the call the night Dad passed out, which ended his custody. Mom tells it as "you're the reason he's gone" when she's drunk. A fever dream shows what really happened. (Formerly Oscar's secret; now it belongs to Mom's needles.)
- Never: fixes the family. No check stops Mom drinking.

**Doris (Mom)**

- Treats the teen as her best and only friend. Without Oscar, there's no golden child to compare with: the teen is everything to her, the confidant on good nights and the one to blame on bad ones.
- Wants: to be adored, and not to be alone.
- Hides: her income (sex work, implied, never shown); her shame about her family in Redding.
- Warmth: real. Fun nights, a ride to town for a movie "just because."
- Arc (Proposed): see 2.6.

**Bruce**

- Cold to hostile, with one crack (his father's guitar, one song).
- Hides: the inheritance is gone and the ranch loan is behind (Proposed).
- Never: becomes an ally.

**Dad**

- Only in the opening letter.

**Lilith (Danielle)**

- Friend, first crush (unrequited), source of the witchcraft. Double-wide, Ola, tarantulas. Never comes to the house.
- 2001: talks to the teen on AIM at night and in the spellbook.

**Eli Brightwater**

- Court-ordered therapist in Clearlake. The first kind man in the teen's life. Must report danger.

**Benny and Dot**

- Alder Hollow's owners, torn about the buyout. Bingo, pies, Dot's medical bills.

**Kevin**

- Alder Hollow's handyman. Tracy's brother: 8 in 1989, **20 in 2001**. Won't drive the grade.

**Elsie Marlowe (1911)** — Sight or Heart

- Lie: "Mama's coming back on Sunday." Truth: no one came.
- Echo (never stated): **the teen**, the kid the adults leave behind.

**Tracy Lindgren (1989)** — Nerve or Grit

- Lie: "Nobody would've missed me." Truth: Kevin waited at the window for a year.
- Echo (never stated): Dad, and Mom on the Fourth, and the teen's own temptation to leave.

**Parked for later:** Oscar (his arc is in docs/design/appendix-later.md).

### 2.3 Factions

| Group | Wants | Holds | Shows up through |
| --- | --- | --- | --- |
| **The house** (Mom and Bruce) | Money, quiet, someone to blame | Rides, food, the roof, the phone line | Needles, the jar, drinking nights |
| **Alder Hollow** (Benny, Dot, Kevin, regulars) | To survive the summer | Work that counts, belonging, the ghosts | The job board, bingo, Revival |
| **Mayacamas Steam & Power** | The land, for steam wells | Money; Dot's retirement | Letters, a rep at the buyout meeting |
| **The adults who half-see** (Eli, townies, the deputy) | To help within their limits, or not get involved | Reports, rides, a kind word | The video store, the payphone, the deputy |

### 2.4 Locations

| Place | Meaning | Who's there |
| --- | --- | --- |
| The ranch: house | Where you're used; effort doesn't count | Mom, Bruce |
| Your room | The one space that's yours; rituals, being a teen | Ghosts at the bedside |
| Yard and lean-to | Work that's yours; the trampoline | — |
| Bruce's barn and recliner | Off limits | Bruce |
| Woods trail and the hollow alder | The way out; spellbook swaps | Lilith (by note) |
| Alder Hollow: pool and bathhouse | Elsie's place | Elsie, Kevin |
| Alder Hollow: staff cabins | Tracy's place | Tracy, Kevin |
| Alder Hollow: lodge | Bingo, the community | Benny, Dot |
| Cobble Creek | A town that half-sees | Townies |
| Clearlake: Eli's office | The one place you can say all of it | Eli |
| The grade | Getting out; Tracy's cross; the crisis night | — |

### 2.5 World rules

1. The house always needs something; doing everything right never stops the needles.
2. At Alder Hollow, effort counts and changes something you can see.
3. Being a teen costs hours the house wants, and the game always counts it as worth something.
4. The ghosts are never confirmed real or imagined.
5. Every ghost is unreliable.
6. The mountain keeps the people who can't get out, or that's just what poverty looks like. Both readings stay possible.
7. The teen didn't cause the drinking, can't control it and can't cure it.
8. No villains, only people.
9. Information is earned through clues, records and people, never from a ghost alone.

### 2.6 Timeline

**Backstory**

| When | What happened |
| --- | --- |
| Late 1800s | Alder Hollow begins as a campground |
| 1911 | Elsie dies on the sleeping porch |
| 1923 | The pool is built over her spring |
| 1989 | Tracy goes off the grade; Kevin is 8 |
| Spring 2001 | Dad loses custody. Mom marries Bruce. They buy the ranch. |

**The 4-week summer of 2001 (Proposed calendar).** June 12, 2001 is a Tuesday, so the summer starts a day earlier to keep Monday as day 1 and Friday as therapy.

| Day | Date | Anchor |
| --- | --- | --- |
| 1 | Mon, Jun 11 | Dad's letter, the move-in |
| 5, 12, 19, 26 | Fri, Jun 15 / 22 / 29, Jul 6 | Therapy with Eli |
| 7 | Sun, Jun 17 | "Just one glass," Elsie at the window |
| 11 | Thu, Jun 21 | The solstice ritual (was day 10) |
| 12 | Fri, Jun 22 | The demo ends at therapy |
| **24** | **Wed, Jul 4** | **The crisis night** (was day 23) |
| 28 | Sun, Jul 8 | The buyout meeting |

**Weekly beats (Proposed)**

| Week | Phase | Mom | Bruce | Alder Hollow / ghosts |
| --- | --- | --- | --- | --- |
| 1 · Jun 11–17 | Honeymoon | Planning a garden. Sleeps in after Tuesday's "date." Sunday: one glass. | "Don't touch the barn." Ignores you. | First evening; meeting Lilith; Elsie at the window |
| 2 · Jun 18–24 | Cracks | First Mean night: "You're the reason your dad's gone." The next morning, pancakes, as if nothing happened. | New guitar strings while the jar is short. | Elsie's loop; the solstice; the first salvage |
| 3 · Jun 25 – Jul 1 | Parentified | The bank letter. A Frightening night, then **the promise**: she swears she's done. 3–5 sober days, and the best days of the summer. | **Branch point** on the bank-letter night: the jar covers it and he stays cold, or it doesn't and he turns hostile. | Tracy draws; ghost cracks; the power shutoff notice |
| 4 · Jul 2–8 | Breaking point | The Fourth: "It's a holiday." The promise breaks. | Hostile: leaves after the Fourth. Cold: stays in the recliner. | The crisis night; the final session; the buyout meeting |

**The crisis night, Wed, Jul 4, day 24** (Decided: Mom, alone, D3 and D7; conditions still Proposed). After the fireworks at Alder Hollow, Mom is drunk and fighting with Bruce. She grabs the keys to drive down the grade alone — "I'm going to Redding," to the family she hasn't spoken to in years. It's red-flag fire weather, with smoke on the ridge.

| Outcome | Requires (Proposed) | What happens |
| --- | --- | --- |
| **Stop her** | Spirit above 0, you're at the fireworks, and a passed red check (Nerve or Grit, 11; +1 each for Lilith rank 4 and Eli rank 3, +1 if Sight read the signs that afternoon) | You get the keys and call for help from the lodge phone. Mom: "You brought cops to my house." The pattern breaks, and she doesn't forgive you. |
| **Go with her** | Everything else, including a failed red check | You get in the car so she isn't alone. It goes off the road at the turnout by Tracy's cross. You both walk away. Nobody is told. |
| **Not there** | You sneaked out, or high Reliance, or isolating | You hear the next morning. Mom is in the hospital. Nobody in the house says what happened. |

Mom never dies. The scene is about breaking a pattern, not punishing the player.

**Epilogue (Decided, D6):** fifteen years later, **summer 2016**. The teen is about 29. The ridge is still black from the 2015 Valley Fire, a year old, with new houses going up. Fifteen years is long enough that the longing has set in properly: Kevin is 35 and runs Alder Hollow if it was saved.

### 2.7 Endings (Proposed, from D1 and D3)

Three slides, each in one of three states (27 combinations), then the pool.

| Slide | States |
| --- | --- |
| **Who you became** | Steady / Guarded / Shadowed (as in GDD 7.5.1). "Guarded" now also covers a summer with almost no time spent being a teen (D4). |
| **Mom** | **Someone saw** (stopped her) / **Same house** (went with her) / **Nobody knew** (not there). Bruce's line as in GDD 7.5.3. |
| **Alder Hollow** | Saved / Partly saved / Lost (as in GDD 7.5.4) |

**The pool scene:** Oscar's line becomes Mom's. *Someone saw:* she's at the bingo bench, sober, awkward. *Same house:* a voicemail on your phone you play. *Nobody knew:* she's not there, and the voicemail is from a number you don't recognize.

---

## 3. Beat workshop

### 3.1 Template

```md
### [Beat name]
**Day / time:** day N (Weekday, Mon DD, 2001), morning / afternoon / evening / night
**Location:**
**Type:** family beat / ghost beat / bond scene / Alder Hollow event / therapy / teen time
**Build status:** idea / outlined / drafted / in Dialogue Manager / playtested

**Premise** (2–3 sentences):

**Central question link:** earn it / stop needing / leave / let someone help
**Player goal served:** restore Alder Hollow / be a teen / both / neither (home pushes back)

**Objectives:**
1.

**Characters:**
| Who | Role in the scene | What they want here | What they hide |

**Choices** (each tagged with a voice):
| Option | Voice | Check (difficulty, kind) | Immediate result |

**If they walk away / fail the check:**

**Consequences:**
- Meters:
- Flags set:
- Later payoff:

**Story purpose:**
- System taught:
- Story revealed:
- Pillar served:

**Words:** estimate / actual
**Line IDs:** e.g. `w1_d03_garden_`
```

### 3.2 Worked example: Elsie, beat 2 (Confidant)

**Day / time:** day 11 (Thu, Jun 21, 2001), night: the solstice
**Location:** the teen's room, then the bathhouse steps in a vision
**Type:** ghost beat · **Build status:** outlined (in the demo)

**Premise:** On the shortest night of the year, the teen does their first real ritual with herbs and Lilith's spellbook. Elsie teaches them to "listen to the water" and says her mama is coming on Sunday. The player chooses whether to take her in, not yet knowing she's lying.

**Central question link:** stop needing. **Player goal served:** be a teen (a private power of your own).

**Objectives:** gather herbs and the spellbook (collected from the hollow alder on Wed); do the ritual; listen; choose.

**Characters:**

| Who | Role | Wants here | Hides |
| --- | --- | --- | --- |
| Elsie | Ghost | A playmate who stays | That no one came back |
| Lilith | Through her margin notes | For the ritual to work, so the teen keeps writing | That she's lonely too |
| Mom (offscreen) | Might walk in | Company; it's a Thursday and Bruce is out | — |

**Choices:**

| Option | Voice | Check | Result |
| --- | --- | --- | --- |
| "Show me how to listen." | Sight | — | Ritual learned; Sight +1 |
| "Is anyone looking after you?" | Heart | Passive, Heart 2 | Her first slip: "Mama will. Sunday. Cross my heart." |
| Keep the ritual hidden | Sight | 7, quick | Fail: Mom knocks wanting to talk ("Babe? You up?"), −5 Spirit, the ritual still counts |
| Take her in | — | — | Settles on Friday (day 12) |
| "Not yet." | — | — | "You'll come back. Everybody says that." |

**If they walk away:** without herbs, Elsie appears for a moment and the choice moves to day 12, after therapy.

**Consequences:** flags `elsie_ritual_done`, `elsie_internalize_pending`. "Cross my heart" returns in beat 3.

**Story purpose:** teaches rituals, herbs and the spellbook swap; plants Elsie's lie; pillar 2.

**Words:** about 700 · **Line IDs:** `w2_d11_solstice_`

### 3.3 Beat list for v1.0

| # | Day | Beat | Type | Status |
| --- | --- | --- | --- | --- |
| 1 | 1 | Dad's letter / the drive up / evening at Alder Hollow | Family | in Dialogue Manager (`dialogue/w1_d01_arrival.dialogue`, `data/beats/d01_*.tres`) |
| 2 | 2 | Mom's garden plans (the honeymoon, and the first needle) | Family | idea |
| 3 | 4 | Meeting Lilith | Bond | idea |
| 4 | 5 | Eli, session 1 | Therapy | idea |
| 5 | 6 | First trip back to Alder Hollow | Alder Hollow | idea |
| 6 | 7 | "Just one glass" / Elsie at the window | Family / ghost | idea |
| 7 | 8–10 | Elsie, beat 1: Approach (3.4) | Ghost | drafted: `dialogue/w2_d08_approach.dialogue` |
| 8 | 11 | Elsie, beat 2: Confidant (solstice). Must not require `elsie_approached` (D13) | Ghost | outlined |
| 9 | 12 | Eli, session 2: the lock-in | Therapy | idea |
| 10 | Week 2 | The first Mean night and the pancake morning | Family | idea |
| 11 | Week 2 | A teen day: Lilith's place, Ola, the tarantulas (teen time with a cost at home) | Teen time | idea |
| 12 | Week 3 | The bank letter / Bruce's branch point | Family | idea |
| 13 | Week 3 | The promise, and the good days after it | Family | idea |
| 14 | Week 3 | Elsie, beat 3: Crack | Ghost | idea |
| 15 | Weeks 2–3 | Tracy, beats 1–2 | Ghost | idea |
| 16 | Week 3–4 | Tracy, beat 3: Crack (photo route or Kevin route) | Ghost | idea |
| 17 | Weeks 3–4 | Elsie and Tracy, beat 4: Truth | Ghost | idea |
| 18 | Any | Bruce's song | Family | idea |
| 19 | 24 | The Fourth of July: the crisis night | Climax | idea |
| 20 | 26 | Eli, final session | Therapy | idea |
| 21 | 28 | The buyout meeting | Alder Hollow | idea |
| 22 | — | Epilogue slides and the pool | Ending | idea |

---

### 3.4 Elsie, beat 1 (Approach)

**Day / time:** the first Alder Hollow visit on days 8–10 (Mon, Jun 18 – Wed, Jun 20, 2001) (D13) · **Location:** the pool and bathhouse · **Type:** ghost beat · **Status:** drafted

**Premise:** The day after the face at the window, the teen walks up to Alder Hollow. The bathhouse is empty except for Kevin, swearing quietly at a pipe (he's there Mondays). A child's cough comes from past the shower stalls, and when the teen looks down, old iron jacks are laid out on the steps. Elsie is heard and felt, never seen.

**Central question:** stop needing. **Goals:** be a teen (a power of your own); restore Alder Hollow (a first look at Elsie's area).

**Demo exception (D8):** she's drawn on day 7 whatever the voices are. In v1.0 the beat waits for Sight or Heart to reach level 3.

**Two decisions, at most 2 voice points (D11):**

| Decision | Option | Voice | Result |
| --- | --- | --- | --- |
| How you approach | Help Kevin with the pipe | Grit | He talks while you work: "Pipes knock." He names the locked office: "Been locked since before Benny's dad." Plants beat 3 |
| | Follow the cough | Sight | Passive Sight 2: "The water under the floor sounds like talking." |
| | Sit on the steps and wait | Heart | The cough comes once more, closer |
| How you answer the jacks | Play a round | Heart | A small cold hand helps you catch. "Your go again." "You'll come back tomorrow?" **Not teen time.** |
| | Read the pattern | Sight, quick, 7 | Pass: the jacks spell E.M., her first clue. Fail: Kevin sweeps them into the drain ("Kids leave junk everywhere"); they turn up on your windowsill tonight |
| | "I know you're there." | Nerve | The jacks scatter. "I wasn't hiding. Cross my heart." Her tell, heard first here. Kevin: "You say something?" |
| | Leave them | — | Someone picks them up behind you; they turn up on your windowsill tonight |

**Flags:** `elsie_approached`; `elsie_clue_initials` (Sight pass); `elsie_jacks_on_sill` (fail, or leave them). No Spirit cost.

**Cut, not canon:** "Better than the last one."

**Later payoff:** the jacks as a gift in beat 4; the locked office in beat 3; "Cross my heart" in beat 2.

**The windowsill** (`dialogue/w2_jacks_sill.dialogue`, no choices, no points): if the jacks went down the drain or were left, they're on your sill that night (beat `d08_jacks_sill`). If you never visit on days 8–10, they turn up there on the night of day 10 instead (beat `d10_jacks_missed`, sets `elsie_jacks_on_sill`). A night scene plays at 9 PM, or at bedtime if you go to bed first.

**For beat 2 (the solstice, day 11):** it must play whether or not `elsie_approached` is set. A player who only met the jacks on the windowsill meets Elsie for the first time there.

**Continuity check:** rule 1 passes (nothing about her family leaving; no Tracy). Rule 3 passes (the trail is open; Kevin is there Mondays). Rule 4 passes (no violence; the cold hand is the only touch). Rule 6 passes (Mon, Jun 18 is day 8). World rule: never confirmed, since Kevin hears only pipes.

## 4. Choice–consequence matrix

### 4.1 Template

```md
| Choice | Immediate result | Long-term consequence | Relationship change | Bible fact updated |
```

### 4.2 The big choices in v1.0

| Choice | Immediate result | Long-term consequence | Relationship change | Bible fact updated |
| --- | --- | --- | --- | --- |
| **Internalize Elsie** | Stronger rituals; you see through adults' lies | Friends' options cool; isolation | Lilith's messages get shorter if you skip her | `elsie = internalized` |
| **Lay Elsie to rest** | Her area heals; Revival +10 | You lose her voice's growth | Kevin: the bathhouse feels "lighter" | `elsie = at_rest` |
| **Internalize Tracy** | Nerve: sneaking out, reading danger | Leaving starts to look like the answer | Mom's mood drifts down | `tracy = internalized` |
| **Give Kevin Tracy's tape** | Revival +10 | You lose her voice's growth | Kevin's bond, and a scene where he drives the grade (Proposed) | `tracy = at_rest` |
| **Pay the jar on the bank-letter night** | Groceries; Mom: "See? *Someone* helps." | Bruce stays cold | Mom + | `bruce_stance = cold` |
| **Hold the money back that night** | Money for yourself or the resort | Bruce turns hostile; danger rises on the Fourth | Bruce hostile; a search is likely | `bruce_stance = hostile` |
| **Believe Mom's promise** (spend the sober days with her) | The best days of the summer; Spirit + | It hurts more when it breaks | Mom + | `believed_promise` |
| **Guard against the promise** (keep up Alder Hollow and Lilith) | Less time with Mom | More Revival; a Sight +1 on the Fourth | Mom: "You don't even trust me." | `guarded_promise` |
| **Choose a teen day over the house** (Lilith, bingo, sneaking out) | Spirit +; counts toward D4 | Needles; Mom alone | Lilith +, Mom − | `teen_days += 1` |
| **Crisis night: stop her** | Keys; a call for help | The pattern breaks | Mom angry for years | `crisis = stopped` |
| **Crisis night: go with her** | Off the road at Tracy's turnout; both walk away | Nobody is told | Mom: never mentions it | `crisis = went` |
| **Crisis night: not there** | You hear in the morning | Mom in the hospital | Silence in the house | `crisis = absent` |

---

## 5. Continuity checker

Search each draft for the warning phrases and check each rule before it goes into Dialogue Manager.

### Rule 1: Knowing too early (high)

- **Warning phrases:** "always knew," "knew all along," "already knew."
- Elsie's family leaving: only after beat 3. Tracy's cross and Kevin: only after beat 3, by one route. The custody night: only clear after the fever dream. Nobody ever says whether the ghosts are real.
- **Fix:** suspect, don't know; let the clue reveal it.

### Rule 2: Effort with no consequence (high)

- **At home:** "finally happy with you," "nothing to complain about" → the needle comes anyway.
- **At Alder Hollow:** "no one noticed," "nothing changed" → show the change.

### Rule 3: Access (medium)

- Lilith never comes to the ranch. Bruce's barn and recliner are off limits. Clearlake only by car. One phone line: AIM and eBay need it free. Town hours and Kevin's routine. The spellbook only after collecting it (Wed, Sat).

### Rule 4: Character and content (high)

- No combat. No physical or sexual violence against the teen on screen. Mom's work never shown; never sexual content involving or around the teen. Mom never dies. Tracy's death has nothing to do with drinking. Bruce is never an ally. Eli never promises to keep a dangerous secret. Coping habits are never funny or rewarded.
- **No Oscar** in v1.0 text, needles or props (D1). Mom has no golden child to compare the teen with.

### Rule 5: Period, 2001, loosely (medium)

| Fine in summer 2001 | Not yet (or avoid) |
| --- | --- |
| AIM and away messages, dial-up, eBay, Neopets | MySpace (2003), Facebook, YouTube, iPod in a teen's hands |
| Disposable cameras, film developed in town | Camera phones |
| Game Boy Color; the Game Boy Advance launched in North America that very week (a want, not a have) | DS, PSP |
| Burned CDs, mix CDs, Napster in the news | — |
| Video store rentals (VHS, some DVD) | Netflix by mail in the town |
| California's energy crisis: blackout warnings on the news | — |
| Payphones, calling cards, landlines | A cell phone for the teen |

Keep it loose: objects in rooms, not history lessons. Nothing about September (the summer ends in July).

### Rule 6: Calendar (medium)

- Jun 11, 2001 = Monday = day 1. Jul 4 = Wednesday = day 24. Jul 8 = Sunday = day 28. Therapy on Fridays (Jun 15, 22, 29, Jul 6). Spellbook swaps Wed and Sat. The dump is closed Fri.
- **Fix:** move the beat, not the calendar.

### Rule 7: Voice (low)

- Hide the names; if two characters could swap lines, rewrite one.

### Draft check log

```md
| Scene | Date checked | Rules failed | Fixed? |
```

| Scene | Date checked | Rules failed | Fixed? |
| --- | --- | --- | --- |
| Beat 1, `w1_d01_arrival.dialogue` | Dec 11, 2026 | None. Near misses: "You did the right thing" in Dad's letter hints at the custody night (rule 1, kept as a clue); a FOR SALE sign implied a listing, not the Mayacamas offer (rule 9) | Yes |

---

## 6. Story pitch

**Logline:** In the summer of 2001, a teenager holding a drinking household together escapes to a dying mountain resort, where the ghosts of its past give their inner voices faces, and each ghost has its own idea of how to survive.

**Short pitch:** You keep the house running and Mom happy, and nothing you do is ever enough. Up the trail, Alder Hollow is about to be sold, and there everything you do counts. Save the resort, and try to get one real summer of being a kid. The ghosts have advice: stop needing anyone, or get out. Both sound like help. Both are lies.

**Player fantasy:** become a teen witch the dead talk to, with a private power no adult can take away.

**Trailer script (Proposed):**
1. *(Dad's letter.)* "Be good for your mom."
2. *(The jar on the fridge.)* "Groceries are Saturday."
3. *(An AIM window: Lilith's away message.)*
4. *(Alder Hollow pool, summer light.)* "Everybody comes here to get better."
5. *(Elsie on the bathhouse steps.)* "Stay and play. They won't notice you're gone."
6. *(Tracy with the keys.)* "Forty minutes and you're somewhere else. Trust me."
7. *(Fireworks over the pines. Mom's car keys on the hook.)*
8. Title: **Eggshells**
