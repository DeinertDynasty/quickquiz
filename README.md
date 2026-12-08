# Night Shift Tickets: handoff notes

A self-contained flashcard game for IT help desk study. Everything lives in one file, `index.html`: HTML, CSS, JavaScript, and all the content. It has no build step, no dependencies, and no backend. The only external request is Google Fonts.

## Hosting it

Copy `index.html` to any web server (nginx, Apache, Caddy, a static host) and open it in a browser. 

## What changes when it runs outside Claude

The original runs inside Claude's artifact viewer, which provides two extras through `window.claude.use(...)`. Off Claude, `window.claude` doesn't exist, and the page handles that automatically:

| Feature | In Claude | Self-hosted, as is |
|---|---|---|
| Progress saving | Claude account (`claude.use("db")`), syncs across devices | `localStorage` key `nst-progress`, this browser only |
| "Ask the senior tech" button | AI explanation (`claude.use("sample")`) | Button is hidden |
| Everything else | Works | Works the same |

Progress made inside Claude does not carry over to the self-hosted copy.

### To get those features back on your own server

1. **Cross-device saves:** add a small API, for example `GET` and `PUT /api/progress` backed by SQLite or Postgres, keyed to a logged-in user. In `boot()` and `save()`, swap the `dbRef.get()` and `dbRef.set(P)` calls for `fetch` calls. The saved object `P` is plain JSON, about 30 KB at most.
2. **Senior tech explanations:** add a server endpoint that calls an LLM API, for example `POST /api/explain` with `{prompt}` that returns `{text}`. Keep the API key on the server, never in the page. Then set `SAMPLE` to a function like `async (prompt) => ({text: (await (await fetch('/api/explain', {method:'POST', headers:{'Content-Type':'application/json'}, body: JSON.stringify({prompt})})).json()).text})`. `techPrompt()` already builds the prompt.

## Where things are in the code

All of the script is in one `<script>` block at the end of the file.

- `TOPICS`: array of 9 topic names.
- `CARDS`: array of `[topicIndex, term, definition]`, 362 cards. Edit this to add cards. The same cards are in the Quizlet .txt files.
- `ESC`: 14 escalation scenarios. Each is `{id, t (title), c (caller line), s: [[question, [correctAnswer, wrong1, wrong2, wrong3], why], ...]}`. The correct answer is always first, and the options are shuffled when shown.
- `P`: the saved player state: `c` (per-card spaced-repetition state `{b: box 0-5, d: due day, n: times seen, w: misses}`), `xp`, `cr` (credits), `inv` (lifelines), `skin`, `skins`, `hs` (survival high score), `streak`, `off` (topics turned off), `cal` (confidence-bet calibration), `esc` (escalation scores).
- Spaced repetition: `INT=[0,1,2,4,8,16]` days per box. A correct first try on a due card moves it up one box; a miss drops it to box 1 and it comes back within the shift.
- Modes: `startShift('shift' | 'chmod' | 'esc')`, `startSurv()`. Rendering goes through `ticket()`, `area()`, `answer()`, then `next()`.
- Extras: `crate()` (loot), `shop()`, `DC` (datacenter tiers), `SKINS` (rack themes), `snd()` (Web Audio sound effects), `burst()` (confetti).
- chmod bootcamp: `startBoot()`, `bootPick()` (favors facts in `P.chm`, the per-fact `{ok, miss}` record), and `startFix()` / `renderFix()` for the 3-step copy, fill-the-gap, from-memory routine. Facts are built by `fact(id)` from ids like `d:7`, `r:5`, `o:750`, `s:640`, `p:600`, `c:u+x`.
- Topic picker: `topicSel()` / `bindSel()` (checkbox dropdown); `retarget()` rebuilds the current shift or survival pool when topics change. Think first switch: `selrow()` / `bindThink()`.

## Prompt to give ChatGPT (or any coding assistant)

> Attached is night-shift-tickets.html, a self-contained study game, plus README.md describing its structure. Keep all existing features and the visual design. I host it on my own server. Please [describe your change, such as: add a /api/progress backend in Node + SQLite with simple login, and wire save()/boot() to it].
