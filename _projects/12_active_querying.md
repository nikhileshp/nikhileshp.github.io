---
layout: page
title: Active Querying for Learning Action Models from Few Demonstrations
description: Learning symbolic action models when demonstrations are scarce but an expert can be asked questions.
img: assets/img/projects/active.png
importance: 3
category: current research
---

*Sep 2026 - Present*

Agents solving tasks in new environments need both a vocabulary of symbols and an action model giving the preconditions and effects of every action. Recent work on predicate invention has moved from hand-written grammars to foundation models for proposing and grounding symbols, but action models are still learned from data (offline demonstrations, environment interaction, simulators, plan traces) on the assumption that more data is cheap to collect.

This project drops that assumption. It targets a knowledge-rich, data-sparse regime: an expert who knows the environment can be asked about it, but demonstrations are scarce and the environment cannot be reset to an arbitrary state to run an informative experiment. Information is plentiful in principle and expensive in practice, so the agent's problem is deciding what to ask.

## References

1. P. Verma, S. R. Marpally, S. Srivastava. *Asking the Right Questions: Learning Interpretable Action Models Through Query Answering.* AAAI 2021. [[paper](https://ojs.aaai.org/index.php/AAAI/article/view/17428)] [[arXiv](https://arxiv.org/abs/1912.12613)]
2. P. Verma, S. R. Marpally, S. Srivastava. *Discovering User-Interpretable Capabilities of Black-Box Planning Agents.* 2021. [[arXiv](https://arxiv.org/abs/2107.13668)]
3. T. Silver et al. *Predicate Invention for Bilevel Planning.* 2022. [[arXiv](https://arxiv.org/abs/2203.09634)]
