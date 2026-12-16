---
layout: page
title: Automated Predicate Discovery for Relational RL
description: Discovering relational symbolic abstractions from RL experience without hand-written domain knowledge.
img: assets/img/projects/predicate_discovery.png
importance: 7
category: current research
---

*Apr 2026 - Present*

A framework for automatically discovering relational symbolic abstractions from RL experience, without hand-written domain knowledge or expert demonstrations. Addresses the core bottleneck of RePReL (AAMAS 2025): hand-coded D-FOCI predicates.

Reward-adjacent trajectory segmentation identifies subtask boundaries, clusters breakpoint contexts across episodes to learn a predicate vocabulary (including role-relative predicates like `at_pickup_loc`), and derives per-operator state abstractions that enable zero-shot generalization to novel object counts.

Initial validation on relational Taxi recovers the full operator hierarchy and predicate set from reward signal alone.

## References

1. H. Kokel et al. *RePReL: Integrating Relational Planning and Reinforcement Learning for Effective Abstraction.* ICAPS 2021. [[paper](https://ojs.aaai.org/index.php/ICAPS/article/view/16001)]
2. N. Prabhakar et al. *Combining Planning and Reinforcement Learning for Solving Relational Multiagent Domains.* AAMAS 2025. [[arXiv](https://arxiv.org/abs/2502.19297)]
3. T. Silver et al. *Predicate Invention for Bilevel Planning.* 2022. [[arXiv](https://arxiv.org/abs/2203.09634)]
