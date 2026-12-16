---
layout: page
title: Neurosymbolic Bi-level Planning for Multi-UAV Wildfire Response
description: Partially observable multi-agent testbed and bi-level planner for a heterogeneous UAV + helicopter wildfire-response team.
img: assets/img/projects/wildfire.png
importance: 5
category: current research
---

*Mar 2026 - Present*

A partially observable multi-agent testbed and planning approach for a heterogeneous wildfire-response team (several autonomous UAVs plus one manned helicopter) acting under stochastic fire spread and noisy en-route sensing.

**Simulation.** Two interchangeable fire-spread dynamics sit behind a single interface to expose a model-fidelity axis: a physics-based Rothermel rate-of-spread model with elliptical wind asymmetry and autocorrelated wind, and a cellular-automaton model calibrated to match it within 16% on mean burned fraction at horizon across calm, moderate, and extreme wind regimes over 30 seeds.

**Team and actions.** The team uses a published heterogeneous action vocabulary (five UAV move-and-observe primitives; five helicopter suppression-drop footprints placed over a target cell), with separation penalties that weight helicopter clearance above inter-UAV spacing. A factored Bayesian belief tracker maintains per-cell distributions over hidden fire state from intermittent observations.

**Planner (in progress).** An upper level models a natural-language mission specification as an inspectable symbolic representation and plans over the belief state rather than ground truth. It drives an exchangeable lower-level per-drone skill layer with belief-conditioned, event-triggered replanning gated by an information-sufficiency check.

## References

1. R. C. Rothermel. *A Mathematical Model for Predicting Fire Spread in Wildland Fuels.* USDA Forest Service Research Paper INT-115, 1972. [[paper](https://research.fs.usda.gov/treesearch/32533)]
2. K. D. Julian, M. J. Kochenderfer. *Distributed Wildfire Surveillance with Autonomous Aircraft using Deep Reinforcement Learning.* 2018. [[arXiv](https://arxiv.org/abs/1810.04244)]
3. T. Silver et al. *Predicate Invention for Bilevel Planning.* 2022. [[arXiv](https://arxiv.org/abs/2203.09634)]
