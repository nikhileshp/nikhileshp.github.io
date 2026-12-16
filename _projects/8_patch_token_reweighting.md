---
layout: page
published: false  # kept offline for now; set to true to show again
title: Language-Grounded Patch-Token Reweighting for Manipulation
description: Does reweighting frozen foundation-model patch tokens with a text-prompted mask improve compositional generalization of a diffusion policy?
img: assets/img/projects/patch.png
importance: 6
category: current research
---

*May 2026 - Present*

A study of whether reweighting frozen foundation-model patch tokens with a CLIPSeg-derived, text-prompted spatial mask improves combinatorial generalization of a language-conditioned diffusion policy, compared with applying the same mask at the pixel level, or with text-embedding conditioning alone and no spatial reweighting.

Both the foundation-model encoder and the CLIPSeg masker are frozen and run at train and test time, so the spatial signal is a frozen-module task prior rather than train-only side information.

**Protocol.** Two benchmarks: Robomimic Square (MuJoCo) for an encoder ablation that reproduces the Diffusion Policy Table 5 setting with DINOv2 added, and VIMA-Bench L1-L4 (PyBullet) for combinatorial held-out tuples. A four-arm ablation crosses encoders (frozen DINOv2, R3M, VC-1, scratch ResNet-18) with intervention conditions (no spatial reweighting, text-prompted mask at pixel level, text-prompted mask at patch-token level).
