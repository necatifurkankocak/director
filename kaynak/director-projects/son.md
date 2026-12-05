## 14. Setup in a new project
0. Check that the skills and tools in the catalog are installed (§11).
1. The project owner decides the roles. The coordinator writes the local addendum with the template below; opens the decision log, the timeline, and the `roller/<role>.md` and `gunluk/<role>.md` files for each role. Writes into project memory the single line pointing to the local addendum.
2. The coordinator sets the evening round and the Monday review according to §4.
3. Strategy and marketing work starts with the roadmap in `references/yontem.md` §3.

Local addendum template (`koordinasyon/PROTOKOL.md`):
```
# <Project> · coordination local addendum
Rules: the director-projects skill (v0.2, experimental). This file holds only what is specific to the project.
Time zone: <e.g. Europe/Istanbul> · Evening round: <time, task no> · Monday review: <time, task no>
Decision log: <path> · Timeline: <path> · Roles: | Role | File | Log | Open thread | · Quality targets: <site, visual, presentation>
Design system: <artifact link> · DESIGN.md: <path in the repo>
Single sources: | What | Where | Owner |
Topic owners: <topic → role>
Local exceptions: <if any, with date>
```

Role file template (`roller/<role>.md`):
```
# <Role>
Task: <this role's field, one paragraph>
Documents it owns: <list of paths>
Open items: | Item | Due day | Timeline row |
Current status: <date-time · where things stand, next step>
Log: gunluk/<role>.md
```
Log entry (`gunluk/<role>.md`, newest at the bottom):
```
### <date-time> · <step>
Done · Tests · Decisions · Parked · Next
```

## 15. Version and updates
- A rule change is made in this skill, not in local addenda. The coordinator raises the version number, adds a line below and proposes the skill update. One line to the project owner: "director-projects vX.Y: <what changed>".
- A change in a local addendum (role, path) does not count as a version.
- A rule change updates the English and Turkish texts in the same version; if they conflict, the English text wins.
- §6–13 are shared with the director skill; when they change, the versions of both skills rise together.
- **v0.2 · 05.12.2026:** rules in English (`SKILL.md`, `references/kurul.md`, `yontem.md`); the Turkish copy is `SKILL.tr.md` and `references/*.tr.md`. From the field: the coordinator sets the thread name, not the thread (§1).
- **v0.1 · 05.12.2026 (experimental):** split from the new Projects mode in director v3.0; role files and separate role logs (§1).
