# Projectile Motion Simulation

A Luau program that simulates projectile motion.

## Overview

This project simulates projectile motion in Luau using kinematics and vector mathematics. It includes gravity, rebounds from collisions and a simplified model of restitution.

This project was developed using the Roblox API, which provides a 3D rendering engine for viewing the simulation.

## Features

- Projectile motion simulation using kinematics and vector mathematics
- Gravity
- Collision detection using raycasting
- Rebounds with a simplified restitution model
- Projectile creation, tracking and removal

## Theory

### Projectile Motion

Projectile motion is the curved path that an object follows when gravity is the only force acting upon it, assuming air resistance is negligible.

A projectile's initial velocity vector $\vec{u}$ can be resolved into its rectangular components along the horizontal and vertical axes. The magnitudes of these components are $u_{x}$ and $u_{y}$, respectively.

Where:

$$
u_x = |\vec{u}|\cos\theta
\qquad
u_y = |\vec{u}|\sin\theta
$$

The projectile also follows a parabolic path due to gravitational acceleration. The horizontal component of its velocity remains constant, while the vertical component changes over time due to gravity. As a result, the direction of the projectile's velocity vector changes, resulting in a curved path.

This can be proved using the kinematic equations; using $\boxed{s = ut + frac{1}{2}at^{2}}$ on both the horizontal and vertical axes, we can get the following expressions:

$$
x = (u\cos\theta)t 
\qquad
y = (u\sin\theta)t - \frac{1}{2}gt^{2}
$$

In the second expression, the acceleration is taken to be $-g$ since it retards the vertical velocity $u\sin\theta$. Rearranging, the first equation, we get

$$
t = frac{x}{u\cos\theta}
$$

<p align="center">
  <img src="images/diagram.png" alt="diagram">
</p>

---

### Kinematic Equations

The motion of a projectile can be described using the kinematic equations, which relate displacement, velocity, acceleration and time.

For a constant acceleration $\vec{a}$, the final velocity $\vec{v}$ after some time $t$ is:

$$
\vec{v} = \vec{u} +  \vec{a}t
$$

Also, the displacement $\vec{s}$ after that time $t$ is:

$$
\vec{s} = \vec{u}t +  \frac{1}{2}\vec{a}t^{2}
$$
