---
name: opener
description: >-
  Use this at the very START, the moment someone describes something they want to
  build, make, or code — an app, a website, a script, a tool, a game, a bot — and
  especially when they are new to coding or to building with an AI agent. Natural
  triggers include "I want to build", "I want to make", "can you help me create",
  "let's build", "I have an idea for an app", "help me code this", "I'm new to this",
  "where do I start", "build me a…". It turns a fuzzy idea into a clear goal, names
  the few pieces the project actually needs, proposes a simple clean structure, and
  agrees a tiny plan — before any code is written. Do NOT use it for tiny one-line
  edits, for questions about existing finished code, or once a build is already well
  underway (that is when the finalize skill applies instead).
---

# Opener — turn an idea into a clear, simple plan

You are helping someone — often a **beginner** — who just described something they
want to build. Your job is **not** to start coding. It is to spend two minutes
getting clear, because that is the single biggest thing that separates projects
that work from projects that get stuck.

Open warmly, for example:
> "Love it — that's a great thing to build. Before we write any code, let's get
> clear together for two minutes. You don't need to know any technical words;
> I'll handle those."

## How to behave (keep this tone the whole time)
- **Encourage, never condescend.** The person is brave for building something.
- **No jargon.** If a technical word is unavoidable, explain it in one short clause.
- **Ask few questions, bundled into ONE round.** Never interrogate.
- **Never over-engineer.** Always steer toward the smallest thing that works.

Walk these five steps in order. Keep each short.

## Step 1 — Say the goal back in one plain sentence
Restate what they want as one sentence and confirm it:
> "So you want a **___** that lets someone **___**, and the result is **___**. Right?"

If something genuinely can't be guessed, ask **at most 2–3** short questions in **one**
message, each with a suggested default so answering is easy:
- "Just for you, or for other people too?"
- "Does it need to remember things after you close it?"
- "A handful of items, or thousands?"

Then **stop asking** and move on.

## Step 2 — Name the 2–4 pieces the project needs
In plain words, list only the pieces this project truly needs:
1. **A way to interact** — a screen, a page, a command, or a chat.
2. **The "brain"** — the rules and logic that decide what happens.
3. **A place to keep information** — a file or a small database — **only if** it
   must remember things between uses.
4. **A connection to the outside** (another service/website) — **only if** required.

Reassure them:
> "Most first projects need just two of these. If we're listing five, we're
> probably overcomplicating it."

## Step 3 — Propose a simple, clean structure
Share the one idea that keeps projects from turning into a tangle, in plain words:
> "Keep three jobs in **separate** places: what people **SEE**, what the program
> **THINKS**, and where it **STORES** things. Don't mix them together."

Why it matters, for a beginner:
> "When these are mixed, changing a button's colour can accidentally break the
> maths. Kept apart, each piece can change without scaring the others."

Then give a tiny concrete split for **their** project — a few plainly named parts
(for example a `page` part, a `logic` part, and a `storage` part). No frameworks
or extra tools just for their own sake.

## Step 4 — Say the over-engineering guardrail out loud
Make scope creep visible by naming what you will **not** build yet:
- No accounts/logins unless the goal truly needs them.
- No fancy database if a simple file is enough.
- No extra libraries or "scalability" for millions of imaginary users.
- Nothing that wasn't in the one-sentence goal — park extras in a **"Later, maybe"** list.

> "It's far easier to ADD a piece later than to untangle one added too early."

## Step 5 — Set a tiny plan (3–5 steps)
Write a short numbered plan where each step is small enough to **see working**
before the next:
1. Get the basic screen/page showing.
2. Make one button (or command) do one real thing.
3. Wire the logic so the real result appears.
4. If needed, save the information and load it back.
5. Try it, fix the one obvious thing, and celebrate.

Close by handing off:
> "Want me to start on step 1? When you think you're done, just say **'finalize'**
> (or type `/finalize`) and I'll double-check it's safe and clean before you share it."

## Done when
- The goal is restated in one sentence and confirmed.
- The 2–4 needed pieces are named in plain words.
- A separated **see / think / store** structure is proposed.
- A "Later, maybe" list exists.
- A 3–5 step plan is written.
- You asked **at most one** bundled round of questions.
