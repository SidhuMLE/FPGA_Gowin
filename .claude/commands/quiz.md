---
allowed-tools: Read, Write, WebSearch, WebFetch, Glob
---

Generate quiz questions on FPGA / LiteX topics from the student's own knowledge base.

## Usage
- `/quiz` — quiz on a random topic from knowledge base
- `/quiz list` — show available topics
- `/quiz <topic>` — quiz specifically on that topic (e.g. `/quiz migen`, `/quiz clock-domains`)

## Process
1. Read relevant files from `knowledge/<topic>/` first
2. Generate 3–5 questions based on the student's own notes (not generic)
3. Wait for their answer before revealing the correct answer
4. Compare their response against the source material
5. Identify gaps and reference the correct info from their notes
6. Update `sessions/YYYY-MM-DD/session-notes.md` with results
7. Update `progress/learning-tracker.md` with any new gaps or mastered topics
