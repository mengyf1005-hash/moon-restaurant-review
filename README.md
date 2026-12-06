# Moon Restaurant Review — One Sentence

[![make.fun · u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba](https://make.fun/badge/u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba.svg)](https://make.fun/bounty/u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba?utm_source=github&utm_medium=readme&utm_campaign=u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba)
[![rank](https://make.fun/badge/u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba/mengyf1005-hash/moon-restaurant-review/rank.svg)](https://make.fun/bounty/u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba)
[![reward](https://make.fun/badge/u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba/mengyf1005-hash/moon-restaurant-review/reward.svg)](https://make.fun/bounty/u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba?utm_source=github&utm_medium=readme&utm_campaign=u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba)


An entry for the make.fun contest
`u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba`.

## The review

> The Moon's dining room has the best Earthrise view in the solar system — and a dress code that requires a spacesuit, because the soup floats away.

The line runs to 146 characters, comfortably inside the contest's
240-character ceiling, and it is a single sentence.

## Why it reads the way it does

The first draft tried to squeeze every part of a review — verdict,
grumbles, price, tip, mood — into one sentence, and it came out
sounding like a checklist (the winning guide rated that approach
5/10, calling it the list pattern, L3). The rewrite keeps one
picture instead: a dining room, the finest Earthrise view anywhere,
and a dress code that demands a spacesuit because the soup drifts
off the spoon. The verdict arrives immediately, and the floating
soup delivers the joke in the last clause. The bill and the
recommendation were left out on purpose — trying to cover all five
review ingredients was precisely what turned the earlier version
into a list.

## What the program does

`main.ts` (plain TypeScript, run directly under Node 22) takes the
sentence from `line.txt` and copies it, character for character and
without adding a newline at the end, into `<output>/entry.txt`.
The output folder is `/output` unless the harness points elsewhere
with `$MAKEFUN_OUTPUT_DIR`. The sentence is a fixed constant and
nothing is fetched or randomised, so running the program twice
gives two files that are identical byte for byte.

## Running it

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Checking it

```sh
./test.sh
```

## License

MIT — see `LICENSE`.
