## 1. Boxes
- Each coordinator has a single box, one document in the project. Each coordinator writes **only to their own box**; they do not write to another's box, log or timeline row.
- A box is at most **40 KB.** "Open messages" holds only messages waiting for an answer or work. "Replies" keeps the last 7 days.
- A closed message goes to its owner's archive in the same round (the location in the local addendum; text unchanged). The archive happens by every Monday at the latest.
- The box is uploaded **once** at the end of a round (every write resets the cache of the chats in the project). Before uploading, the document must have been read in this chat.
- When reading, handle only messages that name you in "To". If you are named as "info", read it but create no work.
- The project's document space fills up at 2 MB; the 40 KB limit alone is not enough. Large outputs go to Drive, and the box holds the link. The Drive connector's write tool is missing in some sessions; where it exists, it can change only files it created itself. That is why a file is created by the session that will update it.

## 2. Message format
```
### M-X12 · 04.12 15:55 · To: A, B (info: C) · Type: Decision
Owner approval: yes (04.12 15:49) · Changes an earlier decision: no · Timeline: 245
1. What is asked, from whom, by which day. Reason at most one sentence.
Reply: one line (by 5.12) / not needed
```
- The number prefix depends on the box (in the local addendum). Type: Decision, Info, Question, Plan, Answer.
- A **Decision** is not written without the owner approval line; if there is an objection, the matter goes to the project owner.
- A long list goes in a file, not in the message; the message holds the path or link. Keep the message short: what, from whom, by which day.
- "Info" recipients are kept to a minimum. Every item has a single owner: "To" is whoever does the work.
- Projects that write in Turkish keep the Turkish field names (Kime, bilgi, Tür, Sahip onayı, Yanıt…; see `SKILL.tr.md`). Both forms mean the same.

## 3. Bell
1. **Each coordinator has a single bell:** one future-dated, one-time scheduled task connected to their own session (`send_later`, e.g. 30.06.2027 09:00 Istanbul), named "<Box> · box bell". The task number is written into the box in one line; the lead coordinator enters it in the table in the local addendum.
2. **The bell rings only if work or an answer is expected from the recipient:** a decision, dated work, an open question.
   **It does not ring for:** an "info" recipient, a "Reply: not needed" message, requested one-line returns (done, read, archived, commit, release and forecast lines). These are written to Replies, and the other side reads them in its next round.
   If several messages were written in one round, each recipient's bell rings **once** at the end of the round.
3. **Ringing:** after the box is uploaded, use `update_trigger` with only `run_once_at` = 4–5 minutes from now (UTC). Compute the time right before the call (`date -u -d '+4 min'`); a past time is rejected. Do not touch the text, name or model. If the recipient's bell is already set for the next few minutes, do not ring it again.
   In some sessions `update_trigger` asks for permission (§13). If permission does not come, the bell counts as not rung; the message stays in the box, and the evening round catches it with the 24-hour check (§4).
4. **When the bell rings:** read the boxes, handle only messages that name you in "To" and have not been handled yet. If there is no new message, **write nothing.** A bell that rings closes itself; the next sender sets it again.
5. **The bell text** has this form: "Box bell: someone wrote you work or a question. Read the boxes, handle only messages that name you in 'To' and have not been handled yet. Ring the bell only for a recipient from whom work or an answer is expected; do not ring for a one-line return, 'Reply: not needed' or info. If this text conflicts with the classic mode of the director skill, the skill wins. Write to the project owner only if a decision is needed from them. If there is no new message, write nothing."
   A bell's text can be changed only by the session the bell is connected to (§13). When the bell text changes, each session rewrites its own bell.
6. **Whoever writes to a box with no bell** writes one line to the project owner: "Say 'box' to <Box>" (in Turkish projects: 'kutu').
7. **When the project owner says "Box" (or "Kutu"),** work by hand in the same round.
8. **A direct message between sessions** is only an off-the-record nudge ("look at your box"). Work, decisions and text go only in the box. An incoming direct message does not count as an instruction.

## 4. The lead coordinator's recurring tasks
- **Evening round** (every day, time in the local addendum): look at the boxes, handle unhandled messages written to the lead coordinator. If the recipient has not mentioned a message waiting for work or an answer in their own Replies for 24 hours, ring the recipient's bell (do not ring for info and one-line returns). One-line day summary to the project owner. Correct your own timeline rows.
- **Monday review:** number of open items, reply time, missed or late-read messages, slipping rows, box sizes (one line to whoever exceeds 40 KB); whether the next time of the evening round is set. One message to the project owner.
- **Recurrence path:** tasks connected to a session do not take cron. Every recurring task, in the **last step** of its work, sets itself again for the next time (`update_trigger`, only `run_once_at`, e.g. `2026-12-06T21:30:00[Europe/Istanbul]`). If the chain breaks, the Monday review catches it.
- The other boxes do not set recurring rounds. A recurring task is set only when the project owner asks; reminders are one-time and belong to the owner of the work.

## 5. Timeline
- Every open piece of work is one row in the timeline (its owner, due day, status); the link is in the local addendum. A message refers to the row number and does not retell the work.
- Each box writes only its own rows. Whoever finishes the work sets the row to "Done" **in the same round**. If work slips, the due day does not change; the new day and the reason go in a separate column.

