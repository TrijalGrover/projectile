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

The components are given by:

$$
u_x = |\vec{u}|\cos\theta
\qquad
u_y = |\vec{u}|\sin\theta
$$

The projectile also follows a parabolic path due to gravitational acceleration. The horizontal component of its velocity remains constant, while the vertical component changes over time due to gravity. As a result, the direction of the projectile's velocity vector changes, resulting in a curved path.

<p align="center">
  <img src="images/diagram.png" alt="diagram">
</p>

> [!NOTE]
> In reality, air resistance is always present and has an influence on the motion of a projectile.

---

### Kinematic Equations

The motion of a projectile can be described using the kinematic equations, which relate displacement, velocity, acceleration and time.

For a constant acceleration $\vec{a}$, the final velocity $\vec{v}$ after some time $t$ is:

$$
\vec{v} = \vec{u} +  \vec{a}t
$$

Also, the displacement $\vec{s}$ after that time $t$ is:

$$
\vec{s} = \vec{u}t + \frac{1}{2}\vec{a}t^{2}
$$

---

### Collisions and Rebounds

The velocity of a body changes when it collides with a fixed surface, resulting in it rebounding off the surface after the collision. If we assume an ideal elastic collision, in which no energy is lost, the rebound velocity $\vec{v}_{rebound}$ can be calculated using the following formula:

$$
\vec{v}_{rebound} = \vec{v} - 2(\vec{v}\cdot \vec{n})\vec{n}
$$

where $\vec{v}$ is the velocity before impact and $\vec{n}$ is a unit vector representing the normal to the surface at the point of impact.

> [!NOTE]
> In the actual program, the rebound velocity is multiplied by a scalar of $0.85$ to simulate simplified restitution. <br>
> In reality, most collisions tend to be inelastic, in which some kinetic energy is converted into other forms of energy, such as heat, sound or deformation.

---

### Numerical Implementation

A projectile's motion can be simulated by using semi-implicit Euler integration, in which its velocity and position are updated each frame according to the elapsed time $\Delta t$.

Mathematically, this is expressed as:

$$
\vec{v}_{new} = \vec{v}_{old} + \vec{g} \Delta t
$$

$$
\vec{x}_{new} = \vec{x}_{old} + \vec{v}_{new} \Delta t
$$

In the program, this is expressed as:

```luau
v += gravity * dt
x += v * dt
```

## Demonstration

### General Projectile Motion


<p align="center">
  <img src="images/gif1.gif" alt="gif">
</p>

---

### Collisions and Rebounds

<p align="center">
  <img src="images/gif2.gif" alt="gif">
</p>

---

### Projectile Trajectories

<p align="center">
  <img src="images/gif3.gif" alt="gif">
</p>
