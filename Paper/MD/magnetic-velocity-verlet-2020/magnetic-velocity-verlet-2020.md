---
pdf_source: 'magnetic-velocity-verlet-2020.pdf'
converted_at: '2026-12-24T13:38:31.617105'
backend: 'pipeline'
parse_method: 'auto'
formula_enabled: True
table_enabled: True
language: 'en'
elapsed_sec: 136.88
---



---
> 📄 **Página 1**
---

# A Magnetic Velocity Verlet Method

A. Chambliss<sup>∗</sup> and J. Franklin<sup>†</sup>

Department of Physics, Reed College, Portland, Oregon 97202, USA

## Abstract

We discuss an extension of the velocity Verlet method that accurately approximates the kineticenergy-conserving charged particle motion that comes from magnetic forcing. For a uniform magnetic field, the method is shown to conserve both particle kinetic energy and magnetic dipole moment better than midpoint Runge-Kutta. We then use the magnetic velocity Verlet method to generate trapped particle trajectories, both in a cylindrical magnetic mirror machine setup, and for dipolar fields like the earth’s magnetic field. Finally, the method is used to compute an example of (single) mirror motion in the presence of a magnetic monopole field, where the trajectory can be described in closed form.

arXiv:2008.11810v1 [physics.class-ph] 26 Aug 2020



---
> 📄 **Página 2**
---

## I. INTRODUCTION

The motion of particles under the influence of magnetic forces is complicated. We know that a particle’s speed does not change but that does not help us predict or visualize the twists and turns induced by non-uniform fields. Our one concrete analytically tractable example is motion in a uniform magnetic field, hardly an advertisement for the exotic, spirograph-like trajectories that can appear in general field configurations. Some particle trajectories can be described using special functions,<sup>1</sup> but these are not always accessible to students who are unfamiliar with those functions.

Absent a closed-form solution, there are various types of predictions one can make about the behavior of particles moving in non-trivial fields. These are almost always either approximate or incomplete. As an example of the latter, one of our favorites is Grifiths’s Problem 5.43,<sup>2</sup> inviting students to show that a particle that starts at the center of a circular flux-free field region exits perpendicular to its boundary. That demonstration is essentially an exer cise in angular momentum conservation. But what if the particle doesn’t exit; what does it do instead?<sup>6</sup> Another example, the “magnetic mirror,” in which particles are deflected from a region of converging magnetic field lines, is explored later in this article. Beyond these almost qualitative descriptions, one must use either canned numerical methods,<sup>3–5</sup> or a homemade implementation of a method that can handle forces that depend on velocity in order to generate arbitrarily accurate approximations to particle trajectories.

One such approach, the Runge-Kutta method, while almost universally applicable to systems of ODEs, is not informed by the underlying physical problem that it solves. In this paper we extend a diferent numerical integrator, the Verlet method, to include magnetic forces. This update to the method, while known,<sup>7</sup> is not widely used or taught at the undergraduate level. Its derivation is already of interest to students thinking about the Lorentz force, and its ease of implementation, accuracy, and speed make it a desirable tool in a physicists’ numerical toolbox.

After deriving the method, we demonstrate its energy conservation superiority over midpoint Runge-Kutta using a uniform magnetic field as a test case. Then we proceed to both motivate and numerically generate trajectories for a magnetic mirror configuration.<sup>8</sup> In particular, we use the magnetic moment, the “first adiabatic invariant,”<sup>8,9</sup> to show that there can exist oscillatory motion along a field line. Then we generate numerical trajectories that realize this oscillatory motion using the magnetic Verlet extension, and test the constancy of the kinetic energy and adiabatic invariant. Having established the numerical existence of oscillatory trajectories in a field with cylindrical symmetry, we apply the method to a dipolar field to see if it can exhibit the oscillatory behavior observed in the cylindrical case. For the magnetic field of a dipole, the equation of particle motion defines “St¨ormer’s problem,” and we can use the magnetic Verlet extension to solve it numerically. The dipole field can produce particle motion that spirals tightly along a field line while moving up and back along it and a nearby one. As a final example, we demonstrate mirror motion for a particle moving in a magnetic monopole field, where we have an exact solution with which to compare.



---
> 📄 **Página 3**
---

## II. THE VERLET METHOD

The Verlet method generates approximate solutions to Newton’s second law for positiondependent forces. Its simplest variant, position Verlet,<sup>10</sup> can be obtained quickly from Taylor expansion. The expansion of a particle’s position vector at time $t \pm \Delta t$ for small $\Delta t$ is

$$
\mathbf { x } ( t \pm \Delta t ) \approx \mathbf { x } ( t ) \pm \dot { \mathbf { x } } ( t ) \Delta t + \frac { 1 } { 2 } \ddot { \mathbf { x } } ( t ) \Delta t ^ { 2 } \pm \frac { 1 } { 6 } \dddot { \mathbf { x } } ( t ) \Delta t ^ { 3 } + \frac { 1 } { 2 4 } \dddot { \mathbf { x } } ( t ) \Delta t ^ { 4 } \pm \ldots\tag{1}
$$

Adding together $\mathbf { x } ( t + \Delta t )$ and $\mathbf { x } ( t - \Delta t )$ in order to cancel the $\dot { { \bf x } } ( t )$ term, we get

$$
\mathbf { x } ( t + \Delta t ) + \mathbf { x } ( t - \Delta t ) = 2 \mathbf { x } ( t ) + \ddot { \mathbf { x } } ( t ) \Delta t ^ { 2 } + O ( \Delta t ^ { 4 } ) ,\tag{2}
$$

where $O ( \Delta t ^ { 4 } )$ means that there are errors of size $\Delta t ^ { 4 }$ . For a particle of mass m moving under the influence of a force $\mathbf { F } ( \mathbf { x } , t )$ , Newton’s second law is $m \ddot { \mathbf { x } } ( t ) = \mathbf { F } ( \mathbf { x } ( t ) , t )$ , and we can write $\ddot { { \bf x } } ( t )$ in terms of ${ \bf x } ( t )$ . Then the sum in Eq. (2) can be solved for $\mathbf { x } ( t + \Delta t )$ ,

$$
\mathbf { x } ( t + \Delta t ) = 2 \mathbf { x } ( t ) - \mathbf { x } ( t - \Delta t ) + \frac { 1 } { m } \mathbf { F } ( \mathbf { x } ( t ) , t ) \Delta t ^ { 2 } + O ( \Delta t ^ { 4 } ) .\tag{3}
$$

Viewed as an update method, this equation gives an approximation to the position of a particle at time $t + \Delta t$ based on its position at the current time t and previous $t - \Delta t$ , both of which are known. The method is manifestly form-invariant under time-reversal. Moving $\mathbf { x } ( t + \Delta t )$ to the right hand side, and $\mathbf { x } ( t - \Delta t )$ over to the left, we can run the dynamics



---
> 📄 **Página 4**
---

backwards, from t to $t - \Delta t$

$$
\mathbf { x } ( t - \Delta t ) = 2 \mathbf { x } ( t ) - \mathbf { x } ( t + \Delta t ) + \frac { 1 } { m } \mathbf { F } ( \mathbf { x } ( t ) , t ) \Delta t ^ { 2 } + O ( \Delta t ^ { 4 } ) ,\tag{4}
$$

and this mimics the time-reversibility of Newton’s second law itself. The method is an example of a “symplectic integrator,” a class of numerical methods that preserve certain structural properties of the underlying Hamiltonian system.<sup>11</sup> Such methods do a good job conserving total energy, and it is this feature that recommends Verlet to our attention here.

If we wanted to test the energy conservation numerically, we would need access to the velocity at time t in order to construct the kinetic energy. There are a variety of ways to extract that information, but one of the more popular approaches is to re-order the position update in Eq. (3) into separate position and velocity updates. There is nothing new here, just a rearrangement and labelling, leading to the velocity Verlet method defined by the updates:<sup>12</sup>

$$
\mathbf { x } ( t + \Delta t ) = \mathbf { x } ( t ) + \mathbf { v } ( t ) \Delta t + { \frac { 1 } { 2 m } } \mathbf { F } ( \mathbf { x } ( t ) , t ) \Delta t ^ { 2 } , { \mathrm { ~ a n d ~ } }\tag{5}
$$

$$
\mathbf { v } ( t + \Delta t ) = \mathbf { v } ( t ) + \frac { 1 } { 2 m } \left[ \mathbf { F } ( \mathbf { x } ( t ) , t ) + \mathbf { F } ( \mathbf { x } ( t + \Delta t ) , t + \Delta t ) \right] \Delta t .\tag{6}
$$

The velocity approximation is less accurate than the position one, making the method as a whole similar in accuracy to midpoint Runge-Kutta,<sup>13</sup> which makes the same error in both position and velocity components. In terms of timing, velocity Verlet requires two evaluations of the force at each update step, just as midpoint Runge-Kutta does. For these reasons, we will compare the velocity Verlet method to the midpoint Runge-Kutta method when evaluating the former’s numerical properties.

The velocity Verlet method is easily applied to conservative forces that depend only on position, but unlike Runge-Kutta methods, it is more dificult to introduce velocitydependent forces like damping. This dificulty is clear from the form of the updates in Eq. (5) and Eq. (6): while the updated positions are known going into the velocity update, if there were a force that depended on velocity, $\mathbf { F } ( \mathbf { x } , \mathbf { v } , t )$ , Eq. (6) would become:

$$
\mathbf { v } ( t + \Delta t ) = \mathbf { v } ( t ) + \frac { 1 } { 2 m } \left[ \mathbf { F } ( \mathbf { x } ( t ) , \mathbf { v } ( t ) , t ) + \mathbf { F } ( \mathbf { x } ( t + \Delta t ) , \mathbf { v } ( t + \Delta t ) , t + \Delta t ) \right] \Delta t ,\tag{7}
$$

and it is not clear how to solve for $\mathbf { v } ( t + \Delta t )$ since it appears on both the left and right-



---
> 📄 **Página 5**
---

hand sides of this equation. For a pure magnetic force, it is possible to isolate $\mathbf { v } ( t + \Delta t )$ algebraically, as will be shown in the next section.

## III. MAGNETIC VELOCITY VERLET METHOD

Consider a particle with charge q moving in a given magnetic field $\mathbf { B } ( \mathbf { x } )$ , so that the Lorentz force is $\mathbf { F } ( \mathbf { x } , \mathbf { v } ) = q \mathbf { v } \times \mathbf { B } ( \mathbf { x } )$ . The velocity update in Eq. (7) can be written

$$
\mathbf { v } ( t + \Delta t ) = \mathbf { v } ( t ) + \frac { q \Delta t } { 2 m } \left[ \mathbf { v } ( t ) \times \mathbf { B } ( \mathbf { x } ( t ) ) + \mathbf { v } ( t + \Delta t ) \times \mathbf { B } ( \mathbf { x } ( t + \Delta t ) ) \right] .\tag{8}
$$

The dependence of the magnetic field on the updated positions, $\mathbf { B } ( \mathbf { x } ( t + \Delta t ) )$ , is not a problem because we have access to those from the position update in Eq. (5). Let’s focus on isolating $\mathbf { v } ( t + \Delta t )$ . For visual clarity, define ${ \bf v } \equiv { \bf v } ( t ) , { \bf B } \equiv { \bf B } ( { \bf x } ( t ) ) , { \bf w } \equiv { \bf v } ( t + \Delta t )$ $\mathbf { C } \equiv \mathbf { B } ( \mathbf { x } ( t + \Delta t ) )$ , and $\alpha \equiv q \Delta t / ( 2 m )$ , then the vector update from Eq. (8) reads

$$
\mathbf { w } = \underbrace { ( \mathbf { v } + \alpha \mathbf { v } \times \mathbf { B } ) } _ { \equiv \mathbf { d } } + \alpha \mathbf { w } \times \mathbf { C } ,\tag{9}
$$

and the term in parenthesis on the right is a constant independent of the target w; call it d as shown. Dotting C into both sides of Eq. (9) gives $\mathbf { w } \cdot \mathbf { C } = \mathbf { d } \cdot \mathbf { C }$ since $\mathbf { w } \times \mathbf { C }$ is perpendicular to C. Crossing C into both sides of Eq. (9), we get

$$
\mathbf { w } \times \mathbf { C } = \mathbf { d } \times \mathbf { C } - \alpha \left( \mathbf { w } C ^ { 2 } - \mathbf { C ( d \cdot C ) } \right) .\tag{10}
$$

The expression on the right depends linearly on w. Using this form for $\mathbf { w } \times \mathbf { C }$ back in the original Eq. (9) yields an equation we can use to isolate w on one side, with known vector quantities appearing on the other,

$$
{ \bf w } = \frac { 1 } { 1 + \alpha ^ { 2 } C ^ { 2 } } \left[ { \bf d } + \alpha { \bf d } \times { \bf C } + \alpha ^ { 2 } { \bf C } ( { \bf d } \cdot { \bf C } ) \right] .\tag{11}
$$



---
> 📄 **Página 6**
---

The full velocity Verlet update in this specialized setting is

$$
\mathbf { d } \equiv \left( \mathbf { v } ( t ) + \frac { q \Delta t } { 2 m } \mathbf { v } ( t ) \times \mathbf { B } ( \mathbf { x } ( t ) ) \right) ,\tag{12}
$$

$$
\mathbf { x } ( t + \Delta t ) = \mathbf { x } ( t ) + \mathbf { d } \Delta t ,\tag{13}
$$

$$
\mathbf { C } \equiv \mathbf { B } ( \mathbf { x } ( t + \Delta t ) ) ,\tag{14}
$$

$$
\mathbf { v } ( t + \Delta t ) = { \frac { 1 } { 1 + \left( { \frac { q \Delta t } { 2 m } } \right) ^ { 2 } \mathbf { C } \cdot \mathbf { C } } } \left[ \mathbf { d } + { \frac { q \Delta t } { 2 m } } \mathbf { d } \times \mathbf { C } + \left( { \frac { q \Delta t } { 2 m } } \right) ^ { 2 } \mathbf { C } \left( \mathbf { d } \cdot \mathbf { C } \right) \right] .\tag{15}
$$

If we are given initial values, $\mathbf { x } ( 0 ) = \mathbf { x } _ { 0 }$ and $\mathbf { v } ( 0 ) = \mathbf { v } _ { 0 }$ , we can use Eq. (13) and Eq. (15) to generate approximations to $\mathbf { x } ( \Delta t )$ and $\mathbf { v } ( \Delta t )$ , then use those values to obtain $\mathbf { x } ( 2 \Delta t )$ and $\mathbf { v } ( 2 \Delta t )$ , and so on, up to any desired final time.

The pseudocode for the magnetic velocity Verlet method is shown in Algorithm 1 below. You provide the function “MVVerlet” with: 1. the initial position vector, $\mathbf { x } _ { 0 } , 2$ . the initial velocity vector, $\mathbf { v } _ { 0 } , 3$ . the particle mass $m ,$ 4. the particle charge $q ,$ 5. the time step size $\Delta t .$ 6. the number of steps to take, n, and \$7 .$ a function $\mathbf { B } ( \mathbf { x } )$ that returns the magnetic field at the point x. The method returns a list of the particle’s position (X) and velocity (V ) where the list index $j$ is associated with time $( j - 1 ) \Delta t$ for $j = 1  n$

Algorithm 1 MVVerlet $( \mathbf { x } _ { 0 } , \mathbf { v } _ { 0 } , m , q , \Delta t , n , \mathbf { B } )$   
X length n list of zeroes   
$X _ { 1 }  \mathbf { x } _ { 0 }$   
V length n list of zeroes   
V<sub>1</sub> v<sub>0</sub>   
α  q∆t/(2m)   
x  x<sub>0</sub>   
v  v<sub>0</sub>   
for j = 2 n do   
d v + αv B(x)   
x x + d∆t   
C  B(x)   
v  (d + αd  C + α<sup>2</sup>C(d  C))/(1 + α<sup>2</sup>C<sup>2</sup>)   
X<sub>j</sub> x   
V<sub>j</sub> v   
end for   
return X, V



---
> 📄 **Página 7**
---

## IV. UNIFORM CIRCULAR MOTION

To test the method and display its energy conservation, take a uniform magnetic field $\mathbf { B } ~ = ~ B _ { 0 } \hat { \mathbf { z } }$ . A particle of mass m and charge $q > 0$ starts at initial position $\mathbf { x } _ { 0 } ~ = ~ R \hat { \mathbf { x } }$ with initial velocity ${ \bf v } _ { 0 } = - q B _ { 0 } R / m \hat { \bf y }$ and moves in a circle with period $T = 2 \pi m / ( q B _ { 0 } )$ We’ll approximate the trajectory for ten cycles, with a time step of $\Delta t = T / 5 0$ using both the magnetic Verlet approach from above and a midpoint Runge-Kutta method with the same initial conditions and time step. A plot of the kinetic energy for each method as a function of time is shown in Fig. 1. The diference between the maximum kinetic energy and minimum kinetic energy, divided by the initial kinetic energy, is $\sim 1 0 ^ { - 1 4 }$ for the Verlet method, compared with 10<sup>−2</sup> for midpoint Runge-Kutta.

![](IMG/p1_b9619dfb8db6dea8d9b9648b8448d2f70d15a43eb8f565a2eb017195df3870f0.jpg)  
FIG. 1. The kinetic energy as a function of time for a charged particle moving in a uniform magnetic field as calculated by the magnetic Verlet method and the midpoint Runge-Kutta method.

The uniform circular motion here defines a constant magnetic dipole moment. In general, the dipole moment for a current density J(x) is defined by the volume integral over all space,

$$
\mathbf { m } = \frac { 1 } { 2 } \int \mathbf { x } \times \mathbf { J } ( \mathbf { x } ) d \tau .\tag{16}
$$

For a particle at location $\mathbf { r } ( t )$ at time t, the current density is $\mathbf { J } ( \mathbf { x } ) = q \delta ^ { 3 } ( \mathbf { x } - \mathbf { r } ( t ) ) { \dot { \mathbf { r } } } ( t )$ and the dipole moment becomes $\mathbf { m } = q \mathbf { r } ( t ) \times \mathbf { v } ( t ) / 2$ . In cylindrical coordinates, $\{ s , \phi , z \}$ with motion in the xy plane and $\mathbf { r } \perp \mathbf { v }$ as it is here, the moment is $\mathbf { m } = - ( q v _ { \phi } s / 2 ) \hat { \mathbf { z } }$ where the minus sign comes from the direction of circulation, $\mathbf { v } = - v _ { \phi } \hat { \phi }$ (clockwise motion). The



---
> 📄 **Página 8**
---

uniform circular trajectory has $s = R$ and $v _ { \phi } = q B _ { 0 } R / m$ so the particle’s dipole moment is

$$
\mathbf { m } = - \frac { ( q R ) ^ { 2 } B _ { 0 } } { 2 m } \hat { \mathbf { z } } .\tag{17}
$$

The magnitude of the magnetic dipole moment is constant, but how well do the numerical methods preserve its value? Working in units of $( q R ) ^ { 2 } B _ { 0 } / ( 2 m )$ , the magnitude of the magnetic moment as a function of time is calculated for both the magnetic Verlet method and the midpoint Runge-Kutta method. The results are shown in Fig. 2, where it is clear that the Verlet method has dipole magnitude with bounded error as time goes on, while the midpoint Runge-Kutta method has error that grows linearly with time, similar to its treatment of the kinetic energy. Overall, the magnetic velocity Verlet method is superior in preserving these constants of the motion for this simplest test case.

![](IMG/p2_50f42001394c4fa716bfeee9826f1519b1ac02481fd83d065921887b6c39c023.jpg)  
FIG. 2. The magnitude of the magnetic dipole moment of the particle undergoing uniform circular motion as a function of time. The midpoint Runge-Kutta method shows linear growth in m , while the Verlet method has much smaller, bounded oscillatory error with period that is the same as the period of the circular motion.

The dipole moment magnitude can be written in terms of the particle’s kinetic energy in the direction perpendicular to the magnetic field. For the uniform circular motion in this example, the perpendicular kinetic energy is

$$
K _ { \perp } = \frac { 1 } { 2 } m \left( \frac { q B _ { 0 } R } { m } \right) ^ { 2 } .\tag{18}
$$

Comparing this expression with the magnitude of the dipole moment in Eq. (17), it is the combination $K _ { \perp } / B _ { 0 }$ that captures m .

In settings where the longitudinal magnetic field does not change magnitude much over



---
> 📄 **Página 9**
---

some region, particle trajectories follow roughly circular motion in the perpendicular plane. Then

$$
\mu \equiv \frac { K _ { \perp } } { B } ,\tag{19}
$$

which is constant for uniform $B _ { 0 }$ , is approximately constant, and is called the “first adiabatic invariant.”<sup>3,8,9</sup> $\mathrm { A n }$ equivalent expression for this constant, motivated by uniform circular motion where it follows from Eq. (19), is

$$
\mu = \frac { 1 } { 2 } q v _ { \perp } s\tag{20}
$$

for $s ,$ the radius of the circular motion with speed $v _ { \perp }$ . We can use the approximately constant value of $\mu$ to develop the mirror motion of a particle moving through a non-uniform longitudinal field.

## V. CYLINDRICAL MAGNETIC MIRROR MACHINE

Take a longitudinal magnetic field component pointing in the z direction with magnitude that changes as a function of $z , \ B _ { z } ( z )$ . As a charged particle moves in the z direction, it is presented with a series of field magnitudes that are uniform in the xy plane, and will undergo roughly circular motion in that plane. To get an approximately constant value of $\mu ,$ the longitudinal motion must be slow enough that multiple cycles of the approximately circular motion occur before the longitudinal magnetic field changes significantly. This is the “adiabatic assumption,” that the particle’s longitudinal motion is slower than its perpendicular motion. We will check that this is satisfied, and also that $\mu$ is constant, in the numerical solutions below.

A magnetic field cannot consist of $B _ { z } ( z ) \hat { \mathbf { z } }$ alone; that violates $\nabla \cdot { \bf B } = 0$ . In order to preserve azimuthal symmetry, introduce a magnetic field component pointing in the s direction that depends on s and z, $\mathbf { B } = B _ { z } ( z ) \hat { \mathbf { z } } + B _ { s } ( s , z ) \hat { \mathbf { s } }$ . To make the field divergenceless, $B _ { s } ( s , z )$ must be related to $B _ { z } ( z )$ by

$$
B _ { s } ( s , z ) = - \frac { s } { 2 } \frac { d B _ { z } ( z ) } { d z } .\tag{21}
$$

The longitudinal force on the particle is no longer zero. For the clockwise circulation asso-



---
> 📄 **Página 10**
---

ciated with a positive charge, $\mathbf { v _ { \perp } } = - v _ { \phi } { \hat { \phi } } .$ , and the equation of motion in the z direction is

$$
m \ddot { z } ( t ) = q v _ { \phi } B _ { s } = - \frac { q v _ { \phi } s } { 2 } \frac { d B _ { z } } { d z } .\tag{22}
$$

The term sitting out front in the second equality is precisely $\mu$ from Eq. (20) with $v _ { \perp } = v _ { \phi }$ so that

$$
m \ddot { z } ( t ) = - \mu \frac { d B _ { z } } { d z } .\tag{23}
$$

Multiplying both sides of this equation by $\dot { z } ( t )$ 2

$$
m \dot { z } ( t ) \ddot { z } ( t ) = - \mu \frac { d B _ { z } } { d z } \frac { d z ( t ) } { d t } ,\tag{24}
$$

we can write both sides as total time derivatives provided $\mu$ is constant,

$$
\frac { d } { d t } \left( \frac { 1 } { 2 } m \dot { z } ( t ) ^ { 2 } \right) = - \frac { d } { d t } \left( \mu B _ { z } ( z ( t ) ) \right) .\tag{25}
$$

The integration is easy to carry out, giving

$$
\frac { 1 } { 2 } m \dot { z } ( t ) ^ { 2 } + \mu B _ { z } ( z ( t ) ) = C\tag{26}
$$

where $C$ is a constant of integration to be set by the initial conditions.

If a particle starts of at $z ( 0 ) = z _ { 0 }$ , with $\dot { z } ( 0 ) = 0$ , then $C = \mu B _ { z } ( z _ { 0 } )$ , and Eq. (26) becomes

$$
\frac { 1 } { 2 } m \dot { z } ( t ) ^ { 2 } = - \mu \left( B _ { z } ( z ( t ) ) - B _ { z } ( z _ { 0 } ) \right) .\tag{27}
$$

In order for the longitudinal speed to be real, $B _ { z } ( z ( t ) )$ must be less than the initial value of $B _ { z } ( z _ { 0 } )$ . The particle will move towards regions of smaller field, increasing its longitudinal speed while circulating in the xy plane. If the longitudinal magnetic field magnitude increases towards the value of $B _ { z } ( z _ { 0 } )$ at some location, the particle’s longitudinal speed will decrease. For a location $z _ { 1 }$ with $B _ { z } ( z _ { 1 } ) = B _ { z } ( z _ { 0 } )$ , the particle must have zero longitudinal speed. The longitudinal kinetic energy in Eq. (27) plays a role similar to a one dimensional energy conservation equation in classical mechanics. We can use it to predict some features of motion in the longitudinal direction, like turning points and points of maximum speed.

Using Eq. (27), it is easy to see how to construct $B _ { z } ( z )$ so as to get oscillatory longitudinal motion: Make a field that is symmetric about $z = 0$ with maxima at $\pm z _ { 0 }$ . Then a particle that starts with no longitudinal speed at $z _ { 0 }$ will also have zero longitudinal velocity component at $- z _ { 0 }$ . So the motion of the particle will be confined between these two points. This “mirror machine” configuration was originally introduced as a way to confine plasmas without having mechanical pieces in contact with the plasma.<sup>14</sup>



---
> 📄 **Página 11**
---

A simple, physically inspired way to achieve a magnetic mirror machine field is to put a pair of current loops of radius a carrying steady current I at locations d along the z axis. The field produced by this configuration, at z along the axis is

$$
\mathbf { B } = \underbrace { \frac { \mu _ { 0 } I a ^ { 2 } } { 2 } } _ { \equiv b } \hat { \mathbf { z } } \left[ \frac { 1 } { \left( ( d - z ) ^ { 2 } + a ^ { 2 } \right) ^ { 3 / 2 } } + \frac { 1 } { \left( ( d + z ) ^ { 2 } + a ^ { 2 } \right) ^ { 3 / 2 } } \right] ,\tag{28}
$$

with field magnitude shown in Fig. 3.

![](IMG/p2_3b0d365e565dd825deb1930db722210af25df02be39dfc324dd57c689c3cc808.jpg)  
FIG. 3. The magnitude of the magnetic field from $\operatorname { E q . }$ (28). The current rings are at locations $\pm d ,$ and the maximum and minimum field values depend on both d and the radius of the rings, a, in addition to the size of the steady current, enapsulated in b.

For motion occurring near the $z { \mathrm { ~ a x i s } }$ , this field is approximately valid, and we’ll take it to define the longitudinal component of the target mirror field. The requirement in Eq. (21) then provides the radial component. Thus, the idealized magnetic field $\mathrm { i s ^ { 1 5 } }$

$$
\begin{array} { c } { { \bf B } = b \left[ \frac 1 { \left( ( d - z ) ^ { 2 } + a ^ { 2 } \right) ^ { 3 / 2 } } + \frac 1 { \left( ( d + z ) ^ { 2 } + a ^ { 2 } \right) ^ { 3 / 2 } } \right] \hat { \bf z } } \\ { { - \displaystyle \frac { 3 b s } 2 \left[ \frac { d - z } { \left( a ^ { 2 } + ( d - z ) ^ { 2 } \right) ^ { 5 / 2 } } - \frac { d + z } { \left( a ^ { 2 } + ( d + z ) ^ { 2 } \right) ^ { 5 / 2 } } \right] \hat { \bf s } . } } \end{array}\tag{29}
$$



---
> 📄 **Página 12**
---

Starting a particle of at $z ( 0 ) = z _ { 0 }$ with $\dot { z } ( 0 ) = 0$ , we expect it to move back and forth between $\pm z _ { 0 }$ . We can take a look at one such trajectory to see how well the kinetic energy and the value of $\mu$ are conserved numerically. For the initial position and velocity, take

$$
\mathbf { r } ( 0 ) = R \hat { \mathbf { x } } + \frac { d } { 4 } \hat { \mathbf { z } }\tag{30}
$$

$$
{ \bf v } ( 0 ) = - \frac { q B _ { z } ( d / 4 ) R } { m } \hat { \bf y } ,\tag{31}
$$

where $R = a / 2 0$ is chosen to be small compared to the radius of the current loops. With these initial conditions, if the longitudinal field were uniform with constant value $B _ { z } ( d / 4 )$ ， the particle would undergo circular motion of radius R with period

$$
T = 2 \pi \frac { m } { q B _ { z } ( d / 4 ) } .\tag{32}
$$

Running the magnetic Verlet method for a total time of 100T in steps of $\Delta t = T / 2 0 0$ it is clear from the position plot in Fig. 4 that the motion in z is periodic, going back and forth between $\pm d / 4$ . That period of oscillation is much larger than the period of the perpendicular circular motion, with roughly five full cycles along the z axis occurring over the 100T time frame. The longitudinal motion is slower than the circular motion, so the adiabatic assumption is satisfied here. Another piece of our assumption was that the radius of the circular motion does not change much over the course of the trajectory, and that is true here, as shown in Fig. 4(b).

In Fig. 5, we’ve plotted the kinetic energy and value of $\mu$ from Eq. (19) using $B _ { z } \approx B$ for the denominator since $B _ { s }$ is small. In both of these plots, it is the ratio with the initial value that gives us a dimensionless measure of the numerical constancy. The kinetic energy, which is strictly conserved by the equations of motion, sets the numerical standard for a “constant of the motion” with  .005% change over the timescale shown. The adiabatic constant $\mu$ is approximately conserved exhibiting larger  .01% change over the 100T time frame.

The initial velocity in Eq. (31) used a very specific tuning for its perpendicular component. That velocity was taken to be the value that would ensure uniform circular motion of radius R in a uniform magnetic field. But changing the initial value of $v _ { \perp }$ just changes the radius of the circular motion.<sup>16</sup> Starting from an initial position ${ \bf r } ( 0 ) = ( d / 2 ) \hat { \bf z }$ with velocity



---
> 📄 **Página 13**
---

![](IMG/p2_139b48d5170501b4c4bcd0d1d73fb5b2a5e69097bdf8264c65a5e81c223fcf69.jpg)  
(a) The particle’s z position as a fraction of the initial $z ( 0 ) = d / 4$

![](IMG/p2_c4f4c2b22c1e939327a3f6cb145af9b5efb7e524906496f77f6fbce7bee4f98d.jpg)  
(b) The particle’s radial distance to the z axis as a fraction of the initial radius R.

![](IMG/p2_7e9b24f173176d2e07c80b9ad5288d406b134449b9073087480303163c6c1512.jpg)  
(c) The particle  
trajectory.  
FIG. 4. Properties of the numerical solution using the initial conditions in Eq. (30) and Eq. (31).

$\mathbf { v } ( 0 ) = - v _ { 0 } { \hat { \mathbf { x } } } .$ , we can define the time-scale

$$
R \equiv \frac { m v _ { 0 } } { q B _ { z } ( d / 2 ) } ,\tag{33}
$$

$$
T \equiv \frac { 2 \pi R } { v _ { 0 } } .\tag{34}
$$

Then using a time step of $\Delta t = T / 2 0 0$ , we made two trajectories with diferent values of $v _ { 0 } = 2 \pi R / T$ . The first, with $v _ { 0 } = \alpha \equiv 2 \pi R _ { 0 } / T$ for $R _ { 0 } \approx . 0 6 \mathrm { ~ m ~ }$ , has properties shown in Fig. 6, and the second, with a value of $v _ { 0 } = 3 \alpha$ , has properties shown in Fig. 7. The larger speed leads to a larger radius for the circular motion of the particle shown in Fig. 7. In both cases, the kinetic energy is well conserved, while the first adiabatic invariant shows better conservation in the first case where the motion is closer to the z axis.



---
> 📄 **Página 14**
---

![](IMG/p2_80db9a507ca7c8eab61958fc860843bee14c03785eaaa52dd970d35c1a120f17.jpg)  
FIG. 5. The kinetic energy (top) and adiabatic constant $\mu$ (bottom), both displayed as fractions of their initial values. These show that the kinetic energy is quite well conserved, and the value of $\mu$ approximately conserved as a particle oscillates between $- d / 4$ and $d / 4$ along the z axis while executing (roughly) circular motion in the xy plane.

## VI. DIPOLE MAGNETIC MIRROR

The spiraling, oscillatory motion we saw in the cylindrical setting persists in more complicated field geometries. Imagine bending a magnetic field line from the previous section so that it curves. We can still get particle motion that follows the curving field line, circling around it, while encountering regions of increasing magnetic field that act as mirrors. Consider, for example, a dipolar magnetic field like the one outside the earth. For a magnetic dipole pointing in the z direction, the field is

$$
\mathbf { B } = { \frac { k } { 4 \pi \left( x ^ { 2 } + y ^ { 2 } + z ^ { 2 } \right) ^ { 5 / 2 } } } \left[ 3 x z { \hat { \mathbf { x } } } + 3 y z { \hat { \mathbf { y } } } - ( x ^ { 2 } + y ^ { 2 } - 2 z ^ { 2 } ) { \hat { \mathbf { z } } } \right] ,\tag{35}
$$



---
> 📄 **Página 15**
---

![](IMG/p3_6fc2a8ff1bda74eb316d0230977142e999412fbea3b00eb6c3d298b02ed49798.jpg)

![](IMG/p3_b9f3fa85670669ff294ca798ef7f85c9ba35d4dad19f27ea12083c33ec573150.jpg)  
(a) The particle trajectory  
(b) The kinetic energy (top) and adiabatic constant (bottom) as fractions of their initial values.  
FIG. 6. Numerical trajectory information for a particle with $v _ { 0 } = \alpha$

where the constant k sets the magnitude. We ran the magnetic Verlet method for a particle with initial position in the yz plane using a polar angle of $\theta _ { 0 } = 5 0 ^ { \circ }$ , with initial velocity in the x direction. The result is shown in Fig. 8, where we can see one “cycle” of the mirrored trajectory, and then multiple cycles, going all the way around.

It is interesting that the particle trajectory follows the field lines, spiraling tightly around them as it goes up and back. This trajectory allows us to map out the dipole field visually using the motion of the charged particle. For electric forcing, field lines point in the direction of acceleration of the particle, and if we start a particle from rest, charges travel along these lines. We build intuition about electric fields using this property. Magnetic field lines are perpendicular to the velocity vector, which points in the direction of motion, so we are not used to mapping magnetic field lines using the trajectories they generate. The type of motion shown in Fig. 8, induced by the magnetic field of the earth, is what causes the Van Allen belts of particles trapped by the earth’s field, traveling up and back along its field lines.<sup>3,4</sup>



---
> 📄 **Página 16**
---

![](IMG/p3_03ca48803c5b2742d480695304c37f3911ba6d615d99fb31cf889693a4b2bb3b.jpg)  
(a) The particle trajectory.

![](IMG/p3_013b6fb81b7de93f10f807887807d8fc9f8e5bf7ba8cabd8136dd73b74e8a79c.jpg)

![](IMG/p3_004406db55ff36916be983ac9c0a44976850b88ddd27a924e955b142fee3256a.jpg)  
(b) The kinetic energy (top) and adiabatic constant (bottom) as fractions of their initial values.  
FIG. 7. Numerical trajectory information for a particle with $v _ { 0 } = 3 \alpha$

## VII. MONOPOLE FIELD

As our final example, we study the motion of a charged particle in the presence of a magnetic monopole field (or, if you prefer, very close to the north pole of a dipole field). We will again see the behavior that has been the focus of this paper: a charge follows a field line while corkscrewing around it. As the particle encounters a region of increasing field magnitude, its motion along the field line slows, eventually stopping and reversing direction along the line. This time, since the field lines converge radially, the geometry of the circulation perpendicular to a field line is conical. The magnetic monopole case has the advantage that there is a closed form expression for the motion of the charge (see Grifiths’ Problem 5.45 and references there<sup>2</sup>), giving us a rare exact result with which to compare the numerical trajectory.

For a magnetic monopole, the field is $\mathbf { B } = k \hat { \mathbf { r } } / ( 4 \pi r ^ { 2 } )$ where $k \equiv \mu _ { 0 } q _ { m }$ is a constant that is set by the charge of the monopole. As usual, the kinetic energy of a charged particle moving under the influence of this field is constant. In addition, there is a conserved vector



---
> 📄 **Página 17**
---

![](IMG/p3_1c5a8619da80ec0da9f520d59617bfd6c1d43ae9e5cfcd31f14ac0d9f3c35d38.jpg)  
FIG. 8. The mirror efect for a dipolar field. $\mathrm { O n }$ the left we see a cycle of the particle moving from the northern to southern hemisphere and back. On the right, many cycles of the same motion. The sphere is shown just for scale; it has nothing to do with the dipolar field source.

$$
\mathbf { Q } \equiv m \left( \mathbf { r } \times \mathbf { v } \right) - { \frac { k q } { 4 \pi } } { \hat { \mathbf { r } } } ,\tag{36}
$$

and this vector can be aligned so that it points along the z axis: $\mathbf { Q } = Q _ { 0 } \hat { \mathbf { z } }$ . Using the constancy of $\mathbf { Q }$ and the kinetic energy, one can show that $\theta ( t ) \equiv \theta$ is a constant of the motion, and develop expressions for the time derivatives of $r ( t )$ and $\phi ( t )$ :

$$
\dot { r } ( t ) = \pm \sqrt { v ^ { 2 } - \left( \frac { Q _ { 0 } \sin \theta } { m r ( t ) } \right) ^ { 2 } } ,\tag{37}
$$

$$
\dot { \phi } ( t ) = \frac { Q _ { 0 } } { m r ( t ) ^ { 2 } } ,\tag{38}
$$

where v is the constant speed of the particle. Dividing ${ \dot { r } } ( t )$ by $\dot { \phi } ( t )$ , the ODE governing the spherical r coordinate parametrized by $\phi$ is

$$
\frac { d r ( \phi ) } { d \phi } = \pm \sqrt { v ^ { 2 } - \left( \frac { Q _ { 0 } \sin \theta } { m r ( \phi ) } \right) ^ { 2 } } \left( \frac { m r ( \phi ) ^ { 2 } } { Q _ { 0 } } \right) .\tag{39}
$$

This equation can be solved, taking the minus sign,

$$
r ( \phi ) = - \frac { Q _ { 0 } } { m v } \frac { \sin \theta } { \cos \left( ( \phi - \alpha ) \sin \theta \right) } ,\tag{40}
$$



---
> 📄 **Página 18**
---

where α is the constant of integration. We have lost the temporal evolution, but this equation can be used to draw a picture of the trajectory, and we can compare that with the solution to the equations of motion that we get numerically from the magnetic Verlet method. The numerical solution requires a complete set of initial conditions. We can get those by first choosing the constants of motion, θ (we took $\theta = 4 ^ { \circ } )$ $\alpha = - 8$ (chosen to give a trajectory that moved radially inward initially), and $Q _ { 0 }$ (negative one, related to the size of the magnetic monopole). For the initial value of $\phi ,$ it is convenient to start at $\phi = 0$ , and then the initial value of $r ( \phi = 0 )$ is given by the solution in Eq. (40). Finally, the initial values for $\dot { r } ( t = 0 )$ and $\dot { \phi } ( t = 0 )$ can be obtained from Eq. (37) and Eq. (38) respectively, using the rest of the initial coordinate values and constants.

The numerical solution is shown plotted as points on top of the positions obtained from Eq. (40) in Fig. 9. There we can see the mirror efect as the particle moves down at first, then reverses direction and goes back up. There is good agreement between the numerical solution and the exact one, with the two overlapping. The constant Q is preserved by the numerical method with norm that varies by only $( \operatorname* { m a x } ( Q ) - \operatorname* { m i n } ( Q ) ) / ( \operatorname* { m i n } ( Q ) ) \approx 1 0 ^ { - 7 }$ over the portion of the trajectory shown.

Unlike the cases we have considered so far, the component of the motion that circles around a field line is not cylindrical here, even in approximation. Instead, the charge moves around a cone with constant polar angle θ, with the tip of the cone at the monopole (shown on the right in Fig. 9), but this change from cylindrical to conical doesn’t change the qualitative picture much. We still have a particle that follows a field line while moving around it, slowing and reversing its direction along the line as it encounters increasing field strength.

## VIII. CONCLUSION

The extension of velocity Verlet to include magnetic fields provides a simple and useful tool for calculating the trajectories of charged particles moving in those fields. While velocity Verlet is less accurate than some other ODE solving techniques (notably higher-order Runge-Kutta methods), it is easy to implement, and its derivation highlights some of the vector geometry associated with the Lorentz force in the context of Newton’s second law. One can easily extend the method to include additional position-dependent forces. Going back to Eq. (8), an additional force $\bar { \mathbf { F } } ( x )$ would introduce a term like $\bar { \mathbf { F } } ( \mathbf { x } ( t ) ) + \bar { \mathbf { F } } ( \mathbf { x } ( t + \Delta t ) )$ ), where both force evaluations rely on quantities that are known by the time the update is performed, so that these terms would get lumped into the vector d in Eq. (9), at which point the derivation proceeds as in the text. The method is fast, and can handle multiple particles (making it a favorite of molecular dynamics solvers<sup>17</sup>). We hope this paper serves to increase its use in the undergraduate E&M curriculum.



---
> 📄 **Página 19**
---



---
> 📄 **Página 20** *(aprox)*
---

![](IMG/p3_a25e004aa725d365d5f0341e14956a1e44a95a6ea79e9b95b1778300d5ad07cd.jpg)  
FIG. 9. A particle starts (as shown) moving towards a magnetic monopole along a radially directed field line. The mirror efect, produced by converging field lines, causes the particle to change direction and head away from the monopole. On the left, the points are the numerical solution, with the solid gray line the solution from Eq. (40). On the right, we see the cone superimposed with the numerical solution. The tip of the cone is at the monopole, and it has the opening angle used in the numerical solution, $\theta = 4 ^ { \circ }$

## ACKNOWLEDGMENTS

The authors thank David Grifiths for useful commentary and for suggesting the monopole magnetic field example.

∗ chambgam@alumni.reed.edu

<sup>†</sup> jfrankli@reed.edu

<sup>1</sup> Jane M. Repko, Wayne W. Repko, Allan Saaf, “Charged particle trajectories in simple nonuniform magnetic fields,” Am. J. Phys., 59, 652–655 (1991).

2 David J. Grifiths, Introduction to Electrodynamics, 4th ed. (Cambridge University Press, 2017).

<sup>3</sup> M. Kaan Ozt¨urk, “Trajectories of charged particles trapped in Earth’s magnetic field,” <sup>¨</sup> Am. J. Phys., 80, 420–428 (2012).

<sup>4</sup> George C. McGuire, “Using computer algebra to investigate the motion of an electric charge in magnetic and electric dipole fields,” Am. J. Phys., 71, 809–812 (2003).

Elisha R. Huggins, Jefrey J. Lelek, “Motion of electrons in electric and magnetic fields; introductory laboratory and computer studies,” Am. J. Phys., 47, 992–999 (1979).

<sup>6</sup> J. Franklin, K. C. Newton, “Classical and quantum mechanical motion in magnetic fields,” Am. J. Phys., 84(4), 263–269 (2016).

<sup>7</sup> Q. Spreiter, M. Walter, “Classical molecular dynamics simulation with the Velocity Verlet algorithm at strong external magnetic fields,” J. Comp. Phys. 152, 1, 102–119 (1999).

<sup>8</sup> John David Jackson, Classical Electrodynamics, 3rd ed. (Wiley, 1998).

<sup>9</sup> Herbert Goldstein, Charles P. Poole Jr. and John L. Safko, Classical Mechanics, 3rd ed. (Pearson, 2001).

<sup>10</sup> Loup Verlet, “Computer ‘Experiments’ on Classical Fluids. I. Thermodynamical Properties of Lennard-Jones Molecules,” Phys. Rev. 159(1), 98–103 (1967).

<sup>11</sup> Denis Donnelly, “Symplectic Integrators: An introduction,” Am. J. Phys., 73 (10), 938– 945 (2005).

<sup>12</sup> M. P. Allen, D. J. Tildesley, Computer Simulations of Liquids, (Oxford University Press, New York, 1987).

<sup>13</sup> Joel Franklin, Computational Methods for Physics, (Cambridge University Press, New York, 2013).

<sup>14</sup> R. F. Post, “Summary of UCRL Pyrotron (Mirror Machine) Program,” Proceedings of the Second International Conference on Peaceful Uses of Atomic Energy, Geneva, Paper 31, Vol 32, 245–265 (1958). Available at:

<sup>15</sup> We encourage curious readers to find the source current density that produces this field and compare that source with the one that produced the field in Eq. (28). In addition, one can compare the field in Eq. (29) with the full, of-axis, field produced by a pair of current loops



---
> 📄 **Página 21**
---

placed at d along the z axis.

<sup>16</sup> There is also the possibility that the particle is not trapped at all. One can develop, from the expression for $\mu ,$ constraints on the ratio of the perpendicular to longitudinal velocity components that prevent trapping. We leave this interesting opportunity, and its numerical verification, for the reader<sup>8,14</sup>.

<sup>17</sup> E. della Valle, P. Marracino, S. Setti, R. Cadossi, M. Liberti and F. Apollonio, “Magnetic molecular dynamics simulations with Velocity Verlet algorithm,” 2017 XXXIInd General Assembly and Scientific Symposium of the International Union of Radio Science (URSI GASS), Montreal, QC, 2017, pp. 1-4, doi: 10.23919/URSIGASS.2017.8105168.
