---
type: problem
subject: Engineering Mechanics
unit: 5
id: prob-41
title: "Problem 41: Satellite Solar Panel (Composition of Rotations)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem 41: Satellite Solar Panel (Composition of Rotations)"
heading_solution: "Problem 41: Satellite Solar Panel (Composition of Rotations)"
tags: [engineering-mechanics, problem, topic-5]
---
# Problem 41: Satellite Solar Panel (Composition of Rotations)

## Statement

The angle $\theta$ describing the rotation of the solar panels of a reconnaissance satellite about the body-fixed axis $x$ is an arbitrary function of time. The satellite spins about the $z$ axis at the constant angular rate $\omega$. Derive expressions for the absolute velocity and acceleration of point $B$ in the figure relative to an inertial reference frame centered in $A$.

(Taken from Ginsberg, "Engineering Dynamics", Cambridge University Press, 2008.)

![[attachments/EM/T5-P41-figure.png]]
*Figure: Satellite body spinning about z with a solar panel rotated by the angle θ about the body-fixed x axis, points A and B, dimensions H and W Source: Problems.pdf, p. 29.*

---


## Solution

### Reference Frames, Bases and Coordinates

A satellite spins about its $z$ axis at the constant rate $\omega$; its solar panel turns about the body-fixed $x$ axis through the angle $\theta$, an arbitrary function of time. The statement asks for the absolute velocity and acceleration of the corner $B$ of the panel with respect to an inertial frame centred at $A$ (Problems.pdf, p. 29). There are no forces: the problem is kinematics only, solved with the composition of motions of Notes.pdf, Sec. 3.2, and checked by a second route with the composition of angular velocities.

| Item | Definition |
| :--- | :--- |
| Fixed (inertial) frame | $S_0 = \{A;\ \mathcal B_0\}$, $\mathcal B_0 = \{\mathbf i_0, \mathbf j_0, \mathbf k_0\}$, centred at the satellite centre $A$, $\mathbf k_0$ along the spin axis |
| Body frame | $S_1 = \{A;\ \mathcal B_1\}$, the axes $x$, $y$, $z$ of the figure; $\mathbf k_1 = \mathbf k_0$; turns by $\omega t$ about $\mathbf k_0$, from $\mathbf i_0$ towards $\mathbf j_0$; coincides with $S_0$ at $t = 0$ |
| Panel frame | $S_2 = \{C;\ \mathcal B_2\}$, attached to the panel; $C$ is the point of the hinge axis at the abscissa of $B$; $\mathbf i_2 = \mathbf i_1$ (hinge), $\mathbf j_2$ from $C$ towards $B$ |
| Points | $A$ centre of the satellite; $C$ on the $x$ axis at the distance $H$ from $A$; $B$ the corner of the panel; $B'$ the projection of $B$ on the plane $xy$ |
| Data | $H$ [m] (distance from $A$ to $C$ along $x$), $W$ [m] (distance from $B$ to the hinge axis), $\omega$ [rad s$^{-1}$], $\theta(t)$ [rad] with its derivatives |
| Unknowns | $\mathbf v_0^B$, $\mathbf a_0^B$ |
| Hypotheses | $S_0$ inertial with $A$ fixed in it; rigid body and panel; $\omega$ constant; $\theta(t)$ known |
| Readings | (1) Read from the figure: $\theta$ is the angle of the panel about $+x$, measured from the body axis $y$, so for zero $\theta$ the segment $CB$ points along $+y$. If $\theta$ were measured from the body axis $z$ instead, the position of $B$ would be the one below with $\theta$ replaced by $\theta + \pi/2$, and so would every result. (2) $H$ is read as measured along $x$ from $A$ to the abscissa of $B$, and $W$ as the distance of $B$ from the $x$ axis |

### Change of Basis and Position Vector

![[attachments/EM-SOL/p41-spin-view.svg]]

> [!derivation] First rotation: the body frame turns by omega t about k0
> **Law:** elementary rotation about the third axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.14; Notes.pdf, Eq. 1.15; Notes.pdf, Eq. 1.20; [Lecture 5, Slide 16]
>
> View from $+z$, along $\mathbf k_0$, which points out of the paper (⊙). With $\mathbf i_0$ to the right, $\mathbf j_0$, the cross product of $\mathbf k_0$ and $\mathbf i_0$, points up the page; a positive spin turns the body counterclockwise in this view. $\mathbf i_1$ is $\mathbf i_0$ turned by $\omega t$: hypotenuse 1, adjacent leg $\cos\omega t$ along $\mathbf i_0$, opposite leg $\sin\omega t$ along plus $\mathbf j_0$. $\mathbf j_1$ is $\mathbf j_0$ turned by the same angle; the counterclockwise turn carries its tip to the left, so its opposite leg $\sin\omega t$ lies along minus $\mathbf i_0$ (the minus sign).
>
> $$\begin{aligned}
> \mathbf i_1 &= \cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0, \quad \mathbf j_1 = -\sin\omega t\,\mathbf i_0 + \cos\omega t\,\mathbf j_0, \quad \mathbf k_1 = \mathbf k_0 \quad &\text{(the two right triangles; axis)} \\
> \det[{}_0R_1] &= (+1)\cdot 1\cdot\left(\cos\omega t\cos\omega t - \left(-\sin\omega t\right)\sin\omega t\right) = 1 \quad &\text{(expansion along the third row, cofactor sign $(-1)^{3+3}$)} \\
> \left([{}_0R_1][{}_0R_1]^T\right)_{11} &= \cos^2\omega t + \sin^2\omega t = 1, \quad \left([{}_0R_1][{}_0R_1]^T\right)_{12} = -\cos\omega t\sin\omega t + \sin\omega t\cos\omega t = 0 \quad &\text{(rows times rows)}
> \end{aligned}$$
>
> $$\boxed{[{}_0R_1] = \begin{pmatrix} \cos\omega t & -\sin\omega t & 0 \cr \sin\omega t & \cos\omega t & 0 \cr 0 & 0 & 1 \end{pmatrix}, \quad \det[{}_0R_1] = 1, \quad [{}_0R_1][{}_0R_1]^T = I}$$
>
> **Units:** $[\omega t] = [1]$
> **Meaning:** the body axes in terms of the inertial ones; they coincide at the start.

![[attachments/EM-SOL/p41-hinge-view.svg]]

> [!derivation] Second rotation: the panel turns by theta about the hinge i1
> **Law:** elementary rotation about the first axis; change of basis matrix and its checks
> **Source:** Notes.pdf, Eq. 1.13; Notes.pdf, Eq. 1.16; Notes.pdf, Eq. 1.18
>
> View along the hinge, with $\mathbf i_1$ out of the paper (⊙). With $\mathbf j_1$ to the right, $\mathbf k_1$, the cross product of $\mathbf i_1$ and $\mathbf j_1$, points up the page. $\theta$ is measured about $+\mathbf i_1$, counterclockwise in this view, from $\mathbf j_1$. $\mathbf j_2$ is $\mathbf j_1$ turned by $\theta$: hypotenuse 1, adjacent leg $\cos\theta$ along $\mathbf j_1$, opposite leg $\sin\theta$ along plus $\mathbf k_1$. $\mathbf k_2$ is $\mathbf k_1$ turned by the same angle; the counterclockwise turn carries its tip to the left, so its opposite leg $\sin\theta$ lies along minus $\mathbf j_1$ (the minus sign). The determinant is expanded along the first row.
>
> $$\begin{aligned}
> \mathbf i_2 &= \mathbf i_1, \quad \mathbf j_2 = \cos\theta\,\mathbf j_1 + \sin\theta\,\mathbf k_1, \quad \mathbf k_2 = -\sin\theta\,\mathbf j_1 + \cos\theta\,\mathbf k_1 \quad &\text{(axis; the two right triangles)} \\
> \det[{}_1R_2] &= (+1)\cdot 1\cdot\left(\cos\theta\cos\theta - \left(-\sin\theta\right)\sin\theta\right) = 1 \quad &\text{(expansion along the first row, cofactor sign $(-1)^{1+1}$)} \\
> \left([{}_1R_2][{}_1R_2]^T\right)_{22} &= \cos^2\theta + \sin^2\theta = 1, \quad \left([{}_1R_2][{}_1R_2]^T\right)_{23} = \cos\theta\sin\theta - \sin\theta\cos\theta = 0 \quad &\text{(rows times rows)} \\
> \det[{}_0R_2] &= \det[{}_0R_1]\,\det[{}_1R_2] = 1\cdot 1 = 1 \quad &\text{(product of the two rotations, Eq. 1.16)}
> \end{aligned}$$
>
> $$\boxed{[{}_1R_2] = \begin{pmatrix} 1 & 0 & 0 \cr 0 & \cos\theta & -\sin\theta \cr 0 & \sin\theta & \cos\theta \end{pmatrix}, \quad \det[{}_1R_2] = 1, \quad [{}_1R_2][{}_1R_2]^T = I}$$
>
> **Units:** $[\theta] = [1]$
> **Meaning:** the panel axes in terms of the body axes; for zero $\theta$ the panel lies in the plane $xy$ of the body.

![[attachments/EM-SOL/p41-body-plane.svg]]

> [!derivation] Position of B: through the hinge point C
> **Law:** vector sum of positions; the right triangle of the hinge view
> **Source:** Notes.pdf, Eq. 2.5; Notes.pdf, Eq. 3.16; Problems.pdf, p. 29
>
> The distance that stays constant is the one from the hinge, so the path goes from $A$ along the hinge to $C$ and then across the panel to $B$. In the shaded triangle of the hinge view the hypotenuse is $CB$, of length $W$; the leg adjacent to $\theta$ is $W\cos\theta$ along $\mathbf j_1$ and the opposite leg is $W\sin\theta$ along $\mathbf k_1$. The body-plane figure shows the projection $B'$ of $B$ on the plane $xy$.
>
> $$\begin{aligned}
> \overrightarrow{AC} &= H\,\mathbf i_1, \quad \overrightarrow{CB} = W\,\mathbf j_2 = W\cos\theta\,\mathbf j_1 + W\sin\theta\,\mathbf k_1 \quad &\text{(hinge; second column of $[{}_1R_2]$ times $W$)} \\
> \mathbf r_1^B &= \overrightarrow{AC} + \overrightarrow{CB} = H\,\mathbf i_1 + W\cos\theta\,\mathbf j_1 + W\sin\theta\,\mathbf k_1 \quad &\text{(Eq. 3.16 with the common origin $A$)} \\
> \overrightarrow{AB'} &= H\,\mathbf i_1 + W\cos\theta\,\mathbf j_1 \quad &\text{(part normal to the spin axis: drop the $\mathbf k_1$ component)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^B = \mathbf r_1^B = H\,\mathbf i_1 + W\cos\theta\,\mathbf j_1 + W\sin\theta\,\mathbf k_1}$$
>
> **Units:** $[H] = [W] = [\mathrm L]$
> **Meaning:** for zero $\theta$ the corner is at $H$ along $x$ and $W$ along $y$; a quarter turn lifts it to $W$ above the plane $xy$. The vector from the spin axis to $B$ is the one from $A$ to $B'$.

### Kinematics

> [!derivation] Motion of the body frame and derivatives of its unit vectors
> **Law:** angular velocity of a simple rotation; derivative of a unit vector of a turning basis
> **Source:** Notes.pdf, Eq. 1.62; Notes.pdf, Eq. 3.3; Notes.pdf, Eq. 3.4; Notes.pdf, Eq. 3.5; Notes.pdf, Eq. 3.9
>
> $$\begin{aligned}
> \boldsymbol\omega_{10} &= \omega\,\mathbf k_1, \quad \boldsymbol\alpha_{10} = \mathbf 0, \quad \mathbf v_0^A = \mathbf a_0^A = \mathbf 0 \quad &\text{(rotation about the fixed axis; $\omega$ constant; $A$ fixed)} \\
> \left.\frac{d\mathbf i_1}{dt}\right|_0 &= \omega\,\mathbf k_1\times\mathbf i_1 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = \omega\,\mathbf k_1\times\mathbf j_1 = -\omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0 \quad &\text{(Eq. 3.3 to 3.5)} \\
> \frac{d}{dt}\left(\cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0\right) &= -\omega\sin\omega t\,\mathbf i_0 + \omega\cos\omega t\,\mathbf j_0 = \omega\,\mathbf j_1 \quad &\text{(check: chain rule on $\mathbf i_1$)}
> \end{aligned}$$
>
> $$\boxed{\boldsymbol\omega_{10} = \omega\,\mathbf k_1, \quad \left.\frac{d\mathbf i_1}{dt}\right|_0 = \omega\,\mathbf j_1, \quad \left.\frac{d\mathbf j_1}{dt}\right|_0 = -\omega\,\mathbf i_1, \quad \left.\frac{d\mathbf k_1}{dt}\right|_0 = \mathbf 0}$$
>
> **Units:** $[\omega] = [\mathrm T^{-1}]$
> **Meaning:** the body axes $x$ and $y$ turn with the spin; the spin axis does not.

> [!derivation] Relative velocity and acceleration of B in the body frame
> **Law:** time derivatives in $S_1$, where $\mathbf i_1$, $\mathbf j_1$, $\mathbf k_1$ are constant; chain rule and product rule
> **Source:** Notes.pdf, Eq. 3.19; Notes.pdf, Eq. 3.24
>
> $$\begin{aligned}
> \frac{d}{dt}\left(W\cos\theta\right) &= -W\sin\theta\,\dot\theta, \quad \frac{d}{dt}\left(W\sin\theta\right) = W\cos\theta\,\dot\theta \quad &\text{(chain rule; $H$ and $W$ constant)} \\
> \mathbf v_1^B &= -W\dot\theta\sin\theta\,\mathbf j_1 + W\dot\theta\cos\theta\,\mathbf k_1 \quad &\text{(Eq. 3.19)} \\
> \frac{d}{dt}\left(\dot\theta\sin\theta\right) &= \ddot\theta\sin\theta + \dot\theta^2\cos\theta, \quad \frac{d}{dt}\left(\dot\theta\cos\theta\right) = \ddot\theta\cos\theta - \dot\theta^2\sin\theta \quad &\text{(product rule, then chain rule)} \\
> \mathbf a_1^B &= -W\left(\ddot\theta\sin\theta + \dot\theta^2\cos\theta\right)\mathbf j_1 + W\left(\ddot\theta\cos\theta - \dot\theta^2\sin\theta\right)\mathbf k_1 \quad &\text{(Eq. 3.24)}
> \end{aligned}$$
>
> $$\boxed{\mathbf v_1^B = W\dot\theta\,\mathbf k_2, \qquad \mathbf a_1^B = W\ddot\theta\,\mathbf k_2 - W\dot\theta^2\,\mathbf j_2}$$
>
> **Units:** $[W\dot\theta] = [\mathrm{L\,T^{-1}}]$; $[W\ddot\theta] = [W\dot\theta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** seen from the body, $B$ describes a circle of radius $W$ about the hinge, with a tangential part along $\mathbf k_2$ and a centripetal part towards the hinge.

> [!derivation] Absolute velocity and acceleration: transport and Coriolis terms as they arise
> **Law:** time derivative in $S_0$ of the position written in the turning basis; product rule
> **Source:** Notes.pdf, Eq. 3.17; Notes.pdf, Eq. 3.21; Notes.pdf, Eq. 3.22; Notes.pdf, Eq. 3.23; Notes.pdf, Eq. 3.26; Notes.pdf, Eq. 3.27; [Lecture 5, Slide 24]; [Lecture 5, Slide 25]
>
> Write $\mathbf r_1^B$ as $x_1\,\mathbf i_1 + y_1\,\mathbf j_1 + z_1\,\mathbf k_1$ with $x_1$ equal to $H$, $y_1$ to $W\cos\theta$ and $z_1$ to $W\sin\theta$; the time derivatives of the components are the components of $\mathbf v_1^B$.
>
> $$\begin{aligned}
> \mathbf v_0^B &= \dot x_1\,\mathbf i_1 + \dot y_1\,\mathbf j_1 + \dot z_1\,\mathbf k_1 + x_1\omega\,\mathbf j_1 - y_1\omega\,\mathbf i_1 = \mathbf v_1^B + \omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right) \quad &\text{(product rule; derivatives of $\mathbf i_1$, $\mathbf j_1$)} \\
> &= -W\omega\cos\theta\,\mathbf i_1 + \left(H\omega - W\dot\theta\sin\theta\right)\mathbf j_1 + W\dot\theta\cos\theta\,\mathbf k_1 \quad &\text{(components substituted)} \\
> \left.\frac{d\mathbf v_1^B}{dt}\right|_0 &= \mathbf a_1^B + \omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) \quad &\text{(product rule; the basis turns inside $\mathbf v_1^B$)} \\
> \left.\frac{d}{dt}\right|_0\left[\omega\left(x_1\,\mathbf j_1 - y_1\,\mathbf i_1\right)\right] &= \omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) - \omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) \quad &\text{(product rule; $\omega$ constant)} \\
> \mathbf a_0^B &= \mathbf a_1^B + 2\omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) - \omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) \quad &\text{(Coriolis: the two equal terms; centripetal: the last)} \\
> 2\omega\left(\dot x_1\,\mathbf j_1 - \dot y_1\,\mathbf i_1\right) &= 2\omega\left(0\cdot\mathbf j_1 + W\dot\theta\sin\theta\,\mathbf i_1\right) = 2W\omega\dot\theta\sin\theta\,\mathbf i_1 \quad &\text{($\dot x_1$ zero, $\dot y_1 = -W\dot\theta\sin\theta$)} \\
> -\omega^2\left(x_1\,\mathbf i_1 + y_1\,\mathbf j_1\right) &= -H\omega^2\,\mathbf i_1 - W\omega^2\cos\theta\,\mathbf j_1 \quad &\text{(minus $\omega^2$ times $\overrightarrow{AB'}$)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} \mathbf v_0^B = -W\omega\cos\theta\,\mathbf i_1 + \left(H\omega - W\dot\theta\sin\theta\right)\mathbf j_1 + W\dot\theta\cos\theta\,\mathbf k_1 \cr \mathbf a_0^B = \left(2W\omega\dot\theta\sin\theta - H\omega^2\right)\mathbf i_1 - \left(W\ddot\theta\sin\theta + W\dot\theta^2\cos\theta + W\omega^2\cos\theta\right)\mathbf j_1 + \left(W\ddot\theta\cos\theta - W\dot\theta^2\sin\theta\right)\mathbf k_1 \end{gathered}}$$
>
> **Units:** $[W\omega] = [H\omega] = [W\dot\theta] = [\mathrm{L\,T^{-1}}]$; $[W\omega\dot\theta] = [H\omega^2] = [W\ddot\theta] = [W\dot\theta^2] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the velocity adds to the relative one the transport velocity of the body point that coincides with $B$; the acceleration adds the centripetal term towards the spin axis and the Coriolis term, the two equal halves coming from the turning basis inside the relative velocity and from the change of the transport velocity. The components are in $\mathcal B_1$; multiplying by $[{}_0R_1]$ gives them in $\mathcal B_0$.

> [!derivation] Second route: panel frame and composition of angular velocities
> **Law:** composition of angular velocities and accelerations; velocity and acceleration of a point fixed in a moving frame
> **Source:** Notes.pdf, Eq. 3.14; Notes.pdf, Eq. 3.15; Notes.pdf, Eq. 3.26; Notes.pdf, Eq. 3.27
>
> $B$ is fixed in $S_2$, so its velocity and acceleration relative to $S_2$ vanish; $C$ is fixed in $S_1$ at $H\,\mathbf i_1$. Vector products use $\mathbf i_1\times\mathbf j_1 = \mathbf k_1$, $\mathbf j_1\times\mathbf k_1 = \mathbf i_1$, $\mathbf k_1\times\mathbf i_1 = \mathbf j_1$ and the reversed products with a minus sign.
>
> $$\begin{aligned}
> \boldsymbol\omega_{20} &= \boldsymbol\omega_{21} + \boldsymbol\omega_{10} = \dot\theta\,\mathbf i_1 + \omega\,\mathbf k_1 \quad &\text{(Eq. 3.14)} \\
> \boldsymbol\alpha_{20} &= \boldsymbol\alpha_{21} + \boldsymbol\omega_{10}\times\boldsymbol\omega_{21} + \boldsymbol\alpha_{10} = \ddot\theta\,\mathbf i_1 + \omega\dot\theta\,\mathbf k_1\times\mathbf i_1 + \mathbf 0 = \ddot\theta\,\mathbf i_1 + \omega\dot\theta\,\mathbf j_1 \quad &\text{(Eq. 3.15)} \\
> \mathbf v_0^C &= \omega\,\mathbf k_1\times H\,\mathbf i_1 = H\omega\,\mathbf j_1, \quad \mathbf a_0^C = \omega\,\mathbf k_1\times H\omega\,\mathbf j_1 = -H\omega^2\,\mathbf i_1 \quad &\text{($C$ fixed in $S_1$, Eq. 3.26 and 3.27)} \\
> \boldsymbol\omega_{20}\times\overrightarrow{CB} &= \left(\dot\theta\,\mathbf i_1 + \omega\,\mathbf k_1\right)\times\left(W\cos\theta\,\mathbf j_1 + W\sin\theta\,\mathbf k_1\right) = -W\omega\cos\theta\,\mathbf i_1 - W\dot\theta\sin\theta\,\mathbf j_1 + W\dot\theta\cos\theta\,\mathbf k_1 \quad &\text{(term by term)} \\
> \mathbf v_0^B &= \mathbf v_0^C + \boldsymbol\omega_{20}\times\overrightarrow{CB} = -W\omega\cos\theta\,\mathbf i_1 + \left(H\omega - W\dot\theta\sin\theta\right)\mathbf j_1 + W\dot\theta\cos\theta\,\mathbf k_1 \quad &\text{(Eq. 3.26 in $S_2$)} \\
> \boldsymbol\alpha_{20}\times\overrightarrow{CB} &= \left(\ddot\theta\,\mathbf i_1 + \omega\dot\theta\,\mathbf j_1\right)\times\left(W\cos\theta\,\mathbf j_1 + W\sin\theta\,\mathbf k_1\right) = W\omega\dot\theta\sin\theta\,\mathbf i_1 - W\ddot\theta\sin\theta\,\mathbf j_1 + W\ddot\theta\cos\theta\,\mathbf k_1 \quad &\text{(term by term)} \\
> \boldsymbol\omega_{20}\times\left(\boldsymbol\omega_{20}\times\overrightarrow{CB}\right) &= \left(\dot\theta\,\mathbf i_1 + \omega\,\mathbf k_1\right)\times\left(-W\omega\cos\theta\,\mathbf i_1 - W\dot\theta\sin\theta\,\mathbf j_1 + W\dot\theta\cos\theta\,\mathbf k_1\right) \quad &\text{(previous product)} \\
> &= W\omega\dot\theta\sin\theta\,\mathbf i_1 - \left(W\dot\theta^2\cos\theta + W\omega^2\cos\theta\right)\mathbf j_1 - W\dot\theta^2\sin\theta\,\mathbf k_1 \quad &\text{(term by term)} \\
> \mathbf a_0^B &= \mathbf a_0^C + \boldsymbol\alpha_{20}\times\overrightarrow{CB} + \boldsymbol\omega_{20}\times\left(\boldsymbol\omega_{20}\times\overrightarrow{CB}\right) \quad &\text{(Eq. 3.27 in $S_2$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^B = \left(2W\omega\dot\theta\sin\theta - H\omega^2\right)\mathbf i_1 - \left(W\ddot\theta\sin\theta + W\dot\theta^2\cos\theta + W\omega^2\cos\theta\right)\mathbf j_1 + \left(W\ddot\theta\cos\theta - W\dot\theta^2\sin\theta\right)\mathbf k_1}$$
>
> **Units:** $[\omega\dot\theta] = [\ddot\theta] = [\mathrm T^{-2}]$
> **Meaning:** both routes give the same velocity and acceleration. Here the Coriolis term of the first route appears split in two equal halves: one inside the angular acceleration of the panel, from the turning of the hinge axis, and one in the double vector product.

### Answers and Checks

| Part of the statement | Answer |
| :--- | :--- |
| Absolute velocity of $B$ | $\mathbf v_0^B = -W\omega\cos\theta\,\mathbf i_1 + (H\omega - W\dot\theta\sin\theta)\,\mathbf j_1 + W\dot\theta\cos\theta\,\mathbf k_1$, in the body basis, with $\mathbf i_1 = \cos\omega t\,\mathbf i_0 + \sin\omega t\,\mathbf j_0$, $\mathbf j_1 = -\sin\omega t\,\mathbf i_0 + \cos\omega t\,\mathbf j_0$, $\mathbf k_1 = \mathbf k_0$ (with $\theta$ measured from $z$ instead, replace $\theta$ by $\theta + \pi/2$) |
| Absolute acceleration of $B$ | $\mathbf a_0^B = (2W\omega\dot\theta\sin\theta - H\omega^2)\,\mathbf i_1 - (W\ddot\theta\sin\theta + W\dot\theta^2\cos\theta + W\omega^2\cos\theta)\,\mathbf j_1 + (W\ddot\theta\cos\theta - W\dot\theta^2\sin\theta)\,\mathbf k_1$ (same remark on the reading of $\theta$) |

**Check against the official key:** Problems.pdf, p. 76 prints both vectors in the body basis; they coincide term by term with the boxed results (box below). The two routes of the kinematics give the same result.

> [!derivation] Comparison with the official key
> **Law:** term-by-term comparison
> **Source:** Problems.pdf, p. 76
>
> $$\begin{aligned}
> \text{key: } \mathbf v_0^B &= -W\omega\cos\theta\,\mathbf i_1 + \left(H\omega - W\dot\theta\sin\theta\right)\mathbf j_1 + W\dot\theta\cos\theta\,\mathbf k_1 \quad &\text{(same three components)} \\
> \text{key: } \mathbf a_0^B &= \left(2W\omega\dot\theta\sin\theta - H\omega^2\right)\mathbf i_1 - \left(W\ddot\theta\sin\theta + W\dot\theta^2\cos\theta + W\omega^2\cos\theta\right)\mathbf j_1 + \left(W\ddot\theta\cos\theta - W\dot\theta^2\sin\theta\right)\mathbf k_1 \quad &\text{(same three components)}
> \end{aligned}$$
>
> $$\boxed{\text{velocity and acceleration coincide with the key}}$$
>
> **Units:** $[\mathrm{L\,T^{-1}}]$ and $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the key uses the same reading of $\theta$ and the same body basis.

> [!derivation] Limiting cases
> **Law:** the results at extreme values of the data
> **Source:** Notes.pdf, Eq. 3.26; Notes.pdf, Eq. 3.27
>
> $$\begin{aligned}
> \dot\theta = \ddot\theta = 0:\quad \mathbf v_0^B &= \omega\,\mathbf k_1\times\mathbf r_1^B, \quad \mathbf a_0^B = -\omega^2\left(H\,\mathbf i_1 + W\cos\theta\,\mathbf j_1\right) \quad &\text{(panel locked: rigid rotation about the spin axis)} \\
> \omega = 0:\quad \mathbf v_0^B &= W\dot\theta\,\mathbf k_2, \quad \mathbf a_0^B = W\ddot\theta\,\mathbf k_2 - W\dot\theta^2\,\mathbf j_2 \quad &\text{(no spin: circle of radius $W$ about the hinge)} \\
> \theta = 0:\quad 2W\omega\dot\theta\sin\theta &= 0 \quad &\text{(panel in the plane $xy$: its relative velocity is parallel to the spin axis)}
> \end{aligned}$$
>
> $$\boxed{\text{each limit reduces to a single simple rotation}}$$
>
> **Units:** $[\omega^2H] = [\mathrm{L\,T^{-2}}]$
> **Meaning:** the Coriolis term needs both rotations at once and a relative velocity with a part normal to the spin axis.

> [!example] Interactive simulator
> sim: {"archetype": "rb-euler-kinematics", "title": "Satellite spin and panel angle: velocity of the corner B (Problem 41)", "intro": "The statement gives no numbers: sample values H = 2 m, W = 0.5 m, ω = 0.5 rad/s and a constant panel rate θ̇ = 0.3 rad/s (θ̈ = 0), at the sample angle θ = 30°. The composition of the two rotations is the yaw and roll of the 3-2-1 sequence: the yaw slider is the spin angle ωt about z and the roll slider is the panel angle θ about the hinge x; the pitch slider has no part in this problem and stays at zero. The plate is the panel, 2H by 2W about the centre A, so its corner Q is the point B at H along x and W from the hinge; the body of the satellite is not drawn. The green arrow v is the absolute velocity of B, and the archetype's speed of Q equals the boxed |v_0^B|.", "params": {"sequence": "321", "shape": "plate", "a": 4.0, "b": 1.0, "psidot": 0.5, "thetadot": 0, "phidot": 0.3, "px": 2.0, "py": 0.5, "pz": 0, "extent": 1.8, "H": 2.0, "W": 0.5, "om": 0.5, "thd": 0.3, "thdd": 0}, "defaults": {"psi": 0, "theta": 0, "phi": 30}, "sliders": {"psi": {"label": "Spin angle ωt about z (yaw)"}, "theta": {"label": "Pitch (keep at 0: not part of this problem)"}, "phi": {"label": "Panel angle θ about the hinge x (roll)"}}, "readouts": [{"label": "v_0^B along i1, −Wω cos θ", "expr": "-W*om*cos(phi)", "unit": "m/s", "digits": 4}, {"label": "v_0^B along j1, Hω − Wθ̇ sin θ", "expr": "H*om - W*thd*sin(phi)", "unit": "m/s", "digits": 4}, {"label": "v_0^B along k1, Wθ̇ cos θ", "expr": "W*thd*cos(phi)", "unit": "m/s", "digits": 4}, {"label": "|v_0^B| from the three components", "expr": "sqrt((W*om*cos(phi))^2 + (H*om - W*thd*sin(phi))^2 + (W*thd*cos(phi))^2)", "unit": "m/s", "digits": 4}, {"label": "Speed of B read from the drawing, |ω × r|", "expr": "vQ", "unit": "m/s", "digits": 4}, {"label": "a_0^B along i1, 2Wωθ̇ sin θ − Hω²", "expr": "2*W*om*thd*sin(phi) - H*om^2", "unit": "m/s²", "digits": 4}, {"label": "a_0^B along j1, −(Wθ̈ sin θ + Wθ̇² cos θ + Wω² cos θ)", "expr": "-(W*thdd*sin(phi) + W*thd^2*cos(phi) + W*om^2*cos(phi))", "unit": "m/s²", "digits": 4}, {"label": "a_0^B along k1, Wθ̈ cos θ − Wθ̇² sin θ", "expr": "W*thdd*cos(phi) - W*thd^2*sin(phi)", "unit": "m/s²", "digits": 4}, {"label": "Coriolis term 2Wωθ̇ sin θ", "expr": "2*W*om*thd*sin(phi)", "unit": "m/s²", "digits": 4}]}

---

