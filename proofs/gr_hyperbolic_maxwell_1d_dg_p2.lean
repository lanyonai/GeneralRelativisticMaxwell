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

namespace gr_hyperbolic_maxwell_1d

structure Coordinates where
  x : Real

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

structure Fluxes1D where
  xFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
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
  {
    flux_Dx := (expr1 * (chi * phi))
    flux_Dy := (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))))
    flux_Dz := (-((expr1 * ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx))))))
    flux_Bx := (gamma * psi)
    flux_By := (-(((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)))))
    flux_Bz := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)))
    flux_phi := (chi * ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))))
    flux_psi := (expr1 * (gamma * ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)))))
    flux_alpha := 0
    flux_beta_x := 0
    flux_beta_y := 0
    flux_beta_z := 0
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes1D :=
  {
    xFlux := xFluxExprs C P U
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

structure WaveSpeedEstimate1D where
  xWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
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
  let expr5 := ((-(expr1)) - beta_x)
  {
    mu1 := (-(expr3))
    mu2 := expr3
    mu3 := (-(expr4))
    mu4 := expr4
    mu5 := expr5
    mu6 := expr5
    mu7 := expr2
    mu8 := expr2
    mu9 := 0
    mu10 := 0
    mu11 := 0
    mu12 := 0
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate1D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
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

structure FluxJacobians1D where
  xFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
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

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians1D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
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

structure FluxJacobianEigendecomposition1D where
  xFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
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
  let expr5 := ((-(expr1)) - beta_x)
  {
    lambda1 := (-(expr3))
    lambda2 := expr3
    lambda3 := (-(expr4))
    lambda4 := expr4
    lambda5 := expr5
    lambda6 := expr5
    lambda7 := expr2
    lambda8 := expr2
    lambda9 := 0
    lambda10 := 0
    lambda11 := 0
    lambda12 := 0
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition1D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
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

structure DiffusiveFluxes1D where
  xDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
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

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes1D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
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

end gr_hyperbolic_maxwell_1d

namespace gr_hyperbolic_maxwell_1d_hll_p2_modal_dg

open gr_hyperbolic_maxwell_1d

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

structure Waves1D where
  xWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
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
  let expr4 := (alpha_R * c)
  let expr5 := (min ((-(expr3)) - beta_x_L) ((-(expr4)) - beta_x_R))
  let expr6 := (max (expr3 - beta_x_L) (expr4 - beta_x_R))
  let expr7 := (expr5 + expr6)
  let expr8 := (c * c)
  let expr9 := (expr6 - expr5)
  let expr10 := ((((1 / 2 : Real) * (expr7 * expr1)) - ((expr8 * (chi * phi_R)) - (expr8 * (chi * phi_L)))) / expr9)
  let expr11 := (Dy_R - Dy_L)
  let expr12 := ((1 / 2 : Real) * expr11)
  let expr13 := ((((1 / 2 : Real) * (expr7 * expr11)) - ((expr8 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R *
    Dx_R)))) - (expr8 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))))) / expr9)
  let expr14 := (Dz_R - Dz_L)
  let expr15 := ((1 / 2 : Real) * expr14)
  let expr16 := ((((1 / 2 : Real) * (expr7 * expr14)) - ((-((expr8 * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R
    * Dx_R)))))) - (-((expr8 * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))))))) / expr9)
  let expr17 := (Bx_R - Bx_L)
  let expr18 := ((1 / 2 : Real) * expr17)
  let expr19 := ((((1 / 2 : Real) * (expr7 * expr17)) - ((gamma * psi_R) - (gamma * psi_L))) / expr9)
  let expr20 := (By_R - By_L)
  let expr21 := ((1 / 2 : Real) * expr20)
  let expr22 := ((((1 / 2 : Real) * (expr7 * expr20)) - ((-(((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R *
    Bx_R))))) - (-(((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))))))) / expr9)
  let expr23 := (Bz_R - Bz_L)
  let expr24 := ((1 / 2 : Real) * expr23)
  let expr25 := ((((1 / 2 : Real) * (expr7 * expr23)) - (((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) -
    ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))))) / expr9)
  let expr26 := (phi_R - phi_L)
  let expr27 := ((1 / 2 : Real) * expr26)
  let expr28 := ((((1 / 2 : Real) * (expr7 * expr26)) - ((chi * ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R *
    By_R)))) - (chi * ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))))) / expr9)
  let expr29 := (psi_R - psi_L)
  let expr30 := ((1 / 2 : Real) * expr29)
  let expr31 := ((((1 / 2 : Real) * (expr7 * expr29)) - ((expr8 * (gamma * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) -
    (beta_z_R * Dy_R))))) - (expr8 * (gamma * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L))))))) / expr9)
  let expr32 := (alpha_R - alpha_L)
  let expr33 := ((1 / 2 : Real) * expr32)
  let expr34 := (0 - 0)
  let expr35 := ((((1 / 2 : Real) * (expr7 * expr32)) - expr34) / expr9)
  let expr36 := (beta_x_R - beta_x_L)
  let expr37 := ((1 / 2 : Real) * expr36)
  let expr38 := ((((1 / 2 : Real) * (expr7 * expr36)) - expr34) / expr9)
  let expr39 := (beta_y_R - beta_y_L)
  let expr40 := ((1 / 2 : Real) * expr39)
  let expr41 := ((((1 / 2 : Real) * (expr7 * expr39)) - expr34) / expr9)
  let expr42 := (beta_z_R - beta_z_L)
  let expr43 := ((1 / 2 : Real) * expr42)
  let expr44 := ((((1 / 2 : Real) * (expr7 * expr42)) - expr34) / expr9)
  {
    wave1 :=
      {
        wave_Dx := (expr2 + expr10)
        wave_Dy := (expr12 + expr13)
        wave_Dz := (expr15 + expr16)
        wave_Bx := (expr18 + expr19)
        wave_By := (expr21 + expr22)
        wave_Bz := (expr24 + expr25)
        wave_phi := (expr27 + expr28)
        wave_psi := (expr30 + expr31)
        wave_alpha := (expr33 + expr35)
        wave_beta_x := (expr37 + expr38)
        wave_beta_y := (expr40 + expr41)
        wave_beta_z := (expr43 + expr44)
      }
    wave2 :=
      {
        wave_Dx := (expr2 - expr10)
        wave_Dy := (expr12 - expr13)
        wave_Dz := (expr15 - expr16)
        wave_Bx := (expr18 - expr19)
        wave_By := (expr21 - expr22)
        wave_Bz := (expr24 - expr25)
        wave_phi := (expr27 - expr28)
        wave_psi := (expr30 - expr31)
        wave_alpha := (expr33 - expr35)
        wave_beta_x := (expr37 - expr38)
        wave_beta_y := (expr40 - expr41)
        wave_beta_z := (expr43 - expr44)
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves1D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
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

structure StateJumps1D where
  xStateJump : StateJump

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

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps1D :=
  {
    xStateJump := xStateJumpExprs UL UR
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

structure WaveSums1D where
  xWaveSum : WaveSum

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

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums1D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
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

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds1D where
  xSpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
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
  let expr2 := (alpha_R * c)
  {
    speed1 := (min ((-(expr1)) - beta_x_L) ((-(expr2)) - beta_x_R))
    speed2 := (max (expr1 - beta_x_L) (expr2 - beta_x_R))
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds1D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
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

structure Fluctuations1D where
  xFluctuation : Fluctuation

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

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations1D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations1D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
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

structure FluxJumps1D where
  xFluxJump : FluxJump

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

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps1D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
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

structure FluctuationSums1D where
  xFluctuationSum : FluctuationSum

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

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums1D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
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
      let expr2 := (alpha_R * c)
      ((max (expr1 - beta_x_L) (expr2 - beta_x_R)) - (min ((-(expr1)) - beta_x_L) ((-(expr2)) - beta_x_R)) ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Dx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dx) ∧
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

end gr_hyperbolic_maxwell_1d_hll_p2_modal_dg

namespace gr_hyperbolic_maxwell_1d_p2_modal_dg_gr_hyperbolic_maxwell_1d

open gr_hyperbolic_maxwell_1d

structure ModalState where
  dg_state_Dx_0 : Real
  dg_state_Dx_1 : Real
  dg_state_Dx_2 : Real
  dg_state_Dy_0 : Real
  dg_state_Dy_1 : Real
  dg_state_Dy_2 : Real
  dg_state_Dz_0 : Real
  dg_state_Dz_1 : Real
  dg_state_Dz_2 : Real
  dg_state_Bx_0 : Real
  dg_state_Bx_1 : Real
  dg_state_Bx_2 : Real
  dg_state_By_0 : Real
  dg_state_By_1 : Real
  dg_state_By_2 : Real
  dg_state_Bz_0 : Real
  dg_state_Bz_1 : Real
  dg_state_Bz_2 : Real
  dg_state_phi_0 : Real
  dg_state_phi_1 : Real
  dg_state_phi_2 : Real
  dg_state_psi_0 : Real
  dg_state_psi_1 : Real
  dg_state_psi_2 : Real
  dg_state_alpha_0 : Real
  dg_state_alpha_1 : Real
  dg_state_alpha_2 : Real
  dg_state_beta_x_0 : Real
  dg_state_beta_x_1 : Real
  dg_state_beta_x_2 : Real
  dg_state_beta_y_0 : Real
  dg_state_beta_y_1 : Real
  dg_state_beta_y_2 : Real
  dg_state_beta_z_0 : Real
  dg_state_beta_z_1 : Real
  dg_state_beta_z_2 : Real

structure ModalBasis where
  dg_basis_0 : Real
  dg_basis_1 : Real
  dg_basis_2 : Real

structure ModalBasis1D where
  xModalBasis : ModalBasis

noncomputable def xModalBasisExprs (xi : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := xi
    dg_basis_2 := ((1 / 2 : Real) * ((3 * xi * xi) - 1))
  }

noncomputable def modalBasis (xi : Real) : ModalBasis1D :=
  {
    xModalBasis := xModalBasisExprs xi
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

structure ModalReconstruction1D where
  xModalReconstruction : ModalReconstruction

noncomputable def xLeftModalReconstructionExprs (xi : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Dx := ((Dx_0 - Dx_1) + Dx_2)
    dg_reconstruction_Dy := ((Dy_0 - Dy_1) + Dy_2)
    dg_reconstruction_Dz := ((Dz_0 - Dz_1) + Dz_2)
    dg_reconstruction_Bx := ((Bx_0 - Bx_1) + Bx_2)
    dg_reconstruction_By := ((By_0 - By_1) + By_2)
    dg_reconstruction_Bz := ((Bz_0 - Bz_1) + Bz_2)
    dg_reconstruction_phi := ((phi_0 - phi_1) + phi_2)
    dg_reconstruction_psi := ((psi_0 - psi_1) + psi_2)
    dg_reconstruction_alpha := ((alpha_0 - alpha_1) + alpha_2)
    dg_reconstruction_beta_x := ((beta_x_0 - beta_x_1) + beta_x_2)
    dg_reconstruction_beta_y := ((beta_y_0 - beta_y_1) + beta_y_2)
    dg_reconstruction_beta_z := ((beta_z_0 - beta_z_1) + beta_z_2)
  }

noncomputable def xRightModalReconstructionExprs (xi : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Dx := ((Dx_0 + Dx_1) + Dx_2)
    dg_reconstruction_Dy := ((Dy_0 + Dy_1) + Dy_2)
    dg_reconstruction_Dz := ((Dz_0 + Dz_1) + Dz_2)
    dg_reconstruction_Bx := ((Bx_0 + Bx_1) + Bx_2)
    dg_reconstruction_By := ((By_0 + By_1) + By_2)
    dg_reconstruction_Bz := ((Bz_0 + Bz_1) + Bz_2)
    dg_reconstruction_phi := ((phi_0 + phi_1) + phi_2)
    dg_reconstruction_psi := ((psi_0 + psi_1) + psi_2)
    dg_reconstruction_alpha := ((alpha_0 + alpha_1) + alpha_2)
    dg_reconstruction_beta_x := ((beta_x_0 + beta_x_1) + beta_x_2)
    dg_reconstruction_beta_y := ((beta_y_0 + beta_y_1) + beta_y_2)
    dg_reconstruction_beta_z := ((beta_z_0 + beta_z_1) + beta_z_2)
  }

noncomputable def leftModalReconstruction (xi : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction1D :=
  {
    xModalReconstruction := xLeftModalReconstructionExprs xi C P U_DG
  }

noncomputable def rightModalReconstruction (xi : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction1D :=
  {
    xModalReconstruction := xRightModalReconstructionExprs xi C P U_DG
  }

theorem xLeftModalReconstructionConsistent (xi : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
      }
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_psi) = U.psi ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_alpha) = U.alpha ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_x) = U.beta_x ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_y) = U.beta_y ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_z) = U.beta_z := by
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

theorem xRightModalReconstructionConsistent (xi : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
      }
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dx) = U.Dx ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dy) = U.Dy ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dz) = U.Dz ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_psi) = U.psi ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_alpha) = U.alpha ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_x) = U.beta_x ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_y) = U.beta_y ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_z) = U.beta_z := by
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

theorem xLeftModalReconstructionLinearityPreservation (xi : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := D
        dg_state_Dx_2 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := D
        dg_state_Dy_2 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := D
        dg_state_Dz_2 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := D
        dg_state_phi_2 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := D
        dg_state_psi_2 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := D
        dg_state_alpha_2 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := D
        dg_state_beta_x_2 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := D
        dg_state_beta_y_2 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := D
        dg_state_beta_z_2 := 0
      }
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dx) = U.Dx - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dy) = U.Dy - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dz) = U.Dz - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_Bz) = U.Bz - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_phi) = U.phi - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_psi) = U.psi - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_alpha) = U.alpha - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_x) = U.beta_x - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_y) = U.beta_y - D ∧
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_z) = U.beta_z - D := by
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

theorem xRightModalReconstructionLinearityPreservation (xi : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := D
        dg_state_Dx_2 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := D
        dg_state_Dy_2 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := D
        dg_state_Dz_2 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := D
        dg_state_phi_2 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := D
        dg_state_psi_2 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := D
        dg_state_alpha_2 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := D
        dg_state_beta_x_2 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := D
        dg_state_beta_y_2 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := D
        dg_state_beta_z_2 := 0
      }
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dx) = U.Dx + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dy) = U.Dy + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Dz) = U.Dz + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_Bz) = U.Bz + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_phi) = U.phi + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_psi) = U.psi + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_alpha) = U.alpha + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_x) = U.beta_x + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_y) = U.beta_y + D ∧
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_beta_z) = U.beta_z + D := by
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

structure VolumeIntegral where
  dg_volume_integral_Dx_0 : Real
  dg_volume_integral_Dx_1 : Real
  dg_volume_integral_Dx_2 : Real
  dg_volume_integral_Dy_0 : Real
  dg_volume_integral_Dy_1 : Real
  dg_volume_integral_Dy_2 : Real
  dg_volume_integral_Dz_0 : Real
  dg_volume_integral_Dz_1 : Real
  dg_volume_integral_Dz_2 : Real
  dg_volume_integral_Bx_0 : Real
  dg_volume_integral_Bx_1 : Real
  dg_volume_integral_Bx_2 : Real
  dg_volume_integral_By_0 : Real
  dg_volume_integral_By_1 : Real
  dg_volume_integral_By_2 : Real
  dg_volume_integral_Bz_0 : Real
  dg_volume_integral_Bz_1 : Real
  dg_volume_integral_Bz_2 : Real
  dg_volume_integral_phi_0 : Real
  dg_volume_integral_phi_1 : Real
  dg_volume_integral_phi_2 : Real
  dg_volume_integral_psi_0 : Real
  dg_volume_integral_psi_1 : Real
  dg_volume_integral_psi_2 : Real
  dg_volume_integral_alpha_0 : Real
  dg_volume_integral_alpha_1 : Real
  dg_volume_integral_alpha_2 : Real
  dg_volume_integral_beta_x_0 : Real
  dg_volume_integral_beta_x_1 : Real
  dg_volume_integral_beta_x_2 : Real
  dg_volume_integral_beta_y_0 : Real
  dg_volume_integral_beta_y_1 : Real
  dg_volume_integral_beta_y_2 : Real
  dg_volume_integral_beta_z_0 : Real
  dg_volume_integral_beta_z_1 : Real
  dg_volume_integral_beta_z_2 : Real

structure VolumeIntegral1D where
  xVolumeIntegral : VolumeIntegral

noncomputable def xVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let Dx_0 := U_DG.dg_state_Dx_0
  let Dx_1 := U_DG.dg_state_Dx_1
  let Dx_2 := U_DG.dg_state_Dx_2
  let Dy_0 := U_DG.dg_state_Dy_0
  let Dy_1 := U_DG.dg_state_Dy_1
  let Dy_2 := U_DG.dg_state_Dy_2
  let Dz_0 := U_DG.dg_state_Dz_0
  let Dz_1 := U_DG.dg_state_Dz_1
  let Dz_2 := U_DG.dg_state_Dz_2
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let alpha_0 := U_DG.dg_state_alpha_0
  let alpha_1 := U_DG.dg_state_alpha_1
  let alpha_2 := U_DG.dg_state_alpha_2
  let beta_x_0 := U_DG.dg_state_beta_x_0
  let beta_x_1 := U_DG.dg_state_beta_x_1
  let beta_x_2 := U_DG.dg_state_beta_x_2
  let beta_y_0 := U_DG.dg_state_beta_y_0
  let beta_y_1 := U_DG.dg_state_beta_y_1
  let beta_y_2 := U_DG.dg_state_beta_y_2
  let beta_z_0 := U_DG.dg_state_beta_z_0
  let beta_z_1 := U_DG.dg_state_beta_z_1
  let beta_z_2 := U_DG.dg_state_beta_z_2
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (5 / 9)
  let expr2 := (c * c)
  let expr3 := (Real.sqrt (3 / 5))
  let expr4 := (expr3 * phi_1)
  let expr5 := ((2 / 5 : Real) * phi_2)
  let expr6 := (expr2 * (chi * ((phi_0 - expr4) + expr5)))
  let expr7 := (8 / 9)
  let expr8 := (expr2 * (chi * ((phi_0 + expr4) + expr5)))
  let expr9 := (expr3 * alpha_1)
  let expr10 := ((2 / 5 : Real) * alpha_2)
  let expr11 := ((alpha_0 - expr9) + expr10)
  let expr12 := (expr3 * Bz_1)
  let expr13 := ((2 / 5 : Real) * Bz_2)
  let expr14 := ((Bz_0 - expr12) + expr13)
  let expr15 := (expr3 * beta_x_1)
  let expr16 := ((2 / 5 : Real) * beta_x_2)
  let expr17 := ((beta_x_0 - expr15) + expr16)
  let expr18 := (expr3 * Dy_1)
  let expr19 := ((2 / 5 : Real) * Dy_2)
  let expr20 := ((Dy_0 - expr18) + expr19)
  let expr21 := (expr3 * beta_y_1)
  let expr22 := ((2 / 5 : Real) * beta_y_2)
  let expr23 := ((beta_y_0 - expr21) + expr22)
  let expr24 := (expr3 * Dx_1)
  let expr25 := ((2 / 5 : Real) * Dx_2)
  let expr26 := ((Dx_0 - expr24) + expr25)
  let expr27 := (expr2 * ((expr11 * expr14) - ((expr17 * expr20) - (expr23 * expr26))))
  let expr28 := (alpha_0 - ((1 / 2 : Real) * alpha_2))
  let expr29 := (Bz_0 - ((1 / 2 : Real) * Bz_2))
  let expr30 := (beta_x_0 - ((1 / 2 : Real) * beta_x_2))
  let expr31 := (Dy_0 - ((1 / 2 : Real) * Dy_2))
  let expr32 := (beta_y_0 - ((1 / 2 : Real) * beta_y_2))
  let expr33 := (Dx_0 - ((1 / 2 : Real) * Dx_2))
  let expr34 := ((alpha_0 + expr9) + expr10)
  let expr35 := ((Bz_0 + expr12) + expr13)
  let expr36 := ((beta_x_0 + expr15) + expr16)
  let expr37 := ((Dy_0 + expr18) + expr19)
  let expr38 := ((beta_y_0 + expr21) + expr22)
  let expr39 := ((Dx_0 + expr24) + expr25)
  let expr40 := (expr2 * ((expr34 * expr35) - ((expr36 * expr37) - (expr38 * expr39))))
  let expr41 := (expr3 * By_1)
  let expr42 := ((2 / 5 : Real) * By_2)
  let expr43 := ((By_0 - expr41) + expr42)
  let expr44 := (expr3 * Dz_1)
  let expr45 := ((2 / 5 : Real) * Dz_2)
  let expr46 := ((Dz_0 - expr44) + expr45)
  let expr47 := (expr3 * beta_z_1)
  let expr48 := ((2 / 5 : Real) * beta_z_2)
  let expr49 := ((beta_z_0 - expr47) + expr48)
  let expr50 := (-((expr2 * ((expr11 * expr43) + ((expr17 * expr46) - (expr49 * expr26))))))
  let expr51 := (By_0 - ((1 / 2 : Real) * By_2))
  let expr52 := (Dz_0 - ((1 / 2 : Real) * Dz_2))
  let expr53 := (beta_z_0 - ((1 / 2 : Real) * beta_z_2))
  let expr54 := ((By_0 + expr41) + expr42)
  let expr55 := ((Dz_0 + expr44) + expr45)
  let expr56 := ((beta_z_0 + expr47) + expr48)
  let expr57 := (-((expr2 * ((expr34 * expr54) + ((expr36 * expr55) - (expr56 * expr39))))))
  let expr58 := (expr3 * psi_1)
  let expr59 := ((2 / 5 : Real) * psi_2)
  let expr60 := (gamma * ((psi_0 - expr58) + expr59))
  let expr61 := (gamma * ((psi_0 + expr58) + expr59))
  let expr62 := (expr3 * Bx_1)
  let expr63 := ((2 / 5 : Real) * Bx_2)
  let expr64 := ((Bx_0 - expr62) + expr63)
  let expr65 := (-(((expr11 * expr46) + ((expr17 * expr43) - (expr23 * expr64)))))
  let expr66 := (Bx_0 - ((1 / 2 : Real) * Bx_2))
  let expr67 := ((Bx_0 + expr62) + expr63)
  let expr68 := (-(((expr34 * expr55) + ((expr36 * expr54) - (expr38 * expr67)))))
  let expr69 := ((expr11 * expr20) - ((expr17 * expr14) - (expr49 * expr64)))
  let expr70 := ((expr34 * expr37) - ((expr36 * expr35) - (expr56 * expr67)))
  let expr71 := (chi * ((expr11 * expr26) + ((expr23 * expr14) - (expr49 * expr43))))
  let expr72 := (chi * ((expr34 * expr39) + ((expr38 * expr35) - (expr56 * expr54))))
  let expr73 := (expr2 * (gamma * ((expr11 * expr64) - ((expr23 * expr46) - (expr49 * expr20)))))
  let expr74 := (expr2 * (gamma * ((expr34 * expr67) - ((expr38 * expr55) - (expr56 * expr37)))))
  let expr75 := ((5 / 3) * expr3)
  {
    dg_volume_integral_Dx_0 := 0
    dg_volume_integral_Dx_1 := (((expr1 * expr6) + (expr7 * (expr2 * (chi * (phi_0 - ((1 / 2 : Real) * phi_2)))))) +
      (expr1 * expr8))
    dg_volume_integral_Dx_2 := (expr75 * (expr8 - expr6))
    dg_volume_integral_Dy_0 := 0
    dg_volume_integral_Dy_1 := (((expr1 * expr27) + (expr7 * (expr2 * ((expr28 * expr29) - ((expr30 * expr31) - (expr32
      * expr33)))))) + (expr1 * expr40))
    dg_volume_integral_Dy_2 := (expr75 * (expr40 - expr27))
    dg_volume_integral_Dz_0 := 0
    dg_volume_integral_Dz_1 := (((expr1 * expr50) + (expr7 * (-((expr2 * ((expr28 * expr51) + ((expr30 * expr52) -
      (expr53 * expr33)))))))) + (expr1 * expr57))
    dg_volume_integral_Dz_2 := (expr75 * (expr57 - expr50))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := (((expr1 * expr60) + (expr7 * (gamma * (psi_0 - ((1 / 2 : Real) * psi_2))))) + (expr1 *
      expr61))
    dg_volume_integral_Bx_2 := (expr75 * (expr61 - expr60))
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := (((expr1 * expr65) + (expr7 * (-(((expr28 * expr52) + ((expr30 * expr51) - (expr32 *
      expr66))))))) + (expr1 * expr68))
    dg_volume_integral_By_2 := (expr75 * (expr68 - expr65))
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := (((expr1 * expr69) + (expr7 * ((expr28 * expr31) - ((expr30 * expr29) - (expr53 *
      expr66))))) + (expr1 * expr70))
    dg_volume_integral_Bz_2 := (expr75 * (expr70 - expr69))
    dg_volume_integral_phi_0 := 0
    dg_volume_integral_phi_1 := (((expr1 * expr71) + (expr7 * (chi * ((expr28 * expr33) + ((expr32 * expr29) - (expr53 *
      expr51)))))) + (expr1 * expr72))
    dg_volume_integral_phi_2 := (expr75 * (expr72 - expr71))
    dg_volume_integral_psi_0 := 0
    dg_volume_integral_psi_1 := (((expr1 * expr73) + (expr7 * (expr2 * (gamma * ((expr28 * expr66) - ((expr32 * expr52)
      - (expr53 * expr31))))))) + (expr1 * expr74))
    dg_volume_integral_psi_2 := (expr75 * (expr74 - expr73))
    dg_volume_integral_alpha_0 := 0
    dg_volume_integral_alpha_1 := 0
    dg_volume_integral_alpha_2 := 0
    dg_volume_integral_beta_x_0 := 0
    dg_volume_integral_beta_x_1 := 0
    dg_volume_integral_beta_x_2 := 0
    dg_volume_integral_beta_y_0 := 0
    dg_volume_integral_beta_y_1 := 0
    dg_volume_integral_beta_y_2 := 0
    dg_volume_integral_beta_z_0 := 0
    dg_volume_integral_beta_z_1 := 0
    dg_volume_integral_beta_z_2 := 0
  }

noncomputable def volumeIntegrals (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral1D :=
  {
    xVolumeIntegral := xVolumeIntegralExprs C P U_DG
  }

theorem xVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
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

theorem xVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Dx_0 := U.Dx
        dg_state_Dx_1 := 0
        dg_state_Dx_2 := 0
        dg_state_Dy_0 := U.Dy
        dg_state_Dy_1 := 0
        dg_state_Dy_2 := 0
        dg_state_Dz_0 := U.Dz
        dg_state_Dz_1 := 0
        dg_state_Dz_2 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_alpha_0 := U.alpha
        dg_state_alpha_1 := 0
        dg_state_alpha_2 := 0
        dg_state_beta_x_0 := U.beta_x
        dg_state_beta_x_1 := 0
        dg_state_beta_x_2 := 0
        dg_state_beta_y_0 := U.beta_y
        dg_state_beta_y_1 := 0
        dg_state_beta_y_2 := 0
        dg_state_beta_z_0 := U.beta_z
        dg_state_beta_z_1 := 0
        dg_state_beta_z_2 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dx_1) = 2 * (xFluxExprs C P U).flux_Dx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dy_1) = 2 * (xFluxExprs C P U).flux_Dy ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Dz_1) = 2 * (xFluxExprs C P U).flux_Dz ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_1) = 2 * (xFluxExprs C P U).flux_Bx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_1) = 2 * (xFluxExprs C P U).flux_By ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_1) = 2 * (xFluxExprs C P U).flux_Bz ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_phi_1) = 2 * (xFluxExprs C P U).flux_phi ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_psi_1) = 2 * (xFluxExprs C P U).flux_psi ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_alpha_1) = 2 * (xFluxExprs C P U).flux_alpha ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_x_1) = 2 * (xFluxExprs C P U).flux_beta_x ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_y_1) = 2 * (xFluxExprs C P U).flux_beta_y ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_beta_z_1) = 2 * (xFluxExprs C P U).flux_beta_z := by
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

end gr_hyperbolic_maxwell_1d_p2_modal_dg_gr_hyperbolic_maxwell_1d

  namespace gr_hyperbolic_maxwell_1d_ssp_rk3

open gr_hyperbolic_maxwell_1d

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

structure Stages1D where
  xStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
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
    (P : Parameters) (dt : Real) : Stages1D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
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

end gr_hyperbolic_maxwell_1d_ssp_rk3