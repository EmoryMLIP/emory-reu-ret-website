---
title: "Impact of Network Topology on Dynamics"
date: 2026-12-21
draft: false
featured: false
weight: 30
summary: "Students will study how the structure and size of a network influence synchronization among coupled oscillators."
tags: ["Summer 2027"]
---

**Mentor:** Dr. Montie Avery

## Overview

Spontaneous synchronization occurs in systems ranging from flashing fireflies and firing neurons to arrays of Josephson junctions. This project will study how the connections between oscillators influence their collective behavior.

In the Kuramoto model with identical oscillators, a network is globally synchronizing if almost every initial configuration converges to a state in which all phases agree. If each oscillator is connected to at least 75% of the others, synchronization is guaranteed. This bound was conjectured to be sharp. [Recent AI-assisted work](https://arxiv.org/abs/2612.25900) gives a sharp threshold of approximately 69.29%. One [construction](https://arxiv.org/abs/2610.21271) approaching this threshold from below uses more than $9\times 10^{84}$ nodes.

## Research Directions

Students will investigate the structure of highly connected networks that fail to synchronize and the dependence of the critical connectivity on network size. They will also study how often randomly chosen initial configurations lead to nonsynchronous states and whether these states persist when the natural frequencies of the oscillators are perturbed.

## Approach

The project combines dynamical systems, graph theory, and numerical computation. Students will use nonlinear optimization to identify promising networks and numerical continuation to study how their equilibria and stability change with the parameters. Where appropriate, they will use interval arithmetic to establish the existence and stability of nonsynchronous states.

Students will experiment with AI agents to develop conjectures, explore examples, and suggest proof strategies. They will independently check the mathematical arguments and computational results.
