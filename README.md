# Reality World

A browser game (HTML5 canvas, single file, no dependencies) that mixes the genres that are hot right now.
Open `index.html` in any browser to play. Desktop (WASD / arrows) and touch (drag) are supported.

## Trend analysis (searched Dec 2026)

| Trend | Evidence | What we took from it |
|---|---|---|
| **Survivors-like / "bullet heaven"** | Steam added "Bullet Heaven" as an official tag in May 2026; co-op entries and hybrids (e.g. a turn-based deckbuilder from the Vampire Survivors studio) are rising | Core loop: auto-attack, horde waves, XP gems |
| **Roguelites and roguelike deckbuilders** | Roguelite revenue on Steam reached about $400M in 2025 (+80%) and nearly $500M in H1 2026; Slay the Spire 2 was Steam's top seller in March 2026; Balatro is still the benchmark | Pick-1-of-3 **cards** at every level-up, with risky "glitch" cards, plus permanent meta upgrades |
| **Extraction games** | A crowded field of extraction titles is expected in 2026, with the most interesting experiments being hybrids (extraction plus another genre) | **Extraction twist**: a portal opens at 4:00. Extract for 100% of loot. Die and keep 50% |
| **Indie / new-IP boom** | 76 indie or non-sequel games sold 500k+ copies in their first month in 2026 (55 in 2025) | Small scope, strong hook, a distinct theme |
| **Cozy / meta-progression comfort** | Cozy and life-sim titles are doing very well | Gentle permanent upgrades so every run feels like progress |

Gap: I found no reliable 2026 data on hybrid-casual or mobile, so those were not used to drive design.

## The mix

**Survivor-like** + **roguelite cards** + **extraction risk/reward** + **"Reality Shift" mutators**
(Mirror World, Blackout, Swarm Protocol, Low Gravity) that randomly bend the rules every ~55 s.

## v2 additions
- **Card synergies** (Balatro-style): pairing cards such as Fork Process and Null Pointer triggers a named bonus. Cards that would complete a synergy are flagged when offered.
- **Kill-combo loot multiplier**: chain kills to raise shard drops (up to x3, x5 with Jackpot).
- **Portal Guardian** boss: kill it before the portal will extract you.
- **Sound** (WebAudio, no assets; M to mute).

## v3 additions
- **4 new weapons** (as cards): Arc Lightning, Homing Missiles, Proximity Mines, Helper Drone.
- **7 new synergies** (13 total): Storm Front, Swarm Launch, Minefield, Overwatch, Conductive, Salvage, AI Swarm.
- Visual polish and rebalance (glow, trails, packs, surround events, flanking).

## v4: mobile
- Floating touch joystick (analog speed, one finger), pause and mute buttons, auto-pause when the tab is hidden.
- Sharp rendering on high-DPI screens; the camera zooms out on small screens; responsive menus and cards.
- Installable PWA (manifest, service worker, icons): use "Add to Home Screen" for fullscreen play.

## v5: Daily challenge
- One challenge per UTC day, the same for everyone: 2 modifiers (Glass World, Horde Day, Overdrive, Gold Rush, Paper Armor, Time Warp) and a fixed starting weapon. Permanent upgrades are disabled so everyone is equal.
- Seeded randomness for card offers, spawns and drops. This is not a replay system, so exact outcomes still depend on how you play.
- Score = banked shards x10 + kills x2 + time x3 + 1000 for extracting. Best score per day and a streak are saved locally; the first extraction each day gives +100 bonus shards.
- "Copy result" button for sharing. There is no global leaderboard yet (it would need a backend).

## v6: Online leaderboard (Supabase free tier)
Works out of the box offline. To switch the online board on:
1. Create a free project at supabase.com.
2. SQL Editor -> New query -> paste [supabase.sql](supabase.sql) -> Run.
3. Project Settings -> API: copy the **Project URL** and the **anon / publishable** key into [config.js](config.js). Never use the `service_role` / secret key; this file is public.
4. Commit and push. The menu now shows a Leaderboard button, and finished daily runs submit automatically.

How it is protected: the public key can only read the `scores` table. Writes go through one `submit_score()` function that checks the date, the nickname format and profanity, and whether the score is plausible for the time and kills, and it keeps each player's best run per day. This blocks casual forging but is not bulletproof anti-cheat: a determined cheater can still fake a believable score, because the game runs in the browser.

Players choose a nickname (3-16 letters, digits, space, `_ . -`); no accounts or emails are collected. A random player id is stored in the browser to identify your row.

## v7: Music and low-graphics mode
- Procedural music (WebAudio, no files): an Am-F-C-G loop that gets faster and adds drums, hats and an arpeggio as the run intensifies, and when a boss or Reality Shift is active. Toggle in the menu; the in-game mute button silences it too.
- Low-graphics mode (menu toggle, auto-enabled on devices with 4 GB of RAM or fewer, or 4 cores or fewer): no glow, vignette or glitch lines, half the particles, and 1x render resolution.

## v8: More bosses
- **Fork Bomb**: splits into two smaller, faster copies when killed (twice).
- **Null Sentinel**: keeps its distance and circles you, firing a rotating bullet ring plus aimed triple shots.
- **Segfault**: telegraphs a red lane, then dashes through it at high speed.
- **Mini-bosses** appear at 1:15 and 2:30 (two different types per run, seeded in daily runs) and drop a bonus chest. The portal guardian is now a random one of 4 bosses, and you must defeat all of its pieces before you can extract.
- Menu layout fixes for the daily box and narrow screens.

## v9: Difficulty levels
Easy, Normal, Hard and Nightmare (menu selector, saved). They scale enemy HP, damage, spawn rate and speed, your HP, and a banked-shard multiplier (x0.75 / x1 / x1.5 / x2.5). The daily challenge is always Normal, so daily scores and the online leaderboard stay comparable.

## v10: Tutorial
- A 4-page **How to Play** walkthrough opens on a player's first visit and can be reopened from the menu (reopening also re-enables the hints).
- One-time **in-game hints** appear when something comes up for the first time (movement, XP gems, loot, combo, Reality Shift, chest, mini-boss, portal, low HP).
- The level-up screen explains SYNERGY and GLITCH cards.
- Fixed a negative time step on the first frame of a run.

## v11: More enemy types
| Enemy | Looks like | Behaviour | Appears |
|---|---|---|---|
| Spitter | blue diamond | keeps its distance and shoots aimed bullets | 0:55 |
| Spore | green hexagon | bursts into two fast runners when killed | 1:10 |
| Bomber | orange orb | rushes you, then explodes after a short fuse (kill it early) | 1:40 |
| Medic | green cross | heals nearby enemies; kill it first | 1:50 |
| Blinker | purple star | teleports near you (a purple ring shows where) | 2:05 |

Each type gets a one-time hint the first time it spawns.

## v12: New weapons and achievements
- **Prism Beam**: a piercing laser that cuts a line through every enemy in its path.
- **Black Hole**: drops a singularity on the enemy pack that pulls and crushes them (bosses are damaged but not pulled).
- **Firewall**: a shield that blocks one hit (stacking charges) and recharges over time.
- **6 new synergies** (19 total): Prism, Overcharge, Supernova, Singularity, Bulwark, Aegis Blades.
- **12 achievements** that pay shard rewards (Made it out, Boss slayer, Combo master, Arsenal, Nightmare fuel, ...). Progress is saved; see the Achievements button in the menu, and unlocks are listed on the end screen.

## v13: Character classes
Pick a character in the menu (normal runs only; the daily challenge always uses the Drifter so scores stay fair). Locked classes are bought once with banked shards: click a locked class to preview it, click again to unlock.

| Class | Cost | Start weapon | Trade-off |
|---|---|---|---|
| Drifter | free | none | balanced |
| Bulwark | 100 | Firewall shield | +40% HP; -10% speed, -10% damage |
| Sniper | 150 | Prism Beam | +35% damage, piercing shots; -25% HP, -15% fire rate |
| Trapper | 150 | Proximity Mines | +25% pickup range, +15% mine damage; -10% HP |
| Hacker | 200 | Arc Lightning | +20% XP, +10% lightning damage; -15% HP |

## v14: Faster movement + dash (player feedback)
- Base move speed raised about 13% (190 to 215); the Hotfix Boots card is now +12%.
- **Dash**: Space / Shift on desktop, or the on-screen **DASH** button on phones. A quick 0.18 s burst (about 3.4x speed) with brief invulnerability, 2.8 s cooldown, shown as a meter under the XP bar.

## v15: Boss Rush
A separate menu mode (purple **BOSS RUSH** button). 8 boss waves back to back (Fork Bomb, Null Sentinel, Segfault, Portal Guardian, then again, tougher each time) with a light trickle of minions. Each cleared wave drops a chest (free card pick), heals 30% and banks bonus shards. Clearing all 8 counts as extracting (100% banked) and unlocks the *Rush hour* achievement. Own best score is saved locally (waves x100 + kills + 500 for a full clear + banked shards). Your class, difficulty and permanent upgrades all apply.

## v16: Class-exclusive cards
Each class (not the Drifter) now has 2 exclusive level-up cards (marked `<CLASS> EXCLUSIVE`, offered 3x as often) and a capstone synergy when you own both:

| Class | Cards | Capstone synergy |
|---|---|---|
| Bulwark | Reinforced Plating, Reactive Armor | FORTRESS (+1 Firewall charge, +20% HP) |
| Sniper | Armor Piercer, Steady Scope | DEADEYE (+30% damage, +1 pierce) |
| Trapper | Cluster Charges, Scavenger | DEMOLITION (mines +40% damage, +20% blast) |
| Hacker | Overclocked Core, Data Siphon | ROOT ACCESS (lightning +3 jumps, +30% damage) |

The daily challenge always uses the Drifter, so it never offers these.

## v19: Relics + Endless mode
- **Relics:** after every boss (mini-boss, guardian, Boss Rush wave, Endless boss) you pick 1 of 3 relics. Each is a run-long perk with a built-in trade-off, e.g. *Glass Core* (+40% damage, -25% max HP) or *Time Dilation* (enemies 15% slower, 20% more of them). 12 relics; owned relics are listed bottom-left in the HUD.
- **Endless mode:** orange **ENDLESS** button. No portal; a boss arrives every 80 seconds (stronger each time) and enemies keep scaling. Score = seconds x3 + kills x2 + bosses x150, own best saved locally. New achievement *No end in sight* (survive 8:00).

## Ideas for next iterations
- Co-op (a trending survivors-like sub-trend)
- Balance tuning from playtests (bosses, Boss Rush waves, classes, difficulty, relics)
- Local 2-player co-op on one screen (smaller step than online co-op)

## Sources
- [From Tarkov to Arc Raiders: extraction shooters](https://www.thestar.com.my/tech/tech-news/2026/04/06/from-tarkov-to-arc-raiders-the-evolving-landscape-of-extraction-shooters)
- [8 best survivor-like games in 2026](https://www.magicgameworld.com/8-best-survivor-like-games-in-2026-new-bullet-heaven-roguelites/)
- [Indies and non-sequels have exploded (PC Gamer)](https://www.pcgamer.com/gaming-industry/indies-and-non-sequels-have-exploded-in-the-last-year-and-its-not-all-friendslop/)
- [The roguelite cull hasn't happened](https://recognizingpatterns.substack.com/p/the-roguelite-cull-hasnt-happened)
- [Slay the Spire 2 best-selling on Steam](https://frvr.com/blog/slay-the-spire-2-sales-best-selling-steam/)
