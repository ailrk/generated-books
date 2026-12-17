# The Shape of Space — a four-book series on linear algebra

Layout as in ../pl-book: shared `preamble.tex`, `bookN/main.tex`, `bookN/chapters/NN-name.tex`.
Build: `make nix` here, or `nix build ..#linalg-book`.
Boxes: intuition, keyidea, history, industry ("In the real world"), pitfall, worked, derivation,
frontier (Book III), summarybox. Exercises in Books II/III. Labels: ch:X (I), ch:X2 (II), ch:X3 (III).

## Book I — First Encounters (~14k words)
00 preface · 01 what · 02 history · 03 vectors · 04 matrices · 05 systems · 06 spaces · 07 determinants ·
08 eigen · 09 orthogonality · 10 svd · 11 computing · 12 everywhere · 13 frontiers · 99 reading

## Book II — The Working Picture (~30k, exercises)
I 01 what · 02 history | II Spaces & maps: 03 spaces · 04 maps · 05 elimination · 06 determinants · 07 inner
III Spectral: 08 eigen · 09 symmetric · 10 svd · 11 jordan · 12 functions
IV Computation: 13 floating · 14 direct · 15 eigalg · 16 iterative · 17 sparse-hw
V Applications: 18 graphs · 19 data · 20 geometry · 21 fourier-quantum | VI 22 trends
App A1 notation · A2 answers · A3 glossary · 99 reading

## Book III — Foundations for Research (~35k, exercises, frontier boxes)
I 01 landscape · 02 history | II Algebra & analysis: 03 multilinear · 04 modules · 05 perturbation · 06 positivity
III Numerical SOTA: 07 stability · 08 eigensolvers · 09 krylov · 10 randomized · 11 fast-matmul · 12 laplacian · 13 structured
IV Random & high-dim: 14 rmt · 15 concentration · 16 sparse-recovery · 17 interlacing
V Tensors & complexity: 18 tensors · 19 gct · 20 quantum
VI Learning & machines: 21 la-ml · 22 communication | VII 23 open-problems
App A1 notation · A2 answers · 99 bibliography

## Book IV — Linear Algebra in the World (~15k)
01 invisible · 02 history · 03 software · 04 hardware · 05 search · 06 ml · 07 engineering · 08 graphics ·
09 science · 10 finance · 11 people · 12 outlook · 99 sources

Status (2026-12-17): all four books drafted and building cleanly.
