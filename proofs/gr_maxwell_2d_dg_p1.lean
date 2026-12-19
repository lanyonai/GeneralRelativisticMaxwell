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

namespace gr_maxwell_2d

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
  alpha : Real
  beta_x : Real
  beta_y : Real
  beta_z : Real

structure Parameters where
  c : Real

structure Flux where
  flux_Dx : Real
  flux_Dy : Real
  flux_Dz : Real
  flux_Bx : Real
  flux_By : Real
  flux_Bz : Real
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
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (c * c)
  let expr2 := (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))))
  let expr3 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)))
  {
    flux_Dx := 0
    flux_Dy := expr2
    flux_Dz := (-((expr1 * ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx))))))
    flux_Bx := 0
    flux_By := (-(expr3))
    flux_Bz := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)))
    flux_alpha := 0
    flux_beta_x := 0
    flux_beta_y := 0
    flux_beta_z := 0
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (c * c)
  let expr2 := (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))))
  let expr3 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)))
  {
    flux_Dx := (-(expr2))
    flux_Dy := 0
    flux_Dz := (expr1 * ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy))))
    flux_Bx := expr3
    flux_By := 0
    flux_Bz := (-(((alpha * Dx) + ((beta_y * Bz) - (beta_z * By)))))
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

structure WaveSpeedEstimate2D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (alpha * c)
  let expr2 := (-(expr1))
  let expr3 := (expr2 - beta_x)
  let expr4 := (expr1 - beta_x)
  let expr5 := (expr2 - beta_y)
  let expr6 := (expr1 - beta_y)
  {
    mu1 := expr3
    mu2 := expr3
    mu3 := expr4
    mu4 := expr4
    mu5 := 0
    mu6 := 0
    mu7 := 0
    mu8 := 0
    mu9 := 0
    mu10 := 0
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (alpha * c)
  let expr2 := (-(expr1))
  let expr3 := (expr2 - beta_x)
  let expr4 := (expr1 - beta_x)
  let expr5 := (expr2 - beta_y)
  let expr6 := (expr1 - beta_y)
  {
    mu1 := expr5
    mu2 := expr5
    mu3 := expr6
    mu4 := expr6
    mu5 := 0
    mu6 := 0
    mu7 := 0
    mu8 := 0
    mu9 := 0
    mu10 := 0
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
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (c * c)
  let expr2 := (-1 * beta_y)
  let expr3 := (-1 * beta_x)
  let expr4 := (expr1 * alpha)
  let expr5 := (-1 * Dx)
  let expr6 := (-1 * beta_z)
  let expr7 := (-(0))
  let expr8 := (-1 * Bx)
  {
    flux_Dx :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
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
        d_alpha := (expr1 * Bz)
        d_beta_x := (expr1 * (-1 * Dy))
        d_beta_y := (expr1 * (-1 * expr5))
        d_beta_z := 0
      }
    flux_Dz :=
      {
        d_Dx := (-((expr1 * expr6)))
        d_Dy := expr7
        d_Dz := (-((expr1 * beta_x)))
        d_Bx := expr7
        d_By := (-(expr4))
        d_Bz := expr7
        d_alpha := (-((expr1 * By)))
        d_beta_x := (-((expr1 * Dz)))
        d_beta_y := expr7
        d_beta_z := (-((expr1 * expr5)))
      }
    flux_Bx :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_By :=
      {
        d_Dx := expr7
        d_Dy := expr7
        d_Dz := (-(alpha))
        d_Bx := (-(expr2))
        d_By := (-(beta_x))
        d_Bz := expr7
        d_alpha := (-(Dz))
        d_beta_x := (-(By))
        d_beta_y := (-(expr8))
        d_beta_z := expr7
      }
    flux_Bz :=
      {
        d_Dx := 0
        d_Dy := alpha
        d_Dz := 0
        d_Bx := (-1 * expr6)
        d_By := 0
        d_Bz := expr3
        d_alpha := Dy
        d_beta_x := (-1 * Bz)
        d_beta_y := 0
        d_beta_z := (-1 * expr8)
      }
    flux_alpha :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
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
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (c * c)
  let expr2 := (-1 * beta_y)
  let expr3 := (-(0))
  let expr4 := (expr1 * alpha)
  let expr5 := (-1 * Dy)
  let expr6 := (-1 * beta_z)
  {
    flux_Dx :=
      {
        d_Dx := (-((expr1 * (-1 * expr2))))
        d_Dy := (-((expr1 * (-1 * beta_x))))
        d_Dz := expr3
        d_Bx := expr3
        d_By := expr3
        d_Bz := (-(expr4))
        d_alpha := (-((expr1 * Bz)))
        d_beta_x := (-((expr1 * expr5)))
        d_beta_y := (-((expr1 * (-1 * (-1 * Dx)))))
        d_beta_z := expr3
      }
    flux_Dy :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_Dz :=
      {
        d_Dx := 0
        d_Dy := (expr1 * (-1 * expr6))
        d_Dz := (expr1 * expr2)
        d_Bx := expr4
        d_By := 0
        d_Bz := 0
        d_alpha := (expr1 * Bx)
        d_beta_x := 0
        d_beta_y := (expr1 * (-1 * Dz))
        d_beta_z := (expr1 * (-1 * expr5))
      }
    flux_Bx :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := alpha
        d_Bx := expr2
        d_By := beta_x
        d_Bz := 0
        d_alpha := Dz
        d_beta_x := By
        d_beta_y := (-1 * Bx)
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
        d_alpha := 0
        d_beta_x := 0
        d_beta_y := 0
        d_beta_z := 0
      }
    flux_Bz :=
      {
        d_Dx := (-(alpha))
        d_Dy := expr3
        d_Dz := expr3
        d_Bx := expr3
        d_By := (-(expr6))
        d_Bz := (-(beta_y))
        d_alpha := (-(Dx))
        d_beta_x := expr3
        d_beta_y := (-(Bz))
        d_beta_z := (-((-1 * By)))
      }
    flux_alpha :=
      {
        d_Dx := 0
        d_Dy := 0
        d_Dz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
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

structure FluxJacobianEigendecomposition2D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (alpha * c)
  let expr2 := (-(expr1))
  let expr3 := (expr2 - beta_x)
  let expr4 := (expr1 - beta_x)
  let expr5 := (expr2 - beta_y)
  let expr6 := (expr1 - beta_y)
  {
    lambda1 := expr3
    lambda2 := expr3
    lambda3 := expr4
    lambda4 := expr4
    lambda5 := 0
    lambda6 := 0
    lambda7 := 0
    lambda8 := 0
    lambda9 := 0
    lambda10 := 0
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let alpha := U.alpha
  let beta_x := U.beta_x
  let beta_y := U.beta_y
  let beta_z := U.beta_z
  let expr1 := (alpha * c)
  let expr2 := (-(expr1))
  let expr3 := (expr2 - beta_x)
  let expr4 := (expr1 - beta_x)
  let expr5 := (expr2 - beta_y)
  let expr6 := (expr1 - beta_y)
  {
    lambda1 := expr5
    lambda2 := expr5
    lambda3 := expr6
    lambda4 := expr6
    lambda5 := 0
    lambda6 := 0
    lambda7 := 0
    lambda8 := 0
    lambda9 := 0
    lambda10 := 0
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
    (∃ r10 : Real, r10 = (xFluxJacobianEigenExprs C P U).lambda10) := by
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
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda10, rfl⟩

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
    (∃ r10 : Real, r10 = (yFluxJacobianEigenExprs C P U).lambda10) := by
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
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda10, rfl⟩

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
    ((abs (xWaveSpeedExprs C P U).mu10) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda10)) := by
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
    ((abs (yWaveSpeedExprs C P U).mu10) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda10)) := by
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
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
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
    diffusive_flux_alpha := 0
    diffusive_flux_beta_x := 0
    diffusive_flux_beta_y := 0
    diffusive_flux_beta_z := 0
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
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
  . simp only [yDiffusiveFluxExprs] <;> ring_nf

structure Source where
  source_Dx : Real
  source_Dy : Real
  source_Dz : Real
  source_Bx : Real
  source_By : Real
  source_Bz : Real
  source_alpha : Real
  source_beta_x : Real
  source_beta_y : Real
  source_beta_z : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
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

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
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
  }

structure SourceJacobian where
  source_Dx : StateGradient
  source_Dy : StateGradient
  source_Dz : StateGradient
  source_Bx : StateGradient
  source_By : StateGradient
  source_Bz : StateGradient
  source_alpha : StateGradient
  source_beta_x : StateGradient
  source_beta_y : StateGradient
  source_beta_z : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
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

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Dx := U.Dx
  let Dy := U.Dy
  let Dz := U.Dz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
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
    (∃ r10 : Real, r10 = (SourceJacobianEigenExprs C P U).lambda10) := by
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
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda10, rfl⟩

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
    ((abs (SourceSpeedExprs C P U).mu10) ≥ (abs (SourceJacobianEigenExprs C P U).lambda10)) := by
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

end gr_maxwell_2d

namespace gr_maxwell_2d_hll

open gr_maxwell_2d

structure Wave where
  wave_Dx : Real
  wave_Dy : Real
  wave_Dz : Real
  wave_Bx : Real
  wave_By : Real
  wave_Bz : Real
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
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let expr1 := (Dx_R - Dx_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (alpha_L * c)
  let expr4 := (-(expr3))
  let expr5 := (alpha_R * c)
  let expr6 := (-(expr5))
  let expr7 := (min (expr4 - beta_x_L) (expr6 - beta_x_R))
  let expr8 := (max (expr3 - beta_x_L) (expr5 - beta_x_R))
  let expr9 := (expr7 + expr8)
  let expr10 := (0 - 0)
  let expr11 := (expr8 - expr7)
  let expr12 := ((((1 / 2 : Real) * (expr9 * expr1)) - expr10) / expr11)
  let expr13 := (Dy_R - Dy_L)
  let expr14 := ((1 / 2 : Real) * expr13)
  let expr15 := (c * c)
  let expr16 := (expr15 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))))
  let expr17 := (expr15 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))))
  let expr18 := ((((1 / 2 : Real) * (expr9 * expr13)) - (expr16 - expr17)) / expr11)
  let expr19 := (Dz_R - Dz_L)
  let expr20 := ((1 / 2 : Real) * expr19)
  let expr21 := ((((1 / 2 : Real) * (expr9 * expr19)) - ((-((expr15 * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R
    * Dx_R)))))) - (-((expr15 * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))))))) / expr11)
  let expr22 := (Bx_R - Bx_L)
  let expr23 := ((1 / 2 : Real) * expr22)
  let expr24 := ((((1 / 2 : Real) * (expr9 * expr22)) - expr10) / expr11)
  let expr25 := (By_R - By_L)
  let expr26 := ((1 / 2 : Real) * expr25)
  let expr27 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)))
  let expr28 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))
  let expr29 := ((((1 / 2 : Real) * (expr9 * expr25)) - ((-(expr27)) - (-(expr28)))) / expr11)
  let expr30 := (Bz_R - Bz_L)
  let expr31 := ((1 / 2 : Real) * expr30)
  let expr32 := ((((1 / 2 : Real) * (expr9 * expr30)) - (((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) -
    ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))))) / expr11)
  let expr33 := (alpha_R - alpha_L)
  let expr34 := ((1 / 2 : Real) * expr33)
  let expr35 := ((((1 / 2 : Real) * (expr9 * expr33)) - expr10) / expr11)
  let expr36 := (beta_x_R - beta_x_L)
  let expr37 := ((1 / 2 : Real) * expr36)
  let expr38 := ((((1 / 2 : Real) * (expr9 * expr36)) - expr10) / expr11)
  let expr39 := (beta_y_R - beta_y_L)
  let expr40 := ((1 / 2 : Real) * expr39)
  let expr41 := ((((1 / 2 : Real) * (expr9 * expr39)) - expr10) / expr11)
  let expr42 := (beta_z_R - beta_z_L)
  let expr43 := ((1 / 2 : Real) * expr42)
  let expr44 := ((((1 / 2 : Real) * (expr9 * expr42)) - expr10) / expr11)
  let expr45 := (min (expr4 - beta_y_L) (expr6 - beta_y_R))
  let expr46 := (max (expr3 - beta_y_L) (expr5 - beta_y_R))
  let expr47 := (expr45 + expr46)
  let expr48 := (expr46 - expr45)
  let expr49 := ((((1 / 2 : Real) * (expr47 * expr1)) - ((-(expr16)) - (-(expr17)))) / expr48)
  let expr50 := ((((1 / 2 : Real) * (expr47 * expr13)) - expr10) / expr48)
  let expr51 := ((((1 / 2 : Real) * (expr47 * expr19)) - ((expr15 * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R *
    Dy_R)))) - (expr15 * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))))) / expr48)
  let expr52 := ((((1 / 2 : Real) * (expr47 * expr22)) - (expr27 - expr28)) / expr48)
  let expr53 := ((((1 / 2 : Real) * (expr47 * expr25)) - expr10) / expr48)
  let expr54 := ((((1 / 2 : Real) * (expr47 * expr30)) - ((-(((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R *
    By_R))))) - (-(((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))))))) / expr48)
  let expr55 := ((((1 / 2 : Real) * (expr47 * expr33)) - expr10) / expr48)
  let expr56 := ((((1 / 2 : Real) * (expr47 * expr36)) - expr10) / expr48)
  let expr57 := ((((1 / 2 : Real) * (expr47 * expr39)) - expr10) / expr48)
  let expr58 := ((((1 / 2 : Real) * (expr47 * expr42)) - expr10) / expr48)
  {
    wave1 :=
      {
        wave_Dx := (expr2 + expr12)
        wave_Dy := (expr14 + expr18)
        wave_Dz := (expr20 + expr21)
        wave_Bx := (expr23 + expr24)
        wave_By := (expr26 + expr29)
        wave_Bz := (expr31 + expr32)
        wave_alpha := (expr34 + expr35)
        wave_beta_x := (expr37 + expr38)
        wave_beta_y := (expr40 + expr41)
        wave_beta_z := (expr43 + expr44)
      }
    wave2 :=
      {
        wave_Dx := (expr2 - expr12)
        wave_Dy := (expr14 - expr18)
        wave_Dz := (expr20 - expr21)
        wave_Bx := (expr23 - expr24)
        wave_By := (expr26 - expr29)
        wave_Bz := (expr31 - expr32)
        wave_alpha := (expr34 - expr35)
        wave_beta_x := (expr37 - expr38)
        wave_beta_y := (expr40 - expr41)
        wave_beta_z := (expr43 - expr44)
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
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
  let expr1 := (Dx_R - Dx_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (alpha_L * c)
  let expr4 := (-(expr3))
  let expr5 := (alpha_R * c)
  let expr6 := (-(expr5))
  let expr7 := (min (expr4 - beta_x_L) (expr6 - beta_x_R))
  let expr8 := (max (expr3 - beta_x_L) (expr5 - beta_x_R))
  let expr9 := (expr7 + expr8)
  let expr10 := (0 - 0)
  let expr11 := (expr8 - expr7)
  let expr12 := ((((1 / 2 : Real) * (expr9 * expr1)) - expr10) / expr11)
  let expr13 := (Dy_R - Dy_L)
  let expr14 := ((1 / 2 : Real) * expr13)
  let expr15 := (c * c)
  let expr16 := (expr15 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))))
  let expr17 := (expr15 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))))
  let expr18 := ((((1 / 2 : Real) * (expr9 * expr13)) - (expr16 - expr17)) / expr11)
  let expr19 := (Dz_R - Dz_L)
  let expr20 := ((1 / 2 : Real) * expr19)
  let expr21 := ((((1 / 2 : Real) * (expr9 * expr19)) - ((-((expr15 * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R
    * Dx_R)))))) - (-((expr15 * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))))))) / expr11)
  let expr22 := (Bx_R - Bx_L)
  let expr23 := ((1 / 2 : Real) * expr22)
  let expr24 := ((((1 / 2 : Real) * (expr9 * expr22)) - expr10) / expr11)
  let expr25 := (By_R - By_L)
  let expr26 := ((1 / 2 : Real) * expr25)
  let expr27 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)))
  let expr28 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))
  let expr29 := ((((1 / 2 : Real) * (expr9 * expr25)) - ((-(expr27)) - (-(expr28)))) / expr11)
  let expr30 := (Bz_R - Bz_L)
  let expr31 := ((1 / 2 : Real) * expr30)
  let expr32 := ((((1 / 2 : Real) * (expr9 * expr30)) - (((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) -
    ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))))) / expr11)
  let expr33 := (alpha_R - alpha_L)
  let expr34 := ((1 / 2 : Real) * expr33)
  let expr35 := ((((1 / 2 : Real) * (expr9 * expr33)) - expr10) / expr11)
  let expr36 := (beta_x_R - beta_x_L)
  let expr37 := ((1 / 2 : Real) * expr36)
  let expr38 := ((((1 / 2 : Real) * (expr9 * expr36)) - expr10) / expr11)
  let expr39 := (beta_y_R - beta_y_L)
  let expr40 := ((1 / 2 : Real) * expr39)
  let expr41 := ((((1 / 2 : Real) * (expr9 * expr39)) - expr10) / expr11)
  let expr42 := (beta_z_R - beta_z_L)
  let expr43 := ((1 / 2 : Real) * expr42)
  let expr44 := ((((1 / 2 : Real) * (expr9 * expr42)) - expr10) / expr11)
  let expr45 := (min (expr4 - beta_y_L) (expr6 - beta_y_R))
  let expr46 := (max (expr3 - beta_y_L) (expr5 - beta_y_R))
  let expr47 := (expr45 + expr46)
  let expr48 := (expr46 - expr45)
  let expr49 := ((((1 / 2 : Real) * (expr47 * expr1)) - ((-(expr16)) - (-(expr17)))) / expr48)
  let expr50 := ((((1 / 2 : Real) * (expr47 * expr13)) - expr10) / expr48)
  let expr51 := ((((1 / 2 : Real) * (expr47 * expr19)) - ((expr15 * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R *
    Dy_R)))) - (expr15 * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))))) / expr48)
  let expr52 := ((((1 / 2 : Real) * (expr47 * expr22)) - (expr27 - expr28)) / expr48)
  let expr53 := ((((1 / 2 : Real) * (expr47 * expr25)) - expr10) / expr48)
  let expr54 := ((((1 / 2 : Real) * (expr47 * expr30)) - ((-(((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R *
    By_R))))) - (-(((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))))))) / expr48)
  let expr55 := ((((1 / 2 : Real) * (expr47 * expr33)) - expr10) / expr48)
  let expr56 := ((((1 / 2 : Real) * (expr47 * expr36)) - expr10) / expr48)
  let expr57 := ((((1 / 2 : Real) * (expr47 * expr39)) - expr10) / expr48)
  let expr58 := ((((1 / 2 : Real) * (expr47 * expr42)) - expr10) / expr48)
  {
    wave1 :=
      {
        wave_Dx := (expr2 + expr49)
        wave_Dy := (expr14 + expr50)
        wave_Dz := (expr20 + expr51)
        wave_Bx := (expr23 + expr52)
        wave_By := (expr26 + expr53)
        wave_Bz := (expr31 + expr54)
        wave_alpha := (expr34 + expr55)
        wave_beta_x := (expr37 + expr56)
        wave_beta_y := (expr40 + expr57)
        wave_beta_z := (expr43 + expr58)
      }
    wave2 :=
      {
        wave_Dx := (expr2 - expr49)
        wave_Dy := (expr14 - expr50)
        wave_Dz := (expr20 - expr51)
        wave_Bx := (expr23 - expr52)
        wave_By := (expr26 - expr53)
        wave_Bz := (expr31 - expr54)
        wave_alpha := (expr34 - expr55)
        wave_beta_x := (expr37 - expr56)
        wave_beta_y := (expr40 - expr57)
        wave_beta_z := (expr43 - expr58)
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
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp

structure StateJump where
  jump_Dx : Real
  jump_Dy : Real
  jump_Dz : Real
  jump_Bx : Real
  jump_By : Real
  jump_Bz : Real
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
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)

theorem yWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((yStateJumpExprs UL UR).jump_Dx = (yWaveSumExprs CL CR UL UR P).wave_sum_Dx) ∧
    ((yStateJumpExprs UL UR).jump_Dy = (yWaveSumExprs CL CR UL UR P).wave_sum_Dy) ∧
    ((yStateJumpExprs UL UR).jump_Dz = (yWaveSumExprs CL CR UL UR P).wave_sum_Dz) ∧
    ((yStateJumpExprs UL UR).jump_Bx = (yWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((yStateJumpExprs UL UR).jump_By = (yWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((yStateJumpExprs UL UR).jump_Bz = (yWaveSumExprs CL CR UL UR P).wave_sum_Bz) ∧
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
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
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
  let alpha_L := UL.alpha
  let alpha_R := UR.alpha
  let beta_x_L := UL.beta_x
  let beta_x_R := UR.beta_x
  let beta_y_L := UL.beta_y
  let beta_y_R := UR.beta_y
  let beta_z_L := UL.beta_z
  let beta_z_R := UR.beta_z
  let c := P.c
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
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftFluctuationExprs C C U U P).fluctuation_Dx) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Dy) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Dz) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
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
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_Dx) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Dy) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Dz) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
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
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightFluctuationExprs C C U U P).fluctuation_Dx) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Dy) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Dz) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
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
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

structure FluxJump where
  flux_jump_Dx : Real
  flux_jump_Dy : Real
  flux_jump_Dz : Real
  flux_jump_Bx : Real
  flux_jump_By : Real
  flux_jump_Bz : Real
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
      let alpha_L := UL.alpha
      let alpha_R := UR.alpha
      let beta_x_L := UL.beta_x
      let beta_x_R := UR.beta_x
      let beta_y_L := UL.beta_y
      let beta_y_R := UR.beta_y
      let beta_z_L := UL.beta_z
      let beta_z_R := UR.beta_z
      let c := P.c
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
      let alpha_L := UL.alpha
      let alpha_R := UR.alpha
      let beta_x_L := UL.beta_x
      let beta_x_R := UR.beta_x
      let beta_y_L := UL.beta_y
      let beta_y_R := UR.beta_y
      let beta_z_L := UL.beta_z
      let beta_z_R := UR.beta_z
      let c := P.c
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

end gr_maxwell_2d_hll

namespace gr_maxwell_2d_p1_modal_dg

open gr_maxwell_2d

structure ModalState where
  dg_state_Dx_0 : Real
  dg_state_Dx_1 : Real
  dg_state_Dx_2 : Real
  dg_state_Dx_3 : Real
  dg_state_Dy_0 : Real
  dg_state_Dy_1 : Real
  dg_state_Dy_2 : Real
  dg_state_Dy_3 : Real
  dg_state_Dz_0 : Real
  dg_state_Dz_1 : Real
  dg_state_Dz_2 : Real
  dg_state_Dz_3 : Real
  dg_state_Bx_0 : Real
  dg_state_Bx_1 : Real
  dg_state_Bx_2 : Real
  dg_state_Bx_3 : Real
  dg_state_By_0 : Real
  dg_state_By_1 : Real
  dg_state_By_2 : Real
  dg_state_By_3 : Real
  dg_state_Bz_0 : Real
  dg_state_Bz_1 : Real
  dg_state_Bz_2 : Real
  dg_state_Bz_3 : Real
  dg_state_alpha_0 : Real
  dg_state_alpha_1 : Real
  dg_state_alpha_2 : Real
  dg_state_alpha_3 : Real
  dg_state_beta_x_0 : Real
  dg_state_beta_x_1 : Real
  dg_state_beta_x_2 : Real
  dg_state_beta_x_3 : Real
  dg_state_beta_y_0 : Real
  dg_state_beta_y_1 : Real
  dg_state_beta_y_2 : Real
  dg_state_beta_y_3 : Real
  dg_state_beta_z_0 : Real
  dg_state_beta_z_1 : Real
  dg_state_beta_z_2 : Real
  dg_state_beta_z_3 : Real

structure ModalBasis where
  dg_basis_0 : Real
  dg_basis_1 : Real

structure ModalBasis2D where
  xModalBasis : ModalBasis
  yModalBasis : ModalBasis

noncomputable def xModalBasisExprs (xi : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := xi
  }

noncomputable def yModalBasisExprs (eta : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := eta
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
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let c := P.c
  {
    dg_reconstruction_Dx := ((Dx_0 - Dx_1) + (eta * (Dx_2 - Dx_3)))
    dg_reconstruction_Dy := ((Dy_0 - Dy_1) + (eta * (Dy_2 - Dy_3)))
    dg_reconstruction_Dz := ((Dz_0 - Dz_1) + (eta * (Dz_2 - Dz_3)))
    dg_reconstruction_Bx := ((Bx_0 - Bx_1) + (eta * (Bx_2 - Bx_3)))
    dg_reconstruction_By := ((By_0 - By_1) + (eta * (By_2 - By_3)))
    dg_reconstruction_Bz := ((Bz_0 - Bz_1) + (eta * (Bz_2 - Bz_3)))
    dg_reconstruction_alpha := ((alpha_0 - alpha_1) + (eta * (alpha_2 - alpha_3)))
    dg_reconstruction_beta_x := ((beta_x_0 - beta_x_1) + (eta * (beta_x_2 - beta_x_3)))
    dg_reconstruction_beta_y := ((beta_y_0 - beta_y_1) + (eta * (beta_y_2 - beta_y_3)))
    dg_reconstruction_beta_z := ((beta_z_0 - beta_z_1) + (eta * (beta_z_2 - beta_z_3)))
  }

noncomputable def yLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let c := P.c
  {
    dg_reconstruction_Dx := ((Dx_0 - Dx_2) + (xi * (Dx_1 - Dx_3)))
    dg_reconstruction_Dy := ((Dy_0 - Dy_2) + (xi * (Dy_1 - Dy_3)))
    dg_reconstruction_Dz := ((Dz_0 - Dz_2) + (xi * (Dz_1 - Dz_3)))
    dg_reconstruction_Bx := ((Bx_0 - Bx_2) + (xi * (Bx_1 - Bx_3)))
    dg_reconstruction_By := ((By_0 - By_2) + (xi * (By_1 - By_3)))
    dg_reconstruction_Bz := ((Bz_0 - Bz_2) + (xi * (Bz_1 - Bz_3)))
    dg_reconstruction_alpha := ((alpha_0 - alpha_2) + (xi * (alpha_1 - alpha_3)))
    dg_reconstruction_beta_x := ((beta_x_0 - beta_x_2) + (xi * (beta_x_1 - beta_x_3)))
    dg_reconstruction_beta_y := ((beta_y_0 - beta_y_2) + (xi * (beta_y_1 - beta_y_3)))
    dg_reconstruction_beta_z := ((beta_z_0 - beta_z_2) + (xi * (beta_z_1 - beta_z_3)))
  }

noncomputable def xRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let c := P.c
  {
    dg_reconstruction_Dx := ((Dx_0 + Dx_1) + (eta * (Dx_2 + Dx_3)))
    dg_reconstruction_Dy := ((Dy_0 + Dy_1) + (eta * (Dy_2 + Dy_3)))
    dg_reconstruction_Dz := ((Dz_0 + Dz_1) + (eta * (Dz_2 + Dz_3)))
    dg_reconstruction_Bx := ((Bx_0 + Bx_1) + (eta * (Bx_2 + Bx_3)))
    dg_reconstruction_By := ((By_0 + By_1) + (eta * (By_2 + By_3)))
    dg_reconstruction_Bz := ((Bz_0 + Bz_1) + (eta * (Bz_2 + Bz_3)))
    dg_reconstruction_alpha := ((alpha_0 + alpha_1) + (eta * (alpha_2 + alpha_3)))
    dg_reconstruction_beta_x := ((beta_x_0 + beta_x_1) + (eta * (beta_x_2 + beta_x_3)))
    dg_reconstruction_beta_y := ((beta_y_0 + beta_y_1) + (eta * (beta_y_2 + beta_y_3)))
    dg_reconstruction_beta_z := ((beta_z_0 + beta_z_1) + (eta * (beta_z_2 + beta_z_3)))
  }

noncomputable def yRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let c := P.c
  {
    dg_reconstruction_Dx := ((Dx_0 + Dx_2) + (xi * (Dx_1 + Dx_3)))
    dg_reconstruction_Dy := ((Dy_0 + Dy_2) + (xi * (Dy_1 + Dy_3)))
    dg_reconstruction_Dz := ((Dz_0 + Dz_2) + (xi * (Dz_1 + Dz_3)))
    dg_reconstruction_Bx := ((Bx_0 + Bx_2) + (xi * (Bx_1 + Bx_3)))
    dg_reconstruction_By := ((By_0 + By_2) + (xi * (By_1 + By_3)))
    dg_reconstruction_Bz := ((Bz_0 + Bz_2) + (xi * (Bz_1 + Bz_3)))
    dg_reconstruction_alpha := ((alpha_0 + alpha_2) + (xi * (alpha_1 + alpha_3)))
    dg_reconstruction_beta_x := ((beta_x_0 + beta_x_2) + (xi * (beta_x_1 + beta_x_3)))
    dg_reconstruction_beta_y := ((beta_y_0 + beta_y_2) + (xi * (beta_y_1 + beta_y_3)))
    dg_reconstruction_beta_z := ((beta_z_0 + beta_z_2) + (xi * (beta_z_1 + beta_z_3)))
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
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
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
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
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
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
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
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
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
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := D
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := D
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := D
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := D
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := D
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := D
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := D
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D ∧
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
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := D
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := D
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := D
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := D
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := D
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := D
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := D
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := D
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := D
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := D
        dg_state_beta_z_3 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D ∧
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
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := D
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := D
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := D
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := D
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := D
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := D
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := D
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D ∧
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
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := D
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := D
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := D
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := D
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := D
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := D
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := D
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := D
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := D
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := D
        dg_state_beta_z_3 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dx) = U.Dx + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dy) = U.Dy + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Dz) = U.Dz + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D ∧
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
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

structure VolumeIntegral where
  dg_volume_integral_Dx_0 : Real
  dg_volume_integral_Dx_1 : Real
  dg_volume_integral_Dx_2 : Real
  dg_volume_integral_Dx_3 : Real
  dg_volume_integral_Dy_0 : Real
  dg_volume_integral_Dy_1 : Real
  dg_volume_integral_Dy_2 : Real
  dg_volume_integral_Dy_3 : Real
  dg_volume_integral_Dz_0 : Real
  dg_volume_integral_Dz_1 : Real
  dg_volume_integral_Dz_2 : Real
  dg_volume_integral_Dz_3 : Real
  dg_volume_integral_Bx_0 : Real
  dg_volume_integral_Bx_1 : Real
  dg_volume_integral_Bx_2 : Real
  dg_volume_integral_Bx_3 : Real
  dg_volume_integral_By_0 : Real
  dg_volume_integral_By_1 : Real
  dg_volume_integral_By_2 : Real
  dg_volume_integral_By_3 : Real
  dg_volume_integral_Bz_0 : Real
  dg_volume_integral_Bz_1 : Real
  dg_volume_integral_Bz_2 : Real
  dg_volume_integral_Bz_3 : Real
  dg_volume_integral_alpha_0 : Real
  dg_volume_integral_alpha_1 : Real
  dg_volume_integral_alpha_2 : Real
  dg_volume_integral_alpha_3 : Real
  dg_volume_integral_beta_x_0 : Real
  dg_volume_integral_beta_x_1 : Real
  dg_volume_integral_beta_x_2 : Real
  dg_volume_integral_beta_x_3 : Real
  dg_volume_integral_beta_y_0 : Real
  dg_volume_integral_beta_y_1 : Real
  dg_volume_integral_beta_y_2 : Real
  dg_volume_integral_beta_y_3 : Real
  dg_volume_integral_beta_z_0 : Real
  dg_volume_integral_beta_z_1 : Real
  dg_volume_integral_beta_z_2 : Real
  dg_volume_integral_beta_z_3 : Real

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
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let c := P.c
  let expr1 := (0 + 0)
  let expr2 := ((expr1 + 0) + 0)
  let expr3 := (c * c)
  let expr4 := (1 / (Real.sqrt 3))
  let expr5 := (expr4 * alpha_1)
  let expr6 := (alpha_0 + (-1 * expr5))
  let expr7 := (expr4 * alpha_2)
  let expr8 := (-1 * expr7)
  let expr9 := (1 / 3)
  let expr10 := (expr9 * alpha_3)
  let expr11 := (1 * expr10)
  let expr12 := ((expr6 + expr8) + expr11)
  let expr13 := (expr4 * Bz_1)
  let expr14 := (Bz_0 + (-1 * expr13))
  let expr15 := (expr4 * Bz_2)
  let expr16 := (-1 * expr15)
  let expr17 := (expr9 * Bz_3)
  let expr18 := (1 * expr17)
  let expr19 := ((expr14 + expr16) + expr18)
  let expr20 := (expr4 * beta_x_1)
  let expr21 := (beta_x_0 + (-1 * expr20))
  let expr22 := (expr4 * beta_x_2)
  let expr23 := (-1 * expr22)
  let expr24 := (expr9 * beta_x_3)
  let expr25 := (1 * expr24)
  let expr26 := ((expr21 + expr23) + expr25)
  let expr27 := (expr4 * Dy_1)
  let expr28 := (Dy_0 + (-1 * expr27))
  let expr29 := (expr4 * Dy_2)
  let expr30 := (-1 * expr29)
  let expr31 := (expr9 * Dy_3)
  let expr32 := (1 * expr31)
  let expr33 := ((expr28 + expr30) + expr32)
  let expr34 := (expr4 * beta_y_1)
  let expr35 := (beta_y_0 + (-1 * expr34))
  let expr36 := (expr4 * beta_y_2)
  let expr37 := (-1 * expr36)
  let expr38 := (expr9 * beta_y_3)
  let expr39 := (1 * expr38)
  let expr40 := ((expr35 + expr37) + expr39)
  let expr41 := (expr4 * Dx_1)
  let expr42 := (Dx_0 + (-1 * expr41))
  let expr43 := (expr4 * Dx_2)
  let expr44 := (-1 * expr43)
  let expr45 := (expr9 * Dx_3)
  let expr46 := (1 * expr45)
  let expr47 := ((expr42 + expr44) + expr46)
  let expr48 := (expr3 * ((expr12 * expr19) - ((expr26 * expr33) - (expr40 * expr47))))
  let expr49 := (alpha_0 + (1 * expr5))
  let expr50 := (-1 * expr10)
  let expr51 := ((expr49 + expr8) + expr50)
  let expr52 := (Bz_0 + (1 * expr13))
  let expr53 := (-1 * expr17)
  let expr54 := ((expr52 + expr16) + expr53)
  let expr55 := (beta_x_0 + (1 * expr20))
  let expr56 := (-1 * expr24)
  let expr57 := ((expr55 + expr23) + expr56)
  let expr58 := (Dy_0 + (1 * expr27))
  let expr59 := (-1 * expr31)
  let expr60 := ((expr58 + expr30) + expr59)
  let expr61 := (beta_y_0 + (1 * expr34))
  let expr62 := (-1 * expr38)
  let expr63 := ((expr61 + expr37) + expr62)
  let expr64 := (Dx_0 + (1 * expr41))
  let expr65 := (-1 * expr45)
  let expr66 := ((expr64 + expr44) + expr65)
  let expr67 := (expr3 * ((expr51 * expr54) - ((expr57 * expr60) - (expr63 * expr66))))
  let expr68 := (expr48 + expr67)
  let expr69 := (1 * expr7)
  let expr70 := ((expr6 + expr69) + expr50)
  let expr71 := (1 * expr15)
  let expr72 := ((expr14 + expr71) + expr53)
  let expr73 := (1 * expr22)
  let expr74 := ((expr21 + expr73) + expr56)
  let expr75 := (1 * expr29)
  let expr76 := ((expr28 + expr75) + expr59)
  let expr77 := (1 * expr36)
  let expr78 := ((expr35 + expr77) + expr62)
  let expr79 := (1 * expr43)
  let expr80 := ((expr42 + expr79) + expr65)
  let expr81 := (expr3 * ((expr70 * expr72) - ((expr74 * expr76) - (expr78 * expr80))))
  let expr82 := ((expr49 + expr69) + expr11)
  let expr83 := ((expr52 + expr71) + expr18)
  let expr84 := ((expr55 + expr73) + expr25)
  let expr85 := ((expr58 + expr75) + expr32)
  let expr86 := ((expr61 + expr77) + expr39)
  let expr87 := ((expr64 + expr79) + expr46)
  let expr88 := (expr3 * ((expr82 * expr83) - ((expr84 * expr85) - (expr86 * expr87))))
  let expr89 := (expr4 * By_1)
  let expr90 := (By_0 + (-1 * expr89))
  let expr91 := (expr4 * By_2)
  let expr92 := (-1 * expr91)
  let expr93 := (expr9 * By_3)
  let expr94 := (1 * expr93)
  let expr95 := ((expr90 + expr92) + expr94)
  let expr96 := (expr4 * Dz_1)
  let expr97 := (Dz_0 + (-1 * expr96))
  let expr98 := (expr4 * Dz_2)
  let expr99 := (-1 * expr98)
  let expr100 := (expr9 * Dz_3)
  let expr101 := (1 * expr100)
  let expr102 := ((expr97 + expr99) + expr101)
  let expr103 := (expr4 * beta_z_1)
  let expr104 := (beta_z_0 + (-1 * expr103))
  let expr105 := (expr4 * beta_z_2)
  let expr106 := (-1 * expr105)
  let expr107 := (expr9 * beta_z_3)
  let expr108 := (1 * expr107)
  let expr109 := ((expr104 + expr106) + expr108)
  let expr110 := (By_0 + (1 * expr89))
  let expr111 := (-1 * expr93)
  let expr112 := ((expr110 + expr92) + expr111)
  let expr113 := (Dz_0 + (1 * expr96))
  let expr114 := (-1 * expr100)
  let expr115 := ((expr113 + expr99) + expr114)
  let expr116 := (beta_z_0 + (1 * expr103))
  let expr117 := (-1 * expr107)
  let expr118 := ((expr116 + expr106) + expr117)
  let expr119 := ((-((expr3 * ((expr12 * expr95) + ((expr26 * expr102) - (expr109 * expr47)))))) + (-((expr3 * ((expr51
    * expr112) + ((expr57 * expr115) - (expr118 * expr66)))))))
  let expr120 := (1 * expr91)
  let expr121 := ((expr90 + expr120) + expr111)
  let expr122 := (1 * expr98)
  let expr123 := ((expr97 + expr122) + expr114)
  let expr124 := (1 * expr105)
  let expr125 := ((expr104 + expr124) + expr117)
  let expr126 := (-((expr3 * ((expr70 * expr121) + ((expr74 * expr123) - (expr125 * expr80))))))
  let expr127 := ((expr110 + expr120) + expr94)
  let expr128 := ((expr113 + expr122) + expr101)
  let expr129 := ((expr116 + expr124) + expr108)
  let expr130 := (-((expr3 * ((expr82 * expr127) + ((expr84 * expr128) - (expr129 * expr87))))))
  let expr131 := (expr4 * Bx_1)
  let expr132 := (Bx_0 + (-1 * expr131))
  let expr133 := (expr4 * Bx_2)
  let expr134 := (-1 * expr133)
  let expr135 := (expr9 * Bx_3)
  let expr136 := (1 * expr135)
  let expr137 := ((expr132 + expr134) + expr136)
  let expr138 := ((expr12 * expr102) + ((expr26 * expr95) - (expr40 * expr137)))
  let expr139 := (Bx_0 + (1 * expr131))
  let expr140 := (-1 * expr135)
  let expr141 := ((expr139 + expr134) + expr140)
  let expr142 := ((expr51 * expr115) + ((expr57 * expr112) - (expr63 * expr141)))
  let expr143 := ((-(expr138)) + (-(expr142)))
  let expr144 := (1 * expr133)
  let expr145 := ((expr132 + expr144) + expr140)
  let expr146 := ((expr70 * expr123) + ((expr74 * expr121) - (expr78 * expr145)))
  let expr147 := (-(expr146))
  let expr148 := ((expr139 + expr144) + expr136)
  let expr149 := ((expr82 * expr128) + ((expr84 * expr127) - (expr86 * expr148)))
  let expr150 := (-(expr149))
  let expr151 := (((expr12 * expr33) - ((expr26 * expr19) - (expr109 * expr137))) + ((expr51 * expr60) - ((expr57 *
    expr54) - (expr118 * expr141))))
  let expr152 := ((expr70 * expr76) - ((expr74 * expr72) - (expr125 * expr145)))
  let expr153 := ((expr82 * expr85) - ((expr84 * expr83) - (expr129 * expr148)))
  let expr154 := (expr4 * (expr1 - expr1))
  let expr155 := (-(expr48))
  let expr156 := (-(expr67))
  let expr157 := (-(expr81))
  let expr158 := (-(expr88))
  let expr159 := (expr3 * ((expr12 * expr137) - ((expr40 * expr102) - (expr109 * expr33))))
  let expr160 := (expr3 * ((expr51 * expr141) - ((expr63 * expr115) - (expr118 * expr60))))
  let expr161 := (expr3 * ((expr70 * expr145) - ((expr78 * expr123) - (expr125 * expr76))))
  let expr162 := (expr3 * ((expr82 * expr148) - ((expr86 * expr128) - (expr129 * expr85))))
  let expr163 := (-(((expr12 * expr47) + ((expr40 * expr19) - (expr109 * expr95)))))
  let expr164 := (-(((expr51 * expr66) + ((expr63 * expr54) - (expr118 * expr112)))))
  let expr165 := (-(((expr70 * expr80) + ((expr78 * expr72) - (expr125 * expr121)))))
  let expr166 := (-(((expr82 * expr87) + ((expr86 * expr83) - (expr129 * expr127)))))
  {
    dg_volume_integral_Dx_0 := 0
    dg_volume_integral_Dx_1 := expr2
    dg_volume_integral_Dx_2 := 0
    dg_volume_integral_Dx_3 := expr154
    dg_volume_integral_Dy_0 := 0
    dg_volume_integral_Dy_1 := ((expr68 + expr81) + expr88)
    dg_volume_integral_Dy_2 := 0
    dg_volume_integral_Dy_3 := (expr4 * ((expr81 + expr88) - expr68))
    dg_volume_integral_Dz_0 := 0
    dg_volume_integral_Dz_1 := ((expr119 + expr126) + expr130)
    dg_volume_integral_Dz_2 := 0
    dg_volume_integral_Dz_3 := (expr4 * ((expr126 + expr130) - expr119))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := expr2
    dg_volume_integral_Bx_2 := 0
    dg_volume_integral_Bx_3 := expr154
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := ((expr143 + expr147) + expr150)
    dg_volume_integral_By_2 := 0
    dg_volume_integral_By_3 := (expr4 * ((expr147 + expr150) - expr143))
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := ((expr151 + expr152) + expr153)
    dg_volume_integral_Bz_2 := 0
    dg_volume_integral_Bz_3 := (expr4 * ((expr152 + expr153) - expr151))
    dg_volume_integral_alpha_0 := 0
    dg_volume_integral_alpha_1 := expr2
    dg_volume_integral_alpha_2 := 0
    dg_volume_integral_alpha_3 := expr154
    dg_volume_integral_beta_x_0 := 0
    dg_volume_integral_beta_x_1 := expr2
    dg_volume_integral_beta_x_2 := 0
    dg_volume_integral_beta_x_3 := expr154
    dg_volume_integral_beta_y_0 := 0
    dg_volume_integral_beta_y_1 := expr2
    dg_volume_integral_beta_y_2 := 0
    dg_volume_integral_beta_y_3 := expr154
    dg_volume_integral_beta_z_0 := 0
    dg_volume_integral_beta_z_1 := expr2
    dg_volume_integral_beta_z_2 := 0
    dg_volume_integral_beta_z_3 := expr154
  }

noncomputable def yVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let y := C.y
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dx_3 := U_DG.dg_state_Dx_3
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dy_3 := U_DG.dg_state_Dy_3
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Dz_3 := U_DG.dg_state_Dz_3
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let alpha_3 := U_DG.dg_state_alpha_3
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_x_3 := U_DG.dg_state_beta_x_3
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_y_3 := U_DG.dg_state_beta_y_3
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let beta_z_3 := U_DG.dg_state_beta_z_3
  let c := P.c
  let expr1 := (0 + 0)
  let expr2 := ((expr1 + 0) + 0)
  let expr3 := (c * c)
  let expr4 := (1 / (Real.sqrt 3))
  let expr5 := (expr4 * alpha_1)
  let expr6 := (alpha_0 + (-1 * expr5))
  let expr7 := (expr4 * alpha_2)
  let expr8 := (-1 * expr7)
  let expr9 := (1 / 3)
  let expr10 := (expr9 * alpha_3)
  let expr11 := (1 * expr10)
  let expr12 := ((expr6 + expr8) + expr11)
  let expr13 := (expr4 * Bz_1)
  let expr14 := (Bz_0 + (-1 * expr13))
  let expr15 := (expr4 * Bz_2)
  let expr16 := (-1 * expr15)
  let expr17 := (expr9 * Bz_3)
  let expr18 := (1 * expr17)
  let expr19 := ((expr14 + expr16) + expr18)
  let expr20 := (expr4 * beta_x_1)
  let expr21 := (beta_x_0 + (-1 * expr20))
  let expr22 := (expr4 * beta_x_2)
  let expr23 := (-1 * expr22)
  let expr24 := (expr9 * beta_x_3)
  let expr25 := (1 * expr24)
  let expr26 := ((expr21 + expr23) + expr25)
  let expr27 := (expr4 * Dy_1)
  let expr28 := (Dy_0 + (-1 * expr27))
  let expr29 := (expr4 * Dy_2)
  let expr30 := (-1 * expr29)
  let expr31 := (expr9 * Dy_3)
  let expr32 := (1 * expr31)
  let expr33 := ((expr28 + expr30) + expr32)
  let expr34 := (expr4 * beta_y_1)
  let expr35 := (beta_y_0 + (-1 * expr34))
  let expr36 := (expr4 * beta_y_2)
  let expr37 := (-1 * expr36)
  let expr38 := (expr9 * beta_y_3)
  let expr39 := (1 * expr38)
  let expr40 := ((expr35 + expr37) + expr39)
  let expr41 := (expr4 * Dx_1)
  let expr42 := (Dx_0 + (-1 * expr41))
  let expr43 := (expr4 * Dx_2)
  let expr44 := (-1 * expr43)
  let expr45 := (expr9 * Dx_3)
  let expr46 := (1 * expr45)
  let expr47 := ((expr42 + expr44) + expr46)
  let expr48 := (expr3 * ((expr12 * expr19) - ((expr26 * expr33) - (expr40 * expr47))))
  let expr49 := (alpha_0 + (1 * expr5))
  let expr50 := (-1 * expr10)
  let expr51 := ((expr49 + expr8) + expr50)
  let expr52 := (Bz_0 + (1 * expr13))
  let expr53 := (-1 * expr17)
  let expr54 := ((expr52 + expr16) + expr53)
  let expr55 := (beta_x_0 + (1 * expr20))
  let expr56 := (-1 * expr24)
  let expr57 := ((expr55 + expr23) + expr56)
  let expr58 := (Dy_0 + (1 * expr27))
  let expr59 := (-1 * expr31)
  let expr60 := ((expr58 + expr30) + expr59)
  let expr61 := (beta_y_0 + (1 * expr34))
  let expr62 := (-1 * expr38)
  let expr63 := ((expr61 + expr37) + expr62)
  let expr64 := (Dx_0 + (1 * expr41))
  let expr65 := (-1 * expr45)
  let expr66 := ((expr64 + expr44) + expr65)
  let expr67 := (expr3 * ((expr51 * expr54) - ((expr57 * expr60) - (expr63 * expr66))))
  let expr68 := (expr48 + expr67)
  let expr69 := (1 * expr7)
  let expr70 := ((expr6 + expr69) + expr50)
  let expr71 := (1 * expr15)
  let expr72 := ((expr14 + expr71) + expr53)
  let expr73 := (1 * expr22)
  let expr74 := ((expr21 + expr73) + expr56)
  let expr75 := (1 * expr29)
  let expr76 := ((expr28 + expr75) + expr59)
  let expr77 := (1 * expr36)
  let expr78 := ((expr35 + expr77) + expr62)
  let expr79 := (1 * expr43)
  let expr80 := ((expr42 + expr79) + expr65)
  let expr81 := (expr3 * ((expr70 * expr72) - ((expr74 * expr76) - (expr78 * expr80))))
  let expr82 := ((expr49 + expr69) + expr11)
  let expr83 := ((expr52 + expr71) + expr18)
  let expr84 := ((expr55 + expr73) + expr25)
  let expr85 := ((expr58 + expr75) + expr32)
  let expr86 := ((expr61 + expr77) + expr39)
  let expr87 := ((expr64 + expr79) + expr46)
  let expr88 := (expr3 * ((expr82 * expr83) - ((expr84 * expr85) - (expr86 * expr87))))
  let expr89 := (expr4 * By_1)
  let expr90 := (By_0 + (-1 * expr89))
  let expr91 := (expr4 * By_2)
  let expr92 := (-1 * expr91)
  let expr93 := (expr9 * By_3)
  let expr94 := (1 * expr93)
  let expr95 := ((expr90 + expr92) + expr94)
  let expr96 := (expr4 * Dz_1)
  let expr97 := (Dz_0 + (-1 * expr96))
  let expr98 := (expr4 * Dz_2)
  let expr99 := (-1 * expr98)
  let expr100 := (expr9 * Dz_3)
  let expr101 := (1 * expr100)
  let expr102 := ((expr97 + expr99) + expr101)
  let expr103 := (expr4 * beta_z_1)
  let expr104 := (beta_z_0 + (-1 * expr103))
  let expr105 := (expr4 * beta_z_2)
  let expr106 := (-1 * expr105)
  let expr107 := (expr9 * beta_z_3)
  let expr108 := (1 * expr107)
  let expr109 := ((expr104 + expr106) + expr108)
  let expr110 := (By_0 + (1 * expr89))
  let expr111 := (-1 * expr93)
  let expr112 := ((expr110 + expr92) + expr111)
  let expr113 := (Dz_0 + (1 * expr96))
  let expr114 := (-1 * expr100)
  let expr115 := ((expr113 + expr99) + expr114)
  let expr116 := (beta_z_0 + (1 * expr103))
  let expr117 := (-1 * expr107)
  let expr118 := ((expr116 + expr106) + expr117)
  let expr119 := ((-((expr3 * ((expr12 * expr95) + ((expr26 * expr102) - (expr109 * expr47)))))) + (-((expr3 * ((expr51
    * expr112) + ((expr57 * expr115) - (expr118 * expr66)))))))
  let expr120 := (1 * expr91)
  let expr121 := ((expr90 + expr120) + expr111)
  let expr122 := (1 * expr98)
  let expr123 := ((expr97 + expr122) + expr114)
  let expr124 := (1 * expr105)
  let expr125 := ((expr104 + expr124) + expr117)
  let expr126 := (-((expr3 * ((expr70 * expr121) + ((expr74 * expr123) - (expr125 * expr80))))))
  let expr127 := ((expr110 + expr120) + expr94)
  let expr128 := ((expr113 + expr122) + expr101)
  let expr129 := ((expr116 + expr124) + expr108)
  let expr130 := (-((expr3 * ((expr82 * expr127) + ((expr84 * expr128) - (expr129 * expr87))))))
  let expr131 := (expr4 * Bx_1)
  let expr132 := (Bx_0 + (-1 * expr131))
  let expr133 := (expr4 * Bx_2)
  let expr134 := (-1 * expr133)
  let expr135 := (expr9 * Bx_3)
  let expr136 := (1 * expr135)
  let expr137 := ((expr132 + expr134) + expr136)
  let expr138 := ((expr12 * expr102) + ((expr26 * expr95) - (expr40 * expr137)))
  let expr139 := (Bx_0 + (1 * expr131))
  let expr140 := (-1 * expr135)
  let expr141 := ((expr139 + expr134) + expr140)
  let expr142 := ((expr51 * expr115) + ((expr57 * expr112) - (expr63 * expr141)))
  let expr143 := ((-(expr138)) + (-(expr142)))
  let expr144 := (1 * expr133)
  let expr145 := ((expr132 + expr144) + expr140)
  let expr146 := ((expr70 * expr123) + ((expr74 * expr121) - (expr78 * expr145)))
  let expr147 := (-(expr146))
  let expr148 := ((expr139 + expr144) + expr136)
  let expr149 := ((expr82 * expr128) + ((expr84 * expr127) - (expr86 * expr148)))
  let expr150 := (-(expr149))
  let expr151 := (((expr12 * expr33) - ((expr26 * expr19) - (expr109 * expr137))) + ((expr51 * expr60) - ((expr57 *
    expr54) - (expr118 * expr141))))
  let expr152 := ((expr70 * expr76) - ((expr74 * expr72) - (expr125 * expr145)))
  let expr153 := ((expr82 * expr85) - ((expr84 * expr83) - (expr129 * expr148)))
  let expr154 := (expr4 * (expr1 - expr1))
  let expr155 := (-(expr48))
  let expr156 := (-(expr67))
  let expr157 := (-(expr81))
  let expr158 := (-(expr88))
  let expr159 := (expr3 * ((expr12 * expr137) - ((expr40 * expr102) - (expr109 * expr33))))
  let expr160 := (expr3 * ((expr51 * expr141) - ((expr63 * expr115) - (expr118 * expr60))))
  let expr161 := (expr3 * ((expr70 * expr145) - ((expr78 * expr123) - (expr125 * expr76))))
  let expr162 := (expr3 * ((expr82 * expr148) - ((expr86 * expr128) - (expr129 * expr85))))
  let expr163 := (-(((expr12 * expr47) + ((expr40 * expr19) - (expr109 * expr95)))))
  let expr164 := (-(((expr51 * expr66) + ((expr63 * expr54) - (expr118 * expr112)))))
  let expr165 := (-(((expr70 * expr80) + ((expr78 * expr72) - (expr125 * expr121)))))
  let expr166 := (-(((expr82 * expr87) + ((expr86 * expr83) - (expr129 * expr127)))))
  {
    dg_volume_integral_Dx_0 := 0
    dg_volume_integral_Dx_1 := 0
    dg_volume_integral_Dx_2 := (((expr155 + expr156) + expr157) + expr158)
    dg_volume_integral_Dx_3 := (expr4 * ((expr156 + expr158) - (expr155 + expr157)))
    dg_volume_integral_Dy_0 := 0
    dg_volume_integral_Dy_1 := 0
    dg_volume_integral_Dy_2 := expr2
    dg_volume_integral_Dy_3 := expr154
    dg_volume_integral_Dz_0 := 0
    dg_volume_integral_Dz_1 := 0
    dg_volume_integral_Dz_2 := (((expr159 + expr160) + expr161) + expr162)
    dg_volume_integral_Dz_3 := (expr4 * ((expr160 + expr162) - (expr159 + expr161)))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := 0
    dg_volume_integral_Bx_2 := (((expr138 + expr142) + expr146) + expr149)
    dg_volume_integral_Bx_3 := (expr4 * ((expr142 + expr149) - (expr138 + expr146)))
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := 0
    dg_volume_integral_By_2 := expr2
    dg_volume_integral_By_3 := expr154
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := 0
    dg_volume_integral_Bz_2 := (((expr163 + expr164) + expr165) + expr166)
    dg_volume_integral_Bz_3 := (expr4 * ((expr164 + expr166) - (expr163 + expr165)))
    dg_volume_integral_alpha_0 := 0
    dg_volume_integral_alpha_1 := 0
    dg_volume_integral_alpha_2 := expr2
    dg_volume_integral_alpha_3 := expr154
    dg_volume_integral_beta_x_0 := 0
    dg_volume_integral_beta_x_1 := 0
    dg_volume_integral_beta_x_2 := expr2
    dg_volume_integral_beta_x_3 := expr154
    dg_volume_integral_beta_y_0 := 0
    dg_volume_integral_beta_y_1 := 0
    dg_volume_integral_beta_y_2 := expr2
    dg_volume_integral_beta_y_3 := expr154
    dg_volume_integral_beta_z_0 := 0
    dg_volume_integral_beta_z_1 := 0
    dg_volume_integral_beta_z_2 := expr2
    dg_volume_integral_beta_z_3 := expr154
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
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dx_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dy_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dz_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 ∧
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
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp

theorem yVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dx_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dy_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dz_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 ∧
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
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp

theorem xVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dx_1) = 4 * (xFluxExprs C P U).flux_Dx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dy_1) = 4 * (xFluxExprs C P U).flux_Dy ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dz_1) = 4 * (xFluxExprs C P U).flux_Dz ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_1) = 4 * (xFluxExprs C P U).flux_Bx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_1) = 4 * (xFluxExprs C P U).flux_By ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_1) = 4 * (xFluxExprs C P U).flux_Bz ∧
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
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp

theorem yVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dx_3 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dy_3 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Dz_3 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_alpha_3 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_x_3 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_y_3 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
        dg_state_beta_z_3 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dx_2) = 4 * (yFluxExprs C P U).flux_Dx ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dy_2) = 4 * (yFluxExprs C P U).flux_Dy ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Dz_2) = 4 * (yFluxExprs C P U).flux_Dz ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_2) = 4 * (yFluxExprs C P U).flux_Bx ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_2) = 4 * (yFluxExprs C P U).flux_By ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_2) = 4 * (yFluxExprs C P U).flux_Bz ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_alpha_2) = 4 * (yFluxExprs C P U).flux_alpha ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_x_2) = 4 * (yFluxExprs C P U).flux_beta_x ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_y_2) = 4 * (yFluxExprs C P U).flux_beta_y ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_z_2) = 4 * (yFluxExprs C P U).flux_beta_z := by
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

end gr_maxwell_2d_p1_modal_dg

  namespace gr_maxwell_2d_ssp_rk3

open gr_maxwell_2d

structure Stage where
  stage_Dx : Real
  stage_Dy : Real
  stage_Dz : Real
  stage_Bx : Real
  stage_By : Real
  stage_Bz : Real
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
  {
    stage1 :=
      {
        stage_Dx := (Dx0 + (dt * Dx0_rhs))
        stage_Dy := (Dy0 + (dt * Dy0_rhs))
        stage_Dz := (Dz0 + (dt * Dz0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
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
  {
    stage1 :=
      {
        stage_Dx := (Dx0 + (dt * Dx0_rhs))
        stage_Dy := (Dy0 + (dt * Dy0_rhs))
        stage_Dz := (Dz0 + (dt * Dz0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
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
  {
    stage1 :=
      {
        stage_Dx := (Dx0 + (dt * Dx0_rhs))
        stage_Dy := (Dy0 + (dt * Dy0_rhs))
        stage_Dz := (Dz0 + (dt * Dz0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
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
  . simp [sourceStageFamilyExprs] <;> ring_nf

end gr_maxwell_2d_ssp_rk3