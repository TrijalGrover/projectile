# Projectile Motion Simulation

A Luau program that simulates projectile motion.

## Overview

This project simulates projectile motion in Luau using kinematics and vector mathematics. It includes gravity, rebounds from collisions and a simplified model of restitution.

## Features

- Projectile motion simulation using kinematics and vector mathematics
- Gravity
- Collision detection using raycasting
- Rebounds with a simplified restitution model
- Projectile creation, tracking and removal

## Theory

### Projectile Motion

Projectile motion is the curved path that an object follows when gravity is the only force acting upon it, assuming air resistance is negligible.

$$
\begin{tikzpicture}
\draw[xscale=0.6, yscale=0.6] (0.202,0.333) .. controls (0.3,0.3) and (0.376,0.152) .. (0.4,0);
  \draw[blue!86!black, thick] (0,0) .. controls (1.6,2.47) and (2.5,2.47) .. (4.5,0);
\draw[thick, red!80!black, arrows=-Latex] (0,0) -- (0.9,1.5);

\draw[->] (0,-0.5) -- (0,3.82);
  
  
  \draw[->] (-0.5,0) -- (5.37,0);

  
  \node[xscale=0.6, yscale=0.6] at (0,4) {y};
  \node[xscale=0.6, yscale=0.6] at (5.5,0) {x};
  \node[text=red!80!black] at (0.5,1.525) {$\vec{u}$};
  \draw[thick, orange!90, arrows=-Latex] (2.784,1.655) -- (4.1,1);
  \draw[thick,orange!90, arrows=-Latex] (2.794,1.646) -- (2.794,0.879);
  \node[text=,orange!90] at (4.21,1.3) {$\vec{v}$};
  \node[text=,orange!90] at (3,0.84) {$\vec{g}$};
  \draw[-, line width=0.6pt, loosely dashed, black] (2.116,1.865) -- (2.106,0);
  \node[xscale=0.7, yscale=0.7] at (1.73,1) {$h_{max}$};
  \node[xscale=0.7, yscale=0.7] at (2.27,-0.5) {$x_{max}$};
  \draw[arrows=Latex-Latex] (0,-0.2) -- (4.5,-0.2);

  \node[xscale=0.6, yscale=0.6] at (0.3,0.227) {$\theta};
\end{tikzpicture}
$$
