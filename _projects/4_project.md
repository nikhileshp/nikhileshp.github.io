---
layout: page
title: Neurosymbolic Imitation Learning with Human Attention
description: End-to-end neurosymbolic framework treating expert gaze as privileged information for imitation learning.
img: assets/img/projects/gaze_il.png
importance: 11
category: earlier work and side projects
github: https://github.com/nikhileshp/Gaze-Based-Neurosymbolic-Imitation-Learner
---

*Sep 2025 - Feb 2026* — [[code](https://github.com/nikhileshp/Gaze-Based-Neurosymbolic-Imitation-Learner)]

An end-to-end neurosymbolic framework treating expert gaze as privileged information for imitation learning.

A neural perception module grounds raw Atari frames into probabilistic first-order atoms, and gaze-derived saliency scores reweight atom valuations to suppress task-irrelevant objects before a differentiable forward-chaining reasoner (NSFR) learns interpretable rule-weighted policies.

Unlike pixel-level regularization methods (e.g., GABRIL), gaze operates at the *symbolic grounding level*, filtering which relational atoms enter reasoning.

**Results:** Achieves 2.5× the score of the unmodulated baseline and 20× behavior cloning on Asterix, matching full-data performance with 10% of training data.

## References

1. N. Prabhakar et al. *Neurosymbolic Imitation Learning with Human Guidance: A Privileged Information Approach.* IJCLR 2026. [[arXiv](https://arxiv.org/abs/2605.07166)]
2. A. Banayeeanzade et al. *GABRIL: Gaze-Based Regularization for Mitigating Causal Confusion in Imitation Learning.* 2025. [[arXiv](https://arxiv.org/abs/2507.19647)]
3. R. Zhang et al. *Atari-HEAD: Atari Human Eye-Tracking and Demonstration Dataset.* 2019. [[arXiv](https://arxiv.org/abs/1903.06754)]
4. Q. Delfosse et al. *Interpretable and Explainable Logical Policies via Neurally Guided Symbolic Abstraction* (NUDGE). 2023. [[arXiv](https://arxiv.org/abs/2306.01439)]
