# Contributing

Thanks for being here! Rescue Team is a small, friendly project, and contributions
are welcome.

## The most useful thing you can do

Tell us how it went — **especially "this confused me" reports from non-technical
users**. That's the most valuable signal we get. Open an issue and describe what you
expected and what happened.

## Pull requests

PRs are welcome but optional. We curate slowly on purpose, to keep these skills
**tiny and beginner-safe**. A few ground rules:

- **Keep it pure markdown.** No scripts, no hooks, no Python in the skills. The
  whole point is that a beginner can install them by just placing two files.
- **Keep the tone kind and jargon-free.** These skills talk to people who are new
  to coding.
- **Keep it advisory.** Skills suggest and explain; they never block or scold.

## A note on the automated check

Every push and PR runs an automated content scan (`install/ip_safety_scan.sh`). It
just makes sure no internal/private strings slip into the public repo. If it fails
on your PR, it's usually a stray internal-looking name — nothing personal.

## Scope

Two skills, by design: `opener` (a good start) and `finalize` (a safety check at
the end). If you have an idea for a third, open an issue to discuss it first — we'd
rather keep the set small and excellent than large and noisy.
