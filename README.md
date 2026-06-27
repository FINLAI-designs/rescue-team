# Rescue Team

Two tiny add-ons that make your AI coding helper (Claude Code) **start smarter**
and **double-check its own work** before you finish.

No coding knowledge needed. No Python. Nothing to "run". You place two small
folders — or let your AI helper place them for you.

## The one problem this solves

AI coding helpers are eager. Left alone, they skip the boring-but-important steps:
they dive in without a plan, and they call a job "done" without checking it. That's
where avoidable mistakes come from — tangled projects, and code that quietly leaks
passwords or breaks on the first surprise.

Rescue Team adds exactly two habits:

- **`opener`** gives your helper a good start: understand the goal, name the few
  pieces you actually need, agree a simple structure, and make a tiny plan —
  *before* writing code.
- **`finalize`** gives it a safety check at the end: a plain-language scan for the
  most common mistakes (hard-coded passwords, leaked secret files, unsafe input…)
  plus a quick tidy-up — *before* you share it.

Both are **advisory**: they guide and suggest, they never block you.

## Easiest install (about 30 seconds)

Open Claude Code, paste this one message to your helper, and press enter:

> Please set me up with the **Rescue Team** skills. I'm not technical, so do it all
> yourself and tell me when it's ready. Follow the steps here:
> `https://raw.githubusercontent.com/FINLAI-designs/rescue-team/main/install/AGENT_INSTALL.md`

That's it. Your helper checks your setup, downloads the two add-ons, puts them where
it can find them, and tells you they're ready. Then just type **`/opener`** when you
start something and **`/finalize`** when you think you're done.

Prefer to do it by hand? See **[install/MANUAL_INSTALL.md](install/MANUAL_INSTALL.md)**
(drag two folders into place).

First time setting up a coding tool at all? Read **[SETUP.md](SETUP.md)** — a short,
plain-language guide to the one or two things worth installing once.

## What you'll experience

- At the **start** of a task, type **`/opener`** (or just say "use the opener").
  It asks the right questions, keeps things simple, and agrees a small plan with
  you before changing anything.
- At the **end**, type **`/finalize`**. It re-reads the work, points out anything
  risky or messy in plain English, and offers to fix it — instead of a cheerful
  "all done!" that hides problems.
- The result: fewer "it said it worked, but it didn't" moments, and code you can
  share without nasty surprises.

## Frequently confused things

- **"What's `.claude`?"** A hidden folder where Claude Code keeps your add-ons.
  Your helper makes it for you — you never have to.
- **"Do I need to restart anything?"** No. These are plain-text add-ons. They work
  the moment they're placed.
- **"Will this change my code without asking?"** No. Both add-ons only suggest, and
  always ask before changing anything.

## Made by the team behind NoRisk

We build **NoRisk**, a security product, and we spend a lot of time making AI agents
behave. These two add-ons are a small thank-you to the community — free, forever.

Learn more: <https://financial-analytics.eu>

## License

MIT — see [LICENSE](LICENSE). Take it, use it, fork it, no strings.
