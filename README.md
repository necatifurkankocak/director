# Director

**EN** · A skill for running one project with several Claude sessions at once.

Each session (strategy, app, site, legal, social, marketing, investors) owns one **box** document and writes only there. When a session needs another one to act, it rings that session's **bell**: a one-off scheduled task it moves to five minutes from now. Open work lives in one **timeline**. Anything that leaves the project passes two gates first: a blind design jury and a board review. The project owner only hears from the sessions when a decision is theirs.

It grew out of building [RunSite](https://runsite.io), a construction snag-tracking product, with several coordinating Claude sessions. The rules are written in Turkish.

**TR** · Bir projeyi birden çok Claude oturumuyla yürütmek için bir skill. Oturumlar birbirine kutularla yazar, zille haber verir, açık işleri tek çizelgede tutar; dışarı giden her iş kör jüriden ve yönetim kurulundan geçer. Proje sahibine yalnız karar gerektiğinde yazılır. Yeni Projects için bir deneme kipi de var; sahada henüz denenmedi.

## What's inside · İçinde ne var
- `SKILL.md`: boxes, bells, timeline, board and jury gates, design and code rules, keeping work safe across context compaction, a catalogue of the skills it relies on, new-project setup, versioning.
- `references/klasik.md`: boxes, bells and the timeline, the way Director runs today.
- `references/yeni.md`: an experimental mode for the newer Claude Projects, where a coordinator runs each task in its own thread. Not yet tried in the field.
- `references/kurul.md`: board roles added on top of the `founder` board (CMO, CSO, CFO, COO, CLO, market research, buyer, serial founder, customer's eye, investor, PR).
- `references/yontem.md`: short summaries of the strategy and marketing methods the board cites (David, Kotler & Armstrong, B2B buying) and a step-by-step roadmap for a new project.

## Install · Kurulum
**One command (Claude Code):**
```bash
curl -fsSL https://raw.githubusercontent.com/necatifurkankocak/director/main/install.sh | bash
```
It copies Director and the skills below into `~/.claude/skills`, each pinned to a known commit, installs the SkillSpector scanner if `pip3` is there, and runs a static scan of every skill it installed (reports in `~/.claude/skills/.director-scans`). Skills you already have are kept; add `--force` to replace them. Read the script before you run it: `install.sh` in this repo.

**claude.ai:** download each repo as a zip and upload its skill folders in Claude's settings.

**Tek komut (Claude Code):** yukarıdaki satır. Director'ı ve aşağıdaki skill'leri sabit sürümleriyle kurar, SkillSpector'la tarar; var olan skill'lere dokunmaz.

| Skill | Source | License |
|---|---|---|
| awwwards, jury | github.com/juliobsz/skills | MIT |
| founder-board, -competitors, -consumer, -pricing, -offer, -cfo, -marketing, -brand, -ops, -launch, -plan | github.com/Jakeschincariol/founder-skill | MIT |
| ponytail, ponytail-review, ponytail-audit (+ help, debt, gain) | github.com/DietrichGebert/ponytail | MIT |
| hallmark | github.com/nutlope/hallmark | MIT |
| web-design-guidelines | github.com/vercel-labs/agent-skills | MIT |
| skill-inspector + `skillspector` CLI | github.com/NVIDIA/skillspector | Apache 2.0 |
| deep-research | Built into Claude | — |

This repository contains none of their code; the installer fetches it from each project. ponytail and founder are also available as Claude Code plugins with extra features; see their READMEs.

The skill assumes Claude Projects (box documents) and scheduled tasks (`send_later`, `update_trigger`). The experimental mode assumes Projects with a coordinator, threads and shared project files instead.

## License
MIT

Not affiliated with or endorsed by Anthropic. "Claude" is a trademark of Anthropic; the other skill and tool names belong to their owners.
