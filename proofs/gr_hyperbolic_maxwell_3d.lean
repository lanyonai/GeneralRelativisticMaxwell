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

namespace gr_hyperbolic_maxwell_3d

structure Coordinates where
  x : Real
  y : Real
  z : Real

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

structure Fluxes3D where
  xFlux : Flux
  yFlux : Flux
  zFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let expr3 := ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx)))
  let expr4 := (expr1 * expr3)
  let expr5 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)))
  let expr6 := (expr1 * expr5)
  let expr7 := (gamma * psi)
  let expr8 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)))
  let expr9 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)))
  let expr10 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By)))
  let expr11 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)))
  let expr12 := (expr1 * expr11)
  {
    flux_Dx := expr2
    flux_Dy := expr4
    flux_Dz := (-(expr6))
    flux_Bx := expr7
    flux_By := (-(expr8))
    flux_Bz := expr9
    flux_phi := (chi * expr10)
    flux_psi := (expr1 * (gamma * expr11))
    flux_alpha := 0
    flux_beta_x := 0
    flux_beta_y := 0
    flux_beta_z := 0
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let expr3 := ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx)))
  let expr4 := (expr1 * expr3)
  let expr5 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)))
  let expr6 := (expr1 * expr5)
  let expr7 := (gamma * psi)
  let expr8 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)))
  let expr9 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)))
  let expr10 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By)))
  let expr11 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)))
  let expr12 := (expr1 * expr11)
  {
    flux_Dx := (-(expr4))
    flux_Dy := expr2
    flux_Dz := expr12
    flux_Bx := expr8
    flux_By := expr7
    flux_Bz := (-(expr10))
    flux_phi := (chi * expr9)
    flux_psi := (expr1 * (gamma * expr5))
    flux_alpha := 0
    flux_beta_x := 0
    flux_beta_y := 0
    flux_beta_z := 0
  }

noncomputable def zFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let expr3 := ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx)))
  let expr4 := (expr1 * expr3)
  let expr5 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)))
  let expr6 := (expr1 * expr5)
  let expr7 := (gamma * psi)
  let expr8 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)))
  let expr9 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)))
  let expr10 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By)))
  let expr11 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)))
  let expr12 := (expr1 * expr11)
  {
    flux_Dx := expr6
    flux_Dy := (-(expr12))
    flux_Dz := expr2
    flux_Bx := (-(expr9))
    flux_By := expr10
    flux_Bz := expr7
    flux_phi := (chi * expr8)
    flux_psi := (expr1 * (gamma * expr3))
    flux_alpha := 0
    flux_beta_x := 0
    flux_beta_y := 0
    flux_beta_z := 0
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes3D :=
  {
    xFlux := xFluxExprs C P U
    yFlux := yFluxExprs C P U
    zFlux := zFluxExprs C P U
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

structure WaveSpeedEstimate3D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed
  zWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let expr11 := (expr1 - beta_z)
  let expr12 := (expr11 * gamma)
  let expr13 := (expr11 * chi)
  let expr14 := (expr5 - beta_z)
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
  let z := C.z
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
  let expr11 := (expr1 - beta_z)
  let expr12 := (expr11 * gamma)
  let expr13 := (expr11 * chi)
  let expr14 := (expr5 - beta_z)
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

noncomputable def zWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let expr11 := (expr1 - beta_z)
  let expr12 := (expr11 * gamma)
  let expr13 := (expr11 * chi)
  let expr14 := (expr5 - beta_z)
  {
    mu1 := (-(expr12))
    mu2 := expr12
    mu3 := (-(expr13))
    mu4 := expr13
    mu5 := expr14
    mu6 := expr14
    mu7 := expr11
    mu8 := expr11
    mu9 := 0
    mu10 := 0
    mu11 := 0
    mu12 := 0
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate3D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
    yWaveSpeed := yWaveSpeedExprs C P U
    zWaveSpeed := zWaveSpeedExprs C P U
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

structure FluxJacobians3D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian
  zFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let z := C.z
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

noncomputable def zFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let expr2 := (-1 * beta_z)
  let expr3 := (expr1 * alpha)
  let expr4 := (-1 * Dx)
  let expr5 := (-(0))
  let expr6 := (-1 * expr2)
  let expr7 := (-1 * beta_y)
  let expr8 := (-1 * Dy)
  let expr9 := (-1 * beta_x)
  let expr10 := (-1 * Bx)
  {
    flux_Dx :=
      {
        d_Dx := (expr1 * expr2)
        d_Dy := 0
        d_Dz := (expr1 * beta_x)
        d_Bx := 0
        d_By := expr3
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := (expr1 * By)
        d_beta_x := (expr1 * Dz)
        d_beta_y := 0
        d_beta_z := (expr1 * expr4)
      }
    flux_Dy :=
      {
        d_Dx := expr5
        d_Dy := (-((expr1 * expr6)))
        d_Dz := (-((expr1 * expr7)))
        d_Bx := (-(expr3))
        d_By := expr5
        d_Bz := expr5
        d_phi := expr5
        d_psi := expr5
        d_alpha := (-((expr1 * Bx)))
        d_beta_x := expr5
        d_beta_y := (-((expr1 * (-1 * Dz))))
        d_beta_z := (-((expr1 * (-1 * expr8))))
      }
    flux_Dz :=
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
    flux_Bx :=
      {
        d_Dx := expr5
        d_Dy := (-(alpha))
        d_Dz := expr5
        d_Bx := (-(expr6))
        d_By := expr5
        d_Bz := (-(expr9))
        d_phi := expr5
        d_psi := expr5
        d_alpha := (-(Dy))
        d_beta_x := (-((-1 * Bz)))
        d_beta_y := expr5
        d_beta_z := (-((-1 * expr10)))
      }
    flux_By :=
      {
        d_Dx := alpha
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := expr2
        d_Bz := beta_y
        d_phi := 0
        d_psi := 0
        d_alpha := Dx
        d_beta_x := 0
        d_beta_y := Bz
        d_beta_z := (-1 * By)
      }
    flux_Bz :=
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
    flux_phi :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := (chi * alpha)
        d_Bx := (chi * expr7)
        d_By := (chi * beta_x)
        d_Bz := 0
        d_phi := 0
        d_psi := 0
        d_alpha := (chi * Dz)
        d_beta_x := (chi * By)
        d_beta_y := (chi * expr10)
        d_beta_z := 0
      }
    flux_psi :=
      {
        d_Dx := (expr1 * (gamma * (-1 * expr7)))
        d_Dy := (expr1 * (gamma * expr9))
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := (expr1 * (gamma * alpha))
        d_phi := 0
        d_psi := 0
        d_alpha := (expr1 * (gamma * Bz))
        d_beta_x := (expr1 * (gamma * expr8))
        d_beta_y := (expr1 * (gamma * (-1 * expr4)))
        d_beta_z := 0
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

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians3D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
    yFluxJacobian := yFluxJacobianExprs C P U
    zFluxJacobian := zFluxJacobianExprs C P U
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

structure FluxJacobianEigendecomposition3D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen
  zFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let expr11 := (expr1 - beta_z)
  let expr12 := (expr11 * gamma)
  let expr13 := (expr11 * chi)
  let expr14 := (expr5 - beta_z)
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
  let z := C.z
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
  let expr11 := (expr1 - beta_z)
  let expr12 := (expr11 * gamma)
  let expr13 := (expr11 * chi)
  let expr14 := (expr5 - beta_z)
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

noncomputable def zFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let expr11 := (expr1 - beta_z)
  let expr12 := (expr11 * gamma)
  let expr13 := (expr11 * chi)
  let expr14 := (expr5 - beta_z)
  {
    lambda1 := (-(expr12))
    lambda2 := expr12
    lambda3 := (-(expr13))
    lambda4 := expr13
    lambda5 := expr14
    lambda6 := expr14
    lambda7 := expr11
    lambda8 := expr11
    lambda9 := 0
    lambda10 := 0
    lambda11 := 0
    lambda12 := 0
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition3D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
    yFluxJacobianEigen := yFluxJacobianEigenExprs C P U
    zFluxJacobianEigen := zFluxJacobianEigenExprs C P U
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

theorem zHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (zFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (zFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (zFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (zFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (zFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (zFluxJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (zFluxJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (zFluxJacobianEigenExprs C P U).lambda8) ∧
    (∃ r9 : Real, r9 = (zFluxJacobianEigenExprs C P U).lambda9) ∧
    (∃ r10 : Real, r10 = (zFluxJacobianEigenExprs C P U).lambda10) ∧
    (∃ r11 : Real, r11 = (zFluxJacobianEigenExprs C P U).lambda11) ∧
    (∃ r12 : Real, r12 = (zFluxJacobianEigenExprs C P U).lambda12) := by
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda6, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda7, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda8, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda9, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda10, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda11, rfl⟩
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda12, rfl⟩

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

theorem zWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (zWaveSpeedExprs C P U).mu1) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (zWaveSpeedExprs C P U).mu2) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (zWaveSpeedExprs C P U).mu3) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (zWaveSpeedExprs C P U).mu4) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (zWaveSpeedExprs C P U).mu5) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (zWaveSpeedExprs C P U).mu6) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (zWaveSpeedExprs C P U).mu7) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (zWaveSpeedExprs C P U).mu8) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda8)) ∧
    ((abs (zWaveSpeedExprs C P U).mu9) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda9)) ∧
    ((abs (zWaveSpeedExprs C P U).mu10) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda10)) ∧
    ((abs (zWaveSpeedExprs C P U).mu11) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda11)) ∧
    ((abs (zWaveSpeedExprs C P U).mu12) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda12)) := by
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs] <;> ring_nf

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
  Dx_z : Real
  Dy_z : Real
  Dz_z : Real
  Bx_z : Real
  By_z : Real
  Bz_z : Real
  phi_z : Real
  psi_z : Real
  alpha_z : Real
  beta_x_z : Real
  beta_y_z : Real
  beta_z_z : Real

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

structure DiffusiveFluxes3D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux
  zDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let Dx_z := DU.Dx_z
  let Dy_z := DU.Dy_z
  let Dz_z := DU.Dz_z
  let Bx_z := DU.Bx_z
  let By_z := DU.By_z
  let Bz_z := DU.Bz_z
  let phi_z := DU.phi_z
  let psi_z := DU.psi_z
  let alpha_z := DU.alpha_z
  let beta_x_z := DU.beta_x_z
  let beta_y_z := DU.beta_y_z
  let beta_z_z := DU.beta_z_z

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
  let z := C.z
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
  let Dx_z := DU.Dx_z
  let Dy_z := DU.Dy_z
  let Dz_z := DU.Dz_z
  let Bx_z := DU.Bx_z
  let By_z := DU.By_z
  let Bz_z := DU.Bz_z
  let phi_z := DU.phi_z
  let psi_z := DU.psi_z
  let alpha_z := DU.alpha_z
  let beta_x_z := DU.beta_x_z
  let beta_y_z := DU.beta_y_z
  let beta_z_z := DU.beta_z_z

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

noncomputable def zDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let Dx_z := DU.Dx_z
  let Dy_z := DU.Dy_z
  let Dz_z := DU.Dz_z
  let Bx_z := DU.Bx_z
  let By_z := DU.By_z
  let Bz_z := DU.Bz_z
  let phi_z := DU.phi_z
  let psi_z := DU.psi_z
  let alpha_z := DU.alpha_z
  let beta_x_z := DU.beta_x_z
  let beta_y_z := DU.beta_y_z
  let beta_z_z := DU.beta_z_z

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

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes3D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
    yDiffusiveFlux := yDiffusiveFluxExprs C P U DU
    zDiffusiveFlux := zDiffusiveFluxExprs C P U DU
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
        Dx_z := 0
        Dy_z := 0
        Dz_z := 0
        Bx_z := 0
        By_z := 0
        Bz_z := 0
        phi_z := 0
        psi_z := 0
        alpha_z := 0
        beta_x_z := 0
        beta_y_z := 0
        beta_z_z := 0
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
        Dx_z := 0
        Dy_z := 0
        Dz_z := 0
        Bx_z := 0
        By_z := 0
        Bz_z := 0
        phi_z := 0
        psi_z := 0
        alpha_z := 0
        beta_x_z := 0
        beta_y_z := 0
        beta_z_z := 0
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

theorem zDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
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
        Dx_z := 0
        Dy_z := 0
        Dz_z := 0
        Bx_z := 0
        By_z := 0
        Bz_z := 0
        phi_z := 0
        psi_z := 0
        alpha_z := 0
        beta_x_z := 0
        beta_y_z := 0
        beta_z_z := 0
      }
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Dx) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Dy) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Dz) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_phi) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_psi) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_alpha) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_beta_x) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_beta_y) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_beta_z) = 0 := by
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [zDiffusiveFluxExprs] <;> ring_nf
  . simp only [zDiffusiveFluxExprs] <;> ring_nf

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
  let z := C.z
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
  let z := C.z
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
  let z := C.z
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
  let z := C.z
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

end gr_hyperbolic_maxwell_3d

namespace gr_hyperbolic_maxwell_3d_hll

open gr_hyperbolic_maxwell_3d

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

structure Waves3D where
  xWaveFamily : WaveFamily
  yWaveFamily : WaveFamily
  zWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  let expr16 := ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R)))
  let expr17 := (expr10 * expr16)
  let expr18 := ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))
  let expr19 := (expr10 * expr18)
  let expr20 := ((((1 / 2 : Real) * (expr9 * expr14)) - (expr17 - expr19)) / expr12)
  let expr21 := (Dz_R - Dz_L)
  let expr22 := ((1 / 2 : Real) * expr21)
  let expr23 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R)))
  let expr24 := (expr10 * expr23)
  let expr25 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))
  let expr26 := (expr10 * expr25)
  let expr27 := ((((1 / 2 : Real) * (expr9 * expr21)) - ((-(expr24)) - (-(expr26)))) / expr12)
  let expr28 := (Bx_R - Bx_L)
  let expr29 := ((1 / 2 : Real) * expr28)
  let expr30 := ((gamma * psi_R) - (gamma * psi_L))
  let expr31 := ((((1 / 2 : Real) * (expr9 * expr28)) - expr30) / expr12)
  let expr32 := (By_R - By_L)
  let expr33 := ((1 / 2 : Real) * expr32)
  let expr34 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)))
  let expr35 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))
  let expr36 := ((((1 / 2 : Real) * (expr9 * expr32)) - ((-(expr34)) - (-(expr35)))) / expr12)
  let expr37 := (Bz_R - Bz_L)
  let expr38 := ((1 / 2 : Real) * expr37)
  let expr39 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R)))
  let expr40 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)))
  let expr41 := ((((1 / 2 : Real) * (expr9 * expr37)) - (expr39 - expr40)) / expr12)
  let expr42 := (phi_R - phi_L)
  let expr43 := ((1 / 2 : Real) * expr42)
  let expr44 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R)))
  let expr45 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))
  let expr46 := ((((1 / 2 : Real) * (expr9 * expr42)) - ((chi * expr44) - (chi * expr45))) / expr12)
  let expr47 := (psi_R - psi_L)
  let expr48 := ((1 / 2 : Real) * expr47)
  let expr49 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R)))
  let expr50 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))
  let expr51 := ((((1 / 2 : Real) * (expr9 * expr47)) - ((expr10 * (gamma * expr49)) - (expr10 * (gamma * expr50)))) /
    expr12)
  let expr52 := (alpha_R - alpha_L)
  let expr53 := ((1 / 2 : Real) * expr52)
  let expr54 := (0 - 0)
  let expr55 := ((((1 / 2 : Real) * (expr9 * expr52)) - expr54) / expr12)
  let expr56 := (beta_x_R - beta_x_L)
  let expr57 := ((1 / 2 : Real) * expr56)
  let expr58 := ((((1 / 2 : Real) * (expr9 * expr56)) - expr54) / expr12)
  let expr59 := (beta_y_R - beta_y_L)
  let expr60 := ((1 / 2 : Real) * expr59)
  let expr61 := ((((1 / 2 : Real) * (expr9 * expr59)) - expr54) / expr12)
  let expr62 := (beta_z_R - beta_z_L)
  let expr63 := ((1 / 2 : Real) * expr62)
  let expr64 := ((((1 / 2 : Real) * (expr9 * expr62)) - expr54) / expr12)
  let expr65 := (min (expr4 - beta_y_L) (expr6 - beta_y_R))
  let expr66 := (max (expr3 - beta_y_L) (expr5 - beta_y_R))
  let expr67 := (expr65 + expr66)
  let expr68 := (expr66 - expr65)
  let expr69 := ((((1 / 2 : Real) * (expr67 * expr1)) - ((-(expr17)) - (-(expr19)))) / expr68)
  let expr70 := ((((1 / 2 : Real) * (expr67 * expr14)) - expr11) / expr68)
  let expr71 := (expr10 * expr49)
  let expr72 := (expr10 * expr50)
  let expr73 := ((((1 / 2 : Real) * (expr67 * expr21)) - (expr71 - expr72)) / expr68)
  let expr74 := ((((1 / 2 : Real) * (expr67 * expr28)) - (expr34 - expr35)) / expr68)
  let expr75 := ((((1 / 2 : Real) * (expr67 * expr32)) - expr30) / expr68)
  let expr76 := ((((1 / 2 : Real) * (expr67 * expr37)) - ((-(expr44)) - (-(expr45)))) / expr68)
  let expr77 := ((((1 / 2 : Real) * (expr67 * expr42)) - ((chi * expr39) - (chi * expr40))) / expr68)
  let expr78 := ((((1 / 2 : Real) * (expr67 * expr47)) - ((expr10 * (gamma * expr23)) - (expr10 * (gamma * expr25)))) /
    expr68)
  let expr79 := ((((1 / 2 : Real) * (expr67 * expr52)) - expr54) / expr68)
  let expr80 := ((((1 / 2 : Real) * (expr67 * expr56)) - expr54) / expr68)
  let expr81 := ((((1 / 2 : Real) * (expr67 * expr59)) - expr54) / expr68)
  let expr82 := ((((1 / 2 : Real) * (expr67 * expr62)) - expr54) / expr68)
  let expr83 := (min (expr4 - beta_z_L) (expr6 - beta_z_R))
  let expr84 := (max (expr3 - beta_z_L) (expr5 - beta_z_R))
  let expr85 := (expr83 + expr84)
  let expr86 := (expr84 - expr83)
  let expr87 := ((((1 / 2 : Real) * (expr85 * expr1)) - (expr24 - expr26)) / expr86)
  let expr88 := ((((1 / 2 : Real) * (expr85 * expr14)) - ((-(expr71)) - (-(expr72)))) / expr86)
  let expr89 := ((((1 / 2 : Real) * (expr85 * expr21)) - expr11) / expr86)
  let expr90 := ((((1 / 2 : Real) * (expr85 * expr28)) - ((-(expr39)) - (-(expr40)))) / expr86)
  let expr91 := ((((1 / 2 : Real) * (expr85 * expr32)) - (expr44 - expr45)) / expr86)
  let expr92 := ((((1 / 2 : Real) * (expr85 * expr37)) - expr30) / expr86)
  let expr93 := ((((1 / 2 : Real) * (expr85 * expr42)) - ((chi * expr34) - (chi * expr35))) / expr86)
  let expr94 := ((((1 / 2 : Real) * (expr85 * expr47)) - ((expr10 * (gamma * expr16)) - (expr10 * (gamma * expr18)))) /
    expr86)
  let expr95 := ((((1 / 2 : Real) * (expr85 * expr52)) - expr54) / expr86)
  let expr96 := ((((1 / 2 : Real) * (expr85 * expr56)) - expr54) / expr86)
  let expr97 := ((((1 / 2 : Real) * (expr85 * expr59)) - expr54) / expr86)
  let expr98 := ((((1 / 2 : Real) * (expr85 * expr62)) - expr54) / expr86)
  {
    wave1 :=
      {
        wave_Dx := (expr2 + expr13)
        wave_Dy := (expr15 + expr20)
        wave_Dz := (expr22 + expr27)
        wave_Bx := (expr29 + expr31)
        wave_By := (expr33 + expr36)
        wave_Bz := (expr38 + expr41)
        wave_phi := (expr43 + expr46)
        wave_psi := (expr48 + expr51)
        wave_alpha := (expr53 + expr55)
        wave_beta_x := (expr57 + expr58)
        wave_beta_y := (expr60 + expr61)
        wave_beta_z := (expr63 + expr64)
      }
    wave2 :=
      {
        wave_Dx := (expr2 - expr13)
        wave_Dy := (expr15 - expr20)
        wave_Dz := (expr22 - expr27)
        wave_Bx := (expr29 - expr31)
        wave_By := (expr33 - expr36)
        wave_Bz := (expr38 - expr41)
        wave_phi := (expr43 - expr46)
        wave_psi := (expr48 - expr51)
        wave_alpha := (expr53 - expr55)
        wave_beta_x := (expr57 - expr58)
        wave_beta_y := (expr60 - expr61)
        wave_beta_z := (expr63 - expr64)
      }
  }

noncomputable def yWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  let expr16 := ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R)))
  let expr17 := (expr10 * expr16)
  let expr18 := ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))
  let expr19 := (expr10 * expr18)
  let expr20 := ((((1 / 2 : Real) * (expr9 * expr14)) - (expr17 - expr19)) / expr12)
  let expr21 := (Dz_R - Dz_L)
  let expr22 := ((1 / 2 : Real) * expr21)
  let expr23 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R)))
  let expr24 := (expr10 * expr23)
  let expr25 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))
  let expr26 := (expr10 * expr25)
  let expr27 := ((((1 / 2 : Real) * (expr9 * expr21)) - ((-(expr24)) - (-(expr26)))) / expr12)
  let expr28 := (Bx_R - Bx_L)
  let expr29 := ((1 / 2 : Real) * expr28)
  let expr30 := ((gamma * psi_R) - (gamma * psi_L))
  let expr31 := ((((1 / 2 : Real) * (expr9 * expr28)) - expr30) / expr12)
  let expr32 := (By_R - By_L)
  let expr33 := ((1 / 2 : Real) * expr32)
  let expr34 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)))
  let expr35 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))
  let expr36 := ((((1 / 2 : Real) * (expr9 * expr32)) - ((-(expr34)) - (-(expr35)))) / expr12)
  let expr37 := (Bz_R - Bz_L)
  let expr38 := ((1 / 2 : Real) * expr37)
  let expr39 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R)))
  let expr40 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)))
  let expr41 := ((((1 / 2 : Real) * (expr9 * expr37)) - (expr39 - expr40)) / expr12)
  let expr42 := (phi_R - phi_L)
  let expr43 := ((1 / 2 : Real) * expr42)
  let expr44 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R)))
  let expr45 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))
  let expr46 := ((((1 / 2 : Real) * (expr9 * expr42)) - ((chi * expr44) - (chi * expr45))) / expr12)
  let expr47 := (psi_R - psi_L)
  let expr48 := ((1 / 2 : Real) * expr47)
  let expr49 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R)))
  let expr50 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))
  let expr51 := ((((1 / 2 : Real) * (expr9 * expr47)) - ((expr10 * (gamma * expr49)) - (expr10 * (gamma * expr50)))) /
    expr12)
  let expr52 := (alpha_R - alpha_L)
  let expr53 := ((1 / 2 : Real) * expr52)
  let expr54 := (0 - 0)
  let expr55 := ((((1 / 2 : Real) * (expr9 * expr52)) - expr54) / expr12)
  let expr56 := (beta_x_R - beta_x_L)
  let expr57 := ((1 / 2 : Real) * expr56)
  let expr58 := ((((1 / 2 : Real) * (expr9 * expr56)) - expr54) / expr12)
  let expr59 := (beta_y_R - beta_y_L)
  let expr60 := ((1 / 2 : Real) * expr59)
  let expr61 := ((((1 / 2 : Real) * (expr9 * expr59)) - expr54) / expr12)
  let expr62 := (beta_z_R - beta_z_L)
  let expr63 := ((1 / 2 : Real) * expr62)
  let expr64 := ((((1 / 2 : Real) * (expr9 * expr62)) - expr54) / expr12)
  let expr65 := (min (expr4 - beta_y_L) (expr6 - beta_y_R))
  let expr66 := (max (expr3 - beta_y_L) (expr5 - beta_y_R))
  let expr67 := (expr65 + expr66)
  let expr68 := (expr66 - expr65)
  let expr69 := ((((1 / 2 : Real) * (expr67 * expr1)) - ((-(expr17)) - (-(expr19)))) / expr68)
  let expr70 := ((((1 / 2 : Real) * (expr67 * expr14)) - expr11) / expr68)
  let expr71 := (expr10 * expr49)
  let expr72 := (expr10 * expr50)
  let expr73 := ((((1 / 2 : Real) * (expr67 * expr21)) - (expr71 - expr72)) / expr68)
  let expr74 := ((((1 / 2 : Real) * (expr67 * expr28)) - (expr34 - expr35)) / expr68)
  let expr75 := ((((1 / 2 : Real) * (expr67 * expr32)) - expr30) / expr68)
  let expr76 := ((((1 / 2 : Real) * (expr67 * expr37)) - ((-(expr44)) - (-(expr45)))) / expr68)
  let expr77 := ((((1 / 2 : Real) * (expr67 * expr42)) - ((chi * expr39) - (chi * expr40))) / expr68)
  let expr78 := ((((1 / 2 : Real) * (expr67 * expr47)) - ((expr10 * (gamma * expr23)) - (expr10 * (gamma * expr25)))) /
    expr68)
  let expr79 := ((((1 / 2 : Real) * (expr67 * expr52)) - expr54) / expr68)
  let expr80 := ((((1 / 2 : Real) * (expr67 * expr56)) - expr54) / expr68)
  let expr81 := ((((1 / 2 : Real) * (expr67 * expr59)) - expr54) / expr68)
  let expr82 := ((((1 / 2 : Real) * (expr67 * expr62)) - expr54) / expr68)
  let expr83 := (min (expr4 - beta_z_L) (expr6 - beta_z_R))
  let expr84 := (max (expr3 - beta_z_L) (expr5 - beta_z_R))
  let expr85 := (expr83 + expr84)
  let expr86 := (expr84 - expr83)
  let expr87 := ((((1 / 2 : Real) * (expr85 * expr1)) - (expr24 - expr26)) / expr86)
  let expr88 := ((((1 / 2 : Real) * (expr85 * expr14)) - ((-(expr71)) - (-(expr72)))) / expr86)
  let expr89 := ((((1 / 2 : Real) * (expr85 * expr21)) - expr11) / expr86)
  let expr90 := ((((1 / 2 : Real) * (expr85 * expr28)) - ((-(expr39)) - (-(expr40)))) / expr86)
  let expr91 := ((((1 / 2 : Real) * (expr85 * expr32)) - (expr44 - expr45)) / expr86)
  let expr92 := ((((1 / 2 : Real) * (expr85 * expr37)) - expr30) / expr86)
  let expr93 := ((((1 / 2 : Real) * (expr85 * expr42)) - ((chi * expr34) - (chi * expr35))) / expr86)
  let expr94 := ((((1 / 2 : Real) * (expr85 * expr47)) - ((expr10 * (gamma * expr16)) - (expr10 * (gamma * expr18)))) /
    expr86)
  let expr95 := ((((1 / 2 : Real) * (expr85 * expr52)) - expr54) / expr86)
  let expr96 := ((((1 / 2 : Real) * (expr85 * expr56)) - expr54) / expr86)
  let expr97 := ((((1 / 2 : Real) * (expr85 * expr59)) - expr54) / expr86)
  let expr98 := ((((1 / 2 : Real) * (expr85 * expr62)) - expr54) / expr86)
  {
    wave1 :=
      {
        wave_Dx := (expr2 + expr69)
        wave_Dy := (expr15 + expr70)
        wave_Dz := (expr22 + expr73)
        wave_Bx := (expr29 + expr74)
        wave_By := (expr33 + expr75)
        wave_Bz := (expr38 + expr76)
        wave_phi := (expr43 + expr77)
        wave_psi := (expr48 + expr78)
        wave_alpha := (expr53 + expr79)
        wave_beta_x := (expr57 + expr80)
        wave_beta_y := (expr60 + expr81)
        wave_beta_z := (expr63 + expr82)
      }
    wave2 :=
      {
        wave_Dx := (expr2 - expr69)
        wave_Dy := (expr15 - expr70)
        wave_Dz := (expr22 - expr73)
        wave_Bx := (expr29 - expr74)
        wave_By := (expr33 - expr75)
        wave_Bz := (expr38 - expr76)
        wave_phi := (expr43 - expr77)
        wave_psi := (expr48 - expr78)
        wave_alpha := (expr53 - expr79)
        wave_beta_x := (expr57 - expr80)
        wave_beta_y := (expr60 - expr81)
        wave_beta_z := (expr63 - expr82)
      }
  }

noncomputable def zWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  let expr16 := ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R)))
  let expr17 := (expr10 * expr16)
  let expr18 := ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))
  let expr19 := (expr10 * expr18)
  let expr20 := ((((1 / 2 : Real) * (expr9 * expr14)) - (expr17 - expr19)) / expr12)
  let expr21 := (Dz_R - Dz_L)
  let expr22 := ((1 / 2 : Real) * expr21)
  let expr23 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R)))
  let expr24 := (expr10 * expr23)
  let expr25 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))
  let expr26 := (expr10 * expr25)
  let expr27 := ((((1 / 2 : Real) * (expr9 * expr21)) - ((-(expr24)) - (-(expr26)))) / expr12)
  let expr28 := (Bx_R - Bx_L)
  let expr29 := ((1 / 2 : Real) * expr28)
  let expr30 := ((gamma * psi_R) - (gamma * psi_L))
  let expr31 := ((((1 / 2 : Real) * (expr9 * expr28)) - expr30) / expr12)
  let expr32 := (By_R - By_L)
  let expr33 := ((1 / 2 : Real) * expr32)
  let expr34 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)))
  let expr35 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))
  let expr36 := ((((1 / 2 : Real) * (expr9 * expr32)) - ((-(expr34)) - (-(expr35)))) / expr12)
  let expr37 := (Bz_R - Bz_L)
  let expr38 := ((1 / 2 : Real) * expr37)
  let expr39 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R)))
  let expr40 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)))
  let expr41 := ((((1 / 2 : Real) * (expr9 * expr37)) - (expr39 - expr40)) / expr12)
  let expr42 := (phi_R - phi_L)
  let expr43 := ((1 / 2 : Real) * expr42)
  let expr44 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R)))
  let expr45 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))
  let expr46 := ((((1 / 2 : Real) * (expr9 * expr42)) - ((chi * expr44) - (chi * expr45))) / expr12)
  let expr47 := (psi_R - psi_L)
  let expr48 := ((1 / 2 : Real) * expr47)
  let expr49 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R)))
  let expr50 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))
  let expr51 := ((((1 / 2 : Real) * (expr9 * expr47)) - ((expr10 * (gamma * expr49)) - (expr10 * (gamma * expr50)))) /
    expr12)
  let expr52 := (alpha_R - alpha_L)
  let expr53 := ((1 / 2 : Real) * expr52)
  let expr54 := (0 - 0)
  let expr55 := ((((1 / 2 : Real) * (expr9 * expr52)) - expr54) / expr12)
  let expr56 := (beta_x_R - beta_x_L)
  let expr57 := ((1 / 2 : Real) * expr56)
  let expr58 := ((((1 / 2 : Real) * (expr9 * expr56)) - expr54) / expr12)
  let expr59 := (beta_y_R - beta_y_L)
  let expr60 := ((1 / 2 : Real) * expr59)
  let expr61 := ((((1 / 2 : Real) * (expr9 * expr59)) - expr54) / expr12)
  let expr62 := (beta_z_R - beta_z_L)
  let expr63 := ((1 / 2 : Real) * expr62)
  let expr64 := ((((1 / 2 : Real) * (expr9 * expr62)) - expr54) / expr12)
  let expr65 := (min (expr4 - beta_y_L) (expr6 - beta_y_R))
  let expr66 := (max (expr3 - beta_y_L) (expr5 - beta_y_R))
  let expr67 := (expr65 + expr66)
  let expr68 := (expr66 - expr65)
  let expr69 := ((((1 / 2 : Real) * (expr67 * expr1)) - ((-(expr17)) - (-(expr19)))) / expr68)
  let expr70 := ((((1 / 2 : Real) * (expr67 * expr14)) - expr11) / expr68)
  let expr71 := (expr10 * expr49)
  let expr72 := (expr10 * expr50)
  let expr73 := ((((1 / 2 : Real) * (expr67 * expr21)) - (expr71 - expr72)) / expr68)
  let expr74 := ((((1 / 2 : Real) * (expr67 * expr28)) - (expr34 - expr35)) / expr68)
  let expr75 := ((((1 / 2 : Real) * (expr67 * expr32)) - expr30) / expr68)
  let expr76 := ((((1 / 2 : Real) * (expr67 * expr37)) - ((-(expr44)) - (-(expr45)))) / expr68)
  let expr77 := ((((1 / 2 : Real) * (expr67 * expr42)) - ((chi * expr39) - (chi * expr40))) / expr68)
  let expr78 := ((((1 / 2 : Real) * (expr67 * expr47)) - ((expr10 * (gamma * expr23)) - (expr10 * (gamma * expr25)))) /
    expr68)
  let expr79 := ((((1 / 2 : Real) * (expr67 * expr52)) - expr54) / expr68)
  let expr80 := ((((1 / 2 : Real) * (expr67 * expr56)) - expr54) / expr68)
  let expr81 := ((((1 / 2 : Real) * (expr67 * expr59)) - expr54) / expr68)
  let expr82 := ((((1 / 2 : Real) * (expr67 * expr62)) - expr54) / expr68)
  let expr83 := (min (expr4 - beta_z_L) (expr6 - beta_z_R))
  let expr84 := (max (expr3 - beta_z_L) (expr5 - beta_z_R))
  let expr85 := (expr83 + expr84)
  let expr86 := (expr84 - expr83)
  let expr87 := ((((1 / 2 : Real) * (expr85 * expr1)) - (expr24 - expr26)) / expr86)
  let expr88 := ((((1 / 2 : Real) * (expr85 * expr14)) - ((-(expr71)) - (-(expr72)))) / expr86)
  let expr89 := ((((1 / 2 : Real) * (expr85 * expr21)) - expr11) / expr86)
  let expr90 := ((((1 / 2 : Real) * (expr85 * expr28)) - ((-(expr39)) - (-(expr40)))) / expr86)
  let expr91 := ((((1 / 2 : Real) * (expr85 * expr32)) - (expr44 - expr45)) / expr86)
  let expr92 := ((((1 / 2 : Real) * (expr85 * expr37)) - expr30) / expr86)
  let expr93 := ((((1 / 2 : Real) * (expr85 * expr42)) - ((chi * expr34) - (chi * expr35))) / expr86)
  let expr94 := ((((1 / 2 : Real) * (expr85 * expr47)) - ((expr10 * (gamma * expr16)) - (expr10 * (gamma * expr18)))) /
    expr86)
  let expr95 := ((((1 / 2 : Real) * (expr85 * expr52)) - expr54) / expr86)
  let expr96 := ((((1 / 2 : Real) * (expr85 * expr56)) - expr54) / expr86)
  let expr97 := ((((1 / 2 : Real) * (expr85 * expr59)) - expr54) / expr86)
  let expr98 := ((((1 / 2 : Real) * (expr85 * expr62)) - expr54) / expr86)
  {
    wave1 :=
      {
        wave_Dx := (expr2 + expr87)
        wave_Dy := (expr15 + expr88)
        wave_Dz := (expr22 + expr89)
        wave_Bx := (expr29 + expr90)
        wave_By := (expr33 + expr91)
        wave_Bz := (expr38 + expr92)
        wave_phi := (expr43 + expr93)
        wave_psi := (expr48 + expr94)
        wave_alpha := (expr53 + expr95)
        wave_beta_x := (expr57 + expr96)
        wave_beta_y := (expr60 + expr97)
        wave_beta_z := (expr63 + expr98)
      }
    wave2 :=
      {
        wave_Dx := (expr2 - expr87)
        wave_Dy := (expr15 - expr88)
        wave_Dz := (expr22 - expr89)
        wave_Bx := (expr29 - expr90)
        wave_By := (expr33 - expr91)
        wave_Bz := (expr38 - expr92)
        wave_phi := (expr43 - expr93)
        wave_psi := (expr48 - expr94)
        wave_alpha := (expr53 - expr95)
        wave_beta_x := (expr57 - expr96)
        wave_beta_y := (expr60 - expr97)
        wave_beta_z := (expr63 - expr98)
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves3D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    yWaveFamily := yWaveFamilyExprs CL CR UL UR P
    zWaveFamily := zWaveFamilyExprs CL CR UL UR P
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

theorem zWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((zWaveFamilyExprs C C U U P).wave1.wave_Dx) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Dx) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Dy) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Dy) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Dz) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Dz) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_By) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_By) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_phi) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_phi) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_psi) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_psi) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_alpha) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_alpha) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_beta_x) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_beta_x) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_beta_y) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_beta_y) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_beta_z) = 0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_beta_z) = 0 := by
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [zWaveFamilyExprs] <;> ring_nf <;> field_simp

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

structure StateJumps3D where
  xStateJump : StateJump
  yStateJump : StateJump
  zStateJump : StateJump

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

noncomputable def zStateJumpExprs (UL : State) (UR : State) : StateJump :=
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

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps3D :=
  {
    xStateJump := xStateJumpExprs UL UR
    yStateJump := yStateJumpExprs UL UR
    zStateJump := zStateJumpExprs UL UR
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

structure WaveSums3D where
  xWaveSum : WaveSum
  yWaveSum : WaveSum
  zWaveSum : WaveSum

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

noncomputable def zWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_Dx := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx
    wave_sum_Dy := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy
    wave_sum_Dz := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz
    wave_sum_Bx := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx
    wave_sum_By := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_By + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_By
    wave_sum_Bz := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz
    wave_sum_phi := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_phi + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_phi
    wave_sum_psi := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_psi + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_psi
    wave_sum_alpha := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha
    wave_sum_beta_x := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x
    wave_sum_beta_y := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y
    wave_sum_beta_z := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums3D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
    yWaveSum := yWaveSumExprs CL CR UL UR P
    zWaveSum := zWaveSumExprs CL CR UL UR P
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

theorem zWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((zStateJumpExprs UL UR).jump_Dx = (zWaveSumExprs CL CR UL UR P).wave_sum_Dx) ∧
    ((zStateJumpExprs UL UR).jump_Dy = (zWaveSumExprs CL CR UL UR P).wave_sum_Dy) ∧
    ((zStateJumpExprs UL UR).jump_Dz = (zWaveSumExprs CL CR UL UR P).wave_sum_Dz) ∧
    ((zStateJumpExprs UL UR).jump_Bx = (zWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((zStateJumpExprs UL UR).jump_By = (zWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((zStateJumpExprs UL UR).jump_Bz = (zWaveSumExprs CL CR UL UR P).wave_sum_Bz) ∧
    ((zStateJumpExprs UL UR).jump_phi = (zWaveSumExprs CL CR UL UR P).wave_sum_phi) ∧
    ((zStateJumpExprs UL UR).jump_psi = (zWaveSumExprs CL CR UL UR P).wave_sum_psi) ∧
    ((zStateJumpExprs UL UR).jump_alpha = (zWaveSumExprs CL CR UL UR P).wave_sum_alpha) ∧
    ((zStateJumpExprs UL UR).jump_beta_x = (zWaveSumExprs CL CR UL UR P).wave_sum_beta_x) ∧
    ((zStateJumpExprs UL UR).jump_beta_y = (zWaveSumExprs CL CR UL UR P).wave_sum_beta_y) ∧
    ((zStateJumpExprs UL UR).jump_beta_z = (zWaveSumExprs CL CR UL UR P).wave_sum_beta_z) := by
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs] <;> (ring_nf)

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds3D where
  xSpeedFamily : SpeedFamily
  ySpeedFamily : SpeedFamily
  zSpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  let z_L := CL.z
  let z_R := CR.z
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

noncomputable def zSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
    speed1 := (min (expr2 - beta_z_L) (expr4 - beta_z_R))
    speed2 := (max (expr1 - beta_z_L) (expr3 - beta_z_R))
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds3D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
    ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P
    zSpeedFamily := zSpeedFamilyExprs CL CR UL UR P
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

structure Fluctuations3D where
  xFluctuation : Fluctuation
  yFluctuation : Fluctuation
  zFluctuation : Fluctuation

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

noncomputable def zLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Dx := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dy := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dz := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_alpha := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_x := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_y := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_z := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

noncomputable def zRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Dx := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dy := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Dz := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_alpha := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_x := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_y := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_beta_z := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations3D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
    yFluctuation := yLeftFluctuationExprs CL CR UL UR P
    zFluctuation := zLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations3D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
    yFluctuation := yRightFluctuationExprs CL CR UL UR P
    zFluctuation := zRightFluctuationExprs CL CR UL UR P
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

theorem zLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zLeftFluctuationExprs C C U U P).fluctuation_Dx) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Dy) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Dz) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_psi) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_alpha) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_beta_x) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_beta_y) = 0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_beta_z) = 0 := by
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp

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

theorem zRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zRightFluctuationExprs C C U U P).fluctuation_Dx) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Dy) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Dz) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_psi) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_alpha) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_beta_x) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_beta_y) = 0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_beta_z) = 0 := by
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs] <;> ring_nf <;> field_simp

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

structure FluxJumps3D where
  xFluxJump : FluxJump
  yFluxJump : FluxJump
  zFluxJump : FluxJump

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

noncomputable def zFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_Dx := (zFluxExprs CR P UR).flux_Dx - (zFluxExprs CL P UL).flux_Dx
    flux_jump_Dy := (zFluxExprs CR P UR).flux_Dy - (zFluxExprs CL P UL).flux_Dy
    flux_jump_Dz := (zFluxExprs CR P UR).flux_Dz - (zFluxExprs CL P UL).flux_Dz
    flux_jump_Bx := (zFluxExprs CR P UR).flux_Bx - (zFluxExprs CL P UL).flux_Bx
    flux_jump_By := (zFluxExprs CR P UR).flux_By - (zFluxExprs CL P UL).flux_By
    flux_jump_Bz := (zFluxExprs CR P UR).flux_Bz - (zFluxExprs CL P UL).flux_Bz
    flux_jump_phi := (zFluxExprs CR P UR).flux_phi - (zFluxExprs CL P UL).flux_phi
    flux_jump_psi := (zFluxExprs CR P UR).flux_psi - (zFluxExprs CL P UL).flux_psi
    flux_jump_alpha := (zFluxExprs CR P UR).flux_alpha - (zFluxExprs CL P UL).flux_alpha
    flux_jump_beta_x := (zFluxExprs CR P UR).flux_beta_x - (zFluxExprs CL P UL).flux_beta_x
    flux_jump_beta_y := (zFluxExprs CR P UR).flux_beta_y - (zFluxExprs CL P UL).flux_beta_y
    flux_jump_beta_z := (zFluxExprs CR P UR).flux_beta_z - (zFluxExprs CL P UL).flux_beta_z
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps3D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
    yFluxJump := yFluxJumpExprs CL CR UL UR P
    zFluxJump := zFluxJumpExprs CL CR UL UR P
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

structure FluctuationSums3D where
  xFluctuationSum : FluctuationSum
  yFluctuationSum : FluctuationSum
  zFluctuationSum : FluctuationSum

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

noncomputable def zFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_Dx := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Dx + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Dx
    fluctuation_sum_Dy := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Dy + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Dy
    fluctuation_sum_Dz := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Dz + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Dz
    fluctuation_sum_Bx := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Bx + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Bx
    fluctuation_sum_By := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_By + (zRightFluctuationExprs CL CR UL UR P).fluctuation_By
    fluctuation_sum_Bz := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Bz + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Bz
    fluctuation_sum_phi := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_phi + (zRightFluctuationExprs CL CR UL UR P).fluctuation_phi
    fluctuation_sum_psi := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_psi + (zRightFluctuationExprs CL CR UL UR P).fluctuation_psi
    fluctuation_sum_alpha := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_alpha + (zRightFluctuationExprs CL CR UL UR P).fluctuation_alpha
    fluctuation_sum_beta_x := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_beta_x + (zRightFluctuationExprs CL CR UL UR P).fluctuation_beta_x
    fluctuation_sum_beta_y := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_beta_y + (zRightFluctuationExprs CL CR UL UR P).fluctuation_beta_y
    fluctuation_sum_beta_z := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_beta_z + (zRightFluctuationExprs CL CR UL UR P).fluctuation_beta_z
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums3D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
    yFluctuationSum := yFluctuationSumExprs CL CR UL UR P
    zFluctuationSum := zFluctuationSumExprs CL CR UL UR P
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
      let z_L := CL.z
      let z_R := CR.z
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
      let z_L := CL.z
      let z_R := CR.z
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

theorem zFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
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
      ((max (expr1 - beta_z_L) (expr3 - beta_z_R)) - (min (expr2 - beta_z_L) (expr4 - beta_z_R)) ≠ 0))) :    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Dx = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dx) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Dy = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dy) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Dz = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dz) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_By = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_phi = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_psi = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_alpha = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_alpha) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_beta_x = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_x) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_beta_y = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_y) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_beta_z = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_z) := by 
    set sL := (zSpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (zSpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, zSpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_Dx
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_Dx _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_Dy
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_Dy _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dy :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_Dz
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_Dz _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_Bx
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_Bx _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_By
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_By * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_By * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_By _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_Bz
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_Bz _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_phi
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_phi _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_psi
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_psi _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_alpha
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_alpha _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_alpha :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_beta_x
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_beta_x _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_x :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_beta_y
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_beta_y _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_y :=
                  (fluctuationSum _ _).symm
    . calc (zFluxJumpExprs CL CR UL UR P).flux_jump_beta_z
        = (zWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * sL + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * sR :=
              two_wave_flux_jump sL sR (zStateJumpExprs UL UR).jump_beta_z _ _ _ gap
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, zWaveFamilyExprs, zSpeedFamilyExprs, zStateJumpExprs,
                      zFluxJumpExprs, zFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_z :=
                  (fluctuationSum _ _).symm

end gr_hyperbolic_maxwell_3d_hll

namespace gr_hyperbolic_maxwell_3d_minmod

open gr_hyperbolic_maxwell_3d

structure Reconstruction where
  reconstruction_Dx : Real
  reconstruction_Dy : Real
  reconstruction_Dz : Real
  reconstruction_Bx : Real
  reconstruction_By : Real
  reconstruction_Bz : Real
  reconstruction_phi : Real
  reconstruction_psi : Real
  reconstruction_alpha : Real
  reconstruction_beta_x : Real
  reconstruction_beta_y : Real
  reconstruction_beta_z : Real

structure Reconstruction3D where
  xReconstruction : Reconstruction
  yReconstruction : Reconstruction
  zReconstruction : Reconstruction

noncomputable def xLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let Dx_L := UL.Dx
  let Dx := U.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy := U.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz := U.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi := U.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha := U.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x := U.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y := U.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z := U.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    reconstruction_Dx := (Dx - ((1 / 2 : Real) * ((max 0 (min (Dx - Dx_L) (Dx_R - Dx))) + (min 0 (max (Dx - Dx_L) (Dx_R
      - Dx))))))
    reconstruction_Dy := (Dy - ((1 / 2 : Real) * ((max 0 (min (Dy - Dy_L) (Dy_R - Dy))) + (min 0 (max (Dy - Dy_L) (Dy_R
      - Dy))))))
    reconstruction_Dz := (Dz - ((1 / 2 : Real) * ((max 0 (min (Dz - Dz_L) (Dz_R - Dz))) + (min 0 (max (Dz - Dz_L) (Dz_R
      - Dz))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_phi := (phi - ((1 / 2 : Real) * ((max 0 (min (phi - phi_L) (phi_R - phi))) + (min 0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi - ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
    reconstruction_alpha := (alpha - ((1 / 2 : Real) * ((max 0 (min (alpha - alpha_L) (alpha_R - alpha))) + (min 0 (max
      (alpha - alpha_L) (alpha_R - alpha))))))
    reconstruction_beta_x := (beta_x - ((1 / 2 : Real) * ((max 0 (min (beta_x - beta_x_L) (beta_x_R - beta_x))) + (min 0
      (max (beta_x - beta_x_L) (beta_x_R - beta_x))))))
    reconstruction_beta_y := (beta_y - ((1 / 2 : Real) * ((max 0 (min (beta_y - beta_y_L) (beta_y_R - beta_y))) + (min 0
      (max (beta_y - beta_y_L) (beta_y_R - beta_y))))))
    reconstruction_beta_z := (beta_z - ((1 / 2 : Real) * ((max 0 (min (beta_z - beta_z_L) (beta_z_R - beta_z))) + (min 0
      (max (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  }

noncomputable def yLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let Dx_L := UL.Dx
  let Dx := U.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy := U.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz := U.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi := U.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha := U.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x := U.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y := U.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z := U.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    reconstruction_Dx := (Dx - ((1 / 2 : Real) * ((max 0 (min (Dx - Dx_L) (Dx_R - Dx))) + (min 0 (max (Dx - Dx_L) (Dx_R
      - Dx))))))
    reconstruction_Dy := (Dy - ((1 / 2 : Real) * ((max 0 (min (Dy - Dy_L) (Dy_R - Dy))) + (min 0 (max (Dy - Dy_L) (Dy_R
      - Dy))))))
    reconstruction_Dz := (Dz - ((1 / 2 : Real) * ((max 0 (min (Dz - Dz_L) (Dz_R - Dz))) + (min 0 (max (Dz - Dz_L) (Dz_R
      - Dz))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_phi := (phi - ((1 / 2 : Real) * ((max 0 (min (phi - phi_L) (phi_R - phi))) + (min 0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi - ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
    reconstruction_alpha := (alpha - ((1 / 2 : Real) * ((max 0 (min (alpha - alpha_L) (alpha_R - alpha))) + (min 0 (max
      (alpha - alpha_L) (alpha_R - alpha))))))
    reconstruction_beta_x := (beta_x - ((1 / 2 : Real) * ((max 0 (min (beta_x - beta_x_L) (beta_x_R - beta_x))) + (min 0
      (max (beta_x - beta_x_L) (beta_x_R - beta_x))))))
    reconstruction_beta_y := (beta_y - ((1 / 2 : Real) * ((max 0 (min (beta_y - beta_y_L) (beta_y_R - beta_y))) + (min 0
      (max (beta_y - beta_y_L) (beta_y_R - beta_y))))))
    reconstruction_beta_z := (beta_z - ((1 / 2 : Real) * ((max 0 (min (beta_z - beta_z_L) (beta_z_R - beta_z))) + (min 0
      (max (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  }

noncomputable def zLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let Dx_L := UL.Dx
  let Dx := U.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy := U.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz := U.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi := U.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha := U.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x := U.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y := U.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z := U.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    reconstruction_Dx := (Dx - ((1 / 2 : Real) * ((max 0 (min (Dx - Dx_L) (Dx_R - Dx))) + (min 0 (max (Dx - Dx_L) (Dx_R
      - Dx))))))
    reconstruction_Dy := (Dy - ((1 / 2 : Real) * ((max 0 (min (Dy - Dy_L) (Dy_R - Dy))) + (min 0 (max (Dy - Dy_L) (Dy_R
      - Dy))))))
    reconstruction_Dz := (Dz - ((1 / 2 : Real) * ((max 0 (min (Dz - Dz_L) (Dz_R - Dz))) + (min 0 (max (Dz - Dz_L) (Dz_R
      - Dz))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_phi := (phi - ((1 / 2 : Real) * ((max 0 (min (phi - phi_L) (phi_R - phi))) + (min 0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi - ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
    reconstruction_alpha := (alpha - ((1 / 2 : Real) * ((max 0 (min (alpha - alpha_L) (alpha_R - alpha))) + (min 0 (max
      (alpha - alpha_L) (alpha_R - alpha))))))
    reconstruction_beta_x := (beta_x - ((1 / 2 : Real) * ((max 0 (min (beta_x - beta_x_L) (beta_x_R - beta_x))) + (min 0
      (max (beta_x - beta_x_L) (beta_x_R - beta_x))))))
    reconstruction_beta_y := (beta_y - ((1 / 2 : Real) * ((max 0 (min (beta_y - beta_y_L) (beta_y_R - beta_y))) + (min 0
      (max (beta_y - beta_y_L) (beta_y_R - beta_y))))))
    reconstruction_beta_z := (beta_z - ((1 / 2 : Real) * ((max 0 (min (beta_z - beta_z_L) (beta_z_R - beta_z))) + (min 0
      (max (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  }

noncomputable def xRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let Dx_L := UL.Dx
  let Dx := U.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy := U.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz := U.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi := U.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha := U.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x := U.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y := U.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z := U.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    reconstruction_Dx := (Dx + ((1 / 2 : Real) * ((max 0 (min (Dx - Dx_L) (Dx_R - Dx))) + (min 0 (max (Dx - Dx_L) (Dx_R
      - Dx))))))
    reconstruction_Dy := (Dy + ((1 / 2 : Real) * ((max 0 (min (Dy - Dy_L) (Dy_R - Dy))) + (min 0 (max (Dy - Dy_L) (Dy_R
      - Dy))))))
    reconstruction_Dz := (Dz + ((1 / 2 : Real) * ((max 0 (min (Dz - Dz_L) (Dz_R - Dz))) + (min 0 (max (Dz - Dz_L) (Dz_R
      - Dz))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_phi := (phi + ((1 / 2 : Real) * ((max 0 (min (phi - phi_L) (phi_R - phi))) + (min 0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi + ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
    reconstruction_alpha := (alpha + ((1 / 2 : Real) * ((max 0 (min (alpha - alpha_L) (alpha_R - alpha))) + (min 0 (max
      (alpha - alpha_L) (alpha_R - alpha))))))
    reconstruction_beta_x := (beta_x + ((1 / 2 : Real) * ((max 0 (min (beta_x - beta_x_L) (beta_x_R - beta_x))) + (min 0
      (max (beta_x - beta_x_L) (beta_x_R - beta_x))))))
    reconstruction_beta_y := (beta_y + ((1 / 2 : Real) * ((max 0 (min (beta_y - beta_y_L) (beta_y_R - beta_y))) + (min 0
      (max (beta_y - beta_y_L) (beta_y_R - beta_y))))))
    reconstruction_beta_z := (beta_z + ((1 / 2 : Real) * ((max 0 (min (beta_z - beta_z_L) (beta_z_R - beta_z))) + (min 0
      (max (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  }

noncomputable def yRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let Dx_L := UL.Dx
  let Dx := U.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy := U.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz := U.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi := U.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha := U.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x := U.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y := U.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z := U.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    reconstruction_Dx := (Dx + ((1 / 2 : Real) * ((max 0 (min (Dx - Dx_L) (Dx_R - Dx))) + (min 0 (max (Dx - Dx_L) (Dx_R
      - Dx))))))
    reconstruction_Dy := (Dy + ((1 / 2 : Real) * ((max 0 (min (Dy - Dy_L) (Dy_R - Dy))) + (min 0 (max (Dy - Dy_L) (Dy_R
      - Dy))))))
    reconstruction_Dz := (Dz + ((1 / 2 : Real) * ((max 0 (min (Dz - Dz_L) (Dz_R - Dz))) + (min 0 (max (Dz - Dz_L) (Dz_R
      - Dz))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_phi := (phi + ((1 / 2 : Real) * ((max 0 (min (phi - phi_L) (phi_R - phi))) + (min 0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi + ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
    reconstruction_alpha := (alpha + ((1 / 2 : Real) * ((max 0 (min (alpha - alpha_L) (alpha_R - alpha))) + (min 0 (max
      (alpha - alpha_L) (alpha_R - alpha))))))
    reconstruction_beta_x := (beta_x + ((1 / 2 : Real) * ((max 0 (min (beta_x - beta_x_L) (beta_x_R - beta_x))) + (min 0
      (max (beta_x - beta_x_L) (beta_x_R - beta_x))))))
    reconstruction_beta_y := (beta_y + ((1 / 2 : Real) * ((max 0 (min (beta_y - beta_y_L) (beta_y_R - beta_y))) + (min 0
      (max (beta_y - beta_y_L) (beta_y_R - beta_y))))))
    reconstruction_beta_z := (beta_z + ((1 / 2 : Real) * ((max 0 (min (beta_z - beta_z_L) (beta_z_R - beta_z))) + (min 0
      (max (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  }

noncomputable def zRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
  let Dx_L := UL.Dx
  let Dx := U.Dx
  let Dx_R := UR.Dx
  let Dy_L := UL.Dy
  let Dy := U.Dy
  let Dy_R := UR.Dy
  let Dz_L := UL.Dz
  let Dz := U.Dz
  let Dz_R := UR.Dz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi := U.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let alpha_L := UL.alpha
  let alpha := U.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x := U.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y := U.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z := U.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    reconstruction_Dx := (Dx + ((1 / 2 : Real) * ((max 0 (min (Dx - Dx_L) (Dx_R - Dx))) + (min 0 (max (Dx - Dx_L) (Dx_R
      - Dx))))))
    reconstruction_Dy := (Dy + ((1 / 2 : Real) * ((max 0 (min (Dy - Dy_L) (Dy_R - Dy))) + (min 0 (max (Dy - Dy_L) (Dy_R
      - Dy))))))
    reconstruction_Dz := (Dz + ((1 / 2 : Real) * ((max 0 (min (Dz - Dz_L) (Dz_R - Dz))) + (min 0 (max (Dz - Dz_L) (Dz_R
      - Dz))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_phi := (phi + ((1 / 2 : Real) * ((max 0 (min (phi - phi_L) (phi_R - phi))) + (min 0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi + ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
    reconstruction_alpha := (alpha + ((1 / 2 : Real) * ((max 0 (min (alpha - alpha_L) (alpha_R - alpha))) + (min 0 (max
      (alpha - alpha_L) (alpha_R - alpha))))))
    reconstruction_beta_x := (beta_x + ((1 / 2 : Real) * ((max 0 (min (beta_x - beta_x_L) (beta_x_R - beta_x))) + (min 0
      (max (beta_x - beta_x_L) (beta_x_R - beta_x))))))
    reconstruction_beta_y := (beta_y + ((1 / 2 : Real) * ((max 0 (min (beta_y - beta_y_L) (beta_y_R - beta_y))) + (min 0
      (max (beta_y - beta_y_L) (beta_y_R - beta_y))))))
    reconstruction_beta_z := (beta_z + ((1 / 2 : Real) * ((max 0 (min (beta_z - beta_z_L) (beta_z_R - beta_z))) + (min 0
      (max (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  }

noncomputable def leftReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction3D :=
  {
    xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P
    yReconstruction := yLeftReconstructionExprs CL C CR UL U UR P
    zReconstruction := zLeftReconstructionExprs CL C CR UL U UR P
  }

noncomputable def rightReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction3D :=
  {
    xReconstruction := xRightReconstructionExprs CL C CR UL U UR P
    yReconstruction := yRightReconstructionExprs CL C CR UL U UR P
    zReconstruction := zRightReconstructionExprs CL C CR UL U UR P
  }

theorem xLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Dx) = U.Dx ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Dy) = U.Dy ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Dz) = U.Dz ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_phi) = U.phi ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_alpha) = U.alpha ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_beta_x) = U.beta_x ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_beta_y) = U.beta_y ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem yLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Dx) = U.Dx ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Dy) = U.Dy ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Dz) = U.Dz ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_phi) = U.phi ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_alpha) = U.alpha ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_beta_x) = U.beta_x ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_beta_y) = U.beta_y ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp

theorem zLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Dx) = U.Dx ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Dy) = U.Dy ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Dz) = U.Dz ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_phi) = U.phi ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_alpha) = U.alpha ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_beta_x) = U.beta_x ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_beta_y) = U.beta_y ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Dx) = U.Dx ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Dy) = U.Dy ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Dz) = U.Dz ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_phi) = U.phi ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_alpha) = U.alpha ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_beta_x) = U.beta_x ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_beta_y) = U.beta_y ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem yRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Dx) = U.Dx ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Dy) = U.Dy ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Dz) = U.Dz ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_phi) = U.phi ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_alpha) = U.alpha ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_beta_x) = U.beta_x ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_beta_y) = U.beta_y ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp

theorem zRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Dx) = U.Dx ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Dy) = U.Dy ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Dz) = U.Dz ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_phi) = U.phi ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_alpha) = U.alpha ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_beta_x) = U.beta_x ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_beta_y) = U.beta_y ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_beta_z) = U.beta_z := by
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp

theorem xLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Dx := U.Dx - D
        Dy := U.Dy - D
        Dz := U.Dz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        phi := U.phi - D
        psi := U.psi - D
        alpha := U.alpha - D
        beta_x := U.beta_x - D
        beta_y := U.beta_y - D
        beta_z := U.beta_z - D
      }
    let UR : State :=
      {
        Dx := U.Dx + D
        Dy := U.Dy + D
        Dz := U.Dz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        phi := U.phi + D
        psi := U.psi + D
        alpha := U.alpha + D
        beta_x := U.beta_x + D
        beta_y := U.beta_y + D
        beta_z := U.beta_z + D
      }
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dx) = U.Dx - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dy) = U.Dy - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dz) = U.Dz - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = U.phi - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_alpha) = U.alpha - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_x) = U.beta_x - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_y) = U.beta_y - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_z) = U.beta_z - ((1 / 2 : Real) * D) := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem yLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Dx := U.Dx - D
        Dy := U.Dy - D
        Dz := U.Dz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        phi := U.phi - D
        psi := U.psi - D
        alpha := U.alpha - D
        beta_x := U.beta_x - D
        beta_y := U.beta_y - D
        beta_z := U.beta_z - D
      }
    let UR : State :=
      {
        Dx := U.Dx + D
        Dy := U.Dy + D
        Dz := U.Dz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        phi := U.phi + D
        psi := U.psi + D
        alpha := U.alpha + D
        beta_x := U.beta_x + D
        beta_y := U.beta_y + D
        beta_z := U.beta_z + D
      }
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dx) = U.Dx - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dy) = U.Dy - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dz) = U.Dz - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = U.phi - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_alpha) = U.alpha - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_x) = U.beta_x - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_y) = U.beta_y - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_z) = U.beta_z - ((1 / 2 : Real) * D) := by
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp

theorem zLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Dx := U.Dx - D
        Dy := U.Dy - D
        Dz := U.Dz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        phi := U.phi - D
        psi := U.psi - D
        alpha := U.alpha - D
        beta_x := U.beta_x - D
        beta_y := U.beta_y - D
        beta_z := U.beta_z - D
      }
    let UR : State :=
      {
        Dx := U.Dx + D
        Dy := U.Dy + D
        Dz := U.Dz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        phi := U.phi + D
        psi := U.psi + D
        alpha := U.alpha + D
        beta_x := U.beta_x + D
        beta_y := U.beta_y + D
        beta_z := U.beta_z + D
      }
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dx) = U.Dx - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dy) = U.Dy - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dz) = U.Dz - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = U.phi - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_alpha) = U.alpha - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_x) = U.beta_x - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_y) = U.beta_y - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_z) = U.beta_z - ((1 / 2 : Real) * D) := by
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [zLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Dx := U.Dx - D
        Dy := U.Dy - D
        Dz := U.Dz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        phi := U.phi - D
        psi := U.psi - D
        alpha := U.alpha - D
        beta_x := U.beta_x - D
        beta_y := U.beta_y - D
        beta_z := U.beta_z - D
      }
    let UR : State :=
      {
        Dx := U.Dx + D
        Dy := U.Dy + D
        Dz := U.Dz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        phi := U.phi + D
        psi := U.psi + D
        alpha := U.alpha + D
        beta_x := U.beta_x + D
        beta_y := U.beta_y + D
        beta_z := U.beta_z + D
      }
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Dx) = U.Dx + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Dy) = U.Dy + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Dz) = U.Dz + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = U.phi + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_alpha) = U.alpha + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_beta_x) = U.beta_x + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_beta_y) = U.beta_y + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_beta_z) = U.beta_z + ((1 / 2 : Real) * D) := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem yRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Dx := U.Dx - D
        Dy := U.Dy - D
        Dz := U.Dz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        phi := U.phi - D
        psi := U.psi - D
        alpha := U.alpha - D
        beta_x := U.beta_x - D
        beta_y := U.beta_y - D
        beta_z := U.beta_z - D
      }
    let UR : State :=
      {
        Dx := U.Dx + D
        Dy := U.Dy + D
        Dz := U.Dz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        phi := U.phi + D
        psi := U.psi + D
        alpha := U.alpha + D
        beta_x := U.beta_x + D
        beta_y := U.beta_y + D
        beta_z := U.beta_z + D
      }
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Dx) = U.Dx + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Dy) = U.Dy + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Dz) = U.Dz + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = U.phi + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_alpha) = U.alpha + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_beta_x) = U.beta_x + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_beta_y) = U.beta_y + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_beta_z) = U.beta_z + ((1 / 2 : Real) * D) := by
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp

theorem zRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Dx := U.Dx - D
        Dy := U.Dy - D
        Dz := U.Dz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        phi := U.phi - D
        psi := U.psi - D
        alpha := U.alpha - D
        beta_x := U.beta_x - D
        beta_y := U.beta_y - D
        beta_z := U.beta_z - D
      }
    let UR : State :=
      {
        Dx := U.Dx + D
        Dy := U.Dy + D
        Dz := U.Dz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        phi := U.phi + D
        psi := U.psi + D
        alpha := U.alpha + D
        beta_x := U.beta_x + D
        beta_y := U.beta_y + D
        beta_z := U.beta_z + D
      }
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Dx) = U.Dx + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Dy) = U.Dy + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Dz) = U.Dz + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = U.phi + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_alpha) = U.alpha + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_beta_x) = U.beta_x + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_beta_y) = U.beta_y + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_beta_z) = U.beta_z + ((1 / 2 : Real) * D) := by
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [zRightReconstructionExprs] <;> ring_nf <;> simp

theorem xReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dx) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Dx) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dy) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Dy) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dz) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Dz) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bx) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_By) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bz) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_phi) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_psi) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_alpha) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_alpha) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_x) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_beta_x) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_y) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_beta_y) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_z) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_beta_z) := by
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

theorem yReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dx) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Dx) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dy) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Dy) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dz) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Dz) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bx) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_By) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bz) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_phi) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_psi) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_alpha) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_alpha) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_x) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_beta_x) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_y) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_beta_y) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_z) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_beta_z) := by
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

theorem zReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dx) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Dx) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dy) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Dy) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Dz) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Dz) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bx) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_By) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bz) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_phi) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_psi) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_alpha) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_alpha) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_x) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_beta_x) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_y) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_beta_y) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_beta_z) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_beta_z) := by
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

end gr_hyperbolic_maxwell_3d_minmod

namespace gr_hyperbolic_maxwell_3d_ssp_rk3

open gr_hyperbolic_maxwell_3d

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

structure Stages3D where
  xStageFamily : StageFamily
  yStageFamily : StageFamily
  zStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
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
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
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

noncomputable def zStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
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
  let z0 := C0.z
  let z1 := C1.z
  let z2 := C2.z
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
    (P : Parameters) (dt : Real) : Stages3D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    zStageFamily := zStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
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

theorem zStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dx) = U.Dx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dx) = U.Dx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dx) = U.Dx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dy) = U.Dy ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dy) = U.Dy ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dy) = U.Dy ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Dz) = U.Dz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Dz) = U.Dz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Dz) = U.Dz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_phi) = U.phi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_phi) = U.phi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_phi) = U.phi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_alpha) = U.alpha ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_alpha) = U.alpha ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_alpha) = U.alpha ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_x) = U.beta_x ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_x) = U.beta_x ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_x) = U.beta_x ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_y) = U.beta_y ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_y) = U.beta_y ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_y) = U.beta_y ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_beta_z) = U.beta_z ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_beta_z) = U.beta_z ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_beta_z) = U.beta_z := by
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  . simp [zStageFamilyExprs] <;> ring_nf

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

theorem zStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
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
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dx) = U.Dx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dx) = U.Dx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dx) = U.Dx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dy) = U.Dy ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dy) = U.Dy ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dy) = U.Dy ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Dz) = U.Dz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Dz) = U.Dz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Dz) = U.Dz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_phi) = U.phi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_phi) = U.phi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_phi) = U.phi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_alpha) = U.alpha ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_alpha) = U.alpha ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_alpha) = U.alpha ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_x) = U.beta_x ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_x) = U.beta_x ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_x) = U.beta_x ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_y) = U.beta_y ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_y) = U.beta_y ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_y) = U.beta_y ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_beta_z) = U.beta_z ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_beta_z) = U.beta_z ∧
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_beta_z) = U.beta_z := by
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  constructor
  . simp [zStageFamilyExprs] <;> ring_nf
  . simp [zStageFamilyExprs] <;> ring_nf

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

end gr_hyperbolic_maxwell_3d_ssp_rk3