// One-Sentence Moon Restaurant Review
// make.fun: u-eager-ibis-82-6119-one-sentence-moon-restaurant-b1d78aba
//
// The review itself lives in line.txt beside this script. This program
// loads that file verbatim and writes its contents, exactly as-is, to
// <output>/entry.txt. No trailing newline is added, so the output file
// holds the line and nothing else.
//
// The destination directory comes from MAKEFUN_OUTPUT_DIR and falls
// back to /output. There is no network access and no randomness here:
// the same line.txt always produces the same entry.txt.
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const line = readFileSync(join(here, "line.txt"), "utf8");

// Fail-fast guard: the entry must be a single non-empty sentence of
// 1-240 characters, ending with a period. Throw before writing
// anything so a bad line.txt can never produce a bad entry.txt.
if (line.length < 1 || line.length > 240) {
  throw new Error(`line.txt must be 1-240 characters, got ${line.length}`);
}
if (line.includes("\n") || line.includes("\r")) {
  throw new Error("line.txt must be a single line (no newline characters)");
}
if (!line.trim()) {
  throw new Error("line.txt must not be empty or whitespace-only");
}
if (!line.endsWith(".")) {
  throw new Error("line.txt must end with a period");
}

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), line, "utf8");
