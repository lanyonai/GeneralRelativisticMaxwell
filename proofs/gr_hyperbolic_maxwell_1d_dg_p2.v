(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module gr_hyperbolic_maxwell_1d.

Module Coordinates.
    Record t := mk {
          x : R;
    }.
End Coordinates.

Module State.
    Record t := mk {
          Dx : R;
  Dy : R;
  Dz : R;
  Bx : R;
  By : R;
  Bz : R;
  phi : R;
  psi : R;
  alpha : R;
  beta_x : R;
  beta_y : R;
  beta_z : R;
    }.
End State.

Module Parameters.
    Record t := mk {
          c : R;
  chi : R;
  gamma : R;
    }.
End Parameters.

Module Flux.
    Record t := mk {
          flux_Dx : R;
  flux_Dy : R;
  flux_Dz : R;
  flux_Bx : R;
  flux_By : R;
  flux_Bz : R;
  flux_phi : R;
  flux_psi : R;
  flux_alpha : R;
  flux_beta_x : R;
  flux_beta_y : R;
  flux_beta_z : R;
    }.
End Flux.

Module Fluxes1D.
    Record t := mk {
          xFlux : Flux.t;
    }.
End Fluxes1D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Dx := U.(State.Dx) in
  let Dy := U.(State.Dy) in
  let Dz := U.(State.Dz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let alpha := U.(State.alpha) in
  let beta_x := U.(State.beta_x) in
  let beta_y := U.(State.beta_y) in
  let beta_z := U.(State.beta_z) in
  let expr1 := (c * c) in
  {|
    Flux.flux_Dx := (expr1 * (chi * phi));
    Flux.flux_Dy := (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))));
    Flux.flux_Dz := (-((expr1 * ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx))))));
    Flux.flux_Bx := (gamma * psi);
    Flux.flux_By := (-(((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)))));
    Flux.flux_Bz := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)));
    Flux.flux_phi := (chi * ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))));
    Flux.flux_psi := (expr1 * (gamma * ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)))));
    Flux.flux_alpha := 0;
    Flux.flux_beta_x := 0;
    Flux.flux_beta_y := 0;
    Flux.flux_beta_z := 0;
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes1D.t :=
  {|
    Fluxes1D.xFlux := xFluxExprs C P U;
  |}.

Module WaveSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
  mu3 : R;
  mu4 : R;
  mu5 : R;
  mu6 : R;
  mu7 : R;
  mu8 : R;
  mu9 : R;
  mu10 : R;
  mu11 : R;
  mu12 : R;
    }.
End WaveSpeed.

Module WaveSpeedEstimate1D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate1D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Dx := U.(State.Dx) in
  let Dy := U.(State.Dy) in
  let Dz := U.(State.Dz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let alpha := U.(State.alpha) in
  let beta_x := U.(State.beta_x) in
  let beta_y := U.(State.beta_y) in
  let beta_z := U.(State.beta_z) in
  let expr1 := (alpha * c) in
  let expr2 := (expr1 - beta_x) in
  let expr3 := (expr2 * gamma) in
  let expr4 := (expr2 * chi) in
  let expr5 := ((-(expr1)) - beta_x) in
  {|
    WaveSpeed.mu1 := (-(expr3));
    WaveSpeed.mu2 := expr3;
    WaveSpeed.mu3 := (-(expr4));
    WaveSpeed.mu4 := expr4;
    WaveSpeed.mu5 := expr5;
    WaveSpeed.mu6 := expr5;
    WaveSpeed.mu7 := expr2;
    WaveSpeed.mu8 := expr2;
    WaveSpeed.mu9 := 0;
    WaveSpeed.mu10 := 0;
    WaveSpeed.mu11 := 0;
    WaveSpeed.mu12 := 0;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate1D.t :=
  {|
    WaveSpeedEstimate1D.xWaveSpeed := xWaveSpeedExprs C P U;
  |}.

Module StateGradient.
    Record t := mk {
          d_Dx : R;
  d_Dy : R;
  d_Dz : R;
  d_Bx : R;
  d_By : R;
  d_Bz : R;
  d_phi : R;
  d_psi : R;
  d_alpha : R;
  d_beta_x : R;
  d_beta_y : R;
  d_beta_z : R;
    }.
End StateGradient.

Module FluxJacobian.
    Record t := mk {
          flux_Dx : StateGradient.t;
  flux_Dy : StateGradient.t;
  flux_Dz : StateGradient.t;
  flux_Bx : StateGradient.t;
  flux_By : StateGradient.t;
  flux_Bz : StateGradient.t;
  flux_phi : StateGradient.t;
  flux_psi : StateGradient.t;
  flux_alpha : StateGradient.t;
  flux_beta_x : StateGradient.t;
  flux_beta_y : StateGradient.t;
  flux_beta_z : StateGradient.t;
    }.
End FluxJacobian.

Module FluxJacobians1D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians1D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Dx := U.(State.Dx) in
  let Dy := U.(State.Dy) in
  let Dz := U.(State.Dz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let alpha := U.(State.alpha) in
  let beta_x := U.(State.beta_x) in
  let beta_y := U.(State.beta_y) in
  let beta_z := U.(State.beta_z) in
  let expr1 := (c * c) in
  let expr2 := (-1 * beta_y) in
  let expr3 := (-1 * beta_x) in
  let expr4 := (expr1 * alpha) in
  let expr5 := (-1 * Dy) in
  let expr6 := (-1 * Dx) in
  let expr7 := (-1 * beta_z) in
  let expr8 := (-(0)) in
  let expr9 := (-1 * Bx) in
  let expr10 := (-1 * expr7) in
  {|
    FluxJacobian.flux_Dx :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := (expr1 * chi);
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    FluxJacobian.flux_Dy :=
      {|
        StateGradient.d_Dx := (expr1 * (-1 * expr2));
        StateGradient.d_Dy := (expr1 * expr3);
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := expr4;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := (expr1 * Bz);
        StateGradient.d_beta_x := (expr1 * expr5);
        StateGradient.d_beta_y := (expr1 * (-1 * expr6));
        StateGradient.d_beta_z := 0;
      |};
    FluxJacobian.flux_Dz :=
      {|
        StateGradient.d_Dx := (-((expr1 * expr7)));
        StateGradient.d_Dy := expr8;
        StateGradient.d_Dz := (-((expr1 * beta_x)));
        StateGradient.d_Bx := expr8;
        StateGradient.d_By := (-(expr4));
        StateGradient.d_Bz := expr8;
        StateGradient.d_phi := expr8;
        StateGradient.d_psi := expr8;
        StateGradient.d_alpha := (-((expr1 * By)));
        StateGradient.d_beta_x := (-((expr1 * Dz)));
        StateGradient.d_beta_y := expr8;
        StateGradient.d_beta_z := (-((expr1 * expr6)));
      |};
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := gamma;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_Dx := expr8;
        StateGradient.d_Dy := expr8;
        StateGradient.d_Dz := (-(alpha));
        StateGradient.d_Bx := (-(expr2));
        StateGradient.d_By := (-(beta_x));
        StateGradient.d_Bz := expr8;
        StateGradient.d_phi := expr8;
        StateGradient.d_psi := expr8;
        StateGradient.d_alpha := (-(Dz));
        StateGradient.d_beta_x := (-(By));
        StateGradient.d_beta_y := (-(expr9));
        StateGradient.d_beta_z := expr8;
      |};
    FluxJacobian.flux_Bz :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := alpha;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := expr10;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := expr3;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := Dy;
        StateGradient.d_beta_x := (-1 * Bz);
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := (-1 * expr9);
      |};
    FluxJacobian.flux_phi :=
      {|
        StateGradient.d_Dx := (chi * alpha);
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := (chi * expr7);
        StateGradient.d_Bz := (chi * beta_y);
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := (chi * Dx);
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := (chi * Bz);
        StateGradient.d_beta_z := (chi * (-1 * By));
      |};
    FluxJacobian.flux_psi :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := (expr1 * (gamma * expr10));
        StateGradient.d_Dz := (expr1 * (gamma * expr2));
        StateGradient.d_Bx := (expr1 * (gamma * alpha));
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := (expr1 * (gamma * Bx));
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := (expr1 * (gamma * (-1 * Dz)));
        StateGradient.d_beta_z := (expr1 * (gamma * (-1 * expr5)));
      |};
    FluxJacobian.flux_alpha :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    FluxJacobian.flux_beta_x :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    FluxJacobian.flux_beta_y :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    FluxJacobian.flux_beta_z :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
  |}.

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians1D.t :=
  {|
    FluxJacobians1D.xFluxJacobian := xFluxJacobianExprs C P U;
  |}.

Module FluxJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
  lambda3 : R;
  lambda4 : R;
  lambda5 : R;
  lambda6 : R;
  lambda7 : R;
  lambda8 : R;
  lambda9 : R;
  lambda10 : R;
  lambda11 : R;
  lambda12 : R;
    }.
End FluxJacobianEigen.

Module FluxJacobianEigendecomposition1D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition1D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Dx := U.(State.Dx) in
  let Dy := U.(State.Dy) in
  let Dz := U.(State.Dz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let alpha := U.(State.alpha) in
  let beta_x := U.(State.beta_x) in
  let beta_y := U.(State.beta_y) in
  let beta_z := U.(State.beta_z) in
  let expr1 := (alpha * c) in
  let expr2 := (expr1 - beta_x) in
  let expr3 := (expr2 * gamma) in
  let expr4 := (expr2 * chi) in
  let expr5 := ((-(expr1)) - beta_x) in
  {|
    FluxJacobianEigen.lambda1 := (-(expr3));
    FluxJacobianEigen.lambda2 := expr3;
    FluxJacobianEigen.lambda3 := (-(expr4));
    FluxJacobianEigen.lambda4 := expr4;
    FluxJacobianEigen.lambda5 := expr5;
    FluxJacobianEigen.lambda6 := expr5;
    FluxJacobianEigen.lambda7 := expr2;
    FluxJacobianEigen.lambda8 := expr2;
    FluxJacobianEigen.lambda9 := 0;
    FluxJacobianEigen.lambda10 := 0;
    FluxJacobianEigen.lambda11 := 0;
    FluxJacobianEigen.lambda12 := 0;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition1D.t :=
  {|
    FluxJacobianEigendecomposition1D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
  |}.

Theorem xHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) /\
    (exists r9 : R, r9 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)) /\
    (exists r10 : R, r10 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda10)) /\
    (exists r11 : R, r11 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda11)) /\
    (exists r12 : R, r12 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda12)).
Proof. repeat split; [ exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda10); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda11); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda12); reflexivity ].
Qed.

Theorem xWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu6))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu7))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu8))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu9))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda10)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu10))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda11)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu11))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda12)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu12))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module SpatialGradient.
    Record t := mk {
          Dx_x : R;
  Dy_x : R;
  Dz_x : R;
  Bx_x : R;
  By_x : R;
  Bz_x : R;
  phi_x : R;
  psi_x : R;
  alpha_x : R;
  beta_x_x : R;
  beta_y_x : R;
  beta_z_x : R;
    }.
End SpatialGradient.

Module DiffusiveFlux.
    Record t := mk {
          diffusive_flux_Dx : R;
  diffusive_flux_Dy : R;
  diffusive_flux_Dz : R;
  diffusive_flux_Bx : R;
  diffusive_flux_By : R;
  diffusive_flux_Bz : R;
  diffusive_flux_phi : R;
  diffusive_flux_psi : R;
  diffusive_flux_alpha : R;
  diffusive_flux_beta_x : R;
  diffusive_flux_beta_y : R;
  diffusive_flux_beta_z : R;
    }.
End DiffusiveFlux.

Module DiffusiveFluxes1D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes1D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Dx := U.(State.Dx) in
  let Dy := U.(State.Dy) in
  let Dz := U.(State.Dz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let alpha := U.(State.alpha) in
  let beta_x := U.(State.beta_x) in
  let beta_y := U.(State.beta_y) in
  let beta_z := U.(State.beta_z) in
  let Dx_x := DU.(SpatialGradient.Dx_x) in
  let Dy_x := DU.(SpatialGradient.Dy_x) in
  let Dz_x := DU.(SpatialGradient.Dz_x) in
  let Bx_x := DU.(SpatialGradient.Bx_x) in
  let By_x := DU.(SpatialGradient.By_x) in
  let Bz_x := DU.(SpatialGradient.Bz_x) in
  let phi_x := DU.(SpatialGradient.phi_x) in
  let psi_x := DU.(SpatialGradient.psi_x) in
  let alpha_x := DU.(SpatialGradient.alpha_x) in
  let beta_x_x := DU.(SpatialGradient.beta_x_x) in
  let beta_y_x := DU.(SpatialGradient.beta_y_x) in
  let beta_z_x := DU.(SpatialGradient.beta_z_x) in

  {|
    DiffusiveFlux.diffusive_flux_Dx := 0;
    DiffusiveFlux.diffusive_flux_Dy := 0;
    DiffusiveFlux.diffusive_flux_Dz := 0;
    DiffusiveFlux.diffusive_flux_Bx := 0;
    DiffusiveFlux.diffusive_flux_By := 0;
    DiffusiveFlux.diffusive_flux_Bz := 0;
    DiffusiveFlux.diffusive_flux_phi := 0;
    DiffusiveFlux.diffusive_flux_psi := 0;
    DiffusiveFlux.diffusive_flux_alpha := 0;
    DiffusiveFlux.diffusive_flux_beta_x := 0;
    DiffusiveFlux.diffusive_flux_beta_y := 0;
    DiffusiveFlux.diffusive_flux_beta_z := 0;
  |}.

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes1D.t :=
  {|
    DiffusiveFluxes1D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
  |}.

Theorem xDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.Dx_x := 0;
        SpatialGradient.Dy_x := 0;
        SpatialGradient.Dz_x := 0;
        SpatialGradient.Bx_x := 0;
        SpatialGradient.By_x := 0;
        SpatialGradient.Bz_x := 0;
        SpatialGradient.phi_x := 0;
        SpatialGradient.psi_x := 0;
        SpatialGradient.alpha_x := 0;
        SpatialGradient.beta_x_x := 0;
        SpatialGradient.beta_y_x := 0;
        SpatialGradient.beta_z_x := 0;
      |} in
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Dx)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Dy)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Dz)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_phi)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_psi)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_alpha)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_beta_x)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_beta_y)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_beta_z)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module Source.
    Record t := mk {
          source_Dx : R;
  source_Dy : R;
  source_Dz : R;
  source_Bx : R;
  source_By : R;
  source_Bz : R;
  source_phi : R;
  source_psi : R;
  source_alpha : R;
  source_beta_x : R;
  source_beta_y : R;
  source_beta_z : R;
    }.
End Source.

Definition SourceExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Source.t :=
  let x := C.(Coordinates.x) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Dx := U.(State.Dx) in
  let Dy := U.(State.Dy) in
  let Dz := U.(State.Dz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let alpha := U.(State.alpha) in
  let beta_x := U.(State.beta_x) in
  let beta_y := U.(State.beta_y) in
  let beta_z := U.(State.beta_z) in

  {|
    Source.source_Dx := 0;
    Source.source_Dy := 0;
    Source.source_Dz := 0;
    Source.source_Bx := 0;
    Source.source_By := 0;
    Source.source_Bz := 0;
    Source.source_phi := 0;
    Source.source_psi := 0;
    Source.source_alpha := 0;
    Source.source_beta_x := 0;
    Source.source_beta_y := 0;
    Source.source_beta_z := 0;
  |}.

Module SourceSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
  mu3 : R;
  mu4 : R;
  mu5 : R;
  mu6 : R;
  mu7 : R;
  mu8 : R;
  mu9 : R;
  mu10 : R;
  mu11 : R;
  mu12 : R;
    }.
End SourceSpeed.

Definition SourceSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceSpeed.t :=
  let x := C.(Coordinates.x) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Dx := U.(State.Dx) in
  let Dy := U.(State.Dy) in
  let Dz := U.(State.Dz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let alpha := U.(State.alpha) in
  let beta_x := U.(State.beta_x) in
  let beta_y := U.(State.beta_y) in
  let beta_z := U.(State.beta_z) in

  {|
    SourceSpeed.mu1 := 0;
    SourceSpeed.mu2 := 0;
    SourceSpeed.mu3 := 0;
    SourceSpeed.mu4 := 0;
    SourceSpeed.mu5 := 0;
    SourceSpeed.mu6 := 0;
    SourceSpeed.mu7 := 0;
    SourceSpeed.mu8 := 0;
    SourceSpeed.mu9 := 0;
    SourceSpeed.mu10 := 0;
    SourceSpeed.mu11 := 0;
    SourceSpeed.mu12 := 0;
  |}.

Module SourceJacobian.
    Record t := mk {
          source_Dx : StateGradient.t;
  source_Dy : StateGradient.t;
  source_Dz : StateGradient.t;
  source_Bx : StateGradient.t;
  source_By : StateGradient.t;
  source_Bz : StateGradient.t;
  source_phi : StateGradient.t;
  source_psi : StateGradient.t;
  source_alpha : StateGradient.t;
  source_beta_x : StateGradient.t;
  source_beta_y : StateGradient.t;
  source_beta_z : StateGradient.t;
    }.
End SourceJacobian.

Definition SourceJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobian.t :=
  let x := C.(Coordinates.x) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Dx := U.(State.Dx) in
  let Dy := U.(State.Dy) in
  let Dz := U.(State.Dz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let alpha := U.(State.alpha) in
  let beta_x := U.(State.beta_x) in
  let beta_y := U.(State.beta_y) in
  let beta_z := U.(State.beta_z) in

  {|
    SourceJacobian.source_Dx :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_Dy :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_Dz :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_Bx :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_By :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_Bz :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_phi :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_psi :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_alpha :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_beta_x :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_beta_y :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
    SourceJacobian.source_beta_z :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := 0;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := 0;
      |};
  |}.

Module SourceJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
  lambda3 : R;
  lambda4 : R;
  lambda5 : R;
  lambda6 : R;
  lambda7 : R;
  lambda8 : R;
  lambda9 : R;
  lambda10 : R;
  lambda11 : R;
  lambda12 : R;
    }.
End SourceJacobianEigen.

Definition SourceJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Dx := U.(State.Dx) in
  let Dy := U.(State.Dy) in
  let Dz := U.(State.Dz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let alpha := U.(State.alpha) in
  let beta_x := U.(State.beta_x) in
  let beta_y := U.(State.beta_y) in
  let beta_z := U.(State.beta_z) in

  {|
    SourceJacobianEigen.lambda1 := 0;
    SourceJacobianEigen.lambda2 := 0;
    SourceJacobianEigen.lambda3 := 0;
    SourceJacobianEigen.lambda4 := 0;
    SourceJacobianEigen.lambda5 := 0;
    SourceJacobianEigen.lambda6 := 0;
    SourceJacobianEigen.lambda7 := 0;
    SourceJacobianEigen.lambda8 := 0;
    SourceJacobianEigen.lambda9 := 0;
    SourceJacobianEigen.lambda10 := 0;
    SourceJacobianEigen.lambda11 := 0;
    SourceJacobianEigen.lambda12 := 0;
  |}.

Theorem SourceHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda8)) /\
    (exists r9 : R, r9 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda9)) /\
    (exists r10 : R, r10 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda10)) /\
    (exists r11 : R, r11 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda11)) /\
    (exists r12 : R, r12 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda12)).
Proof. repeat split; [ exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda7); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda8); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda9); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda10); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda11); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda12); reflexivity] .
Qed.

Theorem SourceStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu1))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu2))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu3))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu4))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu5))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu6))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda7)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu7))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda8)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu8))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda9)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu9))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda10)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu10))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda11)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu11))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda12)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu12))).
Proof. intros;  repeat match goal with |- _ /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End gr_hyperbolic_maxwell_1d.

Module gr_hyperbolic_maxwell_1d_hll_p2_modal_dg.

Import gr_hyperbolic_maxwell_1d.

Module Wave.
    Record t := mk {
          wave_Dx : R;
  wave_Dy : R;
  wave_Dz : R;
  wave_Bx : R;
  wave_By : R;
  wave_Bz : R;
  wave_phi : R;
  wave_psi : R;
  wave_alpha : R;
  wave_beta_x : R;
  wave_beta_y : R;
  wave_beta_z : R;
    }.
End Wave.

Module WaveFamily.
    Record t := mk {
          wave1 : Wave.t;
  wave2 : Wave.t;
    }.
End WaveFamily.

Module Waves1D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
    }.
End Waves1D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let Dx_L := UL.(State.Dx) in
  let Dx_R := UR.(State.Dx) in
  let Dy_L := UL.(State.Dy) in
  let Dy_R := UR.(State.Dy) in
  let Dz_L := UL.(State.Dz) in
  let Dz_R := UR.(State.Dz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let alpha_L := UL.(State.alpha) in
  let alpha_R := UR.(State.alpha) in
  let beta_x_L := UL.(State.beta_x) in
  let beta_x_R := UR.(State.beta_x) in
  let beta_y_L := UL.(State.beta_y) in
  let beta_y_R := UR.(State.beta_y) in
  let beta_z_L := UL.(State.beta_z) in
  let beta_z_R := UR.(State.beta_z) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let expr1 := (Dx_R - Dx_L) in
  let expr2 := ((1 / 2 : R) * expr1) in
  let expr3 := (alpha_L * c) in
  let expr4 := (alpha_R * c) in
  let expr5 := (Rmin ((-(expr3)) - beta_x_L) ((-(expr4)) - beta_x_R)) in
  let expr6 := (Rmax (expr3 - beta_x_L) (expr4 - beta_x_R)) in
  let expr7 := (expr5 + expr6) in
  let expr8 := (c * c) in
  let expr9 := (expr6 - expr5) in
  let expr10 := ((((1 / 2 : R) * (expr7 * expr1)) - ((expr8 * (chi * phi_R)) - (expr8 * (chi * phi_L)))) / expr9) in
  let expr11 := (Dy_R - Dy_L) in
  let expr12 := ((1 / 2 : R) * expr11) in
  let expr13 := ((((1 / 2 : R) * (expr7 * expr11)) - ((expr8 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R *
    Dx_R)))) - (expr8 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))))) / expr9) in
  let expr14 := (Dz_R - Dz_L) in
  let expr15 := ((1 / 2 : R) * expr14) in
  let expr16 := ((((1 / 2 : R) * (expr7 * expr14)) - ((-((expr8 * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R *
    Dx_R)))))) - (-((expr8 * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))))))) / expr9) in
  let expr17 := (Bx_R - Bx_L) in
  let expr18 := ((1 / 2 : R) * expr17) in
  let expr19 := ((((1 / 2 : R) * (expr7 * expr17)) - ((gamma * psi_R) - (gamma * psi_L))) / expr9) in
  let expr20 := (By_R - By_L) in
  let expr21 := ((1 / 2 : R) * expr20) in
  let expr22 := ((((1 / 2 : R) * (expr7 * expr20)) - ((-(((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)))))
    - (-(((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))))))) / expr9) in
  let expr23 := (Bz_R - Bz_L) in
  let expr24 := ((1 / 2 : R) * expr23) in
  let expr25 := ((((1 / 2 : R) * (expr7 * expr23)) - (((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) -
    ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))))) / expr9) in
  let expr26 := (phi_R - phi_L) in
  let expr27 := ((1 / 2 : R) * expr26) in
  let expr28 := ((((1 / 2 : R) * (expr7 * expr26)) - ((chi * ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R *
    By_R)))) - (chi * ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))))) / expr9) in
  let expr29 := (psi_R - psi_L) in
  let expr30 := ((1 / 2 : R) * expr29) in
  let expr31 := ((((1 / 2 : R) * (expr7 * expr29)) - ((expr8 * (gamma * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) -
    (beta_z_R * Dy_R))))) - (expr8 * (gamma * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L))))))) / expr9)
    in
  let expr32 := (alpha_R - alpha_L) in
  let expr33 := ((1 / 2 : R) * expr32) in
  let expr34 := (0 - 0) in
  let expr35 := ((((1 / 2 : R) * (expr7 * expr32)) - expr34) / expr9) in
  let expr36 := (beta_x_R - beta_x_L) in
  let expr37 := ((1 / 2 : R) * expr36) in
  let expr38 := ((((1 / 2 : R) * (expr7 * expr36)) - expr34) / expr9) in
  let expr39 := (beta_y_R - beta_y_L) in
  let expr40 := ((1 / 2 : R) * expr39) in
  let expr41 := ((((1 / 2 : R) * (expr7 * expr39)) - expr34) / expr9) in
  let expr42 := (beta_z_R - beta_z_L) in
  let expr43 := ((1 / 2 : R) * expr42) in
  let expr44 := ((((1 / 2 : R) * (expr7 * expr42)) - expr34) / expr9) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Dx := (expr2 + expr10);
        Wave.wave_Dy := (expr12 + expr13);
        Wave.wave_Dz := (expr15 + expr16);
        Wave.wave_Bx := (expr18 + expr19);
        Wave.wave_By := (expr21 + expr22);
        Wave.wave_Bz := (expr24 + expr25);
        Wave.wave_phi := (expr27 + expr28);
        Wave.wave_psi := (expr30 + expr31);
        Wave.wave_alpha := (expr33 + expr35);
        Wave.wave_beta_x := (expr37 + expr38);
        Wave.wave_beta_y := (expr40 + expr41);
        Wave.wave_beta_z := (expr43 + expr44);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Dx := (expr2 - expr10);
        Wave.wave_Dy := (expr12 - expr13);
        Wave.wave_Dz := (expr15 - expr16);
        Wave.wave_Bx := (expr18 - expr19);
        Wave.wave_By := (expr21 - expr22);
        Wave.wave_Bz := (expr24 - expr25);
        Wave.wave_phi := (expr27 - expr28);
        Wave.wave_psi := (expr30 - expr31);
        Wave.wave_alpha := (expr33 - expr35);
        Wave.wave_beta_x := (expr37 - expr38);
        Wave.wave_beta_y := (expr40 - expr41);
        Wave.wave_beta_z := (expr43 - expr44);
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves1D.t :=
  {|
    Waves1D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
  |}.

Theorem xWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Dx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Dx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Dy)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Dy)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Dz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Dz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_By)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_By)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_phi)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_phi)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_psi)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_psi)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_alpha)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_alpha)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_beta_x)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_beta_x)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_beta_y)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_beta_y)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_beta_z)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_beta_z)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module StateJump.
    Record t := mk {
          jump_Dx : R;
  jump_Dy : R;
  jump_Dz : R;
  jump_Bx : R;
  jump_By : R;
  jump_Bz : R;
  jump_phi : R;
  jump_psi : R;
  jump_alpha : R;
  jump_beta_x : R;
  jump_beta_y : R;
  jump_beta_z : R;
    }.
End StateJump.

Module StateJumps1D.
    Record t := mk {
          xStateJump : StateJump.t;
    }.
End StateJumps1D.

Definition xStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let Dx_L := UL.(State.Dx) in
  let Dx_R := UR.(State.Dx) in
  let Dy_L := UL.(State.Dy) in
  let Dy_R := UR.(State.Dy) in
  let Dz_L := UL.(State.Dz) in
  let Dz_R := UR.(State.Dz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let alpha_L := UL.(State.alpha) in
  let alpha_R := UR.(State.alpha) in
  let beta_x_L := UL.(State.beta_x) in
  let beta_x_R := UR.(State.beta_x) in
  let beta_y_L := UL.(State.beta_y) in
  let beta_y_R := UR.(State.beta_y) in
  let beta_z_L := UL.(State.beta_z) in
  let beta_z_R := UR.(State.beta_z) in
  {|
    StateJump.jump_Dx := Dx_R - Dx_L;
    StateJump.jump_Dy := Dy_R - Dy_L;
    StateJump.jump_Dz := Dz_R - Dz_L;
    StateJump.jump_Bx := Bx_R - Bx_L;
    StateJump.jump_By := By_R - By_L;
    StateJump.jump_Bz := Bz_R - Bz_L;
    StateJump.jump_phi := phi_R - phi_L;
    StateJump.jump_psi := psi_R - psi_L;
    StateJump.jump_alpha := alpha_R - alpha_L;
    StateJump.jump_beta_x := beta_x_R - beta_x_L;
    StateJump.jump_beta_y := beta_y_R - beta_y_L;
    StateJump.jump_beta_z := beta_z_R - beta_z_L;
  |}.

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps1D.t :=
  {|
    StateJumps1D.xStateJump := xStateJumpExprs UL UR;
  |}.

Module WaveSum.
    Record t := mk {
          wave_sum_Dx : R;
  wave_sum_Dy : R;
  wave_sum_Dz : R;
  wave_sum_Bx : R;
  wave_sum_By : R;
  wave_sum_Bz : R;
  wave_sum_phi : R;
  wave_sum_psi : R;
  wave_sum_alpha : R;
  wave_sum_beta_x : R;
  wave_sum_beta_y : R;
  wave_sum_beta_z : R;
    }.
End WaveSum.

Module WaveSums1D.
    Record t := mk {
          xWaveSum : WaveSum.t;
    }.
End WaveSums1D.

Definition xWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_Dx := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx);
    WaveSum.wave_sum_Dy := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy);
    WaveSum.wave_sum_Dz := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz);
    WaveSum.wave_sum_Bx := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz);
    WaveSum.wave_sum_phi := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi);
    WaveSum.wave_sum_psi := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi);
    WaveSum.wave_sum_alpha := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha);
    WaveSum.wave_sum_beta_x := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x);
    WaveSum.wave_sum_beta_y := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y);
    WaveSum.wave_sum_beta_z := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums1D.t :=
  {|
    WaveSums1D.xWaveSum := xWaveSumExprs CL CR UL UR P;
  |}.

Theorem xWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((xStateJumpExprs UL UR).(StateJump.jump_Dx) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Dx)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Dy) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Dy)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Dz) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Dz)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Bx) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bx)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_By) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_By)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Bz) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_phi) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_phi)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_psi) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_psi)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_alpha) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_alpha)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_beta_x) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_beta_x)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_beta_y) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_beta_y)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_beta_z) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_beta_z)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds1D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
    }.
End Speeds1D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let Dx_L := UL.(State.Dx) in
  let Dx_R := UR.(State.Dx) in
  let Dy_L := UL.(State.Dy) in
  let Dy_R := UR.(State.Dy) in
  let Dz_L := UL.(State.Dz) in
  let Dz_R := UR.(State.Dz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let alpha_L := UL.(State.alpha) in
  let alpha_R := UR.(State.alpha) in
  let beta_x_L := UL.(State.beta_x) in
  let beta_x_R := UR.(State.beta_x) in
  let beta_y_L := UL.(State.beta_y) in
  let beta_y_R := UR.(State.beta_y) in
  let beta_z_L := UL.(State.beta_z) in
  let beta_z_R := UR.(State.beta_z) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let expr1 := (alpha_L * c) in
  let expr2 := (alpha_R * c) in
  {|
    SpeedFamily.speed1 := (Rmin ((-(expr1)) - beta_x_L) ((-(expr2)) - beta_x_R));
    SpeedFamily.speed2 := (Rmax (expr1 - beta_x_L) (expr2 - beta_x_R));
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds1D.t :=
  {|
    Speeds1D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
  |}.

Module Fluctuation.
    Record t := mk {
          fluctuation_Dx : R;
  fluctuation_Dy : R;
  fluctuation_Dz : R;
  fluctuation_Bx : R;
  fluctuation_By : R;
  fluctuation_Bz : R;
  fluctuation_phi : R;
  fluctuation_psi : R;
  fluctuation_alpha : R;
  fluctuation_beta_x : R;
  fluctuation_beta_y : R;
  fluctuation_beta_z : R;
    }.
End Fluctuation.

Module Fluctuations1D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
    }.
End Fluctuations1D.

Definition xLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Dx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dy := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_alpha := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_x := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_y := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_z := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition xRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Dx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dy := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_alpha := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_x := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_y := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_z := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations1D.t :=
  {|
    Fluctuations1D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations1D.t :=
  {|
    Fluctuations1D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
  |}.

Theorem xLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dx)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dy)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dz)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_alpha)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_x)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_y)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_z)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem xRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dx)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dy)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dz)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_alpha)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_x)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_y)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_z)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module FluxJump.
    Record t := mk {
          flux_jump_Dx : R;
  flux_jump_Dy : R;
  flux_jump_Dz : R;
  flux_jump_Bx : R;
  flux_jump_By : R;
  flux_jump_Bz : R;
  flux_jump_phi : R;
  flux_jump_psi : R;
  flux_jump_alpha : R;
  flux_jump_beta_x : R;
  flux_jump_beta_y : R;
  flux_jump_beta_z : R;
    }.
End FluxJump.

Module FluxJumps1D.
    Record t := mk {
          xFluxJump : FluxJump.t;
    }.
End FluxJumps1D.

Definition xFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_Dx := (xFluxExprs CR P UR).(Flux.flux_Dx) - (xFluxExprs CL P UL).(Flux.flux_Dx);
    FluxJump.flux_jump_Dy := (xFluxExprs CR P UR).(Flux.flux_Dy) - (xFluxExprs CL P UL).(Flux.flux_Dy);
    FluxJump.flux_jump_Dz := (xFluxExprs CR P UR).(Flux.flux_Dz) - (xFluxExprs CL P UL).(Flux.flux_Dz);
    FluxJump.flux_jump_Bx := (xFluxExprs CR P UR).(Flux.flux_Bx) - (xFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (xFluxExprs CR P UR).(Flux.flux_By) - (xFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (xFluxExprs CR P UR).(Flux.flux_Bz) - (xFluxExprs CL P UL).(Flux.flux_Bz);
    FluxJump.flux_jump_phi := (xFluxExprs CR P UR).(Flux.flux_phi) - (xFluxExprs CL P UL).(Flux.flux_phi);
    FluxJump.flux_jump_psi := (xFluxExprs CR P UR).(Flux.flux_psi) - (xFluxExprs CL P UL).(Flux.flux_psi);
    FluxJump.flux_jump_alpha := (xFluxExprs CR P UR).(Flux.flux_alpha) - (xFluxExprs CL P UL).(Flux.flux_alpha);
    FluxJump.flux_jump_beta_x := (xFluxExprs CR P UR).(Flux.flux_beta_x) - (xFluxExprs CL P UL).(Flux.flux_beta_x);
    FluxJump.flux_jump_beta_y := (xFluxExprs CR P UR).(Flux.flux_beta_y) - (xFluxExprs CL P UL).(Flux.flux_beta_y);
    FluxJump.flux_jump_beta_z := (xFluxExprs CR P UR).(Flux.flux_beta_z) - (xFluxExprs CL P UL).(Flux.flux_beta_z)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps1D.t :=
  {|
    FluxJumps1D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
  |}.

Module FluctuationSum.
    Record t := mk {
          fluctuation_sum_Dx : R;
  fluctuation_sum_Dy : R;
  fluctuation_sum_Dz : R;
  fluctuation_sum_Bx : R;
  fluctuation_sum_By : R;
  fluctuation_sum_Bz : R;
  fluctuation_sum_phi : R;
  fluctuation_sum_psi : R;
  fluctuation_sum_alpha : R;
  fluctuation_sum_beta_x : R;
  fluctuation_sum_beta_y : R;
  fluctuation_sum_beta_z : R;
    }.
End FluctuationSum.

Module FluctuationSums1D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums1D.

Definition xFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_Dx := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dx) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dx);
    FluctuationSum.fluctuation_sum_Dy := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dy) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dy);
    FluctuationSum.fluctuation_sum_Dz := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dz) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dz);
    FluctuationSum.fluctuation_sum_Bx := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz);
    FluctuationSum.fluctuation_sum_phi := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi);
    FluctuationSum.fluctuation_sum_psi := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi);
    FluctuationSum.fluctuation_sum_alpha := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_alpha) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_alpha);
    FluctuationSum.fluctuation_sum_beta_x := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_x) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_x);
    FluctuationSum.fluctuation_sum_beta_y := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_y) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_y);
    FluctuationSum.fluctuation_sum_beta_z := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_z) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_z)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums1D.t :=
  {|
    FluctuationSums1D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
  |}.

Lemma two_wave_flux_jump (sL sR J F w1 w2 : R) :
  sR - sL <> 0 ->
  w1 = (1 / 2) * J + ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  w2 = (1 / 2) * J - ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  F = w1 * sL + w2 * sR.
Proof. intros gap -> ->. field. exact gap. Qed.

Lemma Rinv_sym_gap (a : R) : / (a - - a) = (1 / 2) * / a.
Proof.
  replace (a - - a) with (2 * a) by ring.
  rewrite Rinv_mult. f_equal. field.
Qed.

Theorem xFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let Dx_L := UL.(State.Dx) in
      let Dx_R := UR.(State.Dx) in
      let Dy_L := UL.(State.Dy) in
      let Dy_R := UR.(State.Dy) in
      let Dz_L := UL.(State.Dz) in
      let Dz_R := UR.(State.Dz) in
      let Bx_L := UL.(State.Bx) in
      let Bx_R := UR.(State.Bx) in
      let By_L := UL.(State.By) in
      let By_R := UR.(State.By) in
      let Bz_L := UL.(State.Bz) in
      let Bz_R := UR.(State.Bz) in
      let phi_L := UL.(State.phi) in
      let phi_R := UR.(State.phi) in
      let psi_L := UL.(State.psi) in
      let psi_R := UR.(State.psi) in
      let alpha_L := UL.(State.alpha) in
      let alpha_R := UR.(State.alpha) in
      let beta_x_L := UL.(State.beta_x) in
      let beta_x_R := UR.(State.beta_x) in
      let beta_y_L := UL.(State.beta_y) in
      let beta_y_R := UR.(State.beta_y) in
      let beta_z_L := UL.(State.beta_z) in
      let beta_z_R := UR.(State.beta_z) in
      let c := P.(Parameters.c) in
      let chi := P.(Parameters.chi) in
      let gamma := P.(Parameters.gamma) in
      let expr1 := (alpha_L * c) in
      let expr2 := (alpha_R * c) in
      ((Rmax (expr1 - beta_x_L) (expr2 - beta_x_R)) - (Rmin ((-(expr1)) - beta_x_L) ((-(expr2)) - beta_x_R)) <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dx) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dx)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dy) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dy)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dz) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dz)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_phi) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_phi)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_psi) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_psi)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_alpha) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_alpha)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_beta_x) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_beta_x)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_beta_y) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_beta_y)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_beta_z) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_beta_z)).
Proof.
  set (sL := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Dx (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Dx Fluctuation.fluctuation_Dx];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Dy (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Dy Fluctuation.fluctuation_Dy];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Dz (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Dz Fluctuation.fluctuation_Dz];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bx (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bx Fluctuation.fluctuation_Bx];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_By (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_By Fluctuation.fluctuation_By];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bz (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bz Fluctuation.fluctuation_Bz];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_phi (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_phi Fluctuation.fluctuation_phi];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_psi (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_psi Fluctuation.fluctuation_psi];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_alpha (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_alpha Fluctuation.fluctuation_alpha];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_beta_x (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_beta_x Fluctuation.fluctuation_beta_x];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_beta_y (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_beta_y Fluctuation.fluctuation_beta_y];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_beta_z (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_beta_z Fluctuation.fluctuation_beta_z];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

End gr_hyperbolic_maxwell_1d_hll_p2_modal_dg.

Module gr_hyperbolic_maxwell_1d_p2_modal_dg_gr_hyperbolic_maxwell_1d.

Import gr_hyperbolic_maxwell_1d.

Ltac add_new h :=
  let T := type of h in
  lazymatch goal with
  | _ : T |- _ => fail
  | _ => pose proof h
  end.

Ltac bound_h_family :=
  repeat match goal with
  | |- context[Rabs ?x] => add_new (Rabs_pos x)
  | _ : context[Rabs ?x] |- _ => add_new (Rabs_pos x)
  | |- context[Rmax ?x ?y] => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | _ : context[Rmax ?x ?y] |- _ => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | |- context[Rmin ?x ?y] => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | _ : context[Rmin ?x ?y] |- _  => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | |- context[sqrt ?x]  => add_new (sqrt_pos x)
  | _ : context[sqrt ?x] |- _ => add_new (sqrt_pos x)
  | |- context[sqrt ?x] =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  | _ : context[sqrt ?x] |- _ =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  end.

Ltac merge_inv_args :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?a] =>
      lazymatch a with IZR _ => fail | _ => idtac end;
      match goal with
      | |- context [Rinv ?b] =>
          tryif constr_eq a b then fail else idtac;
          lazymatch b with IZR _ => fail | _ => idtac end;
          replace (Rinv b) with (Rinv a) by (f_equal; ring)
      end
  end.

Ltac abstract_invs :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?t] =>
      lazymatch t with
      | IZR _ => fail
      | _ => let i := fresh "inv" in
             set (i := Rinv t) in *; clearbody i
      end
  end.

Module ModalState.
    Record t := mk {
          dg_state_Dx_0 : R;
  dg_state_Dx_1 : R;
  dg_state_Dx_2 : R;
  dg_state_Dy_0 : R;
  dg_state_Dy_1 : R;
  dg_state_Dy_2 : R;
  dg_state_Dz_0 : R;
  dg_state_Dz_1 : R;
  dg_state_Dz_2 : R;
  dg_state_Bx_0 : R;
  dg_state_Bx_1 : R;
  dg_state_Bx_2 : R;
  dg_state_By_0 : R;
  dg_state_By_1 : R;
  dg_state_By_2 : R;
  dg_state_Bz_0 : R;
  dg_state_Bz_1 : R;
  dg_state_Bz_2 : R;
  dg_state_phi_0 : R;
  dg_state_phi_1 : R;
  dg_state_phi_2 : R;
  dg_state_psi_0 : R;
  dg_state_psi_1 : R;
  dg_state_psi_2 : R;
  dg_state_alpha_0 : R;
  dg_state_alpha_1 : R;
  dg_state_alpha_2 : R;
  dg_state_beta_x_0 : R;
  dg_state_beta_x_1 : R;
  dg_state_beta_x_2 : R;
  dg_state_beta_y_0 : R;
  dg_state_beta_y_1 : R;
  dg_state_beta_y_2 : R;
  dg_state_beta_z_0 : R;
  dg_state_beta_z_1 : R;
  dg_state_beta_z_2 : R;
    }.
End ModalState.

Module ModalBasis.
    Record t := mk {
          dg_basis_0 : R;
  dg_basis_1 : R;
  dg_basis_2 : R;
    }.
End ModalBasis.

Module ModalBasis1D.
    Record t := mk {
          xModalBasis : ModalBasis.t;
    }.
End ModalBasis1D.

Definition xModalBasisExprs (xi : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := xi;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * xi * xi) - 1))
  |}.

Definition modalBasis (xi : R) : ModalBasis1D.t :=
  {|
    ModalBasis1D.xModalBasis := xModalBasisExprs xi;
  |}.

Module ModalReconstruction.
    Record t := mk {
          dg_reconstruction_Dx : R;
  dg_reconstruction_Dy : R;
  dg_reconstruction_Dz : R;
  dg_reconstruction_Bx : R;
  dg_reconstruction_By : R;
  dg_reconstruction_Bz : R;
  dg_reconstruction_phi : R;
  dg_reconstruction_psi : R;
  dg_reconstruction_alpha : R;
  dg_reconstruction_beta_x : R;
  dg_reconstruction_beta_y : R;
  dg_reconstruction_beta_z : R;
    }.
End ModalReconstruction.

Module ModalReconstruction1D.
    Record t := mk {
          xModalReconstruction : ModalReconstruction.t;
    }.
End ModalReconstruction1D.

Definition xLeftModalReconstructionExprs (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let Dx_0 := U_DG.(ModalState.dg_state_Dx_0) in
  let Dx_1 := U_DG.(ModalState.dg_state_Dx_1) in
  let Dx_2 := U_DG.(ModalState.dg_state_Dx_2) in
  let Dy_0 := U_DG.(ModalState.dg_state_Dy_0) in
  let Dy_1 := U_DG.(ModalState.dg_state_Dy_1) in
  let Dy_2 := U_DG.(ModalState.dg_state_Dy_2) in
  let Dz_0 := U_DG.(ModalState.dg_state_Dz_0) in
  let Dz_1 := U_DG.(ModalState.dg_state_Dz_1) in
  let Dz_2 := U_DG.(ModalState.dg_state_Dz_2) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let alpha_0 := U_DG.(ModalState.dg_state_alpha_0) in
  let alpha_1 := U_DG.(ModalState.dg_state_alpha_1) in
  let alpha_2 := U_DG.(ModalState.dg_state_alpha_2) in
  let beta_x_0 := U_DG.(ModalState.dg_state_beta_x_0) in
  let beta_x_1 := U_DG.(ModalState.dg_state_beta_x_1) in
  let beta_x_2 := U_DG.(ModalState.dg_state_beta_x_2) in
  let beta_y_0 := U_DG.(ModalState.dg_state_beta_y_0) in
  let beta_y_1 := U_DG.(ModalState.dg_state_beta_y_1) in
  let beta_y_2 := U_DG.(ModalState.dg_state_beta_y_2) in
  let beta_z_0 := U_DG.(ModalState.dg_state_beta_z_0) in
  let beta_z_1 := U_DG.(ModalState.dg_state_beta_z_1) in
  let beta_z_2 := U_DG.(ModalState.dg_state_beta_z_2) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    ModalReconstruction.dg_reconstruction_Dx := ((Dx_0 - Dx_1) + Dx_2);
    ModalReconstruction.dg_reconstruction_Dy := ((Dy_0 - Dy_1) + Dy_2);
    ModalReconstruction.dg_reconstruction_Dz := ((Dz_0 - Dz_1) + Dz_2);
    ModalReconstruction.dg_reconstruction_Bx := ((Bx_0 - Bx_1) + Bx_2);
    ModalReconstruction.dg_reconstruction_By := ((By_0 - By_1) + By_2);
    ModalReconstruction.dg_reconstruction_Bz := ((Bz_0 - Bz_1) + Bz_2);
    ModalReconstruction.dg_reconstruction_phi := ((phi_0 - phi_1) + phi_2);
    ModalReconstruction.dg_reconstruction_psi := ((psi_0 - psi_1) + psi_2);
    ModalReconstruction.dg_reconstruction_alpha := ((alpha_0 - alpha_1) + alpha_2);
    ModalReconstruction.dg_reconstruction_beta_x := ((beta_x_0 - beta_x_1) + beta_x_2);
    ModalReconstruction.dg_reconstruction_beta_y := ((beta_y_0 - beta_y_1) + beta_y_2);
    ModalReconstruction.dg_reconstruction_beta_z := ((beta_z_0 - beta_z_1) + beta_z_2)
  |}.

Definition xRightModalReconstructionExprs (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let Dx_0 := U_DG.(ModalState.dg_state_Dx_0) in
  let Dx_1 := U_DG.(ModalState.dg_state_Dx_1) in
  let Dx_2 := U_DG.(ModalState.dg_state_Dx_2) in
  let Dy_0 := U_DG.(ModalState.dg_state_Dy_0) in
  let Dy_1 := U_DG.(ModalState.dg_state_Dy_1) in
  let Dy_2 := U_DG.(ModalState.dg_state_Dy_2) in
  let Dz_0 := U_DG.(ModalState.dg_state_Dz_0) in
  let Dz_1 := U_DG.(ModalState.dg_state_Dz_1) in
  let Dz_2 := U_DG.(ModalState.dg_state_Dz_2) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let alpha_0 := U_DG.(ModalState.dg_state_alpha_0) in
  let alpha_1 := U_DG.(ModalState.dg_state_alpha_1) in
  let alpha_2 := U_DG.(ModalState.dg_state_alpha_2) in
  let beta_x_0 := U_DG.(ModalState.dg_state_beta_x_0) in
  let beta_x_1 := U_DG.(ModalState.dg_state_beta_x_1) in
  let beta_x_2 := U_DG.(ModalState.dg_state_beta_x_2) in
  let beta_y_0 := U_DG.(ModalState.dg_state_beta_y_0) in
  let beta_y_1 := U_DG.(ModalState.dg_state_beta_y_1) in
  let beta_y_2 := U_DG.(ModalState.dg_state_beta_y_2) in
  let beta_z_0 := U_DG.(ModalState.dg_state_beta_z_0) in
  let beta_z_1 := U_DG.(ModalState.dg_state_beta_z_1) in
  let beta_z_2 := U_DG.(ModalState.dg_state_beta_z_2) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    ModalReconstruction.dg_reconstruction_Dx := ((Dx_0 + Dx_1) + Dx_2);
    ModalReconstruction.dg_reconstruction_Dy := ((Dy_0 + Dy_1) + Dy_2);
    ModalReconstruction.dg_reconstruction_Dz := ((Dz_0 + Dz_1) + Dz_2);
    ModalReconstruction.dg_reconstruction_Bx := ((Bx_0 + Bx_1) + Bx_2);
    ModalReconstruction.dg_reconstruction_By := ((By_0 + By_1) + By_2);
    ModalReconstruction.dg_reconstruction_Bz := ((Bz_0 + Bz_1) + Bz_2);
    ModalReconstruction.dg_reconstruction_phi := ((phi_0 + phi_1) + phi_2);
    ModalReconstruction.dg_reconstruction_psi := ((psi_0 + psi_1) + psi_2);
    ModalReconstruction.dg_reconstruction_alpha := ((alpha_0 + alpha_1) + alpha_2);
    ModalReconstruction.dg_reconstruction_beta_x := ((beta_x_0 + beta_x_1) + beta_x_2);
    ModalReconstruction.dg_reconstruction_beta_y := ((beta_y_0 + beta_y_1) + beta_y_2);
    ModalReconstruction.dg_reconstruction_beta_z := ((beta_z_0 + beta_z_1) + beta_z_2)
  |}.

Definition leftModalReconstruction (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction1D.t :=
  {|
    ModalReconstruction1D.xModalReconstruction := xLeftModalReconstructionExprs xi C P U_DG
  |}.

Definition rightModalReconstruction (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction1D.t :=
  {|
    ModalReconstruction1D.xModalReconstruction := xRightModalReconstructionExprs xi C P U_DG
  |}.

Theorem xLeftModalReconstructionConsistent (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xRightModalReconstructionConsistent (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
      |} in
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xLeftModalReconstructionLinearityPreservation (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := D;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := D;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := D;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := D;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := D;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := D;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := D;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := D;
        ModalState.dg_state_beta_z_2 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z) - D.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xRightModalReconstructionLinearityPreservation (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := D;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := D;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := D;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := D;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := D;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := D;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := D;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := D;
        ModalState.dg_state_beta_z_2 := 0;
      |} in
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z) + D.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Module VolumeIntegral.
    Record t := mk {
          dg_volume_integral_Dx_0 : R;
  dg_volume_integral_Dx_1 : R;
  dg_volume_integral_Dx_2 : R;
  dg_volume_integral_Dy_0 : R;
  dg_volume_integral_Dy_1 : R;
  dg_volume_integral_Dy_2 : R;
  dg_volume_integral_Dz_0 : R;
  dg_volume_integral_Dz_1 : R;
  dg_volume_integral_Dz_2 : R;
  dg_volume_integral_Bx_0 : R;
  dg_volume_integral_Bx_1 : R;
  dg_volume_integral_Bx_2 : R;
  dg_volume_integral_By_0 : R;
  dg_volume_integral_By_1 : R;
  dg_volume_integral_By_2 : R;
  dg_volume_integral_Bz_0 : R;
  dg_volume_integral_Bz_1 : R;
  dg_volume_integral_Bz_2 : R;
  dg_volume_integral_phi_0 : R;
  dg_volume_integral_phi_1 : R;
  dg_volume_integral_phi_2 : R;
  dg_volume_integral_psi_0 : R;
  dg_volume_integral_psi_1 : R;
  dg_volume_integral_psi_2 : R;
  dg_volume_integral_alpha_0 : R;
  dg_volume_integral_alpha_1 : R;
  dg_volume_integral_alpha_2 : R;
  dg_volume_integral_beta_x_0 : R;
  dg_volume_integral_beta_x_1 : R;
  dg_volume_integral_beta_x_2 : R;
  dg_volume_integral_beta_y_0 : R;
  dg_volume_integral_beta_y_1 : R;
  dg_volume_integral_beta_y_2 : R;
  dg_volume_integral_beta_z_0 : R;
  dg_volume_integral_beta_z_1 : R;
  dg_volume_integral_beta_z_2 : R;
    }.
End VolumeIntegral.

Module VolumeIntegral1D.
    Record t := mk {
          xVolumeIntegral : VolumeIntegral.t;
    }.
End VolumeIntegral1D.

Definition xVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let Dx_0 := U_DG.(ModalState.dg_state_Dx_0) in
  let Dx_1 := U_DG.(ModalState.dg_state_Dx_1) in
  let Dx_2 := U_DG.(ModalState.dg_state_Dx_2) in
  let Dy_0 := U_DG.(ModalState.dg_state_Dy_0) in
  let Dy_1 := U_DG.(ModalState.dg_state_Dy_1) in
  let Dy_2 := U_DG.(ModalState.dg_state_Dy_2) in
  let Dz_0 := U_DG.(ModalState.dg_state_Dz_0) in
  let Dz_1 := U_DG.(ModalState.dg_state_Dz_1) in
  let Dz_2 := U_DG.(ModalState.dg_state_Dz_2) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let alpha_0 := U_DG.(ModalState.dg_state_alpha_0) in
  let alpha_1 := U_DG.(ModalState.dg_state_alpha_1) in
  let alpha_2 := U_DG.(ModalState.dg_state_alpha_2) in
  let beta_x_0 := U_DG.(ModalState.dg_state_beta_x_0) in
  let beta_x_1 := U_DG.(ModalState.dg_state_beta_x_1) in
  let beta_x_2 := U_DG.(ModalState.dg_state_beta_x_2) in
  let beta_y_0 := U_DG.(ModalState.dg_state_beta_y_0) in
  let beta_y_1 := U_DG.(ModalState.dg_state_beta_y_1) in
  let beta_y_2 := U_DG.(ModalState.dg_state_beta_y_2) in
  let beta_z_0 := U_DG.(ModalState.dg_state_beta_z_0) in
  let beta_z_1 := U_DG.(ModalState.dg_state_beta_z_1) in
  let beta_z_2 := U_DG.(ModalState.dg_state_beta_z_2) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let expr1 := (5 / 9) in
  let expr2 := (c * c) in
  let expr3 := (sqrt (3 / 5)) in
  let expr4 := (expr3 * phi_1) in
  let expr5 := ((2 / 5 : R) * phi_2) in
  let expr6 := (expr2 * (chi * ((phi_0 - expr4) + expr5))) in
  let expr7 := (8 / 9) in
  let expr8 := (expr2 * (chi * ((phi_0 + expr4) + expr5))) in
  let expr9 := (expr3 * alpha_1) in
  let expr10 := ((2 / 5 : R) * alpha_2) in
  let expr11 := ((alpha_0 - expr9) + expr10) in
  let expr12 := (expr3 * Bz_1) in
  let expr13 := ((2 / 5 : R) * Bz_2) in
  let expr14 := ((Bz_0 - expr12) + expr13) in
  let expr15 := (expr3 * beta_x_1) in
  let expr16 := ((2 / 5 : R) * beta_x_2) in
  let expr17 := ((beta_x_0 - expr15) + expr16) in
  let expr18 := (expr3 * Dy_1) in
  let expr19 := ((2 / 5 : R) * Dy_2) in
  let expr20 := ((Dy_0 - expr18) + expr19) in
  let expr21 := (expr3 * beta_y_1) in
  let expr22 := ((2 / 5 : R) * beta_y_2) in
  let expr23 := ((beta_y_0 - expr21) + expr22) in
  let expr24 := (expr3 * Dx_1) in
  let expr25 := ((2 / 5 : R) * Dx_2) in
  let expr26 := ((Dx_0 - expr24) + expr25) in
  let expr27 := (expr2 * ((expr11 * expr14) - ((expr17 * expr20) - (expr23 * expr26)))) in
  let expr28 := (alpha_0 - ((1 / 2 : R) * alpha_2)) in
  let expr29 := (Bz_0 - ((1 / 2 : R) * Bz_2)) in
  let expr30 := (beta_x_0 - ((1 / 2 : R) * beta_x_2)) in
  let expr31 := (Dy_0 - ((1 / 2 : R) * Dy_2)) in
  let expr32 := (beta_y_0 - ((1 / 2 : R) * beta_y_2)) in
  let expr33 := (Dx_0 - ((1 / 2 : R) * Dx_2)) in
  let expr34 := ((alpha_0 + expr9) + expr10) in
  let expr35 := ((Bz_0 + expr12) + expr13) in
  let expr36 := ((beta_x_0 + expr15) + expr16) in
  let expr37 := ((Dy_0 + expr18) + expr19) in
  let expr38 := ((beta_y_0 + expr21) + expr22) in
  let expr39 := ((Dx_0 + expr24) + expr25) in
  let expr40 := (expr2 * ((expr34 * expr35) - ((expr36 * expr37) - (expr38 * expr39)))) in
  let expr41 := (expr3 * By_1) in
  let expr42 := ((2 / 5 : R) * By_2) in
  let expr43 := ((By_0 - expr41) + expr42) in
  let expr44 := (expr3 * Dz_1) in
  let expr45 := ((2 / 5 : R) * Dz_2) in
  let expr46 := ((Dz_0 - expr44) + expr45) in
  let expr47 := (expr3 * beta_z_1) in
  let expr48 := ((2 / 5 : R) * beta_z_2) in
  let expr49 := ((beta_z_0 - expr47) + expr48) in
  let expr50 := (-((expr2 * ((expr11 * expr43) + ((expr17 * expr46) - (expr49 * expr26)))))) in
  let expr51 := (By_0 - ((1 / 2 : R) * By_2)) in
  let expr52 := (Dz_0 - ((1 / 2 : R) * Dz_2)) in
  let expr53 := (beta_z_0 - ((1 / 2 : R) * beta_z_2)) in
  let expr54 := ((By_0 + expr41) + expr42) in
  let expr55 := ((Dz_0 + expr44) + expr45) in
  let expr56 := ((beta_z_0 + expr47) + expr48) in
  let expr57 := (-((expr2 * ((expr34 * expr54) + ((expr36 * expr55) - (expr56 * expr39)))))) in
  let expr58 := (expr3 * psi_1) in
  let expr59 := ((2 / 5 : R) * psi_2) in
  let expr60 := (gamma * ((psi_0 - expr58) + expr59)) in
  let expr61 := (gamma * ((psi_0 + expr58) + expr59)) in
  let expr62 := (expr3 * Bx_1) in
  let expr63 := ((2 / 5 : R) * Bx_2) in
  let expr64 := ((Bx_0 - expr62) + expr63) in
  let expr65 := (-(((expr11 * expr46) + ((expr17 * expr43) - (expr23 * expr64))))) in
  let expr66 := (Bx_0 - ((1 / 2 : R) * Bx_2)) in
  let expr67 := ((Bx_0 + expr62) + expr63) in
  let expr68 := (-(((expr34 * expr55) + ((expr36 * expr54) - (expr38 * expr67))))) in
  let expr69 := ((expr11 * expr20) - ((expr17 * expr14) - (expr49 * expr64))) in
  let expr70 := ((expr34 * expr37) - ((expr36 * expr35) - (expr56 * expr67))) in
  let expr71 := (chi * ((expr11 * expr26) + ((expr23 * expr14) - (expr49 * expr43)))) in
  let expr72 := (chi * ((expr34 * expr39) + ((expr38 * expr35) - (expr56 * expr54)))) in
  let expr73 := (expr2 * (gamma * ((expr11 * expr64) - ((expr23 * expr46) - (expr49 * expr20))))) in
  let expr74 := (expr2 * (gamma * ((expr34 * expr67) - ((expr38 * expr55) - (expr56 * expr37))))) in
  let expr75 := ((5 / 3) * expr3) in
  {|
    VolumeIntegral.dg_volume_integral_Dx_0 := 0;
    VolumeIntegral.dg_volume_integral_Dx_1 := (((expr1 * expr6) + (expr7 * (expr2 * (chi * (phi_0 - ((1 / 2 : R) *
      phi_2)))))) + (expr1 * expr8));
    VolumeIntegral.dg_volume_integral_Dx_2 := (expr75 * (expr8 - expr6));
    VolumeIntegral.dg_volume_integral_Dy_0 := 0;
    VolumeIntegral.dg_volume_integral_Dy_1 := (((expr1 * expr27) + (expr7 * (expr2 * ((expr28 * expr29) - ((expr30 *
      expr31) - (expr32 * expr33)))))) + (expr1 * expr40));
    VolumeIntegral.dg_volume_integral_Dy_2 := (expr75 * (expr40 - expr27));
    VolumeIntegral.dg_volume_integral_Dz_0 := 0;
    VolumeIntegral.dg_volume_integral_Dz_1 := (((expr1 * expr50) + (expr7 * (-((expr2 * ((expr28 * expr51) + ((expr30 *
      expr52) - (expr53 * expr33)))))))) + (expr1 * expr57));
    VolumeIntegral.dg_volume_integral_Dz_2 := (expr75 * (expr57 - expr50));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := (((expr1 * expr60) + (expr7 * (gamma * (psi_0 - ((1 / 2 : R) * psi_2)))))
      + (expr1 * expr61));
    VolumeIntegral.dg_volume_integral_Bx_2 := (expr75 * (expr61 - expr60));
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := (((expr1 * expr65) + (expr7 * (-(((expr28 * expr52) + ((expr30 * expr51) -
      (expr32 * expr66))))))) + (expr1 * expr68));
    VolumeIntegral.dg_volume_integral_By_2 := (expr75 * (expr68 - expr65));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := (((expr1 * expr69) + (expr7 * ((expr28 * expr31) - ((expr30 * expr29) -
      (expr53 * expr66))))) + (expr1 * expr70));
    VolumeIntegral.dg_volume_integral_Bz_2 := (expr75 * (expr70 - expr69));
    VolumeIntegral.dg_volume_integral_phi_0 := 0;
    VolumeIntegral.dg_volume_integral_phi_1 := (((expr1 * expr71) + (expr7 * (chi * ((expr28 * expr33) + ((expr32 *
      expr29) - (expr53 * expr51)))))) + (expr1 * expr72));
    VolumeIntegral.dg_volume_integral_phi_2 := (expr75 * (expr72 - expr71));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := (((expr1 * expr73) + (expr7 * (expr2 * (gamma * ((expr28 * expr66) -
      ((expr32 * expr52) - (expr53 * expr31))))))) + (expr1 * expr74));
    VolumeIntegral.dg_volume_integral_psi_2 := (expr75 * (expr74 - expr73));
    VolumeIntegral.dg_volume_integral_alpha_0 := 0;
    VolumeIntegral.dg_volume_integral_alpha_1 := 0;
    VolumeIntegral.dg_volume_integral_alpha_2 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_0 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_1 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_2 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_0 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_1 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_2 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_0 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_1 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_2 := 0;
  |}.

Definition volumeIntegrals (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral1D.t :=
  {|
    VolumeIntegral1D.xVolumeIntegral := xVolumeIntegralExprs C P U_DG;
  |}.

Theorem xVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dx_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dy_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dz_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_phi_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_alpha_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_x_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_y_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_z_0)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dx_1)) = 2 * (xFluxExprs C P U).(Flux.flux_Dx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dy_1)) = 2 * (xFluxExprs C P U).(Flux.flux_Dy) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dz_1)) = 2 * (xFluxExprs C P U).(Flux.flux_Dz) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_1)) = 2 * (xFluxExprs C P U).(Flux.flux_Bx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_1)) = 2 * (xFluxExprs C P U).(Flux.flux_By) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_1)) = 2 * (xFluxExprs C P U).(Flux.flux_Bz) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_phi_1)) = 2 * (xFluxExprs C P U).(Flux.flux_phi) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_1)) = 2 * (xFluxExprs C P U).(Flux.flux_psi) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_alpha_1)) = 2 * (xFluxExprs C P U).(Flux.flux_alpha) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_x_1)) = 2 * (xFluxExprs C P U).(Flux.flux_beta_x) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_y_1)) = 2 * (xFluxExprs C P U).(Flux.flux_beta_y) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_z_1)) = 2 * (xFluxExprs C P U).(Flux.flux_beta_z).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

End gr_hyperbolic_maxwell_1d_p2_modal_dg_gr_hyperbolic_maxwell_1d.

  Module gr_hyperbolic_maxwell_1d_ssp_rk3.

Import gr_hyperbolic_maxwell_1d.

Module Stage.
    Record t := mk {
        stage_Dx : R;
  stage_Dy : R;
  stage_Dz : R;
  stage_Bx : R;
  stage_By : R;
  stage_Bz : R;
  stage_phi : R;
  stage_psi : R;
  stage_alpha : R;
  stage_beta_x : R;
  stage_beta_y : R;
  stage_beta_z : R;
    }.
End Stage.

Module StageFamily.
    Record t := mk {
        stage1 : Stage.t;
  stage2 : Stage.t;
  stage3 : Stage.t;
    }.
End StageFamily.

Module Stages1D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages1D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let Dx0 := U0.(State.Dx) in
  let Dx1 := U1.(State.Dx) in
  let Dx2 := U2.(State.Dx) in
  let Dy0 := U0.(State.Dy) in
  let Dy1 := U1.(State.Dy) in
  let Dy2 := U2.(State.Dy) in
  let Dz0 := U0.(State.Dz) in
  let Dz1 := U1.(State.Dz) in
  let Dz2 := U2.(State.Dz) in
  let Bx0 := U0.(State.Bx) in
  let Bx1 := U1.(State.Bx) in
  let Bx2 := U2.(State.Bx) in
  let By0 := U0.(State.By) in
  let By1 := U1.(State.By) in
  let By2 := U2.(State.By) in
  let Bz0 := U0.(State.Bz) in
  let Bz1 := U1.(State.Bz) in
  let Bz2 := U2.(State.Bz) in
  let phi0 := U0.(State.phi) in
  let phi1 := U1.(State.phi) in
  let phi2 := U2.(State.phi) in
  let psi0 := U0.(State.psi) in
  let psi1 := U1.(State.psi) in
  let psi2 := U2.(State.psi) in
  let alpha0 := U0.(State.alpha) in
  let alpha1 := U1.(State.alpha) in
  let alpha2 := U2.(State.alpha) in
  let beta_x0 := U0.(State.beta_x) in
  let beta_x1 := U1.(State.beta_x) in
  let beta_x2 := U2.(State.beta_x) in
  let beta_y0 := U0.(State.beta_y) in
  let beta_y1 := U1.(State.beta_y) in
  let beta_y2 := U2.(State.beta_y) in
  let beta_z0 := U0.(State.beta_z) in
  let beta_z1 := U1.(State.beta_z) in
  let beta_z2 := U2.(State.beta_z) in
  let Dx0_rhs := U0_RHS.(State.Dx) in
  let Dx1_rhs := U1_RHS.(State.Dx) in
  let Dx2_rhs := U2_RHS.(State.Dx) in
  let Dy0_rhs := U0_RHS.(State.Dy) in
  let Dy1_rhs := U1_RHS.(State.Dy) in
  let Dy2_rhs := U2_RHS.(State.Dy) in
  let Dz0_rhs := U0_RHS.(State.Dz) in
  let Dz1_rhs := U1_RHS.(State.Dz) in
  let Dz2_rhs := U2_RHS.(State.Dz) in
  let Bx0_rhs := U0_RHS.(State.Bx) in
  let Bx1_rhs := U1_RHS.(State.Bx) in
  let Bx2_rhs := U2_RHS.(State.Bx) in
  let By0_rhs := U0_RHS.(State.By) in
  let By1_rhs := U1_RHS.(State.By) in
  let By2_rhs := U2_RHS.(State.By) in
  let Bz0_rhs := U0_RHS.(State.Bz) in
  let Bz1_rhs := U1_RHS.(State.Bz) in
  let Bz2_rhs := U2_RHS.(State.Bz) in
  let phi0_rhs := U0_RHS.(State.phi) in
  let phi1_rhs := U1_RHS.(State.phi) in
  let phi2_rhs := U2_RHS.(State.phi) in
  let psi0_rhs := U0_RHS.(State.psi) in
  let psi1_rhs := U1_RHS.(State.psi) in
  let psi2_rhs := U2_RHS.(State.psi) in
  let alpha0_rhs := U0_RHS.(State.alpha) in
  let alpha1_rhs := U1_RHS.(State.alpha) in
  let alpha2_rhs := U2_RHS.(State.alpha) in
  let beta_x0_rhs := U0_RHS.(State.beta_x) in
  let beta_x1_rhs := U1_RHS.(State.beta_x) in
  let beta_x2_rhs := U2_RHS.(State.beta_x) in
  let beta_y0_rhs := U0_RHS.(State.beta_y) in
  let beta_y1_rhs := U1_RHS.(State.beta_y) in
  let beta_y2_rhs := U2_RHS.(State.beta_y) in
  let beta_z0_rhs := U0_RHS.(State.beta_z) in
  let beta_z1_rhs := U1_RHS.(State.beta_z) in
  let beta_z2_rhs := U2_RHS.(State.beta_z) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_Dx := (Dx0 + (dt * Dx0_rhs));
        Stage.stage_Dy := (Dy0 + (dt * Dy0_rhs));
        Stage.stage_Dz := (Dz0 + (dt * Dz0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
        Stage.stage_phi := (phi0 + (dt * phi0_rhs));
        Stage.stage_psi := (psi0 + (dt * psi0_rhs));
        Stage.stage_alpha := (alpha0 + (dt * alpha0_rhs));
        Stage.stage_beta_x := (beta_x0 + (dt * beta_x0_rhs));
        Stage.stage_beta_y := (beta_y0 + (dt * beta_y0_rhs));
        Stage.stage_beta_z := (beta_z0 + (dt * beta_z0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_Dx := (((3 / 4 : R) * Dx0) + ((1 / 4 : R) * (Dx1 + (dt * Dx1_rhs))));
        Stage.stage_Dy := (((3 / 4 : R) * Dy0) + ((1 / 4 : R) * (Dy1 + (dt * Dy1_rhs))));
        Stage.stage_Dz := (((3 / 4 : R) * Dz0) + ((1 / 4 : R) * (Dz1 + (dt * Dz1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
        Stage.stage_phi := (((3 / 4 : R) * phi0) + ((1 / 4 : R) * (phi1 + (dt * phi1_rhs))));
        Stage.stage_psi := (((3 / 4 : R) * psi0) + ((1 / 4 : R) * (psi1 + (dt * psi1_rhs))));
        Stage.stage_alpha := (((3 / 4 : R) * alpha0) + ((1 / 4 : R) * (alpha1 + (dt * alpha1_rhs))));
        Stage.stage_beta_x := (((3 / 4 : R) * beta_x0) + ((1 / 4 : R) * (beta_x1 + (dt * beta_x1_rhs))));
        Stage.stage_beta_y := (((3 / 4 : R) * beta_y0) + ((1 / 4 : R) * (beta_y1 + (dt * beta_y1_rhs))));
        Stage.stage_beta_z := (((3 / 4 : R) * beta_z0) + ((1 / 4 : R) * (beta_z1 + (dt * beta_z1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_Dx := (((1 / 3) * Dx0) + ((2 / 3) * (Dx2 + (dt * Dx2_rhs))));
        Stage.stage_Dy := (((1 / 3) * Dy0) + ((2 / 3) * (Dy2 + (dt * Dy2_rhs))));
        Stage.stage_Dz := (((1 / 3) * Dz0) + ((2 / 3) * (Dz2 + (dt * Dz2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
        Stage.stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))));
        Stage.stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))));
        Stage.stage_alpha := (((1 / 3) * alpha0) + ((2 / 3) * (alpha2 + (dt * alpha2_rhs))));
        Stage.stage_beta_x := (((1 / 3) * beta_x0) + ((2 / 3) * (beta_x2 + (dt * beta_x2_rhs))));
        Stage.stage_beta_y := (((1 / 3) * beta_y0) + ((2 / 3) * (beta_y2 + (dt * beta_y2_rhs))));
        Stage.stage_beta_z := (((1 / 3) * beta_z0) + ((2 / 3) * (beta_z2 + (dt * beta_z2_rhs))));
      |};
  |}.

Definition sourceStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let Dx0 := U0.(State.Dx) in
  let Dx1 := U1.(State.Dx) in
  let Dx2 := U2.(State.Dx) in
  let Dy0 := U0.(State.Dy) in
  let Dy1 := U1.(State.Dy) in
  let Dy2 := U2.(State.Dy) in
  let Dz0 := U0.(State.Dz) in
  let Dz1 := U1.(State.Dz) in
  let Dz2 := U2.(State.Dz) in
  let Bx0 := U0.(State.Bx) in
  let Bx1 := U1.(State.Bx) in
  let Bx2 := U2.(State.Bx) in
  let By0 := U0.(State.By) in
  let By1 := U1.(State.By) in
  let By2 := U2.(State.By) in
  let Bz0 := U0.(State.Bz) in
  let Bz1 := U1.(State.Bz) in
  let Bz2 := U2.(State.Bz) in
  let phi0 := U0.(State.phi) in
  let phi1 := U1.(State.phi) in
  let phi2 := U2.(State.phi) in
  let psi0 := U0.(State.psi) in
  let psi1 := U1.(State.psi) in
  let psi2 := U2.(State.psi) in
  let alpha0 := U0.(State.alpha) in
  let alpha1 := U1.(State.alpha) in
  let alpha2 := U2.(State.alpha) in
  let beta_x0 := U0.(State.beta_x) in
  let beta_x1 := U1.(State.beta_x) in
  let beta_x2 := U2.(State.beta_x) in
  let beta_y0 := U0.(State.beta_y) in
  let beta_y1 := U1.(State.beta_y) in
  let beta_y2 := U2.(State.beta_y) in
  let beta_z0 := U0.(State.beta_z) in
  let beta_z1 := U1.(State.beta_z) in
  let beta_z2 := U2.(State.beta_z) in
  let Dx0_rhs := U0_RHS.(State.Dx) in
  let Dx1_rhs := U1_RHS.(State.Dx) in
  let Dx2_rhs := U2_RHS.(State.Dx) in
  let Dy0_rhs := U0_RHS.(State.Dy) in
  let Dy1_rhs := U1_RHS.(State.Dy) in
  let Dy2_rhs := U2_RHS.(State.Dy) in
  let Dz0_rhs := U0_RHS.(State.Dz) in
  let Dz1_rhs := U1_RHS.(State.Dz) in
  let Dz2_rhs := U2_RHS.(State.Dz) in
  let Bx0_rhs := U0_RHS.(State.Bx) in
  let Bx1_rhs := U1_RHS.(State.Bx) in
  let Bx2_rhs := U2_RHS.(State.Bx) in
  let By0_rhs := U0_RHS.(State.By) in
  let By1_rhs := U1_RHS.(State.By) in
  let By2_rhs := U2_RHS.(State.By) in
  let Bz0_rhs := U0_RHS.(State.Bz) in
  let Bz1_rhs := U1_RHS.(State.Bz) in
  let Bz2_rhs := U2_RHS.(State.Bz) in
  let phi0_rhs := U0_RHS.(State.phi) in
  let phi1_rhs := U1_RHS.(State.phi) in
  let phi2_rhs := U2_RHS.(State.phi) in
  let psi0_rhs := U0_RHS.(State.psi) in
  let psi1_rhs := U1_RHS.(State.psi) in
  let psi2_rhs := U2_RHS.(State.psi) in
  let alpha0_rhs := U0_RHS.(State.alpha) in
  let alpha1_rhs := U1_RHS.(State.alpha) in
  let alpha2_rhs := U2_RHS.(State.alpha) in
  let beta_x0_rhs := U0_RHS.(State.beta_x) in
  let beta_x1_rhs := U1_RHS.(State.beta_x) in
  let beta_x2_rhs := U2_RHS.(State.beta_x) in
  let beta_y0_rhs := U0_RHS.(State.beta_y) in
  let beta_y1_rhs := U1_RHS.(State.beta_y) in
  let beta_y2_rhs := U2_RHS.(State.beta_y) in
  let beta_z0_rhs := U0_RHS.(State.beta_z) in
  let beta_z1_rhs := U1_RHS.(State.beta_z) in
  let beta_z2_rhs := U2_RHS.(State.beta_z) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_Dx := (Dx0 + (dt * Dx0_rhs));
        Stage.stage_Dy := (Dy0 + (dt * Dy0_rhs));
        Stage.stage_Dz := (Dz0 + (dt * Dz0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
        Stage.stage_phi := (phi0 + (dt * phi0_rhs));
        Stage.stage_psi := (psi0 + (dt * psi0_rhs));
        Stage.stage_alpha := (alpha0 + (dt * alpha0_rhs));
        Stage.stage_beta_x := (beta_x0 + (dt * beta_x0_rhs));
        Stage.stage_beta_y := (beta_y0 + (dt * beta_y0_rhs));
        Stage.stage_beta_z := (beta_z0 + (dt * beta_z0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_Dx := (((3 / 4 : R) * Dx0) + ((1 / 4 : R) * (Dx1 + (dt * Dx1_rhs))));
        Stage.stage_Dy := (((3 / 4 : R) * Dy0) + ((1 / 4 : R) * (Dy1 + (dt * Dy1_rhs))));
        Stage.stage_Dz := (((3 / 4 : R) * Dz0) + ((1 / 4 : R) * (Dz1 + (dt * Dz1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
        Stage.stage_phi := (((3 / 4 : R) * phi0) + ((1 / 4 : R) * (phi1 + (dt * phi1_rhs))));
        Stage.stage_psi := (((3 / 4 : R) * psi0) + ((1 / 4 : R) * (psi1 + (dt * psi1_rhs))));
        Stage.stage_alpha := (((3 / 4 : R) * alpha0) + ((1 / 4 : R) * (alpha1 + (dt * alpha1_rhs))));
        Stage.stage_beta_x := (((3 / 4 : R) * beta_x0) + ((1 / 4 : R) * (beta_x1 + (dt * beta_x1_rhs))));
        Stage.stage_beta_y := (((3 / 4 : R) * beta_y0) + ((1 / 4 : R) * (beta_y1 + (dt * beta_y1_rhs))));
        Stage.stage_beta_z := (((3 / 4 : R) * beta_z0) + ((1 / 4 : R) * (beta_z1 + (dt * beta_z1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_Dx := (((1 / 3) * Dx0) + ((2 / 3) * (Dx2 + (dt * Dx2_rhs))));
        Stage.stage_Dy := (((1 / 3) * Dy0) + ((2 / 3) * (Dy2 + (dt * Dy2_rhs))));
        Stage.stage_Dz := (((1 / 3) * Dz0) + ((2 / 3) * (Dz2 + (dt * Dz2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
        Stage.stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))));
        Stage.stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))));
        Stage.stage_alpha := (((1 / 3) * alpha0) + ((2 / 3) * (alpha2 + (dt * alpha2_rhs))));
        Stage.stage_beta_x := (((1 / 3) * beta_x0) + ((2 / 3) * (beta_x2 + (dt * beta_x2_rhs))));
        Stage.stage_beta_y := (((1 / 3) * beta_y0) + ((2 / 3) * (beta_y2 + (dt * beta_y2_rhs))));
        Stage.stage_beta_z := (((1 / 3) * beta_z0) + ((2 / 3) * (beta_z2 + (dt * beta_z2_rhs))));
      |};
  |}.

Definition stages (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t) (U0 : State.t) (U1 : State.t) (U2 : State.t)
    (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : Stages1D.t :=
  {|
    Stages1D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages1D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
  |}.

Theorem xStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_z)) = U.(State.beta_z).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_z)) = U.(State.beta_z).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.Dx := 0;
        State.Dy := 0;
        State.Dz := 0;
        State.Bx := 0;
        State.By := 0;
        State.Bz := 0;
        State.phi := 0;
        State.psi := 0;
        State.alpha := 0;
        State.beta_x := 0;
        State.beta_y := 0;
        State.beta_z := 0;
      |} in
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_z)) = U.(State.beta_z).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.Dx := 0;
        State.Dy := 0;
        State.Dz := 0;
        State.Bx := 0;
        State.By := 0;
        State.Bz := 0;
        State.phi := 0;
        State.psi := 0;
        State.alpha := 0;
        State.beta_x := 0;
        State.beta_y := 0;
        State.beta_z := 0;
      |} in
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_z)) = U.(State.beta_z).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End gr_hyperbolic_maxwell_1d_ssp_rk3.