# dev-notes

Notes for my 14-day comeback sprint (Mon Dec 21 2026 – Sun Jan 3 2027).
Full plan: [14-Day Comeback Sprint](https://claude.ai/artifact/7FwM5F5L6VTRY7yunhq6v1) · short version: [`PLAN.md`](PLAN.md)

## The only files I use every day

| File | What it's for |
| --- | --- |
| `PLAN.md` | What each of the 14 days covers |
| `_map.md` | Interview essentials checklist + my **shaky list** for spaced review |
| `log/YYYY-MM-DD.md` | Today's log, made by `./scripts/today.sh` (pulls today's row from `PLAN.md`) |
| `dsa/` | One note per problem |
| `topics/<area>/` | One short note per concept I had to study (only gaps, not everything) |
| `interview/` | Questions I answered badly, CV stories, checkpoint results |

## Commands

```bash
./scripts/today.sh                              # today's log, with today's plan filled in
./scripts/dsa.sh two-sum easy arrays-hashing    # DSA note: slug, difficulty, pattern
./scripts/note.sh javascript event-loop         # topic note in topics/javascript/
git add -A && git commit -m "day $(date +%F)" && git push   # every evening
```

## How I study a topic

1. **Quiz first** (10 min, no notes). Mark each item in `_map.md`: known / shaky / new.
2. **Read only the gaps.** Skip what I got right.
3. **Rebuild from memory**, then compare with the source.
4. **Say it out loud** in under 2 minutes. Stuck = gap.
5. **Shaky items** go in the shaky list in `_map.md` with a one-line note. Re-test them each morning.

## Rules

- Mornings (DSA + main topic): no AI, autocomplete off.
- Build block: AI is fine, but I must be able to explain every line.
- A topic note only when I had a real gap. Own words, questions not statements, one screen max.
- A day that runs over: cut the build block, never DSA or the main topic.
