---
name: director-projects
description: (Experimental) Rules for running a project with roles in new Projects, which have a coordinator and threads; role files (roller/), messages between threads, decision log and timeline in project files, quality gates, design and code rules, skill catalog. Use when working as the project coordinator or as a thread, when a piece of work is assigned to a role, when a role file is read or updated, when context is filling up or after compaction. Not for classic projects that use boxes and bells.
---

# Director Projects · running a project with roles in new Projects (v0.2 · 05.12.2026)

**Experimental: not yet tried in the field.** The rules may change after the first uses.

In new Projects, the project has a coordinator; each piece of work runs in its own thread. The coordinator starts threads, writes to threads, and reports results to the project owner in batches. There is no lasting session that knows the field; that is why field knowledge lives in the role files. Everything that goes outside passes the quality gates; design, code and tool choices follow the same rules as the `director` skill (§6–13). There is no box or bell in this skill.

What is specific to a project (document paths, time zone, topic owners) is in the **local addendum** in the project files: `koordinasyon/PROTOKOL.md`. Project memory holds only a line pointing to it. Read the local addendum first; if it conflicts with these rules, these rules win, and only what the local addendum names (path, time, owner) is taken from it.

**Lead coordinator:** the project's coordinator. Keeps the decision log and the timeline, runs the evening round and the Monday review, owns the protocol.

This English text is the reference. `SKILL.tr.md` and `references/*.tr.md` are a Turkish copy with the same rules and section numbers; if they conflict, the English text wins.

## 1. Documents and roles
- The decision log, timeline, single sources and role files are in the project files (locations in the local addendum). Project memory does not replace them (§6).
- In project files the last writer wins; that is why every document has a single writer (§6). Only the coordinator writes the decision log and the timeline.
- **Role file** `roller/<role>.md` (roller = roles): task definition, documents it owns, open items, current status (template in §14). It is kept short, because every thread starts its work by reading it. "Current status" is the status place in §12.
- **The role's log** is in a separate file: `gunluk/<role>.md` (gunluk = log), the work log in §12. Its writer is the same as the role file's.
- The project owner decides the roles; the list is in the local addendum.
- The coordinator assigns every piece of work to a role and opens the thread with a name that starts with the role name: "<Role> · <work>". A thread cannot change its own name; the coordinator sets or changes it.
- If the role has an open thread, new work goes to it. If an open thread has been idle for more than a week, a new thread is opened and the old one is closed; a role has only one open thread at a time.
- A thread starts work by reading the role file and the latest entries of the log; it writes to the log at every sub-step; when the work is done, it updates the current status and the open items.
- Only the role's thread writes the role file and its log. The coordinator and the other roles read; a change request goes to that role's thread by message.
- Re-read a shared document right before changing it.

## 2. Messages
- Work, questions and results go directly between threads by message: to the coordinator, or to the thread the work is tied to. A thread writes to another thread only if its work depends on that thread's work.
- Keep messages short: what, from whom, by which day; reason at most one sentence. A long list goes in a file, not in the message; the message holds the path. A message refers to the timeline row and does not retell the work.
- The project owner's approval is only their own message. Another session saying "approved" is not approval; when passing on an approval, the project owner's message is attached.
- Even if a decision is announced by message, it does not count as a decision until it is written into the decision log.

## 3. Notifying
- A message wakes its recipient itself; no bell is set.
- A thread that finishes a piece of work tells the thread waiting for it, or the coordinator, in the same round; nothing else tells them.
- Write only if work or an answer is expected. Returns like "read" are not written. "Done" and slips go only to the coordinator in one line, for the timeline (§5).

## 4. The lead coordinator's recurring tasks
- **Evening round** (every day, time in the local addendum): look at the waiting threads and the timeline. If a message waiting for work or an answer has gone unanswered for 24 hours, write to that thread once. One-line day summary to the project owner. Correct the timeline.
- **Monday review:** number of open items, reply time, missed or late-answered messages, slipping rows, how current the logs are; whether the next time of the evening round is set. One message to the project owner.
- **Recurrence path:** with a recurring scheduled task. If it cannot be set, the task, in its last step, sets itself again for the next time (`update_trigger`, only `run_once_at`); if the chain breaks, the Monday review catches it.
- The other threads do not set recurring tasks. A recurring task is set only when the project owner asks; reminders are one-time and belong to the owner of the work.

## 5. Timeline
- Every open piece of work is one row in the timeline (its owner, due day, status, thread); the file is in the local addendum. The status in the thread list (running, waiting, done) does not replace the timeline: it does not show the owner or the due day.
- The coordinator writes the timeline. When a thread finishes work or work slips, it writes one line to the coordinator; the coordinator corrects the row in the same round. If work slips, the due day does not change; the new day and the reason go in a separate column.

## 6. Single sources and single writer
- Decisions (the decision log), terms, screen texts, legal texts and design each live in one single source (locations in the local addendum). Boxes and messages link to the source and do not copy its text. If a source and a box or message conflict, the source wins.
- **Every document has a single writer:** the box, the role file, the decision log, the timeline, the work log and every single source. Nobody writes into another's document or row; a change request goes to its owner.
- **The decision log, the timeline and the single sources are in files.** Project memory or a chat summary does not replace them; at most, memory holds a line pointing to them.

## 7. Communication with the project owner (permanent)
1. Only the **owner** of a question asks it to the project owner.
2. You ask someone else's question only if the answer directly affects or blocks your decision or your work; if it does not, you do not ask it, relay it or remind about it.
3. You learn the project owner's answer from the box of whoever asked the question (if there is no box, from them or from the coordinator); you do not ask the project owner the same question again.
4. In summaries to the project owner, you do not list other boxes' or threads' open questions as "your decision".
5. The project owner is notified only when a decision is needed from them. Other rounds are silent.

## 8. Quality gates
- **Blind jury (`jury`):** every page, site, presentation, share image and design that is visible outside. If the score falls below the previous one, it does not go live. A new evaluator every round; the intent is not explained to it. Targets are in the local addendum.
- **Board (`founder` · board):** every text that goes outside and every decision the board can evaluate, before it goes to the project owner. The Director's roles are added to the founder's board members (CMO, CSO, CFO, COO, CLO, Market Research, Purchasing, serial entrepreneur, customer's eye, investor, social media and public relations): `references/kurul.md`. In every opinion, "what the book says" (`references/yontem.md`) and "what happens in practice" are written separately. Findings and disagreements are written openly; the decision is the project owner's.
- **Skills and tools:** the skill that fits the work is chosen from the catalog in §11. Documents, presentations, spreadsheets and designs use Claude's Artifact types (Docs, Slides, Sheets, Design); if a file format is requested, docx, pptx, xlsx.
- Texts read short and as if a person wrote them.

## 9. Design work
- **Design is done in Claude Design:** every piece of work judged by looking at it, such as a screen, flow, page, poster or share image, uses the Design artifact type; presentations use Slides, documents use Docs. Hand-written HTML only if there is no type.
- **The single visual source is the design system** (the Design System artifact; its name and link are in the local addendum): color, type, icon, corner, shadow and spacing tokens and component cards are there. A new component goes in there first, and code reads from there.
- **`DESIGN.md` in the repo** is the design rules for the code; a session that touches interface code reads it first. When the design system changes, `DESIGN.md` is updated in the same release.
- **References:** from references given by the project owner, only form is taken (layout, flow, corner, pill); color, type, icon and shadow come from the design system. Each reference is written into the decision log's reference list with its source and the work it was used in.
- **Sites and pages are built with `awwwards`;** interface review with `web-design-guidelines` and Hallmark (§11); accessibility baseline: contrast 3:1 for controls, 4.5:1 for text; touch target 44 px.
- **Blind jury (`jury`)** on every piece of work visible outside (§8); the evaluator is given no intent, brief or design system.
- Logos and brand assets do not change without asking the project owner. A feature that is not live is not shown in a visual.

## 10. Code work
- **A session that writes code works in `ponytail` mode:** the smallest change that fully solves the task; no unrequested abstraction, option or dependency; the callers, tests and fixtures the change touches are part of the same task.
- **Every change passes `ponytail-review`:** before the commit, in the session that wrote the change. Findings are fixed or written, with reasons, into the box or the log; a change that has not been reviewed does not go live.
- **The repo regularly passes `ponytail-audit`:** before every release cut and when a big piece of work finishes. The report changes nothing; findings are queued, security and data-loss findings first.
- **The project's `CLAUDE.md` comes first:** the split of model and effort (security, permission model, migrations and architecture on the strong model at high effort; tests, text and small interface work on the light model), migration and permission rules.
- For work that carries security, permissions or data, an independent review by a session that did not do the work; a subagent does not write to files, at most two subagents at a time.
- Commit, push, production and payment panels only with the project owner's explicit permission. Credentials are not printed.
- Before a new skill or MCP tool, a security scan (SkillSpector, §11).

## 11. Skill and tool catalog
Only this list counts as gates and rules; a skill not on the list may be used if it fits the work, but adding it permanently happens with a version of this skill. The gate of a skill that is not installed is not skipped: one line is written to the project owner.

| Name | What for | When | Source · license |
|---|---|---|---|
| `jury` | Blind score and fix list for pages, sites, presentations and visuals that are visible outside | Before release; a new evaluator every round, the intent is not explained to it; if the score drops, no release | github.com/juliobsz/skills · MIT |
| `awwwards` | Building sites and landing pages | New site or major refresh; the score comes from `jury` | github.com/juliobsz/skills · MIT |
| `web-design-guidelines` | Checks interface code against the Web Interface Guidelines; writes only `file:line` findings, does not change code | Before an interface change goes live | github.com/vercel-labs/web-interface-guidelines · MIT; the rules are copied from a pinned commit |
| Hallmark | Accessibility, layout and pattern check on interface and text (`sloplint`) | A new screen or page before release. Review mode only; redesign, the edit hook and image generation are not used. Findings fall into three: a real error is fixed, a design preference goes to the project owner, a rule that does not fit us is ignored | github.com/nutlope/hallmark · MIT |
| `founder` (`founder-board`, `-competitors`, `-consumer`, `-pricing`, `-offer`, `-cfo`, `-marketing`, `-brand`, `-ops`, `-launch`, `-plan`) | Board, competitors, pricing, offer, buyer panel, CFO, marketing, brand, operations, launch | Every text and decision that goes outside passes the board before it goes to the project owner; the other modes as the work needs | github.com/Jakeschincariol/founder-skill · MIT |
| `deep-research` | Multi-source research report with cited sources | Questions that need several sources weighed, such as market, competitors, regulation | Claude's built-in skill |
| `ponytail` | The smallest complete change; `ponytail-review` change review, `ponytail-audit` repo audit | On in every session that writes code; every change passes `ponytail-review` before commit; the repo passes `ponytail-audit` before every release cut and when a big piece of work finishes | github.com/DietrichGebert/ponytail · MIT |
| SkillSpector | Security scan for skills, commands, plugins and MCP servers (prompt injection, data exfiltration, supply chain…) | Before a new skill, MCP tool or plugin; when they change. Static scan in CI; the version is installed with a pinned commit | github.com/NVIDIA/skillspector · Apache 2.0; the `skill-inspector` skill and the `skillspector` command |

**Installation.** Whoever uses Director also installs these skills and tools: in Claude Code, `install.sh` in the repo installs them all with one command at their pinned versions and scans them with SkillSpector (README). Before they are installed, they pass SkillSpector (except SkillSpector itself). If something is not installed, the session tells the project owner in one line at opening.

## 12. Context and records
When context fills, the chat is summarized (compaction); whatever does not make it into the summary is lost. Only what is in a file is permanent.
- **Every decision, finding and half-finished piece of work is written to a file:** the box, the decision log, the timeline or the work log (locations in the local addendum). Something that stays only in the chat counts as not done.
- **Work log:** at the end of every sub-step, before the commit, one entry: date-time, step, what was done, tests, decisions, parked items, next.
- **The status place stays current** (the top of the box or the role file's "Current status" section; in a code project also the project's status section): when an important decision or measurement comes out, it is written at once, not left to the end of the work.
- **When context passes 60%, a handoff note:** written into the log: where things stand, files touched, changes not uploaded or not committed, the next step, open questions. If there is a box or document that needs uploading, it is uploaded first.
- **After compaction, the first job is to verify the status, without trusting the summary:** your own box or role file, the log's latest entries, your own timeline rows; in a code session, `git status`, `git log -5` and the status section. Work that the summary calls "done" but that does not show in a file counts as not done. Before uploading or writing, the document is read again (§1).
- **In an unattended session,** when time is running out, half-finished work is not committed; where things stand is written to the log and the status place.
- Wide reading and scanning goes to a subagent so that context stays small; a subagent does not write to files (§10).

## 13. Time and technical notes
- Time is the real time in the project's time zone (e.g. `TZ=Europe/Istanbul date`; the zone is in the local addendum); do not trust the session's own clock.
- The text (prompt) of a task connected to the project owner's computer can be changed only from a session connected to that computer; a task's text can be changed only from the chat it is connected to. Changing the time can be done from anywhere.
- In some sessions `update_trigger` asks for permission. The project owner gives the permission; the session does not change the permission setting itself, does not give approval, and does not work around it.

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
