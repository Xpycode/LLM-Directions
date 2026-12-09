# My Tech Glossary

**Personal learning log - terms I've asked about and understood.**

---

## MVP (Minimum Viable Product)
*Asked: 2026-01-10 during project interview*

The smallest version of your product that delivers core value to users. Not a prototype or demo - it's a real, usable product, just stripped to essentials. Ship this first, then add features based on real feedback.

**Why it matters:** Prevents building features nobody wants. Get something working in users' hands fast.

---

## Scrolling, Selection, and Modifier Keys
*Asked: 2026-10-12 during Penumbra keyboard acceptance*

Scrolling changes which part of a list is visible. Selection identifies the row an action will operate on. In the tested Penumbra lists, Home/End scroll to the beginning/end without changing selection; Up/Down moves selection. This behavior is context-dependent, not a universal promise for every control.

A modifier key changes another input’s meaning: Shift, Control, Option and Command are examples.
Home/End and Page Up/Page Down are navigation keys, not modifiers.

**Why it matters:** A list moving does not mean another clip was selected or loaded.

---

## Model Parameters
*Asked: 2026-12-09 during local LLM setup (LocalLLMs project)*

A parameter is one number inside a neural network — think of a giant mixing board where each knob's position is one parameter. Training nudges every knob a tiny bit each time the model guesses the next word wrong; after trillions of guesses, the knob positions themselves hold everything the model knows (grammar, facts, code patterns). "35B parameters" = 35 billion of those knobs. More knobs ≈ more capacity, roughly like more synapses in a brain.

**Why it matters:** Parameter count is the main proxy for a model's capability — and for the RAM it needs. "B" sizes in model names are this.

---

## MoE / A3B (Mixture-of-Experts)
*Asked: 2026-12-09 during local LLM setup*

A Mixture-of-Experts model stores many "expert" sub-networks but consults only a few per token. "35B-A3B" means 35B total knobs, but only ~3B are active for any single word generated — like a hospital with 200 specialists where each patient only sees 3. That's why Qwen4-35B-A3B runs at 20–40 tok/s on an M1 Max instead of crawling.

**Why it matters:** The "A" number, not the total, decides speed. MoE models give near-big-model quality at small-model speed.

---

## Quantization (quants: Q4_K_M, Q8_0, BF16…)
*Asked: 2026-12-09 during local LLM setup*

Quantization writes each knob's position with fewer digits — rounding full-precision numbers down to ~4 bits each. The file gets smaller (≈ params × bits ÷ 8) and faster to load, at a small quality cost. The number = bits per weight (Q4, Q5, Q8…); the letter = method (K = smarter per-block allocation, IQ = importance-matrix for very low bits); the suffix (_S/_M/_L) = how much of the model gets better treatment. Ladder: Q8 ≈ lossless → Q6/Q5 very close → Q4_K_M the sweet spot → Q3 noticeable → Q2 last resort. "BF16"/"F16" = no quantization at all. "QAT" = the model was trained knowing it would be compressed, so it degrades less.

**Why it matters:** Choosing the quant is the main decision when running local models — it trades quality against RAM and download size. GGUF is the file format that packs weights + tokenizer into one file.

---

<!--
Template for new entries:

## TERM
*Asked: YYYY-MM-DD during [context]*

[Explanation in plain language]

**Why it matters:** [Why you'd care about this]

---
-->
