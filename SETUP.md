# Setup — the one-time basics (plain language)

You don't need much to build with an AI coding helper. This is the short list of
things worth setting up **once**. If you already have these, skip to the
[README](README.md).

If you're using Claude Code and feel lost, you can also just paste this to your
helper: *"Check my setup against rescue-team's SETUP.md and help me fix anything
missing."* It can check what you have and walk you through the rest.

## 1. A place for your project (required)

Make one folder on your computer for your project — for example `my-first-app` in
your Documents. Keep everything for that project inside it. In Claude Code Desktop,
you "open" this folder to start working.

> Why: your helper works inside one folder at a time. One project = one folder keeps
> things from getting mixed up.

## 2. Git (strongly recommended — and required on Windows)

**Git** is a free tool that quietly saves snapshots of your work, so you can always
go back if something breaks. Claude Code uses it in the background.

- **Windows:** Git is **required** for Claude Code Desktop to work fully. If the app
  complained about Git, install it from <https://git-scm.com/download/win>, then
  reopen the app. If you have the `winget` command, your helper can run
  `winget install Git.Git` for you.
- **macOS:** Git is usually already there. If not, your helper can run
  `brew install git` (if you have Homebrew), or installing Apple's free
  "Command Line Tools" provides it.

> Your AI helper **can check** whether Git is installed (`git --version`) and can run
> the command-line installers above. It **cannot** click through a pop-up installer
> window for you — if a download/installer opens, you finish that one step, then your
> helper takes over again.

## 3. An editor (optional)

For an absolute beginner, the Claude Code Desktop app alone is enough to start. If
you later want to see and edit files yourself, **VS Code** (free,
<https://code.visualstudio.com>) is the common choice. Not required to begin.

## That's the whole setup

A folder, Git, and Claude Code Desktop. Once those exist, install the two Rescue Team
add-ons (see the [README](README.md)) and start your first project with `/opener`.
