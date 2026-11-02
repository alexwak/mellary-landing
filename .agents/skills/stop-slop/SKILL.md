---
name: stop-slop
description: Edit prose to remove predictable AI writing patterns, filler, passive voice, vague claims, hype, formulaic structures, and decorative punctuation. Use when Codex drafts, edits, or reviews prose in Ukrainian or English, especially when the user asks for "/stop-slop", "прибери AI-стиль", "зроби текст людянішим", "очисть від кліше", or wants concise editorial cleanup.
---

# Stop Slop

Remove predictable AI-writing patterns from prose. Keep meaning, facts, and the user's intent; make the text more direct.

## Core Pass

1. Cut filler.
- Remove throat-clearing, hedges, performative emphasis, and adverbs that do not change meaning.
- Remove headings, summaries, captions, and helper text that merely repeat the
  title or the immediately adjacent sentence.
- See [references/phrases.md](references/phrases.md) for common patterns.

2. Break formulaic structures.
- Remove binary contrasts, rhetorical setups, negative listings, dramatic fragments, and false transformation arcs.
- See [references/structures.md](references/structures.md) for patterns.

3. Use active voice.
- Put the actor at the start when the actor is known.
- Replace "було додано" with "X додала"; replace "was launched" with "X launched".

4. Be specific.
- Replace vague claims with named details.
- Delete claims that only announce importance.

5. Vary rhythm.
- Mix sentence lengths.
- Avoid repeated three-part lists.
- Remove em dashes unless the user explicitly wants them.

6. Preserve voice.
- Do not flatten intentional style.
- Do not add new facts.
- Keep terms, names, dates, and figures unchanged unless the text contains an obvious typo.

## Output

- Return the revised prose unless the user asks for a critique.
- If useful, add a short note with the main edits made.
- For files, edit the file directly only when the user asks for a file update.

## Quick Checks

- Any passive voice with a known actor?
- Any filler phrase before the point?
- Any heading or helper line repeating information already visible nearby?
- Any vague phrase such as "важливий крок", "significant implications", or "низка змін"?
- Any "not just X but Y" formula?
- Any rhetorical question used as setup?
- Any em dash or double dash doing decorative work?
- Any sentence that sounds like a pull quote instead of useful prose?
