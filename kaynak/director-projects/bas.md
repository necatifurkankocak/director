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

