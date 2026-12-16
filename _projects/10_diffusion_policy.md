---
layout: page
published: false  # kept offline for now; set to true to show again
title: Diffusion Policy for Continuous Control
description: Reproduction of Diffusion Policy (Chi et al., RSS 2023) on PushT and MuJoCo HalfCheetah.
img: assets/img/projects/diffusion.png
importance: 12
category: fun
---

*2025*

Reproduced Diffusion Policy (Chi et al., RSS 2023) on PushT and MuJoCo HalfCheetah. Trained DDPM-based visuomotor policies end-to-end in PyTorch, matching reported PushT success rates and producing stable continuous-action rollouts on HalfCheetah.

A hands-on study of denoising-based action generation, receding-horizon control, and the trade-off between sample count, denoising steps, and rollout latency. Reference implementation: [real-stanford/diffusion_policy](https://github.com/real-stanford/diffusion_policy).
