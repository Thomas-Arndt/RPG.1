# Cutscene Catalog

Cutscene naming convention: `CS_XX_YYYY` where XX is the act number and YYYY positions the cutscene in the quest timeline.

**Numbering rules:**
- `CS_XX_YYYY` (matching a quest ID exactly) = the cutscene that mechanically moves the quest forward (GiveQuest, DeliverQuest, quest .tscn operations)
- `CS_XX_YYYY+N` (between quest IDs) = story, world-building, or supplementary cutscenes that fire in that window
- Example: `CS_02_0040` gives MQ_02_0040. `CS_02_0041` is a story beat right after. `CS_02_0050` gives the next quest.

**Entry format:**
- **Fires:** When this cutscene triggers relative to quests
- **Location:** Game area
- **Actors:** Characters involved
- **Type:** Quest (mechanical), Story (narrative), World (atmosphere/environment)
- **Summary:** What happens
- **Quest effects:** GiveQuest, DeliverQuest, or none

---

## Act I — The Arrival

### CS_01_0010 — Void Transit

- **Fires:** Game start, opens MQ_01_0010
- **Location:** Void → FirstForest clearing
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Brief void-transit sequence — darkness, weightlessness, disorientation. PC materializes in a forest clearing. Fabio sparks nearby, boots into repair mode.
- **Quest effects:** GiveQuest(MQ_01_0010)

### CS_01_0011 — Fabio Awakens

- **Fires:** After PC interacts with Fabio
- **Location:** FirstForest clearing
- **Actors:** Fabio
- **Type:** Story
- **Summary:** Fabio's startup sequence. Tutorial: movement, interaction, inventory basics. "Basic functions only. Repairs ongoing." The PC can hear sounds of a settlement nearby.
- **Quest effects:** None (tutorial)

### CS_01_0020 — The Farmer

- **Fires:** PC reaches BillsFarm, completes MQ_01_0010, starts MQ_01_0020
- **Location:** BillsFarm
- **Actors:** PC, Farmer
- **Type:** Quest
- **Summary:** The farmer is stressed — damaged fencing, scattered livestock, recent tremors. Notices the PC looks lost but is too preoccupied. "Head down the road. TinyTown's not far."
- **Quest effects:** DeliverQuest(MQ_01_0010), GiveQuest(MQ_01_0020)

### CS_01_0021 — Not a Dream

- **Fires:** After CS_01_0020
- **Location:** BillsFarm
- **Actors:** PC (internal), Fabio
- **Type:** Story
- **Summary:** PC's internal reaction: this feels like a dream. None of this is real. Fabio notes the environment's similarities to the PC's described "home" are statistically significant.
- **Quest effects:** None

### CS_01_0030 — TinyTown

- **Fires:** PC arrives at TinyTown, delivers MQ_01_0020, starts MQ_01_0030
- **Location:** TinyTown
- **Actors:** PC, multiple TinyTown NPCs
- **Type:** Quest
- **Summary:** The PC arrives. People are going about their business but conversations are tense. Someone asks where the PC is from — the answer doesn't match any known place. Awkward silence.
- **Quest effects:** DeliverQuest(MQ_01_0020), GiveQuest(MQ_01_0030)

### CS_01_0031 — The Elder's Concern

- **Fires:** After PC talks to 3+ TinyTown residents
- **Location:** TinyTown
- **Actors:** PC, Town Elder/Leader
- **Type:** Story
- **Summary:** The elder gathers what the PC has heard — tremors, blobs, missing people. Suggests the PC speak with someone who knows about "strange happenings." First mention of Dr. Dochteur.
- **Quest effects:** None (sets up MQ_01_0050)

### CS_01_0040 — Blobs in the Cellar

- **Fires:** Delivers MQ_01_0030, starts MQ_01_0040
- **Location:** TinyTown (resident's property)
- **Actors:** PC, TinyTown Resident
- **Type:** Quest
- **Summary:** A resident is struggling with void blobs infesting their root cellar or crops. Asks the PC for help.
- **Quest effects:** DeliverQuest(MQ_01_0030), GiveQuest(MQ_01_0040)

### CS_01_0041 — Like Home But Not

- **Fires:** After blobs cleared, delivering MQ_01_0040
- **Location:** TinyTown (resident's property)
- **Actors:** PC, Resident, Fabio
- **Type:** Story
- **Summary:** The resident is grateful, shares more about recent events. PC remarks to Fabio that this world feels like home but isn't. Fabio: "The similarities are statistically significant but I cannot explain why."
- **Quest effects:** DeliverQuest(MQ_01_0040)

### CS_01_0050 — The Doctor Rumor

- **Fires:** Starts MQ_01_0050
- **Location:** TinyTown
- **Actors:** PC, Town Elder
- **Type:** Quest
- **Summary:** The elder formally points the PC toward Dr. Dochteur — an eccentric researcher who lives deep in the forest. "Studies dimensions or something. Most folks think he's cracked." The PC latches onto this — dimensional travel = going home.
- **Quest effects:** GiveQuest(MQ_01_0050)

### CS_01_0051 — Not My Problem

- **Fires:** NPC interaction during MQ_01_0050
- **Location:** TinyTown
- **Actors:** PC, TinyTown NPC
- **Type:** Story
- **Summary:** An NPC asks if the PC plans to help with the creature problem. The PC deflects: "I need to find this doctor. I have my own problems." Fabio privately notes the creatures' energy signatures are consistent with inter-dimensional breach activity.
- **Quest effects:** None

### CS_01_0060 — The Blocked Road

- **Fires:** PC reaches road, delivers MQ_01_0050, starts MQ_01_0060
- **Location:** Road north of TinyTown / edge of FirstForest
- **Actors:** PC, Road-clearing Group Leader, locals
- **Type:** Quest
- **Summary:** The road toward the doctor's location is overrun with blobs. A small group of locals has been trying to clear it but they're outmatched. The leader asks for help.
- **Quest effects:** DeliverQuest(MQ_01_0050), GiveQuest(MQ_01_0060)

### CS_01_0061 — Road Clear

- **Fires:** After road cleared, delivering MQ_01_0060
- **Location:** Road through FirstForest
- **Actors:** PC, Group Leader, locals
- **Type:** Story
- **Summary:** The road opens. The locals are grateful. Among the creatures cleared, one was different — slightly larger, more aggressive. A hint of what's to come. The PC presses on.
- **Quest effects:** DeliverQuest(MQ_01_0060)

### CS_01_0070 — Fabrication Basics

- **Fires:** On the road, starts MQ_01_0070
- **Location:** FirstForest (between TinyTown and doctor's clearing)
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Fabio detects the PC needs supplies for the journey ahead. Walks the PC through gathering and basic crafting. "My fabrication systems sustained significant damage. I can manage the basics for now."
- **Quest effects:** GiveQuest(MQ_01_0070)

### CS_01_0071 — Signs of Trouble

- **Fires:** After crafting complete, delivering MQ_01_0070
- **Location:** FirstForest
- **Actors:** PC, Fabio
- **Type:** World
- **Summary:** Environmental storytelling along the road — abandoned farms, signs of tremor damage, void creature tracks. This crisis has been building for a while. Fabio auto-delivers the quest.
- **Quest effects:** DeliverQuest(MQ_01_0070)

### CS_01_0080 — The Frantic Partner

- **Fires:** Encounter on the road, starts MQ_01_0080
- **Location:** FirstForest
- **Actors:** PC, Frantic NPC
- **Type:** Quest
- **Summary:** A frantic NPC — their partner went out foraging and hasn't returned. They're desperate.
- **Quest effects:** GiveQuest(MQ_01_0080)

### CS_01_0081 — The Rescue

- **Fires:** PC finds the forager
- **Location:** Small cave or ravine in FirstForest
- **Actors:** PC, Forager
- **Type:** Story
- **Summary:** The forager is trapped or cornered by void creatures. The PC fights through. The forager is shaken but grateful. Mentions seeing something large in the distance — "It was like looking at a hole in the world."
- **Quest effects:** None (objective completion)

### CS_01_0082 — You Didn't Have To

- **Fires:** Returning forager to partner, delivering MQ_01_0080
- **Location:** FirstForest
- **Actors:** PC, Frantic NPC, Forager, Fabio
- **Type:** Story
- **Summary:** The forager is reunited with their partner. Fabio or the NPC observes: "You didn't have to do that." The PC deflects — but they did it.
- **Quest effects:** DeliverQuest(MQ_01_0080)

### CS_01_0090 — The Clearing

- **Fires:** PC reaches doctor's clearing, starts MQ_01_0090
- **Location:** Dr. Dochteur's clearing, north FirstForest
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Deep in the forest, a secluded clearing. A ramshackle hut, strange instruments, notes pinned to trees, a telescope. The door is locked. The doctor doesn't answer.
- **Quest effects:** GiveQuest(MQ_01_0090)

### CS_01_0091 — You're Not From Here

- **Fires:** PC gains entry, delivering MQ_01_0090
- **Location:** Dr. Dochteur's hut
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Story
- **Summary:** The doctor is surprised but not shocked: "Ah. You're not from here, are you? No, no — you're not from here at all." He's been expecting something like this. Not the PC specifically, but something.
- **Quest effects:** DeliverQuest(MQ_01_0090)

### CS_01_0110 — The Multiverse

- **Fires:** Starts MQ_01_0110
- **Location:** Dr. Dochteur's hut (lab)
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Quest
- **Summary:** The big exposition. Paced through interactive dialogue:
  - Parallel dimensions are real and layered
  - A tear has formed, void energy is leaking through
  - The tear affects dozens or hundreds of parallel realities
  - If not healed, everything breaks down into chaos
- **Quest effects:** GiveQuest(MQ_01_0110)

### CS_01_0111 — The Parallel Thread (Seed)

- **Fires:** Mid-exposition
- **Location:** Dr. Dochteur's hut
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Story
- **Summary:** The doctor plants the first seed of the parallel thread: "These dimensions are parallel. Everyone here has a counterpart — a version of themselves — in nearby dimensions. There's very likely a version of me over there, studying the same problems." Also notes the PC's unusual void properties.
- **Quest effects:** None

### CS_01_0112 — Just Want to Go Home

- **Fires:** End of exposition, delivering MQ_01_0110
- **Location:** Dr. Dochteur's hut
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Story
- **Summary:** The personal stakes: "Your world is almost certainly in the affected region." The PC: "I just want to go home." The doctor: "Then help me fix this, and you can."
- **Quest effects:** DeliverQuest(MQ_01_0110)

### CS_01_0120 — The Field Test

- **Fires:** Starts MQ_01_0120
- **Location:** Near Dr. Dochteur's clearing (small void breach)
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Quest
- **Summary:** The doctor has a contained void breach nearby. Asks the PC to interact with it while he takes readings.
- **Quest effects:** GiveQuest(MQ_01_0120)

### CS_01_0121 — Unusual Readings

- **Fires:** During experiment, delivering MQ_01_0120
- **Location:** Near Dr. Dochteur's clearing
- **Actors:** PC, Dr. Dochteur (Green), Fabio
- **Type:** Story
- **Summary:** The void reacts to the PC differently — more intensely, almost attracted. The doctor is fascinated and slightly unsettled. Records everything but doesn't share his full thoughts. "You can handle what comes next."
- **Quest effects:** DeliverQuest(MQ_01_0120)

### CS_01_0130 — My Associate

- **Fires:** Starts MQ_01_0130
- **Location:** Dr. Dochteur's hut
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Quest
- **Summary:** The doctor tells the PC about Maren — his associate and field researcher at WestLakeTown. "She's been tracking the crisis from the ground. She'll be good for you. You need someone who thinks in straight lines." Directions south through the forest.
- **Quest effects:** GiveQuest(MQ_01_0130)

### CS_01_0140 — Welcome to WestLakeTown

- **Fires:** PC arrives, delivers MQ_01_0130, starts MQ_01_0140
- **Location:** WestLakeTown
- **Actors:** PC, Maren
- **Type:** Quest
- **Summary:** Maren's workspace — maps, reports, readings. Organized where the doctor is chaotic. "The doctor thinks in theories. I think in problems. And we have three big ones." Briefing: three hotspots, three bosses, start with the Coast.
- **Quest effects:** DeliverQuest(MQ_01_0130), GiveQuest(MQ_01_0140)

### CS_01_0141 — Come Back to Me

- **Fires:** End of briefing, delivering MQ_01_0140
- **Location:** WestLakeTown
- **Actors:** PC, Maren
- **Type:** Story
- **Summary:** Maren gives supplies and a way to contact her. "Come back to me when it's done. I want to hear everything. And be careful — you're the only person I've met who can actually do this."
- **Quest effects:** DeliverQuest(MQ_01_0140)

### CS_01_0150 — Sample Collection

- **Fires:** Starts MQ_01_0150
- **Location:** WestLakeTown / nearby area
- **Actors:** PC, Maren
- **Type:** Quest
- **Summary:** Maren needs void creature samples from a nearby infestation. The PC helps — combat plus collection, working together for the first time.
- **Quest effects:** GiveQuest(MQ_01_0150)

### CS_01_0151 — Memories of Home

- **Fires:** During sample collection
- **Location:** Near WestLakeTown
- **Actors:** PC, Maren
- **Type:** Story
- **Summary:** Maren asks the PC about themselves. The PC shares memories of "home" — modern conveniences, a world that made sense. Maren finds it fascinating. The PC finds it painful.
- **Quest effects:** None

### CS_01_0152 — Ready to Go

- **Fires:** Delivering MQ_01_0150
- **Location:** WestLakeTown
- **Actors:** PC, Maren
- **Type:** Quest
- **Summary:** Supplies gathered. Fabio loaded with regional data. The PC is as ready as they'll ever be.
- **Quest effects:** DeliverQuest(MQ_01_0150)

### CS_01_0160 — Departure

- **Fires:** Starts MQ_01_0160
- **Location:** WestLakeTown → road south to Coast
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** The PC leaves. Landscape transitions — vegetation shifts, void signs increase. PC reflects: they came here wanting to go home, now they're walking toward danger. Fabio: "Your life has become consequential. That seems like an improvement."
- **Quest effects:** GiveQuest(MQ_01_0160), DeliverQuest(MQ_01_0160) on entering Coast

---

## Act II — The Road of Trials

### The First Trial

### CS_02_0010 — The Coast

- **Fires:** PC enters coastal area, starts MQ_02_0010
- **Location:** Beach City / coastal settlement
- **Actors:** PC, coastal NPCs
- **Type:** Quest
- **Summary:** The Coast is stunning but barricaded. Blobs everywhere. Locals explain: a massive "see-through" creature appeared weeks ago. Since then, the blobs multiplied. Some residents have fled.
- **Quest effects:** GiveQuest(MQ_02_0010)

### CS_02_0011 — Outsider Welcome

- **Fires:** After talking to locals, delivering MQ_02_0010
- **Location:** Beach City
- **Actors:** PC, Coastal NPCs
- **Type:** Story
- **Summary:** The PC is an outsider, but anyone willing to help is welcome. The community's character: fishing families, boat builders, people who understand weather but not monsters.
- **Quest effects:** DeliverQuest(MQ_02_0010)

### CS_02_0020 — Shore Up Defenses

- **Fires:** Starts MQ_02_0020
- **Location:** Beach City
- **Actors:** PC, Coastal Leader
- **Type:** Quest
- **Summary:** The coastal leader asks for help — breaches in barricades, creatures getting into storage, a trapped resident. The settlement's defenses are failing.
- **Quest effects:** GiveQuest(MQ_02_0020)

### CS_02_0021 — Stabilized

- **Fires:** Delivering MQ_02_0020
- **Location:** Beach City
- **Actors:** PC, Coastal Leader
- **Type:** Quest
- **Summary:** Settlement stabilized. The leader emerges as a key contact — practical, brave, exhausted. The PC can now focus on the larger problem.
- **Quest effects:** DeliverQuest(MQ_02_0020)

### CS_02_0030 — Into the Wood

- **Fires:** Starts MQ_02_0030
- **Location:** Beach City
- **Actors:** PC, Coastal Leader
- **Type:** Quest
- **Summary:** The leader gives directions toward the boss — somewhere inland, in territory locals have been avoiding. The PC heads out to scout.
- **Quest effects:** GiveQuest(MQ_02_0030)

### CS_02_0031 — Fabio's Warning

- **Fires:** PC finds boss evidence, delivering MQ_02_0030
- **Location:** Dense forest near coast
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Environmental signs of instability — flickering light, gravity anomalies, shimmer in the air. Massive tracks, destroyed terrain. Fabio: "Whatever is ahead, it's significantly larger than anything we've encountered."
- **Quest effects:** DeliverQuest(MQ_02_0030)

### CS_02_0040 — The Cellar

- **Fires:** PC enters Beach Palace Cellar, starts MQ_02_0040
- **Location:** Beach Palace Cellar dungeon
- **Actors:** PC
- **Type:** Quest
- **Summary:** The dungeon entrance. Ancient structure partially consumed by void energy. The collapsed Green underground — only this fragment survives.
- **Quest effects:** GiveQuest(MQ_02_0040)

### CS_02_0041 — Phase Shift Discovery

- **Fires:** Mid-dungeon discovery
- **Location:** Beach Palace Cellar
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** A room where void creatures are trapped behind a barrier. The PC channels energy — creatures shift from translucent to solid. Fabio: "Sufficient energy input forces them into local phase alignment. They become... real. Temporarily."
- **Quest effects:** None

### CS_02_0050 — Deeper

- **Fires:** Delivers MQ_02_0040, starts MQ_02_0050
- **Location:** Beach Palace Cellar (deeper sections)
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Harder puzzles, tougher enemies. Wall carvings suggest this place was built by people who understood dimensional phenomena.
- **Quest effects:** DeliverQuest(MQ_02_0040), GiveQuest(MQ_02_0050)

### CS_02_0051 — The Builders

- **Fires:** Finding key item/upgrade
- **Location:** Beach Palace Cellar (deep)
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Key item acquired — an enhanced ring, a focusing crystal, something that amplifies phase-shifting. Fabio: "The people who built this understood inter-dimensional mechanics intuitively. Remarkable. And sobering — they still couldn't prevent what happened."
- **Quest effects:** DeliverQuest(MQ_02_0050)

### CS_02_0060 — The Inspector

- **Fires:** Near dungeon's deepest room, starts MQ_02_0060
- **Location:** Beach Palace Cellar / edge of boss territory
- **Actors:** PC, Fabio, Bipedal Void Creature
- **Type:** Quest
- **Summary:** Major cutscene. A humanoid void creature appears — two-legged, moving with purpose. It surveys the area like an official inspecting a disaster zone. It tears open a portal, steps through, comes back, wanders off. The portal stays open.
- **Quest effects:** GiveQuest(MQ_02_0060)

### CS_02_0061 — Through There

- **Fires:** After bipedal leaves, delivering MQ_02_0060
- **Location:** Beach Palace Cellar
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Fabio analyzes: "That entity opened a stable inter-dimensional aperture and... left it open. Either it doesn't care, or it doesn't consider us a threat worth closing the door on." Fabio detects the boss on the other side. The boss isn't in Green at all.
- **Quest effects:** DeliverQuest(MQ_02_0060)

### CS_02_0070 — Into the Void

- **Fires:** PC enters portal, starts MQ_02_0070
- **Location:** The In-Between
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** First In-Between visit. Stone platforms floating in endless dark. Narrow paths. Disorienting and terrible beauty.
- **Quest effects:** GiveQuest(MQ_02_0070)

### CS_02_0071 — The Shadowed Figure

- **Fires:** Mid-traversal of In-Between
- **Location:** The In-Between (distant platform)
- **Actors:** PC, Fabio, Shadow Doctor (distant)
- **Type:** Story
- **Summary:** On a distant platform, a dark silhouette manipulates void energy. They notice the PC. A frozen moment. Then the figure opens its own portal and vanishes without a word. Fabio: "Unidentified humanoid entity. Inter-dimensional traversal capability confirmed."
- **Quest effects:** None

### CS_02_0072 — Comfortable in the Void

- **Fires:** After shadow doctor sighting
- **Location:** The In-Between
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Fabio notes the PC's vital signs: "Your vital signs are remarkably stable for someone in inter-dimensional space." The parallel thread deepens quietly. A second portal leads onward.
- **Quest effects:** DeliverQuest(MQ_02_0070)

### CS_02_0080 — Red Dimension

- **Fires:** PC emerges, starts MQ_02_0080
- **Location:** Red coastal area
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Everything is different. Acrid air, sickly sky, sparse vegetation. Underground entrances visible but collapsed. New mineral deposits — resources not found in Green.
- **Quest effects:** GiveQuest(MQ_02_0080)

### CS_02_0081 — Metalworking Unlocked

- **Fires:** Fabio repair milestone
- **Location:** Red coastal area
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Fabio announces: "Fabrication subsystem partially restored. Metalworking recipes now available." Rings, better tools, metal armor. Boss readings off the scale — the creature is nearby.
- **Quest effects:** DeliverQuest(MQ_02_0080)

### CS_02_0090 — Forge Ahead

- **Fires:** Starts MQ_02_0090
- **Location:** Red coastal area
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Fabio walks through new crafting options. "Think of them as tuning forks for reality."
- **Quest effects:** GiveQuest(MQ_02_0090), DeliverQuest(MQ_02_0090) on craft completion

### CS_02_0100 — The Void Serpent

- **Fires:** PC enters boss arena, starts MQ_02_0100
- **Location:** Boss chamber (Red coastal underground)
- **Actors:** PC, Void Serpent
- **Type:** Quest
- **Summary:** Boss intro. A massive void serpent — shimmering, semi-translucent segments — circles the room through four doors. The fight begins.
- **Quest effects:** GiveQuest(MQ_02_0100)

### CS_02_0101 — Serpent Falls

- **Fires:** Boss defeated, delivers MQ_02_0100
- **Location:** Boss chamber
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** The serpent dissolves completely. Void energy dissipates. Fabio collects data. A moment of quiet after the first major victory. Then — sounds approaching.
- **Quest effects:** DeliverQuest(MQ_02_0100)

### CS_02_0110 — Surrounded

- **Fires:** Immediately after CS_02_0101, starts MQ_02_0110
- **Location:** Boss chamber → Red military outpost
- **Actors:** PC, Red Soldiers, Red Commander (coastal)
- **Type:** Quest
- **Summary:** Major cutscene. Red military patrols converge. The PC is surrounded, disarmed, taken into custody. The portal is locked down — no going back.
- **Quest effects:** GiveQuest(MQ_02_0110)

### CS_02_0111 — Interrogation

- **Fires:** At the outpost
- **Location:** Red coastal military outpost
- **Actors:** PC, Red Commander (coastal)
- **Type:** Story
- **Summary:** The PC's story sounds insane. The commander doesn't buy it, but the serpent is undeniably dead.
- **Quest effects:** None

### CS_02_0112 — Breathe Deep

- **Fires:** During interrogation
- **Location:** Outpost → surface → outpost
- **Actors:** PC, Red Soldiers, Red Commander
- **Type:** Story
- **Summary:** The PC expresses disbelief about the toxic surface. The soldiers march the PC up a maintenance shaft. Thirty seconds of choking, burning air. Dragged back down. Commander: "We don't have the time or resources to let people not understand what we live with. Now you understand."
- **Quest effects:** None

### CS_02_0113 — Who's Your Match?

- **Fires:** During interrogation
- **Location:** Red coastal military outpost
- **Actors:** PC, Red Commander
- **Type:** Story
- **Summary:** "You say you're from the other side. Everyone over there has a match down here. So who's your match?" The PC has no answer. The soldiers find this suspicious, not significant. **Parallel thread.**
- **Quest effects:** None

### CS_02_0114 — Released

- **Fires:** Delivering MQ_02_0110
- **Location:** Red coastal outpost → In-Between exit
- **Actors:** PC, Red Commander
- **Type:** Quest
- **Summary:** The PC is no longer considered an immediate threat. Guards point to an In-Between exit: "That way leads to the nothing-place. You came from there, you can go back."
- **Quest effects:** DeliverQuest(MQ_02_0110)

### CS_02_0115 — The Coast Renewed

- **Fires:** PC emerges in Green, starts MQ_02_0115
- **Location:** Green coast → Beach City
- **Actors:** PC, Coastal NPCs, Coastal Leader
- **Type:** Quest
- **Summary:** The Coast is transformed — blobs gone, air cleaner, light normal. The settlement is relieved. The leader thanks the PC sincerely.
- **Quest effects:** GiveQuest(MQ_02_0115)

### CS_02_0116 — Maren Debrief

- **Fires:** PC reaches WestLakeTown, delivering MQ_02_0115
- **Location:** WestLakeTown
- **Actors:** PC, Maren
- **Type:** Quest
- **Summary:** Report to Maren: one boss down, another dimension with soldiers, a void between worlds, a mysterious figure. Maren is excited and practical: "What did you learn? What data did Fabio collect? Tell me everything."
- **Quest effects:** DeliverQuest(MQ_02_0115)

### Interlude: The Road to the City

### CS_02_0120 — Go See the Doctor

- **Fires:** Starts MQ_02_0120
- **Location:** WestLakeTown
- **Actors:** PC, Maren
- **Type:** Quest
- **Summary:** Maren directs the PC north to the doctor's clearing — the void traversal readings could be significant.
- **Quest effects:** GiveQuest(MQ_02_0120)

### CS_02_0121 — Breakthroughs

- **Fires:** At doctor's clearing
- **Location:** Dr. Dochteur's clearing
- **Actors:** PC, Dr. Dochteur (Green), Fabio
- **Type:** Story
- **Summary:** The doctor is thrilled. Data confirms theories. Two breakthroughs: (1) stable portal at his clearing, (2) Fabio modified for one-way void entry from anywhere. Fast-travel mechanic unlocked.
- **Quest effects:** None

### CS_02_0122 — Tell Me About Them

- **Fires:** Delivering MQ_02_0120
- **Location:** Dr. Dochteur's clearing
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Story
- **Summary:** The doctor asks about the soldiers: "These soldiers who detained you — tell me about them." The PC describes the outpost, the discipline, the forced surface trip. The doctor nods: "A whole civilization underground. A parallel of ours." Then, more pointedly: "Everyone has a counterpart. When you do meet them... pay attention." **Parallel thread.** Direction to the second trial: city region.
- **Quest effects:** DeliverQuest(MQ_02_0120)

### CS_02_0130 — Eastward

- **Fires:** Starts MQ_02_0130
- **Location:** Dr. Dochteur's clearing → road east
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Quest
- **Summary:** The doctor directs the PC east through A12 toward the T-junction. The second boss is anchored near the city region.
- **Quest effects:** GiveQuest(MQ_02_0130)

### CS_02_0131 — Road's End

- **Fires:** PC finds the road impassable
- **Location:** Beyond A12
- **Actors:** PC, Fabio
- **Type:** World
- **Summary:** Void corruption warps the landscape. Collapsed bridges, impenetrable creature nests. Every approach blocked. The PC tries multiple routes. Nothing works.
- **Quest effects:** None

### CS_02_0132 — The Inspector Returns

- **Fires:** Delivering MQ_02_0130
- **Location:** Near A12
- **Actors:** PC, Fabio, Bipedal Void Creature
- **Type:** Quest
- **Summary:** The bipedal appears again. Same behavior — inspects, opens portal, wanders off. Portal stays open. Fabio: "Same entity. Same behavior. Careless or indifferent." The PC steps through.
- **Quest effects:** DeliverQuest(MQ_02_0130)

### CS_02_0140 — A Letter Home

- **Fires:** Before departing through portal, starts MQ_02_0140
- **Location:** Near A12 / Green settlement
- **Actors:** PC, Green NPC
- **Type:** Quest
- **Summary:** A Green NPC the PC has helped approaches. They've heard there are people in the other dimension. They want to send something — a family heirloom, a letter. "What do you even say to yourself? 'Nice to meet me'?"
- **Quest effects:** GiveQuest(MQ_02_0140)

### The Second Trial

### CS_02_0150 — Toxic Sky

- **Fires:** PC emerges from portal, starts MQ_02_0150
- **Location:** Red surface near Northern City
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** The portal drops the PC on the toxic Red surface. The air hits — the PC knows what this feels like from detention. Ruins of a great city visible — broken walls, collapsed towers, toxic vegetation. Fabio urges shelter.
- **Quest effects:** GiveQuest(MQ_02_0150)

### CS_02_0151 — Into the Tunnels

- **Fires:** PC finds tunnel entrance
- **Location:** Red surface → Northern Underground City entrance
- **Actors:** PC, Fabio
- **Type:** World
- **Summary:** The PC spots a reinforced, maintained tunnel entrance and ducks inside. The contrast is immediate: clean air, electric lighting, the hum of generators, radio chatter. This is the edge of Red's capital.
- **Quest effects:** None

### CS_02_0152 — Halt

- **Fires:** Delivering MQ_02_0150
- **Location:** Northern Underground City (entrance)
- **Actors:** PC, Red Guards
- **Type:** Quest
- **Summary:** Military patrols spot the outsider. Guards stop the PC. Sharp, suspicious questions. Mentioning the coastal outpost and the serpent fight gets a reaction. Mentioning Dr. Dochteur: "The professor's business. Fine. But you're being watched."
- **Quest effects:** DeliverQuest(MQ_02_0150)

### CS_02_0160 — Find the Professor

- **Fires:** Starts MQ_02_0160
- **Location:** Northern Underground City
- **Actors:** PC, Red Guards
- **Type:** Quest
- **Summary:** Guards give grudging directions. The PC must navigate bureaucratic checkpoints and unfamiliar underground geography.
- **Quest effects:** GiveQuest(MQ_02_0160)

### CS_02_0161 — The Other You

- **Fires:** PC finds and delivers item to Red counterpart
- **Location:** Northern Underground City
- **Actors:** PC, Red Counterpart NPC
- **Type:** Story
- **Summary:** The PC delivers the Green NPC's item. The Red counterpart is confused, moved, uncertain: "Someone I've never met sent me my grandmother's ring? How is this possible?"
- **Quest effects:** DeliverQuest(MQ_02_0140) — the cross-dimensional delivery

### CS_02_0170 — The Other Doctor

- **Fires:** PC reaches lab, delivers MQ_02_0160, starts MQ_02_0170
- **Location:** Red Dr. Dochteur's lab
- **Actors:** PC, Red Dr. Dochteur, Marin
- **Type:** Quest
- **Summary:** Red Dochteur's lab — better-equipped but austere. "You're from another dimension. My counterpart sent you. What can you do?" Direct, efficient. His approach is engineering: "Find the right frequency, apply sufficient force."
- **Quest effects:** DeliverQuest(MQ_02_0160), GiveQuest(MQ_02_0170)

### CS_02_0171 — Who's Yours?

- **Fires:** Marin introduction, delivering MQ_02_0170
- **Location:** Red Dr. Dochteur's lab
- **Actors:** PC, Marin
- **Type:** Story
- **Summary:** Dochteur introduces Marin. The PC does a double-take — she looks, sounds, and acts like Maren. Marin notices the staring: "Everyone has a twin on the other side. Who's yours?" The PC doesn't have an answer. Marin shrugs it off, but files it away. **Parallel thread.**
- **Quest effects:** DeliverQuest(MQ_02_0170)

### CS_02_0180 — Prove It

- **Fires:** Starts MQ_02_0180
- **Location:** Northern Underground City (briefing area)
- **Actors:** PC, Marin
- **Type:** Quest
- **Summary:** The military doesn't hand out access based on a scientist's word. A void incursion has breached a tunnel near a residential area. Marin: "Perfect opportunity to show what you can do."
- **Quest effects:** GiveQuest(MQ_02_0180)

### CS_02_0181 — Earned

- **Fires:** Incursion cleared, delivering MQ_02_0180
- **Location:** Underground tunnel section
- **Actors:** PC, Red Squad Leader
- **Type:** Quest
- **Summary:** Fighting alongside Red soldiers — tight spaces, echoes, manufactured lighting. The PC earns respect. Squad leader: "You can fight. That's something."
- **Quest effects:** DeliverQuest(MQ_02_0180)

### CS_02_0190 — Missing Patrol

- **Fires:** Starts MQ_02_0190
- **Location:** Northern Underground City (command area)
- **Actors:** PC, Red Military Commander
- **Type:** Quest
- **Summary:** A patrol sent to scout the deep tunnels hasn't returned. The commander needs someone capable.
- **Quest effects:** GiveQuest(MQ_02_0190)

### CS_02_0191 — Found Them

- **Fires:** PC finds patrol
- **Location:** Deep tunnels (old city adjacent)
- **Actors:** PC, Patrol Leader, survivors
- **Type:** Story
- **Summary:** The patrol is barricaded in a side tunnel — some alive, some injured. Patrol leader: "Something huge is down there. It's like the blobs but... structured. Intentional."
- **Quest effects:** None

### CS_02_0192 — Brought Them Back

- **Fires:** Delivering MQ_02_0190
- **Location:** Northern Underground City (command area)
- **Actors:** PC, Red Military Commander
- **Type:** Quest
- **Summary:** Survivors escorted home. The commander recognizes genuine care for Red people — not just fighting ability. Trust earned.
- **Quest effects:** DeliverQuest(MQ_02_0190)

### CS_02_0200 — Clearance Granted

- **Fires:** Starts and delivers MQ_02_0200
- **Location:** Northern Underground City (command area)
- **Actors:** PC, Red Military Commander, Marin
- **Type:** Quest
- **Summary:** The commander: "You can fight. You care about our people. The professor says you can do something about the creature. I'm inclined to let you try." Access granted. Marin assigned as guide. Fabio repair milestone — advanced recipes.
- **Quest effects:** GiveQuest(MQ_02_0200), DeliverQuest(MQ_02_0200)

### CS_02_0201 — Everyone Except You

- **Fires:** En route to old city
- **Location:** Deep tunnels
- **Actors:** PC, Marin
- **Type:** Story
- **Summary:** Marin is curious about Green Maren: "Is she anything like me?" The PC describes Maren. Marin laughs: "Of course she is." A beat. "Everyone except you, apparently." **Parallel thread.**
- **Quest effects:** None

### CS_02_0202 — No Match Found

- **Fires:** Concurrent with CS_02_0201
- **Location:** Red Dr. Dochteur's lab (off-screen)
- **Actors:** Marin (reported to PC later)
- **Type:** Story
- **Summary:** Red Dochteur independently asked Marin to search records for anyone matching the PC's description. She reports back: no one. **Parallel thread.**
- **Quest effects:** None

### CS_02_0210 — The Old City

- **Fires:** Starts MQ_02_0210
- **Location:** Ancient sections beneath Northern Underground City
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Red Dochteur and the military direct the PC into the oldest tunnels. Architecture from before the air turned toxic — faded murals of a city under open sky. Void creature activity increases.
- **Quest effects:** GiveQuest(MQ_02_0210)

### CS_02_0211 — It Happened Before

- **Fires:** Lore discovery mid-dungeon
- **Location:** Old city chambers
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Ancient records found. Fabio translates warnings about "the space between" and "those who walk through." "These records describe entities consistent with inter-versal manifestations. This has happened before. Possibly many times."
- **Quest effects:** None

### CS_02_0212 — The Doctors' Notes

- **Fires:** Delivering MQ_02_0210
- **Location:** Old city (deep)
- **Actors:** Fabio (relaying)
- **Type:** Story
- **Summary:** The two doctors have been sharing notes through the portal network. Green Dochteur's research has taken a new, unspoken direction. **Parallel thread.**
- **Quest effects:** DeliverQuest(MQ_02_0210)

### CS_02_0220 — Deeper Still

- **Fires:** Starts MQ_02_0220
- **Location:** Old city (inner sections)
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Harder challenges — unstable structures, electrical traps, stronger creatures. The ancient records' implication: previous civilizations failed to stop this cycle.
- **Quest effects:** GiveQuest(MQ_02_0220)

### CS_02_0221 — The Portal Below

- **Fires:** Deepest point, delivering MQ_02_0220
- **Location:** Old city (bottom)
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** At the deepest point, a portal — left by the bipedal or a natural weak point. Fabio: "The inter-versal entity is phase-locked to the Green dimension on the other side. Same pattern as the first, mirrored."
- **Quest effects:** DeliverQuest(MQ_02_0220)

### CS_02_0230 — The Standing Stones

- **Fires:** PC enters portal, starts MQ_02_0230
- **Location:** Green Northern City region (plains)
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Major reveal. Where Red has a buried metropolis, Green has vast rolling plains — golden, wind-swept, Rohan-like. The great city is gone. Only crumbling foundations and a stonehenge-like arrangement of massive standing stones remain. Huts dot the landscape. Void corruption concentrates at the stones.
- **Quest effects:** GiveQuest(MQ_02_0230)

### CS_02_0231 — The Stones Hum

- **Fires:** Approaching the stones, delivering MQ_02_0230
- **Location:** Standing stones
- **Actors:** PC, Fabio
- **Type:** World
- **Summary:** The air shimmers around the stones. The ground trembles. Fabio: "Phase-locked to this dimension. The stones appear to amplify the dimensional instability." The boss is anchored here.
- **Quest effects:** DeliverQuest(MQ_02_0230)

### CS_02_0240 — The Second Beast

- **Fires:** Starts MQ_02_0240
- **Location:** Stonehenge arena
- **Actors:** PC, Boss 2
- **Type:** Quest
- **Summary:** Boss intro. The creature occupies the stone circle — void energy arcs between monoliths. The plains stretch in every direction. Open-air arena.
- **Quest effects:** GiveQuest(MQ_02_0240)

### CS_02_0241 — Stones Fall Silent

- **Fires:** Boss defeated, delivers MQ_02_0240
- **Location:** Stonehenge arena
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** The boss is gone. Corruption fades. The standing stones settle. The road blockages east of A12 begin to clear. New In-Between platforms connected. The PC is alone on the plains.
- **Quest effects:** DeliverQuest(MQ_02_0240)

### CS_02_0250 — Alone on the Plains

- **Fires:** Starts MQ_02_0250
- **Location:** Green Northern plains
- **Actors:** PC, Hut-dwellers
- **Type:** Quest
- **Summary:** No portal back to Red. The hut-dwellers are awestruck — the monster is gone. They offer what hospitality they can. The PC wanders, finds the road network is now clear.
- **Quest effects:** GiveQuest(MQ_02_0250)

### CS_02_0251 — The Road Opens

- **Fires:** PC finds the T-junction road
- **Location:** Road east of A12
- **Actors:** PC, Fabio
- **Type:** World
- **Summary:** The route from A12 through the T-junction is passable. North to these plains. Southeast to the desert. The PC heads west to report.
- **Quest effects:** None

### CS_02_0252 — Report Back

- **Fires:** Delivering MQ_02_0250
- **Location:** WestLakeTown
- **Actors:** PC, Maren
- **Type:** Quest
- **Summary:** Maren and the PC compare notes. Maren's observations and Marin's are eerily aligned — same conclusions from different data.
- **Quest effects:** DeliverQuest(MQ_02_0250)

### CS_02_0253 — I Have a Theory

- **Fires:** After CS_02_0252
- **Location:** Dr. Dochteur's clearing
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Story
- **Summary:** The doctor sits the PC down. Strange questions: memories of home, comfort in the void, pulls toward the In-Between. The PC deflects. The doctor: "I have a theory. It's not ready yet. But when it is... we should talk." **Parallel thread.** Direction to the desert — southeast from the junction.
- **Quest effects:** None

### CS_02_0254 — Shadow Sightings

- **Fires:** After CS_02_0253
- **Location:** WestLakeTown
- **Actors:** Maren
- **Type:** World
- **Summary:** Maren has reports of the shadowed figure seen near the desert rift site. The shadow doctor is active there.
- **Quest effects:** None

### The Third Trial

### CS_02_0260 — Desert Bound

- **Fires:** Starts MQ_02_0260
- **Location:** WestLakeTown → Red underground (via In-Between)
- **Actors:** PC, Maren
- **Type:** Quest
- **Summary:** Maren gives direction: the desert is unreachable from Green surface. Red tunnels are the only route. The PC enters the Red underground with military support — the first time Red allies actively contribute.
- **Quest effects:** GiveQuest(MQ_02_0260)

### CS_02_0261 — Rough Tunnels

- **Fires:** Delivering MQ_02_0260
- **Location:** Red tunnels beneath the desert
- **Actors:** PC, Red Military Escort
- **Type:** World
- **Summary:** The desert tunnels are different — rougher, less developed, signs of recent void activity. The journey is a challenge: cave-ins, creature encounters, navigation puzzles.
- **Quest effects:** DeliverQuest(MQ_02_0260)

### CS_02_0270 — Cave-In

- **Fires:** Tunnel collapse, starts MQ_02_0270
- **Location:** Red tunnels → Green desert surface
- **Actors:** PC, Red Engineers, Green Scouts
- **Type:** Quest
- **Summary:** The tunnels partially collapse. The PC must surface in Green and coordinate: Red engineers from below, Green scouts from above. The PC carries messages between the two groups.
- **Quest effects:** GiveQuest(MQ_02_0270)

### CS_02_0271 — Mutual Respect

- **Fires:** Breakthrough moment
- **Location:** Green desert / Red tunnels
- **Actors:** PC, Green Scout, Red Engineer
- **Type:** Story
- **Summary:** A Green scout's water knowledge solves a Red ventilation problem. A Red engineer's assessment saves a Green scout from a dangerous route. Cultural friction gives way to grudging acknowledgment.
- **Quest effects:** None

### CS_02_0272 — We're Not So Different

- **Fires:** Delivering MQ_02_0270
- **Location:** Desert crossing point
- **Actors:** PC, Maren (via comms), Marin (via comms)
- **Type:** Story
- **Summary:** Maren and Marin are both involved, communicating through the PC. Never spoken directly, but their contributions dovetail perfectly.
- **Quest effects:** DeliverQuest(MQ_02_0270)

### CS_02_0280 — Sabotage

- **Fires:** Starts MQ_02_0280
- **Location:** Desert region
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Tunnel collapses that shouldn't have happened. Coordinated ambushes. Misleading information reaching both sides. The PC pieces it together: someone is actively interfering.
- **Quest effects:** GiveQuest(MQ_02_0280)

### CS_02_0281 — Face to Face

- **Fires:** Direct encounter with shadow doctor
- **Location:** Desert / edge of In-Between
- **Actors:** PC, Shadow Doctor
- **Type:** Story
- **Summary:** Major cutscene. The shadow doctor is calm, articulate, unsettling:
  - "You're doing remarkable work. Futile, but remarkable."
  - "I'm simply... accelerating the natural process."
  - "You won't find yourself here. Or anywhere." **Parallel thread.**
- **Quest effects:** None

### CS_02_0282 — Gone Again

- **Fires:** Delivering MQ_02_0280
- **Location:** Desert
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** The shadow doctor leaves through a void portal. The PC is shaken. Fabio logs everything.
- **Quest effects:** DeliverQuest(MQ_02_0280)

### CS_02_0290 — The Crossing Begins

- **Fires:** Starts MQ_02_0290
- **Location:** Desert (both dimensions)
- **Actors:** PC, Red Soldiers, Green Scouts
- **Type:** Quest
- **Summary:** Multi-stage traversal: tunnel (Red) → surface (Green) → tunnel → surface. The PC is the link between both teams.
- **Quest effects:** GiveQuest(MQ_02_0290)

### CS_02_0291 — They Know What They're Doing

- **Fires:** End of crossing, delivering MQ_02_0290
- **Location:** Desert
- **Actors:** PC, Team Representatives
- **Type:** Story
- **Summary:** Grudging respect communicated through the PC's reports: "The underground people know what they're doing." "The surface-dwellers are tougher than they look."
- **Quest effects:** DeliverQuest(MQ_02_0290)

### CS_02_0300 — The Desert Shrine

- **Fires:** Starts MQ_02_0300
- **Location:** Desert dungeon (both dimensions)
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** The dungeon spans both dimensions — sections in Green, sections in Red. Hardest dungeon. Puzzles require tools and knowledge from both cultures.
- **Quest effects:** GiveQuest(MQ_02_0300)

### CS_02_0301 — Full Power

- **Fires:** Mid-dungeon
- **Location:** Desert dungeon
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Fabio completes final repairs: "All fabrication systems restored. Full recipe library available." Full crafting unlocked.
- **Quest effects:** DeliverQuest(MQ_02_0300)

### CS_02_0310 — The Final Beast

- **Fires:** Starts MQ_02_0310
- **Location:** Desert boss arena (both dimensions)
- **Actors:** PC, Boss 3
- **Type:** Quest
- **Summary:** Boss intro. The creature exists across both dimensions simultaneously — it shifts between Green and Red during the fight. The most dangerous arena yet.
- **Quest effects:** GiveQuest(MQ_02_0310)

### CS_02_0311 — What Now?

- **Fires:** Boss defeated, delivers MQ_02_0310
- **Location:** Desert rift site
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** The final region cleared. All three anchor creatures destroyed. But the tear remains — the bosses held it open, removing them makes closing it possible, not automatic. The PC looks at the sealed rift site. "What now?" Fabio: "Now we need to close the door."
- **Quest effects:** DeliverQuest(MQ_02_0310)

---

## Act III — The Unification

### CS_03_0010 — Come Sit Down

- **Fires:** Doctor summons PC, starts MQ_03_0010
- **Location:** Dr. Dochteur's clearing
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Quest
- **Summary:** The PC returns from the desert. The doctor has been working. His demeanor is different — gentle, careful, sad. He asks the PC to sit down.
- **Quest effects:** GiveQuest(MQ_03_0010)

### CS_03_0011 — The Truth

- **Fires:** The revelation
- **Location:** Dr. Dochteur's hut
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Story
- **Summary:** The longest cutscene in the game. Multi-part dialogue:
  - No parallel version of the PC exists
  - The PC's void interaction is unique — attracted, not repelled
  - The ancient records describe manifestations — entities created by reality to heal wounds
  - The PC is the multiverse's antibody. Their memories of home are fabricated
  - There is no home to return to. There never was
- **Quest effects:** None

### CS_03_0012 — You Matter

- **Fires:** PC's reaction, delivering MQ_03_0010
- **Location:** Dr. Dochteur's hut
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** The PC's reaction: denial, anger, grief. Everything they fought for was based on a fiction. Fabio: "Your origin is atypical. Your experiences are not. Every choice you have made, every relationship you have built — those events are real. They happened. They matter. You matter."
- **Quest effects:** DeliverQuest(MQ_03_0010)

### CS_03_0020 — Withdrawal

- **Fires:** Starts MQ_03_0020
- **Location:** Various (the PC wanders)
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** The PC withdraws. Isolation. Fabio stays — present without pushing. The PC may visit earlier locations, seeing them differently now.
- **Quest effects:** GiveQuest(MQ_03_0020)

### CS_03_0021 — Does It Hurt?

- **Fires:** During withdrawal
- **Location:** Various
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** "If I'm not real, then why does it hurt so much?" Fabio: "Pain is a real experience. It does not require a biography to validate it."
- **Quest effects:** DeliverQuest(MQ_03_0020)

### CS_03_0030 — They Come to You

- **Fires:** Starts MQ_03_0030
- **Location:** PC's withdrawal location
- **Actors:** PC, Maren, various NPCs
- **Type:** Quest
- **Summary:** Allies seek the PC out — not to fix them, but to be present. Maren: "I don't care where you came from. I care that you're here." If strong side quest relationships, more NPCs appear — the farmer, the forager, the coastal leader, Red patrol survivors.
- **Quest effects:** GiveQuest(MQ_03_0030)

### CS_03_0031 — Marin's Message

- **Fires:** During CS_03_0030
- **Location:** PC's withdrawal location (message via portal network)
- **Actors:** Marin (message)
- **Type:** Story
- **Summary:** Marin sends a message: "The professor told me. I don't understand all of it. But I know you saved my people, and I know you're real to me."
- **Quest effects:** None

### CS_03_0032 — Back in the Fight

- **Fires:** PC re-engages, delivering MQ_03_0030
- **Location:** PC's withdrawal location
- **Actors:** PC
- **Type:** Story
- **Summary:** The PC's arc turns. The question isn't "am I real?" — it's "do the things I've done matter?" The answer is yes. The PC re-engages. Not because they were made for it. Because the people are worth it.
- **Quest effects:** DeliverQuest(MQ_03_0030)

### CS_03_0040 — The Strategy Meeting

- **Fires:** Starts MQ_03_0040
- **Location:** Meeting point (doctor's clearing or WestLakeTown)
- **Actors:** PC, Dr. Dochteur (Green), Red Dochteur (via portal/presence), Maren, Marin
- **Type:** Quest
- **Summary:** Both Dochteurs have been collaborating. The plan: synchronized activation at all three rift sites. Energy channeled through a living conduit in the In-Between. The conduit will be trapped when the void collapses. The room falls silent.
- **Quest effects:** GiveQuest(MQ_03_0040), DeliverQuest(MQ_03_0040)

### CS_03_0050 — Green Council

- **Fires:** Starts MQ_03_0050
- **Location:** Green capital / leadership location
- **Actors:** PC, Maren, Green Council Leader
- **Type:** Quest
- **Summary:** Maren has arranged a council meeting. Green leadership is willing but afraid — trusting an unknown culture, sending people to dangerous sites.
- **Quest effects:** GiveQuest(MQ_03_0050)

### CS_03_0051 — We Trust You

- **Fires:** PC convinces Green council, delivering MQ_03_0050
- **Location:** Green capital
- **Actors:** PC, Maren, Green Council Leader
- **Type:** Quest
- **Summary:** The PC addresses fears, Maren translates theories into plain language. Green leadership agrees — not because they trust Red, but because they trust the PC.
- **Quest effects:** DeliverQuest(MQ_03_0050)

### CS_03_0060 — Red Command

- **Fires:** Starts MQ_03_0060
- **Location:** Northern Underground City (command area)
- **Actors:** PC, Marin, Red Dochteur, Red Military Commander
- **Type:** Quest
- **Summary:** Red leadership is pragmatic but suspicious. "Relying on primitives for a critical task." The harder negotiation.
- **Quest effects:** GiveQuest(MQ_03_0060)

### CS_03_0061 — For Us

- **Fires:** Commander decides, delivering MQ_03_0060
- **Location:** Northern Underground City
- **Actors:** PC, Red Military Commander
- **Type:** Quest
- **Summary:** Red Dochteur argues data. Marin argues trust. The commander: "I don't do this for the surface people. I do this for us. If cooperation is what saves us, then we cooperate."
- **Quest effects:** DeliverQuest(MQ_03_0060)

### CS_03_0070 — The Meeting

- **Fires:** Starts MQ_03_0070
- **Location:** Neutral ground (In-Between island or border location)
- **Actors:** PC, Maren, Marin, representatives
- **Type:** Quest
- **Summary:** Maren and Marin meet face to face. They finish each other's sentences. They argue about methodology and agree on conclusions.
- **Quest effects:** GiveQuest(MQ_03_0070)

### CS_03_0071 — I Was Going to Say That

- **Fires:** During the meeting
- **Location:** Meeting point
- **Actors:** Maren, Marin
- **Type:** Story
- **Summary:** Marin: "This is very strange." Maren: "I was going to say that." Both laugh. The meeting produces a workable plan. Cross-culture NPC interactions begin — some smooth, some tense, all real.
- **Quest effects:** DeliverQuest(MQ_03_0070)

### CS_03_0080 — Who Will Go?

- **Fires:** Starts MQ_03_0080
- **Location:** Alliance gathering point
- **Actors:** PC, Dr. Dochteur (Green), NPCs (variable)
- **Type:** Quest
- **Summary:** The conduit question. Volunteers step forward — NPCs the PC has helped. Their number reflects side quest completion. Each has a reason: gratitude, duty, love.
- **Quest effects:** GiveQuest(MQ_03_0080)

### CS_03_0081 — Only You

- **Fires:** Dr. Dochteur speaks
- **Location:** Alliance gathering point
- **Actors:** PC, Dr. Dochteur (Green), Volunteers
- **Type:** Story
- **Summary:** The quiet truth. "The In-Between is not a place any of you can survive. The void breaks down matter from our dimensions." A pause. "And the PC." The room processes this. The volunteers' willingness proves what the alliance has become. But the choice was never a choice.
- **Quest effects:** None

### CS_03_0082 — They Already Knew

- **Fires:** Delivering MQ_03_0080
- **Location:** Alliance gathering point
- **Actors:** PC
- **Type:** Story
- **Summary:** The weight settles silently. The PC doesn't argue. They already knew.
- **Quest effects:** DeliverQuest(MQ_03_0080)

### CS_03_0090 — Move Into Position

- **Fires:** Starts MQ_03_0090
- **Location:** Alliance gathering point → rift sites
- **Actors:** PC, Maren, Marin
- **Type:** Quest
- **Summary:** Maren and Marin coordinate team positioning. The PC will visit each site to confirm readiness.
- **Quest effects:** GiveQuest(MQ_03_0090)

### CS_03_0091 — The Coast Goodbye

- **Fires:** PC visits Coast rift site
- **Location:** Coast / Beach City area
- **Actors:** PC, Coastal Leader, Green and Red teams
- **Type:** Story
- **Summary:** Teams from both dimensions assembled. Awkward but earnest cooperation. Brief moment with the coastal leader — a conversation that feels like a goodbye.
- **Quest effects:** None

### CS_03_0092 — The Stones Goodbye

- **Fires:** PC visits Standing Stones rift site
- **Location:** Northern plains / standing stones
- **Actors:** PC, allies, Green and Red teams
- **Type:** Story
- **Summary:** Teams in position among the ancient stones. Unity score visible: more side quests = more NPCs, more confident dialogue, smoother cooperation.
- **Quest effects:** None

### CS_03_0093 — The Desert Goodbye

- **Fires:** PC visits Desert rift site
- **Location:** Desert
- **Actors:** PC, allies, Green and Red teams
- **Type:** Story
- **Summary:** The final site. All teams ready. The last conversations. Fabio provides tactical data for the conduit positioning.
- **Quest effects:** None

### CS_03_0094 — The Last Crossing

- **Fires:** Delivering MQ_03_0090
- **Location:** Desert → In-Between
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** The PC enters the In-Between for the last time.
- **Quest effects:** DeliverQuest(MQ_03_0090)

### CS_03_0100 — The Shadow Waits

- **Fires:** Starts MQ_03_0100
- **Location:** The In-Between (nexus point)
- **Actors:** PC, Shadow Doctor
- **Type:** Quest
- **Summary:** The PC arrives at the nexus — the central point where energy from all three sites will converge. The shadow doctor is waiting.
- **Quest effects:** GiveQuest(MQ_03_0100)

### CS_03_0101 — The Last Argument

- **Fires:** Pre-fight dialogue
- **Location:** The In-Between (nexus)
- **Actors:** PC, Shadow Doctor
- **Type:** Story
- **Summary:** The shadow doctor's argument:
  - "We are the same, you and I. Products of a universe that manufactured us."
  - "When the rift closes, we both cease to exist."
  - "Why die for people who will forget you in a generation?"
  - "Come with me. The void is freedom."
  The PC's answer is everything Act III built toward.
- **Quest effects:** None

### CS_03_0102 — The Fight Begins

- **Fires:** Dialogue ends
- **Location:** The In-Between (nexus)
- **Actors:** PC, Shadow Doctor
- **Type:** Story
- **Summary:** The fight begins. Health reduction: 25% from main quest, up to 25% from unity score. At maximum reduction, the alliance visually channels energy that weakens the shadow doctor.
- **Quest effects:** None

### CS_03_0103 — You'll Understand

- **Fires:** Boss defeated, delivers MQ_03_0100
- **Location:** The In-Between (nexus)
- **Actors:** PC, Shadow Doctor (dying)
- **Type:** Story
- **Summary:** The shadow doctor's final moment — sad rather than triumphant. A version of Dochteur who lost their way. "You'll see. When the void takes you... you'll understand why I chose this."
- **Quest effects:** DeliverQuest(MQ_03_0100)

### CS_03_0110 — The Walk

- **Fires:** Starts MQ_03_0110
- **Location:** The In-Between (nexus)
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** The In-Between is quiet for the first time. Platforms still crumbling, void still hungry. But stillness. The PC, battered, walks to the nexus point. No fanfare. No speech.
- **Quest effects:** GiveQuest(MQ_03_0110)

### CS_03_0111 — A Privilege

- **Fires:** Before activation
- **Location:** The In-Between (nexus)
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Fabio's last exchange: "It has been a privilege to serve as your companion. The data indicates that what you are about to do will work. The data does not capture what it costs. I want you to know that I understand the difference."
- **Quest effects:** None

### CS_03_0112 — The Seal

- **Fires:** Activation, delivering MQ_03_0110
- **Location:** The In-Between → everywhere
- **Actors:** PC, all teams (at rift sites)
- **Type:** Quest
- **Summary:** The PC signals the rift sites. All teams activate simultaneously. Energy flows — from Green, from Red, through the void, through the PC. Light. Overwhelming, warm, and final. The platforms dissolve. The void contracts. The rift seals. The In-Between ceases to exist. The PC is gone.
- **Quest effects:** DeliverQuest(MQ_03_0110)

### CS_03_0120 — Epilogue

- **Fires:** Starts MQ_03_0120
- **Location:** Both worlds
- **Actors:** None (cinematic)
- **Type:** Quest
- **Summary:** Cinematic montage. No player control. Both worlds, separate and whole.
- **Quest effects:** GiveQuest(MQ_03_0120)

### CS_03_0121 — The Marker

- **Fires:** Epilogue segment
- **Location:** Coastal village
- **Actors:** Coastal Leader
- **Type:** World
- **Summary:** The coastal village rebuilds. The leader hangs a simple marker where the PC first arrived.
- **Quest effects:** None

### CS_03_0122 — Moment of Silence

- **Fires:** Epilogue segment
- **Location:** Northern Underground City
- **Actors:** Red Military Commander
- **Type:** World
- **Summary:** The Red military stands down. The commander allows a moment of silence for someone who wasn't one of their own.
- **Quest effects:** None

### CS_03_0123 — Writing It Down

- **Fires:** Epilogue segment
- **Location:** WestLakeTown / Northern Underground City (split screen)
- **Actors:** Maren, Marin
- **Type:** World
- **Summary:** Maren continues the doctor's research, writing everything down. In another dimension, Marin does the same thing. Neither knows, but both feel it's important.
- **Quest effects:** None

### CS_03_0124 — The Empty Portal

- **Fires:** Epilogue segment
- **Location:** Dr. Dochteur's clearing
- **Actors:** Dr. Dochteur (Green)
- **Type:** World
- **Summary:** The doctor sits in his hut, looking at the spot where the portal used to be. He's quieter than he used to be.
- **Quest effects:** None

### CS_03_0125 — Part of Everything

- **Fires:** Final image
- **Location:** Various → empty field
- **Actors:** None
- **Type:** World
- **Summary:** Something subtle: a plant growing where nothing grew. A star that wasn't there yesterday. Fabio's light, blinking once in an empty field, then going still. The screen holds. The people continue. The PC is part of everything now.
- **Quest effects:** None

---

## Side Quests

Side quest cutscenes use `CS_SQ_XX_YYYY` naming, following the same convention: matching numbers are quest-mechanical (GiveQuest/DeliverQuest), numbers between are story beats. All side quest cutscenes are conditional — they only fire if the player has accepted the quest.

### Act I Side Quests

#### SQ_01_0010 — The Broken Fence

### CS_SQ_01_0010 — Return the Favor

- **Fires:** PC talks to farmer after MQ_01_0020, starts SQ_01_0010
- **Location:** BillsFarm
- **Actors:** PC, Farmer
- **Type:** Quest
- **Summary:** The farmer helped the PC with directions. Now the farm is falling apart — cracked fences, scattered livestock, trampled crops. The farmer is too overwhelmed to ask, but the PC can offer.
- **Quest effects:** GiveQuest(SQ_01_0010)

### CS_SQ_01_0011 — Standing Offer

- **Fires:** Delivering SQ_01_0010
- **Location:** BillsFarm
- **Actors:** PC, Farmer
- **Type:** Quest
- **Summary:** The farmer surveys the repaired fences, the returned livestock. Quiet gratitude: "You didn't have to do any of this." Offers the PC a standing place to rest and resupply. The farm feels like a home base.
- **Quest effects:** DeliverQuest(SQ_01_0010)

---

#### SQ_01_0020 — Root Cellar Rot

### CS_SQ_01_0020 — Worse Than Blobs

- **Fires:** PC talks to shopkeeper after MQ_01_0040, starts SQ_01_0020
- **Location:** TinyTown (shop)
- **Actors:** PC, Shopkeeper
- **Type:** Quest
- **Summary:** The shopkeeper's cellar has a persistent blob problem — worse than what the PC cleared in MQ_01_0040. Something is feeding them. "Every time I clear the cellar, more come back. There's something down there."
- **Quest effects:** GiveQuest(SQ_01_0020)

### CS_SQ_01_0021 — The Crack

- **Fires:** PC finds the void fissure
- **Location:** TinyTown (deep cellar)
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** A hairline crack in the cellar floor glows faintly with void energy. Fabio: "A micro-fissure. The creatures are drawn to this energy like moths to light. Seal it and the infestation stops at its source."
- **Quest effects:** None

### CS_SQ_01_0022 — Source Sealed

- **Fires:** Delivering SQ_01_0020
- **Location:** TinyTown (shop)
- **Actors:** PC, Shopkeeper
- **Type:** Quest
- **Summary:** The shopkeeper is relieved. No more blobs in the cheese. The PC's approach — finding and fixing root causes — is noted by the community. Word spreads about the competent outsider.
- **Quest effects:** DeliverQuest(SQ_01_0020)

---

#### SQ_01_0030 — The Cartographer's Worry

### CS_SQ_01_0030 — Shifting Ground

- **Fires:** PC talks to cartographer after MQ_01_0050, starts SQ_01_0030
- **Location:** TinyTown
- **Actors:** PC, Cartographer
- **Type:** Quest
- **Summary:** An anxious cartographer shows the PC their survey notes. Trail markers that haven't moved in decades are off by meters. "The ground is moving. Not tremors — the land itself is shifting. I need someone to verify my markers before I lose my mind."
- **Quest effects:** GiveQuest(SQ_01_0030)

### CS_SQ_01_0031 — The Map

- **Fires:** Delivering SQ_01_0030
- **Location:** TinyTown
- **Actors:** PC, Cartographer
- **Type:** Quest
- **Summary:** The cartographer's fears confirmed — the terrain is dimensionally unstable. They process this with professional focus, drawing the PC an updated forest map with the corrected routes. "If the ground keeps moving, at least someone will know where things are."
- **Quest effects:** DeliverQuest(SQ_01_0030)

---

#### SQ_01_0040 — Bitter Medicine

### CS_SQ_01_0040 — Reagent Request

- **Fires:** PC talks to doctor after MQ_01_0090, starts SQ_01_0040
- **Location:** Dr. Dochteur's clearing
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Quest
- **Summary:** The doctor, mid-experiment, rattles off plant names in overly technical terms. Catches himself: "Sorry. Three plants. One smells like copper, one has purple veins, one grows only in shadow. I need them for analysis. The void energy is affecting local flora in predictable ways."
- **Quest effects:** GiveQuest(SQ_01_0040)

### CS_SQ_01_0041 — Predictable Patterns

- **Fires:** Delivering SQ_01_0040
- **Location:** Dr. Dochteur's clearing
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Quest
- **Summary:** The doctor examines each plant with barely contained excitement. "Yes, yes — the cellular structure is consistent with dimensional bleed. The energy follows patterns. If it follows patterns, it can be predicted. If it can be predicted..." He trails off, already lost in work. Opens his supply chest to the PC as thanks.
- **Quest effects:** DeliverQuest(SQ_01_0040)

---

#### SQ_01_0050 — Lake Lights

### CS_SQ_01_0050 — Lights Below

- **Fires:** PC talks to fisher near the lake after MQ_01_0130, starts SQ_01_0050
- **Location:** Lake shore
- **Actors:** PC, Lakeside Fisher
- **Type:** Quest
- **Summary:** The fisher is nervous and fascinated: "Every night for a week now. Lights under the water — blue, green, shifting. Beautiful, honestly. But nothing natural does that. I'm afraid to fish there."
- **Quest effects:** GiveQuest(SQ_01_0050)

### CS_SQ_01_0051 — Beautiful and Wrong

- **Fires:** PC reaches the light source
- **Location:** Lake (shoreline or by boat)
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** The void fissure beneath the water is genuinely beautiful — bioluminescent energy rippling through the water, casting shifting patterns on the lake bed. Fabio: "A stable dimensional fissure. Unusual. The energy output is consistent but harmless at this magnitude. It's... aesthetically notable." A beat. "The word I'm looking for is beautiful."
- **Quest effects:** None

### CS_SQ_01_0052 — Something New

- **Fires:** Delivering SQ_01_0050
- **Location:** Lake shore
- **Actors:** PC, Lakeside Fisher
- **Type:** Quest
- **Summary:** The PC reports back. The fissure is stable — not dangerous, just strange. The fisher is relieved: "So the lake isn't going to swallow us. That's good." The PC keeps the luminescent material gathered from the site. The world is changing, but not all of it is bad.
- **Quest effects:** DeliverQuest(SQ_01_0050)

---

#### SQ_01_0060 — The Apprentice's Ambition

### CS_SQ_01_0060 — I Have an Idea

- **Fires:** PC talks to apprentice after MQ_01_0140, starts SQ_01_0060
- **Location:** WestLakeTown
- **Actors:** PC, Maren's Apprentice
- **Type:** Quest
- **Summary:** A young, eager apprentice intercepts the PC near Maren's workspace: "You're the one Maren talks about. I'm building something — a portable void detector. Maren says it's ambitious for my skill level. She means impossible. But I think it'll work. I just need a few things."
- **Quest effects:** GiveQuest(SQ_01_0060)

### CS_SQ_01_0061 — Almost

- **Fires:** Assembly complete
- **Location:** WestLakeTown (apprentice's workspace)
- **Actors:** PC, Apprentice
- **Type:** Story
- **Summary:** The apprentice and PC assemble the device. It whirs, clicks, sparks — then beeps weakly near a known void energy source. "It works! Sort of. It's picking something up. It's just not... precise." The device beeps randomly for a moment, then settles. "Okay, it's a prototype. Version two will be better." The apprentice's determination is infectious.
- **Quest effects:** None

### CS_SQ_01_0062 — Version One

- **Fires:** Delivering SQ_01_0060
- **Location:** WestLakeTown
- **Actors:** PC, Apprentice
- **Type:** Quest
- **Summary:** The apprentice insists the PC keep the prototype: "You're the one going into dangerous places. If it beeps a lot, run." Maren overhears and smiles — she's been watching the whole time. This apprentice becomes one of the volunteers in Act III.
- **Quest effects:** DeliverQuest(SQ_01_0060)

---

### Act II Side Quests — Coast

#### SQ_02_0010 — Rebuilding the Breakwater

### CS_SQ_02_0010 — Before the Storms

- **Fires:** PC talks to builder after MQ_02_0115, starts SQ_02_0010
- **Location:** Beach City
- **Actors:** PC, Coastal Builder
- **Type:** Quest
- **Summary:** The builder surveys the shattered breakwater: "Storm season's in a few weeks. Without this wall, the first big wave will take half the harbor. I can rebuild it but not fast enough alone."
- **Quest effects:** GiveQuest(SQ_02_0010)

### CS_SQ_02_0011 — Solid Ground

- **Fires:** Delivering SQ_02_0010
- **Location:** Beach City
- **Actors:** PC, Coastal Builder, onlookers
- **Type:** Quest
- **Summary:** The breakwater holds. The builder tests it, nods: "That'll do. That'll more than do." Nearby residents watch — some pitch in for the last stones. The community is rebuilding itself. The PC was the catalyst.
- **Quest effects:** DeliverQuest(SQ_02_0010)

---

#### SQ_02_0020 — The Fisher's Catch

### CS_SQ_02_0020 — Empty Nets

- **Fires:** PC talks to fisher after MQ_02_0115, starts SQ_02_0020
- **Location:** Beach City (docks)
- **Actors:** PC, Coastal Fisher
- **Type:** Quest
- **Summary:** The fisher hauls in another empty net: "The boss is dead, the blobs are gone, but something's still out there — took over the best fishing grounds. My family hasn't eaten fresh catch in weeks."
- **Quest effects:** GiveQuest(SQ_02_0020)

### CS_SQ_02_0021 — The Boat's Yours

- **Fires:** Delivering SQ_02_0020
- **Location:** Beach City (docks)
- **Actors:** PC, Coastal Fisher
- **Type:** Quest
- **Summary:** Fishing grounds cleared. The fisher is overwhelmed: "You just gave us our livelihood back." Offers their spare boat for the PC's use — coastal travel unlocked. The first fish are hauled in while the PC watches. Normalcy returning.
- **Quest effects:** DeliverQuest(SQ_02_0020)

---

#### SQ_02_0030 — Letters to Myself

### CS_SQ_02_0030 — What Do You Say?

- **Fires:** PC talks to Green NPC after MQ_02_0140, starts SQ_02_0030
- **Location:** Beach City (Green coast)
- **Actors:** PC, Green Coastal Resident
- **Type:** Quest
- **Summary:** The resident has heard about the PC's cross-dimensional delivery. They've been thinking about it obsessively: "You can go to the other side. You've met... people there. People like us." A pause. "What do you even say to yourself? 'Dear me, I hope you're doing well'?" They hold out a sealed letter. Hands trembling.
- **Quest effects:** GiveQuest(SQ_02_0030)

### CS_SQ_02_0031 — The Other Me

- **Fires:** PC delivers letter to Red counterpart
- **Location:** Red coastal outpost
- **Actors:** PC, Red Counterpart
- **Type:** Story
- **Summary:** The Red counterpart reads the letter slowly. Their face shifts — confusion, recognition, something deeper. "They describe my grandmother's kitchen. How? We've never met." A long silence. "Tell them... tell them I remember the kitchen too." They press a small object into the PC's hand — "For the other me."
- **Quest effects:** None

### CS_SQ_02_0032 — The Reply

- **Fires:** Delivering SQ_02_0030
- **Location:** Beach City (Green coast)
- **Actors:** PC, Green Coastal Resident
- **Type:** Quest
- **Summary:** The PC delivers the response and the keepsake. The Green resident holds the object — recognizes it immediately. Can't speak for a moment. "They're real. They're actually real." The abstract idea of parallel selves becomes viscerally personal.
- **Quest effects:** DeliverQuest(SQ_02_0030)

---

### Act II Side Quests — Interlude

#### SQ_02_0040 — The Doctor's Competitor

### CS_SQ_02_0040 — A Second Opinion

- **Fires:** PC talks to researcher after MQ_02_0120, starts SQ_02_0040
- **Location:** East lake town
- **Actors:** PC, Independent Researcher
- **Type:** Quest
- **Summary:** The researcher is polite but pointed: "The good doctor means well, but he's been wrong before. The rifts may be a natural cycle — intervening could make it worse. I need data to prove my case. Three void samples from specific locations."
- **Quest effects:** GiveQuest(SQ_02_0040)

### CS_SQ_02_0041 — Respectfully Wrong

- **Fires:** Delivering SQ_02_0040
- **Location:** East lake town
- **Actors:** PC, Independent Researcher
- **Type:** Quest
- **Summary:** The researcher examines the samples. Their face falls: "The energy gradient is accelerating. That's not cyclical. That's catastrophic." A beat. "I was wrong. I'll send my notes to Dr. Dochteur. He may be eccentric, but he was right about the trajectory." Intellectual honesty under pressure. The doctor later acknowledges the researcher's data sharpened his models.
- **Quest effects:** DeliverQuest(SQ_02_0040)

---

#### SQ_02_0050 — Supply and Demand

### CS_SQ_02_0050 — A Proposal

- **Fires:** PC talks to trader after MQ_02_0130, starts SQ_02_0050
- **Location:** WestLakeTown
- **Actors:** PC, Green Trader
- **Type:** Quest
- **Summary:** The trader lays goods on a table: "Food. Textiles. Dyes. We have surplus. What we don't have is metal — proper metal, worked metal. Tools are breaking and we can't replace them. You say the other side has forges?" A calculated look. "I have a business proposition."
- **Quest effects:** GiveQuest(SQ_02_0050)

### CS_SQ_02_0051 — Hard Bargain

- **Fires:** PC negotiates in Red
- **Location:** Red coastal outpost (trade area)
- **Actors:** PC, Red Quartermaster
- **Type:** Story
- **Summary:** The Red quartermaster inspects the Green goods with professional suspicion. Tests the textiles, tastes the dried fruit: "Surface-grown. Interesting." Negotiations are terse — the quartermaster doesn't trust outsiders, but the goods are undeniably good. A deal is struck: metal tools and weapon blanks for food and textiles.
- **Quest effects:** None

### CS_SQ_02_0052 — The First Trade

- **Fires:** Delivering SQ_02_0050
- **Location:** WestLakeTown
- **Actors:** PC, Green Trader
- **Type:** Quest
- **Summary:** The trader inspects the Red metalwork — precision, quality, alloys they've never seen: "These are better than anything we've made in generations." Subsequent visits show the trade's impact: Green tools improve, Red diets diversify. The PC didn't just carry goods — they opened a channel.
- **Quest effects:** DeliverQuest(SQ_02_0050)

---

#### SQ_02_0060 — The Lost Lullaby

### CS_SQ_02_0060 — Half a Song

- **Fires:** PC talks to elder after MQ_02_0130, starts SQ_02_0060
- **Location:** TinyTown
- **Actors:** PC, TinyTown Elder
- **Type:** Quest
- **Summary:** The elder is humming at their doorstep — a melody that trails off into silence. "My mother sang this. Her mother before her. Nobody remembers the words anymore. Just the tune." The melody is haunting, incomplete. The elder doesn't ask the PC to do anything. The quest triggers because the PC recognizes the opportunity.
- **Quest effects:** GiveQuest(SQ_02_0060)

### CS_SQ_02_0061 — The Other Half

- **Fires:** PC hears Red soldiers singing
- **Location:** Northern Underground City (barracks or common area)
- **Actors:** PC, Red Soldiers (background)
- **Type:** Story
- **Summary:** Off-duty soldiers are singing — a drinking song, rough and cheerful. The melody is different but the structure is the same. The words are intact but the tune has drifted. Fabio confirms: "Melodic structure is a 94% match with variance consistent with independent cultural evolution over multiple generations. These are the same song."
- **Quest effects:** None

### CS_SQ_02_0062 — The Full Song

- **Fires:** Delivering SQ_02_0060
- **Location:** TinyTown
- **Actors:** PC, TinyTown Elder
- **Type:** Story
- **Summary:** The PC shares the words. The elder fits them to the melody. For the first time in generations, the song is whole. The elder sings it through — voice cracking, tears running. Neighbors come to listen. No one speaks when it's done. The elder: "We were one people, once. Before whatever happened to split us apart." The most emotionally devastating side quest cutscene in the game.
- **Quest effects:** DeliverQuest(SQ_02_0060)

---

### Act II Side Quests — Northern City

#### SQ_02_0070 — Tunnel Ventilation

### CS_SQ_02_0070 — Thin Air

- **Fires:** PC talks to engineer after MQ_02_0180, starts SQ_02_0070
- **Location:** Northern Underground City (residential section)
- **Actors:** PC, Red Engineer
- **Type:** Quest
- **Summary:** The engineer is frustrated: "Command says it's not critical — nobody's dying. But families in Section 7 have been breathing recycled air for three weeks. Kids are getting headaches. I need someone small enough to fit in the maintenance shaft to find the blockage."
- **Quest effects:** GiveQuest(SQ_02_0070)

### CS_SQ_02_0071 — Fresh Air

- **Fires:** Delivering SQ_02_0070
- **Location:** Northern Underground City (residential section)
- **Actors:** PC, Red Engineer, Red Families
- **Type:** Quest
- **Summary:** Clean air flows into Section 7 for the first time in weeks. A child takes a deep breath and laughs. The engineer nods at the PC: "Command won't notice. But they will." Gestures at the families. This is what it means to earn trust — not through combat, but through care.
- **Quest effects:** DeliverQuest(SQ_02_0070)

---

#### SQ_02_0080 — The Counterpart's Garden

### CS_SQ_02_0080 — Seeds for the Sky

- **Fires:** PC talks to gardener after MQ_02_0200, starts SQ_02_0080
- **Location:** Northern Underground City (grow-light garden)
- **Actors:** PC, Red Gardener
- **Type:** Quest
- **Summary:** A small underground garden — grow-lights, carefully tended soil trays, plants stretching toward artificial light. The gardener tends them with reverence: "I've been breeding these for fifteen years. Hardier each generation. Meant for real soil. Real sunlight." They hold out a cloth pouch of seeds. "I'll never see the sky. But maybe these can."
- **Quest effects:** GiveQuest(SQ_02_0080)

### CS_SQ_02_0081 — Real Soil

- **Fires:** PC plants seeds in Green
- **Location:** Green Northern plains (hut settlement)
- **Actors:** PC, Green Hut-dwellers
- **Type:** Story
- **Summary:** The PC kneels in the Green plains under open sky and plants the seeds. The hut-dwellers watch, confused but helpful — they bring water, show the PC where the soil is richest. "Seeds from underground? Will they even grow?" Fabio: "The genetic modifications suggest high surface adaptability. These plants were designed by someone who understood botany at an advanced level." A patch of turned earth in the middle of the plains. Hope, buried.
- **Quest effects:** None

### CS_SQ_02_0082 — They'll Grow

- **Fires:** Delivering SQ_02_0080
- **Location:** Northern Underground City (grow-light garden)
- **Actors:** PC, Red Gardener
- **Type:** Quest
- **Summary:** The PC describes the planting — the open sky, the real soil, the hut-dwellers helping. The gardener listens with their eyes closed: "What color was the sky?" A pause. "Tell me everything." The PC does. The gardener nods: "They'll grow." If the player returns to the Green plains later, green shoots are visible. The gardener becomes an Act III volunteer.
- **Quest effects:** DeliverQuest(SQ_02_0080)

---

#### SQ_02_0090 — The Historian's Request

### CS_SQ_02_0090 — The Written Record

- **Fires:** PC talks to historian after MQ_02_0210, starts SQ_02_0090
- **Location:** Northern Underground City (archive)
- **Actors:** PC, Red Historian
- **Type:** Quest
- **Summary:** The historian's workspace is piled with rubbings, sketches, translations: "I've mapped the old city for twenty years. But the deep sections — I'm a scholar, not a soldier. There are inscriptions down there I've never been able to read. Your companion —" nods at Fabio "— can translate faster than I can in a lifetime. Four inscriptions. That's all I need."
- **Quest effects:** GiveQuest(SQ_02_0090)

### CS_SQ_02_0091 — This Has Happened Before

- **Fires:** Third inscription found (deepest section)
- **Location:** Old City (deep chambers)
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Fabio translates the third inscription — the longest, the most intact. It describes a "wound between worlds," beings that walked through the void, a great sacrifice. Fabio: "These records describe events consistent with what we are experiencing. The timeline is imprecise, but the parallels are significant. This has happened before. Possibly many times." The fourth inscription is a name — the person who sealed the wound last time. Fabio notes: "No matching name exists in any subsequent record. They were forgotten."
- **Quest effects:** None

### CS_SQ_02_0092 — The Cycle

- **Fires:** Delivering SQ_02_0090
- **Location:** Northern Underground City (archive)
- **Actors:** PC, Red Historian
- **Type:** Quest
- **Summary:** The historian reads Fabio's translations with growing unease: "A cycle. A wound, a healer, a sacrifice, and then forgetting." Looks at the PC. "You're not just passing through, are you?" The historian doesn't know the full truth — but they sense the shape of it. Their analysis enriches the main quest lore.
- **Quest effects:** DeliverQuest(SQ_02_0090)

---

#### SQ_02_0100 — Marin's Errand

### CS_SQ_02_0100 — Take This to Her

- **Fires:** PC talks to Marin after MQ_02_0200, starts SQ_02_0100
- **Location:** Northern Underground City
- **Actors:** PC, Marin
- **Type:** Quest
- **Summary:** Marin is matter-of-fact: "I've been compiling data — tunnel geology, air composition readings, population health metrics. If the surface version of me is anything like me, she'll know what to do with this. Take it to her. And bring back whatever she has." Hands over a thick envelope of notes.
- **Quest effects:** GiveQuest(SQ_02_0100)

### CS_SQ_02_0101 — My Own Handwriting

- **Fires:** PC delivers notes to Maren
- **Location:** WestLakeTown
- **Actors:** PC, Maren
- **Type:** Story
- **Summary:** Maren opens the envelope and starts reading. Stops. Reads more slowly. Puts the notes down: "It's like reading my own thoughts in someone else's handwriting. She formats data the way I do. She reaches the same conclusions from completely different evidence." Looks at the PC: "Is she... what is she like?" The PC describes Marin. Maren laughs: "Of course she is." Prepares her own data packet — surface ecology, population distribution, seasonal patterns.
- **Quest effects:** None

### CS_SQ_02_0102 — Parallel Research

- **Fires:** Delivering SQ_02_0100
- **Location:** Northern Underground City
- **Actors:** PC, Marin
- **Type:** Quest
- **Summary:** Marin reads Maren's notes with the same focused intensity: "Hm. She uses a different notation system but the conclusions are identical." A rare smile. "Tell her I said her sample methodology is acceptable." From Marin, that's high praise. This data exchange becomes critical in Act III — the joint plan is built on research from both.
- **Quest effects:** DeliverQuest(SQ_02_0100)

---

#### SQ_02_0110 — The Soldier's Keepsake

### CS_SQ_02_0110 — Half a Stone

- **Fires:** PC talks to rescued soldier after MQ_02_0190, starts SQ_02_0110
- **Location:** Northern Underground City (barracks)
- **Actors:** PC, Red Soldier (rescued from MQ_02_0190)
- **Type:** Quest
- **Summary:** The soldier pulls a carved stone from their pocket — smooth, old, one edge jagged where it was clearly broken: "My family's had this for generations. We don't know what it is or what it was part of. But my grandmother said there was another half. Up there." Looks at the ceiling — meaning the surface. "If you're going back... look for it."
- **Quest effects:** GiveQuest(SQ_02_0110)

### CS_SQ_02_0111 — Two Halves

- **Fires:** PC finds the Green counterpart and their stone
- **Location:** Green Northern plains (hut settlement)
- **Actors:** PC, Green Plains Resident
- **Type:** Story
- **Summary:** A Green plains resident has the matching stone — displayed on a shelf, a family curiosity. When the PC places the two halves together, they fit perfectly. The break is ancient. The resident stares: "My mother always said it was broken when the world split. I thought she was telling stories." The combined stone hums faintly — a resonance, like two tuning forks finding the same note.
- **Quest effects:** None

### CS_SQ_02_0112 — One Stone

- **Fires:** Delivering SQ_02_0110
- **Location:** Northern Underground City (barracks)
- **Actors:** PC, Red Soldier
- **Type:** Quest
- **Summary:** The PC describes the matching half, the fit, the resonance. The soldier processes quietly: "Generations of my family, holding onto half a stone they didn't understand. And somewhere up there, another family did the same." Looks at the combined stone (or a drawing, if the PC left it with the Green resident): "We were one people. Before whatever split us apart." The soldier becomes a named Act III ally — they carry the stone to the rift site.
- **Quest effects:** DeliverQuest(SQ_02_0110)

---

### Act II Side Quests — Desert

#### SQ_02_0120 — The Water Table

### CS_SQ_02_0120 — Two Problems, One Solution

- **Fires:** PC talks to scout leader during MQ_02_0270, starts SQ_02_0120
- **Location:** Desert (Green surface)
- **Actors:** PC, Green Scout Leader
- **Type:** Quest
- **Summary:** The scout leader points to a ridge: "There's water under there — I can read the terrain. We can't dig deep enough from above. But if someone underground could reach it from below..." Looks at the PC meaningfully. The Red engineers have the tools. The Green scouts know where to dig. Neither can do it alone.
- **Quest effects:** GiveQuest(SQ_02_0120)

### CS_SQ_02_0121 — Drill Point

- **Fires:** PC coordinates the dig
- **Location:** Desert (Green surface ↔ Red tunnels)
- **Actors:** PC, Green Scout, Red Engineer
- **Type:** Story
- **Summary:** The PC carries survey data underground and guides the Red drill team to the right spot. Tense work — a miscalculation floods the tunnel; too shallow and they miss the aquifer. The scout's terrain readings and the engineer's drilling technique converge. Metal strikes rock. Rock gives way. Water.
- **Quest effects:** None

### CS_SQ_02_0122 — Water Flows

- **Fires:** Delivering SQ_02_0120
- **Location:** Desert (both dimensions, at the well)
- **Actors:** PC, Green Scout Leader, Red Engineer
- **Type:** Quest
- **Summary:** Water flows — up to the surface, down to the tunnels. Both teams drink from the same source. The scout leader and the engineer don't shake hands (they haven't met), but the PC carries each one's thanks to the other. A well where there was nothing. Neither culture could have built it alone. This is the alliance thesis in a hole in the ground.
- **Quest effects:** DeliverQuest(SQ_02_0120)

---

#### SQ_02_0130 — Recipe Exchange

### CS_SQ_02_0130 — What's for Dinner

- **Fires:** PC talks to Green cook during MQ_02_0290, starts SQ_02_0130
- **Location:** Desert (Green camp)
- **Actors:** PC, Green Camp Cook
- **Type:** Quest
- **Summary:** The cook is struggling: "Plenty of dried fruit. No way to preserve meat — it goes bad in a day out here. I heard the tunnel people can cure meat that lasts for months. How?" Looks at the PC's pack: "You go between. You could ask."
- **Quest effects:** GiveQuest(SQ_02_0130)

### CS_SQ_02_0131 — Trade Secrets

- **Fires:** PC brokers the exchange
- **Location:** Desert (Red tunnel outpost)
- **Actors:** PC, Red Cook
- **Type:** Story
- **Summary:** The Red cook is skeptical: "Surface people want our salt-curing technique? What do they have?" The PC describes dried fruit as trail rations. The Red cook is grudgingly intrigued: "We've been pressing grain into bricks for a century. You're telling me there's a better way?" Techniques exchanged — mineral salt application for Green, fruit drying and preservation for Red.
- **Quest effects:** None

### CS_SQ_02_0132 — Better Than Grain Bricks

- **Fires:** Delivering SQ_02_0130
- **Location:** Desert (Green camp)
- **Actors:** PC, Green Camp Cook
- **Type:** Quest
- **Summary:** The Green cook cures their first batch of meat. The Red cook's first dried fruit batch goes out to patrols. Both report the same thing through the PC: "This is better." The PC gains two new crafting recipes. Food is universal — the simplest proof that cooperation works.
- **Quest effects:** DeliverQuest(SQ_02_0130)

---

#### SQ_02_0140 — The Lost Patrol (Red)

### CS_SQ_02_0140 — Silence from Sector 9

- **Fires:** PC talks to commander after MQ_02_0280, starts SQ_02_0140
- **Location:** Desert (Red tunnel command post)
- **Actors:** PC, Red Desert Commander
- **Type:** Quest
- **Summary:** The commander is terse: "Patrol 9 went silent six hours ago. Last position: sector they were mapping after the sabotage. I can't send another squad — I don't have the numbers. You've proven yourself. Find them."
- **Quest effects:** GiveQuest(SQ_02_0140)

### CS_SQ_02_0141 — Trapped

- **Fires:** PC finds the patrol
- **Location:** Desert tunnels (collapsed section)
- **Actors:** PC, Trapped Patrol Leader
- **Type:** Story
- **Summary:** Deliberate collapse — the shadow doctor's work. The patrol is barricaded in a side tunnel, injured, running low on air. The patrol leader is calm: "We heard the tunnel come down and sealed the blast door. Bought us time. Not enough." Void creatures scratch at the barricade. The PC clears the rubble and fights off the creatures.
- **Quest effects:** None

### CS_SQ_02_0142 — Brought Back

- **Fires:** Delivering SQ_02_0140
- **Location:** Desert (Red tunnel command post)
- **Actors:** PC, Red Desert Commander, Rescued Soldiers
- **Type:** Quest
- **Summary:** The soldiers limp in. The commander counts them: all accounted for. A rare moment of visible relief. "The saboteur wanted them dead to slow us down. You chose to save them instead of pressing forward. That's not a soldier's calculation." A beat. "It's a better one." These soldiers become named Act III allies.
- **Quest effects:** DeliverQuest(SQ_02_0140)

---

#### SQ_02_0150 — The Nomad's Map

### CS_SQ_02_0150 — Landmarks Moved

- **Fires:** PC meets nomad during MQ_02_0290, starts SQ_02_0150
- **Location:** Desert (Green surface)
- **Actors:** PC, Green Desert Nomad
- **Type:** Quest
- **Summary:** The nomad is frustrated: "I've walked this desert for thirty years. I know every rock, every dune, every dry riverbed. And now nothing is where it should be. My supply caches — buried at landmarks that aren't there anymore. Without them, I'm dead in a week."
- **Quest effects:** GiveQuest(SQ_02_0150)

### CS_SQ_02_0151 — The Desert Remembers

- **Fires:** Third cache found
- **Location:** Desert (Green)
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** Fabio cross-references the nomad's old directions with dimensional shift data to locate the caches. Each one is a snapshot of the nomad's life — a water skin their partner made, a journal of desert routes, dried provisions. The nomad has been surviving alone for years. The desert was their home. Now even that is shifting.
- **Quest effects:** None

### CS_SQ_02_0152 — Still My Desert

- **Fires:** Delivering SQ_02_0150
- **Location:** Desert (Green)
- **Actors:** PC, Green Desert Nomad
- **Type:** Quest
- **Summary:** Caches recovered. The nomad inventories each one with quiet relief: "Good. Good. This is enough." Offers to guide the PC to the Desert City's current location. "The city moves. The desert moves. I move. We understand each other." The nomad's trust and desert knowledge become an ongoing resource.
- **Quest effects:** DeliverQuest(SQ_02_0150)

---

### Act III Side Quests

#### SQ_03_0010 — The Joint Expedition

### CS_SQ_03_0010 — Above and Below

- **Fires:** PC talks to guides after MQ_03_0050, starts SQ_03_0010
- **Location:** Mountain region (staging area)
- **Actors:** PC, Green Mountain Guide, Red Tunnel Surveyor
- **Type:** Quest
- **Summary:** A Green mountain guide and a Red tunnel surveyor have the same idea independently: a passage through the mountains that connects the east and west halves of the map. "I can get halfway from above," says the Green guide. "I can get halfway from below," says the Red surveyor (relayed through the PC). "If someone could connect the two halves..." They both look at the PC.
- **Quest effects:** GiveQuest(SQ_03_0010)

### CS_SQ_03_0011 — Breakthrough

- **Fires:** PC connects the two routes
- **Location:** Mountains (Green above, Red tunnels below)
- **Actors:** PC, Fabio
- **Type:** Story
- **Summary:** The PC climbs from above and descends from a tunnel entrance, finding the natural cave system that connects both routes. Fabio maps it. The route is tight but passable — a mountain path that links surface and underground, Green and Red. Light from above meets lamplight from below.
- **Quest effects:** None

### CS_SQ_03_0012 — The Passage Opens

- **Fires:** Delivering SQ_03_0010
- **Location:** Mountain region (both sides)
- **Actors:** PC, Green Mountain Guide, Red Tunnel Surveyor (reported)
- **Type:** Quest
- **Summary:** Both guides confirm the route works. The mountains were a barrier for the entire game — now they're a bridge. Alliance forces will use this route in the finale. The Green guide: "I've climbed these mountains my whole life. Never thought the way through was down." The Red surveyor: "We've been digging for generations. Never thought the way out was up."
- **Quest effects:** DeliverQuest(SQ_03_0010)

---

#### SQ_03_0020 — What You Left Behind

### CS_SQ_03_0020 — Looking Back

- **Fires:** Auto-starts after MQ_03_0030 (What You Choose)
- **Location:** PC's current position
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Fabio, quietly: "Before what comes next — it may be worth seeing what you've built. The places you've been. The people you've helped." Not a quest instruction. A suggestion from a friend.
- **Quest effects:** GiveQuest(SQ_03_0020)

### CS_SQ_03_0021 — The Farm

- **Fires:** PC revisits BillsFarm
- **Location:** BillsFarm
- **Actors:** PC, Farmer
- **Type:** Story
- **Summary:** The fences are holding. Livestock are healthy. The farmer is working — not panicking. They see the PC and stop: "You again. Good." A meal offered. The farm that was falling apart in Act I is thriving. If SQ_01_0010 was completed, the farmer references the repaired fence specifically: "Still holding. Best repair work I've seen."
- **Quest effects:** None

### CS_SQ_03_0022 — The Town

- **Fires:** PC revisits TinyTown
- **Location:** TinyTown
- **Actors:** PC, various TinyTown NPCs
- **Type:** Story
- **Summary:** TinyTown is calmer. The elder waves from their porch. The shopkeeper's cellar is blob-free (if SQ_01_0020 completed). The cartographer is mapping again (if SQ_01_0030 completed). People know the PC by name. A child runs up: "Are you the one who fought the monsters?"
- **Quest effects:** None

### CS_SQ_03_0023 — The Clearing

- **Fires:** PC revisits Dr. Dochteur's clearing
- **Location:** Dr. Dochteur's clearing
- **Actors:** PC, Dr. Dochteur (Green)
- **Type:** Story
- **Summary:** The doctor is working. He sees the PC and stops. No words for a moment — just the weight of everything he told them, everything they now know. "You came back." The PC: "I wanted to see the telescope." They look at the sky together. The doctor doesn't apologize for the truth. The PC doesn't ask him to.
- **Quest effects:** DeliverQuest(SQ_03_0020)

---

#### SQ_03_0030 — The Farewell Tour

### CS_SQ_03_0030 — Before the End

- **Fires:** Auto-starts after MQ_03_0080 (The Volunteers)
- **Location:** PC's current position
- **Actors:** PC
- **Type:** Quest
- **Summary:** No dialogue. No instruction. The quest simply appears: "Visit the people who matter." The PC knows what's coming. These aren't quest-givers anymore — they're friends. The quest tracks which NPCs the player seeks out. Each conversation is unique. Each is shaped by completed side quests.
- **Quest effects:** GiveQuest(SQ_03_0030)

### CS_SQ_03_0031 — The Farmer's Goodbye

- **Fires:** PC visits farmer (conditional: SQ_01_0010 completed)
- **Location:** BillsFarm
- **Actors:** PC, Farmer
- **Type:** Story
- **Summary:** The farmer doesn't know the specifics. But they can read faces: "You're not coming back this time, are you?" Silence. "Here." Hands the PC food for the road. "Whatever it is, you'll do it right. You always did." Doesn't ask questions. Just trusts.
- **Quest effects:** None

### CS_SQ_03_0032 — The Elder's Goodbye

- **Fires:** PC visits TinyTown elder (conditional: SQ_02_0060 completed)
- **Location:** TinyTown
- **Actors:** PC, TinyTown Elder
- **Type:** Story
- **Summary:** The elder is humming the complete lullaby — the one the PC made whole. They see the PC listening: "You gave us our song back. Whatever happens, we'll remember that. We'll sing it." The elder doesn't cry this time. The song is theirs now.
- **Quest effects:** None

### CS_SQ_03_0033 — The Soldier's Goodbye

- **Fires:** PC visits Red soldier (conditional: SQ_02_0110 completed)
- **Location:** Northern Underground City (or rift site staging area)
- **Actors:** PC, Red Soldier
- **Type:** Story
- **Summary:** The soldier holds the combined stone: "I'm bringing this to the rift site. When whatever happens happens, both halves will be there." Looks at the PC: "You put us back together. The stone, the people, all of it. I want you to know — we see it."
- **Quest effects:** None

### CS_SQ_03_0034 — The Gardener's Goodbye

- **Fires:** PC visits Red gardener (conditional: SQ_02_0080 completed)
- **Location:** Northern Underground City (grow-light garden)
- **Actors:** PC, Red Gardener
- **Type:** Story
- **Summary:** The gardener has a small sprout — grown from the same stock as the seeds the PC planted. They've been tending it since the PC's report. "I still haven't seen the sky. But you told me what color it was. That was enough." Gives the PC a pressed flower from the garden. "Take something alive with you."
- **Quest effects:** None

### CS_SQ_03_0035 — The Apprentice's Goodbye

- **Fires:** PC visits apprentice (conditional: SQ_01_0060 completed)
- **Location:** WestLakeTown
- **Actors:** PC, Maren's Apprentice
- **Type:** Story
- **Summary:** The apprentice is at their workbench, building something. They look up: "I'm making version two. It'll be better." A pause. "Maren told me what's happening. I volunteered." The PC: "I know." The apprentice: "The detector works now, by the way. Properly. I wanted you to know that." Hands the PC an upgraded version. "For luck."
- **Quest effects:** None

### CS_SQ_03_0036 — The Cook's Goodbye

- **Fires:** PC visits Green cook (conditional: SQ_02_0130 completed)
- **Location:** Desert camp (or rift site staging area)
- **Actors:** PC, Green Camp Cook
- **Type:** Story
- **Summary:** The cook hands the PC a wrapped package: "Cured meat and dried fruit. Your recipe. Well — everyone's recipe now." A beat. "The tunnel people sent ingredients. Can you believe it? A month ago we didn't know they existed. Now they're sending us salt." Smiles. "You did that."
- **Quest effects:** None

### CS_SQ_03_0037 — The Road Ahead

- **Fires:** PC has visited at least 4 NPCs (or time elapses)
- **Location:** PC's current position
- **Actors:** PC, Fabio
- **Type:** Quest
- **Summary:** Fabio: "Every person you visited remembers what you did for them. That is not a small thing." The PC looks toward the In-Between. The farewell tour is over. What remains is the walk forward.
- **Quest effects:** DeliverQuest(SQ_03_0030)

---

## Summary

| Section | Quest Cutscenes | Story Cutscenes | World Cutscenes | Total |
|---|---|---|---|---|
| **Main Quest** | | | | |
| Act I | 20 | 13 | 1 | 34 |
| Act II | 33 | 22 | 6 | 61 |
| Act III | 14 | 11 | 5 | 30 |
| *Main subtotal* | *67* | *46* | *12* | *125* |
| **Side Quests** | | | | |
| Act I SQ | 12 | 2 | 0 | 14 |
| Act II SQ (Coast) | 4 | 1 | 0 | 5 |
| Act II SQ (Interlude) | 6 | 3 | 0 | 9 |
| Act II SQ (Northern) | 10 | 5 | 0 | 15 |
| Act II SQ (Desert) | 8 | 4 | 0 | 12 |
| Act III SQ | 4 | 7 | 0 | 11 |
| *Side quest subtotal* | *44* | *22* | *0* | *66* |
| **Grand Total** | **111** | **68** | **12** | **191** |
