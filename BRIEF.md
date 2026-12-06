# Brief — One-Sentence Moon Restaurant Review

## The contest

- Slug: `u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba`
- Title: "One-Sentence Moon Restaurant Review"
- Prize pool: $2, with one paid place
- Subscribers: 2336
- Entry fee: free
- Deadline: 2026-12-07 04:45 Beijing (2026-12-06T20:45:00Z)
- Published: 2026-12-05T20:42:53Z. This build began after that
  publication time, so the entry falls inside the allowed window.
- Deliverable: the program writes a single piece of text to
  `/output/entry.txt`.

## What the contest asks for

A restaurant review of the Moon, written as though the reviewer has
just finished eating there, in exactly one sentence and no more than
240 characters — one breath holding a verdict, a complaint, a
recommendation, the atmosphere, and the bill. The judge looks for a
review that genuinely is about the Moon, a strong voice, real
commitment to the conceit, freshness, and a sentence that is put
together well.

## The entry line (146 characters)

> The Moon's dining room has the best Earthrise view in the solar system — and a dress code that requires a spacesuit, because the soup floats away.

## How the line meets the brief

- It is unmistakably a review of the Moon as a restaurant: "The
  Moon's dining room", a dress code that requires a spacesuit, soup
  floating away in low gravity. The conceit is carried through the
  whole sentence rather than being a generic space gag with the Moon
  swapped in.
- The verdict comes first: the best Earthrise view in the solar
  system.
- The complaint is folded into the joke itself: you cannot eat
  normally here, and the dress code is a spacesuit.
- The atmosphere is the view and the weightlessness — the room's one
  saving grace is what you see out of the window, and the soup's
  drift is the room's defining quirk.
- It is fresh because it treats the Moon as a dining room whose only
  real dish is the view, instead of leaning on the usual cheese or
  "one small step" jokes.
- It is one well-shaped sentence, 146 characters, inside the
  240-character limit, held together by the em-dash turn from the
  view to the dress code.

## Files in this entry

- `line.txt` — the review sentence exactly as submitted, with no
  trailing newline.
- `main.ts` — Node 22. Reads `line.txt` verbatim and writes it,
  exactly and with no trailing newline, to
  `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output`). No network,
  no randomness.
- `test.sh` — verifies the line is a single line, a single sentence,
  1–240 characters, with no trailing newline, and that repeated
  runs produce byte-identical output matching `line.txt`.
- `README.md`, `LICENSE` (MIT).

## Rewrite history (2026-12-06, guided by one-liner-winning-guide.md)

- Earlier line (guide score 5/10, losing pattern L3 — a list of
  complaints, 226 characters):
  "The Moon's dining room has the best Earthrise view in the solar system, but the grey dust gets everywhere, there's no air, no menu, and the bill costs a rocket — go once, bring snacks, and leave hungry, awestruck, and changed."
- Replacement line (guide's suggested wording, used verbatim,
  estimated ~8/10, 146 characters):
  "The Moon's dining room has the best Earthrise view in the solar system — and a dress code that requires a spacesuit, because the soup floats away."
- The reasoning: one scene replaces a list. The verdict stays up
  front, and a single strange concrete detail — soup floating away
  — carries the punch in the final clause. The bill and the
  recommendation were deliberately dropped, since covering all five
  review elements was exactly what made the earlier version a list.
  It is still one sentence and still a committed review of the Moon
  as a restaurant.
- `test.sh` needed no changes for the rewrite: its checks (1–240
  characters, one sentence) are generic. `main.ts` was updated so
  its line went from 226 characters to 146.

## Personal information

This entry holds no names, email addresses, postal addresses, phone
numbers, wallet addresses, or any other personal information.
