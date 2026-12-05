# Director

**EN** · A skill for running one project with several Claude sessions at once.

Each session (strategy, app, site, legal, social, marketing, investors) owns one **box** document and writes only there. When a session needs another one to act, it rings that session's **bell**: a one-off scheduled task it moves to five minutes from now. Open work lives in one **timeline**. Anything that leaves the project passes two gates first: a blind design jury and a board review. The project owner only hears from the sessions when a decision is theirs.

It grew out of building [RunSite](https://runsite.io), a construction snag-tracking product, with several coordinating Claude sessions. The rules are written in Turkish.

**TR** · Bir projeyi birden çok Claude oturumuyla yürütmek için bir skill. Oturumlar birbirine kutularla yazar, zille haber verir, açık işleri tek çizelgede tutar; dışarı giden her iş kör jüriden ve yönetim kurulundan geçer. Proje sahibine yalnız karar gerektiğinde yazılır.

## What's inside · İçinde ne var
- `SKILL.md`: boxes, bells, timeline, board and jury gates, design and code rules, a catalogue of the skills it relies on, new-project setup, versioning.
- `references/kurul.md`: board roles added on top of the `founder` board (CMO, CSO, CFO, COO, CLO, market research, buyer, serial founder, customer's eye, investor, PR).
- `references/yontem.md`: short summaries of the strategy and marketing methods the board cites (David, Kotler & Armstrong, B2B buying) and a step-by-step roadmap for a new project.

## Install · Kurulum
**Director**
- Claude Code: `git clone https://github.com/necatifurkankocak/director ~/.claude/skills/director`
- claude.ai: download the repo as a zip and upload it as a skill in Claude's settings.

**Skills and tools it uses** (install these too; scan each with SkillSpector first)
| Name | Install | License |
|---|---|---|
| awwwards, jury | `npx skills add juliobsz/skills -g` | MIT |
| founder | `/plugin marketplace add Jakeschincariol/founder-skill` then `/plugin install founder-skill@founder-skill` | MIT |
| ponytail | `/plugin marketplace add DietrichGebert/ponytail` then `/plugin install ponytail@ponytail` | MIT |
| Hallmark | `npx skills add nutlope/hallmark -g` | MIT |
| web-design-guidelines | `npx skills add https://github.com/vercel-labs/agent-skills --skill web-design-guidelines` | MIT (rules: vercel-labs/web-interface-guidelines) |
| SkillSpector | `pip install "git+https://github.com/NVIDIA/skillspector.git"` (pin a commit) | Apache 2.0 |
| deep-research | Built into Claude | — |

Commands are taken from each project's README on 5 Dec 2026; check there for the current ones. This repository contains none of their code.

The skill assumes Claude Projects (box documents) and scheduled tasks (`send_later`, `update_trigger`).

## License
MIT

Not affiliated with or endorsed by Anthropic. "Claude" is a trademark of Anthropic; the other skill and tool names belong to their owners.
