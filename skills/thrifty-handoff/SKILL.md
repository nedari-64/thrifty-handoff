---
name: thrifty-handoff
description: Thrifty handoff. When a session grows long, write a short handoff note and move the work to a fresh session. Use when the user says "handoff", "thrifty handoff", "move to a new session", runs /thrifty-handoff, or when a thrifty-handoff warning appears.
---

# Thrifty handoff

Goal: move a long session into a fresh one using little quota and forgetting nothing.
While handing off, do no new research and re-read no files; write from what you already know.
Talk to the user, and write the note, in the user's language.

## 1. Should you move?
When the warning appears, ask the user in one sentence. (A user who wants it done without asking can say so on this line.)
- If little work remains, **finish it first**.
- If this session already handed this work off, **do not move it twice**; only add what is new to the note.
- If a fresh session has not done any work yet, do not move (avoid handoff loops).
- Never stop in the middle of a step that would do harm if left half done (install, deploy, migration, build).

## 2. Write the note
Put `<TOPIC>_HANDOFF.md` in the work's folder. Update the note if this work already has one; never touch another work's note.
At most 60 lines. Skip empty headings:
1. **First 3 minutes:** what the new session checks first, then the first step.
2. **Goal and fixed rules.**
3. **Last request:** in the user's own words. Was it answered?
4. **Done:** keep "verified" and "not tested" apart.
5. **Tried and failed, and why.**
6. **Decisions and reasons,** including rejected options.
7. **Next tasks,** in order.
8. **Open items:** pending questions, things running in the background, file paths.

Delete lines that are no longer true; put the date and handoff number in the title.
Never write passwords or keys. Never carry an approval over as "granted": publishing, deleting and sending are asked again in the new session.

## 3. Test the note
"Could someone who never saw this session take the first step with this note alone?" If not, add the missing line.

## 4. Move
If a tool can open sessions, open a fresh one in the work's own folder.
First message: "Read <full path of the note> and continue where we left off."
If there is no tool, or permission is refused, do not push: give the user that sentence in a code block and ask them to open a new session or type `/clear`.

## 5. Finish
At most 3 short sentences: where the note is and what comes next. Do not continue the same work here.

## Saving quota (always)
- One session, one job.
- Take small screenshots; do not dump whole pages.
- Search large files first, read only the relevant lines; trim long command output.
- Suggest once that unused connectors and plugins be turned off.
- Suggest a smaller model or lower effort for simple work; the user decides.
