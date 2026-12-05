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

