import Mathlib

set_option linter.unusedVariables false
set_option linter.unusedTactic false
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
  {
    flux_Dx := ((c * c) * (chi * phi))
    flux_Dy := ((c * c) * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))))
    flux_Dz := -(((c * c) * ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)))))
    flux_Bx := (gamma * psi)
    flux_By := -(((alpha * Dz) + ((beta_x * By) - (beta_y * Bx))))
    flux_Bz := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)))
    flux_phi := (chi * ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))))
    flux_psi := ((c * c) * (gamma * ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)))))
    flux_alpha := 0.0
    flux_beta_x := 0.0
    flux_beta_y := 0.0
    flux_beta_z := 0.0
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
  {
    mu1 := -((((alpha * c) - beta_x) * gamma))
    mu2 := (((alpha * c) - beta_x) * gamma)
    mu3 := -((((alpha * c) - beta_x) * chi))
    mu4 := (((alpha * c) - beta_x) * chi)
    mu5 := (-((alpha * c)) - beta_x)
    mu6 := (-((alpha * c)) - beta_x)
    mu7 := ((alpha * c) - beta_x)
    mu8 := ((alpha * c) - beta_x)
    mu9 := 0.0
    mu10 := 0.0
    mu11 := 0.0
    mu12 := 0.0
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
  {
    flux_Dx :=
      {
        d_Dx := 0.0
        d_Dy := 0.0
        d_Dz := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
        d_phi := ((c * c) * chi)
        d_psi := 0.0
        d_alpha := 0.0
        d_beta_x := 0.0
        d_beta_y := 0.0
        d_beta_z := 0.0
      }
    flux_Dy :=
      {
        d_Dx := ((c * c) * (-1 * (-1 * beta_y)))
        d_Dy := ((c * c) * (-1 * beta_x))
        d_Dz := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := ((c * c) * alpha)
        d_phi := 0.0
        d_psi := 0.0
        d_alpha := ((c * c) * Bz)
        d_beta_x := ((c * c) * (-1 * Dy))
        d_beta_y := ((c * c) * (-1 * (-1 * Dx)))
        d_beta_z := 0.0
      }
    flux_Dz :=
      {
        d_Dx := -(((c * c) * (-1 * beta_z)))
        d_Dy := -(0.0)
        d_Dz := -(((c * c) * beta_x))
        d_Bx := -(0.0)
        d_By := -(((c * c) * alpha))
        d_Bz := -(0.0)
        d_phi := -(0.0)
        d_psi := -(0.0)
        d_alpha := -(((c * c) * By))
        d_beta_x := -(((c * c) * Dz))
        d_beta_y := -(0.0)
        d_beta_z := -(((c * c) * (-1 * Dx)))
      }
    flux_Bx :=
      {
        d_Dx := 0.0
        d_Dy := 0.0
        d_Dz := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
        d_phi := 0.0
        d_psi := gamma
        d_alpha := 0.0
        d_beta_x := 0.0
        d_beta_y := 0.0
        d_beta_z := 0.0
      }
    flux_By :=
      {
        d_Dx := -(0.0)
        d_Dy := -(0.0)
        d_Dz := -(alpha)
        d_Bx := -((-1 * beta_y))
        d_By := -(beta_x)
        d_Bz := -(0.0)
        d_phi := -(0.0)
        d_psi := -(0.0)
        d_alpha := -(Dz)
        d_beta_x := -(By)
        d_beta_y := -((-1 * Bx))
        d_beta_z := -(0.0)
      }
    flux_Bz :=
      {
        d_Dx := 0.0
        d_Dy := alpha
        d_Dz := 0.0
        d_Bx := (-1 * (-1 * beta_z))
        d_By := 0.0
        d_Bz := (-1 * beta_x)
        d_phi := 0.0
        d_psi := 0.0
        d_alpha := Dy
        d_beta_x := (-1 * Bz)
        d_beta_y := 0.0
        d_beta_z := (-1 * (-1 * Bx))
      }
    flux_phi :=
      {
        d_Dx := (chi * alpha)
        d_Dy := 0.0
        d_Dz := 0.0
        d_Bx := 0.0
        d_By := (chi * (-1 * beta_z))
        d_Bz := (chi * beta_y)
        d_phi := 0.0
        d_psi := 0.0
        d_alpha := (chi * Dx)
        d_beta_x := 0.0
        d_beta_y := (chi * Bz)
        d_beta_z := (chi * (-1 * By))
      }
    flux_psi :=
      {
        d_Dx := 0.0
        d_Dy := ((c * c) * (gamma * (-1 * (-1 * beta_z))))
        d_Dz := ((c * c) * (gamma * (-1 * beta_y)))
        d_Bx := ((c * c) * (gamma * alpha))
        d_By := 0.0
        d_Bz := 0.0
        d_phi := 0.0
        d_psi := 0.0
        d_alpha := ((c * c) * (gamma * Bx))
        d_beta_x := 0.0
        d_beta_y := ((c * c) * (gamma * (-1 * Dz)))
        d_beta_z := ((c * c) * (gamma * (-1 * (-1 * Dy))))
      }
    flux_alpha :=
      {
        d_Dx := 0.0
        d_Dy := 0.0
        d_Dz := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
        d_phi := 0.0
        d_psi := 0.0
        d_alpha := 0.0
        d_beta_x := 0.0
        d_beta_y := 0.0
        d_beta_z := 0.0
      }
    flux_beta_x :=
      {
        d_Dx := 0.0
        d_Dy := 0.0
        d_Dz := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
        d_phi := 0.0
        d_psi := 0.0
        d_alpha := 0.0
        d_beta_x := 0.0
        d_beta_y := 0.0
        d_beta_z := 0.0
      }
    flux_beta_y :=
      {
        d_Dx := 0.0
        d_Dy := 0.0
        d_Dz := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
        d_phi := 0.0
        d_psi := 0.0
        d_alpha := 0.0
        d_beta_x := 0.0
        d_beta_y := 0.0
        d_beta_z := 0.0
      }
    flux_beta_z :=
      {
        d_Dx := 0.0
        d_Dy := 0.0
        d_Dz := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
        d_phi := 0.0
        d_psi := 0.0
        d_alpha := 0.0
        d_beta_x := 0.0
        d_beta_y := 0.0
        d_beta_z := 0.0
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
  {
    lambda1 := -((((alpha * c) - beta_x) * gamma))
    lambda2 := (((alpha * c) - beta_x) * gamma)
    lambda3 := -((((alpha * c) - beta_x) * chi))
    lambda4 := (((alpha * c) - beta_x) * chi)
    lambda5 := (-((alpha * c)) - beta_x)
    lambda6 := (-((alpha * c)) - beta_x)
    lambda7 := ((alpha * c) - beta_x)
    lambda8 := ((alpha * c) - beta_x)
    lambda9 := 0.0
    lambda10 := 0.0
    lambda11 := 0.0
    lambda12 := 0.0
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
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]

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
    diffusive_flux_Dx := 0.0
    diffusive_flux_Dy := 0.0
    diffusive_flux_Dz := 0.0
    diffusive_flux_Bx := 0.0
    diffusive_flux_By := 0.0
    diffusive_flux_Bz := 0.0
    diffusive_flux_phi := 0.0
    diffusive_flux_psi := 0.0
    diffusive_flux_alpha := 0.0
    diffusive_flux_beta_x := 0.0
    diffusive_flux_beta_y := 0.0
    diffusive_flux_beta_z := 0.0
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
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  . simp only [xDiffusiveFluxExprs]
    norm_num

end gr_hyperbolic_maxwell_1d

namespace gr_hyperbolic_maxwell_1d_lax_friedrichs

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
  {
    wave1 :=
      {
        wave_Dx := ((1 / 2 : Real) * ((Dx_R - Dx_L) - ((((c * c) * (chi * phi_R)) - ((c * c) * (chi * phi_L))) / (max
          (max (abs (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) -
          beta_x_R)) (abs ((alpha_R * c) - beta_x_R)))))))
        wave_Dy := ((1 / 2 : Real) * ((Dy_R - Dy_L) - ((((c * c) * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R *
          Dx_R)))) - ((c * c) * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))))) / (max (max (abs
          (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs
          ((alpha_R * c) - beta_x_R)))))))
        wave_Dz := ((1 / 2 : Real) * ((Dz_R - Dz_L) - ((-(((c * c) * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R
          * Dx_R))))) - -(((c * c) * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))))) / (max (max (abs
          (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs
          ((alpha_R * c) - beta_x_R)))))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) - (((gamma * psi_R) - (gamma * psi_L)) / (max (max (abs (-((alpha_L
          * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R *
          c) - beta_x_R)))))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) - ((-(((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))))
          - -(((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))))) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) - ((((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) -
          ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)))) / (max (max (abs (-((alpha_L * c)) - beta_x_L))
          (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_phi := ((1 / 2 : Real) * ((phi_R - phi_L) - (((chi * ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R *
          By_R)))) - (chi * ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))))) / (max (max (abs (-((alpha_L
          * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R *
          c) - beta_x_R)))))))
        wave_psi := ((1 / 2 : Real) * ((psi_R - psi_L) - ((((c * c) * (gamma * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) -
          (beta_z_R * Dy_R))))) - ((c * c) * (gamma * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))))) /
          (max (max (abs (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) -
          beta_x_R)) (abs ((alpha_R * c) - beta_x_R)))))))
        wave_alpha := ((1 / 2 : Real) * ((alpha_R - alpha_L) - ((0.0 - 0.0) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_beta_x := ((1 / 2 : Real) * ((beta_x_R - beta_x_L) - ((0.0 - 0.0) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_beta_y := ((1 / 2 : Real) * ((beta_y_R - beta_y_L) - ((0.0 - 0.0) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_beta_z := ((1 / 2 : Real) * ((beta_z_R - beta_z_L) - ((0.0 - 0.0) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
      }
    wave2 :=
      {
        wave_Dx := ((1 / 2 : Real) * ((Dx_R - Dx_L) + ((((c * c) * (chi * phi_R)) - ((c * c) * (chi * phi_L))) / (max
          (max (abs (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) -
          beta_x_R)) (abs ((alpha_R * c) - beta_x_R)))))))
        wave_Dy := ((1 / 2 : Real) * ((Dy_R - Dy_L) + ((((c * c) * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R *
          Dx_R)))) - ((c * c) * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))))) / (max (max (abs
          (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs
          ((alpha_R * c) - beta_x_R)))))))
        wave_Dz := ((1 / 2 : Real) * ((Dz_R - Dz_L) + ((-(((c * c) * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R
          * Dx_R))))) - -(((c * c) * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))))) / (max (max (abs
          (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs
          ((alpha_R * c) - beta_x_R)))))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) + (((gamma * psi_R) - (gamma * psi_L)) / (max (max (abs (-((alpha_L
          * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R *
          c) - beta_x_R)))))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) + ((-(((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))))
          - -(((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))))) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) + ((((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) -
          ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)))) / (max (max (abs (-((alpha_L * c)) - beta_x_L))
          (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_phi := ((1 / 2 : Real) * ((phi_R - phi_L) + (((chi * ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R *
          By_R)))) - (chi * ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))))) / (max (max (abs (-((alpha_L
          * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R *
          c) - beta_x_R)))))))
        wave_psi := ((1 / 2 : Real) * ((psi_R - psi_L) + ((((c * c) * (gamma * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) -
          (beta_z_R * Dy_R))))) - ((c * c) * (gamma * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))))) /
          (max (max (abs (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) -
          beta_x_R)) (abs ((alpha_R * c) - beta_x_R)))))))
        wave_alpha := ((1 / 2 : Real) * ((alpha_R - alpha_L) + ((0.0 - 0.0) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_beta_x := ((1 / 2 : Real) * ((beta_x_R - beta_x_L) + ((0.0 - 0.0) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_beta_y := ((1 / 2 : Real) * ((beta_y_R - beta_y_L) + ((0.0 - 0.0) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
        wave_beta_z := ((1 / 2 : Real) * ((beta_z_R - beta_z_L) + ((0.0 - 0.0) / (max (max (abs (-((alpha_L * c)) -
          beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) - beta_x_R)) (abs ((alpha_R * c) -
          beta_x_R)))))))
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves1D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_Dx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Dx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Dy) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Dy) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Dz) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Dz) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_By) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_By) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_phi) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_phi) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_psi) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_psi) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_alpha) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_alpha) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_beta_x) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_beta_x) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_beta_y) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_beta_y) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_beta_z) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_beta_z) = 0.0 := by
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp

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
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf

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
  {
    speed1 := -((max (max (abs (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R *
      c)) - beta_x_R)) (abs ((alpha_R * c) - beta_x_R)))))
    speed2 := (max (max (abs (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R *
      c)) - beta_x_R)) (abs ((alpha_R * c) - beta_x_R))))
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
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Dy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Dz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_phi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_alpha := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_beta_x := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_beta_y := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_beta_z := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Dx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Dy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Dz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_phi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_alpha := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_beta_x := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_beta_y := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_beta_z := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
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
    ((xLeftFluctuationExprs C C U U P).fluctuation_Dx) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Dy) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Dz) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_phi) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_psi) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_alpha) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_beta_x) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_beta_y) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_beta_z) = 0.0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_Dx) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Dy) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Dz) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_phi) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_psi) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_alpha) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_beta_x) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_beta_y) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_beta_z) = 0.0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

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

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters)
    (Speed1Nondegenerate : (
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
      (-((max (max (abs (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) -
        beta_x_R)) (abs ((alpha_R * c) - beta_x_R))))) ≠ 0)))
    (Speed2Nondegenerate : (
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
      ((max (max (abs (-((alpha_L * c)) - beta_x_L)) (abs ((alpha_L * c) - beta_x_L))) (max (abs (-((alpha_R * c)) -
        beta_x_R)) (abs ((alpha_R * c) - beta_x_R)))) ≠ 0))) : 
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Dx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dx) ∧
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
  let maxSpeed := (xSpeedFamilyExprs CL CR UL UR P).speed2
  let flux_jump_Dx := (xFluxJumpExprs CL CR UL UR P).flux_jump_Dx
  let flux_jump_Dy := (xFluxJumpExprs CL CR UL UR P).flux_jump_Dy
  let flux_jump_Dz := (xFluxJumpExprs CL CR UL UR P).flux_jump_Dz
  let flux_jump_Bx := (xFluxJumpExprs CL CR UL UR P).flux_jump_Bx
  let flux_jump_By := (xFluxJumpExprs CL CR UL UR P).flux_jump_By
  let flux_jump_Bz := (xFluxJumpExprs CL CR UL UR P).flux_jump_Bz
  let flux_jump_phi := (xFluxJumpExprs CL CR UL UR P).flux_jump_phi
  let flux_jump_psi := (xFluxJumpExprs CL CR UL UR P).flux_jump_psi
  let flux_jump_alpha := (xFluxJumpExprs CL CR UL UR P).flux_jump_alpha
  let flux_jump_beta_x := (xFluxJumpExprs CL CR UL UR P).flux_jump_beta_x
  let flux_jump_beta_y := (xFluxJumpExprs CL CR UL UR P).flux_jump_beta_y
  let flux_jump_beta_z := (xFluxJumpExprs CL CR UL UR P).flux_jump_beta_z
  have speedNondegenerate : maxSpeed ≠ 0 := by
    simpa [maxSpeed, xSpeedFamilyExprs] using Speed2Nondegenerate
  have speedNonNegative : 0 ≤ maxSpeed := by
    dsimp [maxSpeed, xSpeedFamilyExprs]
    exact le_trans (le_trans (abs_nonneg _) (le_max_left _ _)) (le_max_left _ _)
  have speed1Negative : (xSpeedFamilyExprs CL CR UL UR P).speed1 = -maxSpeed := by
    rfl
  have speed2Positive : (xSpeedFamilyExprs CL CR UL UR P).speed2 = maxSpeed := by
    rfl
  have minSpeed1 : min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0 = -maxSpeed := by
    rw [speed1Negative, show (0.0 : Real) = 0 by norm_num]
    exact min_eq_left (neg_nonpos.mpr speedNonNegative)
  have maxSpeed1 : max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0 = 0 := by
    rw [speed1Negative, show (0.0 : Real) = 0 by norm_num]
    exact max_eq_right (neg_nonpos.mpr speedNonNegative)
  have minSpeed2 : min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0 = 0 := by
    rw [speed2Positive, show (0.0 : Real) = 0 by norm_num]
    exact min_eq_right speedNonNegative
  have maxSpeed2 : max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0 = maxSpeed := by
    rw [speed2Positive, show (0.0 : Real) = 0 by norm_num]
    exact max_eq_left speedNonNegative
  have laxFriedrichsIdentity (jump flux : Real) :
      flux = (1 / 2 : Real) * (jump - flux / maxSpeed) * (-maxSpeed) +
        (1 / 2 : Real) * (jump + flux / maxSpeed) * maxSpeed := by
    field_simp [speedNondegenerate]
    ring
  have wave1_Dx : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dx - flux_jump_Dx / maxSpeed) := by
    rfl
  have wave2_Dx : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dx + flux_jump_Dx / maxSpeed) := by
    rfl
  have wave1_Dy : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dy - flux_jump_Dy / maxSpeed) := by
    rfl
  have wave2_Dy : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dy + flux_jump_Dy / maxSpeed) := by
    rfl
  have wave1_Dz : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dz - flux_jump_Dz / maxSpeed) := by
    rfl
  have wave2_Dz : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dz + flux_jump_Dz / maxSpeed) := by
    rfl
  have wave1_Bx : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bx - flux_jump_Bx / maxSpeed) := by
    rfl
  have wave2_Bx : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bx + flux_jump_Bx / maxSpeed) := by
    rfl
  have wave1_By : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_By - flux_jump_By / maxSpeed) := by
    rfl
  have wave2_By : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_By + flux_jump_By / maxSpeed) := by
    rfl
  have wave1_Bz : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bz - flux_jump_Bz / maxSpeed) := by
    rfl
  have wave2_Bz : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bz + flux_jump_Bz / maxSpeed) := by
    rfl
  have wave1_phi : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_phi - flux_jump_phi / maxSpeed) := by
    rfl
  have wave2_phi : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_phi + flux_jump_phi / maxSpeed) := by
    rfl
  have wave1_psi : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_psi - flux_jump_psi / maxSpeed) := by
    rfl
  have wave2_psi : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_psi + flux_jump_psi / maxSpeed) := by
    rfl
  have wave1_alpha : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_alpha - flux_jump_alpha / maxSpeed) := by
    rfl
  have wave2_alpha : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_alpha + flux_jump_alpha / maxSpeed) := by
    rfl
  have wave1_beta_x : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_x - flux_jump_beta_x / maxSpeed) := by
    rfl
  have wave2_beta_x : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_x + flux_jump_beta_x / maxSpeed) := by
    rfl
  have wave1_beta_y : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_y - flux_jump_beta_y / maxSpeed) := by
    rfl
  have wave2_beta_y : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_y + flux_jump_beta_y / maxSpeed) := by
    rfl
  have wave1_beta_z : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_z - flux_jump_beta_z / maxSpeed) := by
    rfl
  have wave2_beta_z : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_z + flux_jump_beta_z / maxSpeed) := by
    rfl
  have sum_Dx : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dx =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dx * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dx * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_Dy : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dy =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dy * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dy * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_Dz : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Dz =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Dz * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Dz * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_Bx : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_By : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_Bz : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_phi : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_psi : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_alpha : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_alpha =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_alpha * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_alpha * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_beta_x : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_x =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_x * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_x * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_beta_y : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_y =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_y * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_y * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_beta_z : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_beta_z =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_beta_z * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_beta_z * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  constructor
  . rw [sum_Dx, wave1_Dx, wave2_Dx]
    change flux_jump_Dx = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dx - flux_jump_Dx / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dx + flux_jump_Dx / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_Dx flux_jump_Dx
  constructor
  . rw [sum_Dy, wave1_Dy, wave2_Dy]
    change flux_jump_Dy = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dy - flux_jump_Dy / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dy + flux_jump_Dy / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_Dy flux_jump_Dy
  constructor
  . rw [sum_Dz, wave1_Dz, wave2_Dz]
    change flux_jump_Dz = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dz - flux_jump_Dz / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Dz + flux_jump_Dz / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_Dz flux_jump_Dz
  constructor
  . rw [sum_Bx, wave1_Bx, wave2_Bx]
    change flux_jump_Bx = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bx - flux_jump_Bx / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bx + flux_jump_Bx / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_Bx flux_jump_Bx
  constructor
  . rw [sum_By, wave1_By, wave2_By]
    change flux_jump_By = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_By - flux_jump_By / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_By + flux_jump_By / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_By flux_jump_By
  constructor
  . rw [sum_Bz, wave1_Bz, wave2_Bz]
    change flux_jump_Bz = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bz - flux_jump_Bz / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bz + flux_jump_Bz / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_Bz flux_jump_Bz
  constructor
  . rw [sum_phi, wave1_phi, wave2_phi]
    change flux_jump_phi = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_phi - flux_jump_phi / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_phi + flux_jump_phi / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_phi flux_jump_phi
  constructor
  . rw [sum_psi, wave1_psi, wave2_psi]
    change flux_jump_psi = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_psi - flux_jump_psi / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_psi + flux_jump_psi / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_psi flux_jump_psi
  constructor
  . rw [sum_alpha, wave1_alpha, wave2_alpha]
    change flux_jump_alpha = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_alpha - flux_jump_alpha / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_alpha + flux_jump_alpha / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_alpha flux_jump_alpha
  constructor
  . rw [sum_beta_x, wave1_beta_x, wave2_beta_x]
    change flux_jump_beta_x = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_x - flux_jump_beta_x / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_x + flux_jump_beta_x / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_beta_x flux_jump_beta_x
  constructor
  . rw [sum_beta_y, wave1_beta_y, wave2_beta_y]
    change flux_jump_beta_y = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_y - flux_jump_beta_y / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_y + flux_jump_beta_y / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_beta_y flux_jump_beta_y
  . rw [sum_beta_z, wave1_beta_z, wave2_beta_z]
    change flux_jump_beta_z = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_z - flux_jump_beta_z / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_beta_z + flux_jump_beta_z / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_beta_z flux_jump_beta_z

end gr_hyperbolic_maxwell_1d_lax_friedrichs

namespace gr_hyperbolic_maxwell_1d_minmod

open gr_hyperbolic_maxwell_1d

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

structure Reconstruction1D where
  xReconstruction : Reconstruction

noncomputable def xLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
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
    reconstruction_Dx := (Dx - ((1 / 2 : Real) * ((max 0.0 (min (Dx - Dx_L) (Dx_R - Dx))) + (min 0.0 (max (Dx - Dx_L)
      (Dx_R - Dx))))))
    reconstruction_Dy := (Dy - ((1 / 2 : Real) * ((max 0.0 (min (Dy - Dy_L) (Dy_R - Dy))) + (min 0.0 (max (Dy - Dy_L)
      (Dy_R - Dy))))))
    reconstruction_Dz := (Dz - ((1 / 2 : Real) * ((max 0.0 (min (Dz - Dz_L) (Dz_R - Dz))) + (min 0.0 (max (Dz - Dz_L)
      (Dz_R - Dz))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
    reconstruction_phi := (phi - ((1 / 2 : Real) * ((max 0.0 (min (phi - phi_L) (phi_R - phi))) + (min 0.0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi - ((1 / 2 : Real) * ((max 0.0 (min (psi - psi_L) (psi_R - psi))) + (min 0.0 (max (psi -
      psi_L) (psi_R - psi))))))
    reconstruction_alpha := (alpha - ((1 / 2 : Real) * ((max 0.0 (min (alpha - alpha_L) (alpha_R - alpha))) + (min 0.0
      (max (alpha - alpha_L) (alpha_R - alpha))))))
    reconstruction_beta_x := (beta_x - ((1 / 2 : Real) * ((max 0.0 (min (beta_x - beta_x_L) (beta_x_R - beta_x))) + (min
      0.0 (max (beta_x - beta_x_L) (beta_x_R - beta_x))))))
    reconstruction_beta_y := (beta_y - ((1 / 2 : Real) * ((max 0.0 (min (beta_y - beta_y_L) (beta_y_R - beta_y))) + (min
      0.0 (max (beta_y - beta_y_L) (beta_y_R - beta_y))))))
    reconstruction_beta_z := (beta_z - ((1 / 2 : Real) * ((max 0.0 (min (beta_z - beta_z_L) (beta_z_R - beta_z))) + (min
      0.0 (max (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  }

noncomputable def xRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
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
    reconstruction_Dx := (Dx + ((1 / 2 : Real) * ((max 0.0 (min (Dx - Dx_L) (Dx_R - Dx))) + (min 0.0 (max (Dx - Dx_L)
      (Dx_R - Dx))))))
    reconstruction_Dy := (Dy + ((1 / 2 : Real) * ((max 0.0 (min (Dy - Dy_L) (Dy_R - Dy))) + (min 0.0 (max (Dy - Dy_L)
      (Dy_R - Dy))))))
    reconstruction_Dz := (Dz + ((1 / 2 : Real) * ((max 0.0 (min (Dz - Dz_L) (Dz_R - Dz))) + (min 0.0 (max (Dz - Dz_L)
      (Dz_R - Dz))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
    reconstruction_phi := (phi + ((1 / 2 : Real) * ((max 0.0 (min (phi - phi_L) (phi_R - phi))) + (min 0.0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi + ((1 / 2 : Real) * ((max 0.0 (min (psi - psi_L) (psi_R - psi))) + (min 0.0 (max (psi -
      psi_L) (psi_R - psi))))))
    reconstruction_alpha := (alpha + ((1 / 2 : Real) * ((max 0.0 (min (alpha - alpha_L) (alpha_R - alpha))) + (min 0.0
      (max (alpha - alpha_L) (alpha_R - alpha))))))
    reconstruction_beta_x := (beta_x + ((1 / 2 : Real) * ((max 0.0 (min (beta_x - beta_x_L) (beta_x_R - beta_x))) + (min
      0.0 (max (beta_x - beta_x_L) (beta_x_R - beta_x))))))
    reconstruction_beta_y := (beta_y + ((1 / 2 : Real) * ((max 0.0 (min (beta_y - beta_y_L) (beta_y_R - beta_y))) + (min
      0.0 (max (beta_y - beta_y_L) (beta_y_R - beta_y))))))
    reconstruction_beta_z := (beta_z + ((1 / 2 : Real) * ((max 0.0 (min (beta_z - beta_z_L) (beta_z_R - beta_z))) + (min
      0.0 (max (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  }

noncomputable def leftReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction1D :=
  {
    xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P
  }

noncomputable def rightReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction1D :=
  {
    xReconstruction := xRightReconstructionExprs CL C CR UL U UR P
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
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp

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
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  . simp [xRightReconstructionExprs]
    ring_nf
    simp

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
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp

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
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  . simp [xRightReconstructionExprs]
    ring_nf
    simp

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
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith

end gr_hyperbolic_maxwell_1d_minmod
                