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

