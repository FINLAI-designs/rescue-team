# Install by hand (no agent, about 2 minutes)

Use this if you'd rather place the files yourself, or if your helper couldn't
download them.

1. **Download this repo.** On the GitHub page, click the green **`<> Code`** button →
   **Download ZIP**. Unzip it.

2. **Find the `skills` folder** inside the unzipped files. It contains two folders:
   `opener` and `finalize`. Each holds a `SKILL.md` file.

3. **Find (or make) your skills folder.** Skills live in a hidden `.claude` folder.
   The easiest place is your **home folder**, so the skills work in every project:
   - **Windows:** `C:\Users\<your-name>\.claude\skills\`
   - **macOS / Linux:** `~/.claude/skills/`

   Can't see `.claude`? It's hidden:
   - **Windows:** in File Explorer, View → turn on **Hidden items**.
   - **macOS:** in Finder, press **Cmd + Shift + .** (period).

   If `.claude` or `.claude/skills` doesn't exist yet, just create it.

4. **Copy the two folders** (`opener` and `finalize`) into `.claude/skills/`.
   You should end up with exactly:

   ```
   .claude/skills/opener/SKILL.md
   .claude/skills/finalize/SKILL.md
   ```

5. **Try it.** Open Claude Code and type `/opener`. If it offers the skill, you're
   done — nothing to restart.

> Want the skills in just one project instead of everywhere? Use that project's own
> `.claude/skills/` folder in step 3 instead of your home folder.
