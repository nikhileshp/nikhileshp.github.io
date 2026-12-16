---
layout: page
title: "Relational World Models: Lifting Programmatic Experts Across Games"
description: Replacing per-game, type-indexed world-model programs with lifted rules over functional roles that transfer across Atari games.
img: assets/img/projects/role_world.png
importance: 2
category: current research
---

*Sep 2026 - Present* · with Sriraam Natarajan

Programmatic world models synthesised by LLMs are strikingly data-efficient: PoE-World learns a usable model of Montezuma's Revenge from a single sub-minute demonstration. But the knowledge those models acquire is stored per object type, per game. Every one of the 450 expert programs in the released Montezuma model is tied to a literal type string such as `skull` or `ladder`, so each new game restarts synthesis from scratch.

**Role-World** replaces type-indexed expert programs with lifted rules over *functional roles* (hazard, climbable, support) whose weights are tied across groundings and across games. Roles are defined operationally by their dynamics signature rather than by appearance; they are proposed by an LLM and verified against interaction data.

A preliminary analysis of the released PoE-World model shows its 450 grounded experts collapse to 57 role-level structural signatures, an 8x compression within a single game, which upper-bounds what lifting can recover. Because a lifted rule body names exactly the literals that influence its head, the learned library also yields the influence structure that hierarchical relational planners such as RePReL currently need a human to write.

## References

1. W. T. Piriyakulkij et al. *PoE-World: Compositional World Modeling with Products of Programmatic Experts.* 2025. [[arXiv](https://arxiv.org/abs/2505.10819)]
2. H. Tang, D. Key, K. Ellis. *WorldCoder, a Model-Based LLM Agent: Building World Models by Writing Code and Interacting with the Environment.* 2024. [[arXiv](https://arxiv.org/abs/2402.12275)]
3. T. Silver et al. *Predicate Invention for Bilevel Planning.* 2022. [[arXiv](https://arxiv.org/abs/2203.09634)]
