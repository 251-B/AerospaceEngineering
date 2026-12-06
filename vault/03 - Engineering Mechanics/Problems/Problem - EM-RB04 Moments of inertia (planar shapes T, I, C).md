---
type: problem
subject: Engineering Mechanics
unit: 6
id: rb-04
title: "Problem RB-04: Moments of inertia (planar shapes: T, I, C)"
sources: "sources/cuatrimestre-1/03-engineering-mechanics/problemas/Problems.pdf"
heading_statement: "📌 Problem RB-04: Moments of inertia (planar shapes: T, I, C)"
heading_solution: "Problem RB-04: Moments of inertia (planar shapes: T, I, C)"
tags: [engineering-mechanics, problem, topic-6]
---
# Problem RB-04: Moments of inertia (planar shapes: T, I, C)

## Statement

Consider the following planar shapes (T,I,C shapes). Assuming the figures have uniform surface density $\sigma$, calculate:

![[attachments/EM/T6-RB04-figure.png]]
*Figure: the three planar shapes T, I and C, with the dimensions $w$, $h$ and $t$. Source: Problems.pdf, p. 38.*

* **(a)** the area of each figure and the position of the center of mass $G$. Once you have found it, define axes $x, y$ with origin on $G$.
* **(b)** the moment of inertia relative to the $x$ axis, $I_{Gx}$.
* **(c)** the moment of inertia relative to the $y$ axis, $I_{Gy}$.

What is the value of the product of inertia in $P_{xz,yz}$? Can you infer its value from the geometrical properties of the shapes?

---


## Solution

### Reference Frames, Bases and Degrees of Freedom

* **Physical system:** three homogeneous plates of negligible thickness shaped as the letters T, I and C, with uniform surface density $\sigma$ (mass per unit area, kg/m²).
* **Dimensions (read from the figure):** every horizontal bar has length $w$, every letter has overall height $h$, and every bar, horizontal or vertical, has thickness $t$. The figure does not repeat every dimension on every letter; the three letters are drawn with equal heights and equal bar thicknesses, so the same $h$ and $t$ are used for all of them. The official key makes the same reading for the T.
* **Basis:** for every shape the plate lies in the plane of the paper; $\mathbf i$ is horizontal to the right, $\mathbf j$ vertical upwards and $\mathbf k$ normal to the plate, out of the paper, so that $\{\mathbf i, \mathbf j, \mathbf k\}$ is right-handed. All the frames of one shape share this basis.
* **Frames of the T:** the auxiliary frame $S_O$ has its origin $O$ at the midpoint of the lower edge of the top bar (the frame of the official key); $S_G$ is parallel to it with origin at the centre of mass $G$.
* **Frame of the I:** the letter has two symmetry lines, so the frame $S_G$ is placed directly at their intersection.
* **Frames of the C:** the auxiliary frame $S_{O'}$ has its origin $O'$ at the midpoint of the outer vertical edge (the back of the C, on the left; read from the figure: the C opens to the right); $S_G$ is parallel to it at the centre of mass.
* **Degrees of freedom:** each plate is a rigid body with six degrees of freedom, but no motion is involved: only its mass geometry is asked.
* **Mass element:** dm equals $\sigma$ times dA, with dA the product dx dy in Cartesian coordinates (jacobian 1); every point of a plate has zero third coordinate.

| Datum | Symbol | SI unit |
| :--- | :--- | :--- |
| Length of the horizontal bars | $w$ | m |
| Overall height | $h$ | m |
| Thickness of every bar | $t$ | m |
| Surface density (uniform) | $\sigma$ | kg/m² |

* **Unknowns:** for each shape (a) the area and the centre of mass $G$; (b) the moment of inertia $I_{Gx}$ about the axis $Gx$; (c) the moment of inertia $I_{Gy}$ about the axis $Gy$; and the product of inertia $P_{xz,yz}$ with respect to the planes $Gxz$ and $Gyz$.

### Change of Basis, Position Vectors and Constraint Kinematics

No rotation of the basis is needed: every frame of a shape has the basis $\{\mathbf i, \mathbf j, \mathbf k\}$. The only operation between frames is a translation of the origin from an auxiliary point to $G$, handled with Steiner's theorem, written once here in components for a translation in the plane of the plate.

> [!derivation] Steiner's theorem for a translation in the plane of the plate
> **Law:** Steiner's theorem; components of the tensor of inertia
> **Source:** Notes.pdf, Eq. 10.48; Notes.pdf, Eq. 10.36; Notes.pdf, Eq. 10.37; Notes.pdf, Eq. 10.38
>
> Let the centre of mass have the position vector $\mathbf r_O^G$ with components $x_G$, $y_G$ and zero along $\mathbf k$ in the frame with origin $O$.
>
> $$\begin{aligned}
> \bar{\bar I}_O &= \bar{\bar I}_G + m\left[(\mathbf r_O^G)^2\,U - \mathbf r_O^G\otimes\mathbf r_O^G\right] \quad &\text{(Steiner's theorem, Eq. 10.48; both tensors in the same basis)} \\
> (\mathbf r_O^G)^2\,U &= \begin{bmatrix} x_G^2+y_G^2 & 0 & 0 \cr 0 & x_G^2+y_G^2 & 0 \cr 0 & 0 & x_G^2+y_G^2 \end{bmatrix} \quad &\text{(squared modulus times the unit tensor, Eq. 10.36, third component zero)} \\
> \mathbf r_O^G\otimes\mathbf r_O^G &= \begin{bmatrix} x_G^2 & x_G y_G & 0 \cr x_G y_G & y_G^2 & 0 \cr 0 & 0 & 0 \end{bmatrix} \quad &\text{(dyad, Eq. 10.37, third component zero)} \\
> (\mathbf r_O^G)^2\,U - \mathbf r_O^G\otimes\mathbf r_O^G &= \begin{bmatrix} y_G^2 & -x_G y_G & 0 \cr -x_G y_G & x_G^2 & 0 \cr 0 & 0 & x_G^2+y_G^2 \end{bmatrix} \quad &\text{(subtract element by element)} \\
> I_{Ox} &= I_{Gx} + m\,y_G^2 \quad &\text{(element 11; Eq. 10.38 puts $I_x$ there)} \\
> I_{Oy} &= I_{Gy} + m\,x_G^2 \quad &\text{(element 22)} \\
> -P^O_{xz,yz} &= -P^G_{xz,yz} - m\,x_G\,y_G \quad &\text{(element 12; Eq. 10.38 puts minus the product there)} \\
> P^O_{xz,yz} &= P^G_{xz,yz} + m\,x_G\,y_G \quad &\text{(change the sign of both sides)}
> \end{aligned}$$
>
> $$\boxed{I_{Gx} = I_{Ox} - m\,y_G^2, \qquad I_{Gy} = I_{Oy} - m\,x_G^2, \qquad P^G_{xz,yz} = P^O_{xz,yz} - m\,x_G\,y_G}$$
>
> **Units:** every term in $[\mathrm M][\mathrm L^2]$, kg·m²
> **Meaning:** the moment about an axis through $O$ exceeds the moment about the parallel axis through $G$ by the mass times the squared distance between the two axes: $y_G$ for the axes parallel to $\mathbf i$, $x_G$ for the axes parallel to $\mathbf j$. The moment about a central axis is therefore the smallest of its family.

### Center of Mass and Inertia Tensor

#### Shape T

The T is the union of two rectangles in $S_O$: the top bar, with abscissa between minus and plus half of $w$ and ordinate between 0 and $t$; and the stem, with abscissa between minus and plus half of $t$ and ordinate between minus $(h-t)$ and 0.

![[attachments/EM-SOL/rb04-t-shape.svg]]

> [!derivation] Area and centre of mass of the T
> **Law:** total mass and centre of mass as zeroth and first moments of the mass distribution; the centre of mass lies on a plane of symmetry
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.7; Notes.pdf, Eq. 10.8; Notes.pdf, Sec. 10.3; Problems.pdf, p. 38
>
> $$\begin{aligned}
> A_T &= \int_{-w/2}^{w/2}\!\int_0^{t} dy\,dx + \int_{-t/2}^{t/2}\!\int_{-(h-t)}^{0} dy\,dx \quad &\text{(area of the two rectangles, $dA = dx\,dy$)} \\
> &= \big[x\big]_{-w/2}^{w/2}\big[y\big]_0^{t} + \big[x\big]_{-t/2}^{t/2}\big[y\big]_{-(h-t)}^{0} \quad &\text{(constant limits: the double integrals split; antiderivative of 1)} \\
> &= \Big(\tfrac w2 + \tfrac w2\Big)(t - 0) + \Big(\tfrac t2 + \tfrac t2\Big)\big(0 + (h-t)\big) \quad &\text{(Barrow's rule, both limits)} \\
> &= t\,(w + h - t) \quad &\text{(multiply and take the common factor $t$)} \\
> m &= \sigma\,t\,(w + h - t) \quad &\text{(Eq. 10.6 with $dm = \sigma\,dA$ and constant $\sigma$)} \\
> x_G &= 0 \quad &\text{(the plane $Oyz$ is a plane of symmetry of the T: $G$ lies on it, Sec. 10.3)} \\
> m\,y_G &= \sigma\int_{-w/2}^{w/2}\!\int_0^{t} y\,dy\,dx + \sigma\int_{-t/2}^{t/2}\!\int_{-(h-t)}^{0} y\,dy\,dx \quad &\text{(first moment, second component of Eq. 10.7)} \\
> &= \sigma\,w\Big[\tfrac{y^2}{2}\Big]_0^{t} + \sigma\,t\Big[\tfrac{y^2}{2}\Big]_{-(h-t)}^{0} \quad &\text{(the $x$ integrals give $w$ and $t$ as above; antiderivative of $y$)} \\
> &= \sigma\,w\Big(\tfrac{t^2}{2} - 0\Big) + \sigma\,t\Big(0 - \tfrac{(h-t)^2}{2}\Big) \quad &\text{(Barrow's rule, both limits)} \\
> &= \tfrac{\sigma\,t}{2}\big[w\,t - (h-t)^2\big] \quad &\text{(common factor)} \\
> y_G &= \frac{w\,t - (h-t)^2}{2\,(w + h - t)} \quad &\text{(divide by the mass; $\sigma\,t$ cancels)}
> \end{aligned}$$
>
> $$\boxed{A_T = t\,(w+h-t), \qquad m = \sigma\,t\,(w+h-t), \qquad \mathbf r_O^G = \frac{w\,t - (h-t)^2}{2\,(w+h-t)}\,\mathbf j}$$
>
> **Units:** area $[\mathrm L^2]$; $y_G$ is $[\mathrm L^2]/[\mathrm L] = [\mathrm L]$
> **Meaning:** $G$ is on the vertical symmetry line. It lies above the lower edge of the top bar when the first moment of the bar, proportional to $w\,t$, beats that of the stem, proportional to the square of $h-t$, and below it otherwise.

> [!derivation] Moment of inertia of the T about the axis Gx
> **Law:** moment of inertia about a coordinate axis; Steiner's theorem for the parallel axis
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.48; Notes.pdf, Sec. 10.8
>
> $$\begin{aligned}
> I_{Ox} &= \int (y^2 + z^2)\,dm \quad &\text{(Eq. 10.11, axis $Ox$)} \\
> &= \sigma\int_{-w/2}^{w/2}\!\int_0^{t} y^2\,dy\,dx + \sigma\int_{-t/2}^{t/2}\!\int_{-(h-t)}^{0} y^2\,dy\,dx \quad &\text{(the plate has zero third coordinate; two rectangles)} \\
> &= \sigma\,w\Big[\tfrac{y^3}{3}\Big]_0^{t} + \sigma\,t\Big[\tfrac{y^3}{3}\Big]_{-(h-t)}^{0} \quad &\text{(the $x$ integrals give $w$ and $t$; antiderivative of $y^2$)} \\
> &= \sigma\,w\Big(\tfrac{t^3}{3} - 0\Big) + \sigma\,t\Big(0 - \tfrac{-(h-t)^3}{3}\Big) \quad &\text{(Barrow's rule; the cube of a negative number is negative)} \\
> &= \tfrac{\sigma}{3}\big[w\,t^3 + t\,(h-t)^3\big] \quad &\text{(common factor)} \\
> I_{Gx} &= I_{Ox} - m\,y_G^2 \quad &\text{(Steiner: the axes $Ox$ and $Gx$ are parallel, at the distance $y_G$)} \\
> &= \tfrac{\sigma}{3}\big[w\,t^3 + t\,(h-t)^3\big] - \sigma\,t\,(w+h-t)\,\frac{\big[w\,t - (h-t)^2\big]^2}{4\,(w+h-t)^2} \quad &\text{(substitute the mass and the ordinate of $G$)} \\
> &= \sigma\,t\,\frac{4\,(w+h-t)\big[w\,t^2 + (h-t)^3\big] - 3\big[w\,t - (h-t)^2\big]^2}{12\,(w+h-t)} \quad &\text{(common denominator)} \\
> &= \sigma\,t\,\frac{4\,(w+a)\big(w\,t^2 + a^3\big) - 3\big(w\,t - a^2\big)^2}{12\,(w+h-t)} \quad &\text{(set $a = h - t$)} \\
> &= \sigma\,t\,\frac{4w^2t^2 + 4wa^3 + 4awt^2 + 4a^4 - 3w^2t^2 + 6wta^2 - 3a^4}{12\,(w+h-t)} \quad &\text{(expand both products in the numerator)} \\
> &= \sigma\,t\,\frac{(h-t)^4 + 4w(h-t)^3 + 6wt(h-t)^2 + 4wt^2(h-t) + w^2t^2}{12\,(w+h-t)} \quad &\text{(collect like terms and restore $a = h - t$)}
> \end{aligned}$$
>
> $$\boxed{I_{Gx}^{T} = \frac{\sigma}{3}\big[w\,t^3 + t\,(h-t)^3\big] - m\,y_G^2 = \frac{\sigma\,t\,\big[(h-t)^4 + 4w(h-t)^3 + 6wt(h-t)^2 + 4wt^2(h-t) + w^2t^2\big]}{12\,(w+h-t)}}$$
>
> **Units:** $[\mathrm M\,\mathrm L^{-2}][\mathrm L^4] = [\mathrm M\,\mathrm L^2]$ in every term
> **Meaning:** the bar and the stem first contribute their second moments about the line $Ox$; moving the axis to $G$ removes the mass times the squared distance, which makes the result the smallest moment about a horizontal axis.

> [!derivation] Moment of inertia of the T about the axis Gy
> **Law:** moment of inertia about a coordinate axis
> **Source:** Notes.pdf, Eq. 10.11
>
> The abscissa of $G$ is zero, so the axis $Gy$ is the same line as $Oy$ and no translation is needed.
>
> $$\begin{aligned}
> I_{Gy} &= \int (x^2 + z^2)\,dm \quad &\text{(Eq. 10.11, axis $Gy$)} \\
> &= \sigma\int_0^{t}\!\int_{-w/2}^{w/2} x^2\,dx\,dy + \sigma\int_{-(h-t)}^{0}\!\int_{-t/2}^{t/2} x^2\,dx\,dy \quad &\text{(zero third coordinate; two rectangles)} \\
> &= \sigma\,t\Big[\tfrac{x^3}{3}\Big]_{-w/2}^{w/2} + \sigma\,(h-t)\Big[\tfrac{x^3}{3}\Big]_{-t/2}^{t/2} \quad &\text{(the $y$ integrals give $t$ and $h-t$; antiderivative of $x^2$)} \\
> &= \sigma\,t\Big(\tfrac{w^3}{24} + \tfrac{w^3}{24}\Big) + \sigma\,(h-t)\Big(\tfrac{t^3}{24} + \tfrac{t^3}{24}\Big) \quad &\text{(Barrow's rule, both limits)} \\
> &= \tfrac{\sigma\,t}{12}\big[w^3 + (h-t)\,t^2\big] \quad &\text{(add and take the common factor)}
> \end{aligned}$$
>
> $$\boxed{I_{Gy}^{T} = \frac{\sigma\,t}{12}\big[w^3 + (h-t)\,t^2\big]}$$
>
> **Units:** $[\mathrm M\,\mathrm L^{-2}][\mathrm L^4] = [\mathrm M\,\mathrm L^2]$
> **Meaning:** the wide top bar dominates: its contribution grows with the cube of $w$, while the narrow stem adds only the cube of $t$ times its length.

> [!derivation] Products of inertia of the T
> **Law:** definition of the products of inertia; a product of inertia vanishes when one of its planes is a plane of symmetry
> **Source:** Notes.pdf, Eq. 10.15; Notes.pdf, Sec. 10.4; Notes.pdf, Eq. 10.38
>
> In $S_G$ the ordinate of a point is its ordinate in $S_O$ minus $y_G$.
>
> $$\begin{aligned}
> P^G_{xy,xz} &= \int z\,(y - y_G)\,dm \quad &\text{(Eq. 10.15)} \\
> &= 0 \quad &\text{(every point of the plate has zero third coordinate)} \\
> P^G_{xy,yz} &= \int z\,x\,dm = 0 \quad &\text{(same reason)} \\
> P^G_{xz,yz} &= \sigma\int_0^{t}\!(y-y_G)\,dy\int_{-w/2}^{w/2} x\,dx + \sigma\int_{-(h-t)}^{0}\!(y-y_G)\,dy\int_{-t/2}^{t/2} x\,dx \quad &\text{(Eq. 10.15; the double integrals split)} \\
> \int_{-w/2}^{w/2} x\,dx &= \Big[\tfrac{x^2}{2}\Big]_{-w/2}^{w/2} = \tfrac{w^2}{8} - \tfrac{w^2}{8} = 0 \quad &\text{(antiderivative and Barrow's rule; likewise for the stem)} \\
> P^G_{xz,yz} &= 0 \quad &\text{(both terms carry a vanishing factor)} \\
> I_{Gz} &= \int \big[x^2 + (y-y_G)^2\big]\,dm = I_{Gy} + I_{Gx} \quad &\text{(Eq. 10.11 about $Gz$ with zero third coordinate)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G^{T} = \begin{bmatrix} I_{Gx}^{T} & 0 & 0 \cr 0 & I_{Gy}^{T} & 0 \cr 0 & 0 & I_{Gx}^{T} + I_{Gy}^{T} \end{bmatrix}, \qquad P^G_{xz,yz} = 0}$$
>
> **Units:** every element in $[\mathrm M\,\mathrm L^2]$
> **Meaning:** the plane $Gyz$ is a plane of symmetry of the T (each point with abscissa $x$ has a twin with abscissa $-x$ and the same ordinate), so the products that involve it vanish, as Sec. 10.4 states; the products that involve the plane $Gxy$ vanish because the plate lies in it. The axes $Gx$, $Gy$, $Gz$ are principal axes.

#### Shape I

The I is the union of three rectangles in $S_G$: the top bar (abscissa between minus and plus half of $w$, ordinate between half of $h$ minus $t$ and half of $h$), the bottom bar (its mirror image in the plane $Gxz$) and the stem (abscissa between minus and plus half of $t$, ordinate between minus and plus the quantity half of $h$ minus $t$).

![[attachments/EM-SOL/rb04-i-shape.svg]]

> [!derivation] Area and centre of mass of the I
> **Law:** total mass; the centre of mass lies on every plane of symmetry
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Sec. 10.3; Problems.pdf, p. 38
>
> $$\begin{aligned}
> A_I &= 2\int_{-w/2}^{w/2}\!\int_{h/2-t}^{h/2} dy\,dx + \int_{-t/2}^{t/2}\!\int_{-(h/2-t)}^{h/2-t} dy\,dx \quad &\text{(two equal bars and the stem, $dA = dx\,dy$)} \\
> &= 2\,\big[x\big]_{-w/2}^{w/2}\big[y\big]_{h/2-t}^{h/2} + \big[x\big]_{-t/2}^{t/2}\big[y\big]_{-(h/2-t)}^{h/2-t} \quad &\text{(antiderivative of 1)} \\
> &= 2\,w\,t + t\,(h - 2t) \quad &\text{(Barrow's rule, both limits)} \\
> m &= \sigma\,t\,(2w + h - 2t) \quad &\text{(Eq. 10.6 with constant $\sigma$)} \\
> x_G &= 0 \quad &\text{(the plane $Gyz$ is a plane of symmetry, Sec. 10.3)} \\
> y_G &= 0 \quad &\text{(the plane $Gxz$ is a plane of symmetry, Sec. 10.3)}
> \end{aligned}$$
>
> $$\boxed{A_I = 2\,w\,t + t\,(h-2t), \qquad m = \sigma\,t\,(2w + h - 2t), \qquad G \text{ at the centre of the letter}}$$
>
> **Units:** $[\mathrm L^2]$ for the area, $[\mathrm M]$ for the mass
> **Meaning:** the two symmetry lines of the letter meet at its geometric centre, which is therefore $G$; no integral of first moments is needed.

> [!derivation] Moments of inertia of the I about Gx and Gy
> **Law:** moment of inertia about a coordinate axis
> **Source:** Notes.pdf, Eq. 10.11
>
> $$\begin{aligned}
> I_{Gx} &= \sigma\int y^2\,dA \quad &\text{(Eq. 10.11 with zero third coordinate)} \\
> &= \sigma\,w\Big[\tfrac{y^3}{3}\Big]_{h/2-t}^{h/2} + \sigma\,w\Big[\tfrac{y^3}{3}\Big]_{-h/2}^{-(h/2-t)} + \sigma\,t\Big[\tfrac{y^3}{3}\Big]_{-(h/2-t)}^{h/2-t} \quad &\text{(top bar, bottom bar, stem; the $x$ integrals give $w$, $w$, $t$)} \\
> &= \tfrac{\sigma w}{3}\Big[\tfrac{h^3}{8} - \big(\tfrac h2 - t\big)^3\Big] + \tfrac{\sigma w}{3}\Big[-\big(\tfrac h2 - t\big)^3 + \tfrac{h^3}{8}\Big] + \tfrac{\sigma t}{3}\,2\big(\tfrac h2 - t\big)^3 \quad &\text{(Barrow's rule, both limits each time)} \\
> &= \tfrac{\sigma}{3}\Big[\tfrac{w\,h^3}{4} - 2\,(w - t)\big(\tfrac h2 - t\big)^3\Big] \quad &\text{(collect the terms)} \\
> &= \tfrac{\sigma}{12}\big[w\,h^3 - (w - t)(h - 2t)^3\big] \quad &\text{(the cube of half of $h-2t$ is the cube of $h-2t$ over 8)} \\
> I_{Gy} &= \sigma\int x^2\,dA \quad &\text{(Eq. 10.11 with zero third coordinate)} \\
> &= 2\,\sigma\,t\Big[\tfrac{x^3}{3}\Big]_{-w/2}^{w/2} + \sigma\,(h-2t)\Big[\tfrac{x^3}{3}\Big]_{-t/2}^{t/2} \quad &\text{(the $y$ integrals give $t$, $t$ and $h-2t$)} \\
> &= 2\,\sigma\,t\,\tfrac{w^3}{12} + \sigma\,(h-2t)\,\tfrac{t^3}{12} \quad &\text{(Barrow's rule: each bracket is twice the cube of the half width over 3)} \\
> &= \tfrac{\sigma}{12}\big[2\,t\,w^3 + (h-2t)\,t^3\big] \quad &\text{(common factor)}
> \end{aligned}$$
>
> $$\boxed{I_{Gx}^{I} = \frac{\sigma}{12}\big[w\,h^3 - (w-t)(h-2t)^3\big], \qquad I_{Gy}^{I} = \frac{\sigma}{12}\big[2\,t\,w^3 + (h-2t)\,t^3\big]}$$
>
> **Units:** $[\mathrm M\,\mathrm L^{-2}][\mathrm L^4] = [\mathrm M\,\mathrm L^2]$
> **Meaning:** about $Gx$ the I behaves as the full rectangle $w$ by $h$ minus the two empty rectangles beside the stem, of total width $w-t$ and height $h-2t$; the bars, far from the axis, carry most of the moment, which is why I-beams resist bending so well.

> [!derivation] Products of inertia of the I
> **Law:** a product of inertia vanishes when one of its planes is a plane of symmetry
> **Source:** Notes.pdf, Eq. 10.15; Notes.pdf, Sec. 10.4
>
> $$\begin{aligned}
> P^G_{xy,xz} &= \int z\,y\,dm = 0 \quad &\text{(zero third coordinate)} \\
> P^G_{xy,yz} &= \int z\,x\,dm = 0 \quad &\text{(zero third coordinate)} \\
> P^G_{xz,yz} &= \sigma\int x\,y\,dA = 0 \quad &\text{(each rectangle is symmetric in $x$: $\int x\,dx$ between opposite limits is zero)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G^{I} = \begin{bmatrix} I_{Gx}^{I} & 0 & 0 \cr 0 & I_{Gy}^{I} & 0 \cr 0 & 0 & I_{Gx}^{I} + I_{Gy}^{I} \end{bmatrix}, \qquad P^G_{xz,yz} = 0}$$
>
> **Units:** every element in $[\mathrm M\,\mathrm L^2]$
> **Meaning:** both planes $Gxz$ and $Gyz$ are planes of symmetry of the I; either of them alone is enough to cancel the product $P_{xz,yz}$.

#### Shape C

The C is the union of three rectangles in $S_{O'}$: the top bar (abscissa between 0 and $w$, ordinate between half of $h$ minus $t$ and half of $h$), the bottom bar (its mirror image in the plane $O'xz$) and the back (abscissa between 0 and $t$, ordinate between minus and plus the quantity half of $h$ minus $t$).

![[attachments/EM-SOL/rb04-c-shape.svg]]

> [!derivation] Area and centre of mass of the C
> **Law:** total mass and first moment of the mass distribution; the centre of mass lies on a plane of symmetry
> **Source:** Notes.pdf, Eq. 10.6; Notes.pdf, Eq. 10.7; Notes.pdf, Eq. 10.8; Notes.pdf, Sec. 10.3; Problems.pdf, p. 38
>
> $$\begin{aligned}
> A_C &= 2\,\big[x\big]_0^{w}\big[y\big]_{h/2-t}^{h/2} + \big[x\big]_0^{t}\big[y\big]_{-(h/2-t)}^{h/2-t} \quad &\text{(two bars and the back; antiderivative of 1)} \\
> &= 2\,w\,t + t\,(h-2t) \quad &\text{(Barrow's rule, both limits)} \\
> m &= \sigma\,t\,(2w + h - 2t) \quad &\text{(Eq. 10.6 with constant $\sigma$)} \\
> y_G &= 0 \quad &\text{(the plane $O'xz$ is a plane of symmetry of the C, Sec. 10.3)} \\
> m\,x_G &= 2\,\sigma\,t\int_0^{w} x\,dx + \sigma\,(h-2t)\int_0^{t} x\,dx \quad &\text{(first moment, Eq. 10.7; the $y$ integrals give $t$, $t$ and $h-2t$)} \\
> &= 2\,\sigma\,t\Big[\tfrac{x^2}{2}\Big]_0^{w} + \sigma\,(h-2t)\Big[\tfrac{x^2}{2}\Big]_0^{t} \quad &\text{(antiderivative of $x$)} \\
> &= \sigma\,t\,w^2 + \sigma\,(h-2t)\,\tfrac{t^2}{2} \quad &\text{(Barrow's rule, lower limit zero)} \\
> x_G &= \frac{2\,w^2 + t\,(h-2t)}{2\,(2w + h - 2t)} \quad &\text{(divide by the mass; $\sigma\,t$ cancels)}
> \end{aligned}$$
>
> $$\boxed{A_C = 2\,w\,t + t\,(h-2t), \qquad m = \sigma\,t\,(2w+h-2t), \qquad \mathbf r_{O'}^G = \frac{2\,w^2 + t\,(h-2t)}{2\,(2w+h-2t)}\,\mathbf i}$$
>
> **Units:** $x_G$ is $[\mathrm L^2]/[\mathrm L] = [\mathrm L]$
> **Meaning:** $G$ is on the horizontal symmetry line, between the back and the middle of the bars; it does not lie on the plate when the bars are thin and long.

> [!derivation] Moments of inertia of the C about Gx and Gy
> **Law:** moment of inertia about a coordinate axis; Steiner's theorem for the parallel axis
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.48; Notes.pdf, Sec. 10.8
>
> The ordinate of $G$ is zero, so the axis $Gx$ is the same line as $O'x$.
>
> $$\begin{aligned}
> I_{Gx} &= \sigma\,w\Big[\tfrac{y^3}{3}\Big]_{h/2-t}^{h/2} + \sigma\,w\Big[\tfrac{y^3}{3}\Big]_{-h/2}^{-(h/2-t)} + \sigma\,t\Big[\tfrac{y^3}{3}\Big]_{-(h/2-t)}^{h/2-t} \quad &\text{(Eq. 10.11; the $x$ integrals give $w$, $w$, $t$)} \\
> &= \tfrac{\sigma}{12}\big[w\,h^3 - (w-t)(h-2t)^3\big] \quad &\text{(Barrow's rule and the same collection of terms as for the I)} \\
> I_{O'y} &= 2\,\sigma\,t\Big[\tfrac{x^3}{3}\Big]_0^{w} + \sigma\,(h-2t)\Big[\tfrac{x^3}{3}\Big]_0^{t} \quad &\text{(Eq. 10.11 about $O'y$; the $y$ integrals give $t$, $t$, $h-2t$)} \\
> &= \tfrac{\sigma}{3}\big[2\,t\,w^3 + (h-2t)\,t^3\big] \quad &\text{(Barrow's rule, lower limit zero)} \\
> I_{Gy} &= I_{O'y} - m\,x_G^2 \quad &\text{(Steiner: the axes $O'y$ and $Gy$ are parallel, at the distance $x_G$)} \\
> &= \tfrac{\sigma t}{3}\big[2\,w^3 + (h-2t)\,t^2\big] - \sigma\,t\,(2w+h-2t)\,\frac{\big[2w^2 + t(h-2t)\big]^2}{4\,(2w+h-2t)^2} \quad &\text{(substitute the mass and the abscissa of $G$)} \\
> &= \sigma\,t\,\frac{4\,(2w+h-2t)\big[2w^3 + (h-2t)t^2\big] - 3\big[2w^2 + t(h-2t)\big]^2}{12\,(2w+h-2t)} \quad &\text{(common denominator)} \\
> &= \sigma\,t\,\frac{4\,(2w+b)\big(2w^3 + b\,t^2\big) - 3\big(2w^2 + b\,t\big)^2}{12\,(2w+h-2t)} \quad &\text{(set $b = h - 2t$)} \\
> &= \sigma\,t\,\frac{16w^4 + 8bwt^2 + 8bw^3 + 4b^2t^2 - 12w^4 - 12bw^2t - 3b^2t^2}{12\,(2w+h-2t)} \quad &\text{(expand both products in the numerator)} \\
> &= \sigma\,t\,\frac{4w^4 + 8(h-2t)w^3 - 12(h-2t)w^2t + 8(h-2t)wt^2 + (h-2t)^2t^2}{12\,(2w+h-2t)} \quad &\text{(collect like terms and restore $b = h - 2t$)}
> \end{aligned}$$
>
> $$\boxed{I_{Gx}^{C} = \frac{\sigma}{12}\big[w\,h^3 - (w-t)(h-2t)^3\big], \qquad I_{Gy}^{C} = \frac{\sigma}{3}\big[2\,t\,w^3 + (h-2t)\,t^3\big] - m\,x_G^2}$$
>
> **Units:** $[\mathrm M\,\mathrm L^2]$ in every term
> **Meaning:** about the horizontal axis the C equals the I: sliding a bar sideways does not change any ordinate, and $I_{Gx}$ depends only on the ordinates. About the vertical axis the C is less compact than the I, because its bars sit on one side of the back instead of being centred on it.

> [!derivation] Products of inertia of the C
> **Law:** a product of inertia vanishes when one of its planes is a plane of symmetry; Steiner's theorem for products
> **Source:** Notes.pdf, Eq. 10.15; Notes.pdf, Sec. 10.4; Notes.pdf, Eq. 10.48
>
> $$\begin{aligned}
> P^G_{xy,xz} &= \int z\,y\,dm = 0 \quad &\text{(zero third coordinate)} \\
> P^G_{xy,yz} &= \int z\,(x - x_G)\,dm = 0 \quad &\text{(zero third coordinate)} \\
> P^G_{xz,yz} &= \sigma\int (x - x_G)\,y\,dA \quad &\text{(Eq. 10.15 in $S_G$)} \\
> \int_{h/2-t}^{h/2} y\,dy + \int_{-h/2}^{-(h/2-t)} y\,dy &= \Big[\tfrac{y^2}{2}\Big]_{h/2-t}^{h/2} + \Big[\tfrac{y^2}{2}\Big]_{-h/2}^{-(h/2-t)} = 0 \quad &\text{(Barrow: the two brackets are opposite; the bars share the same $x$ integral)} \\
> \int_{-(h/2-t)}^{h/2-t} y\,dy &= 0 \quad &\text{(back: symmetric limits)} \\
> P^G_{xz,yz} &= 0 \quad &\text{(sum of the three rectangles)}
> \end{aligned}$$
>
> $$\boxed{\bar{\bar I}_G^{C} = \begin{bmatrix} I_{Gx}^{C} & 0 & 0 \cr 0 & I_{Gy}^{C} & 0 \cr 0 & 0 & I_{Gx}^{C} + I_{Gy}^{C} \end{bmatrix}, \qquad P^G_{xz,yz} = 0}$$
>
> **Units:** every element in $[\mathrm M\,\mathrm L^2]$
> **Meaning:** for the C the plane of symmetry is $Gxz$ (each point at ordinate $y$ has a twin at $-y$), not $Gyz$; one plane of symmetry is enough to cancel $P_{xz,yz}$. The product with respect to $O'$ is also zero, because the Steiner correction is the mass times the product of the two coordinates of $G$ and the ordinate of $G$ is zero.

### Linear Momentum, Angular Momentum and Kinetic Energy

This section does not apply: the plates are not moving, and only their mass geometry is asked.

### Free-Body Diagram and Equations of Motion

This section does not apply: no force acts in the statement and no equation of motion is written.

### Answers and Checks

| Asked | T | I | C |
| :--- | :--- | :--- | :--- |
| Area | $t(w+h-t)$ | $2wt + t(h-2t)$ | $2wt + t(h-2t)$ |
| Centre of mass | on the symmetry line, at $\frac{wt-(h-t)^2}{2(w+h-t)}$ above the lower edge of the top bar | centre of the letter | on the symmetry line, at $\frac{2w^2+t(h-2t)}{2(2w+h-2t)}$ from the back |
| $I_{Gx}$ | $\frac{\sigma}{3}[wt^3+t(h-t)^3] - m y_G^2$ | $\frac{\sigma}{12}[wh^3-(w-t)(h-2t)^3]$ | $\frac{\sigma}{12}[wh^3-(w-t)(h-2t)^3]$ |
| $I_{Gy}$ | $\frac{\sigma t}{12}[w^3+(h-t)t^2]$ | $\frac{\sigma}{12}[2tw^3+(h-2t)t^3]$ | $\frac{\sigma}{3}[2tw^3+(h-2t)t^3] - m x_G^2$ |
| $P_{xz,yz}$ | 0 (plane $Gyz$ of symmetry) | 0 (planes $Gxz$ and $Gyz$ of symmetry) | 0 (plane $Gxz$ of symmetry) |

The masses are $\sigma$ times the areas; the moments about $Gz$ are the sums of the moments about $Gx$ and $Gy$, and all the products of inertia vanish, so $Gx$, $Gy$, $Gz$ are principal axes of each plate. The product of inertia can be inferred from the geometry without any integral: each letter has a symmetry line in its plane, and the plane through that line normal to the plate is one of the two planes of $P_{xz,yz}$.

**Check against the official key:** the key (Problems.pdf, p. 77) uses the same auxiliary frame for the T (vertical axis on the symmetry line, horizontal axis on the lower edge of the top bar). It prints the same position of $G$, the moment about $Gx$ as one third of $\sigma$ times the bracket with $w\,t^3$ and $(h-t)^3\,t$ minus $m\,r^2$, with $r$ the opposite of the ordinate of $G$ (the square removes the sign, so this is the Steiner line of the box above), the same moment about $Gy$, and a zero product of inertia. All four coincide with the results above. The key prints nothing for the I and the C, which are checked below.

**Limiting cases and consistency:**

> [!derivation] Check: the letters collapse into one rectangle, and thin walls
> **Law:** moments of inertia of the limiting shapes, from the results above
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.24; Notes.pdf, Eq. 10.25
>
> With bars as long as they are thick, each letter becomes one rectangle of width $t$ and height $h$, centred at its middle.
>
> $$\begin{aligned}
> y_G^{T}\big|_{w=t} &= \frac{t^2 - (h-t)^2}{2h} = t - \tfrac h2 \quad &\text{(difference of squares; this is the middle of the rectangle from $-(h-t)$ to $t$)} \\
> I_{Gx}^{T}\big|_{w=t} &= \frac{\sigma\,t\,\big[(h-t) + t\big]^4}{12\,h} = \frac{\sigma\,t\,h^3}{12} \quad &\text{(the numerator becomes the binomial expansion of the fourth power)} \\
> I_{Gx}^{I}\big|_{w=t} &= I_{Gx}^{C}\big|_{w=t} = \frac{\sigma\,t\,h^3}{12} \quad &\text{(the bracket with $w-t$ vanishes)} \\
> I_{Gy}^{T}\big|_{w=t} &= I_{Gy}^{I}\big|_{w=t} = \frac{\sigma\,h\,t^3}{12} \quad &\text{(substitute and add)} \\
> x_G^{C}\big|_{w=t} &= \frac{2t^2 + th - 2t^2}{2h} = \frac t2, \qquad I_{Gy}^{C}\big|_{w=t} = \frac{\sigma\,t\,t^2h^2}{12\,h} = \frac{\sigma\,h\,t^3}{12} \quad &\text{(the numerator becomes the square of $t(2t + h - 2t)$)} \\
> I_{Gx}^{I} &\approx \frac{\sigma\,t\,h^3}{12} + 2\,(\sigma\,w\,t)\Big(\frac h2\Big)^2 \quad &\text{(thin walls: keep the terms linear in $t$; stem plus two bars at the distance half of $h$)}
> \end{aligned}$$
>
> $$\boxed{\text{all three letters give } \frac{\sigma\,t\,h^3}{12} \text{ and } \frac{\sigma\,h\,t^3}{12} \text{ when } w \to t}$$
>
> **Units:** $[\mathrm M\,\mathrm L^2]$
> **Meaning:** the limits are the central moments of a rectangle (the form of Eqs. 10.25 and 10.26 of the notes, with mass $\sigma t h$), so the three general results are consistent; in the thin-walled I the bars act as two point masses at the distance half of $h$ from the axis, plus the stem as a slender bar.

> [!derivation] Check: ordering of the C and I moments about Gy
> **Law:** direct subtraction of the two closed-form moments about $Gy$
> **Source:** Notes.pdf, Eq. 10.11; Notes.pdf, Eq. 10.48
>
> Write $b$ for the back height $h - 2t$ (positive for any proper letter C or I).
>
> $$\begin{aligned}
> I_{Gy}^{I} &= \frac{\sigma\,t}{12}\big(2w^3 + b\,t^2\big) = \frac{\sigma\,t\,(2w + b)(2w^3 + b\,t^2)}{12\,(2w + b)} \quad &\text{(common denominator $12(2w + b)$)} \\
> (2w + b)(2w^3 + b\,t^2) &= 4w^4 + 2bwt^2 + 2bw^3 + b^2t^2 \quad &\text{(expand the numerator of the I)} \\
> I_{Gy}^{C} - I_{Gy}^{I} &= \frac{\sigma\,t}{12\,(2w + b)}\Big[\big(4w^4 + 8bw^3 - 12bw^2t + 8bwt^2 + b^2t^2\big) - \big(4w^4 + 2bw^3 + 2bwt^2 + b^2t^2\big)\Big] \quad &\text{(subtract)} \\
> &= \frac{\sigma\,t}{12\,(2w + b)}\big(6bw^3 - 12bw^2t + 6bwt^2\big) = \frac{\sigma\,t\,6bw\,(w - t)^2}{12\,(2w + b)} \quad &\text{(collect like terms and factor $6bw(w - t)^2$)} \\
> &= \frac{\sigma\,t\,w\,(h - 2t)(w - t)^2}{2\,(2w + h - 2t)} \ge 0 \quad &\text{(simplify and restore $b = h - 2t$)}
> \end{aligned}$$
>
> $$\boxed{I_{Gy}^{C} - I_{Gy}^{I} = \frac{\sigma\,t\,w\,(h - 2t)(w - t)^2}{2\,(2w + h - 2t)} \ge 0}$$
>
> **Units:** $[\mathrm M\,\mathrm L^2]$
> **Meaning:** every factor is positive for $h > 2t$ and $w > t$, so the C always has a larger moment about $Gy$ than the I, and the two coincide when $w$ equals $t$ (both collapse to a single rectangle).

* **Equal moments about the horizontal axis.** The I and the C have the same moment about $Gx$, as they must: they differ only by a horizontal shift of the bars.
* **Ordering about the vertical axis.** The moment of the C about $Gy$ is larger than that of the I with the same dimensions, because its mass is spread on one side of the back; the explicit difference derived in the check box above is positive for $w > t$ and vanishes when bars are as long as they are thick, where both letters become the same rectangle.
* **Dimensions.** Areas in m², positions in m, moments of inertia in kg·m² (surface density times the fourth power of a length).

> [!example] Interactive simulator
> sim: {"archetype": "rb-inertia-principal", "title": "Inertia of the T plate and Steiner (RB-04)", "intro": "Sample values: w = h = 1 m, t = 0.2 m, σ = 1 kg/m², so m = σ t (w + h − t) = 0.36 kg. The T is drawn in the frame S_O of the solution: O, at the origin, is the midpoint of the lower edge of the top bar, and the tensor of the simulator is taken at O, so G appears below it at y_G. Turning the axes by α about z shows the products of inertia appear and vanish again on the principal axes. The I and the C are not drawn; the same steps apply to them.", "params": {"shape": "rects", "rects": [[-0.5, 0, 1, 0.2], [-0.1, -0.8, 0.2, 0.8]], "m": 0.36, "dx": 0, "dy": 0.1222222222, "dz": 0, "axis": "z", "extent": 0.75, "w": 1, "h": 1, "t": 0.2, "sigma": 1}, "defaults": {"alpha": 0}, "view": "top", "readouts": [{"label": "Area A_T = t (w + h − t)", "expr": "t*(w + h - t)", "unit": "m²", "digits": 4}, {"label": "y_G = [w t − (h − t)²] / [2 (w + h − t)]", "expr": "(w*t - (h - t)^2)/(2*(w + h - t))", "unit": "m", "digits": 4}, {"label": "I_Ox = (σ/3) [w t³ + t (h − t)³]", "expr": "sigma/3*(w*t^3 + t*(h - t)^3)", "unit": "kg m²", "digits": 5}, {"label": "I_Gx = I_Ox − m y_G²", "expr": "sigma/3*(w*t^3 + t*(h - t)^3) - m*((w*t - (h - t)^2)/(2*(w + h - t)))^2", "unit": "kg m²", "digits": 5}, {"label": "I_Gy = (σ t / 12) [w³ + (h − t) t²]", "expr": "sigma*t/12*(w^3 + (h - t)*t^2)", "unit": "kg m²", "digits": 5}]}

---

