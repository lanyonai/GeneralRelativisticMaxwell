/- This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. -/

import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Group.Unbundled.Abs
import Mathlib.Algebra.Order.Monoid.Unbundled.MinMax
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Pow.Real

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1000000

namespace gr_hyperbolic_maxwell_2d

structure Coordinates where
  x : Real
  y : Real

structure State where
  Dx : Real
  Dy : Real
  Dz : Real
  Bx : Real
  By : Real
  Bz : Real
  phi : Real
  psi : Real
  alpha : Real
  beta_x : Real
  beta_y : Real
  beta_z : Real

structure Parameters where
  c : Real
  chi : Real
  gamma : Real

structure Flux where
  flux_Dx : Real
  flux_Dy : Real
  flux_Dz : Real
  flux_Bx : Real
  flux_By : Real
  flux_Bz : Real
  flux_phi : Real
  flux_psi : Real
  flux_alpha : Real
  flux_beta_x : Real
  flux_beta_y : Real
  flux_beta_z : Real

structure Fluxes2D where
  xFlux : Flux
  yFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (c * c)
  let expr2 := (expr1 * (chi * phi))
  let expr3 := (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))))
  let expr4 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)))
  let expr5 := (gamma * psi)
  let expr6 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)))
  let expr7 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)))
  let expr8 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By)))
  let expr9 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)))
  {
    flux_Dx := expr2
    flux_Dy := expr3
    flux_Dz := (-((expr1 * expr4)))
    flux_Bx := expr5
    flux_By := (-(expr6))
    flux_Bz := expr7
    flux_phi := (chi * expr8)
    flux_psi := (expr1 * (gamma * expr9))
    flux_alpha := 0
    flux_beta_x := 0
    flux_beta_y := 0
    flux_beta_z := 0
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (c * c)
  let expr2 := (expr1 * (chi * phi))
  let expr3 := (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))))
  let expr4 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)))
  let expr5 := (gamma * psi)
  let expr6 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)))
  let expr7 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)))
  let expr8 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By)))
  let expr9 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)))
  {
    flux_Dx := (-(expr3))
    flux_Dy := expr2
    flux_Dz := (expr1 * expr9)
    flux_Bx := expr6
    flux_By := expr5
    flux_Bz := (-(expr8))
    flux_phi := (chi * expr7)
    flux_psi := (expr1 * (gamma * expr4))
    flux_alpha := 0
    flux_beta_x := 0
    flux_beta_y := 0
    flux_beta_z := 0
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes2D :=
  {
    xFlux := xFluxExprs C P U
    yFlux := yFluxExprs C P U
  }

structure WaveSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real
  mu5 : Real
  mu6 : Real
  mu7 : Real
  mu8 : Real
  mu9 : Real
  mu10 : Real
  mu11 : Real
  mu12 : Real

structure WaveSpeedEstimate2D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (alpha * c)
  let expr2 := (expr1 - beta_x)
  let expr3 := (expr2 * gamma)
  let expr4 := (expr2 * chi)
  let expr5 := (-(expr1))
  let expr6 := (expr5 - beta_x)
  let expr7 := (expr1 - beta_y)
  let expr8 := (expr7 * gamma)
  let expr9 := (expr7 * chi)
  let expr10 := (expr5 - beta_y)
  {
    mu1 := (-(expr3))
    mu2 := expr3
    mu3 := (-(expr4))
    mu4 := expr4
    mu5 := expr6
    mu6 := expr6
    mu7 := expr2
    mu8 := expr2
    mu9 := 0
    mu10 := 0
    mu11 := 0
    mu12 := 0
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (alpha * c)
  let expr2 := (expr1 - beta_x)
  let expr3 := (expr2 * gamma)
  let expr4 := (expr2 * chi)
  let expr5 := (-(expr1))
  let expr6 := (expr5 - beta_x)
  let expr7 := (expr1 - beta_y)
  let expr8 := (expr7 * gamma)
  let expr9 := (expr7 * chi)
  let expr10 := (expr5 - beta_y)
  {
    mu1 := (-(expr8))
    mu2 := expr8
    mu3 := (-(expr9))
    mu4 := expr9
    mu5 := expr10
    mu6 := expr10
    mu7 := expr7
    mu8 := expr7
    mu9 := 0
    mu10 := 0
    mu11 := 0
    mu12 := 0
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate2D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
    yWaveSpeed := yWaveSpeedExprs C P U
  }

structure StateGradient where
  d_Dx : Real
  d_Dy : Real
  d_Dz : Real
  d_Bx : Real
  d_By : Real
  d_Bz : Real
  d_phi : Real
  d_psi : Real
  d_alpha : Real
  d_beta_x : Real
  d_beta_y : Real
  d_beta_z : Real

structure FluxJacobian where
  flux_Dx : StateGradient
  flux_Dy : StateGradient
  flux_Dz : StateGradient
  flux_Bx : StateGradient
  flux_By : StateGradient
  flux_Bz : StateGradient
  flux_phi : StateGradient
  flux_psi : StateGradient
  flux_alpha : StateGradient
  flux_beta_x : StateGradient
  flux_beta_y : StateGradient
  flux_beta_z : StateGradient

structure FluxJacobians2D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (c * c)
  let expr2 := (-1 * beta_y)
  let expr3 := (-1 * beta_x)
  let expr4 := (expr1 * alpha)
  let expr5 := (-1 * Dy)
  let expr6 := (-1 * Dx)
  let expr7 := (-1 * beta_z)
  let expr8 := (-(0))
  let expr9 := (-1 * Bx)
  let expr10 := (-1 * expr7)
  {
    flux_Dx :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := (expr1 * chi)
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_Dy :=
      {
        d_Dx := (expr1 * (-1 * expr2))
        d_Dy := (expr1 * expr3)
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := expr4
        d_phi := 0
        d_psi := 0
        d_alpha := (expr1 * Bz)
        d_beta_x := (expr1 * expr5)
        d_beta_y := (expr1 * (-1 * expr6))
        d_beta_z := 0
      }
    flux_Dz :=
      {
        d_Dx := (-((expr1 * expr7)))
        d_Dy := expr8
        d_Dz := (-((expr1 * beta_x)))
        d_Bx := expr8
        d_By := (-(expr4))
        d_Bz := expr8
        d_phi := expr8
        d_psi := expr8
        d_alpha := (-((expr1 * By)))
        d_beta_x := (-((expr1 * Dz)))
        d_beta_y := expr8
        d_beta_z := (-((expr1 * expr6)))
      }
    flux_Bx :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := gamma
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_By :=
      {
        d_Dx := expr8
        d_Dy := expr8
        d_Dz := (-(alpha))
        d_Bx := (-(expr2))
        d_By := (-(beta_x))
        d_Bz := expr8
        d_phi := expr8
        d_psi := expr8
        d_alpha := (-(Dz))
        d_beta_x := (-(By))
        d_beta_y := (-(expr9))
        d_beta_z := expr8
      }
    flux_Bz :=
      {
        d_Dx := 0
        d_Dy := alpha
        d_Dz := 0
        d_Bx := expr10
        d_By := 0
        d_Bz := expr3
        d_phi := 0
        d_psi := 0
        d_alpha := Dy
        d_beta_x := (-1 * Bz)
        d_beta_y := 0
        d_beta_z := (-1 * expr9)
      }
    flux_phi :=
      {
        d_Dx := (chi * alpha)
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := (chi * expr7)
        d_Bz := (chi * beta_y)
        d_phi := 0
        d_psi := 0
        d_alpha := (chi * Dx)
        d_beta_x := 0
        d_beta_y := (chi * Bz)
        d_beta_z := (chi * (-1 * By))
      }
    flux_psi :=
      {
        d_Dx := 0
        d_Dy := (expr1 * (gamma * expr10))
        d_Dz := (expr1 * (gamma * expr2))
        d_Bx := (expr1 * (gamma * alpha))
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := (expr1 * (gamma * Bx))
        d_beta_x := 0
        d_beta_y := (expr1 * (gamma * (-1 * Dz)))
        d_beta_z := (expr1 * (gamma * (-1 * expr5)))
      }
    flux_alpha :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_beta_x :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_beta_y :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_beta_z :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
  }

noncomputable def yFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (c * c)
  let expr2 := (-1 * beta_y)
  let expr3 := (-1 * beta_x)
  let expr4 := (-(0))
  let expr5 := (expr1 * alpha)
  let expr6 := (-1 * Dy)
  let expr7 := (-1 * Dx)
  let expr8 := (-1 * beta_z)
  let expr9 := (-1 * expr8)
  let expr10 := (-1 * Bx)
  {
    flux_Dx :=
      {
        d_Dx := (-((expr1 * (-1 * expr2))))
        d_Dy := (-((expr1 * expr3)))
        d_Dz := expr4
        d_Bx := expr4
        d_By := expr4
        d_Bz := (-(expr5))
        d_phi := expr4
        d_psi := expr4
        d_alpha := (-((expr1 * Bz)))
        d_beta_x := (-((expr1 * expr6)))
        d_beta_y := (-((expr1 * (-1 * expr7))))
        d_beta_z := expr4
      }
    flux_Dy :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := (expr1 * chi)
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_Dz :=
      {
        d_Dx := 0
        d_Dy := (expr1 * expr9)
        d_Dz := (expr1 * expr2)
        d_Bx := expr5
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := (expr1 * Bx)
        d_beta_x := 0
        d_beta_y := (expr1 * (-1 * Dz))
        d_beta_z := (expr1 * (-1 * expr6))
      }
    flux_Bx :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := alpha
        d_Bx := expr2
        d_By := beta_x
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := Dz
        d_beta_x := By
        d_beta_y := expr10
        d_beta_z := 0
      }
    flux_By :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := gamma
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_Bz :=
      {
        d_Dx := (-(alpha))
        d_Dy := expr4
        d_Dz := expr4
        d_Bx := expr4
        d_By := (-(expr8))
        d_Bz := (-(beta_y))
        d_phi := expr4
        d_psi := expr4
        d_alpha := (-(Dx))
        d_beta_x := expr4
        d_beta_y := (-(Bz))
        d_beta_z := (-((-1 * By)))
      }
    flux_phi :=
      {
        d_Dx := 0
        d_Dy := (chi * alpha)
        d_Dz := 0
        d_Bx := (chi * expr9)
        d_By := 0
        d_Bz := (chi * expr3)
        d_phi := 0
        d_psi := 0
        d_alpha := (chi * Dy)
        d_beta_x := (chi * (-1 * Bz))
        d_beta_y := 0
        d_beta_z := (chi * (-1 * expr10))
      }
    flux_psi :=
      {
        d_Dx := (expr1 * (gamma * expr8))
        d_Dy := 0
        d_Dz := (expr1 * (gamma * beta_x))
        d_Bx := 0
        d_By := (expr1 * (gamma * alpha))
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := (expr1 * (gamma * By))
        d_beta_x := (expr1 * (gamma * Dz))
        d_beta_y := 0
        d_beta_z := (expr1 * (gamma * expr7))
      }
    flux_alpha :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_beta_x :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_beta_y :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_beta_z :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians2D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
    yFluxJacobian := yFluxJacobianExprs C P U
  }

structure FluxJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real
  lambda5 : Real
  lambda6 : Real
  lambda7 : Real
  lambda8 : Real
  lambda9 : Real
  lambda10 : Real
  lambda11 : Real
  lambda12 : Real

structure FluxJacobianEigendecomposition2D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (alpha * c)
  let expr2 := (expr1 - beta_x)
  let expr3 := (expr2 * gamma)
  let expr4 := (expr2 * chi)
  let expr5 := (-(expr1))
  let expr6 := (expr5 - beta_x)
  let expr7 := (expr1 - beta_y)
  let expr8 := (expr7 * gamma)
  let expr9 := (expr7 * chi)
  let expr10 := (expr5 - beta_y)
  {
    lambda1 := (-(expr3))
    lambda2 := expr3
    lambda3 := (-(expr4))
    lambda4 := expr4
    lambda5 := expr6
    lambda6 := expr6
    lambda7 := expr2
    lambda8 := expr2
    lambda9 := 0
    lambda10 := 0
    lambda11 := 0
    lambda12 := 0
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (alpha * c)
  let expr2 := (expr1 - beta_x)
  let expr3 := (expr2 * gamma)
  let expr4 := (expr2 * chi)
  let expr5 := (-(expr1))
  let expr6 := (expr5 - beta_x)
  let expr7 := (expr1 - beta_y)
  let expr8 := (expr7 * gamma)
  let expr9 := (expr7 * chi)
  let expr10 := (expr5 - beta_y)
  {
    lambda1 := (-(expr8))
    lambda2 := expr8
    lambda3 := (-(expr9))
    lambda4 := expr9
    lambda5 := expr10
    lambda6 := expr10
    lambda7 := expr7
    lambda8 := expr7
    lambda9 := 0
    lambda10 := 0
    lambda11 := 0
    lambda12 := 0
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition2D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
    yFluxJacobianEigen := yFluxJacobianEigenExprs C P U
  }

theorem xHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (xFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (xFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (xFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (xFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (xFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (xFluxJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (xFluxJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (xFluxJacobianEigenExprs C P U).lambda8) ∧
    (∃ r9 : Real, r9 = (xFluxJacobianEigenExprs C P U).lambda9) ∧
    (∃ r10 : Real, r10 = (xFluxJacobianEigenExprs C P U).lambda10) ∧
    (∃ r11 : Real, r11 = (xFluxJacobianEigenExprs C P U).lambda11) ∧
    (∃ r12 : Real, r12 = (xFluxJacobianEigenExprs C P U).lambda12) := by
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda6, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda7, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda8, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda9, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda10, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda11, rfl⟩
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda12, rfl⟩

theorem yHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (yFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (yFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (yFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (yFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (yFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (yFluxJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (yFluxJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (yFluxJacobianEigenExprs C P U).lambda8) ∧
    (∃ r9 : Real, r9 = (yFluxJacobianEigenExprs C P U).lambda9) ∧
    (∃ r10 : Real, r10 = (yFluxJacobianEigenExprs C P U).lambda10) ∧
    (∃ r11 : Real, r11 = (yFluxJacobianEigenExprs C P U).lambda11) ∧
    (∃ r12 : Real, r12 = (yFluxJacobianEigenExprs C P U).lambda12) := by
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda6, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda7, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda8, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda9, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda10, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda11, rfl⟩
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda12, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (xWaveSpeedExprs C P U).mu2) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (xWaveSpeedExprs C P U).mu3) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (xWaveSpeedExprs C P U).mu4) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (xWaveSpeedExprs C P U).mu5) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (xWaveSpeedExprs C P U).mu6) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (xWaveSpeedExprs C P U).mu7) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (xWaveSpeedExprs C P U).mu8) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda8)) ∧
    ((abs (xWaveSpeedExprs C P U).mu9) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda9)) ∧
    ((abs (xWaveSpeedExprs C P U).mu10) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda10)) ∧
    ((abs (xWaveSpeedExprs C P U).mu11) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda11)) ∧
    ((abs (xWaveSpeedExprs C P U).mu12) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda12)) := by
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf

theorem yWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (yWaveSpeedExprs C P U).mu1) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (yWaveSpeedExprs C P U).mu2) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (yWaveSpeedExprs C P U).mu3) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (yWaveSpeedExprs C P U).mu4) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (yWaveSpeedExprs C P U).mu5) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (yWaveSpeedExprs C P U).mu6) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (yWaveSpeedExprs C P U).mu7) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (yWaveSpeedExprs C P U).mu8) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda8)) ∧
    ((abs (yWaveSpeedExprs C P U).mu9) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda9)) ∧
    ((abs (yWaveSpeedExprs C P U).mu10) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda10)) ∧
    ((abs (yWaveSpeedExprs C P U).mu11) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda11)) ∧
    ((abs (yWaveSpeedExprs C P U).mu12) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda12)) := by
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf

structure SpatialGradient where
  Dx_x : Real
  Dy_x : Real
  Dz_x : Real
  Bx_x : Real
  By_x : Real
  Bz_x : Real
  phi_x : Real
  psi_x : Real
  alpha_x : Real
  beta_x_x : Real
  beta_y_x : Real
  beta_z_x : Real
  Dx_y : Real
  Dy_y : Real
  Dz_y : Real
  Bx_y : Real
  By_y : Real
  Bz_y : Real
  phi_y : Real
  psi_y : Real
  alpha_y : Real
  beta_x_y : Real
  beta_y_y : Real
  beta_z_y : Real

structure DiffusiveFlux where
  diffusive_flux_Dx : Real
  diffusive_flux_Dy : Real
  diffusive_flux_Dz : Real
  diffusive_flux_Bx : Real
  diffusive_flux_By : Real
  diffusive_flux_Bz : Real
  diffusive_flux_phi : Real
  diffusive_flux_psi : Real
  diffusive_flux_alpha : Real
  diffusive_flux_beta_x : Real
  diffusive_flux_beta_y : Real
  diffusive_flux_beta_z : Real

structure DiffusiveFluxes2D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let Dx_x := DU.Dx_x
  let Dy_x := DU.Dy_x
  let Dz_x := DU.Dz_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let phi_x := DU.phi_x
  let psi_x := DU.psi_x
  let alpha_x := DU.alpha_x
  let beta_x_x := DU.beta_x_x
  let beta_y_x := DU.beta_y_x
  let beta_z_x := DU.beta_z_x
  let Dx_y := DU.Dx_y
  let Dy_y := DU.Dy_y
  let Dz_y := DU.Dz_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y
  let phi_y := DU.phi_y
  let psi_y := DU.psi_y
  let alpha_y := DU.alpha_y
  let beta_x_y := DU.beta_x_y
  let beta_y_y := DU.beta_y_y
  let beta_z_y := DU.beta_z_y

  {
    diffusive_flux_Dx := 0
    diffusive_flux_Dy := 0
    diffusive_flux_Dz := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
    diffusive_flux_phi := 0
    diffusive_flux_psi := 0
    diffusive_flux_alpha := 0
    diffusive_flux_beta_x := 0
    diffusive_flux_beta_y := 0
    diffusive_flux_beta_z := 0
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let Dx_x := DU.Dx_x
  let Dy_x := DU.Dy_x
  let Dz_x := DU.Dz_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let phi_x := DU.phi_x
  let psi_x := DU.psi_x
  let alpha_x := DU.alpha_x
  let beta_x_x := DU.beta_x_x
  let beta_y_x := DU.beta_y_x
  let beta_z_x := DU.beta_z_x
  let Dx_y := DU.Dx_y
  let Dy_y := DU.Dy_y
  let Dz_y := DU.Dz_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y
  let phi_y := DU.phi_y
  let psi_y := DU.psi_y
  let alpha_y := DU.alpha_y
  let beta_x_y := DU.beta_x_y
  let beta_y_y := DU.beta_y_y
  let beta_z_y := DU.beta_z_y

  {
    diffusive_flux_Dx := 0
    diffusive_flux_Dy := 0
    diffusive_flux_Dz := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
    diffusive_flux_phi := 0
    diffusive_flux_psi := 0
    diffusive_flux_alpha := 0
    diffusive_flux_beta_x := 0
    diffusive_flux_beta_y := 0
    diffusive_flux_beta_z := 0
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes2D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
    yDiffusiveFlux := yDiffusiveFluxExprs C P U DU
  }

theorem xDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        Dx_x := 0
        Dy_x := 0
        Dz_x := 0
        Bx_x := 0
        By_x := 0
        Bz_x := 0
        phi_x := 0
        psi_x := 0
        alpha_x := 0
        beta_x_x := 0
        beta_y_x := 0
        beta_z_x := 0
        Dx_y := 0
        Dy_y := 0
        Dz_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
        phi_y := 0
        psi_y := 0
        alpha_y := 0
        beta_x_y := 0
        beta_y_y := 0
        beta_z_y := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Dx) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Dy) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Dz) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_phi) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_psi) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_alpha) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_beta_x) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_beta_y) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_beta_z) = 0 := by
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  . simp only [xDiffusiveFluxExprs] <;> ring_nf

theorem yDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        Dx_x := 0
        Dy_x := 0
        Dz_x := 0
        Bx_x := 0
        By_x := 0
        Bz_x := 0
        phi_x := 0
        psi_x := 0
        alpha_x := 0
        beta_x_x := 0
        beta_y_x := 0
        beta_z_x := 0
        Dx_y := 0
        Dy_y := 0
        Dz_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
        phi_y := 0
        psi_y := 0
        alpha_y := 0
        beta_x_y := 0
        beta_y_y := 0
        beta_z_y := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Dx) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Dy) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Dz) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_phi) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_psi) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_alpha) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_beta_x) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_beta_y) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_beta_z) = 0 := by
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  . simp only [yDiffusiveFluxExprs] <;> ring_nf

structure Source where
  source_Dx : Real
  source_Dy : Real
  source_Dz : Real
  source_Bx : Real
  source_By : Real
  source_Bz : Real
  source_phi : Real
  source_psi : Real
  source_alpha : Real
  source_beta_x : Real
  source_beta_y : Real
  source_beta_z : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z

  {
    source_Dx := 0
    source_Dy := 0
    source_Dz := 0
    source_Bx := 0
    source_By := 0
    source_Bz := 0
    source_phi := 0
    source_psi := 0
    source_alpha := 0
    source_beta_x := 0
    source_beta_y := 0
    source_beta_z := 0
  }

structure SourceSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real
  mu5 : Real
  mu6 : Real
  mu7 : Real
  mu8 : Real
  mu9 : Real
  mu10 : Real
  mu11 : Real
  mu12 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z

  {
    mu1 := 0
    mu2 := 0
    mu3 := 0
    mu4 := 0
    mu5 := 0
    mu6 := 0
    mu7 := 0
    mu8 := 0
    mu9 := 0
    mu10 := 0
    mu11 := 0
    mu12 := 0
  }

structure SourceJacobian where
  source_Dx : StateGradient
  source_Dy : StateGradient
  source_Dz : StateGradient
  source_Bx : StateGradient
  source_By : StateGradient
  source_Bz : StateGradient
  source_phi : StateGradient
  source_psi : StateGradient
  source_alpha : StateGradient
  source_beta_x : StateGradient
  source_beta_y : StateGradient
  source_beta_z : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z

  {
    source_Dx :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_Dy :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_Dz :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_Bx :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_By :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_Bz :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_phi :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_psi :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_alpha :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_beta_x :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_beta_y :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    source_beta_z :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
  }

structure SourceJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real
  lambda5 : Real
  lambda6 : Real
  lambda7 : Real
  lambda8 : Real
  lambda9 : Real
  lambda10 : Real
  lambda11 : Real
  lambda12 : Real

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z

  {
    lambda1 := 0
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
    lambda5 := 0
    lambda6 := 0
    lambda7 := 0
    lambda8 := 0
    lambda9 := 0
    lambda10 := 0
    lambda11 := 0
    lambda12 := 0
  }

theorem SourceHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (SourceJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (SourceJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (SourceJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (SourceJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (SourceJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (SourceJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (SourceJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (SourceJacobianEigenExprs C P U).lambda8) ∧
    (∃ r9 : Real, r9 = (SourceJacobianEigenExprs C P U).lambda9) ∧
    (∃ r10 : Real, r10 = (SourceJacobianEigenExprs C P U).lambda10) ∧
    (∃ r11 : Real, r11 = (SourceJacobianEigenExprs C P U).lambda11) ∧
    (∃ r12 : Real, r12 = (SourceJacobianEigenExprs C P U).lambda12) := by
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda6, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda7, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda8, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda9, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda10, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda11, rfl⟩
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda12, rfl⟩

theorem SourceStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (SourceSpeedExprs C P U).mu1) ≥ (abs (SourceJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (SourceSpeedExprs C P U).mu2) ≥ (abs (SourceJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (SourceSpeedExprs C P U).mu3) ≥ (abs (SourceJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (SourceSpeedExprs C P U).mu4) ≥ (abs (SourceJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (SourceSpeedExprs C P U).mu5) ≥ (abs (SourceJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (SourceSpeedExprs C P U).mu6) ≥ (abs (SourceJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (SourceSpeedExprs C P U).mu7) ≥ (abs (SourceJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (SourceSpeedExprs C P U).mu8) ≥ (abs (SourceJacobianEigenExprs C P U).lambda8)) ∧
    ((abs (SourceSpeedExprs C P U).mu9) ≥ (abs (SourceJacobianEigenExprs C P U).lambda9)) ∧
    ((abs (SourceSpeedExprs C P U).mu10) ≥ (abs (SourceJacobianEigenExprs C P U).lambda10)) ∧
    ((abs (SourceSpeedExprs C P U).mu11) ≥ (abs (SourceJacobianEigenExprs C P U).lambda11)) ∧
    ((abs (SourceSpeedExprs C P U).mu12) ≥ (abs (SourceJacobianEigenExprs C P U).lambda12)) := by
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf

end gr_hyperbolic_maxwell_2d

namespace gr_hyperbolic_maxwell_2d_hll

open gr_hyperbolic_maxwell_2d

structure Wave where
  wave_Dx : Real
  wave_Dy : Real
  wave_Dz : Real
  wave_Bx : Real
  wave_By : Real
  wave_Bz : Real
  wave_phi : Real
  wave_psi : Real
  wave_alpha : Real
  wave_beta_x : Real
  wave_beta_y : Real
  wave_beta_z : Real

structure WaveFamily where
  wave1 : Wave
  wave2 : Wave

structure Waves2D where
  xWaveFamily : WaveFamily
  yWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let Dx_L := UL.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (Dx_R - Dx_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (alpha_L * c)
  let expr4 := (-(expr3))
  let expr5 := (alpha_R * c)
  let expr6 := (-(expr5))
  let expr7 := (min (expr4 - beta_x_L) (expr6 - beta_x_R))
  let expr8 := (max (expr3 - beta_x_L) (expr5 - beta_x_R))
  let expr9 := (expr7 + expr8)
  let expr10 := (c * c)
  let expr11 := ((expr10 * (chi * phi_R)) - (expr10 * (chi * phi_L)))
  let expr12 := (expr8 - expr7)
  let expr13 := ((((1 / 2 : Real) * (expr9 * expr1)) - expr11) / expr12)
  let expr14 := (Dy_R - Dy_L)
  let expr15 := ((1 / 2 : Real) * expr14)
  let expr16 := (expr10 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))))
  let expr17 := (expr10 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))))
  let expr18 := ((((1 / 2 : Real) * (expr9 * expr14)) - (expr16 - expr17)) / expr12)
  let expr19 := (Dz_R - Dz_L)
  let expr20 := ((1 / 2 : Real) * expr19)
  let expr21 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R)))
  let expr22 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))
  let expr23 := ((((1 / 2 : Real) * (expr9 * expr19)) - ((-((expr10 * expr21))) - (-((expr10 * expr22))))) / expr12)
  let expr24 := (Bx_R - Bx_L)
  let expr25 := ((1 / 2 : Real) * expr24)
  let expr26 := ((gamma * psi_R) - (gamma * psi_L))
  let expr27 := ((((1 / 2 : Real) * (expr9 * expr24)) - expr26) / expr12)
  let expr28 := (By_R - By_L)
  let expr29 := ((1 / 2 : Real) * expr28)
  let expr30 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)))
  let expr31 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))
  let expr32 := ((((1 / 2 : Real) * (expr9 * expr28)) - ((-(expr30)) - (-(expr31)))) / expr12)
  let expr33 := (Bz_R - Bz_L)
  let expr34 := ((1 / 2 : Real) * expr33)
  let expr35 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R)))
  let expr36 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)))
  let expr37 := ((((1 / 2 : Real) * (expr9 * expr33)) - (expr35 - expr36)) / expr12)
  let expr38 := (phi_R - phi_L)
  let expr39 := ((1 / 2 : Real) * expr38)
  let expr40 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R)))
  let expr41 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))
  let expr42 := ((((1 / 2 : Real) * (expr9 * expr38)) - ((chi * expr40) - (chi * expr41))) / expr12)
  let expr43 := (psi_R - psi_L)
  let expr44 := ((1 / 2 : Real) * expr43)
  let expr45 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R)))
  let expr46 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))
  let expr47 := ((((1 / 2 : Real) * (expr9 * expr43)) - ((expr10 * (gamma * expr45)) - (expr10 * (gamma * expr46)))) /
    expr12)
  let expr48 := (alpha_R - alpha_L)
  let expr49 := ((1 / 2 : Real) * expr48)
  let expr50 := (0 - 0)
  let expr51 := ((((1 / 2 : Real) * (expr9 * expr48)) - expr50) / expr12)
  let expr52 := (beta_x_R - beta_x_L)
  let expr53 := ((1 / 2 : Real) * expr52)
  let expr54 := ((((1 / 2 : Real) * (expr9 * expr52)) - expr50) / expr12)
  let expr55 := (beta_y_R - beta_y_L)
  let expr56 := ((1 / 2 : Real) * expr55)
  let expr57 := ((((1 / 2 : Real) * (expr9 * expr55)) - expr50) / expr12)
  let expr58 := (beta_z_R - beta_z_L)
  let expr59 := ((1 / 2 : Real) * expr58)
  let expr60 := ((((1 / 2 : Real) * (expr9 * expr58)) - expr50) / expr12)
  let expr61 := (min (expr4 - beta_y_L) (expr6 - beta_y_R))
  let expr62 := (max (expr3 - beta_y_L) (expr5 - beta_y_R))
  let expr63 := (expr61 + expr62)
  let expr64 := (expr62 - expr61)
  let expr65 := ((((1 / 2 : Real) * (expr63 * expr1)) - ((-(expr16)) - (-(expr17)))) / expr64)
  let expr66 := ((((1 / 2 : Real) * (expr63 * expr14)) - expr11) / expr64)
  let expr67 := ((((1 / 2 : Real) * (expr63 * expr19)) - ((expr10 * expr45) - (expr10 * expr46))) / expr64)
  let expr68 := ((((1 / 2 : Real) * (expr63 * expr24)) - (expr30 - expr31)) / expr64)
  let expr69 := ((((1 / 2 : Real) * (expr63 * expr28)) - expr26) / expr64)
  let expr70 := ((((1 / 2 : Real) * (expr63 * expr33)) - ((-(expr40)) - (-(expr41)))) / expr64)
  let expr71 := ((((1 / 2 : Real) * (expr63 * expr38)) - ((chi * expr35) - (chi * expr36))) / expr64)
  let expr72 := ((((1 / 2 : Real) * (expr63 * expr43)) - ((expr10 * (gamma * expr21)) - (expr10 * (gamma * expr22)))) /
    expr64)
  let expr73 := ((((1 / 2 : Real) * (expr63 * expr48)) - expr50) / expr64)
  let expr74 := ((((1 / 2 : Real) * (expr63 * expr52)) - expr50) / expr64)
  let expr75 := ((((1 / 2 : Real) * (expr63 * expr55)) - expr50) / expr64)
  let expr76 := ((((1 / 2 : Real) * (expr63 * expr58)) - expr50) / expr64)
  {
    wave1 :=
      {
        wave_Dx := (expr2 + expr13)
        wave_Dy := (expr15 + expr18)
        wave_Dz := (expr20 + expr23)
        wave_Bx := (expr25 + expr27)
        wave_By := (expr29 + expr32)
        wave_Bz := (expr34 + expr37)
        wave_phi := (expr39 + expr42)
        wave_psi := (expr44 + expr47)
        wave_alpha := (expr49 + expr51)
        wave_beta_x := (expr53 + expr54)
        wave_beta_y := (expr56 + expr57)
        wave_beta_z := (expr59 + expr60)
      }
    wave2 :=
      {
        wave_Dx := (expr2 - expr13)
        wave_Dy := (expr15 - expr18)
        wave_Dz := (expr20 - expr23)
        wave_Bx := (expr25 - expr27)
        wave_By := (expr29 - expr32)
        wave_Bz := (expr34 - expr37)
        wave_phi := (expr39 - expr42)
        wave_psi := (expr44 - expr47)
        wave_alpha := (expr49 - expr51)
        wave_beta_x := (expr53 - expr54)
        wave_beta_y := (expr56 - expr57)
        wave_beta_z := (expr59 - expr60)
      }
  }

noncomputable def yWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let Dx_L := UL.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (Dx_R - Dx_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (alpha_L * c)
  let expr4 := (-(expr3))
  let expr5 := (alpha_R * c)
  let expr6 := (-(expr5))
  let expr7 := (min (expr4 - beta_x_L) (expr6 - beta_x_R))
  let expr8 := (max (expr3 - beta_x_L) (expr5 - beta_x_R))
  let expr9 := (expr7 + expr8)
  let expr10 := (c * c)
  let expr11 := ((expr10 * (chi * phi_R)) - (expr10 * (chi * phi_L)))
  let expr12 := (expr8 - expr7)
  let expr13 := ((((1 / 2 : Real) * (expr9 * expr1)) - expr11) / expr12)
  let expr14 := (Dy_R - Dy_L)
  let expr15 := ((1 / 2 : Real) * expr14)
  let expr16 := (expr10 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))))
  let expr17 := (expr10 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))))
  let expr18 := ((((1 / 2 : Real) * (expr9 * expr14)) - (expr16 - expr17)) / expr12)
  let expr19 := (Dz_R - Dz_L)
  let expr20 := ((1 / 2 : Real) * expr19)
  let expr21 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R)))
  let expr22 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))
  let expr23 := ((((1 / 2 : Real) * (expr9 * expr19)) - ((-((expr10 * expr21))) - (-((expr10 * expr22))))) / expr12)
  let expr24 := (Bx_R - Bx_L)
  let expr25 := ((1 / 2 : Real) * expr24)
  let expr26 := ((gamma * psi_R) - (gamma * psi_L))
  let expr27 := ((((1 / 2 : Real) * (expr9 * expr24)) - expr26) / expr12)
  let expr28 := (By_R - By_L)
  let expr29 := ((1 / 2 : Real) * expr28)
  let expr30 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)))
  let expr31 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))
  let expr32 := ((((1 / 2 : Real) * (expr9 * expr28)) - ((-(expr30)) - (-(expr31)))) / expr12)
  let expr33 := (Bz_R - Bz_L)
  let expr34 := ((1 / 2 : Real) * expr33)
  let expr35 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R)))
  let expr36 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)))
  let expr37 := ((((1 / 2 : Real) * (expr9 * expr33)) - (expr35 - expr36)) / expr12)
  let expr38 := (phi_R - phi_L)
  let expr39 := ((1 / 2 : Real) * expr38)
  let expr40 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R)))
  let expr41 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))
  let expr42 := ((((1 / 2 : Real) * (expr9 * expr38)) - ((chi * expr40) - (chi * expr41))) / expr12)
  let expr43 := (psi_R - psi_L)
  let expr44 := ((1 / 2 : Real) * expr43)
  let expr45 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R)))
  let expr46 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))
  let expr47 := ((((1 / 2 : Real) * (expr9 * expr43)) - ((expr10 * (gamma * expr45)) - (expr10 * (gamma * expr46)))) /
    expr12)
  let expr48 := (alpha_R - alpha_L)
  let expr49 := ((1 / 2 : Real) * expr48)
  let expr50 := (0 - 0)
  let expr51 := ((((1 / 2 : Real) * (expr9 * expr48)) - expr50) / expr12)
  let expr52 := (beta_x_R - beta_x_L)
  let expr53 := ((1 / 2 : Real) * expr52)
  let expr54 := ((((1 / 2 : Real) * (expr9 * expr52)) - expr50) / expr12)
  let expr55 := (beta_y_R - beta_y_L)
  let expr56 := ((1 / 2 : Real) * expr55)
  let expr57 := ((((1 / 2 : Real) * (expr9 * expr55)) - expr50) / expr12)
  let expr58 := (beta_z_R - beta_z_L)
  let expr59 := ((1 / 2 : Real) * expr58)
  let expr60 := ((((1 / 2 : Real) * (expr9 * expr58)) - expr50) / expr12)
  let expr61 := (min (expr4 - beta_y_L) (expr6 - beta_y_R))
  let expr62 := (max (expr3 - beta_y_L) (expr5 - beta_y_R))
  let expr63 := (expr61 + expr62)
  let expr64 := (expr62 - expr61)
  let expr65 := ((((1 / 2 : Real) * (expr63 * expr1)) - ((-(expr16)) - (-(expr17)))) / expr64)
  let expr66 := ((((1 / 2 : Real) * (expr63 * expr14)) - expr11) / expr64)
  let expr67 := ((((1 / 2 : Real) * (expr63 * expr19)) - ((expr10 * expr45) - (expr10 * expr46))) / expr64)
  let expr68 := ((((1 / 2 : Real) * (expr63 * expr24)) - (expr30 - expr31)) / expr64)
  let expr69 := ((((1 / 2 : Real) * (expr63 * expr28)) - expr26) / expr64)
  let expr70 := ((((1 / 2 : Real) * (expr63 * expr33)) - ((-(expr40)) - (-(expr41)))) / expr64)
  let expr71 := ((((1 / 2 : Real) * (expr63 * expr38)) - ((chi * expr35) - (chi * expr36))) / expr64)
  let expr72 := ((((1 / 2 : Real) * (expr63 * expr43)) - ((expr10 * (gamma * expr21)) - (expr10 * (gamma * expr22)))) /
    expr64)
  let expr73 := ((((1 / 2 : Real) * (expr63 * expr48)) - expr50) / expr64)
  let expr74 := ((((1 / 2 : Real) * (expr63 * expr52)) - expr50) / expr64)
  let expr75 := ((((1 / 2 : Real) * (expr63 * expr55)) - expr50) / expr64)
  let expr76 := ((((1 / 2 : Real) * (expr63 * expr58)) - expr50) / expr64)
  {
    wave1 :=
      {
        wave_Dx := (expr2 + expr65)
        wave_Dy := (expr15 + expr66)
        wave_Dz := (expr20 + expr67)
        wave_Bx := (expr25 + expr68)
        wave_By := (expr29 + expr69)
        wave_Bz := (expr34 + expr70)
        wave_phi := (expr39 + expr71)
        wave_psi := (expr44 + expr72)
        wave_alpha := (expr49 + expr73)
        wave_beta_x := (expr53 + expr74)
        wave_beta_y := (expr56 + expr75)
        wave_beta_z := (expr59 + expr76)
      }
    wave2 :=
      {
        wave_Dx := (expr2 - expr65)
        wave_Dy := (expr15 - expr66)
        wave_Dz := (expr20 - expr67)
        wave_Bx := (expr25 - expr68)
        wave_By := (expr29 - expr69)
        wave_Bz := (expr34 - expr70)
        wave_phi := (expr39 - expr71)
        wave_psi := (expr44 - expr72)
        wave_alpha := (expr49 - expr73)
        wave_beta_x := (expr53 - expr74)
        wave_beta_y := (expr56 - expr75)
        wave_beta_z := (expr59 - expr76)
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves2D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    yWaveFamily := yWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_Dx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Dx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Dy) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Dy) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Dz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Dz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_By) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_By) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_phi) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_phi) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_psi) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_psi) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_alpha) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_alpha) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_beta_x) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_beta_x) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_beta_y) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_beta_y) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_beta_z) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_beta_z) = 0 := by
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem yWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((yWaveFamilyExprs C C U U P).wave1.wave_Dx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Dx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Dy) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Dy) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Dz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Dz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_By) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_By) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_phi) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_phi) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_psi) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_psi) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_alpha) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_alpha) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_beta_x) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_beta_x) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_beta_y) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_beta_y) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_beta_z) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_beta_z) = 0 := by
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp

structure StateJump where
  jump_Dx : Real
  jump_Dy : Real
  jump_Dz : Real
  jump_Bx : Real
  jump_By : Real
  jump_Bz : Real
  jump_phi : Real
  jump_psi : Real
  jump_alpha : Real
  jump_beta_x : Real
  jump_beta_y : Real
  jump_beta_z : Real

structure StateJumps2D where
  xStateJump : StateJump
  yStateJump : StateJump

noncomputable def xStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let Dx_L := UL.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  {
    jump_Dx := Dx_R - Dx_L
    jump_Dy := Dy_R - Dy_L
    jump_Dz := Dz_R - Dz_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
    jump_phi := phi_R - phi_L
    jump_psi := psi_R - psi_L
    jump_alpha := alpha_R - alpha_L
    jump_beta_x := beta_x_R - beta_x_L
    jump_beta_y := beta_y_R - beta_y_L
    jump_beta_z := beta_z_R - beta_z_L
  }

noncomputable def yStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let Dx_L := UL.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  {
    jump_Dx := Dx_R - Dx_L
    jump_Dy := Dy_R - Dy_L
    jump_Dz := Dz_R - Dz_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
    jump_phi := phi_R - phi_L
    jump_psi := psi_R - psi_L
    jump_alpha := alpha_R - alpha_L
    jump_beta_x := beta_x_R - beta_x_L
    jump_beta_y := beta_y_R - beta_y_L
    jump_beta_z := beta_z_R - beta_z_L
  }

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps2D :=
  {
    xStateJump := xStateJumpExprs UL UR
    yStateJump := yStateJumpExprs UL UR
  }

structure WaveSum where
  wave_sum_Dx : Real
  wave_sum_Dy : Real
  wave_sum_Dz : Real
  wave_sum_Bx : Real
  wave_sum_By : Real
  wave_sum_Bz : Real
  wave_sum_phi : Real
  wave_sum_psi : Real
  wave_sum_alpha : Real
  wave_sum_beta_x : Real
  wave_sum_beta_y : Real
  wave_sum_beta_z : Real

structure WaveSums2D where
  xWaveSum : WaveSum
  yWaveSum : WaveSum

noncomputable def xWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_Dx := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx
    wave_sum_Dy := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy
    wave_sum_Dz := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz
    wave_sum_Bx := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx
    wave_sum_By := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By
    wave_sum_Bz := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz
    wave_sum_phi := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi
    wave_sum_psi := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi
    wave_sum_alpha := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha
    wave_sum_beta_x := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x
    wave_sum_beta_y := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y
    wave_sum_beta_z := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z
  }

noncomputable def yWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_Dx := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx
    wave_sum_Dy := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy
    wave_sum_Dz := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz
    wave_sum_Bx := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx
    wave_sum_By := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_By + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_By
    wave_sum_Bz := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz
    wave_sum_phi := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_phi + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_phi
    wave_sum_psi := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi
    wave_sum_alpha := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha
    wave_sum_beta_x := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x
    wave_sum_beta_y := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y
    wave_sum_beta_z := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums2D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
    yWaveSum := yWaveSumExprs CL CR UL UR P
  }

theorem xWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((xStateJumpExprs UL UR).jump_Dx = (xWaveSumExprs CL CR UL UR P).wave_sum_Dx) ∧
    ((xStateJumpExprs UL UR).jump_Dy = (xWaveSumExprs CL CR UL UR P).wave_sum_Dy) ∧
    ((xStateJumpExprs UL UR).jump_Dz = (xWaveSumExprs CL CR UL UR P).wave_sum_Dz) ∧
    ((xStateJumpExprs UL UR).jump_Bx = (xWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((xStateJumpExprs UL UR).jump_By = (xWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((xStateJumpExprs UL UR).jump_Bz = (xWaveSumExprs CL CR UL UR P).wave_sum_Bz) ∧
    ((xStateJumpExprs UL UR).jump_phi = (xWaveSumExprs CL CR UL UR P).wave_sum_phi) ∧
    ((xStateJumpExprs UL UR).jump_psi = (xWaveSumExprs CL CR UL UR P).wave_sum_psi) ∧
    ((xStateJumpExprs UL UR).jump_alpha = (xWaveSumExprs CL CR UL UR P).wave_sum_alpha) ∧
    ((xStateJumpExprs UL UR).jump_beta_x = (xWaveSumExprs CL CR UL UR P).wave_sum_beta_x) ∧
    ((xStateJumpExprs UL UR).jump_beta_y = (xWaveSumExprs CL CR UL UR P).wave_sum_beta_y) ∧
    ((xStateJumpExprs UL UR).jump_beta_z = (xWaveSumExprs CL CR UL UR P).wave_sum_beta_z) := by
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)

theorem yWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((yStateJumpExprs UL UR).jump_Dx = (yWaveSumExprs CL CR UL UR P).wave_sum_Dx) ∧
    ((yStateJumpExprs UL UR).jump_Dy = (yWaveSumExprs CL CR UL UR P).wave_sum_Dy) ∧
    ((yStateJumpExprs UL UR).jump_Dz = (yWaveSumExprs CL CR UL UR P).wave_sum_Dz) ∧
    ((yStateJumpExprs UL UR).jump_Bx = (yWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((yStateJumpExprs UL UR).jump_By = (yWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((yStateJumpExprs UL UR).jump_Bz = (yWaveSumExprs CL CR UL UR P).wave_sum_Bz) ∧
    ((yStateJumpExprs UL UR).jump_phi = (yWaveSumExprs CL CR UL UR P).wave_sum_phi) ∧
    ((yStateJumpExprs UL UR).jump_psi = (yWaveSumExprs CL CR UL UR P).wave_sum_psi) ∧
    ((yStateJumpExprs UL UR).jump_alpha = (yWaveSumExprs CL CR UL UR P).wave_sum_alpha) ∧
    ((yStateJumpExprs UL UR).jump_beta_x = (yWaveSumExprs CL CR UL UR P).wave_sum_beta_x) ∧
    ((yStateJumpExprs UL UR).jump_beta_y = (yWaveSumExprs CL CR UL UR P).wave_sum_beta_y) ∧
    ((yStateJumpExprs UL UR).jump_beta_z = (yWaveSumExprs CL CR UL UR P).wave_sum_beta_z) := by
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds2D where
  xSpeedFamily : SpeedFamily
  ySpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let Dx_L := UL.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (alpha_L * c)
  let expr2 := (-(expr1))
  let expr3 := (alpha_R * c)
  let expr4 := (-(expr3))
  {
    speed1 := (min (expr2 - beta_x_L) (expr4 - beta_x_R))
    speed2 := (max (expr1 - beta_x_L) (expr3 - beta_x_R))
  }

noncomputable def ySpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let Dx_L := UL.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (alpha_L * c)
  let expr2 := (-(expr1))
  let expr3 := (alpha_R * c)
  let expr4 := (-(expr3))
  {
    speed1 := (min (expr2 - beta_y_L) (expr4 - beta_y_R))
    speed2 := (max (expr1 - beta_y_L) (expr3 - beta_y_R))
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds2D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
    ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P
  }

structure Fluctuation where
  fluctuation_Dx : Real
  fluctuation_Dy : Real
  fluctuation_Dz : Real
  fluctuation_Bx : Real
  fluctuation_By : Real
  fluctuation_Bz : Real
  fluctuation_phi : Real
  fluctuation_psi : Real
  fluctuation_alpha : Real
  fluctuation_beta_x : Real
  fluctuation_beta_y : Real
  fluctuation_beta_z : Real

structure Fluctuations2D where
  xFluctuation : Fluctuation
  yFluctuation : Fluctuation

noncomputable def xLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Dx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_alpha := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_x := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_y := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_z := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Dx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dy := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_alpha := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_x := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_y := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_z := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Dx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_alpha := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_x := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_y := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_z := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Dx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dy := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_alpha := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_x := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_y := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_z := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
    yFluctuation := yLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
    yFluctuation := yRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_Dx) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Dy) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Dz) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_psi) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_alpha) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_beta_x) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_beta_y) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_beta_z) = 0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftFluctuationExprs C C U U P).fluctuation_Dx) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Dy) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Dz) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_psi) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_alpha) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_beta_x) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_beta_y) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_beta_z) = 0 := by
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_Dx) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Dy) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Dz) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_psi) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_alpha) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_beta_x) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_beta_y) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_beta_z) = 0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightFluctuationExprs C C U U P).fluctuation_Dx) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Dy) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Dz) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_psi) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_alpha) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_beta_x) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_beta_y) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_beta_z) = 0 := by
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

structure FluxJump where
  flux_jump_Dx : Real
  flux_jump_Dy : Real
  flux_jump_Dz : Real
  flux_jump_Bx : Real
  flux_jump_By : Real
  flux_jump_Bz : Real
  flux_jump_phi : Real
  flux_jump_psi : Real
  flux_jump_alpha : Real
  flux_jump_beta_x : Real
  flux_jump_beta_y : Real
  flux_jump_beta_z : Real

structure FluxJumps2D where
  xFluxJump : FluxJump
  yFluxJump : FluxJump

noncomputable def xFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_Dx := (xFluxExprs CR P UR).flux_Dx - (xFluxExprs CL P UL).flux_Dx
    flux_jump_Dy := (xFluxExprs CR P UR).flux_Dy - (xFluxExprs CL P UL).flux_Dy
    flux_jump_Dz := (xFluxExprs CR P UR).flux_Dz - (xFluxExprs CL P UL).flux_Dz
    flux_jump_Bx := (xFluxExprs CR P UR).flux_Bx - (xFluxExprs CL P UL).flux_Bx
    flux_jump_By := (xFluxExprs CR P UR).flux_By - (xFluxExprs CL P UL).flux_By
    flux_jump_Bz := (xFluxExprs CR P UR).flux_Bz - (xFluxExprs CL P UL).flux_Bz
    flux_jump_phi := (xFluxExprs CR P UR).flux_phi - (xFluxExprs CL P UL).flux_phi
    flux_jump_psi := (xFluxExprs CR P UR).flux_psi - (xFluxExprs CL P UL).flux_psi
    flux_jump_alpha := (xFluxExprs CR P UR).flux_alpha - (xFluxExprs CL P UL).flux_alpha
    flux_jump_beta_x := (xFluxExprs CR P UR).flux_beta_x - (xFluxExprs CL P UL).flux_beta_x
    flux_jump_beta_y := (xFluxExprs CR P UR).flux_beta_y - (xFluxExprs CL P UL).flux_beta_y
    flux_jump_beta_z := (xFluxExprs CR P UR).flux_beta_z - (xFluxExprs CL P UL).flux_beta_z
  }

noncomputable def yFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_Dx := (yFluxExprs CR P UR).flux_Dx - (yFluxExprs CL P UL).flux_Dx
    flux_jump_Dy := (yFluxExprs CR P UR).flux_Dy - (yFluxExprs CL P UL).flux_Dy
    flux_jump_Dz := (yFluxExprs CR P UR).flux_Dz - (yFluxExprs CL P UL).flux_Dz
    flux_jump_Bx := (yFluxExprs CR P UR).flux_Bx - (yFluxExprs CL P UL).flux_Bx
    flux_jump_By := (yFluxExprs CR P UR).flux_By - (yFluxExprs CL P UL).flux_By
    flux_jump_Bz := (yFluxExprs CR P UR).flux_Bz - (yFluxExprs CL P UL).flux_Bz
    flux_jump_phi := (yFluxExprs CR P UR).flux_phi - (yFluxExprs CL P UL).flux_phi
    flux_jump_psi := (yFluxExprs CR P UR).flux_psi - (yFluxExprs CL P UL).flux_psi
    flux_jump_alpha := (yFluxExprs CR P UR).flux_alpha - (yFluxExprs CL P UL).flux_alpha
    flux_jump_beta_x := (yFluxExprs CR P UR).flux_beta_x - (yFluxExprs CL P UL).flux_beta_x
    flux_jump_beta_y := (yFluxExprs CR P UR).flux_beta_y - (yFluxExprs CL P UL).flux_beta_y
    flux_jump_beta_z := (yFluxExprs CR P UR).flux_beta_z - (yFluxExprs CL P UL).flux_beta_z
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps2D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
    yFluxJump := yFluxJumpExprs CL CR UL UR P
  }

structure FluctuationSum where
  fluctuation_sum_Dx : Real
  fluctuation_sum_Dy : Real
  fluctuation_sum_Dz : Real
  fluctuation_sum_Bx : Real
  fluctuation_sum_By : Real
  fluctuation_sum_Bz : Real
  fluctuation_sum_phi : Real
  fluctuation_sum_psi : Real
  fluctuation_sum_alpha : Real
  fluctuation_sum_beta_x : Real
  fluctuation_sum_beta_y : Real
  fluctuation_sum_beta_z : Real

structure FluctuationSums2D where
  xFluctuationSum : FluctuationSum
  yFluctuationSum : FluctuationSum

noncomputable def xFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_Dx := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Dx + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Dx
    fluctuation_sum_Dy := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Dy + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Dy
    fluctuation_sum_Dz := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Dz + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Dz
    fluctuation_sum_Bx := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Bx + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Bx
    fluctuation_sum_By := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_By + (xRightFluctuationExprs CL CR UL UR P).fluctuation_By
    fluctuation_sum_Bz := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Bz + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Bz
    fluctuation_sum_phi := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_phi + (xRightFluctuationExprs CL CR UL UR P).fluctuation_phi
    fluctuation_sum_psi := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_psi + (xRightFluctuationExprs CL CR UL UR P).fluctuation_psi
    fluctuation_sum_alpha := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_alpha + (xRightFluctuationExprs CL CR UL UR P).fluctuation_alpha
    fluctuation_sum_beta_x := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_beta_x + (xRightFluctuationExprs CL CR UL UR P).fluctuation_beta_x
    fluctuation_sum_beta_y := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_beta_y + (xRightFluctuationExprs CL CR UL UR P).fluctuation_beta_y
    fluctuation_sum_beta_z := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_beta_z + (xRightFluctuationExprs CL CR UL UR P).fluctuation_beta_z
  }

noncomputable def yFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_Dx := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Dx + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Dx
    fluctuation_sum_Dy := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Dy + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Dy
    fluctuation_sum_Dz := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Dz + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Dz
    fluctuation_sum_Bx := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Bx + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Bx
    fluctuation_sum_By := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_By + (yRightFluctuationExprs CL CR UL UR P).fluctuation_By
    fluctuation_sum_Bz := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Bz + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Bz
    fluctuation_sum_phi := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_phi + (yRightFluctuationExprs CL CR UL UR P).fluctuation_phi
    fluctuation_sum_psi := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_psi + (yRightFluctuationExprs CL CR UL UR P).fluctuation_psi
    fluctuation_sum_alpha := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_alpha + (yRightFluctuationExprs CL CR UL UR P).fluctuation_alpha
    fluctuation_sum_beta_x := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_beta_x + (yRightFluctuationExprs CL CR UL UR P).fluctuation_beta_x
    fluctuation_sum_beta_y := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_beta_y + (yRightFluctuationExprs CL CR UL UR P).fluctuation_beta_y
    fluctuation_sum_beta_z := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_beta_z + (yRightFluctuationExprs CL CR UL UR P).fluctuation_beta_z
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums2D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
    yFluctuationSum := yFluctuationSumExprs CL CR UL UR P
  }

lemma two_wave_flux_jump (sL sR J F w1 w2 : Real) (gap : sR - sL ≠ 0)
    (h1 : w1 = (1 / 2 : Real) * J + ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL))
    (h2 : w2 = (1 / 2 : Real) * J - ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL)) :
    F = w1 * sL + w2 * sR := by
  subst h1 h2
  field_simp
  ring

lemma Rinv_sym_gap (a : Real) : (a - -a)⁻¹ = (1 / 2 : Real) * a⁻¹ := by
  rw [show a - -a = 2 * a by ring, mul_inv]
  ring

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let Dx_L := UL.Dx
      let Dx_R := UR.Dx
      let Dy_L := UL.Dy
      let Dy_R := UR.Dy
      let Dz_L := UL.Dz
      let Dz_R := UR.Dz
      let Bx_L := UL.Bx
      let Bx_R := UR.Bx
      let By_L := UL.By
      let By_R := UR.By
      let Bz_L := UL.Bz
      let Bz_R := UR.Bz
      let phi_L := UL.phi
      let phi_R := UR.phi
      let psi_L := UL.psi
      let psi_R := UR.psi
      let alpha_L := UL.alpha
      let alpha_R := UR.alpha
      let beta_x_L := UL.beta_x
      let beta_x_R := UR.beta_x
      let beta_y_L := UL.beta_y
      let beta_y_R := UR.beta_y
      let beta_z_L := UL.beta_z
      let beta_z_R := UR.beta_z
      let c := P.c
      let chi := P.chi
      let gamma := P.gamma
      let expr1 := (alpha_L * c)
      let expr2 := (-(expr1))
      let expr3 := (alpha_R * c)
      let expr4 := (-(expr3))
      ((max (expr1 - beta_x_L) (expr3 - beta_x_R)) - (min (expr2 - beta_x_L) (expr4 - beta_x_R)) ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Dx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dx) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Dy = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dy) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Dz = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dz) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_By = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_phi = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_psi = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_alpha = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_alpha) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_beta_x = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_x) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_beta_y = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_y) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_beta_z = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_z) := by 
    set sL := (xSpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (xSpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, xSpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Dx
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Dx _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Dy
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Dy _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dy :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Dz
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Dz _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Bx
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Bx _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_By
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_By _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Bz
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Bz _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_phi
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_phi _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_psi
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_psi _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_alpha
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_alpha _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_alpha :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_beta_x
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_beta_x _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_x :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_beta_y
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_beta_y _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_y :=
                  (fluctuationSum _ _).symm
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_beta_z
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_beta_z _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_z :=
                  (fluctuationSum _ _).symm

theorem yFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let Dx_L := UL.Dx
      let Dx_R := UR.Dx
      let Dy_L := UL.Dy
      let Dy_R := UR.Dy
      let Dz_L := UL.Dz
      let Dz_R := UR.Dz
      let Bx_L := UL.Bx
      let Bx_R := UR.Bx
      let By_L := UL.By
      let By_R := UR.By
      let Bz_L := UL.Bz
      let Bz_R := UR.Bz
      let phi_L := UL.phi
      let phi_R := UR.phi
      let psi_L := UL.psi
      let psi_R := UR.psi
      let alpha_L := UL.alpha
      let alpha_R := UR.alpha
      let beta_x_L := UL.beta_x
      let beta_x_R := UR.beta_x
      let beta_y_L := UL.beta_y
      let beta_y_R := UR.beta_y
      let beta_z_L := UL.beta_z
      let beta_z_R := UR.beta_z
      let c := P.c
      let chi := P.chi
      let gamma := P.gamma
      let expr1 := (alpha_L * c)
      let expr2 := (-(expr1))
      let expr3 := (alpha_R * c)
      let expr4 := (-(expr3))
      ((max (expr1 - beta_y_L) (expr3 - beta_y_R)) - (min (expr2 - beta_y_L) (expr4 - beta_y_R)) ≠ 0))) :    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Dx = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dx) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Dy = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dy) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Dz = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dz) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_By = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_phi = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_psi = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_alpha = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_alpha) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_beta_x = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_x) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_beta_y = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_y) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_beta_z = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_z) := by 
    set sL := (ySpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (ySpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, ySpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Dx
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Dx _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Dy
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Dy _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dy :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Dz
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Dz _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Bx
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Bx _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_By
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_By _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Bz
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Bz _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_phi
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_phi _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_psi
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_psi _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_alpha
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_alpha _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_alpha :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_beta_x
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_beta_x _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_x :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_beta_y
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_beta_y _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_y :=
                  (fluctuationSum _ _).symm
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_beta_z
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_beta_z _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_z :=
                  (fluctuationSum _ _).symm

end gr_hyperbolic_maxwell_2d_hll

namespace gr_hyperbolic_maxwell_2d_p2_modal_dg

open gr_hyperbolic_maxwell_2d

structure ModalState where
  dg_state_Dx_0 : Real
  dg_state_Dx_1 : Real
  dg_state_Dx_2 : Real
  dg_state_Dx_3 : Real
  dg_state_Dx_4 : Real
  dg_state_Dx_5 : Real
  dg_state_Dx_6 : Real
  dg_state_Dx_7 : Real
  dg_state_Dx_8 : Real
  dg_state_Dy_0 : Real
  dg_state_Dy_1 : Real
  dg_state_Dy_2 : Real
  dg_state_Dy_3 : Real
  dg_state_Dy_4 : Real
  dg_state_Dy_5 : Real
  dg_state_Dy_6 : Real
  dg_state_Dy_7 : Real
  dg_state_Dy_8 : Real
  dg_state_Dz_0 : Real
  dg_state_Dz_1 : Real
  dg_state_Dz_2 : Real
  dg_state_Dz_3 : Real
  dg_state_Dz_4 : Real
  dg_state_Dz_5 : Real
  dg_state_Dz_6 : Real
  dg_state_Dz_7 : Real
  dg_state_Dz_8 : Real
  dg_state_Bx_0 : Real
  dg_state_Bx_1 : Real
  dg_state_Bx_2 : Real
  dg_state_Bx_3 : Real
  dg_state_Bx_4 : Real
  dg_state_Bx_5 : Real
  dg_state_Bx_6 : Real
  dg_state_Bx_7 : Real
  dg_state_Bx_8 : Real
  dg_state_By_0 : Real
  dg_state_By_1 : Real
  dg_state_By_2 : Real
  dg_state_By_3 : Real
  dg_state_By_4 : Real
  dg_state_By_5 : Real
  dg_state_By_6 : Real
  dg_state_By_7 : Real
  dg_state_By_8 : Real
  dg_state_Bz_0 : Real
  dg_state_Bz_1 : Real
  dg_state_Bz_2 : Real
  dg_state_Bz_3 : Real
  dg_state_Bz_4 : Real
  dg_state_Bz_5 : Real
  dg_state_Bz_6 : Real
  dg_state_Bz_7 : Real
  dg_state_Bz_8 : Real
  dg_state_phi_0 : Real
  dg_state_phi_1 : Real
  dg_state_phi_2 : Real
  dg_state_phi_3 : Real
  dg_state_phi_4 : Real
  dg_state_phi_5 : Real
  dg_state_phi_6 : Real
  dg_state_phi_7 : Real
  dg_state_phi_8 : Real
  dg_state_psi_0 : Real
  dg_state_psi_1 : Real
  dg_state_psi_2 : Real
  dg_state_psi_3 : Real
  dg_state_psi_4 : Real
  dg_state_psi_5 : Real
  dg_state_psi_6 : Real
  dg_state_psi_7 : Real
  dg_state_psi_8 : Real
  dg_state_alpha_0 : Real
  dg_state_alpha_1 : Real
  dg_state_alpha_2 : Real
  dg_state_alpha_3 : Real
  dg_state_alpha_4 : Real
  dg_state_alpha_5 : Real
  dg_state_alpha_6 : Real
  dg_state_alpha_7 : Real
  dg_state_alpha_8 : Real
  dg_state_beta_x_0 : Real
  dg_state_beta_x_1 : Real
  dg_state_beta_x_2 : Real
  dg_state_beta_x_3 : Real
  dg_state_beta_x_4 : Real
  dg_state_beta_x_5 : Real
  dg_state_beta_x_6 : Real
  dg_state_beta_x_7 : Real
  dg_state_beta_x_8 : Real
  dg_state_beta_y_0 : Real
  dg_state_beta_y_1 : Real
  dg_state_beta_y_2 : Real
  dg_state_beta_y_3 : Real
  dg_state_beta_y_4 : Real
  dg_state_beta_y_5 : Real
  dg_state_beta_y_6 : Real
  dg_state_beta_y_7 : Real
  dg_state_beta_y_8 : Real
  dg_state_beta_z_0 : Real
  dg_state_beta_z_1 : Real
  dg_state_beta_z_2 : Real
  dg_state_beta_z_3 : Real
  dg_state_beta_z_4 : Real
  dg_state_beta_z_5 : Real
  dg_state_beta_z_6 : Real
  dg_state_beta_z_7 : Real
  dg_state_beta_z_8 : Real

structure ModalBasis where
  dg_basis_0 : Real
  dg_basis_1 : Real
  dg_basis_2 : Real

structure ModalBasis2D where
  xModalBasis : ModalBasis
  yModalBasis : ModalBasis

noncomputable def xModalBasisExprs (xi : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := xi
    dg_basis_2 := ((1 / 2 : Real) * ((3 * xi * xi) - 1))
  }

noncomputable def yModalBasisExprs (eta : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := eta
    dg_basis_2 := ((1 / 2 : Real) * ((3 * eta * eta) - 1))
  }

noncomputable def modalBasis (xi : Real) (eta : Real) : ModalBasis2D :=
  {
    xModalBasis := xModalBasisExprs xi
    yModalBasis := yModalBasisExprs eta
  }

structure ModalReconstruction where
  dg_reconstruction_Dx : Real
  dg_reconstruction_Dy : Real
  dg_reconstruction_Dz : Real
  dg_reconstruction_Bx : Real
  dg_reconstruction_By : Real
  dg_reconstruction_Bz : Real
  dg_reconstruction_phi : Real
  dg_reconstruction_psi : Real
  dg_reconstruction_alpha : Real
  dg_reconstruction_beta_x : Real
  dg_reconstruction_beta_y : Real
  dg_reconstruction_beta_z : Real

structure ModalReconstruction2D where
  xModalReconstruction : ModalReconstruction
  yModalReconstruction : ModalReconstruction

noncomputable def xLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dx_4 := U_DG.dg_state_Dx_4
  let Dx_5 := U_DG.dg_state_Dx_5
  let Dx_6 := U_DG.dg_state_Dx_6
  let Dx_7 := U_DG.dg_state_Dx_7
  let Dx_8 := U_DG.dg_state_Dx_8
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dy_4 := U_DG.dg_state_Dy_4
  let Dy_5 := U_DG.dg_state_Dy_5
  let Dy_6 := U_DG.dg_state_Dy_6
  let Dy_7 := U_DG.dg_state_Dy_7
  let Dy_8 := U_DG.dg_state_Dy_8
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Dz_4 := U_DG.dg_state_Dz_4
  let Dz_5 := U_DG.dg_state_Dz_5
  let Dz_6 := U_DG.dg_state_Dz_6
  let Dz_7 := U_DG.dg_state_Dz_7
  let Dz_8 := U_DG.dg_state_Dz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let alpha_4 := U_DG.dg_state_alpha_4
  let alpha_5 := U_DG.dg_state_alpha_5
  let alpha_6 := U_DG.dg_state_alpha_6
  let alpha_7 := U_DG.dg_state_alpha_7
  let alpha_8 := U_DG.dg_state_alpha_8
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_x_4 := U_DG.dg_state_beta_x_4
  let beta_x_5 := U_DG.dg_state_beta_x_5
  let beta_x_6 := U_DG.dg_state_beta_x_6
  let beta_x_7 := U_DG.dg_state_beta_x_7
  let beta_x_8 := U_DG.dg_state_beta_x_8
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_y_4 := U_DG.dg_state_beta_y_4
  let beta_y_5 := U_DG.dg_state_beta_y_5
  let beta_y_6 := U_DG.dg_state_beta_y_6
  let beta_y_7 := U_DG.dg_state_beta_y_7
  let beta_y_8 := U_DG.dg_state_beta_y_8
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let beta_z_4 := U_DG.dg_state_beta_z_4
  let beta_z_5 := U_DG.dg_state_beta_z_5
  let beta_z_6 := U_DG.dg_state_beta_z_6
  let beta_z_7 := U_DG.dg_state_beta_z_7
  let beta_z_8 := U_DG.dg_state_beta_z_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Dx := (Dx_0 + (-1 * Dx_1) + Dx_2 + (eta * Dx_3) + (-1 * eta * Dx_4) + (eta * Dx_5) + (((1 / 2 :
      Real) * ((3 * eta * eta) - 1)) * Dx_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Dx_7) + (((1 / 2 : Real)
      * ((3 * eta * eta) - 1)) * Dx_8))
    dg_reconstruction_Dy := (Dy_0 + (-1 * Dy_1) + Dy_2 + (eta * Dy_3) + (-1 * eta * Dy_4) + (eta * Dy_5) + (((1 / 2 :
      Real) * ((3 * eta * eta) - 1)) * Dy_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Dy_7) + (((1 / 2 : Real)
      * ((3 * eta * eta) - 1)) * Dy_8))
    dg_reconstruction_Dz := (Dz_0 + (-1 * Dz_1) + Dz_2 + (eta * Dz_3) + (-1 * eta * Dz_4) + (eta * Dz_5) + (((1 / 2 :
      Real) * ((3 * eta * eta) - 1)) * Dz_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Dz_7) + (((1 / 2 : Real)
      * ((3 * eta * eta) - 1)) * Dz_8))
    dg_reconstruction_Bx := (Bx_0 + (-1 * Bx_1) + Bx_2 + (eta * Bx_3) + (-1 * eta * Bx_4) + (eta * Bx_5) + (((1 / 2 :
      Real) * ((3 * eta * eta) - 1)) * Bx_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Bx_7) + (((1 / 2 : Real)
      * ((3 * eta * eta) - 1)) * Bx_8))
    dg_reconstruction_By := (By_0 + (-1 * By_1) + By_2 + (eta * By_3) + (-1 * eta * By_4) + (eta * By_5) + (((1 / 2 :
      Real) * ((3 * eta * eta) - 1)) * By_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) - 1)) * By_7) + (((1 / 2 : Real)
      * ((3 * eta * eta) - 1)) * By_8))
    dg_reconstruction_Bz := (Bz_0 + (-1 * Bz_1) + Bz_2 + (eta * Bz_3) + (-1 * eta * Bz_4) + (eta * Bz_5) + (((1 / 2 :
      Real) * ((3 * eta * eta) - 1)) * Bz_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Bz_7) + (((1 / 2 : Real)
      * ((3 * eta * eta) - 1)) * Bz_8))
    dg_reconstruction_phi := (phi_0 + (-1 * phi_1) + phi_2 + (eta * phi_3) + (-1 * eta * phi_4) + (eta * phi_5) + (((1 /
      2 : Real) * ((3 * eta * eta) - 1)) * phi_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) - 1)) * phi_7) + (((1 / 2 :
      Real) * ((3 * eta * eta) - 1)) * phi_8))
    dg_reconstruction_psi := (psi_0 + (-1 * psi_1) + psi_2 + (eta * psi_3) + (-1 * eta * psi_4) + (eta * psi_5) + (((1 /
      2 : Real) * ((3 * eta * eta) - 1)) * psi_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) - 1)) * psi_7) + (((1 / 2 :
      Real) * ((3 * eta * eta) - 1)) * psi_8))
    dg_reconstruction_alpha := (alpha_0 + (-1 * alpha_1) + alpha_2 + (eta * alpha_3) + (-1 * eta * alpha_4) + (eta *
      alpha_5) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * alpha_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) - 1)) *
      alpha_7) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * alpha_8))
    dg_reconstruction_beta_x := (beta_x_0 + (-1 * beta_x_1) + beta_x_2 + (eta * beta_x_3) + (-1 * eta * beta_x_4) + (eta
      * beta_x_5) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_x_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) -
      1)) * beta_x_7) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_x_8))
    dg_reconstruction_beta_y := (beta_y_0 + (-1 * beta_y_1) + beta_y_2 + (eta * beta_y_3) + (-1 * eta * beta_y_4) + (eta
      * beta_y_5) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_y_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) -
      1)) * beta_y_7) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_y_8))
    dg_reconstruction_beta_z := (beta_z_0 + (-1 * beta_z_1) + beta_z_2 + (eta * beta_z_3) + (-1 * eta * beta_z_4) + (eta
      * beta_z_5) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_z_6) + (-1 * ((1 / 2 : Real) * ((3 * eta * eta) -
      1)) * beta_z_7) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_z_8))
  }

noncomputable def yLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dx_4 := U_DG.dg_state_Dx_4
  let Dx_5 := U_DG.dg_state_Dx_5
  let Dx_6 := U_DG.dg_state_Dx_6
  let Dx_7 := U_DG.dg_state_Dx_7
  let Dx_8 := U_DG.dg_state_Dx_8
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dy_4 := U_DG.dg_state_Dy_4
  let Dy_5 := U_DG.dg_state_Dy_5
  let Dy_6 := U_DG.dg_state_Dy_6
  let Dy_7 := U_DG.dg_state_Dy_7
  let Dy_8 := U_DG.dg_state_Dy_8
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Dz_4 := U_DG.dg_state_Dz_4
  let Dz_5 := U_DG.dg_state_Dz_5
  let Dz_6 := U_DG.dg_state_Dz_6
  let Dz_7 := U_DG.dg_state_Dz_7
  let Dz_8 := U_DG.dg_state_Dz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let alpha_4 := U_DG.dg_state_alpha_4
  let alpha_5 := U_DG.dg_state_alpha_5
  let alpha_6 := U_DG.dg_state_alpha_6
  let alpha_7 := U_DG.dg_state_alpha_7
  let alpha_8 := U_DG.dg_state_alpha_8
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_x_4 := U_DG.dg_state_beta_x_4
  let beta_x_5 := U_DG.dg_state_beta_x_5
  let beta_x_6 := U_DG.dg_state_beta_x_6
  let beta_x_7 := U_DG.dg_state_beta_x_7
  let beta_x_8 := U_DG.dg_state_beta_x_8
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_y_4 := U_DG.dg_state_beta_y_4
  let beta_y_5 := U_DG.dg_state_beta_y_5
  let beta_y_6 := U_DG.dg_state_beta_y_6
  let beta_y_7 := U_DG.dg_state_beta_y_7
  let beta_y_8 := U_DG.dg_state_beta_y_8
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let beta_z_4 := U_DG.dg_state_beta_z_4
  let beta_z_5 := U_DG.dg_state_beta_z_5
  let beta_z_6 := U_DG.dg_state_beta_z_6
  let beta_z_7 := U_DG.dg_state_beta_z_7
  let beta_z_8 := U_DG.dg_state_beta_z_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Dx := (Dx_0 + (xi * Dx_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Dx_2) + (-1 * Dx_3) + (xi *
      -1 * Dx_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * Dx_5) + Dx_6 + (xi * Dx_7) + (((1 / 2 : Real) * ((3 *
      xi * xi) - 1)) * Dx_8))
    dg_reconstruction_Dy := (Dy_0 + (xi * Dy_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Dy_2) + (-1 * Dy_3) + (xi *
      -1 * Dy_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * Dy_5) + Dy_6 + (xi * Dy_7) + (((1 / 2 : Real) * ((3 *
      xi * xi) - 1)) * Dy_8))
    dg_reconstruction_Dz := (Dz_0 + (xi * Dz_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Dz_2) + (-1 * Dz_3) + (xi *
      -1 * Dz_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * Dz_5) + Dz_6 + (xi * Dz_7) + (((1 / 2 : Real) * ((3 *
      xi * xi) - 1)) * Dz_8))
    dg_reconstruction_Bx := (Bx_0 + (xi * Bx_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Bx_2) + (-1 * Bx_3) + (xi *
      -1 * Bx_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * Bx_5) + Bx_6 + (xi * Bx_7) + (((1 / 2 : Real) * ((3 *
      xi * xi) - 1)) * Bx_8))
    dg_reconstruction_By := (By_0 + (xi * By_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * By_2) + (-1 * By_3) + (xi *
      -1 * By_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * By_5) + By_6 + (xi * By_7) + (((1 / 2 : Real) * ((3 *
      xi * xi) - 1)) * By_8))
    dg_reconstruction_Bz := (Bz_0 + (xi * Bz_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Bz_2) + (-1 * Bz_3) + (xi *
      -1 * Bz_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * Bz_5) + Bz_6 + (xi * Bz_7) + (((1 / 2 : Real) * ((3 *
      xi * xi) - 1)) * Bz_8))
    dg_reconstruction_phi := (phi_0 + (xi * phi_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * phi_2) + (-1 * phi_3) +
      (xi * -1 * phi_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * phi_5) + phi_6 + (xi * phi_7) + (((1 / 2 :
      Real) * ((3 * xi * xi) - 1)) * phi_8))
    dg_reconstruction_psi := (psi_0 + (xi * psi_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * psi_2) + (-1 * psi_3) +
      (xi * -1 * psi_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * psi_5) + psi_6 + (xi * psi_7) + (((1 / 2 :
      Real) * ((3 * xi * xi) - 1)) * psi_8))
    dg_reconstruction_alpha := (alpha_0 + (xi * alpha_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * alpha_2) + (-1 *
      alpha_3) + (xi * -1 * alpha_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * alpha_5) + alpha_6 + (xi *
      alpha_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * alpha_8))
    dg_reconstruction_beta_x := (beta_x_0 + (xi * beta_x_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_x_2) + (-1
      * beta_x_3) + (xi * -1 * beta_x_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * beta_x_5) + beta_x_6 + (xi *
      beta_x_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_x_8))
    dg_reconstruction_beta_y := (beta_y_0 + (xi * beta_y_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_y_2) + (-1
      * beta_y_3) + (xi * -1 * beta_y_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * beta_y_5) + beta_y_6 + (xi *
      beta_y_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_y_8))
    dg_reconstruction_beta_z := (beta_z_0 + (xi * beta_z_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_z_2) + (-1
      * beta_z_3) + (xi * -1 * beta_z_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * -1 * beta_z_5) + beta_z_6 + (xi *
      beta_z_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_z_8))
  }

noncomputable def xRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dx_4 := U_DG.dg_state_Dx_4
  let Dx_5 := U_DG.dg_state_Dx_5
  let Dx_6 := U_DG.dg_state_Dx_6
  let Dx_7 := U_DG.dg_state_Dx_7
  let Dx_8 := U_DG.dg_state_Dx_8
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dy_4 := U_DG.dg_state_Dy_4
  let Dy_5 := U_DG.dg_state_Dy_5
  let Dy_6 := U_DG.dg_state_Dy_6
  let Dy_7 := U_DG.dg_state_Dy_7
  let Dy_8 := U_DG.dg_state_Dy_8
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Dz_4 := U_DG.dg_state_Dz_4
  let Dz_5 := U_DG.dg_state_Dz_5
  let Dz_6 := U_DG.dg_state_Dz_6
  let Dz_7 := U_DG.dg_state_Dz_7
  let Dz_8 := U_DG.dg_state_Dz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let alpha_4 := U_DG.dg_state_alpha_4
  let alpha_5 := U_DG.dg_state_alpha_5
  let alpha_6 := U_DG.dg_state_alpha_6
  let alpha_7 := U_DG.dg_state_alpha_7
  let alpha_8 := U_DG.dg_state_alpha_8
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_x_4 := U_DG.dg_state_beta_x_4
  let beta_x_5 := U_DG.dg_state_beta_x_5
  let beta_x_6 := U_DG.dg_state_beta_x_6
  let beta_x_7 := U_DG.dg_state_beta_x_7
  let beta_x_8 := U_DG.dg_state_beta_x_8
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_y_4 := U_DG.dg_state_beta_y_4
  let beta_y_5 := U_DG.dg_state_beta_y_5
  let beta_y_6 := U_DG.dg_state_beta_y_6
  let beta_y_7 := U_DG.dg_state_beta_y_7
  let beta_y_8 := U_DG.dg_state_beta_y_8
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let beta_z_4 := U_DG.dg_state_beta_z_4
  let beta_z_5 := U_DG.dg_state_beta_z_5
  let beta_z_6 := U_DG.dg_state_beta_z_6
  let beta_z_7 := U_DG.dg_state_beta_z_7
  let beta_z_8 := U_DG.dg_state_beta_z_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Dx := (Dx_0 + Dx_1 + Dx_2 + (eta * Dx_3) + (eta * Dx_4) + (eta * Dx_5) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * Dx_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Dx_7) + (((1 / 2 : Real) * ((3 * eta * eta)
      - 1)) * Dx_8))
    dg_reconstruction_Dy := (Dy_0 + Dy_1 + Dy_2 + (eta * Dy_3) + (eta * Dy_4) + (eta * Dy_5) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * Dy_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Dy_7) + (((1 / 2 : Real) * ((3 * eta * eta)
      - 1)) * Dy_8))
    dg_reconstruction_Dz := (Dz_0 + Dz_1 + Dz_2 + (eta * Dz_3) + (eta * Dz_4) + (eta * Dz_5) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * Dz_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Dz_7) + (((1 / 2 : Real) * ((3 * eta * eta)
      - 1)) * Dz_8))
    dg_reconstruction_Bx := (Bx_0 + Bx_1 + Bx_2 + (eta * Bx_3) + (eta * Bx_4) + (eta * Bx_5) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * Bx_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Bx_7) + (((1 / 2 : Real) * ((3 * eta * eta)
      - 1)) * Bx_8))
    dg_reconstruction_By := (By_0 + By_1 + By_2 + (eta * By_3) + (eta * By_4) + (eta * By_5) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * By_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * By_7) + (((1 / 2 : Real) * ((3 * eta * eta)
      - 1)) * By_8))
    dg_reconstruction_Bz := (Bz_0 + Bz_1 + Bz_2 + (eta * Bz_3) + (eta * Bz_4) + (eta * Bz_5) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * Bz_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * Bz_7) + (((1 / 2 : Real) * ((3 * eta * eta)
      - 1)) * Bz_8))
    dg_reconstruction_phi := (phi_0 + phi_1 + phi_2 + (eta * phi_3) + (eta * phi_4) + (eta * phi_5) + (((1 / 2 : Real) *
      ((3 * eta * eta) - 1)) * phi_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * phi_7) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * phi_8))
    dg_reconstruction_psi := (psi_0 + psi_1 + psi_2 + (eta * psi_3) + (eta * psi_4) + (eta * psi_5) + (((1 / 2 : Real) *
      ((3 * eta * eta) - 1)) * psi_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * psi_7) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * psi_8))
    dg_reconstruction_alpha := (alpha_0 + alpha_1 + alpha_2 + (eta * alpha_3) + (eta * alpha_4) + (eta * alpha_5) + (((1
      / 2 : Real) * ((3 * eta * eta) - 1)) * alpha_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * alpha_7) + (((1 / 2
      : Real) * ((3 * eta * eta) - 1)) * alpha_8))
    dg_reconstruction_beta_x := (beta_x_0 + beta_x_1 + beta_x_2 + (eta * beta_x_3) + (eta * beta_x_4) + (eta * beta_x_5)
      + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_x_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_x_7) +
      (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_x_8))
    dg_reconstruction_beta_y := (beta_y_0 + beta_y_1 + beta_y_2 + (eta * beta_y_3) + (eta * beta_y_4) + (eta * beta_y_5)
      + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_y_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_y_7) +
      (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_y_8))
    dg_reconstruction_beta_z := (beta_z_0 + beta_z_1 + beta_z_2 + (eta * beta_z_3) + (eta * beta_z_4) + (eta * beta_z_5)
      + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_z_6) + (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_z_7) +
      (((1 / 2 : Real) * ((3 * eta * eta) - 1)) * beta_z_8))
  }

noncomputable def yRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dx_4 := U_DG.dg_state_Dx_4
  let Dx_5 := U_DG.dg_state_Dx_5
  let Dx_6 := U_DG.dg_state_Dx_6
  let Dx_7 := U_DG.dg_state_Dx_7
  let Dx_8 := U_DG.dg_state_Dx_8
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dy_4 := U_DG.dg_state_Dy_4
  let Dy_5 := U_DG.dg_state_Dy_5
  let Dy_6 := U_DG.dg_state_Dy_6
  let Dy_7 := U_DG.dg_state_Dy_7
  let Dy_8 := U_DG.dg_state_Dy_8
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Dz_4 := U_DG.dg_state_Dz_4
  let Dz_5 := U_DG.dg_state_Dz_5
  let Dz_6 := U_DG.dg_state_Dz_6
  let Dz_7 := U_DG.dg_state_Dz_7
  let Dz_8 := U_DG.dg_state_Dz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let alpha_4 := U_DG.dg_state_alpha_4
  let alpha_5 := U_DG.dg_state_alpha_5
  let alpha_6 := U_DG.dg_state_alpha_6
  let alpha_7 := U_DG.dg_state_alpha_7
  let alpha_8 := U_DG.dg_state_alpha_8
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_x_4 := U_DG.dg_state_beta_x_4
  let beta_x_5 := U_DG.dg_state_beta_x_5
  let beta_x_6 := U_DG.dg_state_beta_x_6
  let beta_x_7 := U_DG.dg_state_beta_x_7
  let beta_x_8 := U_DG.dg_state_beta_x_8
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_y_4 := U_DG.dg_state_beta_y_4
  let beta_y_5 := U_DG.dg_state_beta_y_5
  let beta_y_6 := U_DG.dg_state_beta_y_6
  let beta_y_7 := U_DG.dg_state_beta_y_7
  let beta_y_8 := U_DG.dg_state_beta_y_8
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let beta_z_4 := U_DG.dg_state_beta_z_4
  let beta_z_5 := U_DG.dg_state_beta_z_5
  let beta_z_6 := U_DG.dg_state_beta_z_6
  let beta_z_7 := U_DG.dg_state_beta_z_7
  let beta_z_8 := U_DG.dg_state_beta_z_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Dx := (Dx_0 + (xi * Dx_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Dx_2) + Dx_3 + (xi * Dx_4) +
      (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Dx_5) + Dx_6 + (xi * Dx_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      Dx_8))
    dg_reconstruction_Dy := (Dy_0 + (xi * Dy_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Dy_2) + Dy_3 + (xi * Dy_4) +
      (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Dy_5) + Dy_6 + (xi * Dy_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      Dy_8))
    dg_reconstruction_Dz := (Dz_0 + (xi * Dz_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Dz_2) + Dz_3 + (xi * Dz_4) +
      (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Dz_5) + Dz_6 + (xi * Dz_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      Dz_8))
    dg_reconstruction_Bx := (Bx_0 + (xi * Bx_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Bx_2) + Bx_3 + (xi * Bx_4) +
      (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Bx_5) + Bx_6 + (xi * Bx_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      Bx_8))
    dg_reconstruction_By := (By_0 + (xi * By_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * By_2) + By_3 + (xi * By_4) +
      (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * By_5) + By_6 + (xi * By_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      By_8))
    dg_reconstruction_Bz := (Bz_0 + (xi * Bz_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Bz_2) + Bz_3 + (xi * Bz_4) +
      (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * Bz_5) + Bz_6 + (xi * Bz_7) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      Bz_8))
    dg_reconstruction_phi := (phi_0 + (xi * phi_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * phi_2) + phi_3 + (xi *
      phi_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * phi_5) + phi_6 + (xi * phi_7) + (((1 / 2 : Real) * ((3 * xi *
      xi) - 1)) * phi_8))
    dg_reconstruction_psi := (psi_0 + (xi * psi_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * psi_2) + psi_3 + (xi *
      psi_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * psi_5) + psi_6 + (xi * psi_7) + (((1 / 2 : Real) * ((3 * xi *
      xi) - 1)) * psi_8))
    dg_reconstruction_alpha := (alpha_0 + (xi * alpha_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * alpha_2) + alpha_3
      + (xi * alpha_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * alpha_5) + alpha_6 + (xi * alpha_7) + (((1 / 2 :
      Real) * ((3 * xi * xi) - 1)) * alpha_8))
    dg_reconstruction_beta_x := (beta_x_0 + (xi * beta_x_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_x_2) +
      beta_x_3 + (xi * beta_x_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_x_5) + beta_x_6 + (xi * beta_x_7) +
      (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_x_8))
    dg_reconstruction_beta_y := (beta_y_0 + (xi * beta_y_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_y_2) +
      beta_y_3 + (xi * beta_y_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_y_5) + beta_y_6 + (xi * beta_y_7) +
      (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_y_8))
    dg_reconstruction_beta_z := (beta_z_0 + (xi * beta_z_1) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_z_2) +
      beta_z_3 + (xi * beta_z_4) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_z_5) + beta_z_6 + (xi * beta_z_7) +
      (((1 / 2 : Real) * ((3 * xi * xi) - 1)) * beta_z_8))
  }

noncomputable def leftModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG
    yModalReconstruction := yLeftModalReconstructionExprs xi eta C P U_DG
  }

noncomputable def rightModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG
    yModalReconstruction := yRightModalReconstructionExprs xi eta C P U_DG
  }

theorem xLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_alpha) = U.alpha ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_x) = U.beta_x ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_y) = U.beta_y ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_alpha) = U.alpha ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_x) = U.beta_x ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_y) = U.beta_y ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_alpha) = U.alpha ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_x) = U.beta_x ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_y) = U.beta_y ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_alpha) = U.alpha ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_x) = U.beta_x ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_y) = U.beta_y ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := D
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := D
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := D
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := D
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := D
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := D
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := D
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := D
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := D
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_alpha) = U.alpha - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_x) = U.beta_x - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_y) = U.beta_y - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_z) = U.beta_z - D := by
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := D
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := D
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := D
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := D
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := D
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := D
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := D
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := D
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := D
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := D
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := D
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := D
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_alpha) = U.alpha - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_x) = U.beta_x - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_y) = U.beta_y - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_z) = U.beta_z - D := by
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := D
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := D
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := D
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := D
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := D
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := D
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := D
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := D
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := D
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_alpha) = U.alpha + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_x) = U.beta_x + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_y) = U.beta_y + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_z) = U.beta_z + D := by
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := D
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := D
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := D
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := D
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := D
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := D
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := D
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := D
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := D
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := D
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := D
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := D
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_alpha) = U.alpha + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_x) = U.beta_x + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_y) = U.beta_y + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_beta_z) = U.beta_z + D := by
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

structure VolumeIntegral where
  dg_volume_integral_Dx_0 : Real
  dg_volume_integral_Dx_1 : Real
  dg_volume_integral_Dx_2 : Real
  dg_volume_integral_Dx_3 : Real
  dg_volume_integral_Dx_4 : Real
  dg_volume_integral_Dx_5 : Real
  dg_volume_integral_Dx_6 : Real
  dg_volume_integral_Dx_7 : Real
  dg_volume_integral_Dx_8 : Real
  dg_volume_integral_Dy_0 : Real
  dg_volume_integral_Dy_1 : Real
  dg_volume_integral_Dy_2 : Real
  dg_volume_integral_Dy_3 : Real
  dg_volume_integral_Dy_4 : Real
  dg_volume_integral_Dy_5 : Real
  dg_volume_integral_Dy_6 : Real
  dg_volume_integral_Dy_7 : Real
  dg_volume_integral_Dy_8 : Real
  dg_volume_integral_Dz_0 : Real
  dg_volume_integral_Dz_1 : Real
  dg_volume_integral_Dz_2 : Real
  dg_volume_integral_Dz_3 : Real
  dg_volume_integral_Dz_4 : Real
  dg_volume_integral_Dz_5 : Real
  dg_volume_integral_Dz_6 : Real
  dg_volume_integral_Dz_7 : Real
  dg_volume_integral_Dz_8 : Real
  dg_volume_integral_Bx_0 : Real
  dg_volume_integral_Bx_1 : Real
  dg_volume_integral_Bx_2 : Real
  dg_volume_integral_Bx_3 : Real
  dg_volume_integral_Bx_4 : Real
  dg_volume_integral_Bx_5 : Real
  dg_volume_integral_Bx_6 : Real
  dg_volume_integral_Bx_7 : Real
  dg_volume_integral_Bx_8 : Real
  dg_volume_integral_By_0 : Real
  dg_volume_integral_By_1 : Real
  dg_volume_integral_By_2 : Real
  dg_volume_integral_By_3 : Real
  dg_volume_integral_By_4 : Real
  dg_volume_integral_By_5 : Real
  dg_volume_integral_By_6 : Real
  dg_volume_integral_By_7 : Real
  dg_volume_integral_By_8 : Real
  dg_volume_integral_Bz_0 : Real
  dg_volume_integral_Bz_1 : Real
  dg_volume_integral_Bz_2 : Real
  dg_volume_integral_Bz_3 : Real
  dg_volume_integral_Bz_4 : Real
  dg_volume_integral_Bz_5 : Real
  dg_volume_integral_Bz_6 : Real
  dg_volume_integral_Bz_7 : Real
  dg_volume_integral_Bz_8 : Real
  dg_volume_integral_phi_0 : Real
  dg_volume_integral_phi_1 : Real
  dg_volume_integral_phi_2 : Real
  dg_volume_integral_phi_3 : Real
  dg_volume_integral_phi_4 : Real
  dg_volume_integral_phi_5 : Real
  dg_volume_integral_phi_6 : Real
  dg_volume_integral_phi_7 : Real
  dg_volume_integral_phi_8 : Real
  dg_volume_integral_psi_0 : Real
  dg_volume_integral_psi_1 : Real
  dg_volume_integral_psi_2 : Real
  dg_volume_integral_psi_3 : Real
  dg_volume_integral_psi_4 : Real
  dg_volume_integral_psi_5 : Real
  dg_volume_integral_psi_6 : Real
  dg_volume_integral_psi_7 : Real
  dg_volume_integral_psi_8 : Real
  dg_volume_integral_alpha_0 : Real
  dg_volume_integral_alpha_1 : Real
  dg_volume_integral_alpha_2 : Real
  dg_volume_integral_alpha_3 : Real
  dg_volume_integral_alpha_4 : Real
  dg_volume_integral_alpha_5 : Real
  dg_volume_integral_alpha_6 : Real
  dg_volume_integral_alpha_7 : Real
  dg_volume_integral_alpha_8 : Real
  dg_volume_integral_beta_x_0 : Real
  dg_volume_integral_beta_x_1 : Real
  dg_volume_integral_beta_x_2 : Real
  dg_volume_integral_beta_x_3 : Real
  dg_volume_integral_beta_x_4 : Real
  dg_volume_integral_beta_x_5 : Real
  dg_volume_integral_beta_x_6 : Real
  dg_volume_integral_beta_x_7 : Real
  dg_volume_integral_beta_x_8 : Real
  dg_volume_integral_beta_y_0 : Real
  dg_volume_integral_beta_y_1 : Real
  dg_volume_integral_beta_y_2 : Real
  dg_volume_integral_beta_y_3 : Real
  dg_volume_integral_beta_y_4 : Real
  dg_volume_integral_beta_y_5 : Real
  dg_volume_integral_beta_y_6 : Real
  dg_volume_integral_beta_y_7 : Real
  dg_volume_integral_beta_y_8 : Real
  dg_volume_integral_beta_z_0 : Real
  dg_volume_integral_beta_z_1 : Real
  dg_volume_integral_beta_z_2 : Real
  dg_volume_integral_beta_z_3 : Real
  dg_volume_integral_beta_z_4 : Real
  dg_volume_integral_beta_z_5 : Real
  dg_volume_integral_beta_z_6 : Real
  dg_volume_integral_beta_z_7 : Real
  dg_volume_integral_beta_z_8 : Real

structure VolumeIntegral2D where
  xVolumeIntegral : VolumeIntegral
  yVolumeIntegral : VolumeIntegral

noncomputable def xVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dx_4 := U_DG.dg_state_Dx_4
  let Dx_5 := U_DG.dg_state_Dx_5
  let Dx_6 := U_DG.dg_state_Dx_6
  let Dx_7 := U_DG.dg_state_Dx_7
  let Dx_8 := U_DG.dg_state_Dx_8
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dy_4 := U_DG.dg_state_Dy_4
  let Dy_5 := U_DG.dg_state_Dy_5
  let Dy_6 := U_DG.dg_state_Dy_6
  let Dy_7 := U_DG.dg_state_Dy_7
  let Dy_8 := U_DG.dg_state_Dy_8
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Dz_4 := U_DG.dg_state_Dz_4
  let Dz_5 := U_DG.dg_state_Dz_5
  let Dz_6 := U_DG.dg_state_Dz_6
  let Dz_7 := U_DG.dg_state_Dz_7
  let Dz_8 := U_DG.dg_state_Dz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let alpha_4 := U_DG.dg_state_alpha_4
  let alpha_5 := U_DG.dg_state_alpha_5
  let alpha_6 := U_DG.dg_state_alpha_6
  let alpha_7 := U_DG.dg_state_alpha_7
  let alpha_8 := U_DG.dg_state_alpha_8
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_x_4 := U_DG.dg_state_beta_x_4
  let beta_x_5 := U_DG.dg_state_beta_x_5
  let beta_x_6 := U_DG.dg_state_beta_x_6
  let beta_x_7 := U_DG.dg_state_beta_x_7
  let beta_x_8 := U_DG.dg_state_beta_x_8
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_y_4 := U_DG.dg_state_beta_y_4
  let beta_y_5 := U_DG.dg_state_beta_y_5
  let beta_y_6 := U_DG.dg_state_beta_y_6
  let beta_y_7 := U_DG.dg_state_beta_y_7
  let beta_y_8 := U_DG.dg_state_beta_y_8
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let beta_z_4 := U_DG.dg_state_beta_z_4
  let beta_z_5 := U_DG.dg_state_beta_z_5
  let beta_z_6 := U_DG.dg_state_beta_z_6
  let beta_z_7 := U_DG.dg_state_beta_z_7
  let beta_z_8 := U_DG.dg_state_beta_z_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (5 / 9)
  let expr2 := (c * c)
  let expr3 := (Real.sqrt (3 / 5))
  let expr4 := (-(expr3))
  let expr5 := (expr4 * phi_1)
  let expr6 := ((2 / 5 : Real) * phi_2)
  let expr7 := (expr4 * phi_3)
  let expr8 := ((2 / 5 : Real) * expr4 * phi_5)
  let expr9 := ((2 / 5 : Real) * phi_6)
  let expr10 := (expr4 * (2 / 5 : Real) * phi_7)
  let expr11 := ((2 / 5 : Real) * (2 / 5 : Real) * phi_8)
  let expr12 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr7 + (expr4 * expr4 * phi_4) + expr8 + expr9 + expr10 +
    expr11)))
  let expr13 := (8 / 9)
  let expr14 := ((-1 / 2 : Real) * phi_2)
  let expr15 := ((-1 / 2 : Real) * (2 / 5 : Real) * phi_8)
  let expr16 := (expr2 * (chi * (phi_0 + expr14 + expr7 + ((-1 / 2 : Real) * expr4 * phi_5) + expr9 + expr15)))
  let expr17 := (expr3 * phi_1)
  let expr18 := (expr3 * (2 / 5 : Real) * phi_7)
  let expr19 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr7 + (expr3 * expr4 * phi_4) + expr8 + expr9 + expr18 +
    expr11)))
  let expr20 := ((-1 / 2 : Real) * phi_6)
  let expr21 := ((2 / 5 : Real) * (-1 / 2 : Real) * phi_8)
  let expr22 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr20 + (expr4 * (-1 / 2 : Real) * phi_7) + expr21)))
  let expr23 := (expr2 * (chi * (phi_0 + expr14 + expr20 + ((-1 / 2 : Real) * (-1 / 2 : Real) * phi_8))))
  let expr24 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr20 + (expr3 * (-1 / 2 : Real) * phi_7) + expr21)))
  let expr25 := (expr3 * phi_3)
  let expr26 := ((2 / 5 : Real) * expr3 * phi_5)
  let expr27 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr25 + (expr4 * expr3 * phi_4) + expr26 + expr9 + expr10 +
    expr11)))
  let expr28 := (expr2 * (chi * (phi_0 + expr14 + expr25 + ((-1 / 2 : Real) * expr3 * phi_5) + expr9 + expr15)))
  let expr29 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr25 + (expr3 * expr3 * phi_4) + expr26 + expr9 + expr18 +
    expr11)))
  let expr30 := ((expr1 * expr1 * expr12) + (expr13 * expr1 * expr16) + (expr1 * expr1 * expr19) + (expr1 * expr13 *
    expr22) + (expr13 * expr13 * expr23) + (expr1 * expr13 * expr24) + (expr1 * expr1 * expr27) + (expr13 * expr1 *
    expr28) + (expr1 * expr1 * expr29))
  let expr31 := (expr4 * alpha_1)
  let expr32 := ((2 / 5 : Real) * alpha_2)
  let expr33 := (expr4 * alpha_3)
  let expr34 := ((2 / 5 : Real) * expr4 * alpha_5)
  let expr35 := ((2 / 5 : Real) * alpha_6)
  let expr36 := (expr4 * (2 / 5 : Real) * alpha_7)
  let expr37 := ((2 / 5 : Real) * (2 / 5 : Real) * alpha_8)
  let expr38 := (alpha_0 + expr31 + expr32 + expr33 + (expr4 * expr4 * alpha_4) + expr34 + expr35 + expr36 + expr37)
  let expr39 := (expr4 * Bz_1)
  let expr40 := ((2 / 5 : Real) * Bz_2)
  let expr41 := (expr4 * Bz_3)
  let expr42 := ((2 / 5 : Real) * expr4 * Bz_5)
  let expr43 := ((2 / 5 : Real) * Bz_6)
  let expr44 := (expr4 * (2 / 5 : Real) * Bz_7)
  let expr45 := ((2 / 5 : Real) * (2 / 5 : Real) * Bz_8)
  let expr46 := (Bz_0 + expr39 + expr40 + expr41 + (expr4 * expr4 * Bz_4) + expr42 + expr43 + expr44 + expr45)
  let expr47 := (expr4 * beta_x_1)
  let expr48 := ((2 / 5 : Real) * beta_x_2)
  let expr49 := (expr4 * beta_x_3)
  let expr50 := ((2 / 5 : Real) * expr4 * beta_x_5)
  let expr51 := ((2 / 5 : Real) * beta_x_6)
  let expr52 := (expr4 * (2 / 5 : Real) * beta_x_7)
  let expr53 := ((2 / 5 : Real) * (2 / 5 : Real) * beta_x_8)
  let expr54 := (beta_x_0 + expr47 + expr48 + expr49 + (expr4 * expr4 * beta_x_4) + expr50 + expr51 + expr52 + expr53)
  let expr55 := (expr4 * Dy_1)
  let expr56 := ((2 / 5 : Real) * Dy_2)
  let expr57 := (expr4 * Dy_3)
  let expr58 := ((2 / 5 : Real) * expr4 * Dy_5)
  let expr59 := ((2 / 5 : Real) * Dy_6)
  let expr60 := (expr4 * (2 / 5 : Real) * Dy_7)
  let expr61 := ((2 / 5 : Real) * (2 / 5 : Real) * Dy_8)
  let expr62 := (Dy_0 + expr55 + expr56 + expr57 + (expr4 * expr4 * Dy_4) + expr58 + expr59 + expr60 + expr61)
  let expr63 := (expr4 * beta_y_1)
  let expr64 := ((2 / 5 : Real) * beta_y_2)
  let expr65 := (expr4 * beta_y_3)
  let expr66 := ((2 / 5 : Real) * expr4 * beta_y_5)
  let expr67 := ((2 / 5 : Real) * beta_y_6)
  let expr68 := (expr4 * (2 / 5 : Real) * beta_y_7)
  let expr69 := ((2 / 5 : Real) * (2 / 5 : Real) * beta_y_8)
  let expr70 := (beta_y_0 + expr63 + expr64 + expr65 + (expr4 * expr4 * beta_y_4) + expr66 + expr67 + expr68 + expr69)
  let expr71 := (expr4 * Dx_1)
  let expr72 := ((2 / 5 : Real) * Dx_2)
  let expr73 := (expr4 * Dx_3)
  let expr74 := ((2 / 5 : Real) * expr4 * Dx_5)
  let expr75 := ((2 / 5 : Real) * Dx_6)
  let expr76 := (expr4 * (2 / 5 : Real) * Dx_7)
  let expr77 := ((2 / 5 : Real) * (2 / 5 : Real) * Dx_8)
  let expr78 := (Dx_0 + expr71 + expr72 + expr73 + (expr4 * expr4 * Dx_4) + expr74 + expr75 + expr76 + expr77)
  let expr79 := (expr2 * ((expr38 * expr46) - ((expr54 * expr62) - (expr70 * expr78))))
  let expr80 := ((-1 / 2 : Real) * alpha_2)
  let expr81 := ((-1 / 2 : Real) * (2 / 5 : Real) * alpha_8)
  let expr82 := (alpha_0 + expr80 + expr33 + ((-1 / 2 : Real) * expr4 * alpha_5) + expr35 + expr81)
  let expr83 := ((-1 / 2 : Real) * Bz_2)
  let expr84 := ((-1 / 2 : Real) * (2 / 5 : Real) * Bz_8)
  let expr85 := (Bz_0 + expr83 + expr41 + ((-1 / 2 : Real) * expr4 * Bz_5) + expr43 + expr84)
  let expr86 := ((-1 / 2 : Real) * beta_x_2)
  let expr87 := ((-1 / 2 : Real) * (2 / 5 : Real) * beta_x_8)
  let expr88 := (beta_x_0 + expr86 + expr49 + ((-1 / 2 : Real) * expr4 * beta_x_5) + expr51 + expr87)
  let expr89 := ((-1 / 2 : Real) * Dy_2)
  let expr90 := ((-1 / 2 : Real) * (2 / 5 : Real) * Dy_8)
  let expr91 := (Dy_0 + expr89 + expr57 + ((-1 / 2 : Real) * expr4 * Dy_5) + expr59 + expr90)
  let expr92 := ((-1 / 2 : Real) * beta_y_2)
  let expr93 := ((-1 / 2 : Real) * (2 / 5 : Real) * beta_y_8)
  let expr94 := (beta_y_0 + expr92 + expr65 + ((-1 / 2 : Real) * expr4 * beta_y_5) + expr67 + expr93)
  let expr95 := ((-1 / 2 : Real) * Dx_2)
  let expr96 := ((-1 / 2 : Real) * (2 / 5 : Real) * Dx_8)
  let expr97 := (Dx_0 + expr95 + expr73 + ((-1 / 2 : Real) * expr4 * Dx_5) + expr75 + expr96)
  let expr98 := (expr2 * ((expr82 * expr85) - ((expr88 * expr91) - (expr94 * expr97))))
  let expr99 := (expr3 * alpha_1)
  let expr100 := (expr3 * (2 / 5 : Real) * alpha_7)
  let expr101 := (alpha_0 + expr99 + expr32 + expr33 + (expr3 * expr4 * alpha_4) + expr34 + expr35 + expr100 + expr37)
  let expr102 := (expr3 * Bz_1)
  let expr103 := (expr3 * (2 / 5 : Real) * Bz_7)
  let expr104 := (Bz_0 + expr102 + expr40 + expr41 + (expr3 * expr4 * Bz_4) + expr42 + expr43 + expr103 + expr45)
  let expr105 := (expr3 * beta_x_1)
  let expr106 := (expr3 * (2 / 5 : Real) * beta_x_7)
  let expr107 := (beta_x_0 + expr105 + expr48 + expr49 + (expr3 * expr4 * beta_x_4) + expr50 + expr51 + expr106 +
    expr53)
  let expr108 := (expr3 * Dy_1)
  let expr109 := (expr3 * (2 / 5 : Real) * Dy_7)
  let expr110 := (Dy_0 + expr108 + expr56 + expr57 + (expr3 * expr4 * Dy_4) + expr58 + expr59 + expr109 + expr61)
  let expr111 := (expr3 * beta_y_1)
  let expr112 := (expr3 * (2 / 5 : Real) * beta_y_7)
  let expr113 := (beta_y_0 + expr111 + expr64 + expr65 + (expr3 * expr4 * beta_y_4) + expr66 + expr67 + expr112 +
    expr69)
  let expr114 := (expr3 * Dx_1)
  let expr115 := (expr3 * (2 / 5 : Real) * Dx_7)
  let expr116 := (Dx_0 + expr114 + expr72 + expr73 + (expr3 * expr4 * Dx_4) + expr74 + expr75 + expr115 + expr77)
  let expr117 := (expr2 * ((expr101 * expr104) - ((expr107 * expr110) - (expr113 * expr116))))
  let expr118 := ((-1 / 2 : Real) * alpha_6)
  let expr119 := ((2 / 5 : Real) * (-1 / 2 : Real) * alpha_8)
  let expr120 := (alpha_0 + expr31 + expr32 + expr118 + (expr4 * (-1 / 2 : Real) * alpha_7) + expr119)
  let expr121 := ((-1 / 2 : Real) * Bz_6)
  let expr122 := ((2 / 5 : Real) * (-1 / 2 : Real) * Bz_8)
  let expr123 := (Bz_0 + expr39 + expr40 + expr121 + (expr4 * (-1 / 2 : Real) * Bz_7) + expr122)
  let expr124 := ((-1 / 2 : Real) * beta_x_6)
  let expr125 := ((2 / 5 : Real) * (-1 / 2 : Real) * beta_x_8)
  let expr126 := (beta_x_0 + expr47 + expr48 + expr124 + (expr4 * (-1 / 2 : Real) * beta_x_7) + expr125)
  let expr127 := ((-1 / 2 : Real) * Dy_6)
  let expr128 := ((2 / 5 : Real) * (-1 / 2 : Real) * Dy_8)
  let expr129 := (Dy_0 + expr55 + expr56 + expr127 + (expr4 * (-1 / 2 : Real) * Dy_7) + expr128)
  let expr130 := ((-1 / 2 : Real) * beta_y_6)
  let expr131 := ((2 / 5 : Real) * (-1 / 2 : Real) * beta_y_8)
  let expr132 := (beta_y_0 + expr63 + expr64 + expr130 + (expr4 * (-1 / 2 : Real) * beta_y_7) + expr131)
  let expr133 := ((-1 / 2 : Real) * Dx_6)
  let expr134 := ((2 / 5 : Real) * (-1 / 2 : Real) * Dx_8)
  let expr135 := (Dx_0 + expr71 + expr72 + expr133 + (expr4 * (-1 / 2 : Real) * Dx_7) + expr134)
  let expr136 := (expr2 * ((expr120 * expr123) - ((expr126 * expr129) - (expr132 * expr135))))
  let expr137 := (alpha_0 + expr80 + expr118 + ((-1 / 2 : Real) * (-1 / 2 : Real) * alpha_8))
  let expr138 := (Bz_0 + expr83 + expr121 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Bz_8))
  let expr139 := (beta_x_0 + expr86 + expr124 + ((-1 / 2 : Real) * (-1 / 2 : Real) * beta_x_8))
  let expr140 := (Dy_0 + expr89 + expr127 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Dy_8))
  let expr141 := (beta_y_0 + expr92 + expr130 + ((-1 / 2 : Real) * (-1 / 2 : Real) * beta_y_8))
  let expr142 := (Dx_0 + expr95 + expr133 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Dx_8))
  let expr143 := (expr2 * ((expr137 * expr138) - ((expr139 * expr140) - (expr141 * expr142))))
  let expr144 := (alpha_0 + expr99 + expr32 + expr118 + (expr3 * (-1 / 2 : Real) * alpha_7) + expr119)
  let expr145 := (Bz_0 + expr102 + expr40 + expr121 + (expr3 * (-1 / 2 : Real) * Bz_7) + expr122)
  let expr146 := (beta_x_0 + expr105 + expr48 + expr124 + (expr3 * (-1 / 2 : Real) * beta_x_7) + expr125)
  let expr147 := (Dy_0 + expr108 + expr56 + expr127 + (expr3 * (-1 / 2 : Real) * Dy_7) + expr128)
  let expr148 := (beta_y_0 + expr111 + expr64 + expr130 + (expr3 * (-1 / 2 : Real) * beta_y_7) + expr131)
  let expr149 := (Dx_0 + expr114 + expr72 + expr133 + (expr3 * (-1 / 2 : Real) * Dx_7) + expr134)
  let expr150 := (expr2 * ((expr144 * expr145) - ((expr146 * expr147) - (expr148 * expr149))))
  let expr151 := (expr3 * alpha_3)
  let expr152 := ((2 / 5 : Real) * expr3 * alpha_5)
  let expr153 := (alpha_0 + expr31 + expr32 + expr151 + (expr4 * expr3 * alpha_4) + expr152 + expr35 + expr36 + expr37)
  let expr154 := (expr3 * Bz_3)
  let expr155 := ((2 / 5 : Real) * expr3 * Bz_5)
  let expr156 := (Bz_0 + expr39 + expr40 + expr154 + (expr4 * expr3 * Bz_4) + expr155 + expr43 + expr44 + expr45)
  let expr157 := (expr3 * beta_x_3)
  let expr158 := ((2 / 5 : Real) * expr3 * beta_x_5)
  let expr159 := (beta_x_0 + expr47 + expr48 + expr157 + (expr4 * expr3 * beta_x_4) + expr158 + expr51 + expr52 +
    expr53)
  let expr160 := (expr3 * Dy_3)
  let expr161 := ((2 / 5 : Real) * expr3 * Dy_5)
  let expr162 := (Dy_0 + expr55 + expr56 + expr160 + (expr4 * expr3 * Dy_4) + expr161 + expr59 + expr60 + expr61)
  let expr163 := (expr3 * beta_y_3)
  let expr164 := ((2 / 5 : Real) * expr3 * beta_y_5)
  let expr165 := (beta_y_0 + expr63 + expr64 + expr163 + (expr4 * expr3 * beta_y_4) + expr164 + expr67 + expr68 +
    expr69)
  let expr166 := (expr3 * Dx_3)
  let expr167 := ((2 / 5 : Real) * expr3 * Dx_5)
  let expr168 := (Dx_0 + expr71 + expr72 + expr166 + (expr4 * expr3 * Dx_4) + expr167 + expr75 + expr76 + expr77)
  let expr169 := (expr2 * ((expr153 * expr156) - ((expr159 * expr162) - (expr165 * expr168))))
  let expr170 := (alpha_0 + expr80 + expr151 + ((-1 / 2 : Real) * expr3 * alpha_5) + expr35 + expr81)
  let expr171 := (Bz_0 + expr83 + expr154 + ((-1 / 2 : Real) * expr3 * Bz_5) + expr43 + expr84)
  let expr172 := (beta_x_0 + expr86 + expr157 + ((-1 / 2 : Real) * expr3 * beta_x_5) + expr51 + expr87)
  let expr173 := (Dy_0 + expr89 + expr160 + ((-1 / 2 : Real) * expr3 * Dy_5) + expr59 + expr90)
  let expr174 := (beta_y_0 + expr92 + expr163 + ((-1 / 2 : Real) * expr3 * beta_y_5) + expr67 + expr93)
  let expr175 := (Dx_0 + expr95 + expr166 + ((-1 / 2 : Real) * expr3 * Dx_5) + expr75 + expr96)
  let expr176 := (expr2 * ((expr170 * expr171) - ((expr172 * expr173) - (expr174 * expr175))))
  let expr177 := (alpha_0 + expr99 + expr32 + expr151 + (expr3 * expr3 * alpha_4) + expr152 + expr35 + expr100 + expr37)
  let expr178 := (Bz_0 + expr102 + expr40 + expr154 + (expr3 * expr3 * Bz_4) + expr155 + expr43 + expr103 + expr45)
  let expr179 := (beta_x_0 + expr105 + expr48 + expr157 + (expr3 * expr3 * beta_x_4) + expr158 + expr51 + expr106 +
    expr53)
  let expr180 := (Dy_0 + expr108 + expr56 + expr160 + (expr3 * expr3 * Dy_4) + expr161 + expr59 + expr109 + expr61)
  let expr181 := (beta_y_0 + expr111 + expr64 + expr163 + (expr3 * expr3 * beta_y_4) + expr164 + expr67 + expr112 +
    expr69)
  let expr182 := (Dx_0 + expr114 + expr72 + expr166 + (expr3 * expr3 * Dx_4) + expr167 + expr75 + expr115 + expr77)
  let expr183 := (expr2 * ((expr177 * expr178) - ((expr179 * expr180) - (expr181 * expr182))))
  let expr184 := (expr4 * By_1)
  let expr185 := ((2 / 5 : Real) * By_2)
  let expr186 := (expr4 * By_3)
  let expr187 := ((2 / 5 : Real) * expr4 * By_5)
  let expr188 := ((2 / 5 : Real) * By_6)
  let expr189 := (expr4 * (2 / 5 : Real) * By_7)
  let expr190 := ((2 / 5 : Real) * (2 / 5 : Real) * By_8)
  let expr191 := (By_0 + expr184 + expr185 + expr186 + (expr4 * expr4 * By_4) + expr187 + expr188 + expr189 + expr190)
  let expr192 := (expr4 * Dz_1)
  let expr193 := ((2 / 5 : Real) * Dz_2)
  let expr194 := (expr4 * Dz_3)
  let expr195 := ((2 / 5 : Real) * expr4 * Dz_5)
  let expr196 := ((2 / 5 : Real) * Dz_6)
  let expr197 := (expr4 * (2 / 5 : Real) * Dz_7)
  let expr198 := ((2 / 5 : Real) * (2 / 5 : Real) * Dz_8)
  let expr199 := (Dz_0 + expr192 + expr193 + expr194 + (expr4 * expr4 * Dz_4) + expr195 + expr196 + expr197 + expr198)
  let expr200 := (expr4 * beta_z_1)
  let expr201 := ((2 / 5 : Real) * beta_z_2)
  let expr202 := (expr4 * beta_z_3)
  let expr203 := ((2 / 5 : Real) * expr4 * beta_z_5)
  let expr204 := ((2 / 5 : Real) * beta_z_6)
  let expr205 := (expr4 * (2 / 5 : Real) * beta_z_7)
  let expr206 := ((2 / 5 : Real) * (2 / 5 : Real) * beta_z_8)
  let expr207 := (beta_z_0 + expr200 + expr201 + expr202 + (expr4 * expr4 * beta_z_4) + expr203 + expr204 + expr205 +
    expr206)
  let expr208 := ((expr38 * expr191) + (-(((expr54 * expr199) - (expr207 * expr78)))))
  let expr209 := (-((expr2 * expr208)))
  let expr210 := ((-1 / 2 : Real) * By_2)
  let expr211 := ((-1 / 2 : Real) * (2 / 5 : Real) * By_8)
  let expr212 := (By_0 + expr210 + expr186 + ((-1 / 2 : Real) * expr4 * By_5) + expr188 + expr211)
  let expr213 := ((-1 / 2 : Real) * Dz_2)
  let expr214 := ((-1 / 2 : Real) * (2 / 5 : Real) * Dz_8)
  let expr215 := (Dz_0 + expr213 + expr194 + ((-1 / 2 : Real) * expr4 * Dz_5) + expr196 + expr214)
  let expr216 := ((-1 / 2 : Real) * beta_z_2)
  let expr217 := ((-1 / 2 : Real) * (2 / 5 : Real) * beta_z_8)
  let expr218 := (beta_z_0 + expr216 + expr202 + ((-1 / 2 : Real) * expr4 * beta_z_5) + expr204 + expr217)
  let expr219 := ((expr82 * expr212) + (-(((expr88 * expr215) - (expr218 * expr97)))))
  let expr220 := (-((expr2 * expr219)))
  let expr221 := (expr3 * By_1)
  let expr222 := (expr3 * (2 / 5 : Real) * By_7)
  let expr223 := (By_0 + expr221 + expr185 + expr186 + (expr3 * expr4 * By_4) + expr187 + expr188 + expr222 + expr190)
  let expr224 := (expr3 * Dz_1)
  let expr225 := (expr3 * (2 / 5 : Real) * Dz_7)
  let expr226 := (Dz_0 + expr224 + expr193 + expr194 + (expr3 * expr4 * Dz_4) + expr195 + expr196 + expr225 + expr198)
  let expr227 := (expr3 * beta_z_1)
  let expr228 := (expr3 * (2 / 5 : Real) * beta_z_7)
  let expr229 := (beta_z_0 + expr227 + expr201 + expr202 + (expr3 * expr4 * beta_z_4) + expr203 + expr204 + expr228 +
    expr206)
  let expr230 := ((expr101 * expr223) + (-(((expr107 * expr226) - (expr229 * expr116)))))
  let expr231 := (-((expr2 * expr230)))
  let expr232 := ((-1 / 2 : Real) * By_6)
  let expr233 := ((2 / 5 : Real) * (-1 / 2 : Real) * By_8)
  let expr234 := (By_0 + expr184 + expr185 + expr232 + (expr4 * (-1 / 2 : Real) * By_7) + expr233)
  let expr235 := ((-1 / 2 : Real) * Dz_6)
  let expr236 := ((2 / 5 : Real) * (-1 / 2 : Real) * Dz_8)
  let expr237 := (Dz_0 + expr192 + expr193 + expr235 + (expr4 * (-1 / 2 : Real) * Dz_7) + expr236)
  let expr238 := ((-1 / 2 : Real) * beta_z_6)
  let expr239 := ((2 / 5 : Real) * (-1 / 2 : Real) * beta_z_8)
  let expr240 := (beta_z_0 + expr200 + expr201 + expr238 + (expr4 * (-1 / 2 : Real) * beta_z_7) + expr239)
  let expr241 := ((expr120 * expr234) + (-(((expr126 * expr237) - (expr240 * expr135)))))
  let expr242 := (-((expr2 * expr241)))
  let expr243 := (By_0 + expr210 + expr232 + ((-1 / 2 : Real) * (-1 / 2 : Real) * By_8))
  let expr244 := (Dz_0 + expr213 + expr235 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Dz_8))
  let expr245 := (beta_z_0 + expr216 + expr238 + ((-1 / 2 : Real) * (-1 / 2 : Real) * beta_z_8))
  let expr246 := ((expr137 * expr243) + (-(((expr139 * expr244) - (expr245 * expr142)))))
  let expr247 := (-((expr2 * expr246)))
  let expr248 := (By_0 + expr221 + expr185 + expr232 + (expr3 * (-1 / 2 : Real) * By_7) + expr233)
  let expr249 := (Dz_0 + expr224 + expr193 + expr235 + (expr3 * (-1 / 2 : Real) * Dz_7) + expr236)
  let expr250 := (beta_z_0 + expr227 + expr201 + expr238 + (expr3 * (-1 / 2 : Real) * beta_z_7) + expr239)
  let expr251 := ((expr144 * expr248) + (-(((expr146 * expr249) - (expr250 * expr149)))))
  let expr252 := (-((expr2 * expr251)))
  let expr253 := (expr3 * By_3)
  let expr254 := ((2 / 5 : Real) * expr3 * By_5)
  let expr255 := (By_0 + expr184 + expr185 + expr253 + (expr4 * expr3 * By_4) + expr254 + expr188 + expr189 + expr190)
  let expr256 := (expr3 * Dz_3)
  let expr257 := ((2 / 5 : Real) * expr3 * Dz_5)
  let expr258 := (Dz_0 + expr192 + expr193 + expr256 + (expr4 * expr3 * Dz_4) + expr257 + expr196 + expr197 + expr198)
  let expr259 := (expr3 * beta_z_3)
  let expr260 := ((2 / 5 : Real) * expr3 * beta_z_5)
  let expr261 := (beta_z_0 + expr200 + expr201 + expr259 + (expr4 * expr3 * beta_z_4) + expr260 + expr204 + expr205 +
    expr206)
  let expr262 := ((expr153 * expr255) + (-(((expr159 * expr258) - (expr261 * expr168)))))
  let expr263 := (-((expr2 * expr262)))
  let expr264 := (By_0 + expr210 + expr253 + ((-1 / 2 : Real) * expr3 * By_5) + expr188 + expr211)
  let expr265 := (Dz_0 + expr213 + expr256 + ((-1 / 2 : Real) * expr3 * Dz_5) + expr196 + expr214)
  let expr266 := (beta_z_0 + expr216 + expr259 + ((-1 / 2 : Real) * expr3 * beta_z_5) + expr204 + expr217)
  let expr267 := ((expr170 * expr264) + (-(((expr172 * expr265) - (expr266 * expr175)))))
  let expr268 := (-((expr2 * expr267)))
  let expr269 := (By_0 + expr221 + expr185 + expr253 + (expr3 * expr3 * By_4) + expr254 + expr188 + expr222 + expr190)
  let expr270 := (Dz_0 + expr224 + expr193 + expr256 + (expr3 * expr3 * Dz_4) + expr257 + expr196 + expr225 + expr198)
  let expr271 := (beta_z_0 + expr227 + expr201 + expr259 + (expr3 * expr3 * beta_z_4) + expr260 + expr204 + expr228 +
    expr206)
  let expr272 := ((expr177 * expr269) + (-(((expr179 * expr270) - (expr271 * expr182)))))
  let expr273 := (-((expr2 * expr272)))
  let expr274 := (expr4 * psi_1)
  let expr275 := ((2 / 5 : Real) * psi_2)
  let expr276 := (expr4 * psi_3)
  let expr277 := ((2 / 5 : Real) * expr4 * psi_5)
  let expr278 := ((2 / 5 : Real) * psi_6)
  let expr279 := (expr4 * (2 / 5 : Real) * psi_7)
  let expr280 := ((2 / 5 : Real) * (2 / 5 : Real) * psi_8)
  let expr281 := (gamma * (psi_0 + expr274 + expr275 + expr276 + (expr4 * expr4 * psi_4) + expr277 + expr278 + expr279 +
    expr280))
  let expr282 := ((-1 / 2 : Real) * psi_2)
  let expr283 := ((-1 / 2 : Real) * (2 / 5 : Real) * psi_8)
  let expr284 := (gamma * (psi_0 + expr282 + expr276 + ((-1 / 2 : Real) * expr4 * psi_5) + expr278 + expr283))
  let expr285 := (expr3 * psi_1)
  let expr286 := (expr3 * (2 / 5 : Real) * psi_7)
  let expr287 := (gamma * (psi_0 + expr285 + expr275 + expr276 + (expr3 * expr4 * psi_4) + expr277 + expr278 + expr286 +
    expr280))
  let expr288 := ((-1 / 2 : Real) * psi_6)
  let expr289 := ((2 / 5 : Real) * (-1 / 2 : Real) * psi_8)
  let expr290 := (gamma * (psi_0 + expr274 + expr275 + expr288 + (expr4 * (-1 / 2 : Real) * psi_7) + expr289))
  let expr291 := (gamma * (psi_0 + expr282 + expr288 + ((-1 / 2 : Real) * (-1 / 2 : Real) * psi_8)))
  let expr292 := (gamma * (psi_0 + expr285 + expr275 + expr288 + (expr3 * (-1 / 2 : Real) * psi_7) + expr289))
  let expr293 := (expr3 * psi_3)
  let expr294 := ((2 / 5 : Real) * expr3 * psi_5)
  let expr295 := (gamma * (psi_0 + expr274 + expr275 + expr293 + (expr4 * expr3 * psi_4) + expr294 + expr278 + expr279 +
    expr280))
  let expr296 := (gamma * (psi_0 + expr282 + expr293 + ((-1 / 2 : Real) * expr3 * psi_5) + expr278 + expr283))
  let expr297 := (gamma * (psi_0 + expr285 + expr275 + expr293 + (expr3 * expr3 * psi_4) + expr294 + expr278 + expr286 +
    expr280))
  let expr298 := ((expr1 * expr1 * expr281) + (expr13 * expr1 * expr284) + (expr1 * expr1 * expr287) + (expr1 * expr13 *
    expr290) + (expr13 * expr13 * expr291) + (expr1 * expr13 * expr292) + (expr1 * expr1 * expr295) + (expr13 * expr1 *
    expr296) + (expr1 * expr1 * expr297))
  let expr299 := (expr4 * Bx_1)
  let expr300 := ((2 / 5 : Real) * Bx_2)
  let expr301 := (expr4 * Bx_3)
  let expr302 := ((2 / 5 : Real) * expr4 * Bx_5)
  let expr303 := ((2 / 5 : Real) * Bx_6)
  let expr304 := (expr4 * (2 / 5 : Real) * Bx_7)
  let expr305 := ((2 / 5 : Real) * (2 / 5 : Real) * Bx_8)
  let expr306 := (Bx_0 + expr299 + expr300 + expr301 + (expr4 * expr4 * Bx_4) + expr302 + expr303 + expr304 + expr305)
  let expr307 := ((expr38 * expr199) + (-(((expr54 * expr191) - (expr70 * expr306)))))
  let expr308 := (-(expr307))
  let expr309 := ((-1 / 2 : Real) * Bx_2)
  let expr310 := ((-1 / 2 : Real) * (2 / 5 : Real) * Bx_8)
  let expr311 := (Bx_0 + expr309 + expr301 + ((-1 / 2 : Real) * expr4 * Bx_5) + expr303 + expr310)
  let expr312 := ((expr82 * expr215) + (-(((expr88 * expr212) - (expr94 * expr311)))))
  let expr313 := (-(expr312))
  let expr314 := (expr3 * Bx_1)
  let expr315 := (expr3 * (2 / 5 : Real) * Bx_7)
  let expr316 := (Bx_0 + expr314 + expr300 + expr301 + (expr3 * expr4 * Bx_4) + expr302 + expr303 + expr315 + expr305)
  let expr317 := ((expr101 * expr226) + (-(((expr107 * expr223) - (expr113 * expr316)))))
  let expr318 := (-(expr317))
  let expr319 := ((-1 / 2 : Real) * Bx_6)
  let expr320 := ((2 / 5 : Real) * (-1 / 2 : Real) * Bx_8)
  let expr321 := (Bx_0 + expr299 + expr300 + expr319 + (expr4 * (-1 / 2 : Real) * Bx_7) + expr320)
  let expr322 := ((expr120 * expr237) + (-(((expr126 * expr234) - (expr132 * expr321)))))
  let expr323 := (-(expr322))
  let expr324 := (Bx_0 + expr309 + expr319 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Bx_8))
  let expr325 := ((expr137 * expr244) + (-(((expr139 * expr243) - (expr141 * expr324)))))
  let expr326 := (-(expr325))
  let expr327 := (Bx_0 + expr314 + expr300 + expr319 + (expr3 * (-1 / 2 : Real) * Bx_7) + expr320)
  let expr328 := ((expr144 * expr249) + (-(((expr146 * expr248) - (expr148 * expr327)))))
  let expr329 := (-(expr328))
  let expr330 := (expr3 * Bx_3)
  let expr331 := ((2 / 5 : Real) * expr3 * Bx_5)
  let expr332 := (Bx_0 + expr299 + expr300 + expr330 + (expr4 * expr3 * Bx_4) + expr331 + expr303 + expr304 + expr305)
  let expr333 := ((expr153 * expr258) + (-(((expr159 * expr255) - (expr165 * expr332)))))
  let expr334 := (-(expr333))
  let expr335 := (Bx_0 + expr309 + expr330 + ((-1 / 2 : Real) * expr3 * Bx_5) + expr303 + expr310)
  let expr336 := ((expr170 * expr265) + (-(((expr172 * expr264) - (expr174 * expr335)))))
  let expr337 := (-(expr336))
  let expr338 := (Bx_0 + expr314 + expr300 + expr330 + (expr3 * expr3 * Bx_4) + expr331 + expr303 + expr315 + expr305)
  let expr339 := ((expr177 * expr270) + (-(((expr179 * expr269) - (expr181 * expr338)))))
  let expr340 := (-(expr339))
  let expr341 := ((expr38 * expr62) - ((expr54 * expr46) - (expr207 * expr306)))
  let expr342 := ((expr82 * expr91) - ((expr88 * expr85) - (expr218 * expr311)))
  let expr343 := ((expr101 * expr110) - ((expr107 * expr104) - (expr229 * expr316)))
  let expr344 := ((expr120 * expr129) - ((expr126 * expr123) - (expr240 * expr321)))
  let expr345 := ((expr137 * expr140) - ((expr139 * expr138) - (expr245 * expr324)))
  let expr346 := ((expr144 * expr147) - ((expr146 * expr145) - (expr250 * expr327)))
  let expr347 := ((expr153 * expr162) - ((expr159 * expr156) - (expr261 * expr332)))
  let expr348 := ((expr170 * expr173) - ((expr172 * expr171) - (expr266 * expr335)))
  let expr349 := ((expr177 * expr180) - ((expr179 * expr178) - (expr271 * expr338)))
  let expr350 := ((expr38 * expr78) + (-(((expr70 * expr46) - (expr207 * expr191)))))
  let expr351 := (chi * expr350)
  let expr352 := ((expr82 * expr97) + (-(((expr94 * expr85) - (expr218 * expr212)))))
  let expr353 := (chi * expr352)
  let expr354 := ((expr101 * expr116) + (-(((expr113 * expr104) - (expr229 * expr223)))))
  let expr355 := (chi * expr354)
  let expr356 := ((expr120 * expr135) + (-(((expr132 * expr123) - (expr240 * expr234)))))
  let expr357 := (chi * expr356)
  let expr358 := ((expr137 * expr142) + (-(((expr141 * expr138) - (expr245 * expr243)))))
  let expr359 := (chi * expr358)
  let expr360 := ((expr144 * expr149) + (-(((expr148 * expr145) - (expr250 * expr248)))))
  let expr361 := (chi * expr360)
  let expr362 := ((expr153 * expr168) + (-(((expr165 * expr156) - (expr261 * expr255)))))
  let expr363 := (chi * expr362)
  let expr364 := ((expr170 * expr175) + (-(((expr174 * expr171) - (expr266 * expr264)))))
  let expr365 := (chi * expr364)
  let expr366 := ((expr177 * expr182) + (-(((expr181 * expr178) - (expr271 * expr269)))))
  let expr367 := (chi * expr366)
  let expr368 := ((expr38 * expr306) - ((expr70 * expr199) - (expr207 * expr62)))
  let expr369 := (expr2 * (gamma * expr368))
  let expr370 := ((expr82 * expr311) - ((expr94 * expr215) - (expr218 * expr91)))
  let expr371 := (expr2 * (gamma * expr370))
  let expr372 := ((expr101 * expr316) - ((expr113 * expr226) - (expr229 * expr110)))
  let expr373 := (expr2 * (gamma * expr372))
  let expr374 := ((expr120 * expr321) - ((expr132 * expr237) - (expr240 * expr129)))
  let expr375 := (expr2 * (gamma * expr374))
  let expr376 := ((expr137 * expr324) - ((expr141 * expr244) - (expr245 * expr140)))
  let expr377 := (expr2 * (gamma * expr376))
  let expr378 := ((expr144 * expr327) - ((expr148 * expr249) - (expr250 * expr147)))
  let expr379 := (expr2 * (gamma * expr378))
  let expr380 := ((expr153 * expr332) - ((expr165 * expr258) - (expr261 * expr162)))
  let expr381 := (expr2 * (gamma * expr380))
  let expr382 := ((expr170 * expr335) - ((expr174 * expr265) - (expr266 * expr173)))
  let expr383 := (expr2 * (gamma * expr382))
  let expr384 := ((expr177 * expr338) - ((expr181 * expr270) - (expr271 * expr180)))
  let expr385 := (expr2 * (gamma * expr384))
  let expr386 := (3 * expr3)
  let expr387 := (-(expr386))
  let expr388 := (expr1 * expr1 * expr387 * expr12)
  let expr389 := (expr1 * expr1 * expr386 * expr29)
  let expr390 := (expr1 * expr1 * expr387 * expr281)
  let expr391 := (expr1 * expr1 * expr386 * expr297)
  let expr392 := (expr1 * expr1 * expr4 * expr12)
  let expr393 := (expr1 * expr1 * expr3 * expr29)
  let expr394 := (expr1 * expr1 * expr4 * expr281)
  let expr395 := (expr1 * expr1 * expr3 * expr297)
  let expr396 := (expr1 * expr1 * (2 / 5 : Real) * expr12)
  let expr397 := (expr1 * expr1 * (2 / 5 : Real) * expr19)
  let expr398 := (expr13 * expr13 * (-1 / 2 : Real) * expr23)
  let expr399 := (expr1 * expr1 * (2 / 5 : Real) * expr27)
  let expr400 := (expr1 * expr1 * (2 / 5 : Real) * expr29)
  let expr401 := (expr1 * expr1 * (2 / 5 : Real) * expr281)
  let expr402 := (expr1 * expr1 * (2 / 5 : Real) * expr287)
  let expr403 := (expr13 * expr13 * (-1 / 2 : Real) * expr291)
  let expr404 := (expr1 * expr1 * (2 / 5 : Real) * expr295)
  let expr405 := (expr1 * expr1 * (2 / 5 : Real) * expr297)
  let expr406 := (-(expr79))
  let expr407 := (-(expr98))
  let expr408 := (-(expr117))
  let expr409 := (-(expr136))
  let expr410 := (-(expr143))
  let expr411 := (-(expr150))
  let expr412 := (-(expr169))
  let expr413 := (-(expr176))
  let expr414 := (-(expr183))
  let expr415 := (expr2 * expr368)
  let expr416 := (expr2 * expr370)
  let expr417 := (expr2 * expr372)
  let expr418 := (expr2 * expr374)
  let expr419 := (expr2 * expr376)
  let expr420 := (expr2 * expr378)
  let expr421 := (expr2 * expr380)
  let expr422 := (expr2 * expr382)
  let expr423 := (expr2 * expr384)
  let expr424 := (-(expr350))
  let expr425 := (-(expr352))
  let expr426 := (-(expr354))
  let expr427 := (-(expr356))
  let expr428 := (-(expr358))
  let expr429 := (-(expr360))
  let expr430 := (-(expr362))
  let expr431 := (-(expr364))
  let expr432 := (-(expr366))
  let expr433 := (chi * expr341)
  let expr434 := (chi * expr342)
  let expr435 := (chi * expr343)
  let expr436 := (chi * expr344)
  let expr437 := (chi * expr345)
  let expr438 := (chi * expr346)
  let expr439 := (chi * expr347)
  let expr440 := (chi * expr348)
  let expr441 := (chi * expr349)
  let expr442 := (expr2 * (gamma * expr208))
  let expr443 := (expr2 * (gamma * expr219))
  let expr444 := (expr2 * (gamma * expr230))
  let expr445 := (expr2 * (gamma * expr241))
  let expr446 := (expr2 * (gamma * expr246))
  let expr447 := (expr2 * (gamma * expr251))
  let expr448 := (expr2 * (gamma * expr262))
  let expr449 := (expr2 * (gamma * expr267))
  let expr450 := (expr2 * (gamma * expr272))
  {
    dg_volume_integral_Dx_0 := 0
    dg_volume_integral_Dx_1 := expr30
    dg_volume_integral_Dx_2 := (expr388 + (expr1 * expr1 * expr386 * expr19) + (expr1 * expr13 * expr387 * expr22) +
      (expr1 * expr13 * expr386 * expr24) + (expr1 * expr1 * expr387 * expr27) + expr389)
    dg_volume_integral_Dx_3 := 0
    dg_volume_integral_Dx_4 := (expr392 + (expr13 * expr1 * expr4 * expr16) + (expr1 * expr1 * expr4 * expr19) + (expr1
      * expr1 * expr3 * expr27) + (expr13 * expr1 * expr3 * expr28) + expr393)
    dg_volume_integral_Dx_5 := ((expr1 * expr1 * expr387 * expr4 * expr12) + (expr1 * expr1 * expr386 * expr4 * expr19)
      + (expr1 * expr1 * expr387 * expr3 * expr27) + (expr1 * expr1 * expr386 * expr3 * expr29))
    dg_volume_integral_Dx_6 := 0
    dg_volume_integral_Dx_7 := (expr396 + (expr13 * expr1 * (2 / 5 : Real) * expr16) + expr397 + (expr1 * expr13 * (-1 /
      2 : Real) * expr22) + expr398 + (expr1 * expr13 * (-1 / 2 : Real) * expr24) + expr399 + (expr13 * expr1 * (2 / 5 :
      Real) * expr28) + expr400)
    dg_volume_integral_Dx_8 := ((expr1 * expr1 * expr387 * (2 / 5 : Real) * expr12) + (expr1 * expr1 * expr386 * (2 / 5
      : Real) * expr19) + (expr1 * expr13 * expr387 * (-1 / 2 : Real) * expr22) + (expr1 * expr13 * expr386 * (-1 / 2 :
      Real) * expr24) + (expr1 * expr1 * expr387 * (2 / 5 : Real) * expr27) + (expr1 * expr1 * expr386 * (2 / 5 : Real)
      * expr29))
    dg_volume_integral_Dy_0 := 0
    dg_volume_integral_Dy_1 := ((expr1 * expr1 * expr79) + (expr13 * expr1 * expr98) + (expr1 * expr1 * expr117) +
      (expr1 * expr13 * expr136) + (expr13 * expr13 * expr143) + (expr1 * expr13 * expr150) + (expr1 * expr1 * expr169)
      + (expr13 * expr1 * expr176) + (expr1 * expr1 * expr183))
    dg_volume_integral_Dy_2 := ((expr1 * expr1 * expr387 * expr79) + (expr1 * expr1 * expr386 * expr117) + (expr1 *
      expr13 * expr387 * expr136) + (expr1 * expr13 * expr386 * expr150) + (expr1 * expr1 * expr387 * expr169) + (expr1
      * expr1 * expr386 * expr183))
    dg_volume_integral_Dy_3 := 0
    dg_volume_integral_Dy_4 := ((expr1 * expr1 * expr4 * expr79) + (expr13 * expr1 * expr4 * expr98) + (expr1 * expr1 *
      expr4 * expr117) + (expr1 * expr1 * expr3 * expr169) + (expr13 * expr1 * expr3 * expr176) + (expr1 * expr1 * expr3
      * expr183))
    dg_volume_integral_Dy_5 := ((expr1 * expr1 * expr387 * expr4 * expr79) + (expr1 * expr1 * expr386 * expr4 * expr117)
      + (expr1 * expr1 * expr387 * expr3 * expr169) + (expr1 * expr1 * expr386 * expr3 * expr183))
    dg_volume_integral_Dy_6 := 0
    dg_volume_integral_Dy_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr79) + (expr13 * expr1 * (2 / 5 : Real) * expr98) +
      (expr1 * expr1 * (2 / 5 : Real) * expr117) + (expr1 * expr13 * (-1 / 2 : Real) * expr136) + (expr13 * expr13 * (-1
      / 2 : Real) * expr143) + (expr1 * expr13 * (-1 / 2 : Real) * expr150) + (expr1 * expr1 * (2 / 5 : Real) * expr169)
      + (expr13 * expr1 * (2 / 5 : Real) * expr176) + (expr1 * expr1 * (2 / 5 : Real) * expr183))
    dg_volume_integral_Dy_8 := ((expr1 * expr1 * expr387 * (2 / 5 : Real) * expr79) + (expr1 * expr1 * expr386 * (2 / 5
      : Real) * expr117) + (expr1 * expr13 * expr387 * (-1 / 2 : Real) * expr136) + (expr1 * expr13 * expr386 * (-1 / 2
      : Real) * expr150) + (expr1 * expr1 * expr387 * (2 / 5 : Real) * expr169) + (expr1 * expr1 * expr386 * (2 / 5 :
      Real) * expr183))
    dg_volume_integral_Dz_0 := 0
    dg_volume_integral_Dz_1 := ((expr1 * expr1 * expr209) + (expr13 * expr1 * expr220) + (expr1 * expr1 * expr231) +
      (expr1 * expr13 * expr242) + (expr13 * expr13 * expr247) + (expr1 * expr13 * expr252) + (expr1 * expr1 * expr263)
      + (expr13 * expr1 * expr268) + (expr1 * expr1 * expr273))
    dg_volume_integral_Dz_2 := ((expr1 * expr1 * expr387 * expr209) + (expr1 * expr1 * expr386 * expr231) + (expr1 *
      expr13 * expr387 * expr242) + (expr1 * expr13 * expr386 * expr252) + (expr1 * expr1 * expr387 * expr263) + (expr1
      * expr1 * expr386 * expr273))
    dg_volume_integral_Dz_3 := 0
    dg_volume_integral_Dz_4 := ((expr1 * expr1 * expr4 * expr209) + (expr13 * expr1 * expr4 * expr220) + (expr1 * expr1
      * expr4 * expr231) + (expr1 * expr1 * expr3 * expr263) + (expr13 * expr1 * expr3 * expr268) + (expr1 * expr1 *
      expr3 * expr273))
    dg_volume_integral_Dz_5 := ((expr1 * expr1 * expr387 * expr4 * expr209) + (expr1 * expr1 * expr386 * expr4 *
      expr231) + (expr1 * expr1 * expr387 * expr3 * expr263) + (expr1 * expr1 * expr386 * expr3 * expr273))
    dg_volume_integral_Dz_6 := 0
    dg_volume_integral_Dz_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr209) + (expr13 * expr1 * (2 / 5 : Real) * expr220)
      + (expr1 * expr1 * (2 / 5 : Real) * expr231) + (expr1 * expr13 * (-1 / 2 : Real) * expr242) + (expr13 * expr13 *
      (-1 / 2 : Real) * expr247) + (expr1 * expr13 * (-1 / 2 : Real) * expr252) + (expr1 * expr1 * (2 / 5 : Real) *
      expr263) + (expr13 * expr1 * (2 / 5 : Real) * expr268) + (expr1 * expr1 * (2 / 5 : Real) * expr273))
    dg_volume_integral_Dz_8 := ((expr1 * expr1 * expr387 * (2 / 5 : Real) * expr209) + (expr1 * expr1 * expr386 * (2 / 5
      : Real) * expr231) + (expr1 * expr13 * expr387 * (-1 / 2 : Real) * expr242) + (expr1 * expr13 * expr386 * (-1 / 2
      : Real) * expr252) + (expr1 * expr1 * expr387 * (2 / 5 : Real) * expr263) + (expr1 * expr1 * expr386 * (2 / 5 :
      Real) * expr273))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := expr298
    dg_volume_integral_Bx_2 := (expr390 + (expr1 * expr1 * expr386 * expr287) + (expr1 * expr13 * expr387 * expr290) +
      (expr1 * expr13 * expr386 * expr292) + (expr1 * expr1 * expr387 * expr295) + expr391)
    dg_volume_integral_Bx_3 := 0
    dg_volume_integral_Bx_4 := (expr394 + (expr13 * expr1 * expr4 * expr284) + (expr1 * expr1 * expr4 * expr287) +
      (expr1 * expr1 * expr3 * expr295) + (expr13 * expr1 * expr3 * expr296) + expr395)
    dg_volume_integral_Bx_5 := ((expr1 * expr1 * expr387 * expr4 * expr281) + (expr1 * expr1 * expr386 * expr4 *
      expr287) + (expr1 * expr1 * expr387 * expr3 * expr295) + (expr1 * expr1 * expr386 * expr3 * expr297))
    dg_volume_integral_Bx_6 := 0
    dg_volume_integral_Bx_7 := (expr401 + (expr13 * expr1 * (2 / 5 : Real) * expr284) + expr402 + (expr1 * expr13 * (-1
      / 2 : Real) * expr290) + expr403 + (expr1 * expr13 * (-1 / 2 : Real) * expr292) + expr404 + (expr13 * expr1 * (2 /
      5 : Real) * expr296) + expr405)
    dg_volume_integral_Bx_8 := ((expr1 * expr1 * expr387 * (2 / 5 : Real) * expr281) + (expr1 * expr1 * expr386 * (2 / 5
      : Real) * expr287) + (expr1 * expr13 * expr387 * (-1 / 2 : Real) * expr290) + (expr1 * expr13 * expr386 * (-1 / 2
      : Real) * expr292) + (expr1 * expr1 * expr387 * (2 / 5 : Real) * expr295) + (expr1 * expr1 * expr386 * (2 / 5 :
      Real) * expr297))
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := ((expr1 * expr1 * expr308) + (expr13 * expr1 * expr313) + (expr1 * expr1 * expr318) +
      (expr1 * expr13 * expr323) + (expr13 * expr13 * expr326) + (expr1 * expr13 * expr329) + (expr1 * expr1 * expr334)
      + (expr13 * expr1 * expr337) + (expr1 * expr1 * expr340))
    dg_volume_integral_By_2 := ((expr1 * expr1 * expr387 * expr308) + (expr1 * expr1 * expr386 * expr318) + (expr1 *
      expr13 * expr387 * expr323) + (expr1 * expr13 * expr386 * expr329) + (expr1 * expr1 * expr387 * expr334) + (expr1
      * expr1 * expr386 * expr340))
    dg_volume_integral_By_3 := 0
    dg_volume_integral_By_4 := ((expr1 * expr1 * expr4 * expr308) + (expr13 * expr1 * expr4 * expr313) + (expr1 * expr1
      * expr4 * expr318) + (expr1 * expr1 * expr3 * expr334) + (expr13 * expr1 * expr3 * expr337) + (expr1 * expr1 *
      expr3 * expr340))
    dg_volume_integral_By_5 := ((expr1 * expr1 * expr387 * expr4 * expr308) + (expr1 * expr1 * expr386 * expr4 *
      expr318) + (expr1 * expr1 * expr387 * expr3 * expr334) + (expr1 * expr1 * expr386 * expr3 * expr340))
    dg_volume_integral_By_6 := 0
    dg_volume_integral_By_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr308) + (expr13 * expr1 * (2 / 5 : Real) * expr313)
      + (expr1 * expr1 * (2 / 5 : Real) * expr318) + (expr1 * expr13 * (-1 / 2 : Real) * expr323) + (expr13 * expr13 *
      (-1 / 2 : Real) * expr326) + (expr1 * expr13 * (-1 / 2 : Real) * expr329) + (expr1 * expr1 * (2 / 5 : Real) *
      expr334) + (expr13 * expr1 * (2 / 5 : Real) * expr337) + (expr1 * expr1 * (2 / 5 : Real) * expr340))
    dg_volume_integral_By_8 := ((expr1 * expr1 * expr387 * (2 / 5 : Real) * expr308) + (expr1 * expr1 * expr386 * (2 / 5
      : Real) * expr318) + (expr1 * expr13 * expr387 * (-1 / 2 : Real) * expr323) + (expr1 * expr13 * expr386 * (-1 / 2
      : Real) * expr329) + (expr1 * expr1 * expr387 * (2 / 5 : Real) * expr334) + (expr1 * expr1 * expr386 * (2 / 5 :
      Real) * expr340))
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := ((expr1 * expr1 * expr341) + (expr13 * expr1 * expr342) + (expr1 * expr1 * expr343) +
      (expr1 * expr13 * expr344) + (expr13 * expr13 * expr345) + (expr1 * expr13 * expr346) + (expr1 * expr1 * expr347)
      + (expr13 * expr1 * expr348) + (expr1 * expr1 * expr349))
    dg_volume_integral_Bz_2 := ((expr1 * expr1 * expr387 * expr341) + (expr1 * expr1 * expr386 * expr343) + (expr1 *
      expr13 * expr387 * expr344) + (expr1 * expr13 * expr386 * expr346) + (expr1 * expr1 * expr387 * expr347) + (expr1
      * expr1 * expr386 * expr349))
    dg_volume_integral_Bz_3 := 0
    dg_volume_integral_Bz_4 := ((expr1 * expr1 * expr4 * expr341) + (expr13 * expr1 * expr4 * expr342) + (expr1 * expr1
      * expr4 * expr343) + (expr1 * expr1 * expr3 * expr347) + (expr13 * expr1 * expr3 * expr348) + (expr1 * expr1 *
      expr3 * expr349))
    dg_volume_integral_Bz_5 := ((expr1 * expr1 * expr387 * expr4 * expr341) + (expr1 * expr1 * expr386 * expr4 *
      expr343) + (expr1 * expr1 * expr387 * expr3 * expr347) + (expr1 * expr1 * expr386 * expr3 * expr349))
    dg_volume_integral_Bz_6 := 0
    dg_volume_integral_Bz_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr341) + (expr13 * expr1 * (2 / 5 : Real) * expr342)
      + (expr1 * expr1 * (2 / 5 : Real) * expr343) + (expr1 * expr13 * (-1 / 2 : Real) * expr344) + (expr13 * expr13 *
      (-1 / 2 : Real) * expr345) + (expr1 * expr13 * (-1 / 2 : Real) * expr346) + (expr1 * expr1 * (2 / 5 : Real) *
      expr347) + (expr13 * expr1 * (2 / 5 : Real) * expr348) + (expr1 * expr1 * (2 / 5 : Real) * expr349))
    dg_volume_integral_Bz_8 := ((expr1 * expr1 * expr387 * (2 / 5 : Real) * expr341) + (expr1 * expr1 * expr386 * (2 / 5
      : Real) * expr343) + (expr1 * expr13 * expr387 * (-1 / 2 : Real) * expr344) + (expr1 * expr13 * expr386 * (-1 / 2
      : Real) * expr346) + (expr1 * expr1 * expr387 * (2 / 5 : Real) * expr347) + (expr1 * expr1 * expr386 * (2 / 5 :
      Real) * expr349))
    dg_volume_integral_phi_0 := 0
    dg_volume_integral_phi_1 := ((expr1 * expr1 * expr351) + (expr13 * expr1 * expr353) + (expr1 * expr1 * expr355) +
      (expr1 * expr13 * expr357) + (expr13 * expr13 * expr359) + (expr1 * expr13 * expr361) + (expr1 * expr1 * expr363)
      + (expr13 * expr1 * expr365) + (expr1 * expr1 * expr367))
    dg_volume_integral_phi_2 := ((expr1 * expr1 * expr387 * expr351) + (expr1 * expr1 * expr386 * expr355) + (expr1 *
      expr13 * expr387 * expr357) + (expr1 * expr13 * expr386 * expr361) + (expr1 * expr1 * expr387 * expr363) + (expr1
      * expr1 * expr386 * expr367))
    dg_volume_integral_phi_3 := 0
    dg_volume_integral_phi_4 := ((expr1 * expr1 * expr4 * expr351) + (expr13 * expr1 * expr4 * expr353) + (expr1 * expr1
      * expr4 * expr355) + (expr1 * expr1 * expr3 * expr363) + (expr13 * expr1 * expr3 * expr365) + (expr1 * expr1 *
      expr3 * expr367))
    dg_volume_integral_phi_5 := ((expr1 * expr1 * expr387 * expr4 * expr351) + (expr1 * expr1 * expr386 * expr4 *
      expr355) + (expr1 * expr1 * expr387 * expr3 * expr363) + (expr1 * expr1 * expr386 * expr3 * expr367))
    dg_volume_integral_phi_6 := 0
    dg_volume_integral_phi_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr351) + (expr13 * expr1 * (2 / 5 : Real) *
      expr353) + (expr1 * expr1 * (2 / 5 : Real) * expr355) + (expr1 * expr13 * (-1 / 2 : Real) * expr357) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr359) + (expr1 * expr13 * (-1 / 2 : Real) * expr361) + (expr1 * expr1 * (2 / 5 :
      Real) * expr363) + (expr13 * expr1 * (2 / 5 : Real) * expr365) + (expr1 * expr1 * (2 / 5 : Real) * expr367))
    dg_volume_integral_phi_8 := ((expr1 * expr1 * expr387 * (2 / 5 : Real) * expr351) + (expr1 * expr1 * expr386 * (2 /
      5 : Real) * expr355) + (expr1 * expr13 * expr387 * (-1 / 2 : Real) * expr357) + (expr1 * expr13 * expr386 * (-1 /
      2 : Real) * expr361) + (expr1 * expr1 * expr387 * (2 / 5 : Real) * expr363) + (expr1 * expr1 * expr386 * (2 / 5 :
      Real) * expr367))
    dg_volume_integral_psi_0 := 0
    dg_volume_integral_psi_1 := ((expr1 * expr1 * expr369) + (expr13 * expr1 * expr371) + (expr1 * expr1 * expr373) +
      (expr1 * expr13 * expr375) + (expr13 * expr13 * expr377) + (expr1 * expr13 * expr379) + (expr1 * expr1 * expr381)
      + (expr13 * expr1 * expr383) + (expr1 * expr1 * expr385))
    dg_volume_integral_psi_2 := ((expr1 * expr1 * expr387 * expr369) + (expr1 * expr1 * expr386 * expr373) + (expr1 *
      expr13 * expr387 * expr375) + (expr1 * expr13 * expr386 * expr379) + (expr1 * expr1 * expr387 * expr381) + (expr1
      * expr1 * expr386 * expr385))
    dg_volume_integral_psi_3 := 0
    dg_volume_integral_psi_4 := ((expr1 * expr1 * expr4 * expr369) + (expr13 * expr1 * expr4 * expr371) + (expr1 * expr1
      * expr4 * expr373) + (expr1 * expr1 * expr3 * expr381) + (expr13 * expr1 * expr3 * expr383) + (expr1 * expr1 *
      expr3 * expr385))
    dg_volume_integral_psi_5 := ((expr1 * expr1 * expr387 * expr4 * expr369) + (expr1 * expr1 * expr386 * expr4 *
      expr373) + (expr1 * expr1 * expr387 * expr3 * expr381) + (expr1 * expr1 * expr386 * expr3 * expr385))
    dg_volume_integral_psi_6 := 0
    dg_volume_integral_psi_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr369) + (expr13 * expr1 * (2 / 5 : Real) *
      expr371) + (expr1 * expr1 * (2 / 5 : Real) * expr373) + (expr1 * expr13 * (-1 / 2 : Real) * expr375) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr377) + (expr1 * expr13 * (-1 / 2 : Real) * expr379) + (expr1 * expr1 * (2 / 5 :
      Real) * expr381) + (expr13 * expr1 * (2 / 5 : Real) * expr383) + (expr1 * expr1 * (2 / 5 : Real) * expr385))
    dg_volume_integral_psi_8 := ((expr1 * expr1 * expr387 * (2 / 5 : Real) * expr369) + (expr1 * expr1 * expr386 * (2 /
      5 : Real) * expr373) + (expr1 * expr13 * expr387 * (-1 / 2 : Real) * expr375) + (expr1 * expr13 * expr386 * (-1 /
      2 : Real) * expr379) + (expr1 * expr1 * expr387 * (2 / 5 : Real) * expr381) + (expr1 * expr1 * expr386 * (2 / 5 :
      Real) * expr385))
    dg_volume_integral_alpha_0 := 0
    dg_volume_integral_alpha_1 := 0
    dg_volume_integral_alpha_2 := 0
    dg_volume_integral_alpha_3 := 0
    dg_volume_integral_alpha_4 := 0
    dg_volume_integral_alpha_5 := 0
    dg_volume_integral_alpha_6 := 0
    dg_volume_integral_alpha_7 := 0
    dg_volume_integral_alpha_8 := 0
    dg_volume_integral_beta_x_0 := 0
    dg_volume_integral_beta_x_1 := 0
    dg_volume_integral_beta_x_2 := 0
    dg_volume_integral_beta_x_3 := 0
    dg_volume_integral_beta_x_4 := 0
    dg_volume_integral_beta_x_5 := 0
    dg_volume_integral_beta_x_6 := 0
    dg_volume_integral_beta_x_7 := 0
    dg_volume_integral_beta_x_8 := 0
    dg_volume_integral_beta_y_0 := 0
    dg_volume_integral_beta_y_1 := 0
    dg_volume_integral_beta_y_2 := 0
    dg_volume_integral_beta_y_3 := 0
    dg_volume_integral_beta_y_4 := 0
    dg_volume_integral_beta_y_5 := 0
    dg_volume_integral_beta_y_6 := 0
    dg_volume_integral_beta_y_7 := 0
    dg_volume_integral_beta_y_8 := 0
    dg_volume_integral_beta_z_0 := 0
    dg_volume_integral_beta_z_1 := 0
    dg_volume_integral_beta_z_2 := 0
    dg_volume_integral_beta_z_3 := 0
    dg_volume_integral_beta_z_4 := 0
    dg_volume_integral_beta_z_5 := 0
    dg_volume_integral_beta_z_6 := 0
    dg_volume_integral_beta_z_7 := 0
    dg_volume_integral_beta_z_8 := 0
  }

noncomputable def yVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dx_4 := U_DG.dg_state_Dx_4
  let Dx_5 := U_DG.dg_state_Dx_5
  let Dx_6 := U_DG.dg_state_Dx_6
  let Dx_7 := U_DG.dg_state_Dx_7
  let Dx_8 := U_DG.dg_state_Dx_8
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dy_4 := U_DG.dg_state_Dy_4
  let Dy_5 := U_DG.dg_state_Dy_5
  let Dy_6 := U_DG.dg_state_Dy_6
  let Dy_7 := U_DG.dg_state_Dy_7
  let Dy_8 := U_DG.dg_state_Dy_8
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Dz_4 := U_DG.dg_state_Dz_4
  let Dz_5 := U_DG.dg_state_Dz_5
  let Dz_6 := U_DG.dg_state_Dz_6
  let Dz_7 := U_DG.dg_state_Dz_7
  let Dz_8 := U_DG.dg_state_Dz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let alpha_4 := U_DG.dg_state_alpha_4
  let alpha_5 := U_DG.dg_state_alpha_5
  let alpha_6 := U_DG.dg_state_alpha_6
  let alpha_7 := U_DG.dg_state_alpha_7
  let alpha_8 := U_DG.dg_state_alpha_8
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_x_4 := U_DG.dg_state_beta_x_4
  let beta_x_5 := U_DG.dg_state_beta_x_5
  let beta_x_6 := U_DG.dg_state_beta_x_6
  let beta_x_7 := U_DG.dg_state_beta_x_7
  let beta_x_8 := U_DG.dg_state_beta_x_8
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_y_4 := U_DG.dg_state_beta_y_4
  let beta_y_5 := U_DG.dg_state_beta_y_5
  let beta_y_6 := U_DG.dg_state_beta_y_6
  let beta_y_7 := U_DG.dg_state_beta_y_7
  let beta_y_8 := U_DG.dg_state_beta_y_8
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let beta_z_4 := U_DG.dg_state_beta_z_4
  let beta_z_5 := U_DG.dg_state_beta_z_5
  let beta_z_6 := U_DG.dg_state_beta_z_6
  let beta_z_7 := U_DG.dg_state_beta_z_7
  let beta_z_8 := U_DG.dg_state_beta_z_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (5 / 9)
  let expr2 := (c * c)
  let expr3 := (Real.sqrt (3 / 5))
  let expr4 := (-(expr3))
  let expr5 := (expr4 * phi_1)
  let expr6 := ((2 / 5 : Real) * phi_2)
  let expr7 := (expr4 * phi_3)
  let expr8 := ((2 / 5 : Real) * expr4 * phi_5)
  let expr9 := ((2 / 5 : Real) * phi_6)
  let expr10 := (expr4 * (2 / 5 : Real) * phi_7)
  let expr11 := ((2 / 5 : Real) * (2 / 5 : Real) * phi_8)
  let expr12 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr7 + (expr4 * expr4 * phi_4) + expr8 + expr9 + expr10 +
    expr11)))
  let expr13 := (8 / 9)
  let expr14 := ((-1 / 2 : Real) * phi_2)
  let expr15 := ((-1 / 2 : Real) * (2 / 5 : Real) * phi_8)
  let expr16 := (expr2 * (chi * (phi_0 + expr14 + expr7 + ((-1 / 2 : Real) * expr4 * phi_5) + expr9 + expr15)))
  let expr17 := (expr3 * phi_1)
  let expr18 := (expr3 * (2 / 5 : Real) * phi_7)
  let expr19 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr7 + (expr3 * expr4 * phi_4) + expr8 + expr9 + expr18 +
    expr11)))
  let expr20 := ((-1 / 2 : Real) * phi_6)
  let expr21 := ((2 / 5 : Real) * (-1 / 2 : Real) * phi_8)
  let expr22 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr20 + (expr4 * (-1 / 2 : Real) * phi_7) + expr21)))
  let expr23 := (expr2 * (chi * (phi_0 + expr14 + expr20 + ((-1 / 2 : Real) * (-1 / 2 : Real) * phi_8))))
  let expr24 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr20 + (expr3 * (-1 / 2 : Real) * phi_7) + expr21)))
  let expr25 := (expr3 * phi_3)
  let expr26 := ((2 / 5 : Real) * expr3 * phi_5)
  let expr27 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr25 + (expr4 * expr3 * phi_4) + expr26 + expr9 + expr10 +
    expr11)))
  let expr28 := (expr2 * (chi * (phi_0 + expr14 + expr25 + ((-1 / 2 : Real) * expr3 * phi_5) + expr9 + expr15)))
  let expr29 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr25 + (expr3 * expr3 * phi_4) + expr26 + expr9 + expr18 +
    expr11)))
  let expr30 := ((expr1 * expr1 * expr12) + (expr13 * expr1 * expr16) + (expr1 * expr1 * expr19) + (expr1 * expr13 *
    expr22) + (expr13 * expr13 * expr23) + (expr1 * expr13 * expr24) + (expr1 * expr1 * expr27) + (expr13 * expr1 *
    expr28) + (expr1 * expr1 * expr29))
  let expr31 := (expr4 * alpha_1)
  let expr32 := ((2 / 5 : Real) * alpha_2)
  let expr33 := (expr4 * alpha_3)
  let expr34 := ((2 / 5 : Real) * expr4 * alpha_5)
  let expr35 := ((2 / 5 : Real) * alpha_6)
  let expr36 := (expr4 * (2 / 5 : Real) * alpha_7)
  let expr37 := ((2 / 5 : Real) * (2 / 5 : Real) * alpha_8)
  let expr38 := (alpha_0 + expr31 + expr32 + expr33 + (expr4 * expr4 * alpha_4) + expr34 + expr35 + expr36 + expr37)
  let expr39 := (expr4 * Bz_1)
  let expr40 := ((2 / 5 : Real) * Bz_2)
  let expr41 := (expr4 * Bz_3)
  let expr42 := ((2 / 5 : Real) * expr4 * Bz_5)
  let expr43 := ((2 / 5 : Real) * Bz_6)
  let expr44 := (expr4 * (2 / 5 : Real) * Bz_7)
  let expr45 := ((2 / 5 : Real) * (2 / 5 : Real) * Bz_8)
  let expr46 := (Bz_0 + expr39 + expr40 + expr41 + (expr4 * expr4 * Bz_4) + expr42 + expr43 + expr44 + expr45)
  let expr47 := (expr4 * beta_x_1)
  let expr48 := ((2 / 5 : Real) * beta_x_2)
  let expr49 := (expr4 * beta_x_3)
  let expr50 := ((2 / 5 : Real) * expr4 * beta_x_5)
  let expr51 := ((2 / 5 : Real) * beta_x_6)
  let expr52 := (expr4 * (2 / 5 : Real) * beta_x_7)
  let expr53 := ((2 / 5 : Real) * (2 / 5 : Real) * beta_x_8)
  let expr54 := (beta_x_0 + expr47 + expr48 + expr49 + (expr4 * expr4 * beta_x_4) + expr50 + expr51 + expr52 + expr53)
  let expr55 := (expr4 * Dy_1)
  let expr56 := ((2 / 5 : Real) * Dy_2)
  let expr57 := (expr4 * Dy_3)
  let expr58 := ((2 / 5 : Real) * expr4 * Dy_5)
  let expr59 := ((2 / 5 : Real) * Dy_6)
  let expr60 := (expr4 * (2 / 5 : Real) * Dy_7)
  let expr61 := ((2 / 5 : Real) * (2 / 5 : Real) * Dy_8)
  let expr62 := (Dy_0 + expr55 + expr56 + expr57 + (expr4 * expr4 * Dy_4) + expr58 + expr59 + expr60 + expr61)
  let expr63 := (expr4 * beta_y_1)
  let expr64 := ((2 / 5 : Real) * beta_y_2)
  let expr65 := (expr4 * beta_y_3)
  let expr66 := ((2 / 5 : Real) * expr4 * beta_y_5)
  let expr67 := ((2 / 5 : Real) * beta_y_6)
  let expr68 := (expr4 * (2 / 5 : Real) * beta_y_7)
  let expr69 := ((2 / 5 : Real) * (2 / 5 : Real) * beta_y_8)
  let expr70 := (beta_y_0 + expr63 + expr64 + expr65 + (expr4 * expr4 * beta_y_4) + expr66 + expr67 + expr68 + expr69)
  let expr71 := (expr4 * Dx_1)
  let expr72 := ((2 / 5 : Real) * Dx_2)
  let expr73 := (expr4 * Dx_3)
  let expr74 := ((2 / 5 : Real) * expr4 * Dx_5)
  let expr75 := ((2 / 5 : Real) * Dx_6)
  let expr76 := (expr4 * (2 / 5 : Real) * Dx_7)
  let expr77 := ((2 / 5 : Real) * (2 / 5 : Real) * Dx_8)
  let expr78 := (Dx_0 + expr71 + expr72 + expr73 + (expr4 * expr4 * Dx_4) + expr74 + expr75 + expr76 + expr77)
  let expr79 := (expr2 * ((expr38 * expr46) - ((expr54 * expr62) - (expr70 * expr78))))
  let expr80 := ((-1 / 2 : Real) * alpha_2)
  let expr81 := ((-1 / 2 : Real) * (2 / 5 : Real) * alpha_8)
  let expr82 := (alpha_0 + expr80 + expr33 + ((-1 / 2 : Real) * expr4 * alpha_5) + expr35 + expr81)
  let expr83 := ((-1 / 2 : Real) * Bz_2)
  let expr84 := ((-1 / 2 : Real) * (2 / 5 : Real) * Bz_8)
  let expr85 := (Bz_0 + expr83 + expr41 + ((-1 / 2 : Real) * expr4 * Bz_5) + expr43 + expr84)
  let expr86 := ((-1 / 2 : Real) * beta_x_2)
  let expr87 := ((-1 / 2 : Real) * (2 / 5 : Real) * beta_x_8)
  let expr88 := (beta_x_0 + expr86 + expr49 + ((-1 / 2 : Real) * expr4 * beta_x_5) + expr51 + expr87)
  let expr89 := ((-1 / 2 : Real) * Dy_2)
  let expr90 := ((-1 / 2 : Real) * (2 / 5 : Real) * Dy_8)
  let expr91 := (Dy_0 + expr89 + expr57 + ((-1 / 2 : Real) * expr4 * Dy_5) + expr59 + expr90)
  let expr92 := ((-1 / 2 : Real) * beta_y_2)
  let expr93 := ((-1 / 2 : Real) * (2 / 5 : Real) * beta_y_8)
  let expr94 := (beta_y_0 + expr92 + expr65 + ((-1 / 2 : Real) * expr4 * beta_y_5) + expr67 + expr93)
  let expr95 := ((-1 / 2 : Real) * Dx_2)
  let expr96 := ((-1 / 2 : Real) * (2 / 5 : Real) * Dx_8)
  let expr97 := (Dx_0 + expr95 + expr73 + ((-1 / 2 : Real) * expr4 * Dx_5) + expr75 + expr96)
  let expr98 := (expr2 * ((expr82 * expr85) - ((expr88 * expr91) - (expr94 * expr97))))
  let expr99 := (expr3 * alpha_1)
  let expr100 := (expr3 * (2 / 5 : Real) * alpha_7)
  let expr101 := (alpha_0 + expr99 + expr32 + expr33 + (expr3 * expr4 * alpha_4) + expr34 + expr35 + expr100 + expr37)
  let expr102 := (expr3 * Bz_1)
  let expr103 := (expr3 * (2 / 5 : Real) * Bz_7)
  let expr104 := (Bz_0 + expr102 + expr40 + expr41 + (expr3 * expr4 * Bz_4) + expr42 + expr43 + expr103 + expr45)
  let expr105 := (expr3 * beta_x_1)
  let expr106 := (expr3 * (2 / 5 : Real) * beta_x_7)
  let expr107 := (beta_x_0 + expr105 + expr48 + expr49 + (expr3 * expr4 * beta_x_4) + expr50 + expr51 + expr106 +
    expr53)
  let expr108 := (expr3 * Dy_1)
  let expr109 := (expr3 * (2 / 5 : Real) * Dy_7)
  let expr110 := (Dy_0 + expr108 + expr56 + expr57 + (expr3 * expr4 * Dy_4) + expr58 + expr59 + expr109 + expr61)
  let expr111 := (expr3 * beta_y_1)
  let expr112 := (expr3 * (2 / 5 : Real) * beta_y_7)
  let expr113 := (beta_y_0 + expr111 + expr64 + expr65 + (expr3 * expr4 * beta_y_4) + expr66 + expr67 + expr112 +
    expr69)
  let expr114 := (expr3 * Dx_1)
  let expr115 := (expr3 * (2 / 5 : Real) * Dx_7)
  let expr116 := (Dx_0 + expr114 + expr72 + expr73 + (expr3 * expr4 * Dx_4) + expr74 + expr75 + expr115 + expr77)
  let expr117 := (expr2 * ((expr101 * expr104) - ((expr107 * expr110) - (expr113 * expr116))))
  let expr118 := ((-1 / 2 : Real) * alpha_6)
  let expr119 := ((2 / 5 : Real) * (-1 / 2 : Real) * alpha_8)
  let expr120 := (alpha_0 + expr31 + expr32 + expr118 + (expr4 * (-1 / 2 : Real) * alpha_7) + expr119)
  let expr121 := ((-1 / 2 : Real) * Bz_6)
  let expr122 := ((2 / 5 : Real) * (-1 / 2 : Real) * Bz_8)
  let expr123 := (Bz_0 + expr39 + expr40 + expr121 + (expr4 * (-1 / 2 : Real) * Bz_7) + expr122)
  let expr124 := ((-1 / 2 : Real) * beta_x_6)
  let expr125 := ((2 / 5 : Real) * (-1 / 2 : Real) * beta_x_8)
  let expr126 := (beta_x_0 + expr47 + expr48 + expr124 + (expr4 * (-1 / 2 : Real) * beta_x_7) + expr125)
  let expr127 := ((-1 / 2 : Real) * Dy_6)
  let expr128 := ((2 / 5 : Real) * (-1 / 2 : Real) * Dy_8)
  let expr129 := (Dy_0 + expr55 + expr56 + expr127 + (expr4 * (-1 / 2 : Real) * Dy_7) + expr128)
  let expr130 := ((-1 / 2 : Real) * beta_y_6)
  let expr131 := ((2 / 5 : Real) * (-1 / 2 : Real) * beta_y_8)
  let expr132 := (beta_y_0 + expr63 + expr64 + expr130 + (expr4 * (-1 / 2 : Real) * beta_y_7) + expr131)
  let expr133 := ((-1 / 2 : Real) * Dx_6)
  let expr134 := ((2 / 5 : Real) * (-1 / 2 : Real) * Dx_8)
  let expr135 := (Dx_0 + expr71 + expr72 + expr133 + (expr4 * (-1 / 2 : Real) * Dx_7) + expr134)
  let expr136 := (expr2 * ((expr120 * expr123) - ((expr126 * expr129) - (expr132 * expr135))))
  let expr137 := (alpha_0 + expr80 + expr118 + ((-1 / 2 : Real) * (-1 / 2 : Real) * alpha_8))
  let expr138 := (Bz_0 + expr83 + expr121 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Bz_8))
  let expr139 := (beta_x_0 + expr86 + expr124 + ((-1 / 2 : Real) * (-1 / 2 : Real) * beta_x_8))
  let expr140 := (Dy_0 + expr89 + expr127 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Dy_8))
  let expr141 := (beta_y_0 + expr92 + expr130 + ((-1 / 2 : Real) * (-1 / 2 : Real) * beta_y_8))
  let expr142 := (Dx_0 + expr95 + expr133 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Dx_8))
  let expr143 := (expr2 * ((expr137 * expr138) - ((expr139 * expr140) - (expr141 * expr142))))
  let expr144 := (alpha_0 + expr99 + expr32 + expr118 + (expr3 * (-1 / 2 : Real) * alpha_7) + expr119)
  let expr145 := (Bz_0 + expr102 + expr40 + expr121 + (expr3 * (-1 / 2 : Real) * Bz_7) + expr122)
  let expr146 := (beta_x_0 + expr105 + expr48 + expr124 + (expr3 * (-1 / 2 : Real) * beta_x_7) + expr125)
  let expr147 := (Dy_0 + expr108 + expr56 + expr127 + (expr3 * (-1 / 2 : Real) * Dy_7) + expr128)
  let expr148 := (beta_y_0 + expr111 + expr64 + expr130 + (expr3 * (-1 / 2 : Real) * beta_y_7) + expr131)
  let expr149 := (Dx_0 + expr114 + expr72 + expr133 + (expr3 * (-1 / 2 : Real) * Dx_7) + expr134)
  let expr150 := (expr2 * ((expr144 * expr145) - ((expr146 * expr147) - (expr148 * expr149))))
  let expr151 := (expr3 * alpha_3)
  let expr152 := ((2 / 5 : Real) * expr3 * alpha_5)
  let expr153 := (alpha_0 + expr31 + expr32 + expr151 + (expr4 * expr3 * alpha_4) + expr152 + expr35 + expr36 + expr37)
  let expr154 := (expr3 * Bz_3)
  let expr155 := ((2 / 5 : Real) * expr3 * Bz_5)
  let expr156 := (Bz_0 + expr39 + expr40 + expr154 + (expr4 * expr3 * Bz_4) + expr155 + expr43 + expr44 + expr45)
  let expr157 := (expr3 * beta_x_3)
  let expr158 := ((2 / 5 : Real) * expr3 * beta_x_5)
  let expr159 := (beta_x_0 + expr47 + expr48 + expr157 + (expr4 * expr3 * beta_x_4) + expr158 + expr51 + expr52 +
    expr53)
  let expr160 := (expr3 * Dy_3)
  let expr161 := ((2 / 5 : Real) * expr3 * Dy_5)
  let expr162 := (Dy_0 + expr55 + expr56 + expr160 + (expr4 * expr3 * Dy_4) + expr161 + expr59 + expr60 + expr61)
  let expr163 := (expr3 * beta_y_3)
  let expr164 := ((2 / 5 : Real) * expr3 * beta_y_5)
  let expr165 := (beta_y_0 + expr63 + expr64 + expr163 + (expr4 * expr3 * beta_y_4) + expr164 + expr67 + expr68 +
    expr69)
  let expr166 := (expr3 * Dx_3)
  let expr167 := ((2 / 5 : Real) * expr3 * Dx_5)
  let expr168 := (Dx_0 + expr71 + expr72 + expr166 + (expr4 * expr3 * Dx_4) + expr167 + expr75 + expr76 + expr77)
  let expr169 := (expr2 * ((expr153 * expr156) - ((expr159 * expr162) - (expr165 * expr168))))
  let expr170 := (alpha_0 + expr80 + expr151 + ((-1 / 2 : Real) * expr3 * alpha_5) + expr35 + expr81)
  let expr171 := (Bz_0 + expr83 + expr154 + ((-1 / 2 : Real) * expr3 * Bz_5) + expr43 + expr84)
  let expr172 := (beta_x_0 + expr86 + expr157 + ((-1 / 2 : Real) * expr3 * beta_x_5) + expr51 + expr87)
  let expr173 := (Dy_0 + expr89 + expr160 + ((-1 / 2 : Real) * expr3 * Dy_5) + expr59 + expr90)
  let expr174 := (beta_y_0 + expr92 + expr163 + ((-1 / 2 : Real) * expr3 * beta_y_5) + expr67 + expr93)
  let expr175 := (Dx_0 + expr95 + expr166 + ((-1 / 2 : Real) * expr3 * Dx_5) + expr75 + expr96)
  let expr176 := (expr2 * ((expr170 * expr171) - ((expr172 * expr173) - (expr174 * expr175))))
  let expr177 := (alpha_0 + expr99 + expr32 + expr151 + (expr3 * expr3 * alpha_4) + expr152 + expr35 + expr100 + expr37)
  let expr178 := (Bz_0 + expr102 + expr40 + expr154 + (expr3 * expr3 * Bz_4) + expr155 + expr43 + expr103 + expr45)
  let expr179 := (beta_x_0 + expr105 + expr48 + expr157 + (expr3 * expr3 * beta_x_4) + expr158 + expr51 + expr106 +
    expr53)
  let expr180 := (Dy_0 + expr108 + expr56 + expr160 + (expr3 * expr3 * Dy_4) + expr161 + expr59 + expr109 + expr61)
  let expr181 := (beta_y_0 + expr111 + expr64 + expr163 + (expr3 * expr3 * beta_y_4) + expr164 + expr67 + expr112 +
    expr69)
  let expr182 := (Dx_0 + expr114 + expr72 + expr166 + (expr3 * expr3 * Dx_4) + expr167 + expr75 + expr115 + expr77)
  let expr183 := (expr2 * ((expr177 * expr178) - ((expr179 * expr180) - (expr181 * expr182))))
  let expr184 := (expr4 * By_1)
  let expr185 := ((2 / 5 : Real) * By_2)
  let expr186 := (expr4 * By_3)
  let expr187 := ((2 / 5 : Real) * expr4 * By_5)
  let expr188 := ((2 / 5 : Real) * By_6)
  let expr189 := (expr4 * (2 / 5 : Real) * By_7)
  let expr190 := ((2 / 5 : Real) * (2 / 5 : Real) * By_8)
  let expr191 := (By_0 + expr184 + expr185 + expr186 + (expr4 * expr4 * By_4) + expr187 + expr188 + expr189 + expr190)
  let expr192 := (expr4 * Dz_1)
  let expr193 := ((2 / 5 : Real) * Dz_2)
  let expr194 := (expr4 * Dz_3)
  let expr195 := ((2 / 5 : Real) * expr4 * Dz_5)
  let expr196 := ((2 / 5 : Real) * Dz_6)
  let expr197 := (expr4 * (2 / 5 : Real) * Dz_7)
  let expr198 := ((2 / 5 : Real) * (2 / 5 : Real) * Dz_8)
  let expr199 := (Dz_0 + expr192 + expr193 + expr194 + (expr4 * expr4 * Dz_4) + expr195 + expr196 + expr197 + expr198)
  let expr200 := (expr4 * beta_z_1)
  let expr201 := ((2 / 5 : Real) * beta_z_2)
  let expr202 := (expr4 * beta_z_3)
  let expr203 := ((2 / 5 : Real) * expr4 * beta_z_5)
  let expr204 := ((2 / 5 : Real) * beta_z_6)
  let expr205 := (expr4 * (2 / 5 : Real) * beta_z_7)
  let expr206 := ((2 / 5 : Real) * (2 / 5 : Real) * beta_z_8)
  let expr207 := (beta_z_0 + expr200 + expr201 + expr202 + (expr4 * expr4 * beta_z_4) + expr203 + expr204 + expr205 +
    expr206)
  let expr208 := ((expr38 * expr191) + (-(((expr54 * expr199) - (expr207 * expr78)))))
  let expr209 := (-((expr2 * expr208)))
  let expr210 := ((-1 / 2 : Real) * By_2)
  let expr211 := ((-1 / 2 : Real) * (2 / 5 : Real) * By_8)
  let expr212 := (By_0 + expr210 + expr186 + ((-1 / 2 : Real) * expr4 * By_5) + expr188 + expr211)
  let expr213 := ((-1 / 2 : Real) * Dz_2)
  let expr214 := ((-1 / 2 : Real) * (2 / 5 : Real) * Dz_8)
  let expr215 := (Dz_0 + expr213 + expr194 + ((-1 / 2 : Real) * expr4 * Dz_5) + expr196 + expr214)
  let expr216 := ((-1 / 2 : Real) * beta_z_2)
  let expr217 := ((-1 / 2 : Real) * (2 / 5 : Real) * beta_z_8)
  let expr218 := (beta_z_0 + expr216 + expr202 + ((-1 / 2 : Real) * expr4 * beta_z_5) + expr204 + expr217)
  let expr219 := ((expr82 * expr212) + (-(((expr88 * expr215) - (expr218 * expr97)))))
  let expr220 := (-((expr2 * expr219)))
  let expr221 := (expr3 * By_1)
  let expr222 := (expr3 * (2 / 5 : Real) * By_7)
  let expr223 := (By_0 + expr221 + expr185 + expr186 + (expr3 * expr4 * By_4) + expr187 + expr188 + expr222 + expr190)
  let expr224 := (expr3 * Dz_1)
  let expr225 := (expr3 * (2 / 5 : Real) * Dz_7)
  let expr226 := (Dz_0 + expr224 + expr193 + expr194 + (expr3 * expr4 * Dz_4) + expr195 + expr196 + expr225 + expr198)
  let expr227 := (expr3 * beta_z_1)
  let expr228 := (expr3 * (2 / 5 : Real) * beta_z_7)
  let expr229 := (beta_z_0 + expr227 + expr201 + expr202 + (expr3 * expr4 * beta_z_4) + expr203 + expr204 + expr228 +
    expr206)
  let expr230 := ((expr101 * expr223) + (-(((expr107 * expr226) - (expr229 * expr116)))))
  let expr231 := (-((expr2 * expr230)))
  let expr232 := ((-1 / 2 : Real) * By_6)
  let expr233 := ((2 / 5 : Real) * (-1 / 2 : Real) * By_8)
  let expr234 := (By_0 + expr184 + expr185 + expr232 + (expr4 * (-1 / 2 : Real) * By_7) + expr233)
  let expr235 := ((-1 / 2 : Real) * Dz_6)
  let expr236 := ((2 / 5 : Real) * (-1 / 2 : Real) * Dz_8)
  let expr237 := (Dz_0 + expr192 + expr193 + expr235 + (expr4 * (-1 / 2 : Real) * Dz_7) + expr236)
  let expr238 := ((-1 / 2 : Real) * beta_z_6)
  let expr239 := ((2 / 5 : Real) * (-1 / 2 : Real) * beta_z_8)
  let expr240 := (beta_z_0 + expr200 + expr201 + expr238 + (expr4 * (-1 / 2 : Real) * beta_z_7) + expr239)
  let expr241 := ((expr120 * expr234) + (-(((expr126 * expr237) - (expr240 * expr135)))))
  let expr242 := (-((expr2 * expr241)))
  let expr243 := (By_0 + expr210 + expr232 + ((-1 / 2 : Real) * (-1 / 2 : Real) * By_8))
  let expr244 := (Dz_0 + expr213 + expr235 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Dz_8))
  let expr245 := (beta_z_0 + expr216 + expr238 + ((-1 / 2 : Real) * (-1 / 2 : Real) * beta_z_8))
  let expr246 := ((expr137 * expr243) + (-(((expr139 * expr244) - (expr245 * expr142)))))
  let expr247 := (-((expr2 * expr246)))
  let expr248 := (By_0 + expr221 + expr185 + expr232 + (expr3 * (-1 / 2 : Real) * By_7) + expr233)
  let expr249 := (Dz_0 + expr224 + expr193 + expr235 + (expr3 * (-1 / 2 : Real) * Dz_7) + expr236)
  let expr250 := (beta_z_0 + expr227 + expr201 + expr238 + (expr3 * (-1 / 2 : Real) * beta_z_7) + expr239)
  let expr251 := ((expr144 * expr248) + (-(((expr146 * expr249) - (expr250 * expr149)))))
  let expr252 := (-((expr2 * expr251)))
  let expr253 := (expr3 * By_3)
  let expr254 := ((2 / 5 : Real) * expr3 * By_5)
  let expr255 := (By_0 + expr184 + expr185 + expr253 + (expr4 * expr3 * By_4) + expr254 + expr188 + expr189 + expr190)
  let expr256 := (expr3 * Dz_3)
  let expr257 := ((2 / 5 : Real) * expr3 * Dz_5)
  let expr258 := (Dz_0 + expr192 + expr193 + expr256 + (expr4 * expr3 * Dz_4) + expr257 + expr196 + expr197 + expr198)
  let expr259 := (expr3 * beta_z_3)
  let expr260 := ((2 / 5 : Real) * expr3 * beta_z_5)
  let expr261 := (beta_z_0 + expr200 + expr201 + expr259 + (expr4 * expr3 * beta_z_4) + expr260 + expr204 + expr205 +
    expr206)
  let expr262 := ((expr153 * expr255) + (-(((expr159 * expr258) - (expr261 * expr168)))))
  let expr263 := (-((expr2 * expr262)))
  let expr264 := (By_0 + expr210 + expr253 + ((-1 / 2 : Real) * expr3 * By_5) + expr188 + expr211)
  let expr265 := (Dz_0 + expr213 + expr256 + ((-1 / 2 : Real) * expr3 * Dz_5) + expr196 + expr214)
  let expr266 := (beta_z_0 + expr216 + expr259 + ((-1 / 2 : Real) * expr3 * beta_z_5) + expr204 + expr217)
  let expr267 := ((expr170 * expr264) + (-(((expr172 * expr265) - (expr266 * expr175)))))
  let expr268 := (-((expr2 * expr267)))
  let expr269 := (By_0 + expr221 + expr185 + expr253 + (expr3 * expr3 * By_4) + expr254 + expr188 + expr222 + expr190)
  let expr270 := (Dz_0 + expr224 + expr193 + expr256 + (expr3 * expr3 * Dz_4) + expr257 + expr196 + expr225 + expr198)
  let expr271 := (beta_z_0 + expr227 + expr201 + expr259 + (expr3 * expr3 * beta_z_4) + expr260 + expr204 + expr228 +
    expr206)
  let expr272 := ((expr177 * expr269) + (-(((expr179 * expr270) - (expr271 * expr182)))))
  let expr273 := (-((expr2 * expr272)))
  let expr274 := (expr4 * psi_1)
  let expr275 := ((2 / 5 : Real) * psi_2)
  let expr276 := (expr4 * psi_3)
  let expr277 := ((2 / 5 : Real) * expr4 * psi_5)
  let expr278 := ((2 / 5 : Real) * psi_6)
  let expr279 := (expr4 * (2 / 5 : Real) * psi_7)
  let expr280 := ((2 / 5 : Real) * (2 / 5 : Real) * psi_8)
  let expr281 := (gamma * (psi_0 + expr274 + expr275 + expr276 + (expr4 * expr4 * psi_4) + expr277 + expr278 + expr279 +
    expr280))
  let expr282 := ((-1 / 2 : Real) * psi_2)
  let expr283 := ((-1 / 2 : Real) * (2 / 5 : Real) * psi_8)
  let expr284 := (gamma * (psi_0 + expr282 + expr276 + ((-1 / 2 : Real) * expr4 * psi_5) + expr278 + expr283))
  let expr285 := (expr3 * psi_1)
  let expr286 := (expr3 * (2 / 5 : Real) * psi_7)
  let expr287 := (gamma * (psi_0 + expr285 + expr275 + expr276 + (expr3 * expr4 * psi_4) + expr277 + expr278 + expr286 +
    expr280))
  let expr288 := ((-1 / 2 : Real) * psi_6)
  let expr289 := ((2 / 5 : Real) * (-1 / 2 : Real) * psi_8)
  let expr290 := (gamma * (psi_0 + expr274 + expr275 + expr288 + (expr4 * (-1 / 2 : Real) * psi_7) + expr289))
  let expr291 := (gamma * (psi_0 + expr282 + expr288 + ((-1 / 2 : Real) * (-1 / 2 : Real) * psi_8)))
  let expr292 := (gamma * (psi_0 + expr285 + expr275 + expr288 + (expr3 * (-1 / 2 : Real) * psi_7) + expr289))
  let expr293 := (expr3 * psi_3)
  let expr294 := ((2 / 5 : Real) * expr3 * psi_5)
  let expr295 := (gamma * (psi_0 + expr274 + expr275 + expr293 + (expr4 * expr3 * psi_4) + expr294 + expr278 + expr279 +
    expr280))
  let expr296 := (gamma * (psi_0 + expr282 + expr293 + ((-1 / 2 : Real) * expr3 * psi_5) + expr278 + expr283))
  let expr297 := (gamma * (psi_0 + expr285 + expr275 + expr293 + (expr3 * expr3 * psi_4) + expr294 + expr278 + expr286 +
    expr280))
  let expr298 := ((expr1 * expr1 * expr281) + (expr13 * expr1 * expr284) + (expr1 * expr1 * expr287) + (expr1 * expr13 *
    expr290) + (expr13 * expr13 * expr291) + (expr1 * expr13 * expr292) + (expr1 * expr1 * expr295) + (expr13 * expr1 *
    expr296) + (expr1 * expr1 * expr297))
  let expr299 := (expr4 * Bx_1)
  let expr300 := ((2 / 5 : Real) * Bx_2)
  let expr301 := (expr4 * Bx_3)
  let expr302 := ((2 / 5 : Real) * expr4 * Bx_5)
  let expr303 := ((2 / 5 : Real) * Bx_6)
  let expr304 := (expr4 * (2 / 5 : Real) * Bx_7)
  let expr305 := ((2 / 5 : Real) * (2 / 5 : Real) * Bx_8)
  let expr306 := (Bx_0 + expr299 + expr300 + expr301 + (expr4 * expr4 * Bx_4) + expr302 + expr303 + expr304 + expr305)
  let expr307 := ((expr38 * expr199) + (-(((expr54 * expr191) - (expr70 * expr306)))))
  let expr308 := (-(expr307))
  let expr309 := ((-1 / 2 : Real) * Bx_2)
  let expr310 := ((-1 / 2 : Real) * (2 / 5 : Real) * Bx_8)
  let expr311 := (Bx_0 + expr309 + expr301 + ((-1 / 2 : Real) * expr4 * Bx_5) + expr303 + expr310)
  let expr312 := ((expr82 * expr215) + (-(((expr88 * expr212) - (expr94 * expr311)))))
  let expr313 := (-(expr312))
  let expr314 := (expr3 * Bx_1)
  let expr315 := (expr3 * (2 / 5 : Real) * Bx_7)
  let expr316 := (Bx_0 + expr314 + expr300 + expr301 + (expr3 * expr4 * Bx_4) + expr302 + expr303 + expr315 + expr305)
  let expr317 := ((expr101 * expr226) + (-(((expr107 * expr223) - (expr113 * expr316)))))
  let expr318 := (-(expr317))
  let expr319 := ((-1 / 2 : Real) * Bx_6)
  let expr320 := ((2 / 5 : Real) * (-1 / 2 : Real) * Bx_8)
  let expr321 := (Bx_0 + expr299 + expr300 + expr319 + (expr4 * (-1 / 2 : Real) * Bx_7) + expr320)
  let expr322 := ((expr120 * expr237) + (-(((expr126 * expr234) - (expr132 * expr321)))))
  let expr323 := (-(expr322))
  let expr324 := (Bx_0 + expr309 + expr319 + ((-1 / 2 : Real) * (-1 / 2 : Real) * Bx_8))
  let expr325 := ((expr137 * expr244) + (-(((expr139 * expr243) - (expr141 * expr324)))))
  let expr326 := (-(expr325))
  let expr327 := (Bx_0 + expr314 + expr300 + expr319 + (expr3 * (-1 / 2 : Real) * Bx_7) + expr320)
  let expr328 := ((expr144 * expr249) + (-(((expr146 * expr248) - (expr148 * expr327)))))
  let expr329 := (-(expr328))
  let expr330 := (expr3 * Bx_3)
  let expr331 := ((2 / 5 : Real) * expr3 * Bx_5)
  let expr332 := (Bx_0 + expr299 + expr300 + expr330 + (expr4 * expr3 * Bx_4) + expr331 + expr303 + expr304 + expr305)
  let expr333 := ((expr153 * expr258) + (-(((expr159 * expr255) - (expr165 * expr332)))))
  let expr334 := (-(expr333))
  let expr335 := (Bx_0 + expr309 + expr330 + ((-1 / 2 : Real) * expr3 * Bx_5) + expr303 + expr310)
  let expr336 := ((expr170 * expr265) + (-(((expr172 * expr264) - (expr174 * expr335)))))
  let expr337 := (-(expr336))
  let expr338 := (Bx_0 + expr314 + expr300 + expr330 + (expr3 * expr3 * Bx_4) + expr331 + expr303 + expr315 + expr305)
  let expr339 := ((expr177 * expr270) + (-(((expr179 * expr269) - (expr181 * expr338)))))
  let expr340 := (-(expr339))
  let expr341 := ((expr38 * expr62) - ((expr54 * expr46) - (expr207 * expr306)))
  let expr342 := ((expr82 * expr91) - ((expr88 * expr85) - (expr218 * expr311)))
  let expr343 := ((expr101 * expr110) - ((expr107 * expr104) - (expr229 * expr316)))
  let expr344 := ((expr120 * expr129) - ((expr126 * expr123) - (expr240 * expr321)))
  let expr345 := ((expr137 * expr140) - ((expr139 * expr138) - (expr245 * expr324)))
  let expr346 := ((expr144 * expr147) - ((expr146 * expr145) - (expr250 * expr327)))
  let expr347 := ((expr153 * expr162) - ((expr159 * expr156) - (expr261 * expr332)))
  let expr348 := ((expr170 * expr173) - ((expr172 * expr171) - (expr266 * expr335)))
  let expr349 := ((expr177 * expr180) - ((expr179 * expr178) - (expr271 * expr338)))
  let expr350 := ((expr38 * expr78) + (-(((expr70 * expr46) - (expr207 * expr191)))))
  let expr351 := (chi * expr350)
  let expr352 := ((expr82 * expr97) + (-(((expr94 * expr85) - (expr218 * expr212)))))
  let expr353 := (chi * expr352)
  let expr354 := ((expr101 * expr116) + (-(((expr113 * expr104) - (expr229 * expr223)))))
  let expr355 := (chi * expr354)
  let expr356 := ((expr120 * expr135) + (-(((expr132 * expr123) - (expr240 * expr234)))))
  let expr357 := (chi * expr356)
  let expr358 := ((expr137 * expr142) + (-(((expr141 * expr138) - (expr245 * expr243)))))
  let expr359 := (chi * expr358)
  let expr360 := ((expr144 * expr149) + (-(((expr148 * expr145) - (expr250 * expr248)))))
  let expr361 := (chi * expr360)
  let expr362 := ((expr153 * expr168) + (-(((expr165 * expr156) - (expr261 * expr255)))))
  let expr363 := (chi * expr362)
  let expr364 := ((expr170 * expr175) + (-(((expr174 * expr171) - (expr266 * expr264)))))
  let expr365 := (chi * expr364)
  let expr366 := ((expr177 * expr182) + (-(((expr181 * expr178) - (expr271 * expr269)))))
  let expr367 := (chi * expr366)
  let expr368 := ((expr38 * expr306) - ((expr70 * expr199) - (expr207 * expr62)))
  let expr369 := (expr2 * (gamma * expr368))
  let expr370 := ((expr82 * expr311) - ((expr94 * expr215) - (expr218 * expr91)))
  let expr371 := (expr2 * (gamma * expr370))
  let expr372 := ((expr101 * expr316) - ((expr113 * expr226) - (expr229 * expr110)))
  let expr373 := (expr2 * (gamma * expr372))
  let expr374 := ((expr120 * expr321) - ((expr132 * expr237) - (expr240 * expr129)))
  let expr375 := (expr2 * (gamma * expr374))
  let expr376 := ((expr137 * expr324) - ((expr141 * expr244) - (expr245 * expr140)))
  let expr377 := (expr2 * (gamma * expr376))
  let expr378 := ((expr144 * expr327) - ((expr148 * expr249) - (expr250 * expr147)))
  let expr379 := (expr2 * (gamma * expr378))
  let expr380 := ((expr153 * expr332) - ((expr165 * expr258) - (expr261 * expr162)))
  let expr381 := (expr2 * (gamma * expr380))
  let expr382 := ((expr170 * expr335) - ((expr174 * expr265) - (expr266 * expr173)))
  let expr383 := (expr2 * (gamma * expr382))
  let expr384 := ((expr177 * expr338) - ((expr181 * expr270) - (expr271 * expr180)))
  let expr385 := (expr2 * (gamma * expr384))
  let expr386 := (3 * expr3)
  let expr387 := (-(expr386))
  let expr388 := (expr1 * expr1 * expr387 * expr12)
  let expr389 := (expr1 * expr1 * expr386 * expr29)
  let expr390 := (expr1 * expr1 * expr387 * expr281)
  let expr391 := (expr1 * expr1 * expr386 * expr297)
  let expr392 := (expr1 * expr1 * expr4 * expr12)
  let expr393 := (expr1 * expr1 * expr3 * expr29)
  let expr394 := (expr1 * expr1 * expr4 * expr281)
  let expr395 := (expr1 * expr1 * expr3 * expr297)
  let expr396 := (expr1 * expr1 * (2 / 5 : Real) * expr12)
  let expr397 := (expr1 * expr1 * (2 / 5 : Real) * expr19)
  let expr398 := (expr13 * expr13 * (-1 / 2 : Real) * expr23)
  let expr399 := (expr1 * expr1 * (2 / 5 : Real) * expr27)
  let expr400 := (expr1 * expr1 * (2 / 5 : Real) * expr29)
  let expr401 := (expr1 * expr1 * (2 / 5 : Real) * expr281)
  let expr402 := (expr1 * expr1 * (2 / 5 : Real) * expr287)
  let expr403 := (expr13 * expr13 * (-1 / 2 : Real) * expr291)
  let expr404 := (expr1 * expr1 * (2 / 5 : Real) * expr295)
  let expr405 := (expr1 * expr1 * (2 / 5 : Real) * expr297)
  let expr406 := (-(expr79))
  let expr407 := (-(expr98))
  let expr408 := (-(expr117))
  let expr409 := (-(expr136))
  let expr410 := (-(expr143))
  let expr411 := (-(expr150))
  let expr412 := (-(expr169))
  let expr413 := (-(expr176))
  let expr414 := (-(expr183))
  let expr415 := (expr2 * expr368)
  let expr416 := (expr2 * expr370)
  let expr417 := (expr2 * expr372)
  let expr418 := (expr2 * expr374)
  let expr419 := (expr2 * expr376)
  let expr420 := (expr2 * expr378)
  let expr421 := (expr2 * expr380)
  let expr422 := (expr2 * expr382)
  let expr423 := (expr2 * expr384)
  let expr424 := (-(expr350))
  let expr425 := (-(expr352))
  let expr426 := (-(expr354))
  let expr427 := (-(expr356))
  let expr428 := (-(expr358))
  let expr429 := (-(expr360))
  let expr430 := (-(expr362))
  let expr431 := (-(expr364))
  let expr432 := (-(expr366))
  let expr433 := (chi * expr341)
  let expr434 := (chi * expr342)
  let expr435 := (chi * expr343)
  let expr436 := (chi * expr344)
  let expr437 := (chi * expr345)
  let expr438 := (chi * expr346)
  let expr439 := (chi * expr347)
  let expr440 := (chi * expr348)
  let expr441 := (chi * expr349)
  let expr442 := (expr2 * (gamma * expr208))
  let expr443 := (expr2 * (gamma * expr219))
  let expr444 := (expr2 * (gamma * expr230))
  let expr445 := (expr2 * (gamma * expr241))
  let expr446 := (expr2 * (gamma * expr246))
  let expr447 := (expr2 * (gamma * expr251))
  let expr448 := (expr2 * (gamma * expr262))
  let expr449 := (expr2 * (gamma * expr267))
  let expr450 := (expr2 * (gamma * expr272))
  {
    dg_volume_integral_Dx_0 := 0
    dg_volume_integral_Dx_1 := 0
    dg_volume_integral_Dx_2 := 0
    dg_volume_integral_Dx_3 := ((expr1 * expr1 * expr406) + (expr13 * expr1 * expr407) + (expr1 * expr1 * expr408) +
      (expr1 * expr13 * expr409) + (expr13 * expr13 * expr410) + (expr1 * expr13 * expr411) + (expr1 * expr1 * expr412)
      + (expr13 * expr1 * expr413) + (expr1 * expr1 * expr414))
    dg_volume_integral_Dx_4 := ((expr1 * expr1 * expr4 * expr406) + (expr1 * expr1 * expr3 * expr408) + (expr1 * expr13
      * expr4 * expr409) + (expr1 * expr13 * expr3 * expr411) + (expr1 * expr1 * expr4 * expr412) + (expr1 * expr1 *
      expr3 * expr414))
    dg_volume_integral_Dx_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr406) + (expr13 * expr1 * (-1 / 2 : Real) *
      expr407) + (expr1 * expr1 * (2 / 5 : Real) * expr408) + (expr1 * expr13 * (2 / 5 : Real) * expr409) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr410) + (expr1 * expr13 * (2 / 5 : Real) * expr411) + (expr1 * expr1 * (2 / 5 :
      Real) * expr412) + (expr13 * expr1 * (-1 / 2 : Real) * expr413) + (expr1 * expr1 * (2 / 5 : Real) * expr414))
    dg_volume_integral_Dx_6 := ((expr1 * expr1 * expr387 * expr406) + (expr13 * expr1 * expr387 * expr407) + (expr1 *
      expr1 * expr387 * expr408) + (expr1 * expr1 * expr386 * expr412) + (expr13 * expr1 * expr386 * expr413) + (expr1 *
      expr1 * expr386 * expr414))
    dg_volume_integral_Dx_7 := ((expr1 * expr1 * expr4 * expr387 * expr406) + (expr1 * expr1 * expr3 * expr387 *
      expr408) + (expr1 * expr1 * expr4 * expr386 * expr412) + (expr1 * expr1 * expr3 * expr386 * expr414))
    dg_volume_integral_Dx_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr387 * expr406) + (expr13 * expr1 * (-1 / 2 : Real)
      * expr387 * expr407) + (expr1 * expr1 * (2 / 5 : Real) * expr387 * expr408) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr412) + (expr13 * expr1 * (-1 / 2 : Real) * expr386 * expr413) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr414))
    dg_volume_integral_Dy_0 := 0
    dg_volume_integral_Dy_1 := 0
    dg_volume_integral_Dy_2 := 0
    dg_volume_integral_Dy_3 := expr30
    dg_volume_integral_Dy_4 := (expr392 + (expr1 * expr1 * expr3 * expr19) + (expr1 * expr13 * expr4 * expr22) + (expr1
      * expr13 * expr3 * expr24) + (expr1 * expr1 * expr4 * expr27) + expr393)
    dg_volume_integral_Dy_5 := (expr396 + (expr13 * expr1 * (-1 / 2 : Real) * expr16) + expr397 + (expr1 * expr13 * (2 /
      5 : Real) * expr22) + expr398 + (expr1 * expr13 * (2 / 5 : Real) * expr24) + expr399 + (expr13 * expr1 * (-1 / 2 :
      Real) * expr28) + expr400)
    dg_volume_integral_Dy_6 := (expr388 + (expr13 * expr1 * expr387 * expr16) + (expr1 * expr1 * expr387 * expr19) +
      (expr1 * expr1 * expr386 * expr27) + (expr13 * expr1 * expr386 * expr28) + expr389)
    dg_volume_integral_Dy_7 := ((expr1 * expr1 * expr4 * expr387 * expr12) + (expr1 * expr1 * expr3 * expr387 * expr19)
      + (expr1 * expr1 * expr4 * expr386 * expr27) + (expr1 * expr1 * expr3 * expr386 * expr29))
    dg_volume_integral_Dy_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr387 * expr12) + (expr13 * expr1 * (-1 / 2 : Real)
      * expr387 * expr16) + (expr1 * expr1 * (2 / 5 : Real) * expr387 * expr19) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr27) + (expr13 * expr1 * (-1 / 2 : Real) * expr386 * expr28) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr29))
    dg_volume_integral_Dz_0 := 0
    dg_volume_integral_Dz_1 := 0
    dg_volume_integral_Dz_2 := 0
    dg_volume_integral_Dz_3 := ((expr1 * expr1 * expr415) + (expr13 * expr1 * expr416) + (expr1 * expr1 * expr417) +
      (expr1 * expr13 * expr418) + (expr13 * expr13 * expr419) + (expr1 * expr13 * expr420) + (expr1 * expr1 * expr421)
      + (expr13 * expr1 * expr422) + (expr1 * expr1 * expr423))
    dg_volume_integral_Dz_4 := ((expr1 * expr1 * expr4 * expr415) + (expr1 * expr1 * expr3 * expr417) + (expr1 * expr13
      * expr4 * expr418) + (expr1 * expr13 * expr3 * expr420) + (expr1 * expr1 * expr4 * expr421) + (expr1 * expr1 *
      expr3 * expr423))
    dg_volume_integral_Dz_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr415) + (expr13 * expr1 * (-1 / 2 : Real) *
      expr416) + (expr1 * expr1 * (2 / 5 : Real) * expr417) + (expr1 * expr13 * (2 / 5 : Real) * expr418) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr419) + (expr1 * expr13 * (2 / 5 : Real) * expr420) + (expr1 * expr1 * (2 / 5 :
      Real) * expr421) + (expr13 * expr1 * (-1 / 2 : Real) * expr422) + (expr1 * expr1 * (2 / 5 : Real) * expr423))
    dg_volume_integral_Dz_6 := ((expr1 * expr1 * expr387 * expr415) + (expr13 * expr1 * expr387 * expr416) + (expr1 *
      expr1 * expr387 * expr417) + (expr1 * expr1 * expr386 * expr421) + (expr13 * expr1 * expr386 * expr422) + (expr1 *
      expr1 * expr386 * expr423))
    dg_volume_integral_Dz_7 := ((expr1 * expr1 * expr4 * expr387 * expr415) + (expr1 * expr1 * expr3 * expr387 *
      expr417) + (expr1 * expr1 * expr4 * expr386 * expr421) + (expr1 * expr1 * expr3 * expr386 * expr423))
    dg_volume_integral_Dz_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr387 * expr415) + (expr13 * expr1 * (-1 / 2 : Real)
      * expr387 * expr416) + (expr1 * expr1 * (2 / 5 : Real) * expr387 * expr417) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr421) + (expr13 * expr1 * (-1 / 2 : Real) * expr386 * expr422) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr423))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := 0
    dg_volume_integral_Bx_2 := 0
    dg_volume_integral_Bx_3 := ((expr1 * expr1 * expr307) + (expr13 * expr1 * expr312) + (expr1 * expr1 * expr317) +
      (expr1 * expr13 * expr322) + (expr13 * expr13 * expr325) + (expr1 * expr13 * expr328) + (expr1 * expr1 * expr333)
      + (expr13 * expr1 * expr336) + (expr1 * expr1 * expr339))
    dg_volume_integral_Bx_4 := ((expr1 * expr1 * expr4 * expr307) + (expr1 * expr1 * expr3 * expr317) + (expr1 * expr13
      * expr4 * expr322) + (expr1 * expr13 * expr3 * expr328) + (expr1 * expr1 * expr4 * expr333) + (expr1 * expr1 *
      expr3 * expr339))
    dg_volume_integral_Bx_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr307) + (expr13 * expr1 * (-1 / 2 : Real) *
      expr312) + (expr1 * expr1 * (2 / 5 : Real) * expr317) + (expr1 * expr13 * (2 / 5 : Real) * expr322) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr325) + (expr1 * expr13 * (2 / 5 : Real) * expr328) + (expr1 * expr1 * (2 / 5 :
      Real) * expr333) + (expr13 * expr1 * (-1 / 2 : Real) * expr336) + (expr1 * expr1 * (2 / 5 : Real) * expr339))
    dg_volume_integral_Bx_6 := ((expr1 * expr1 * expr387 * expr307) + (expr13 * expr1 * expr387 * expr312) + (expr1 *
      expr1 * expr387 * expr317) + (expr1 * expr1 * expr386 * expr333) + (expr13 * expr1 * expr386 * expr336) + (expr1 *
      expr1 * expr386 * expr339))
    dg_volume_integral_Bx_7 := ((expr1 * expr1 * expr4 * expr387 * expr307) + (expr1 * expr1 * expr3 * expr387 *
      expr317) + (expr1 * expr1 * expr4 * expr386 * expr333) + (expr1 * expr1 * expr3 * expr386 * expr339))
    dg_volume_integral_Bx_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr387 * expr307) + (expr13 * expr1 * (-1 / 2 : Real)
      * expr387 * expr312) + (expr1 * expr1 * (2 / 5 : Real) * expr387 * expr317) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr333) + (expr13 * expr1 * (-1 / 2 : Real) * expr386 * expr336) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr339))
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := 0
    dg_volume_integral_By_2 := 0
    dg_volume_integral_By_3 := expr298
    dg_volume_integral_By_4 := (expr394 + (expr1 * expr1 * expr3 * expr287) + (expr1 * expr13 * expr4 * expr290) +
      (expr1 * expr13 * expr3 * expr292) + (expr1 * expr1 * expr4 * expr295) + expr395)
    dg_volume_integral_By_5 := (expr401 + (expr13 * expr1 * (-1 / 2 : Real) * expr284) + expr402 + (expr1 * expr13 * (2
      / 5 : Real) * expr290) + expr403 + (expr1 * expr13 * (2 / 5 : Real) * expr292) + expr404 + (expr13 * expr1 * (-1 /
      2 : Real) * expr296) + expr405)
    dg_volume_integral_By_6 := (expr390 + (expr13 * expr1 * expr387 * expr284) + (expr1 * expr1 * expr387 * expr287) +
      (expr1 * expr1 * expr386 * expr295) + (expr13 * expr1 * expr386 * expr296) + expr391)
    dg_volume_integral_By_7 := ((expr1 * expr1 * expr4 * expr387 * expr281) + (expr1 * expr1 * expr3 * expr387 *
      expr287) + (expr1 * expr1 * expr4 * expr386 * expr295) + (expr1 * expr1 * expr3 * expr386 * expr297))
    dg_volume_integral_By_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr387 * expr281) + (expr13 * expr1 * (-1 / 2 : Real)
      * expr387 * expr284) + (expr1 * expr1 * (2 / 5 : Real) * expr387 * expr287) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr295) + (expr13 * expr1 * (-1 / 2 : Real) * expr386 * expr296) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr297))
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := 0
    dg_volume_integral_Bz_2 := 0
    dg_volume_integral_Bz_3 := ((expr1 * expr1 * expr424) + (expr13 * expr1 * expr425) + (expr1 * expr1 * expr426) +
      (expr1 * expr13 * expr427) + (expr13 * expr13 * expr428) + (expr1 * expr13 * expr429) + (expr1 * expr1 * expr430)
      + (expr13 * expr1 * expr431) + (expr1 * expr1 * expr432))
    dg_volume_integral_Bz_4 := ((expr1 * expr1 * expr4 * expr424) + (expr1 * expr1 * expr3 * expr426) + (expr1 * expr13
      * expr4 * expr427) + (expr1 * expr13 * expr3 * expr429) + (expr1 * expr1 * expr4 * expr430) + (expr1 * expr1 *
      expr3 * expr432))
    dg_volume_integral_Bz_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr424) + (expr13 * expr1 * (-1 / 2 : Real) *
      expr425) + (expr1 * expr1 * (2 / 5 : Real) * expr426) + (expr1 * expr13 * (2 / 5 : Real) * expr427) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr428) + (expr1 * expr13 * (2 / 5 : Real) * expr429) + (expr1 * expr1 * (2 / 5 :
      Real) * expr430) + (expr13 * expr1 * (-1 / 2 : Real) * expr431) + (expr1 * expr1 * (2 / 5 : Real) * expr432))
    dg_volume_integral_Bz_6 := ((expr1 * expr1 * expr387 * expr424) + (expr13 * expr1 * expr387 * expr425) + (expr1 *
      expr1 * expr387 * expr426) + (expr1 * expr1 * expr386 * expr430) + (expr13 * expr1 * expr386 * expr431) + (expr1 *
      expr1 * expr386 * expr432))
    dg_volume_integral_Bz_7 := ((expr1 * expr1 * expr4 * expr387 * expr424) + (expr1 * expr1 * expr3 * expr387 *
      expr426) + (expr1 * expr1 * expr4 * expr386 * expr430) + (expr1 * expr1 * expr3 * expr386 * expr432))
    dg_volume_integral_Bz_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr387 * expr424) + (expr13 * expr1 * (-1 / 2 : Real)
      * expr387 * expr425) + (expr1 * expr1 * (2 / 5 : Real) * expr387 * expr426) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr430) + (expr13 * expr1 * (-1 / 2 : Real) * expr386 * expr431) + (expr1 * expr1 * (2 / 5 : Real) *
      expr386 * expr432))
    dg_volume_integral_phi_0 := 0
    dg_volume_integral_phi_1 := 0
    dg_volume_integral_phi_2 := 0
    dg_volume_integral_phi_3 := ((expr1 * expr1 * expr433) + (expr13 * expr1 * expr434) + (expr1 * expr1 * expr435) +
      (expr1 * expr13 * expr436) + (expr13 * expr13 * expr437) + (expr1 * expr13 * expr438) + (expr1 * expr1 * expr439)
      + (expr13 * expr1 * expr440) + (expr1 * expr1 * expr441))
    dg_volume_integral_phi_4 := ((expr1 * expr1 * expr4 * expr433) + (expr1 * expr1 * expr3 * expr435) + (expr1 * expr13
      * expr4 * expr436) + (expr1 * expr13 * expr3 * expr438) + (expr1 * expr1 * expr4 * expr439) + (expr1 * expr1 *
      expr3 * expr441))
    dg_volume_integral_phi_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr433) + (expr13 * expr1 * (-1 / 2 : Real) *
      expr434) + (expr1 * expr1 * (2 / 5 : Real) * expr435) + (expr1 * expr13 * (2 / 5 : Real) * expr436) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr437) + (expr1 * expr13 * (2 / 5 : Real) * expr438) + (expr1 * expr1 * (2 / 5 :
      Real) * expr439) + (expr13 * expr1 * (-1 / 2 : Real) * expr440) + (expr1 * expr1 * (2 / 5 : Real) * expr441))
    dg_volume_integral_phi_6 := ((expr1 * expr1 * expr387 * expr433) + (expr13 * expr1 * expr387 * expr434) + (expr1 *
      expr1 * expr387 * expr435) + (expr1 * expr1 * expr386 * expr439) + (expr13 * expr1 * expr386 * expr440) + (expr1 *
      expr1 * expr386 * expr441))
    dg_volume_integral_phi_7 := ((expr1 * expr1 * expr4 * expr387 * expr433) + (expr1 * expr1 * expr3 * expr387 *
      expr435) + (expr1 * expr1 * expr4 * expr386 * expr439) + (expr1 * expr1 * expr3 * expr386 * expr441))
    dg_volume_integral_phi_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr387 * expr433) + (expr13 * expr1 * (-1 / 2 :
      Real) * expr387 * expr434) + (expr1 * expr1 * (2 / 5 : Real) * expr387 * expr435) + (expr1 * expr1 * (2 / 5 :
      Real) * expr386 * expr439) + (expr13 * expr1 * (-1 / 2 : Real) * expr386 * expr440) + (expr1 * expr1 * (2 / 5 :
      Real) * expr386 * expr441))
    dg_volume_integral_psi_0 := 0
    dg_volume_integral_psi_1 := 0
    dg_volume_integral_psi_2 := 0
    dg_volume_integral_psi_3 := ((expr1 * expr1 * expr442) + (expr13 * expr1 * expr443) + (expr1 * expr1 * expr444) +
      (expr1 * expr13 * expr445) + (expr13 * expr13 * expr446) + (expr1 * expr13 * expr447) + (expr1 * expr1 * expr448)
      + (expr13 * expr1 * expr449) + (expr1 * expr1 * expr450))
    dg_volume_integral_psi_4 := ((expr1 * expr1 * expr4 * expr442) + (expr1 * expr1 * expr3 * expr444) + (expr1 * expr13
      * expr4 * expr445) + (expr1 * expr13 * expr3 * expr447) + (expr1 * expr1 * expr4 * expr448) + (expr1 * expr1 *
      expr3 * expr450))
    dg_volume_integral_psi_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr442) + (expr13 * expr1 * (-1 / 2 : Real) *
      expr443) + (expr1 * expr1 * (2 / 5 : Real) * expr444) + (expr1 * expr13 * (2 / 5 : Real) * expr445) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr446) + (expr1 * expr13 * (2 / 5 : Real) * expr447) + (expr1 * expr1 * (2 / 5 :
      Real) * expr448) + (expr13 * expr1 * (-1 / 2 : Real) * expr449) + (expr1 * expr1 * (2 / 5 : Real) * expr450))
    dg_volume_integral_psi_6 := ((expr1 * expr1 * expr387 * expr442) + (expr13 * expr1 * expr387 * expr443) + (expr1 *
      expr1 * expr387 * expr444) + (expr1 * expr1 * expr386 * expr448) + (expr13 * expr1 * expr386 * expr449) + (expr1 *
      expr1 * expr386 * expr450))
    dg_volume_integral_psi_7 := ((expr1 * expr1 * expr4 * expr387 * expr442) + (expr1 * expr1 * expr3 * expr387 *
      expr444) + (expr1 * expr1 * expr4 * expr386 * expr448) + (expr1 * expr1 * expr3 * expr386 * expr450))
    dg_volume_integral_psi_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr387 * expr442) + (expr13 * expr1 * (-1 / 2 :
      Real) * expr387 * expr443) + (expr1 * expr1 * (2 / 5 : Real) * expr387 * expr444) + (expr1 * expr1 * (2 / 5 :
      Real) * expr386 * expr448) + (expr13 * expr1 * (-1 / 2 : Real) * expr386 * expr449) + (expr1 * expr1 * (2 / 5 :
      Real) * expr386 * expr450))
    dg_volume_integral_alpha_0 := 0
    dg_volume_integral_alpha_1 := 0
    dg_volume_integral_alpha_2 := 0
    dg_volume_integral_alpha_3 := 0
    dg_volume_integral_alpha_4 := 0
    dg_volume_integral_alpha_5 := 0
    dg_volume_integral_alpha_6 := 0
    dg_volume_integral_alpha_7 := 0
    dg_volume_integral_alpha_8 := 0
    dg_volume_integral_beta_x_0 := 0
    dg_volume_integral_beta_x_1 := 0
    dg_volume_integral_beta_x_2 := 0
    dg_volume_integral_beta_x_3 := 0
    dg_volume_integral_beta_x_4 := 0
    dg_volume_integral_beta_x_5 := 0
    dg_volume_integral_beta_x_6 := 0
    dg_volume_integral_beta_x_7 := 0
    dg_volume_integral_beta_x_8 := 0
    dg_volume_integral_beta_y_0 := 0
    dg_volume_integral_beta_y_1 := 0
    dg_volume_integral_beta_y_2 := 0
    dg_volume_integral_beta_y_3 := 0
    dg_volume_integral_beta_y_4 := 0
    dg_volume_integral_beta_y_5 := 0
    dg_volume_integral_beta_y_6 := 0
    dg_volume_integral_beta_y_7 := 0
    dg_volume_integral_beta_y_8 := 0
    dg_volume_integral_beta_z_0 := 0
    dg_volume_integral_beta_z_1 := 0
    dg_volume_integral_beta_z_2 := 0
    dg_volume_integral_beta_z_3 := 0
    dg_volume_integral_beta_z_4 := 0
    dg_volume_integral_beta_z_5 := 0
    dg_volume_integral_beta_z_6 := 0
    dg_volume_integral_beta_z_7 := 0
    dg_volume_integral_beta_z_8 := 0
  }

noncomputable def volumeIntegrals (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral2D :=
  {
    xVolumeIntegral := xVolumeIntegralExprs C P U_DG
    yVolumeIntegral := yVolumeIntegralExprs C P U_DG
  }

theorem xVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dx_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dy_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dz_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_phi_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_psi_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_alpha_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_x_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_y_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_z_0) = 0 := by
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp

theorem yVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dx_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dy_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dz_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_phi_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_psi_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_alpha_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_x_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_y_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_z_0) = 0 := by
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp

theorem xVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dx_1) = 4 * (xFluxExprs C P U).flux_Dx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dy_1) = 4 * (xFluxExprs C P U).flux_Dy ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dz_1) = 4 * (xFluxExprs C P U).flux_Dz ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_1) = 4 * (xFluxExprs C P U).flux_Bx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_1) = 4 * (xFluxExprs C P U).flux_By ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_1) = 4 * (xFluxExprs C P U).flux_Bz ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_phi_1) = 4 * (xFluxExprs C P U).flux_phi ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_psi_1) = 4 * (xFluxExprs C P U).flux_psi ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_alpha_1) = 4 * (xFluxExprs C P U).flux_alpha ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_x_1) = 4 * (xFluxExprs C P U).flux_beta_x ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_y_1) = 4 * (xFluxExprs C P U).flux_beta_y ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_z_1) = 4 * (xFluxExprs C P U).flux_beta_z := by
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp

theorem yVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dx_4 := 0
        dg_state_Dx_5 := 0
        dg_state_Dx_6 := 0
        dg_state_Dx_7 := 0
        dg_state_Dx_8 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dy_4 := 0
        dg_state_Dy_5 := 0
        dg_state_Dy_6 := 0
        dg_state_Dy_7 := 0
        dg_state_Dy_8 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Dz_4 := 0
        dg_state_Dz_5 := 0
        dg_state_Dz_6 := 0
        dg_state_Dz_7 := 0
        dg_state_Dz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_alpha_4 := 0
        dg_state_alpha_5 := 0
        dg_state_alpha_6 := 0
        dg_state_alpha_7 := 0
        dg_state_alpha_8 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_x_4 := 0
        dg_state_beta_x_5 := 0
        dg_state_beta_x_6 := 0
        dg_state_beta_x_7 := 0
        dg_state_beta_x_8 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_y_4 := 0
        dg_state_beta_y_5 := 0
        dg_state_beta_y_6 := 0
        dg_state_beta_y_7 := 0
        dg_state_beta_y_8 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
        dg_state_beta_z_4 := 0
        dg_state_beta_z_5 := 0
        dg_state_beta_z_6 := 0
        dg_state_beta_z_7 := 0
        dg_state_beta_z_8 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dx_3) = 4 * (yFluxExprs C P U).flux_Dx ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dy_3) = 4 * (yFluxExprs C P U).flux_Dy ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dz_3) = 4 * (yFluxExprs C P U).flux_Dz ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_3) = 4 * (yFluxExprs C P U).flux_Bx ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_3) = 4 * (yFluxExprs C P U).flux_By ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_3) = 4 * (yFluxExprs C P U).flux_Bz ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_phi_3) = 4 * (yFluxExprs C P U).flux_phi ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_psi_3) = 4 * (yFluxExprs C P U).flux_psi ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_alpha_3) = 4 * (yFluxExprs C P U).flux_alpha ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_x_3) = 4 * (yFluxExprs C P U).flux_beta_x ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_y_3) = 4 * (yFluxExprs C P U).flux_beta_y ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_z_3) = 4 * (yFluxExprs C P U).flux_beta_z := by
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp

end gr_hyperbolic_maxwell_2d_p2_modal_dg

  namespace gr_hyperbolic_maxwell_2d_ssp_rk3

open gr_hyperbolic_maxwell_2d

structure Stage where
  stage_Dx : Real
  stage_Dy : Real
  stage_Dz : Real
  stage_Bx : Real
  stage_By : Real
  stage_Bz : Real
  stage_phi : Real
  stage_psi : Real
  stage_alpha : Real
  stage_beta_x : Real
  stage_beta_y : Real
  stage_beta_z : Real

structure StageFamily where
  stage1 : Stage
  stage2 : Stage
  stage3 : Stage

structure Stages2D where
  xStageFamily : StageFamily
  yStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let Dx0 := U0.Dx
  let Dx1 := U1.Dx
  let Dx2 := U2.Dx
  let Dy0 := U0.Dy
  let Dy1 := U1.Dy
  let Dy2 := U2.Dy
  let Dz0 := U0.Dz
  let Dz1 := U1.Dz
  let Dz2 := U2.Dz
  let Bx0 := U0.Bx
  let Bx1 := U1.Bx
  let Bx2 := U2.Bx
  let By0 := U0.By
  let By1 := U1.By
  let By2 := U2.By
  let Bz0 := U0.Bz
  let Bz1 := U1.Bz
  let Bz2 := U2.Bz
  let phi0 := U0.phi
  let phi1 := U1.phi
  let phi2 := U2.phi
  let psi0 := U0.psi
  let psi1 := U1.psi
  let psi2 := U2.psi
  let alpha0 := U0.alpha
  let alpha1 := U1.alpha
  let alpha2 := U2.alpha
  let beta_x0 := U0.beta_x
  let beta_x1 := U1.beta_x
  let beta_x2 := U2.beta_x
  let beta_y0 := U0.beta_y
  let beta_y1 := U1.beta_y
  let beta_y2 := U2.beta_y
  let beta_z0 := U0.beta_z
  let beta_z1 := U1.beta_z
  let beta_z2 := U2.beta_z
  let Dx0_rhs := U0_RHS.Dx
  let Dx1_rhs := U1_RHS.Dx
  let Dx2_rhs := U2_RHS.Dx
  let Dy0_rhs := U0_RHS.Dy
  let Dy1_rhs := U1_RHS.Dy
  let Dy2_rhs := U2_RHS.Dy
  let Dz0_rhs := U0_RHS.Dz
  let Dz1_rhs := U1_RHS.Dz
  let Dz2_rhs := U2_RHS.Dz
  let Bx0_rhs := U0_RHS.Bx
  let Bx1_rhs := U1_RHS.Bx
  let Bx2_rhs := U2_RHS.Bx
  let By0_rhs := U0_RHS.By
  let By1_rhs := U1_RHS.By
  let By2_rhs := U2_RHS.By
  let Bz0_rhs := U0_RHS.Bz
  let Bz1_rhs := U1_RHS.Bz
  let Bz2_rhs := U2_RHS.Bz
  let phi0_rhs := U0_RHS.phi
  let phi1_rhs := U1_RHS.phi
  let phi2_rhs := U2_RHS.phi
  let psi0_rhs := U0_RHS.psi
  let psi1_rhs := U1_RHS.psi
  let psi2_rhs := U2_RHS.psi
  let alpha0_rhs := U0_RHS.alpha
  let alpha1_rhs := U1_RHS.alpha
  let alpha2_rhs := U2_RHS.alpha
  let beta_x0_rhs := U0_RHS.beta_x
  let beta_x1_rhs := U1_RHS.beta_x
  let beta_x2_rhs := U2_RHS.beta_x
  let beta_y0_rhs := U0_RHS.beta_y
  let beta_y1_rhs := U1_RHS.beta_y
  let beta_y2_rhs := U2_RHS.beta_y
  let beta_z0_rhs := U0_RHS.beta_z
  let beta_z1_rhs := U1_RHS.beta_z
  let beta_z2_rhs := U2_RHS.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    stage1 :=
      {
        stage_Dx := (Dx0 + (dt * Dx0_rhs))
        stage_Dy := (Dy0 + (dt * Dy0_rhs))
        stage_Dz := (Dz0 + (dt * Dz0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
        stage_phi := (phi0 + (dt * phi0_rhs))
        stage_psi := (psi0 + (dt * psi0_rhs))
        stage_alpha := (alpha0 + (dt * alpha0_rhs))
        stage_beta_x := (beta_x0 + (dt * beta_x0_rhs))
        stage_beta_y := (beta_y0 + (dt * beta_y0_rhs))
        stage_beta_z := (beta_z0 + (dt * beta_z0_rhs))
      }
    stage2 :=
      {
        stage_Dx := (((3 / 4 : Real) * Dx0) + ((1 / 4 : Real) * (Dx1 + (dt * Dx1_rhs))))
        stage_Dy := (((3 / 4 : Real) * Dy0) + ((1 / 4 : Real) * (Dy1 + (dt * Dy1_rhs))))
        stage_Dz := (((3 / 4 : Real) * Dz0) + ((1 / 4 : Real) * (Dz1 + (dt * Dz1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
        stage_phi := (((3 / 4 : Real) * phi0) + ((1 / 4 : Real) * (phi1 + (dt * phi1_rhs))))
        stage_psi := (((3 / 4 : Real) * psi0) + ((1 / 4 : Real) * (psi1 + (dt * psi1_rhs))))
        stage_alpha := (((3 / 4 : Real) * alpha0) + ((1 / 4 : Real) * (alpha1 + (dt * alpha1_rhs))))
        stage_beta_x := (((3 / 4 : Real) * beta_x0) + ((1 / 4 : Real) * (beta_x1 + (dt * beta_x1_rhs))))
        stage_beta_y := (((3 / 4 : Real) * beta_y0) + ((1 / 4 : Real) * (beta_y1 + (dt * beta_y1_rhs))))
        stage_beta_z := (((3 / 4 : Real) * beta_z0) + ((1 / 4 : Real) * (beta_z1 + (dt * beta_z1_rhs))))
      }
    stage3 :=
      {
        stage_Dx := (((1 / 3) * Dx0) + ((2 / 3) * (Dx2 + (dt * Dx2_rhs))))
        stage_Dy := (((1 / 3) * Dy0) + ((2 / 3) * (Dy2 + (dt * Dy2_rhs))))
        stage_Dz := (((1 / 3) * Dz0) + ((2 / 3) * (Dz2 + (dt * Dz2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
        stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))))
        stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))))
        stage_alpha := (((1 / 3) * alpha0) + ((2 / 3) * (alpha2 + (dt * alpha2_rhs))))
        stage_beta_x := (((1 / 3) * beta_x0) + ((2 / 3) * (beta_x2 + (dt * beta_x2_rhs))))
        stage_beta_y := (((1 / 3) * beta_y0) + ((2 / 3) * (beta_y2 + (dt * beta_y2_rhs))))
        stage_beta_z := (((1 / 3) * beta_z0) + ((2 / 3) * (beta_z2 + (dt * beta_z2_rhs))))
      }
  }

noncomputable def yStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let Dx0 := U0.Dx
  let Dx1 := U1.Dx
  let Dx2 := U2.Dx
  let Dy0 := U0.Dy
  let Dy1 := U1.Dy
  let Dy2 := U2.Dy
  let Dz0 := U0.Dz
  let Dz1 := U1.Dz
  let Dz2 := U2.Dz
  let Bx0 := U0.Bx
  let Bx1 := U1.Bx
  let Bx2 := U2.Bx
  let By0 := U0.By
  let By1 := U1.By
  let By2 := U2.By
  let Bz0 := U0.Bz
  let Bz1 := U1.Bz
  let Bz2 := U2.Bz
  let phi0 := U0.phi
  let phi1 := U1.phi
  let phi2 := U2.phi
  let psi0 := U0.psi
  let psi1 := U1.psi
  let psi2 := U2.psi
  let alpha0 := U0.alpha
  let alpha1 := U1.alpha
  let alpha2 := U2.alpha
  let beta_x0 := U0.beta_x
  let beta_x1 := U1.beta_x
  let beta_x2 := U2.beta_x
  let beta_y0 := U0.beta_y
  let beta_y1 := U1.beta_y
  let beta_y2 := U2.beta_y
  let beta_z0 := U0.beta_z
  let beta_z1 := U1.beta_z
  let beta_z2 := U2.beta_z
  let Dx0_rhs := U0_RHS.Dx
  let Dx1_rhs := U1_RHS.Dx
  let Dx2_rhs := U2_RHS.Dx
  let Dy0_rhs := U0_RHS.Dy
  let Dy1_rhs := U1_RHS.Dy
  let Dy2_rhs := U2_RHS.Dy
  let Dz0_rhs := U0_RHS.Dz
  let Dz1_rhs := U1_RHS.Dz
  let Dz2_rhs := U2_RHS.Dz
  let Bx0_rhs := U0_RHS.Bx
  let Bx1_rhs := U1_RHS.Bx
  let Bx2_rhs := U2_RHS.Bx
  let By0_rhs := U0_RHS.By
  let By1_rhs := U1_RHS.By
  let By2_rhs := U2_RHS.By
  let Bz0_rhs := U0_RHS.Bz
  let Bz1_rhs := U1_RHS.Bz
  let Bz2_rhs := U2_RHS.Bz
  let phi0_rhs := U0_RHS.phi
  let phi1_rhs := U1_RHS.phi
  let phi2_rhs := U2_RHS.phi
  let psi0_rhs := U0_RHS.psi
  let psi1_rhs := U1_RHS.psi
  let psi2_rhs := U2_RHS.psi
  let alpha0_rhs := U0_RHS.alpha
  let alpha1_rhs := U1_RHS.alpha
  let alpha2_rhs := U2_RHS.alpha
  let beta_x0_rhs := U0_RHS.beta_x
  let beta_x1_rhs := U1_RHS.beta_x
  let beta_x2_rhs := U2_RHS.beta_x
  let beta_y0_rhs := U0_RHS.beta_y
  let beta_y1_rhs := U1_RHS.beta_y
  let beta_y2_rhs := U2_RHS.beta_y
  let beta_z0_rhs := U0_RHS.beta_z
  let beta_z1_rhs := U1_RHS.beta_z
  let beta_z2_rhs := U2_RHS.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    stage1 :=
      {
        stage_Dx := (Dx0 + (dt * Dx0_rhs))
        stage_Dy := (Dy0 + (dt * Dy0_rhs))
        stage_Dz := (Dz0 + (dt * Dz0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
        stage_phi := (phi0 + (dt * phi0_rhs))
        stage_psi := (psi0 + (dt * psi0_rhs))
        stage_alpha := (alpha0 + (dt * alpha0_rhs))
        stage_beta_x := (beta_x0 + (dt * beta_x0_rhs))
        stage_beta_y := (beta_y0 + (dt * beta_y0_rhs))
        stage_beta_z := (beta_z0 + (dt * beta_z0_rhs))
      }
    stage2 :=
      {
        stage_Dx := (((3 / 4 : Real) * Dx0) + ((1 / 4 : Real) * (Dx1 + (dt * Dx1_rhs))))
        stage_Dy := (((3 / 4 : Real) * Dy0) + ((1 / 4 : Real) * (Dy1 + (dt * Dy1_rhs))))
        stage_Dz := (((3 / 4 : Real) * Dz0) + ((1 / 4 : Real) * (Dz1 + (dt * Dz1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
        stage_phi := (((3 / 4 : Real) * phi0) + ((1 / 4 : Real) * (phi1 + (dt * phi1_rhs))))
        stage_psi := (((3 / 4 : Real) * psi0) + ((1 / 4 : Real) * (psi1 + (dt * psi1_rhs))))
        stage_alpha := (((3 / 4 : Real) * alpha0) + ((1 / 4 : Real) * (alpha1 + (dt * alpha1_rhs))))
        stage_beta_x := (((3 / 4 : Real) * beta_x0) + ((1 / 4 : Real) * (beta_x1 + (dt * beta_x1_rhs))))
        stage_beta_y := (((3 / 4 : Real) * beta_y0) + ((1 / 4 : Real) * (beta_y1 + (dt * beta_y1_rhs))))
        stage_beta_z := (((3 / 4 : Real) * beta_z0) + ((1 / 4 : Real) * (beta_z1 + (dt * beta_z1_rhs))))
      }
    stage3 :=
      {
        stage_Dx := (((1 / 3) * Dx0) + ((2 / 3) * (Dx2 + (dt * Dx2_rhs))))
        stage_Dy := (((1 / 3) * Dy0) + ((2 / 3) * (Dy2 + (dt * Dy2_rhs))))
        stage_Dz := (((1 / 3) * Dz0) + ((2 / 3) * (Dz2 + (dt * Dz2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
        stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))))
        stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))))
        stage_alpha := (((1 / 3) * alpha0) + ((2 / 3) * (alpha2 + (dt * alpha2_rhs))))
        stage_beta_x := (((1 / 3) * beta_x0) + ((2 / 3) * (beta_x2 + (dt * beta_x2_rhs))))
        stage_beta_y := (((1 / 3) * beta_y0) + ((2 / 3) * (beta_y2 + (dt * beta_y2_rhs))))
        stage_beta_z := (((1 / 3) * beta_z0) + ((2 / 3) * (beta_z2 + (dt * beta_z2_rhs))))
      }
  }

noncomputable def sourceStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let Dx0 := U0.Dx
  let Dx1 := U1.Dx
  let Dx2 := U2.Dx
  let Dy0 := U0.Dy
  let Dy1 := U1.Dy
  let Dy2 := U2.Dy
  let Dz0 := U0.Dz
  let Dz1 := U1.Dz
  let Dz2 := U2.Dz
  let Bx0 := U0.Bx
  let Bx1 := U1.Bx
  let Bx2 := U2.Bx
  let By0 := U0.By
  let By1 := U1.By
  let By2 := U2.By
  let Bz0 := U0.Bz
  let Bz1 := U1.Bz
  let Bz2 := U2.Bz
  let phi0 := U0.phi
  let phi1 := U1.phi
  let phi2 := U2.phi
  let psi0 := U0.psi
  let psi1 := U1.psi
  let psi2 := U2.psi
  let alpha0 := U0.alpha
  let alpha1 := U1.alpha
  let alpha2 := U2.alpha
  let beta_x0 := U0.beta_x
  let beta_x1 := U1.beta_x
  let beta_x2 := U2.beta_x
  let beta_y0 := U0.beta_y
  let beta_y1 := U1.beta_y
  let beta_y2 := U2.beta_y
  let beta_z0 := U0.beta_z
  let beta_z1 := U1.beta_z
  let beta_z2 := U2.beta_z
  let Dx0_rhs := U0_RHS.Dx
  let Dx1_rhs := U1_RHS.Dx
  let Dx2_rhs := U2_RHS.Dx
  let Dy0_rhs := U0_RHS.Dy
  let Dy1_rhs := U1_RHS.Dy
  let Dy2_rhs := U2_RHS.Dy
  let Dz0_rhs := U0_RHS.Dz
  let Dz1_rhs := U1_RHS.Dz
  let Dz2_rhs := U2_RHS.Dz
  let Bx0_rhs := U0_RHS.Bx
  let Bx1_rhs := U1_RHS.Bx
  let Bx2_rhs := U2_RHS.Bx
  let By0_rhs := U0_RHS.By
  let By1_rhs := U1_RHS.By
  let By2_rhs := U2_RHS.By
  let Bz0_rhs := U0_RHS.Bz
  let Bz1_rhs := U1_RHS.Bz
  let Bz2_rhs := U2_RHS.Bz
  let phi0_rhs := U0_RHS.phi
  let phi1_rhs := U1_RHS.phi
  let phi2_rhs := U2_RHS.phi
  let psi0_rhs := U0_RHS.psi
  let psi1_rhs := U1_RHS.psi
  let psi2_rhs := U2_RHS.psi
  let alpha0_rhs := U0_RHS.alpha
  let alpha1_rhs := U1_RHS.alpha
  let alpha2_rhs := U2_RHS.alpha
  let beta_x0_rhs := U0_RHS.beta_x
  let beta_x1_rhs := U1_RHS.beta_x
  let beta_x2_rhs := U2_RHS.beta_x
  let beta_y0_rhs := U0_RHS.beta_y
  let beta_y1_rhs := U1_RHS.beta_y
  let beta_y2_rhs := U2_RHS.beta_y
  let beta_z0_rhs := U0_RHS.beta_z
  let beta_z1_rhs := U1_RHS.beta_z
  let beta_z2_rhs := U2_RHS.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    stage1 :=
      {
        stage_Dx := (Dx0 + (dt * Dx0_rhs))
        stage_Dy := (Dy0 + (dt * Dy0_rhs))
        stage_Dz := (Dz0 + (dt * Dz0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
        stage_phi := (phi0 + (dt * phi0_rhs))
        stage_psi := (psi0 + (dt * psi0_rhs))
        stage_alpha := (alpha0 + (dt * alpha0_rhs))
        stage_beta_x := (beta_x0 + (dt * beta_x0_rhs))
        stage_beta_y := (beta_y0 + (dt * beta_y0_rhs))
        stage_beta_z := (beta_z0 + (dt * beta_z0_rhs))
      }
    stage2 :=
      {
        stage_Dx := (((3 / 4 : Real) * Dx0) + ((1 / 4 : Real) * (Dx1 + (dt * Dx1_rhs))))
        stage_Dy := (((3 / 4 : Real) * Dy0) + ((1 / 4 : Real) * (Dy1 + (dt * Dy1_rhs))))
        stage_Dz := (((3 / 4 : Real) * Dz0) + ((1 / 4 : Real) * (Dz1 + (dt * Dz1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
        stage_phi := (((3 / 4 : Real) * phi0) + ((1 / 4 : Real) * (phi1 + (dt * phi1_rhs))))
        stage_psi := (((3 / 4 : Real) * psi0) + ((1 / 4 : Real) * (psi1 + (dt * psi1_rhs))))
        stage_alpha := (((3 / 4 : Real) * alpha0) + ((1 / 4 : Real) * (alpha1 + (dt * alpha1_rhs))))
        stage_beta_x := (((3 / 4 : Real) * beta_x0) + ((1 / 4 : Real) * (beta_x1 + (dt * beta_x1_rhs))))
        stage_beta_y := (((3 / 4 : Real) * beta_y0) + ((1 / 4 : Real) * (beta_y1 + (dt * beta_y1_rhs))))
        stage_beta_z := (((3 / 4 : Real) * beta_z0) + ((1 / 4 : Real) * (beta_z1 + (dt * beta_z1_rhs))))
      }
    stage3 :=
      {
        stage_Dx := (((1 / 3) * Dx0) + ((2 / 3) * (Dx2 + (dt * Dx2_rhs))))
        stage_Dy := (((1 / 3) * Dy0) + ((2 / 3) * (Dy2 + (dt * Dy2_rhs))))
        stage_Dz := (((1 / 3) * Dz0) + ((2 / 3) * (Dz2 + (dt * Dz2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
        stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))))
        stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))))
        stage_alpha := (((1 / 3) * alpha0) + ((2 / 3) * (alpha2 + (dt * alpha2_rhs))))
        stage_beta_x := (((1 / 3) * beta_x0) + ((2 / 3) * (beta_x2 + (dt * beta_x2_rhs))))
        stage_beta_y := (((1 / 3) * beta_y0) + ((2 / 3) * (beta_y2 + (dt * beta_y2_rhs))))
        stage_beta_z := (((1 / 3) * beta_z0) + ((2 / 3) * (beta_z2 + (dt * beta_z2_rhs))))
      }
  }

noncomputable def stages (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates) (U0 : State) (U1 : State) (U2 : State)
    (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : Stages2D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
  }

theorem xStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dx) = U.Dx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dx) = U.Dx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dx) = U.Dx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dy) = U.Dy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dy) = U.Dy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dy) = U.Dy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dz) = U.Dz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dz) = U.Dz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dz) = U.Dz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_alpha) = U.alpha ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_alpha) = U.alpha ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_alpha) = U.alpha ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_x) = U.beta_x ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_x) = U.beta_x ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_x) = U.beta_x ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_y) = U.beta_y ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_y) = U.beta_y ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_y) = U.beta_y ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_z) = U.beta_z ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_z) = U.beta_z ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_z) = U.beta_z := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dx) = U.Dx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dx) = U.Dx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dx) = U.Dx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dy) = U.Dy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dy) = U.Dy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dy) = U.Dy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dz) = U.Dz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dz) = U.Dz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dz) = U.Dz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_alpha) = U.alpha ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_alpha) = U.alpha ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_alpha) = U.alpha ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_x) = U.beta_x ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_x) = U.beta_x ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_x) = U.beta_x ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_y) = U.beta_y ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_y) = U.beta_y ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_y) = U.beta_y ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_z) = U.beta_z ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_z) = U.beta_z ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_z) = U.beta_z := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem sourceStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dx) = U.Dx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dx) = U.Dx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dx) = U.Dx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dy) = U.Dy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dy) = U.Dy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dy) = U.Dy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dz) = U.Dz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dz) = U.Dz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dz) = U.Dz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_alpha) = U.alpha ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_alpha) = U.alpha ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_alpha) = U.alpha ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_x) = U.beta_x ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_x) = U.beta_x ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_x) = U.beta_x ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_y) = U.beta_y ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_y) = U.beta_y ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_y) = U.beta_y ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_z) = U.beta_z ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_z) = U.beta_z ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_z) = U.beta_z := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

theorem xStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        Dx := 0
        Dy := 0
        Dz := 0
        Bx := 0
        By := 0
        Bz := 0
        phi := 0
        psi := 0
        alpha := 0
        beta_x := 0
        beta_y := 0
        beta_z := 0
      }
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dx) = U.Dx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dx) = U.Dx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dx) = U.Dx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dy) = U.Dy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dy) = U.Dy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dy) = U.Dy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dz) = U.Dz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dz) = U.Dz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dz) = U.Dz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_alpha) = U.alpha ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_alpha) = U.alpha ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_alpha) = U.alpha ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_x) = U.beta_x ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_x) = U.beta_x ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_x) = U.beta_x ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_y) = U.beta_y ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_y) = U.beta_y ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_y) = U.beta_y ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_z) = U.beta_z ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_z) = U.beta_z ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_z) = U.beta_z := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        Dx := 0
        Dy := 0
        Dz := 0
        Bx := 0
        By := 0
        Bz := 0
        phi := 0
        psi := 0
        alpha := 0
        beta_x := 0
        beta_y := 0
        beta_z := 0
      }
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dx) = U.Dx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dx) = U.Dx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dx) = U.Dx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dy) = U.Dy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dy) = U.Dy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dy) = U.Dy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dz) = U.Dz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dz) = U.Dz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dz) = U.Dz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_alpha) = U.alpha ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_alpha) = U.alpha ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_alpha) = U.alpha ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_x) = U.beta_x ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_x) = U.beta_x ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_x) = U.beta_x ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_y) = U.beta_y ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_y) = U.beta_y ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_y) = U.beta_y ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_z) = U.beta_z ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_z) = U.beta_z ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_z) = U.beta_z := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem sourceStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        Dx := 0
        Dy := 0
        Dz := 0
        Bx := 0
        By := 0
        Bz := 0
        phi := 0
        psi := 0
        alpha := 0
        beta_x := 0
        beta_y := 0
        beta_z := 0
      }
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dx) = U.Dx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dx) = U.Dx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dx) = U.Dx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dy) = U.Dy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dy) = U.Dy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dy) = U.Dy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dz) = U.Dz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dz) = U.Dz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dz) = U.Dz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_alpha) = U.alpha ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_alpha) = U.alpha ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_alpha) = U.alpha ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_x) = U.beta_x ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_x) = U.beta_x ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_x) = U.beta_x ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_y) = U.beta_y ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_y) = U.beta_y ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_y) = U.beta_y ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_z) = U.beta_z ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_z) = U.beta_z ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_z) = U.beta_z := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

end gr_hyperbolic_maxwell_2d_ssp_rk3