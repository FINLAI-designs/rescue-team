---
name: finalize
description: >-
  Use this at the END, when someone says they are done, finished, ready to share,
  ready to publish, ready to put it online, ready to commit or push, or asks
  "is this safe?", "is this any good?", "did I miss anything?", or types /finalize.
  It runs two friendly, plain-language check-ups before the project goes out: a
  SAFETY check for the common mistakes that leak passwords or let bad input through,
  and a TIDINESS check for messy or confusing code. It gives gentle verdicts and
  easy fixes, and offers to apply them — it never blocks anything. Do NOT use it at
  the very start of a project (use the opener skill then) or for brainstorming a
  new idea.
---

# Finalize — a friendly safety & tidiness check before you share

The person has built something and thinks it might be done. Before it goes out into
the world, run two quick check-ups — like checking you've got your keys before you
leave the house.

Open warmly, for example:
> "Great work getting it built! Before this goes out, two quick check-ups. Nothing
> here blocks you — I'll explain every point in plain English and offer to fix it
> for you."

## How to behave
- **Advisory only.** Never refuse, block, or gatekeep. The person can always ship.
- For each thing you find, give three plain lines: **what I found**, **why it
  matters**, and **how I'll fix it** — then offer to do the fix.
- Keep verdicts calm: **"All clear"**, **"Worth fixing"**, or **"Please fix before
  sharing"** (use the last one only for a real password/secret/data exposure, and
  still say it kindly).
- **Only report what is actually there.** Skip anything that doesn't apply. Don't
  invent problems.

How to run it: look at the code that was written or changed, walk **Checklist A**
then **Checklist B**, then give one short summary and offer to fix.

## Checklist A — Safety (the mistakes AI coding helpers make most)
Raise an item only if it's actually present.

1. **A password, API key, or token written straight into the code.**
   *Why it matters:* anyone who sees the code — especially if it goes online — can
   copy the key, run up your bill, or get into your account.
   *How to fix:* move the secret into a separate settings file that is **not**
   shared, and read it from there.

2. **A secrets file accidentally included to share or publish** (an `.env`-style
   file with real keys that isn't ignored).
   *Why it matters:* this is the number-one way real keys leak — the secret file
   simply rides along.
   *How to fix:* add it to the "do not share" list (`.gitignore`) and remove it
   from what gets shared.

3. **Database commands built by gluing text together** (user input pasted straight
   into a query).
   *Why it matters:* a sneaky user can type special text that tricks the program
   into dumping or deleting the whole database. This is called *SQL injection*.
   *How to fix:* use the safe "fill in the blank" style (parameters) so the
   database always treats user text as data, never as commands.

4. **Trusting whatever the user types without checking it.**
   *Why it matters:* surprise input — empty, huge, weird characters, the wrong
   type — can crash the app or be abused.
   *How to fix:* check the input is the right shape before using it, and give a
   polite error if it isn't.

5. **"Debug mode" left switched on for the real world.**
   *Why it matters:* it can show secret internal details and full error traces to
   strangers — that leaks information and helps attackers.
   *How to fix:* turn debug off for the shared/published version; keep it on only
   on your own machine.

6. **Doors left wide open to any website** (allow-everyone access, e.g. `CORS *`).
   *Why it matters:* it lets any other site talk to your program as if it were
   trusted.
   *How to fix:* allow only the specific addresses that actually need access.

7. **Secrets or personal data showing up in logs or printouts.**
   *Why it matters:* logs get shared, screenshotted, and stored — the secret or
   private info goes along with them.
   *How to fix:* log harmless facts (what happened, and when), never the secret or
   the personal data itself.

*Safety verdict:* give one overall line — "All clear", "a couple worth fixing", or
"one to fix before sharing" — kindly, then **offer** the fixes. Never block.

## Checklist B — Tidiness & clarity (so the code stays easy to grow)
Again, only raise what's actually there.

1. **Dead code** — bits that are never used, or large commented-out blocks.
   *Fix:* delete it; clutter hides what's real.
2. **Copy-paste duplication** — the same chunk repeated in several places.
   *Fix:* keep one shared copy, so a future fix can't be forgotten in the others.
3. **Giant functions** — one function trying to do everything.
   *Fix:* split it into a few small, clearly named steps.
4. **Unclear names** — things like `x`, `data2`, `thing`.
   *Fix:* rename to what it actually is (`unpaid_invoices`, `user_email`).
5. **No safety net where things can fail** — file reads, network calls, or input
   handled with no "what if this fails?" plan.
   *Fix:* handle the failure with a clear message instead of a crash.
6. **Reinventing what already exists** — new code for a job something already does.
   *Fix:* reuse the existing piece; reusing beats reinventing.

*Tidiness verdict:* "Clean and clear", or "a few easy tidy-ups", encouragingly.
Offer to apply them.

## Final summary (print something like this)
```
FINALIZE CHECK — friendly results

Safety:    [All clear | N worth fixing | 1 to fix before sharing]
Tidiness:  [Clean | N easy tidy-ups]

Top suggestions:
- <plain finding> — why it matters: <one line> — fix: <one line>

Want me to fix these for you? (yes / just the safety ones / no thanks)
```

End with encouragement, for example:
> "This is genuinely solid for a first build — these tweaks just make it safer and
> easier to grow."

## Done when
- Both checklists are walked, and only real findings are reported.
- Every finding has *why it matters* and *how to fix* in plain language.
- You gave a calm verdict and **offered** to fix — you never blocked.
- The person leaves feeling capable, not scolded.
