---
layout: page
title: Gaze as Privileged Information for Task Structure
description: Using expert gaze to segment demonstrations into options and lift them into a hierarchical neurosymbolic policy.
importance: 2
category: research
---

*Sep 2026 - Present*

A follow-up to our [neurosymbolic imitation learning with human attention](/projects/4_project/) work. That work used gaze only as a spatial attention prior over ground atoms. But gaze also carries temporal and intentional information: *when* a demonstrator switches subgoal and *which* object the next subgoal concerns.

This project uses gaze as privileged information about task structure: to segment demonstrations into subtasks, to bind the object arguments of the resulting options, and to select the relational predicates each option depends on. Segments are lifted to relational operators via effect-based clustering and predicate selection, giving a hierarchical neurosymbolic policy that is trained with gaze and deployed without it. Planned evaluation on Atari (Atari-HEAD, GABRIL) and CARLA (Bench2Drive with gaze).
