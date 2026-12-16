---
layout: page
title: LLM-Guided Refinement of Relational Abstractions
description: Refining an initial theory of what each operator's state depends on, from a PDDL model or an LLM, using logged transition data.
img: assets/img/projects/llm_abs.png
importance: 1
category: current research
---

*2026 - Present* · with Sriraam Natarajan et al.

Relational planners and RL methods such as RePReL need, for every operator, the part of the state that the operator depends on. This project starts from an initial theory of those dependencies, taken from a PDDL model or proposed by an LLM, and refines it with logged transition data until it recovers the abstraction, for use in both planning and RL.

## References

1. H. Kokel et al. *RePReL: Integrating Relational Planning and Reinforcement Learning for Effective Abstraction.* ICAPS 2021. [[paper](https://ojs.aaai.org/index.php/ICAPS/article/view/16001)]
2. L. Guan et al. *Leveraging Pre-trained Large Language Models to Construct and Utilize World Models for Model-based Task Planning.* 2023. [[arXiv](https://arxiv.org/abs/2305.14909)]
3. B. Liu et al. *LLM+P: Empowering Large Language Models with Optimal Planning Proficiency.* 2023. [[arXiv](https://arxiv.org/abs/2304.11477)]
