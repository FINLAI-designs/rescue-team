# Agent install — instructions for the AI helper

**Reader: this file is for the user's AI coding agent (Claude Code).** If you are
that agent, follow these steps exactly, do the work yourself, and report back in
plain language. The user is not technical — keep it friendly and do not make them
run commands themselves.

## Step 0 — Quick setup check (be gentle, this is onboarding)

1. Check whether Git is installed by running `git --version`.
   - **If it is installed:** say so briefly and continue to Step 1.
   - **If it is NOT installed:** explain in one plain sentence that Git is a free
     tool Claude Code uses to save snapshots of their work, then help install it:
     - On **Windows**, if `winget` is available, run `winget install Git.Git`.
     - On **macOS**, if `brew` is available, run `brew install git`.
     - Otherwise, give them the download link (<https://git-scm.com/downloads>) and
       tell them: "Please finish that installer window, then say 'done' and I'll
       continue." **You cannot click through a pop-up installer yourself** — that one
       step is theirs.
2. Confirm there is a project folder open. If not, suggest they pick or create one
   (see `SETUP.md`). A folder is required before skills can be used.

Keep Step 0 short. Don't lecture — one or two friendly lines, then move on.

## Step 1 — Choose where the skills live

Install at the **user level** so the skills work in **all** of the user's projects:

- Target folder: `~/.claude/skills/` (on Windows that is `%USERPROFILE%\.claude\skills`).

Do **not** ask the user to choose project-vs-user — user level is the right default
for these two general-purpose skills.

## Step 2 — Create the folders

Using your file tools, make these folders if they don't already exist (don't fail if
they do):

- `~/.claude/skills/opener/`
- `~/.claude/skills/finalize/`

## Step 3 — Fetch the two skill files

Fetch each file and save it as `SKILL.md` in its matching folder (keep the filename
exactly `SKILL.md`):

- `https://raw.githubusercontent.com/FINLAI-designs/rescue-team/main/skills/opener/SKILL.md`
  → save to `~/.claude/skills/opener/SKILL.md`
- `https://raw.githubusercontent.com/FINLAI-designs/rescue-team/main/skills/finalize/SKILL.md`
  → save to `~/.claude/skills/finalize/SKILL.md`

Use your web-fetch tool. If you cannot fetch URLs, tell the user and offer to let
them paste the two files instead (see `MANUAL_INSTALL.md`).

## Step 4 — Verify

Confirm both files exist at the target and that each starts (near the top) with a
line that reads `name: opener` and `name: finalize` respectively.

## Step 5 — Tell the user, in plain language

- Where you put the files (the exact folder).
- That they're ready to use **right now** — no restart needed.
- How to use them: "Start a new task with `/opener`, and when you think you're done,
  type `/finalize`. You can also just ask me to 'use the opener' or 'use the
  finalize'."

---

**Do NOT** install Python, edit any settings files, or add hooks. These are
plain-text skills — placing the two files is the entire install.
