# Agreeing at a Distance — A Reader's Guide to Distributed Systems

Four LaTeX books, in the same style and format as the companion LLM series in `../llmbook`
(shared `preamble.tex`: Intuition / Key idea / History boxes, plus Worked example,
Common misunderstanding, theorem environments and exercises in Books II–III).

| Book | Title | Level | Pages |
|------|-------|-------|-------|
| I   | First Encounters          | whole landscape, intuition first, few formulas | ~80  |
| II  | The Working Picture       | mechanisms traced by hand, worked examples, exercises + answers, glossary, a tiny Raft in Python (Appendix A) | ~205 |
| III | Foundations for Research  | formal models, FLP and lower bounds, Paxos family, BFT, consistency theory, CRDTs, serializability, verification, open problems | ~140 |
| IV  | The Industry              | cloud market, data centres & energy, cables, hardware, hyperscalers, China/EU, open source, cloud economics, capex boom, labour, outages as societal risk, sovereignty, regulation | ~85 |

Books I–III cover the same ground at increasing depth; Book IV covers the social,
industrial and economic situation. Figures in Book IV are as reported in December 2026;
sources are listed in its final chapter.

## Build

```sh
make            # uses latexmk if present, otherwise pdflatex x3
make nix        # inside the pinned Nix environment (flake.nix)
make book2      # a single book
make clean
```

PDFs end up in `bookN/main.pdf`.

The Raft code in Book II Appendix A is tested: extract the listings and run
`python3 raft.py` (200 randomized fault-injection runs check Election Safety and
State Machine Safety).
