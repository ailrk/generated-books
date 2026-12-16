# Sand and Symbols — a four-book series on computing

Series layout follows ../llmbook, ../pl-book, ../distributed-system-book:
shared `preamble.tex`, `bookN/main.tex`, `bookN/chapters/NN-name.tex`, Nix flake, Makefile.
Build: `make nix` (or `nix build` → result/bookN.pdf).

Balance: theory (computability, complexity, algorithms, models) vs. the real machine
(transistors, chips, fabs, accelerators, industry). Always include history and how things changed.

Boxes: intuition (blue), keyidea (copper), history (green), industry (violet, "In the real world"),
pitfall, worked, derivation, frontier (Book III), summarybox. Exercises in Books II/III.

## Book I — First Encounters (~13k words)
00 preface · 01 what · 02 history · 03 computation · 04 algorithms · 05 information ·
06 logic-to-cpu · 07 memory · 08 chips · 09 software · 10 parallel · 11 frontiers · 12 industry · 13 trends · 99 reading

## Book II — The Working Picture (~30k words, exercises)
Part I  01 what2 · 02 history2
Part II Theory: 03 automata · 04 computability · 05 complexity · 06 algorithms2 · 07 information2
Part III Machine: 08 numbers · 09 logic · 10 cpu · 11 microarch · 12 memory2 · 13 devices · 14 fab · 15 design
Part IV Software: 16 os-compilers
Part V Landscape: 17 parallel2 · 18 gpus · 19 accelerators · 20 datacenter · 21 embedded · 22 quantum · 23 unconventional
Part VI World: 24 trends2
Appendix A1 tiny-cpu · A2 answers · A3 glossary · 99 reading

## Book III — Foundations for Research (~35k words, exercises, frontier boxes)
Part I   01 landscape · 02 history3
Part II  Computability & models: 03 recursion · 04 models · 05 circuits-cc
Part III Complexity: 06 classes · 07 randomness · 08 pcp · 09 lowerbounds · 10 finegrained
Part IV  Algorithms: 11 paradigms · 12 lp-approx · 13 parallel-algs · 14 crypto
Part V   Physics of computing: 15 thermo · 16 devices3 · 17 lithography · 18 vlsi-eda
Part VI  Architecture: 19 quant-arch · 20 memory-consistency · 21 dataflow · 22 verification
Part VII Beyond CMOS: 23 quantum3 · 24 neuromorphic-analog · 25 learning-computation
Part VIII 26 open-problems
Appendix A1 notation · A2 answers · 99 bibliography

## Book IV — The Industry (~16k words)
Part I   01 stack · 02 history-industry
Part II  03 supply-chain · 04 equipment · 05 foundry · 06 memory-industry
Part III 07 cpu-wars · 08 gpu-ai · 09 cloud · 10 devices-embedded
Part IV  11 geopolitics · 12 people · 13 environment · 14 economics · 15 outlook
99 sources

Status (2026-12-16): all four books drafted and building cleanly.
Book I ~19k words/92 pp; Book II ~37k/182 pp; Book III ~36k/195 pp; Book IV ~17k/84 pp.

Label prefixes: Book I ch:X, Book II ch:X2 suffix where clashes don't matter (separate docs), Book III ch:X3.
