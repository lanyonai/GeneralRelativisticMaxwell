# General Relativistic Maxwell Equations for Curved Spacetime Electrodynamics with Lanyon

## Highlights

* End-to-end formally verified solvers (with proofs transpiled into both Lean and Rocq) for the general relativistic Maxwell equations and perfectly hyperbolic general relativistic Maxwell equations (with electric and magnetic divergence error correction), for electrodynamics in curved spacetime, in 1D, 2D, and 3D (for finite volumes), using second-order finite volume algorithms, p=1 (second-order) discontinuous Galerkin algorithms, and p=2 (third-order) discontinuous Galerkin algorithms.
* **Took ~340 seconds for Lanyon to generate everything**.
  * ~31 seconds for the general relativistic Maxwell equations in 1D, ~54 seconds for the general relativistic Maxwell equations in 2D, ~71 seconds for the general relativistic Maxwell equations in 3D, ~37 seconds for the perfectly hyperbolic general relativistic Maxwell equations in 1D, ~61 seconds for the perfectly hyperbolic general relativistic Maxwell equations in 2D, ~86 seconds for the perfectly hyperbolic general relativistic Maxwell equations in 3D.
* Proofs transpile to **71,180 lines of Lean 4 code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 2,687 for the general relativistic Maxwell equations in 1D, 4,526 for the general relativistic Maxwell equations in 2D, 6,490 for the general relativistic Maxwell equations in 3D, 3,215 for the perfectly hyperbolic general relativistic Maxwell equations in 1D, 5,446 for the perfectly hyperbolic general relativistic Maxwell equations in 2D, 7,817 for the perfectly hyperbolic general relativistic Maxwell equations in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 2,876 for the general relativistic Maxwell equations in 1D, 5,540 for the general relativistic Maxwell equations in 2D, 3,431 for the perfectly hyperbolic general relativistic Maxwell equations in 1D, 6,530 for the perfectly hyperbolic general relativistic Maxwell equations in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 3,028 for the general relativistic Maxwell equations in 1D, 7,171 for the general relativistic Maxwell equations in 2D, 3,620 for the perfectly hyperbolic general relativistic Maxwell equations in 1D, 8,803 for the perfectly hyperbolic general relativistic Maxwell equations in 2D.
* Alternatively, proofs transpile to **77,229 lines of Rocq code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 3,211 for the general relativistic Maxwell equations in 1D, 5,536 for the general relativistic Maxwell equations in 2D, 7,986 for the general relativistic Maxwell equations in 3D, 3,812 for the perfectly hyperbolic general relativistic Maxwell equations in 1D, 6,616 for the perfectly hyperbolic general relativistic Maxwell equations in 2D, 9,561 for the perfectly hyperbolic general relativistic Maxwell equations in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 2,885 for the general relativistic Maxwell equations in 1D, 5,452 for the general relativistic Maxwell equations in 2D, 3,395 for the perfectly hyperbolic general relativistic Maxwell equations in 1D, 6,366 for the perfectly hyperbolic general relativistic Maxwell equations in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 3,037 for the general relativistic Maxwell equations in 1D, 7,115 for the general relativistic Maxwell equations in 2D, 3,584 for the perfectly hyperbolic general relativistic Maxwell equations in 1D, 8,673 for the perfectly hyperbolic general relativistic Maxwell equations in 2D.
* **1,436 total definitions** (across both Lean and Rocq) and **884 total theorems** (across both Lean and Rocq).
* **39,718 lines of formally verified C code**.
  * With second-order finite volume algorithms: 1,477 for the general relativistic Maxwell equations in 1D, 2,524 for the general relativistic Maxwell equations in 2D, 3,668 for the general relativistic Maxwell equations in 3D, 1,698 for the perfectly hyperbolic general relativistic Maxwell equations in 1D, 2,930 for the perfectly hyperbolic general relativistic Maxwell equations in 2D, 4,264 for the perfectly hyperbolic general relativistic Maxwell equations in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 1,606 for the general relativistic Maxwell equations in 1D, 3,127 for the general relativistic Maxwell equations in 2D, 1,840 for the perfectly hyperbolic general relativistic Maxwell equations in 1D, 3,523 for the perfectly hyperbolic general relativistic Maxwell equations in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 1,708 for the general relativistic Maxwell equations in 1D, 4,232 for the general relativistic Maxwell equations in 2D, 1,969 for the perfectly hyperbolic general relativistic Maxwell equations in 1D, 5,152 for the perfectly hyperbolic general relativistic Maxwell equations in 2D.

## Further Details

In a generic curved spacetime (decomposed into spacelike hypersurfaces via the ADM decomposition), the general relativistic Maxwell equations of covariant electromagnetism combine a pair of hyperbolic evolution equations:

$$ \frac{\partial \mathbf{B}}{\partial t} + \nabla \times \left( \alpha \mathbf{D} + \boldsymbol\beta \times \mathbf{B} \right) = 0 $$

$$ \frac{\partial \mathbf{D}}{\partial t} - \nabla \times \left( \alpha \mathbf{B} - \boldsymbol\beta \times \mathbf{D} \right) = \rho_c \boldsymbol\beta - \alpha \mathbf{J} $$

with a pair of elliptic divergence constraints:

$$ \nabla \cdot \mathbf{D} = \rho_c $$

$$ \nabla \cdot \mathbf{B} = 0 $$

for electric field ${\mathbf{D}}$ (as perceived by *Eulerian observers*), magnetic field ${\mathbf{B}}$ (as perceived by *Eulerian observers*), spatial current density ${\mathbf{J}}$, spatial charge density ${\rho_c}$, spacetime lapse function ${\alpha}$, and spacetime shift vector field ${\boldsymbol\beta}$ (with the latter two objects deriving from the ADM formalism itself).

For full details of the equations, the numerical methods used for solving them, and the specific prompts used within Lanyon for running simulations, see [our technical deep dive on the general relativistic Maxwell equations of electromagnetism in curved spacetime](https://lanyon.ai/research/gr-maxwell/).

![Poloidal magnetic flux generated by a spinning black hole (the Wald solution), simulated with 256x256 cells in $r$ and ${\theta}$](wald_jet_final.png)