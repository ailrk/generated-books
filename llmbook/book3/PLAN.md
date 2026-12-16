# Book III plan: "Foundations for Research" (intro-PhD level, target ~350-400 pp)

Style: same tone as Books I/II. Intuition first, then derivations that earn their place; no needless jargon.
Each chapter: epigraph, sections, boxes (intuition/keyidea/history/derivation/worked/pitfall),
"Research frontier" subsection, summarybox, exercises (some harder), "Notes and references".
Labels: ch:<name>. Files: book3/chapters/NN-name.tex. Compile with: cd book3 && nix develop path:.. --command latexmk -pdf main.tex

Status legend: [ ] todo, [x] done

Part I Foundations
 [ ] 01-lm-problem        Language modelling as a learning problem (MLE, compression, arithmetic coding, BPB, exposure bias)
 [ ] 02-history           A research history of language modelling (lineage of ideas)
Part II Mathematical foundations
 [ ] 03-geometry          Linear algebra & high-dim geometry (SVD, norms, JL, concentration, superposition math)
 [ ] 04-info-stats        Information theory & statistical learning (divergences, MLE asymptotics, generalisation, double descent)
 [ ] 05-optimization      Optimisation (SGD theory, Adam derivation, preconditioning, Muon/Shampoo, schedules, critical batch size)
 [ ] 06-dynamics          Initialisation, signal propagation, NTK vs feature learning, muP
Part III Architecture
 [ ] 07-tokenization      Tokenisation theory (BPE, Unigram EM, byte-level, tokeniser-free)
 [ ] 08-attention         Attention in depth (kernel view, associative memory, gradients, sinks, FlashAttention online softmax)
 [ ] 09-transformer       Full Transformer spec (RoPE derivation, ALiBi, YaRN, norms, FLOP accounting)
 [ ] 10-efficient         MoE math, linear attention, SSMs (S4, Mamba), hybrids, MLA
 [ ] 11-theory            Expressivity & ICL theory (TC0, CoT expressivity, length generalisation, ICL as regression)
Part IV Training at scale
 [ ] 12-data              Data (MinHash, quality filtering, mixtures, synthetic data, model collapse)
 [ ] 13-systems           Distributed training (memory accounting, parallelisms, ZeRO, collectives, FP8, MFU)
 [ ] 14-scaling           Scaling laws in depth (fitting, Kaplan vs Chinchilla, data-constrained, inference-aware, theories)
 [ ] 15-stability         Training dynamics & stability (spikes, z-loss, QK-norm, grokking, memorisation)
Part V Post-training
 [ ] 16-sft-peft          SFT & PEFT (LoRA math, QLoRA, forgetting)
 [ ] 17-rl-foundations    RL for LLMs (MDP, policy gradient theorem, baselines, PPO, GAE, KL control)
 [ ] 18-preferences       Preference learning (BT, RLHF closed form, DPO derivation, variants, overoptimisation)
 [ ] 19-reasoning-rl      Reasoning via RL (RLVR, GRPO, PRMs, search, test-time scaling, distillation, faithfulness)
Part VI Inference
 [ ] 20-decoding          Decoding theory (typicality, beam pathologies, speculative decoding proof, watermarking)
 [ ] 21-inference-systems Roofline, batching, paged attention, quantisation theory (GPTQ/OBS, AWQ), KD
 [ ] 22-long-context      Long context & memory
Part VII Using LLMs
 [ ] 23-icl-retrieval     Prompting, ICL, dense retrieval (InfoNCE), RAG as latent variable, ANN
 [ ] 24-agents            Agents & tool use (POMDP view, Toolformer, planning, agent eval, METR horizons)
 [ ] 25-multimodal        ViT, CLIP, VLM designs, audio, diffusion/flow matching
 [ ] 26-evaluation        Evaluation science (IRT, contamination, stats, judges, BT/Elo)
Part VIII Understanding & safety
 [ ] 27-interpretability  Mechanistic interpretability (superposition toy model, SAEs, circuits, patching)
 [ ] 28-alignment         Alignment & safety research (misgeneralisation, oversight, weak-to-strong, control, robustness)
 [ ] 29-society           Societal & economic research frontier
 [ ] 30-open-problems     Open problems
Back: A1-notation, A2-answers, 99-bibliography

Labels (use exactly): 01 ch:lmproblem, 02 ch:history3, 03 ch:geometry, 04 ch:infostats, 05 ch:optim,
06 ch:dynamics, 07 ch:tokenization, 08 ch:attention3, 09 ch:transformer3, 10 ch:efficient, 11 ch:theory,
12 ch:data, 13 ch:systems, 14 ch:scaling3, 15 ch:stability, 16 ch:sft, 17 ch:rl, 18 ch:prefs,
19 ch:reasoningrl, 20 ch:decoding, 21 ch:infsys, 22 ch:longctx, 23 ch:icl, 24 ch:agents3,
25 ch:multimodal, 26 ch:eval3, 27 ch:interp, 28 ch:alignment, 29 ch:society3, 30 ch:open,
A1 app:notation, A2 app:answers3.
STATUS: COMPLETE (288 pp).
Added chapters (for length/breadth): 22b-factuality (ch:factuality), 24b-security (ch:security),
25b-embodied (ch:embodied), 27b-knowledge (ch:knowledge). Register in main.tex when written.
More added: 23b-multilingual (ch:multilingual), 24c-code-math (ch:codemath), 29b-methods (ch:methods).
Final additions: 11b-nonar (ch:nonar), 13b-hardware (ch:hardware3), 16b-continual (ch:continual), 19b-selfimprove (ch:selfimprove).
