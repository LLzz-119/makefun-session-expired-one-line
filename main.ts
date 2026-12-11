// Entry for make.fun bounty "Your Session Has Expired: The One-Line Version That Hurts"
// https://make.fun/bounty/u-azazex-your-session-has-expired-the-one-line-6bbcc24e
//
// Written fresh in the submission build session, 2026-12-11.
// The grader runs this with Node 22 and sets MAKEFUN_OUTPUT_DIR=/output.
// It must write exactly one line of 1-199 characters to
// $MAKEFUN_OUTPUT_DIR/entry.txt. A sealed scorer checks that file.
import { mkdirSync, writeFileSync } from "node:fs";

const LINE =
  "Your session has expired — the website got tired of waiting for you to decide, so please log in again and pretend this never happened.";

// Keep the entry inside the bounty limit: one line, 1-199 characters.
if (LINE.length < 1 || LINE.length > 199 || LINE.includes("\n")) {
  throw new Error(`Entry line must be 1-199 characters, got ${LINE.length}`);
}

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(`${outDir}/entry.txt`, LINE, "utf8");
