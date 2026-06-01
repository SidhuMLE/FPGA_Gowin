---
allowed-tools: WebSearch, WebFetch, Read, Write
---

Research an FPGA / LiteX / Migen topic online and optionally save notes to the knowledge base.

## Usage
- `/search-topic <topic>` — research the topic and present findings
- `/search-topic <topic> --save` — research and save a summary to `knowledge/`

## Process
1. Web search using authoritative sources (LiteX docs, litex-boards source, Gowin datasheets, FPGA4Fun, nandland, etc.)
2. Fetch and summarize the most relevant pages
3. Present findings with citations
4. If `--save` flag used: write a concise summary to the appropriate `knowledge/<category>/` file
5. Always note the source URL in saved notes
