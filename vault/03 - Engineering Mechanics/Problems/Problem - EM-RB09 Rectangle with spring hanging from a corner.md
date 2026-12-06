---
type: problem
subject: Engineering Mechanics
unit: 7
id: rb-09
title: "Problem RB-09: Rectangle with spring hanging from a corner"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-09: Rectangle with spring hanging from a corner"
heading_solution: "Problem RB-09: Rectangle with spring hanging from a corner"
tags: [engineering-mechanics, problem, topic-7]
---
# Problem RB-09: Rectangle with spring hanging from a corner

## Statement

We consider the planar motion in a vertical plane $OXY$ of a heavy homogeneous rectangle of mass $m$, length $a$ and width $b = \sqrt{3}a$. The motion of the rectangle is influenced by the spring of constant $k$ which connects the origin of the inertial reference frame $O_1X_1Y_1$ to the vertex $A$ of the rectangle, as shown in the figure. In addition, the vertex $C$ of the rectangle is constrained to move along the horizontal line $y = 5a/4$.

* **(a)** Determine the moment of inertia with respect to the center of mass of the rectangle $G$.
* **(b)** If at time $t = 0$, the side $BC$ of the rectangle is located on the axis $O_1Y_1$, the vertex $A$ has a positive $x_1$ component and the velocity of the vertex $A$ is $\boldsymbol{v}_A = u_0\boldsymbol{i}_1 + v_0\boldsymbol{j}_1$ (where $\boldsymbol{i}_1,\boldsymbol{j}_1$ are the unit vectors along the axes $O_1X_1$ and $O_1Y_1$).
  * Write down the equations of motion for the rectangle.
  * Specify the initial conditions that need to be imposed on the previous equations in order to completely specify the problem. Determine also the instantaneous axis of rotation at $t = 0$.
* **(c)** If at time $t = 0$, the rectangle is at rest, the value of the angle is $\theta = \pi/3$ and we know that the body is in equilibrium. Determine the position of the centre of mass and the reaction force.
* **(d)** In the equilibrium position computed before, we now do the following actions:
  * **i.** fix the position of $G$
  * **ii.** release the vertex $C$ from the constraint
  * **iii.** apply a small perturbation to the orientation of the rectangle. Such that $\theta = \pi/3 + \phi$ and $\phi \ll 1$.

Determine the frequency of oscillation of the rectangle with respect to the equilibrium position.

![[attachments/EM/T7-RB09-figure.png]]
*Figure: Rectangle $ABCD$ with its centre $G$ and the body axes $x_B$, $y_B$ (left), and the rectangle in the inertial frame $O_1X_1Y_1$ with the spring from $O_1$ to $A$, the vertex $C$ on the horizontal line $y = 5a/4$, the angle $\theta$ and the gravity $g$ (right). Source: Problems.pdf, p. 43.*

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** a homogeneous rectangular plate $ABCD$ of mass $m$, side $AB$ of length $a$ and side $AD$ of length $b$, with $b$ equal to $\sqrt3\,a$, moving in a vertical plane. A spring of stiffness $k$ joins the origin $O_1$ to the vertex $A$; the vertex $C$ slides along the horizontal line at height $5a/4$. Gravity acts along $-\mathbf j_1$ (read from the figure).
* **Natural length of the spring:** the statement gives none; it is taken as zero, as in the rest of the course (Notes.pdf, Sec. 7.5), so the spring force is $-k$ times the vector from $O_1$ to $A$.
* **Guide:** the statement does not mention friction; the line is taken as smooth, so its reaction on $C$ is normal to it, along $\mathbf j_1$.
* **Fixed frame:** $S_0\{O_1; \mathbf i_1, \mathbf j_1, \mathbf k_1\}$, with $\mathbf i_1$ horizontal to the right, $\mathbf j_1$ up and $\mathbf k_1$ out of the paper (⊙). It is inertial.
* **Body frame:** $S_B\{G; \mathbf i_B, \mathbf j_B, \mathbf k_1\}$ with $\mathbf i_B$ parallel to $AD$ (from $A$ to $D$) and $\mathbf j_B$ parallel to $AB$ (from $A$ to $B$), as in the left figure.
* **Coordinates:** the abscissa $x_G$ of $G$ and the angle $\theta$ from $\mathbf i_1$ to $\mathbf i_B$, positive counterclockwise (the figure draws it from the horizontal through $G$ to $Gx_B$). The height $y_G$ follows from the guide.
* **Degrees of freedom:** three for a plane motion, minus one for the guide: two, $x_G$ and $\theta$.
* **Unknowns of the dynamics:** $x_G(t)$, $\theta(t)$ and the guide reaction $N$; three scalar equations (two force components and one moment component) are needed.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Mass, homogeneous | $m$ | kg |
| Sides | $AB = a$, $AD = b = \sqrt3\,a$ | m |
| Spring from $O_1$ to $A$ | stiffness $k$, zero natural length | N/m |
| Guide of $C$ | horizontal line at height $5a/4$, smooth | m |
| Gravity | $g$, along $-\mathbf j_1$ | m/s$^2$ |
| Initial velocity of $A$ (part b) | $u_0\,\mathbf i_1 + v_0\,\mathbf j_1$ | m/s |
| Equilibrium angle (part c) | $\pi/3$ | rad |

### Change of Basis, Position Vectors and Constraint Kinematics

![[attachments/EM-SOL/rb09-rotation.svg]]

> [!derivation] Body basis: rotation about k1 by the angle theta
> **Law:** simple rotation about the third axis, positive by the right-hand rule
> **Source:** Notes.pdf, Eq. 1.20; Notes.pdf, Eq. 1.15; [Lecture 7, Slide 12]
>
> View of the plane with $\mathbf k_1$ out of the paper (⊙), $\mathbf i_1$ to the right and $\mathbf j_1$ up; positive $\theta$ is counterclockwise.
>
> $$\begin{aligned}
> \mathbf i_B &= \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1 \quad &\text{(right triangle with hypotenuse 1: adjacent leg along $\mathbf i_1$, opposite leg along $\mathbf j_1$)} \\
> \mathbf j_B &= -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1 \quad &\text{($\mathbf j_1$ turned counterclockwise about $\mathbf k_1$, out of the paper, leans to negative $\mathbf i_1$)} \\
> [{}_0R_B] &= \begin{bmatrix} \cos\theta & -\sin\theta & 0 \cr \sin\theta & \cos\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} \quad &\text{(columns: $\mathbf i_B$, $\mathbf j_B$, $\mathbf k_1$ in $\mathcal B_0$)} \\
> \det[{}_0R_B] &= 1\cdot\left(\cos^2\theta + \sin^2\theta\right) = 1 \quad &\text{(expand along the third row)} \\
> [{}_0R_B][{}_0R_B]^T &= \begin{bmatrix} \cos^2\theta + \sin^2\theta & \cos\theta\sin\theta - \sin\theta\cos\theta & 0 \cr \sin\theta\cos\theta - \cos\theta\sin\theta & \sin^2\theta + \cos^2\theta & 0 \cr 0 & 0 & 1 \end{bmatrix} = [U] \quad &\text{(row by row products)} \\
> \boldsymbol\omega_{B0} &= \dot\theta\,\mathbf k_1, \qquad \boldsymbol\alpha_{B0} = \ddot\theta\,\mathbf k_1 \quad &\text{(single rotation about the fixed axis $\mathbf k_1$; product rule)}
> \end{aligned}$$
>
> $$\boxed{\mathbf i_B = \cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1, \qquad \mathbf j_B = -\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1, \qquad \boldsymbol\omega_{B0} = \dot\theta\,\mathbf k_1}$$
>
> **Units:** the matrix is dimensionless; $\boldsymbol\omega_{B0}$ in $[\mathrm{T^{-1}}]$
> **Meaning:** for $\theta$ equal to $\pi/2$ the long side $AD$ is vertical; for $\theta$ equal to $\pi/3$, as in the figure, $C$ is straight above $G$.

#### The half diagonal GC

![[attachments/EM-SOL/rb09-diagonal.svg]]

> [!derivation] Vector from G to C: the half diagonal
> **Law:** position vector as a sum of segments along the body axes; Pythagoras and the addition formulas
> **Source:** Notes.pdf, Sec. 7.4; Notes.pdf, Eq. 1.12; Problems.pdf, p. 43
>
> In the right triangle with legs $b/2$ along $\mathbf i_B$ and $a/2$ along $\mathbf j_B$ and hypotenuse $GC$, the angle at $G$ between $\mathbf i_B$ and $GC$ is the one whose tangent is the opposite leg over the adjacent leg.
>
> $$\begin{aligned}
> \mathbf r_G^C &= \frac b2\,\mathbf i_B + \frac a2\,\mathbf j_B = \frac{\sqrt3}{2}\,a\,\mathbf i_B + \frac12\,a\,\mathbf j_B \quad &\text{(half the sides, from the centre to the corner $C$)} \\
> GC &= \sqrt{\frac34\,a^2 + \frac14\,a^2} = a \quad &\text{(Pythagoras: the half diagonal equals $a$)} \\
> \tan\gamma &= \frac{a/2}{\sqrt3\,a/2} = \frac{1}{\sqrt3}, \qquad \gamma = \frac{\pi}{6} \quad &\text{(opposite leg over adjacent leg)} \\
> \mathbf r_G^C &= a\left[\cos\tfrac{\pi}{6}\left(\cos\theta\,\mathbf i_1 + \sin\theta\,\mathbf j_1\right) + \sin\tfrac{\pi}{6}\left(-\sin\theta\,\mathbf i_1 + \cos\theta\,\mathbf j_1\right)\right] \quad &\text{(rotation box; $\sqrt3/2$ and $1/2$ are the cosine and sine of $\pi/6$)} \\
> &= a\left[\cos\left(\theta + \tfrac{\pi}{6}\right)\mathbf i_1 + \sin\left(\theta + \tfrac{\pi}{6}\right)\mathbf j_1\right] \quad &\text{(addition formulas for the cosine and the sine)} \\
> \beta &\equiv \theta + \frac{\pi}{6}, \qquad \dot\beta = \dot\theta \quad &\text{(angle of $GC$ from the horizontal; chain rule)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_G^C = a\left(\cos\beta\,\mathbf i_1 + \sin\beta\,\mathbf j_1\right), \qquad \mathbf r_G^A = -\mathbf r_G^C, \qquad \beta = \theta + \frac{\pi}{6}}$$
>
> **Units:** $[\mathrm L]$; angles dimensionless
> **Meaning:** the corners $A$ and $C$ are the two ends of a diagonal of length $2a$ through $G$, which makes the angle $\beta$ with the horizontal. All the geometry of the problem depends on $\theta$ only through $\beta$.

> [!derivation] Positions, velocities and accelerations
> **Law:** guide constraint on $C$; time derivatives in $S_0$ with the chain rule; velocity field
> **Source:** Notes.pdf, Eq. 2.6; Notes.pdf, Eq. 9.3; Notes.pdf, Eq. 9.4; [Lecture 7, Slide 6]
>
> $$\begin{aligned}
> y_G + a\sin\beta &= \frac54\,a \quad &\text{(height of $C$ fixed by the guide)} \\
> \mathbf r_0^G &= x_G\,\mathbf i_1 + \left(\frac54\,a - a\sin\beta\right)\mathbf j_1 \quad &\text{(solve for $y_G$)} \\
> \mathbf r_0^A &= \mathbf r_0^G - \mathbf r_G^C = \left(x_G - a\cos\beta\right)\mathbf i_1 + \left(\frac54\,a - 2a\sin\beta\right)\mathbf j_1 \quad &\text{(sum of segments)} \\
> \dot y_G &= -a\cos\beta\,\dot\theta \quad &\text{(chain rule: derivative of the sine is the cosine, times $\dot\beta = \dot\theta$)} \\
> \ddot y_G &= -a\cos\beta\,\ddot\theta + a\sin\beta\,\dot\theta^2 \quad &\text{(product rule and chain rule)} \\
> \mathbf v_0^C &= \mathbf v_0^G + \dot\theta\,\mathbf k_1\times a\left(\cos\beta\,\mathbf i_1 + \sin\beta\,\mathbf j_1\right) \quad &\text{(velocity field from $G$ to $C$)} \\
> &= \left(\dot x_G - a\sin\beta\,\dot\theta\right)\mathbf i_1 + \left(-a\cos\beta\,\dot\theta + a\cos\beta\,\dot\theta\right)\mathbf j_1 \quad &\text{($\mathbf k_1\times\mathbf i_1 = \mathbf j_1$, $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$)} \\
> \mathbf v_0^A &= \mathbf v_0^G - \dot\theta\,\mathbf k_1\times\mathbf r_G^C = \left(\dot x_G + a\sin\beta\,\dot\theta\right)\mathbf i_1 - 2a\cos\beta\,\dot\theta\,\mathbf j_1 \quad &\text{(velocity field from $G$ to $A$)}
> \end{aligned}$$
>
> $$\boxed{\mathbf a_0^G = \ddot x_G\,\mathbf i_1 + \left(a\sin\beta\,\dot\theta^2 - a\cos\beta\,\ddot\theta\right)\mathbf j_1, \qquad \mathbf v_0^C\cdot\mathbf j_1 = 0, \qquad \mathbf v_0^A = \left(\dot x_G + a\sin\beta\,\dot\theta\right)\mathbf i_1 - 2a\cos\beta\,\dot\theta\,\mathbf j_1}$$
>
> **Units:** $[\mathrm L]$, $[\mathrm{L\,T^{-1}}]$, $[\mathrm{L\,T^{-2}}]$
> **Meaning:** the velocity of $C$ comes out horizontal, which checks that the height of $G$ was written correctly; the vertical motion of $G$ is slaved to the rotation.

### Center of Mass and Inertia Tensor

![[attachments/EM-SOL/rb09-plate.svg]]

> [!derivation] Part (a): moments of inertia of the rectangle about G
> **Law:** definition of the moments and products of inertia of a homogeneous plate; first symmetry theorem
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.15; Notes.pdf, Eq. 10.22; Notes.pdf, Sec. 10.5; [Lecture 8, Slide 19]
>
> The centre of mass is the centre of the rectangle: the two midlines are axes of symmetry. In $S_B$ the plate covers the coordinates from $-b/2$ to $b/2$ along $\mathbf i_B$ and from $-a/2$ to $a/2$ along $\mathbf j_B$.
>
> $$\begin{aligned}
> dm &= \frac{m}{ab}\,dx_B\,dy_B \quad &\text{(homogeneous: mass over area)} \\
> I_{x_B} &= \int_{-a/2}^{a/2}\int_{-b/2}^{b/2}\frac{m}{ab}\,y_B^2\,dx_B\,dy_B = \frac{m}{ab}\,b\left[\frac{y_B^3}{3}\right]_{-a/2}^{a/2} \quad &\text{(inner integral in $x_B$ gives $b$; antiderivative)} \\
> &= \frac ma\left(\frac{a^3}{24} + \frac{a^3}{24}\right) = \frac{m a^2}{12} \quad &\text{(Barrow with both limits)} \\
> I_{y_B} &= \frac{m}{ab}\,a\left[\frac{x_B^3}{3}\right]_{-b/2}^{b/2} = \frac{m b^2}{12} = \frac{3\,m a^2}{12} = \frac{m a^2}{4} \quad &\text{(same steps with $x_B^2$; $b^2 = 3a^2$)} \\
> I_{z_B} &= I_{x_B} + I_{y_B} = \frac{m a^2}{12} + \frac{3\,m a^2}{12} = \frac{m a^2}{3} \quad &\text{(flat body: the normal moment is the sum, Eq. 10.22)} \\
> P_{x_Bz_B,y_Bz_B} &= \int x_B\,y_B\,dm = \frac{m}{ab}\left[\frac{x_B^2}{2}\right]_{-b/2}^{b/2}\left[\frac{y_B^2}{2}\right]_{-a/2}^{a/2} = 0 \quad &\text{(each bracket vanishes: symmetric limits)} \\
> P_{x_By_B,x_Bz_B} &= P_{x_By_B,y_Bz_B} = 0 \quad &\text{(flat body in the plane $z_B = 0$)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G = \frac{m a^2}{12}\begin{bmatrix} 1 & 0 & 0 \cr 0 & 3 & 0 \cr 0 & 0 & 4 \end{bmatrix}_{BB}, \qquad I_G = I_{z_B} = \frac{m a^2}{3}}$$
>
> **Units:** $[\mathrm M][\mathrm L^2]$
> **Meaning:** the moment about the axis normal to the plate, which governs the plane rotation, is $ma^2/3$; it equals $m$ times the squared half diagonal over three, because the squared half diagonal is $a^2$ here.

### Linear Momentum, Angular Momentum and Kinetic Energy

> [!derivation] Momentum, angular momentum about G and kinetic energy
> **Law:** linear momentum from $G$; angular momentum about $G$ from the inertia tensor; Koenig's decomposition
> **Source:** Notes.pdf, Eq. 11.3; Notes.pdf, Eq. 11.12; Notes.pdf, Eq. 11.31; [Lecture 9, Slide 5]; [Lecture 9, Slide 10]
>
> $$\begin{aligned}
> \mathbf p_0 &= m\,\mathbf v_0^G = m\,\dot x_G\,\mathbf i_1 - m a\cos\beta\,\dot\theta\,\mathbf j_1 \quad &\text{(Eq. 11.3 with the velocity of $G$)} \\
> [\mathbf H_{G,0}]_B &= \frac{m a^2}{12}\begin{bmatrix} 1 & 0 & 0 \cr 0 & 3 & 0 \cr 0 & 0 & 4 \end{bmatrix}\begin{bmatrix} 0 \cr 0 \cr \dot\theta \end{bmatrix} = \begin{bmatrix} 0 \cr 0 \cr \tfrac{m a^2}{3}\dot\theta \end{bmatrix} \quad &\text{(Eq. 11.12; row by column products)} \\
> T_0 &= \frac12\,m\left(\dot x_G^2 + a^2\cos^2\beta\,\dot\theta^2\right) + \frac12\cdot\frac{m a^2}{3}\,\dot\theta^2 \quad &\text{(Eq. 11.31)}
> \end{aligned}$$
>
> $$\boxed{\mathbf H_{G,0} = \frac{m a^2}{3}\,\dot\theta\,\mathbf k_1, \qquad T_0 = \frac12\,m\,\dot x_G^2 + \frac12\,m a^2\left(\frac13 + \cos^2\beta\right)\dot\theta^2}$$
>
> **Units:** kg m$^2$/s and J
> **Meaning:** the guide makes the rotation drag the centre of mass up and down, which adds the term in the squared cosine to the rotational inertia.

### Free-Body Diagram and Equations of Motion

![[attachments/EM-SOL/rb09-fbd.svg]]

| Force | Point of application | Expression | Kind |
| :--- | :--- | :--- | :--- |
| Weight | $G$ | $-mg\,\mathbf j_1$ | applied |
| Spring | $A$ | $-k\,\mathbf r_0^A = -k(x_A\,\mathbf i_1 + y_A\,\mathbf j_1)$ | applied (Notes.pdf, Sec. 7.5) |
| Guide reaction | $C$ | $N\,\mathbf j_1$, $N$ unknown | constraint: smooth, normal to the line |

> [!derivation] Force equation
> **Law:** Newton's second law for the centre of mass of a rigid body
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Sec. 7.5; [Lecture 10, Slide 4]
>
> $$\begin{aligned}
> m\,\mathbf a_0^G &= -mg\,\mathbf j_1 - k\,\mathbf r_0^A + N\,\mathbf j_1 \quad &\text{(Eq. 12.8 with the forces of the table)} \\
> m\,\ddot x_G &= -k\left(x_G - a\cos\beta\right) \quad &\text{($\mathbf i_1$ component)} \\
> m\left(a\sin\beta\,\dot\theta^2 - a\cos\beta\,\ddot\theta\right) &= N - mg - k\left(\frac54\,a - 2a\sin\beta\right) \quad &\text{($\mathbf j_1$ component with the acceleration of $G$)}
> \end{aligned}$$
>
> $$\boxed{m\,\ddot x_G = -k\left(x_G - a\cos\beta\right), \qquad N = mg + k\left(\frac54\,a - 2a\sin\beta\right) + m a\left(\sin\beta\,\dot\theta^2 - \cos\beta\,\ddot\theta\right)}$$
>
> **Units:** N in every term
> **Meaning:** only the spring pushes horizontally; the guide reaction carries the weight and the vertical pull of the spring, plus the force needed to give $G$ its vertical acceleration.

> [!derivation] Moment equation about G
> **Law:** moment equation about the centre of mass; moments of the spring and guide forces by their determinants
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Eq. 12.16; Notes.pdf, Eq. 12.14; [Lecture 10, Slide 5]
>
> The pole is $G$: the weight passes through it, and the extra term of Eq. 12.13 vanishes for the pole $G$.
>
> $$\begin{aligned}
> \left.\frac{d\mathbf H_{G,0}}{dt}\right|_0 &= \frac{m a^2}{3}\,\ddot\theta\,\mathbf k_1 \quad &\text{(product rule; $\mathbf k_1$ fixed)} \\
> \mathbf r_G^A\times\left(-k\,\mathbf r_0^A\right) &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr -a\cos\beta & -a\sin\beta & 0 \cr -k x_A & -k y_A & 0 \end{vmatrix} = ka\left(y_A\cos\beta - x_A\sin\beta\right)\mathbf k_1 \quad &\text{(expand along the first row: only $\mathbf k_1$ survives)} \\
> y_A\cos\beta - x_A\sin\beta &= \frac54\,a\cos\beta - 2a\sin\beta\cos\beta - x_G\sin\beta + a\cos\beta\sin\beta \quad &\text{(components of $A$)} \\
> &= \frac54\,a\cos\beta - a\sin\beta\cos\beta - x_G\sin\beta \quad &\text{(collect)} \\
> \mathbf r_G^C\times N\,\mathbf j_1 &= \begin{vmatrix} \mathbf i_1 & \mathbf j_1 & \mathbf k_1 \cr a\cos\beta & a\sin\beta & 0 \cr 0 & N & 0 \end{vmatrix} = N a\cos\beta\,\mathbf k_1 \quad &\text{(expand along the first row)} \\
> \frac{m a^2}{3}\,\ddot\theta &= ka\left(\frac54\,a\cos\beta - a\sin\beta\cos\beta - x_G\sin\beta\right) + N a\cos\beta \quad &\text{(Eq. 12.13 at $G$, $\mathbf k_1$ component)}
> \end{aligned}$$
>
> $$\boxed{\frac{m a^2}{3}\,\ddot\theta = ka\left(\frac54\,a\cos\beta - a\sin\beta\cos\beta - x_G\sin\beta\right) + N a\cos\beta}$$
>
> **Units:** N m in every term
> **Meaning:** the guide reaction turns the plate with the arm $a\cos\beta$, the horizontal distance from $G$ to $C$; the spring turns it unless its line passes through $G$.

> [!derivation] Equations of motion with the reaction eliminated
> **Law:** substitution of the vertical force equation into the moment equation
> **Source:** Notes.pdf, Eq. 12.8; Notes.pdf, Eq. 12.13; [Lecture 10, Slide 8]
>
> $$\begin{aligned}
> \frac{m a^2}{3}\,\ddot\theta &= ka\left(\frac54\,a\cos\beta - a\sin\beta\cos\beta - x_G\sin\beta\right) + a\cos\beta\left[mg + \frac54\,ka - 2ka\sin\beta + m a\sin\beta\,\dot\theta^2 - m a\cos\beta\,\ddot\theta\right] \quad &\text{(N from the force box)} \\
> m a^2\left(\frac13 + \cos^2\beta\right)\ddot\theta &= m a^2\sin\beta\cos\beta\,\dot\theta^2 + mga\cos\beta + \frac52\,ka^2\cos\beta - 3ka^2\sin\beta\cos\beta - ka\,x_G\sin\beta \quad &\text{(move the term in $\ddot\theta$ to the left; collect the spring terms)}
> \end{aligned}$$
>
> $$\boxed{\begin{gathered} m\,\ddot x_G + k\left(x_G - a\cos\beta\right) = 0 \\ m a^2\left(\tfrac13 + \cos^2\beta\right)\ddot\theta - m a^2\sin\beta\cos\beta\,\dot\theta^2 = a\cos\beta\left(mg + \tfrac52\,ka - 3ka\sin\beta\right) - ka\,x_G\sin\beta \end{gathered}, \qquad \beta = \theta + \frac{\pi}{6}}$$
>
> **Units:** N and N m
> **Meaning:** two coupled second-order equations for the two degrees of freedom; the reaction then follows from the force box at every instant.

#### Part (b): initial conditions and instantaneous axis

> [!derivation] Part (b): initial conditions
> **Law:** configuration at the initial instant; velocity of $A$ from the kinematics box
> **Source:** Notes.pdf, Eq. 9.3; Problems.pdf, p. 43
>
> $$\begin{aligned}
> \mathbf i_B(0) &= \mathbf j_1 \ \Rightarrow\ \theta(0) = \frac{\pi}{2}, \quad \beta(0) = \frac{2\pi}{3} \quad &\text{($BC$ on the vertical axis; with $\mathbf i_B$ down, $\mathbf j_B$ would point right and $A$ would be at negative $x_1$)} \\
> x_C(0) &= x_G(0) + a\cos\tfrac{2\pi}{3} = x_G(0) - \frac a2 = 0 \quad &\text{(C on the axis $O_1Y_1$)} \\
> x_G(0) &= \frac a2, \qquad y_G(0) = \frac54\,a - \frac{\sqrt3}{2}\,a \quad &\text{(solve; height from the guide)} \\
> u_0\,\mathbf i_1 + v_0\,\mathbf j_1 &= \left(\dot x_G + \frac{\sqrt3}{2}\,a\,\dot\theta\right)\mathbf i_1 + a\,\dot\theta\,\mathbf j_1 \quad &\text{(velocity of $A$ with $\sin\beta = \sqrt3/2$, $\cos\beta = -1/2$)} \\
> \dot\theta(0) &= \frac{v_0}{a}, \qquad \dot x_G(0) = u_0 - \frac{\sqrt3}{2}\,v_0 \quad &\text{(equate components)}
> \end{aligned}$$
>
> $$\boxed{x_G(0) = \frac a2, \qquad \dot x_G(0) = u_0 - \frac{\sqrt3}{2}\,v_0, \qquad \theta(0) = \frac{\pi}{2}, \qquad \dot\theta(0) = \frac{v_0}{a}}$$
>
> **Units:** m, m/s, rad, rad/s
> **Meaning:** four conditions for two second-order equations; the vertical velocity of $A$ fixes the rate of rotation, because $C$ cannot move vertically and $A$ is $2a\cos\beta$ to the side of it.

![[attachments/EM-SOL/rb09-iar.svg]]

> [!derivation] Part (b): instantaneous axis of rotation at t = 0
> **Law:** point of zero velocity of a plane motion, from the known velocity of $A$
> **Source:** Notes.pdf, Eq. 9.10; Notes.pdf, Eq. 9.8; [Lecture 7, Slide 9]
>
> $$\begin{aligned}
> \mathbf{AI} &= \frac{\boldsymbol\omega_{B0}\times\mathbf v_0^A}{\omega_{B0}^2} = \frac{\mathbf k_1\times\left(u_0\,\mathbf i_1 + v_0\,\mathbf j_1\right)}{\dot\theta} \quad &\text{(Eq. 9.10 from $A$)} \\
> &= \frac{a}{v_0}\left(u_0\,\mathbf j_1 - v_0\,\mathbf i_1\right) = -a\,\mathbf i_1 + \frac{a\,u_0}{v_0}\,\mathbf j_1 \quad &\text{($\mathbf k_1\times\mathbf i_1 = \mathbf j_1$, $\mathbf k_1\times\mathbf j_1 = -\mathbf i_1$; initial rate, $v_0 \ne 0$)} \\
> \mathbf r_0^A(0) &= a\,\mathbf i_1 + \left(\frac54\,a - \sqrt3\,a\right)\mathbf j_1 \quad &\text{(position of $A$ with $\beta = 2\pi/3$, $x_G = a/2$)} \\
> \mathbf r_0^I &= \mathbf r_0^A + \mathbf{AI} = \left(\frac54\,a - \sqrt3\,a + \frac{a\,u_0}{v_0}\right)\mathbf j_1 \quad &\text{(add)}
> \end{aligned}$$
>
> $$\boxed{\text{axis at } t = 0\text{: the line through } \mathbf r_0^I = a\left(\frac54 - \sqrt3 + \frac{u_0}{v_0}\right)\mathbf j_1 \text{ parallel to } \mathbf k_1}$$
>
> **Units:** $[\mathrm L]$
> **Meaning:** the axis lies on the vertical through $C$, the axis $O_1Y_1$, as it must: $C$ moves horizontally, so the centre of rotation is on the normal to its velocity. If $v_0$ vanishes the plate translates.

#### Part (c): equilibrium at theta = pi/3

> [!derivation] Part (c): position of G and reaction force
> **Law:** equilibrium of a rigid body: zero resultant force and zero moment at rest
> **Source:** Notes.pdf, Eq. 12.24; Notes.pdf, Eq. 12.25; [Lecture 10, Slide 19]
>
> At $\theta$ equal to $\pi/3$ the angle of the half diagonal is $\beta$ equal to $\pi/2$: $C$ is straight above $G$ and $A$ straight below it.
>
> $$\begin{aligned}
> 0 &= -k\left(x_G - a\cos\tfrac{\pi}{2}\right) \ \Rightarrow\ x_G = 0 \quad &\text{(horizontal force equation at rest)} \\
> y_G &= \frac54\,a - a\sin\tfrac{\pi}{2} = \frac a4 \quad &\text{(guide)} \\
> \mathbf r_0^A &= \left(0 - 0\right)\mathbf i_1 + \left(\frac54\,a - 2a\right)\mathbf j_1 = -\frac34\,a\,\mathbf j_1 \quad &\text{(position of $A$)} \\
> \frac{m a^2}{3}\cdot 0 &= ka\left(0 - 0 - 0\right) + N a\cdot 0 \quad &\text{(moment equation: every arm is zero because $\cos\beta = 0$ and $x_G = 0$)} \\
> N &= mg + k\left(\frac54\,a - 2a\right) = mg - \frac34\,ka \quad &\text{(vertical force equation at rest)}
> \end{aligned}$$
>
> $$\boxed{\mathbf r_0^G = \frac a4\,\mathbf j_1, \qquad N\,\mathbf j_1 = \left(mg - \frac34\,ka\right)\mathbf j_1}$$
>
> **Units:** m and N
> **Meaning:** in equilibrium $O_1$, $A$, $G$ and $C$ lie on the vertical axis $O_1Y_1$, so the three forces are vertical and collinear and the moment equation holds for any stiffness. The spring, stretched by $3a/4$, pulls $A$ up; the guide carries the rest of the weight (it pushes up while the stiffness is below $4mg/(3a)$, and must pull down above it).

#### Part (d): small oscillations with G fixed and C released

> [!derivation] Part (d): linearized equation and frequency
> **Law:** moment equation about the fixed point $G$; Taylor expansion to first order about the equilibrium; harmonic oscillator
> **Source:** Notes.pdf, Eq. 12.13; Notes.pdf, Sec. 14.4; Notes.pdf, Eq. 5.6; [Lecture 6, Slide 15]
>
> With $G$ held at its equilibrium position and $C$ free, the only force with a moment about $G$ is the spring; the support at $G$ acts at the pole.
>
> $$\begin{aligned}
> x_A &= -a\cos\beta, \qquad y_A = \frac a4 - a\sin\beta \quad &\text{(G fixed at $(0, a/4)$; A at the other end of the half diagonal)} \\
> y_A\cos\beta - x_A\sin\beta &= \frac a4\cos\beta - a\sin\beta\cos\beta + a\cos\beta\sin\beta = \frac a4\cos\beta \quad &\text{(the products cancel)} \\
> \frac{m a^2}{3}\,\ddot\theta &= \frac{k a^2}{4}\cos\beta \quad &\text{(moment equation about $G$, spring only)} \\
> \cos\beta &= \cos\left(\tfrac{\pi}{2} + \phi\right) = -\sin\phi \approx -\phi \quad &\text{(with $\theta = \pi/3 + \phi$; first order)} \\
> \frac{m a^2}{3}\,\ddot\phi &= -\frac{k a^2}{4}\,\phi \quad &\text{(the second derivative of the constant is zero)} \\
> \ddot\phi + \frac{3k}{4m}\,\phi &= 0 \quad &\text{(divide by the moment of inertia)}
> \end{aligned}$$
>
> $$\boxed{\ddot\phi + \frac{3k}{4m}\,\phi = 0, \qquad \Omega = \sqrt{\frac{3k}{4m}} = \frac{\sqrt3}{2}\sqrt{\frac km} \approx 0.866\,\sqrt{\frac km}}$$
>
> **Units:** $[\mathrm{M\,T^{-2}}]/[\mathrm M] = [\mathrm{T^{-2}}]$; the frequency in rad/s
> **Meaning:** the exact equation is that of a pendulum, with the sine of the perturbation in place of the perturbation; the equilibrium is stable and the small oscillations are harmonic.

### Answers and Checks

| Asked | Answer |
| :--- | :--- |
| (a) Moment of inertia about $G$ | $I_G = \tfrac{ma^2}{3}$ (normal axis); tensor $\tfrac{ma^2}{12}\,\mathrm{diag}(1, 3, 4)$ in $\mathcal B_B$ |
| (b) Equations of motion | $m\ddot x_G + k(x_G - a\cos\beta) = 0$; $ma^2(\tfrac13 + \cos^2\beta)\ddot\theta - ma^2\sin\beta\cos\beta\,\dot\theta^2 = a\cos\beta(mg + \tfrac52 ka - 3ka\sin\beta) - ka\,x_G\sin\beta$, with $\beta = \theta + \pi/6$; reaction $N = mg + k(\tfrac54 a - 2a\sin\beta) + ma(\sin\beta\,\dot\theta^2 - \cos\beta\,\ddot\theta)$ |
| (b) Initial conditions | $x_G = \tfrac a2$, $\dot x_G = u_0 - \tfrac{\sqrt3}{2}v_0$, $\theta = \tfrac{\pi}{2}$, $\dot\theta = \tfrac{v_0}{a}$ |
| (b) Axis at $t = 0$ | normal to the plane through $(0, a(\tfrac54 - \sqrt3 + \tfrac{u_0}{v_0}))$ |
| (c) Equilibrium at $\pi/3$ | $G$ at $(0, \tfrac a4)$; reaction $(mg - \tfrac34 ka)\,\mathbf j_1$ on $C$ |
| (d) Frequency with $G$ fixed, $C$ free | $\Omega = \sqrt{3k/(4m)}$ |

`Problems.pdf` prints no answer for this problem (see [[Problem Set - Rigid Body Official Key]]), so the results are checked by consistency and limiting cases.

> [!derivation] Check: the guide does no work and the energy is conserved
> **Law:** power of a constraint force on a point whose velocity is normal to it; conservation of the mechanical energy
> **Source:** Notes.pdf, Eq. 12.27; Notes.pdf, Eq. 12.33; Notes.pdf, Eq. 12.34; [Lecture 10, Slide 18]
>
> $$\begin{aligned}
> N\,\mathbf j_1\cdot\mathbf v_0^C &= N\left(\mathbf v_0^C\cdot\mathbf j_1\right) = 0 \quad &\text{(the velocity of $C$ is horizontal: kinematics box)} \\
> E &= T_0 + mg\,y_G + \frac12\,k\left(x_A^2 + y_A^2\right) \quad &\text{(weight and spring of zero length are conservative)} \\
> E &= \frac12\,m\,\dot x_G^2 + \frac12\,m a^2\left(\tfrac13 + \cos^2\beta\right)\dot\theta^2 + mg\left(\tfrac54\,a - a\sin\beta\right) + \frac k2\left[\left(x_G - a\cos\beta\right)^2 + \left(\tfrac54\,a - 2a\sin\beta\right)^2\right] \quad &\text{(positions of $G$ and $A$)}
> \end{aligned}$$
>
> $$\boxed{E = \text{constant (a first integral of the two equations of motion)}}$$
>
> **Units:** J
> **Meaning:** differentiating this energy with the chain rule and substituting the two equations of motion gives zero identically (checked symbolically), which confirms the reduced equation of the rotation.

**Limiting cases and consistency:**

* **Without spring.** With zero stiffness the horizontal equation says that $G$ moves at constant horizontal speed, and the rotation equation becomes that of a plate hanging from the sliding point $C$. Linearized about the hanging position ($C$ above $G$), it gives the squared frequency $3g/a$: the weight times the distance $GC$, which is $a$, over the moment of inertia about $G$, $ma^2/3$. That is the known result for a pendulum whose pivot slides freely, with the moment of inertia about $G$ in place of the one about the pivot.
* **Equilibrium alignment.** At the equilibrium of part (c) the four points $O_1$, $A$, $G$ and $C$ are on one vertical line; the statement figure draws the configuration schematically (read from the figure: $G$ appears to the right of $O_1Y_1$), but the horizontal force balance requires the spring to be vertical, which puts $G$ on that axis.
* **Part (d).** Only the part of the spring force due to the segment $O_1G$ has a moment about the fixed $G$ (the part along $GA$ has no arm), so the restoring moment per radian is the stiffness times the length $O_1G$, $a/4$, times the length $GA$, $a$: that is the coefficient $ka^2/4$ found above. It does not depend on $g$, because the weight acts at the fixed point.
* **Dimensions.** Force equations in N, moment equations in N m, frequencies in rad/s.

> [!example] Interactive simulator
> sim: {"archetype": "oscillator-phase", "title": "Small oscillations of the rectangle about its equilibrium (RB-09, part d)", "intro": "Part (d), with unit values m = 1 kg, k = 1 N/m, a = 1 m and g = 9.81 m/s². G is held at its equilibrium position (0, a/4), C is released and the plate turns about G: the oscillator stands for the angle φ = θ − π/3, so the displacement x of the figure and of the readouts is φ in radians, not metres. The default state is the release with the small perturbation φ0 = 0.05 rad and no rate, at t = 0, with no damping (ζ = 0). The rectangle itself is not drawn: the archetype draws a mass on a spring with the same equation.", "params": {"mode": "free", "wn": 0.8660254, "zeta": 0, "x0": 0.05, "v0": 0, "tmax": 20, "extent": 0.08, "m": 1, "k": 1, "a": 1, "g": 9.81}, "defaults": {"t": 0, "zeta": 0}, "readouts": [{"label": "Ω = √(3k / (4m))", "expr": "sqrt(3*k/(4*m))", "unit": "rad/s", "digits": 4}, {"label": "Period 2π/Ω", "expr": "2*pi/wn", "unit": "s", "digits": 4}, {"label": "φ(t) = φ0 cos Ωt", "expr": "x0*cos(wn*t)", "unit": "rad", "digits": 4}, {"label": "θ = π/3 + φ", "expr": "deg(pi/3 + x0*cos(wn*t))", "unit": "deg", "digits": 3}, {"label": "Restoring moment per radian, k a² / 4", "expr": "k*a^2/4", "unit": "N m", "digits": 4}, {"label": "I_G = m a² / 3", "expr": "m*a^2/3", "unit": "kg m²", "digits": 4}, {"label": "Equilibrium of part (c): y_G = a/4", "expr": "a/4", "unit": "m", "digits": 4}, {"label": "Guide reaction of part (c), N = m g − (3/4) k a", "expr": "m*g - 0.75*k*a", "unit": "N", "digits": 4}, {"label": "Initial abscissa of G in part (b), x_G(0) = a/2", "expr": "a/2", "unit": "m", "digits": 4}]}

---

