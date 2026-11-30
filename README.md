# dev-notes

My learning notes while getting back into full-stack work (Node/NestJS + React/Next.js, PostgreSQL, AWS).
I write everything in my own words, mostly as questions I can quiz myself on.

## Structure

| Folder | What goes there |
| --- | --- |
| `log/` | One file per day: `YYYY-MM-DD.md`, made with `./scripts/today.sh` |
| `topics/<area>/` | One short note per concept, e.g. `topics/sql/isolation-levels.md` |
| `dsa/` | One file per problem: approach, complexity, TypeScript solution |
| `interview/` | Questions I answered badly + my improved answers, CV stories, checkpoint results |
| `templates/` | Templates for each kind of note |
| `scripts/` | Helpers to create notes from templates |

## Daily use

```bash
./scripts/today.sh                          # create/open today's log
./scripts/note.sh sql isolation-levels      # new topic note in topics/sql/
./scripts/dsa.sh two-sum easy               # new DSA problem note
```

## Rules

1. Close the source before writing a note. Own words only — never paste docs.
2. Write questions, not statements. "When does an index slow writes?" beats "Indexes slow writes".
3. One concept per note. Longer than one screen → split it.
4. Every mistake I make goes in the note's **Gotchas**.
5. Commit every evening: `git add -A && git commit -m "log: $(date +%F)" && git push`.

## Review routine

- **Every evening:** answer yesterday's note questions without looking (5 min).
- **Friday:** answer the whole week's questions; misses go to `interview/questions.md`.
- **Sunday:** give the week's notes to an AI and ask for 15 hard questions on them.
