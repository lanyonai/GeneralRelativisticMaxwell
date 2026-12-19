(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module gr_hyperbolic_maxwell_3d.

Module Coordinates.
    Record t := mk {
          x : R;
  y : R;
  z : R;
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

Module Fluxes3D.
    Record t := mk {
          xFlux : Flux.t;
  yFlux : Flux.t;
  zFlux : Flux.t;
    }.
End Fluxes3D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr2 := (expr1 * (chi * phi)) in
  let expr3 := ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))) in
  let expr4 := (expr1 * expr3) in
  let expr5 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx))) in
  let expr6 := (expr1 * expr5) in
  let expr7 := (gamma * psi) in
  let expr8 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx))) in
  let expr9 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx))) in
  let expr10 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))) in
  let expr11 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy))) in
  let expr12 := (expr1 * expr11) in
  {|
    Flux.flux_Dx := expr2;
    Flux.flux_Dy := expr4;
    Flux.flux_Dz := (-(expr6));
    Flux.flux_Bx := expr7;
    Flux.flux_By := (-(expr8));
    Flux.flux_Bz := expr9;
    Flux.flux_phi := (chi * expr10);
    Flux.flux_psi := (expr1 * (gamma * expr11));
    Flux.flux_alpha := 0;
    Flux.flux_beta_x := 0;
    Flux.flux_beta_y := 0;
    Flux.flux_beta_z := 0;
  |}.

Definition yFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr2 := (expr1 * (chi * phi)) in
  let expr3 := ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))) in
  let expr4 := (expr1 * expr3) in
  let expr5 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx))) in
  let expr6 := (expr1 * expr5) in
  let expr7 := (gamma * psi) in
  let expr8 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx))) in
  let expr9 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx))) in
  let expr10 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))) in
  let expr11 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy))) in
  let expr12 := (expr1 * expr11) in
  {|
    Flux.flux_Dx := (-(expr4));
    Flux.flux_Dy := expr2;
    Flux.flux_Dz := expr12;
    Flux.flux_Bx := expr8;
    Flux.flux_By := expr7;
    Flux.flux_Bz := (-(expr10));
    Flux.flux_phi := (chi * expr9);
    Flux.flux_psi := (expr1 * (gamma * expr5));
    Flux.flux_alpha := 0;
    Flux.flux_beta_x := 0;
    Flux.flux_beta_y := 0;
    Flux.flux_beta_z := 0;
  |}.

Definition zFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr2 := (expr1 * (chi * phi)) in
  let expr3 := ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))) in
  let expr4 := (expr1 * expr3) in
  let expr5 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx))) in
  let expr6 := (expr1 * expr5) in
  let expr7 := (gamma * psi) in
  let expr8 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx))) in
  let expr9 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx))) in
  let expr10 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))) in
  let expr11 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy))) in
  let expr12 := (expr1 * expr11) in
  {|
    Flux.flux_Dx := expr6;
    Flux.flux_Dy := (-(expr12));
    Flux.flux_Dz := expr2;
    Flux.flux_Bx := (-(expr9));
    Flux.flux_By := expr10;
    Flux.flux_Bz := expr7;
    Flux.flux_phi := (chi * expr8);
    Flux.flux_psi := (expr1 * (gamma * expr3));
    Flux.flux_alpha := 0;
    Flux.flux_beta_x := 0;
    Flux.flux_beta_y := 0;
    Flux.flux_beta_z := 0;
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes3D.t :=
  {|
    Fluxes3D.xFlux := xFluxExprs C P U;
    Fluxes3D.yFlux := yFluxExprs C P U;
    Fluxes3D.zFlux := zFluxExprs C P U;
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

Module WaveSpeedEstimate3D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  yWaveSpeed : WaveSpeed.t;
  zWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate3D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr5 := (-(expr1)) in
  let expr6 := (expr5 - beta_x) in
  let expr7 := (expr1 - beta_y) in
  let expr8 := (expr7 * gamma) in
  let expr9 := (expr7 * chi) in
  let expr10 := (expr5 - beta_y) in
  let expr11 := (expr1 - beta_z) in
  let expr12 := (expr11 * gamma) in
  let expr13 := (expr11 * chi) in
  let expr14 := (expr5 - beta_z) in
  {|
    WaveSpeed.mu1 := (-(expr3));
    WaveSpeed.mu2 := expr3;
    WaveSpeed.mu3 := (-(expr4));
    WaveSpeed.mu4 := expr4;
    WaveSpeed.mu5 := expr6;
    WaveSpeed.mu6 := expr6;
    WaveSpeed.mu7 := expr2;
    WaveSpeed.mu8 := expr2;
    WaveSpeed.mu9 := 0;
    WaveSpeed.mu10 := 0;
    WaveSpeed.mu11 := 0;
    WaveSpeed.mu12 := 0;
  |}.

Definition yWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr5 := (-(expr1)) in
  let expr6 := (expr5 - beta_x) in
  let expr7 := (expr1 - beta_y) in
  let expr8 := (expr7 * gamma) in
  let expr9 := (expr7 * chi) in
  let expr10 := (expr5 - beta_y) in
  let expr11 := (expr1 - beta_z) in
  let expr12 := (expr11 * gamma) in
  let expr13 := (expr11 * chi) in
  let expr14 := (expr5 - beta_z) in
  {|
    WaveSpeed.mu1 := (-(expr8));
    WaveSpeed.mu2 := expr8;
    WaveSpeed.mu3 := (-(expr9));
    WaveSpeed.mu4 := expr9;
    WaveSpeed.mu5 := expr10;
    WaveSpeed.mu6 := expr10;
    WaveSpeed.mu7 := expr7;
    WaveSpeed.mu8 := expr7;
    WaveSpeed.mu9 := 0;
    WaveSpeed.mu10 := 0;
    WaveSpeed.mu11 := 0;
    WaveSpeed.mu12 := 0;
  |}.

Definition zWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr5 := (-(expr1)) in
  let expr6 := (expr5 - beta_x) in
  let expr7 := (expr1 - beta_y) in
  let expr8 := (expr7 * gamma) in
  let expr9 := (expr7 * chi) in
  let expr10 := (expr5 - beta_y) in
  let expr11 := (expr1 - beta_z) in
  let expr12 := (expr11 * gamma) in
  let expr13 := (expr11 * chi) in
  let expr14 := (expr5 - beta_z) in
  {|
    WaveSpeed.mu1 := (-(expr12));
    WaveSpeed.mu2 := expr12;
    WaveSpeed.mu3 := (-(expr13));
    WaveSpeed.mu4 := expr13;
    WaveSpeed.mu5 := expr14;
    WaveSpeed.mu6 := expr14;
    WaveSpeed.mu7 := expr11;
    WaveSpeed.mu8 := expr11;
    WaveSpeed.mu9 := 0;
    WaveSpeed.mu10 := 0;
    WaveSpeed.mu11 := 0;
    WaveSpeed.mu12 := 0;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate3D.t :=
  {|
    WaveSpeedEstimate3D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate3D.yWaveSpeed := yWaveSpeedExprs C P U;
    WaveSpeedEstimate3D.zWaveSpeed := zWaveSpeedExprs C P U;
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

Module FluxJacobians3D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  yFluxJacobian : FluxJacobian.t;
  zFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians3D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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

Definition yFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr4 := (-(0)) in
  let expr5 := (expr1 * alpha) in
  let expr6 := (-1 * Dy) in
  let expr7 := (-1 * Dx) in
  let expr8 := (-1 * beta_z) in
  let expr9 := (-1 * expr8) in
  let expr10 := (-1 * Bx) in
  {|
    FluxJacobian.flux_Dx :=
      {|
        StateGradient.d_Dx := (-((expr1 * (-1 * expr2))));
        StateGradient.d_Dy := (-((expr1 * expr3)));
        StateGradient.d_Dz := expr4;
        StateGradient.d_Bx := expr4;
        StateGradient.d_By := expr4;
        StateGradient.d_Bz := (-(expr5));
        StateGradient.d_phi := expr4;
        StateGradient.d_psi := expr4;
        StateGradient.d_alpha := (-((expr1 * Bz)));
        StateGradient.d_beta_x := (-((expr1 * expr6)));
        StateGradient.d_beta_y := (-((expr1 * (-1 * expr7))));
        StateGradient.d_beta_z := expr4;
      |};
    FluxJacobian.flux_Dy :=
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
    FluxJacobian.flux_Dz :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := (expr1 * expr9);
        StateGradient.d_Dz := (expr1 * expr2);
        StateGradient.d_Bx := expr5;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := (expr1 * Bx);
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := (expr1 * (-1 * Dz));
        StateGradient.d_beta_z := (expr1 * (-1 * expr6));
      |};
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := alpha;
        StateGradient.d_Bx := expr2;
        StateGradient.d_By := beta_x;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := Dz;
        StateGradient.d_beta_x := By;
        StateGradient.d_beta_y := expr10;
        StateGradient.d_beta_z := 0;
      |};
    FluxJacobian.flux_By :=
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
    FluxJacobian.flux_Bz :=
      {|
        StateGradient.d_Dx := (-(alpha));
        StateGradient.d_Dy := expr4;
        StateGradient.d_Dz := expr4;
        StateGradient.d_Bx := expr4;
        StateGradient.d_By := (-(expr8));
        StateGradient.d_Bz := (-(beta_y));
        StateGradient.d_phi := expr4;
        StateGradient.d_psi := expr4;
        StateGradient.d_alpha := (-(Dx));
        StateGradient.d_beta_x := expr4;
        StateGradient.d_beta_y := (-(Bz));
        StateGradient.d_beta_z := (-((-1 * By)));
      |};
    FluxJacobian.flux_phi :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := (chi * alpha);
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := (chi * expr9);
        StateGradient.d_By := 0;
        StateGradient.d_Bz := (chi * expr3);
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := (chi * Dy);
        StateGradient.d_beta_x := (chi * (-1 * Bz));
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := (chi * (-1 * expr10));
      |};
    FluxJacobian.flux_psi :=
      {|
        StateGradient.d_Dx := (expr1 * (gamma * expr8));
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := (expr1 * (gamma * beta_x));
        StateGradient.d_Bx := 0;
        StateGradient.d_By := (expr1 * (gamma * alpha));
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := (expr1 * (gamma * By));
        StateGradient.d_beta_x := (expr1 * (gamma * Dz));
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := (expr1 * (gamma * expr7));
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

Definition zFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr2 := (-1 * beta_z) in
  let expr3 := (expr1 * alpha) in
  let expr4 := (-1 * Dx) in
  let expr5 := (-(0)) in
  let expr6 := (-1 * expr2) in
  let expr7 := (-1 * beta_y) in
  let expr8 := (-1 * Dy) in
  let expr9 := (-1 * beta_x) in
  let expr10 := (-1 * Bx) in
  {|
    FluxJacobian.flux_Dx :=
      {|
        StateGradient.d_Dx := (expr1 * expr2);
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := (expr1 * beta_x);
        StateGradient.d_Bx := 0;
        StateGradient.d_By := expr3;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := (expr1 * By);
        StateGradient.d_beta_x := (expr1 * Dz);
        StateGradient.d_beta_y := 0;
        StateGradient.d_beta_z := (expr1 * expr4);
      |};
    FluxJacobian.flux_Dy :=
      {|
        StateGradient.d_Dx := expr5;
        StateGradient.d_Dy := (-((expr1 * expr6)));
        StateGradient.d_Dz := (-((expr1 * expr7)));
        StateGradient.d_Bx := (-(expr3));
        StateGradient.d_By := expr5;
        StateGradient.d_Bz := expr5;
        StateGradient.d_phi := expr5;
        StateGradient.d_psi := expr5;
        StateGradient.d_alpha := (-((expr1 * Bx)));
        StateGradient.d_beta_x := expr5;
        StateGradient.d_beta_y := (-((expr1 * (-1 * Dz))));
        StateGradient.d_beta_z := (-((expr1 * (-1 * expr8))));
      |};
    FluxJacobian.flux_Dz :=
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
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_Dx := expr5;
        StateGradient.d_Dy := (-(alpha));
        StateGradient.d_Dz := expr5;
        StateGradient.d_Bx := (-(expr6));
        StateGradient.d_By := expr5;
        StateGradient.d_Bz := (-(expr9));
        StateGradient.d_phi := expr5;
        StateGradient.d_psi := expr5;
        StateGradient.d_alpha := (-(Dy));
        StateGradient.d_beta_x := (-((-1 * Bz)));
        StateGradient.d_beta_y := expr5;
        StateGradient.d_beta_z := (-((-1 * expr10)));
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_Dx := alpha;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := expr2;
        StateGradient.d_Bz := beta_y;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := Dx;
        StateGradient.d_beta_x := 0;
        StateGradient.d_beta_y := Bz;
        StateGradient.d_beta_z := (-1 * By);
      |};
    FluxJacobian.flux_Bz :=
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
    FluxJacobian.flux_phi :=
      {|
        StateGradient.d_Dx := 0;
        StateGradient.d_Dy := 0;
        StateGradient.d_Dz := (chi * alpha);
        StateGradient.d_Bx := (chi * expr7);
        StateGradient.d_By := (chi * beta_x);
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := (chi * Dz);
        StateGradient.d_beta_x := (chi * By);
        StateGradient.d_beta_y := (chi * expr10);
        StateGradient.d_beta_z := 0;
      |};
    FluxJacobian.flux_psi :=
      {|
        StateGradient.d_Dx := (expr1 * (gamma * (-1 * expr7)));
        StateGradient.d_Dy := (expr1 * (gamma * expr9));
        StateGradient.d_Dz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := (expr1 * (gamma * alpha));
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
        StateGradient.d_alpha := (expr1 * (gamma * Bz));
        StateGradient.d_beta_x := (expr1 * (gamma * expr8));
        StateGradient.d_beta_y := (expr1 * (gamma * (-1 * expr4)));
        StateGradient.d_beta_z := 0;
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

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians3D.t :=
  {|
    FluxJacobians3D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians3D.yFluxJacobian := yFluxJacobianExprs C P U;
    FluxJacobians3D.zFluxJacobian := zFluxJacobianExprs C P U;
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

Module FluxJacobianEigendecomposition3D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  yFluxJacobianEigen : FluxJacobianEigen.t;
  zFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition3D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr5 := (-(expr1)) in
  let expr6 := (expr5 - beta_x) in
  let expr7 := (expr1 - beta_y) in
  let expr8 := (expr7 * gamma) in
  let expr9 := (expr7 * chi) in
  let expr10 := (expr5 - beta_y) in
  let expr11 := (expr1 - beta_z) in
  let expr12 := (expr11 * gamma) in
  let expr13 := (expr11 * chi) in
  let expr14 := (expr5 - beta_z) in
  {|
    FluxJacobianEigen.lambda1 := (-(expr3));
    FluxJacobianEigen.lambda2 := expr3;
    FluxJacobianEigen.lambda3 := (-(expr4));
    FluxJacobianEigen.lambda4 := expr4;
    FluxJacobianEigen.lambda5 := expr6;
    FluxJacobianEigen.lambda6 := expr6;
    FluxJacobianEigen.lambda7 := expr2;
    FluxJacobianEigen.lambda8 := expr2;
    FluxJacobianEigen.lambda9 := 0;
    FluxJacobianEigen.lambda10 := 0;
    FluxJacobianEigen.lambda11 := 0;
    FluxJacobianEigen.lambda12 := 0;
  |}.

Definition yFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr5 := (-(expr1)) in
  let expr6 := (expr5 - beta_x) in
  let expr7 := (expr1 - beta_y) in
  let expr8 := (expr7 * gamma) in
  let expr9 := (expr7 * chi) in
  let expr10 := (expr5 - beta_y) in
  let expr11 := (expr1 - beta_z) in
  let expr12 := (expr11 * gamma) in
  let expr13 := (expr11 * chi) in
  let expr14 := (expr5 - beta_z) in
  {|
    FluxJacobianEigen.lambda1 := (-(expr8));
    FluxJacobianEigen.lambda2 := expr8;
    FluxJacobianEigen.lambda3 := (-(expr9));
    FluxJacobianEigen.lambda4 := expr9;
    FluxJacobianEigen.lambda5 := expr10;
    FluxJacobianEigen.lambda6 := expr10;
    FluxJacobianEigen.lambda7 := expr7;
    FluxJacobianEigen.lambda8 := expr7;
    FluxJacobianEigen.lambda9 := 0;
    FluxJacobianEigen.lambda10 := 0;
    FluxJacobianEigen.lambda11 := 0;
    FluxJacobianEigen.lambda12 := 0;
  |}.

Definition zFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr5 := (-(expr1)) in
  let expr6 := (expr5 - beta_x) in
  let expr7 := (expr1 - beta_y) in
  let expr8 := (expr7 * gamma) in
  let expr9 := (expr7 * chi) in
  let expr10 := (expr5 - beta_y) in
  let expr11 := (expr1 - beta_z) in
  let expr12 := (expr11 * gamma) in
  let expr13 := (expr11 * chi) in
  let expr14 := (expr5 - beta_z) in
  {|
    FluxJacobianEigen.lambda1 := (-(expr12));
    FluxJacobianEigen.lambda2 := expr12;
    FluxJacobianEigen.lambda3 := (-(expr13));
    FluxJacobianEigen.lambda4 := expr13;
    FluxJacobianEigen.lambda5 := expr14;
    FluxJacobianEigen.lambda6 := expr14;
    FluxJacobianEigen.lambda7 := expr11;
    FluxJacobianEigen.lambda8 := expr11;
    FluxJacobianEigen.lambda9 := 0;
    FluxJacobianEigen.lambda10 := 0;
    FluxJacobianEigen.lambda11 := 0;
    FluxJacobianEigen.lambda12 := 0;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition3D.t :=
  {|
    FluxJacobianEigendecomposition3D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition3D.yFluxJacobianEigen := yFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition3D.zFluxJacobianEigen := zFluxJacobianEigenExprs C P U;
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

Theorem yHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) /\
    (exists r9 : R, r9 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)) /\
    (exists r10 : R, r10 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda10)) /\
    (exists r11 : R, r11 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda11)) /\
    (exists r12 : R, r12 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda12)).
Proof. repeat split; [ exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda10); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda11); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda12); reflexivity ].
Qed.

Theorem zHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) /\
    (exists r9 : R, r9 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)) /\
    (exists r10 : R, r10 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda10)) /\
    (exists r11 : R, r11 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda11)) /\
    (exists r12 : R, r12 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda12)).
Proof. repeat split; [ exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda10); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda11); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda12); reflexivity ].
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

Theorem yWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu6))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu7))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu8))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu9))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda10)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu10))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda11)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu11))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda12)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu12))).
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

Theorem zWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu6))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu7))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu8))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu9))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda10)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu10))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda11)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu11))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda12)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu12))).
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
  Dx_y : R;
  Dy_y : R;
  Dz_y : R;
  Bx_y : R;
  By_y : R;
  Bz_y : R;
  phi_y : R;
  psi_y : R;
  alpha_y : R;
  beta_x_y : R;
  beta_y_y : R;
  beta_z_y : R;
  Dx_z : R;
  Dy_z : R;
  Dz_z : R;
  Bx_z : R;
  By_z : R;
  Bz_z : R;
  phi_z : R;
  psi_z : R;
  alpha_z : R;
  beta_x_z : R;
  beta_y_z : R;
  beta_z_z : R;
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

Module DiffusiveFluxes3D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  yDiffusiveFlux : DiffusiveFlux.t;
  zDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes3D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let Dx_y := DU.(SpatialGradient.Dx_y) in
  let Dy_y := DU.(SpatialGradient.Dy_y) in
  let Dz_y := DU.(SpatialGradient.Dz_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in
  let phi_y := DU.(SpatialGradient.phi_y) in
  let psi_y := DU.(SpatialGradient.psi_y) in
  let alpha_y := DU.(SpatialGradient.alpha_y) in
  let beta_x_y := DU.(SpatialGradient.beta_x_y) in
  let beta_y_y := DU.(SpatialGradient.beta_y_y) in
  let beta_z_y := DU.(SpatialGradient.beta_z_y) in
  let Dx_z := DU.(SpatialGradient.Dx_z) in
  let Dy_z := DU.(SpatialGradient.Dy_z) in
  let Dz_z := DU.(SpatialGradient.Dz_z) in
  let Bx_z := DU.(SpatialGradient.Bx_z) in
  let By_z := DU.(SpatialGradient.By_z) in
  let Bz_z := DU.(SpatialGradient.Bz_z) in
  let phi_z := DU.(SpatialGradient.phi_z) in
  let psi_z := DU.(SpatialGradient.psi_z) in
  let alpha_z := DU.(SpatialGradient.alpha_z) in
  let beta_x_z := DU.(SpatialGradient.beta_x_z) in
  let beta_y_z := DU.(SpatialGradient.beta_y_z) in
  let beta_z_z := DU.(SpatialGradient.beta_z_z) in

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

Definition yDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let Dx_y := DU.(SpatialGradient.Dx_y) in
  let Dy_y := DU.(SpatialGradient.Dy_y) in
  let Dz_y := DU.(SpatialGradient.Dz_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in
  let phi_y := DU.(SpatialGradient.phi_y) in
  let psi_y := DU.(SpatialGradient.psi_y) in
  let alpha_y := DU.(SpatialGradient.alpha_y) in
  let beta_x_y := DU.(SpatialGradient.beta_x_y) in
  let beta_y_y := DU.(SpatialGradient.beta_y_y) in
  let beta_z_y := DU.(SpatialGradient.beta_z_y) in
  let Dx_z := DU.(SpatialGradient.Dx_z) in
  let Dy_z := DU.(SpatialGradient.Dy_z) in
  let Dz_z := DU.(SpatialGradient.Dz_z) in
  let Bx_z := DU.(SpatialGradient.Bx_z) in
  let By_z := DU.(SpatialGradient.By_z) in
  let Bz_z := DU.(SpatialGradient.Bz_z) in
  let phi_z := DU.(SpatialGradient.phi_z) in
  let psi_z := DU.(SpatialGradient.psi_z) in
  let alpha_z := DU.(SpatialGradient.alpha_z) in
  let beta_x_z := DU.(SpatialGradient.beta_x_z) in
  let beta_y_z := DU.(SpatialGradient.beta_y_z) in
  let beta_z_z := DU.(SpatialGradient.beta_z_z) in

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

Definition zDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let Dx_y := DU.(SpatialGradient.Dx_y) in
  let Dy_y := DU.(SpatialGradient.Dy_y) in
  let Dz_y := DU.(SpatialGradient.Dz_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in
  let phi_y := DU.(SpatialGradient.phi_y) in
  let psi_y := DU.(SpatialGradient.psi_y) in
  let alpha_y := DU.(SpatialGradient.alpha_y) in
  let beta_x_y := DU.(SpatialGradient.beta_x_y) in
  let beta_y_y := DU.(SpatialGradient.beta_y_y) in
  let beta_z_y := DU.(SpatialGradient.beta_z_y) in
  let Dx_z := DU.(SpatialGradient.Dx_z) in
  let Dy_z := DU.(SpatialGradient.Dy_z) in
  let Dz_z := DU.(SpatialGradient.Dz_z) in
  let Bx_z := DU.(SpatialGradient.Bx_z) in
  let By_z := DU.(SpatialGradient.By_z) in
  let Bz_z := DU.(SpatialGradient.Bz_z) in
  let phi_z := DU.(SpatialGradient.phi_z) in
  let psi_z := DU.(SpatialGradient.psi_z) in
  let alpha_z := DU.(SpatialGradient.alpha_z) in
  let beta_x_z := DU.(SpatialGradient.beta_x_z) in
  let beta_y_z := DU.(SpatialGradient.beta_y_z) in
  let beta_z_z := DU.(SpatialGradient.beta_z_z) in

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

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes3D.t :=
  {|
    DiffusiveFluxes3D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes3D.yDiffusiveFlux := yDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes3D.zDiffusiveFlux := zDiffusiveFluxExprs C P U DU;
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
        SpatialGradient.Dx_y := 0;
        SpatialGradient.Dy_y := 0;
        SpatialGradient.Dz_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
        SpatialGradient.phi_y := 0;
        SpatialGradient.psi_y := 0;
        SpatialGradient.alpha_y := 0;
        SpatialGradient.beta_x_y := 0;
        SpatialGradient.beta_y_y := 0;
        SpatialGradient.beta_z_y := 0;
        SpatialGradient.Dx_z := 0;
        SpatialGradient.Dy_z := 0;
        SpatialGradient.Dz_z := 0;
        SpatialGradient.Bx_z := 0;
        SpatialGradient.By_z := 0;
        SpatialGradient.Bz_z := 0;
        SpatialGradient.phi_z := 0;
        SpatialGradient.psi_z := 0;
        SpatialGradient.alpha_z := 0;
        SpatialGradient.beta_x_z := 0;
        SpatialGradient.beta_y_z := 0;
        SpatialGradient.beta_z_z := 0;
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

Theorem yDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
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
        SpatialGradient.Dx_y := 0;
        SpatialGradient.Dy_y := 0;
        SpatialGradient.Dz_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
        SpatialGradient.phi_y := 0;
        SpatialGradient.psi_y := 0;
        SpatialGradient.alpha_y := 0;
        SpatialGradient.beta_x_y := 0;
        SpatialGradient.beta_y_y := 0;
        SpatialGradient.beta_z_y := 0;
        SpatialGradient.Dx_z := 0;
        SpatialGradient.Dy_z := 0;
        SpatialGradient.Dz_z := 0;
        SpatialGradient.Bx_z := 0;
        SpatialGradient.By_z := 0;
        SpatialGradient.Bz_z := 0;
        SpatialGradient.phi_z := 0;
        SpatialGradient.psi_z := 0;
        SpatialGradient.alpha_z := 0;
        SpatialGradient.beta_x_z := 0;
        SpatialGradient.beta_y_z := 0;
        SpatialGradient.beta_z_z := 0;
      |} in
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Dx)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Dy)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Dz)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_phi)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_psi)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_alpha)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_beta_x)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_beta_y)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_beta_z)) = 0.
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

Theorem zDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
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
        SpatialGradient.Dx_y := 0;
        SpatialGradient.Dy_y := 0;
        SpatialGradient.Dz_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
        SpatialGradient.phi_y := 0;
        SpatialGradient.psi_y := 0;
        SpatialGradient.alpha_y := 0;
        SpatialGradient.beta_x_y := 0;
        SpatialGradient.beta_y_y := 0;
        SpatialGradient.beta_z_y := 0;
        SpatialGradient.Dx_z := 0;
        SpatialGradient.Dy_z := 0;
        SpatialGradient.Dz_z := 0;
        SpatialGradient.Bx_z := 0;
        SpatialGradient.By_z := 0;
        SpatialGradient.Bz_z := 0;
        SpatialGradient.phi_z := 0;
        SpatialGradient.psi_z := 0;
        SpatialGradient.alpha_z := 0;
        SpatialGradient.beta_x_z := 0;
        SpatialGradient.beta_y_z := 0;
        SpatialGradient.beta_z_z := 0;
      |} in
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Dx)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Dy)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Dz)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_phi)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_psi)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_alpha)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_beta_x)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_beta_y)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_beta_z)) = 0.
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
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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

End gr_hyperbolic_maxwell_3d.

Module gr_hyperbolic_maxwell_3d_hll.

Import gr_hyperbolic_maxwell_3d.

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

Module Waves3D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  yWaveFamily : WaveFamily.t;
  zWaveFamily : WaveFamily.t;
    }.
End Waves3D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let expr4 := (-(expr3)) in
  let expr5 := (alpha_R * c) in
  let expr6 := (-(expr5)) in
  let expr7 := (Rmin (expr4 - beta_x_L) (expr6 - beta_x_R)) in
  let expr8 := (Rmax (expr3 - beta_x_L) (expr5 - beta_x_R)) in
  let expr9 := (expr7 + expr8) in
  let expr10 := (c * c) in
  let expr11 := ((expr10 * (chi * phi_R)) - (expr10 * (chi * phi_L))) in
  let expr12 := (expr8 - expr7) in
  let expr13 := ((((1 / 2 : R) * (expr9 * expr1)) - expr11) / expr12) in
  let expr14 := (Dy_R - Dy_L) in
  let expr15 := ((1 / 2 : R) * expr14) in
  let expr16 := ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))) in
  let expr17 := (expr10 * expr16) in
  let expr18 := ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))) in
  let expr19 := (expr10 * expr18) in
  let expr20 := ((((1 / 2 : R) * (expr9 * expr14)) - (expr17 - expr19)) / expr12) in
  let expr21 := (Dz_R - Dz_L) in
  let expr22 := ((1 / 2 : R) * expr21) in
  let expr23 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R))) in
  let expr24 := (expr10 * expr23) in
  let expr25 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))) in
  let expr26 := (expr10 * expr25) in
  let expr27 := ((((1 / 2 : R) * (expr9 * expr21)) - ((-(expr24)) - (-(expr26)))) / expr12) in
  let expr28 := (Bx_R - Bx_L) in
  let expr29 := ((1 / 2 : R) * expr28) in
  let expr30 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr31 := ((((1 / 2 : R) * (expr9 * expr28)) - expr30) / expr12) in
  let expr32 := (By_R - By_L) in
  let expr33 := ((1 / 2 : R) * expr32) in
  let expr34 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))) in
  let expr35 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))) in
  let expr36 := ((((1 / 2 : R) * (expr9 * expr32)) - ((-(expr34)) - (-(expr35)))) / expr12) in
  let expr37 := (Bz_R - Bz_L) in
  let expr38 := ((1 / 2 : R) * expr37) in
  let expr39 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) in
  let expr40 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))) in
  let expr41 := ((((1 / 2 : R) * (expr9 * expr37)) - (expr39 - expr40)) / expr12) in
  let expr42 := (phi_R - phi_L) in
  let expr43 := ((1 / 2 : R) * expr42) in
  let expr44 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R))) in
  let expr45 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))) in
  let expr46 := ((((1 / 2 : R) * (expr9 * expr42)) - ((chi * expr44) - (chi * expr45))) / expr12) in
  let expr47 := (psi_R - psi_L) in
  let expr48 := ((1 / 2 : R) * expr47) in
  let expr49 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R))) in
  let expr50 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L))) in
  let expr51 := ((((1 / 2 : R) * (expr9 * expr47)) - ((expr10 * (gamma * expr49)) - (expr10 * (gamma * expr50)))) /
    expr12) in
  let expr52 := (alpha_R - alpha_L) in
  let expr53 := ((1 / 2 : R) * expr52) in
  let expr54 := (0 - 0) in
  let expr55 := ((((1 / 2 : R) * (expr9 * expr52)) - expr54) / expr12) in
  let expr56 := (beta_x_R - beta_x_L) in
  let expr57 := ((1 / 2 : R) * expr56) in
  let expr58 := ((((1 / 2 : R) * (expr9 * expr56)) - expr54) / expr12) in
  let expr59 := (beta_y_R - beta_y_L) in
  let expr60 := ((1 / 2 : R) * expr59) in
  let expr61 := ((((1 / 2 : R) * (expr9 * expr59)) - expr54) / expr12) in
  let expr62 := (beta_z_R - beta_z_L) in
  let expr63 := ((1 / 2 : R) * expr62) in
  let expr64 := ((((1 / 2 : R) * (expr9 * expr62)) - expr54) / expr12) in
  let expr65 := (Rmin (expr4 - beta_y_L) (expr6 - beta_y_R)) in
  let expr66 := (Rmax (expr3 - beta_y_L) (expr5 - beta_y_R)) in
  let expr67 := (expr65 + expr66) in
  let expr68 := (expr66 - expr65) in
  let expr69 := ((((1 / 2 : R) * (expr67 * expr1)) - ((-(expr17)) - (-(expr19)))) / expr68) in
  let expr70 := ((((1 / 2 : R) * (expr67 * expr14)) - expr11) / expr68) in
  let expr71 := (expr10 * expr49) in
  let expr72 := (expr10 * expr50) in
  let expr73 := ((((1 / 2 : R) * (expr67 * expr21)) - (expr71 - expr72)) / expr68) in
  let expr74 := ((((1 / 2 : R) * (expr67 * expr28)) - (expr34 - expr35)) / expr68) in
  let expr75 := ((((1 / 2 : R) * (expr67 * expr32)) - expr30) / expr68) in
  let expr76 := ((((1 / 2 : R) * (expr67 * expr37)) - ((-(expr44)) - (-(expr45)))) / expr68) in
  let expr77 := ((((1 / 2 : R) * (expr67 * expr42)) - ((chi * expr39) - (chi * expr40))) / expr68) in
  let expr78 := ((((1 / 2 : R) * (expr67 * expr47)) - ((expr10 * (gamma * expr23)) - (expr10 * (gamma * expr25)))) /
    expr68) in
  let expr79 := ((((1 / 2 : R) * (expr67 * expr52)) - expr54) / expr68) in
  let expr80 := ((((1 / 2 : R) * (expr67 * expr56)) - expr54) / expr68) in
  let expr81 := ((((1 / 2 : R) * (expr67 * expr59)) - expr54) / expr68) in
  let expr82 := ((((1 / 2 : R) * (expr67 * expr62)) - expr54) / expr68) in
  let expr83 := (Rmin (expr4 - beta_z_L) (expr6 - beta_z_R)) in
  let expr84 := (Rmax (expr3 - beta_z_L) (expr5 - beta_z_R)) in
  let expr85 := (expr83 + expr84) in
  let expr86 := (expr84 - expr83) in
  let expr87 := ((((1 / 2 : R) * (expr85 * expr1)) - (expr24 - expr26)) / expr86) in
  let expr88 := ((((1 / 2 : R) * (expr85 * expr14)) - ((-(expr71)) - (-(expr72)))) / expr86) in
  let expr89 := ((((1 / 2 : R) * (expr85 * expr21)) - expr11) / expr86) in
  let expr90 := ((((1 / 2 : R) * (expr85 * expr28)) - ((-(expr39)) - (-(expr40)))) / expr86) in
  let expr91 := ((((1 / 2 : R) * (expr85 * expr32)) - (expr44 - expr45)) / expr86) in
  let expr92 := ((((1 / 2 : R) * (expr85 * expr37)) - expr30) / expr86) in
  let expr93 := ((((1 / 2 : R) * (expr85 * expr42)) - ((chi * expr34) - (chi * expr35))) / expr86) in
  let expr94 := ((((1 / 2 : R) * (expr85 * expr47)) - ((expr10 * (gamma * expr16)) - (expr10 * (gamma * expr18)))) /
    expr86) in
  let expr95 := ((((1 / 2 : R) * (expr85 * expr52)) - expr54) / expr86) in
  let expr96 := ((((1 / 2 : R) * (expr85 * expr56)) - expr54) / expr86) in
  let expr97 := ((((1 / 2 : R) * (expr85 * expr59)) - expr54) / expr86) in
  let expr98 := ((((1 / 2 : R) * (expr85 * expr62)) - expr54) / expr86) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Dx := (expr2 + expr13);
        Wave.wave_Dy := (expr15 + expr20);
        Wave.wave_Dz := (expr22 + expr27);
        Wave.wave_Bx := (expr29 + expr31);
        Wave.wave_By := (expr33 + expr36);
        Wave.wave_Bz := (expr38 + expr41);
        Wave.wave_phi := (expr43 + expr46);
        Wave.wave_psi := (expr48 + expr51);
        Wave.wave_alpha := (expr53 + expr55);
        Wave.wave_beta_x := (expr57 + expr58);
        Wave.wave_beta_y := (expr60 + expr61);
        Wave.wave_beta_z := (expr63 + expr64);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Dx := (expr2 - expr13);
        Wave.wave_Dy := (expr15 - expr20);
        Wave.wave_Dz := (expr22 - expr27);
        Wave.wave_Bx := (expr29 - expr31);
        Wave.wave_By := (expr33 - expr36);
        Wave.wave_Bz := (expr38 - expr41);
        Wave.wave_phi := (expr43 - expr46);
        Wave.wave_psi := (expr48 - expr51);
        Wave.wave_alpha := (expr53 - expr55);
        Wave.wave_beta_x := (expr57 - expr58);
        Wave.wave_beta_y := (expr60 - expr61);
        Wave.wave_beta_z := (expr63 - expr64);
      |};
  |}.

Definition yWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let expr4 := (-(expr3)) in
  let expr5 := (alpha_R * c) in
  let expr6 := (-(expr5)) in
  let expr7 := (Rmin (expr4 - beta_x_L) (expr6 - beta_x_R)) in
  let expr8 := (Rmax (expr3 - beta_x_L) (expr5 - beta_x_R)) in
  let expr9 := (expr7 + expr8) in
  let expr10 := (c * c) in
  let expr11 := ((expr10 * (chi * phi_R)) - (expr10 * (chi * phi_L))) in
  let expr12 := (expr8 - expr7) in
  let expr13 := ((((1 / 2 : R) * (expr9 * expr1)) - expr11) / expr12) in
  let expr14 := (Dy_R - Dy_L) in
  let expr15 := ((1 / 2 : R) * expr14) in
  let expr16 := ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))) in
  let expr17 := (expr10 * expr16) in
  let expr18 := ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))) in
  let expr19 := (expr10 * expr18) in
  let expr20 := ((((1 / 2 : R) * (expr9 * expr14)) - (expr17 - expr19)) / expr12) in
  let expr21 := (Dz_R - Dz_L) in
  let expr22 := ((1 / 2 : R) * expr21) in
  let expr23 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R))) in
  let expr24 := (expr10 * expr23) in
  let expr25 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))) in
  let expr26 := (expr10 * expr25) in
  let expr27 := ((((1 / 2 : R) * (expr9 * expr21)) - ((-(expr24)) - (-(expr26)))) / expr12) in
  let expr28 := (Bx_R - Bx_L) in
  let expr29 := ((1 / 2 : R) * expr28) in
  let expr30 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr31 := ((((1 / 2 : R) * (expr9 * expr28)) - expr30) / expr12) in
  let expr32 := (By_R - By_L) in
  let expr33 := ((1 / 2 : R) * expr32) in
  let expr34 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))) in
  let expr35 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))) in
  let expr36 := ((((1 / 2 : R) * (expr9 * expr32)) - ((-(expr34)) - (-(expr35)))) / expr12) in
  let expr37 := (Bz_R - Bz_L) in
  let expr38 := ((1 / 2 : R) * expr37) in
  let expr39 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) in
  let expr40 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))) in
  let expr41 := ((((1 / 2 : R) * (expr9 * expr37)) - (expr39 - expr40)) / expr12) in
  let expr42 := (phi_R - phi_L) in
  let expr43 := ((1 / 2 : R) * expr42) in
  let expr44 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R))) in
  let expr45 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))) in
  let expr46 := ((((1 / 2 : R) * (expr9 * expr42)) - ((chi * expr44) - (chi * expr45))) / expr12) in
  let expr47 := (psi_R - psi_L) in
  let expr48 := ((1 / 2 : R) * expr47) in
  let expr49 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R))) in
  let expr50 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L))) in
  let expr51 := ((((1 / 2 : R) * (expr9 * expr47)) - ((expr10 * (gamma * expr49)) - (expr10 * (gamma * expr50)))) /
    expr12) in
  let expr52 := (alpha_R - alpha_L) in
  let expr53 := ((1 / 2 : R) * expr52) in
  let expr54 := (0 - 0) in
  let expr55 := ((((1 / 2 : R) * (expr9 * expr52)) - expr54) / expr12) in
  let expr56 := (beta_x_R - beta_x_L) in
  let expr57 := ((1 / 2 : R) * expr56) in
  let expr58 := ((((1 / 2 : R) * (expr9 * expr56)) - expr54) / expr12) in
  let expr59 := (beta_y_R - beta_y_L) in
  let expr60 := ((1 / 2 : R) * expr59) in
  let expr61 := ((((1 / 2 : R) * (expr9 * expr59)) - expr54) / expr12) in
  let expr62 := (beta_z_R - beta_z_L) in
  let expr63 := ((1 / 2 : R) * expr62) in
  let expr64 := ((((1 / 2 : R) * (expr9 * expr62)) - expr54) / expr12) in
  let expr65 := (Rmin (expr4 - beta_y_L) (expr6 - beta_y_R)) in
  let expr66 := (Rmax (expr3 - beta_y_L) (expr5 - beta_y_R)) in
  let expr67 := (expr65 + expr66) in
  let expr68 := (expr66 - expr65) in
  let expr69 := ((((1 / 2 : R) * (expr67 * expr1)) - ((-(expr17)) - (-(expr19)))) / expr68) in
  let expr70 := ((((1 / 2 : R) * (expr67 * expr14)) - expr11) / expr68) in
  let expr71 := (expr10 * expr49) in
  let expr72 := (expr10 * expr50) in
  let expr73 := ((((1 / 2 : R) * (expr67 * expr21)) - (expr71 - expr72)) / expr68) in
  let expr74 := ((((1 / 2 : R) * (expr67 * expr28)) - (expr34 - expr35)) / expr68) in
  let expr75 := ((((1 / 2 : R) * (expr67 * expr32)) - expr30) / expr68) in
  let expr76 := ((((1 / 2 : R) * (expr67 * expr37)) - ((-(expr44)) - (-(expr45)))) / expr68) in
  let expr77 := ((((1 / 2 : R) * (expr67 * expr42)) - ((chi * expr39) - (chi * expr40))) / expr68) in
  let expr78 := ((((1 / 2 : R) * (expr67 * expr47)) - ((expr10 * (gamma * expr23)) - (expr10 * (gamma * expr25)))) /
    expr68) in
  let expr79 := ((((1 / 2 : R) * (expr67 * expr52)) - expr54) / expr68) in
  let expr80 := ((((1 / 2 : R) * (expr67 * expr56)) - expr54) / expr68) in
  let expr81 := ((((1 / 2 : R) * (expr67 * expr59)) - expr54) / expr68) in
  let expr82 := ((((1 / 2 : R) * (expr67 * expr62)) - expr54) / expr68) in
  let expr83 := (Rmin (expr4 - beta_z_L) (expr6 - beta_z_R)) in
  let expr84 := (Rmax (expr3 - beta_z_L) (expr5 - beta_z_R)) in
  let expr85 := (expr83 + expr84) in
  let expr86 := (expr84 - expr83) in
  let expr87 := ((((1 / 2 : R) * (expr85 * expr1)) - (expr24 - expr26)) / expr86) in
  let expr88 := ((((1 / 2 : R) * (expr85 * expr14)) - ((-(expr71)) - (-(expr72)))) / expr86) in
  let expr89 := ((((1 / 2 : R) * (expr85 * expr21)) - expr11) / expr86) in
  let expr90 := ((((1 / 2 : R) * (expr85 * expr28)) - ((-(expr39)) - (-(expr40)))) / expr86) in
  let expr91 := ((((1 / 2 : R) * (expr85 * expr32)) - (expr44 - expr45)) / expr86) in
  let expr92 := ((((1 / 2 : R) * (expr85 * expr37)) - expr30) / expr86) in
  let expr93 := ((((1 / 2 : R) * (expr85 * expr42)) - ((chi * expr34) - (chi * expr35))) / expr86) in
  let expr94 := ((((1 / 2 : R) * (expr85 * expr47)) - ((expr10 * (gamma * expr16)) - (expr10 * (gamma * expr18)))) /
    expr86) in
  let expr95 := ((((1 / 2 : R) * (expr85 * expr52)) - expr54) / expr86) in
  let expr96 := ((((1 / 2 : R) * (expr85 * expr56)) - expr54) / expr86) in
  let expr97 := ((((1 / 2 : R) * (expr85 * expr59)) - expr54) / expr86) in
  let expr98 := ((((1 / 2 : R) * (expr85 * expr62)) - expr54) / expr86) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Dx := (expr2 + expr69);
        Wave.wave_Dy := (expr15 + expr70);
        Wave.wave_Dz := (expr22 + expr73);
        Wave.wave_Bx := (expr29 + expr74);
        Wave.wave_By := (expr33 + expr75);
        Wave.wave_Bz := (expr38 + expr76);
        Wave.wave_phi := (expr43 + expr77);
        Wave.wave_psi := (expr48 + expr78);
        Wave.wave_alpha := (expr53 + expr79);
        Wave.wave_beta_x := (expr57 + expr80);
        Wave.wave_beta_y := (expr60 + expr81);
        Wave.wave_beta_z := (expr63 + expr82);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Dx := (expr2 - expr69);
        Wave.wave_Dy := (expr15 - expr70);
        Wave.wave_Dz := (expr22 - expr73);
        Wave.wave_Bx := (expr29 - expr74);
        Wave.wave_By := (expr33 - expr75);
        Wave.wave_Bz := (expr38 - expr76);
        Wave.wave_phi := (expr43 - expr77);
        Wave.wave_psi := (expr48 - expr78);
        Wave.wave_alpha := (expr53 - expr79);
        Wave.wave_beta_x := (expr57 - expr80);
        Wave.wave_beta_y := (expr60 - expr81);
        Wave.wave_beta_z := (expr63 - expr82);
      |};
  |}.

Definition zWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let expr4 := (-(expr3)) in
  let expr5 := (alpha_R * c) in
  let expr6 := (-(expr5)) in
  let expr7 := (Rmin (expr4 - beta_x_L) (expr6 - beta_x_R)) in
  let expr8 := (Rmax (expr3 - beta_x_L) (expr5 - beta_x_R)) in
  let expr9 := (expr7 + expr8) in
  let expr10 := (c * c) in
  let expr11 := ((expr10 * (chi * phi_R)) - (expr10 * (chi * phi_L))) in
  let expr12 := (expr8 - expr7) in
  let expr13 := ((((1 / 2 : R) * (expr9 * expr1)) - expr11) / expr12) in
  let expr14 := (Dy_R - Dy_L) in
  let expr15 := ((1 / 2 : R) * expr14) in
  let expr16 := ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))) in
  let expr17 := (expr10 * expr16) in
  let expr18 := ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))) in
  let expr19 := (expr10 * expr18) in
  let expr20 := ((((1 / 2 : R) * (expr9 * expr14)) - (expr17 - expr19)) / expr12) in
  let expr21 := (Dz_R - Dz_L) in
  let expr22 := ((1 / 2 : R) * expr21) in
  let expr23 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R))) in
  let expr24 := (expr10 * expr23) in
  let expr25 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))) in
  let expr26 := (expr10 * expr25) in
  let expr27 := ((((1 / 2 : R) * (expr9 * expr21)) - ((-(expr24)) - (-(expr26)))) / expr12) in
  let expr28 := (Bx_R - Bx_L) in
  let expr29 := ((1 / 2 : R) * expr28) in
  let expr30 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr31 := ((((1 / 2 : R) * (expr9 * expr28)) - expr30) / expr12) in
  let expr32 := (By_R - By_L) in
  let expr33 := ((1 / 2 : R) * expr32) in
  let expr34 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))) in
  let expr35 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))) in
  let expr36 := ((((1 / 2 : R) * (expr9 * expr32)) - ((-(expr34)) - (-(expr35)))) / expr12) in
  let expr37 := (Bz_R - Bz_L) in
  let expr38 := ((1 / 2 : R) * expr37) in
  let expr39 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) in
  let expr40 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))) in
  let expr41 := ((((1 / 2 : R) * (expr9 * expr37)) - (expr39 - expr40)) / expr12) in
  let expr42 := (phi_R - phi_L) in
  let expr43 := ((1 / 2 : R) * expr42) in
  let expr44 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R))) in
  let expr45 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))) in
  let expr46 := ((((1 / 2 : R) * (expr9 * expr42)) - ((chi * expr44) - (chi * expr45))) / expr12) in
  let expr47 := (psi_R - psi_L) in
  let expr48 := ((1 / 2 : R) * expr47) in
  let expr49 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R))) in
  let expr50 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L))) in
  let expr51 := ((((1 / 2 : R) * (expr9 * expr47)) - ((expr10 * (gamma * expr49)) - (expr10 * (gamma * expr50)))) /
    expr12) in
  let expr52 := (alpha_R - alpha_L) in
  let expr53 := ((1 / 2 : R) * expr52) in
  let expr54 := (0 - 0) in
  let expr55 := ((((1 / 2 : R) * (expr9 * expr52)) - expr54) / expr12) in
  let expr56 := (beta_x_R - beta_x_L) in
  let expr57 := ((1 / 2 : R) * expr56) in
  let expr58 := ((((1 / 2 : R) * (expr9 * expr56)) - expr54) / expr12) in
  let expr59 := (beta_y_R - beta_y_L) in
  let expr60 := ((1 / 2 : R) * expr59) in
  let expr61 := ((((1 / 2 : R) * (expr9 * expr59)) - expr54) / expr12) in
  let expr62 := (beta_z_R - beta_z_L) in
  let expr63 := ((1 / 2 : R) * expr62) in
  let expr64 := ((((1 / 2 : R) * (expr9 * expr62)) - expr54) / expr12) in
  let expr65 := (Rmin (expr4 - beta_y_L) (expr6 - beta_y_R)) in
  let expr66 := (Rmax (expr3 - beta_y_L) (expr5 - beta_y_R)) in
  let expr67 := (expr65 + expr66) in
  let expr68 := (expr66 - expr65) in
  let expr69 := ((((1 / 2 : R) * (expr67 * expr1)) - ((-(expr17)) - (-(expr19)))) / expr68) in
  let expr70 := ((((1 / 2 : R) * (expr67 * expr14)) - expr11) / expr68) in
  let expr71 := (expr10 * expr49) in
  let expr72 := (expr10 * expr50) in
  let expr73 := ((((1 / 2 : R) * (expr67 * expr21)) - (expr71 - expr72)) / expr68) in
  let expr74 := ((((1 / 2 : R) * (expr67 * expr28)) - (expr34 - expr35)) / expr68) in
  let expr75 := ((((1 / 2 : R) * (expr67 * expr32)) - expr30) / expr68) in
  let expr76 := ((((1 / 2 : R) * (expr67 * expr37)) - ((-(expr44)) - (-(expr45)))) / expr68) in
  let expr77 := ((((1 / 2 : R) * (expr67 * expr42)) - ((chi * expr39) - (chi * expr40))) / expr68) in
  let expr78 := ((((1 / 2 : R) * (expr67 * expr47)) - ((expr10 * (gamma * expr23)) - (expr10 * (gamma * expr25)))) /
    expr68) in
  let expr79 := ((((1 / 2 : R) * (expr67 * expr52)) - expr54) / expr68) in
  let expr80 := ((((1 / 2 : R) * (expr67 * expr56)) - expr54) / expr68) in
  let expr81 := ((((1 / 2 : R) * (expr67 * expr59)) - expr54) / expr68) in
  let expr82 := ((((1 / 2 : R) * (expr67 * expr62)) - expr54) / expr68) in
  let expr83 := (Rmin (expr4 - beta_z_L) (expr6 - beta_z_R)) in
  let expr84 := (Rmax (expr3 - beta_z_L) (expr5 - beta_z_R)) in
  let expr85 := (expr83 + expr84) in
  let expr86 := (expr84 - expr83) in
  let expr87 := ((((1 / 2 : R) * (expr85 * expr1)) - (expr24 - expr26)) / expr86) in
  let expr88 := ((((1 / 2 : R) * (expr85 * expr14)) - ((-(expr71)) - (-(expr72)))) / expr86) in
  let expr89 := ((((1 / 2 : R) * (expr85 * expr21)) - expr11) / expr86) in
  let expr90 := ((((1 / 2 : R) * (expr85 * expr28)) - ((-(expr39)) - (-(expr40)))) / expr86) in
  let expr91 := ((((1 / 2 : R) * (expr85 * expr32)) - (expr44 - expr45)) / expr86) in
  let expr92 := ((((1 / 2 : R) * (expr85 * expr37)) - expr30) / expr86) in
  let expr93 := ((((1 / 2 : R) * (expr85 * expr42)) - ((chi * expr34) - (chi * expr35))) / expr86) in
  let expr94 := ((((1 / 2 : R) * (expr85 * expr47)) - ((expr10 * (gamma * expr16)) - (expr10 * (gamma * expr18)))) /
    expr86) in
  let expr95 := ((((1 / 2 : R) * (expr85 * expr52)) - expr54) / expr86) in
  let expr96 := ((((1 / 2 : R) * (expr85 * expr56)) - expr54) / expr86) in
  let expr97 := ((((1 / 2 : R) * (expr85 * expr59)) - expr54) / expr86) in
  let expr98 := ((((1 / 2 : R) * (expr85 * expr62)) - expr54) / expr86) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Dx := (expr2 + expr87);
        Wave.wave_Dy := (expr15 + expr88);
        Wave.wave_Dz := (expr22 + expr89);
        Wave.wave_Bx := (expr29 + expr90);
        Wave.wave_By := (expr33 + expr91);
        Wave.wave_Bz := (expr38 + expr92);
        Wave.wave_phi := (expr43 + expr93);
        Wave.wave_psi := (expr48 + expr94);
        Wave.wave_alpha := (expr53 + expr95);
        Wave.wave_beta_x := (expr57 + expr96);
        Wave.wave_beta_y := (expr60 + expr97);
        Wave.wave_beta_z := (expr63 + expr98);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Dx := (expr2 - expr87);
        Wave.wave_Dy := (expr15 - expr88);
        Wave.wave_Dz := (expr22 - expr89);
        Wave.wave_Bx := (expr29 - expr90);
        Wave.wave_By := (expr33 - expr91);
        Wave.wave_Bz := (expr38 - expr92);
        Wave.wave_phi := (expr43 - expr93);
        Wave.wave_psi := (expr48 - expr94);
        Wave.wave_alpha := (expr53 - expr95);
        Wave.wave_beta_x := (expr57 - expr96);
        Wave.wave_beta_y := (expr60 - expr97);
        Wave.wave_beta_z := (expr63 - expr98);
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves3D.t :=
  {|
    Waves3D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves3D.yWaveFamily := yWaveFamilyExprs CL CR UL UR P;
    Waves3D.zWaveFamily := zWaveFamilyExprs CL CR UL UR P;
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

Theorem yWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Dx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Dx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Dy)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Dy)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Dz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Dz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_By)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_By)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_phi)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_phi)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_psi)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_psi)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_alpha)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_alpha)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_beta_x)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_beta_x)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_beta_y)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_beta_y)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_beta_z)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_beta_z)) = 0.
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

Theorem zWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Dx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Dx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Dy)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Dy)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Dz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Dz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_By)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_By)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_phi)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_phi)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_psi)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_psi)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_alpha)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_alpha)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_beta_x)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_beta_x)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_beta_y)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_beta_y)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_beta_z)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_beta_z)) = 0.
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

Module StateJumps3D.
    Record t := mk {
          xStateJump : StateJump.t;
  yStateJump : StateJump.t;
  zStateJump : StateJump.t;
    }.
End StateJumps3D.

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

Definition yStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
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

Definition zStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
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

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps3D.t :=
  {|
    StateJumps3D.xStateJump := xStateJumpExprs UL UR;
    StateJumps3D.yStateJump := yStateJumpExprs UL UR;
    StateJumps3D.zStateJump := zStateJumpExprs UL UR;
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

Module WaveSums3D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  yWaveSum : WaveSum.t;
  zWaveSum : WaveSum.t;
    }.
End WaveSums3D.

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

Definition yWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_Dx := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx);
    WaveSum.wave_sum_Dy := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy);
    WaveSum.wave_sum_Dz := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz);
    WaveSum.wave_sum_Bx := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz);
    WaveSum.wave_sum_phi := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi);
    WaveSum.wave_sum_psi := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi);
    WaveSum.wave_sum_alpha := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha);
    WaveSum.wave_sum_beta_x := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x);
    WaveSum.wave_sum_beta_y := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y);
    WaveSum.wave_sum_beta_z := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z)
  |}.

Definition zWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_Dx := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx);
    WaveSum.wave_sum_Dy := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy);
    WaveSum.wave_sum_Dz := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz);
    WaveSum.wave_sum_Bx := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz);
    WaveSum.wave_sum_phi := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi);
    WaveSum.wave_sum_psi := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi);
    WaveSum.wave_sum_alpha := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha);
    WaveSum.wave_sum_beta_x := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x);
    WaveSum.wave_sum_beta_y := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y);
    WaveSum.wave_sum_beta_z := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums3D.t :=
  {|
    WaveSums3D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums3D.yWaveSum := yWaveSumExprs CL CR UL UR P;
    WaveSums3D.zWaveSum := zWaveSumExprs CL CR UL UR P;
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

Theorem yWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((yStateJumpExprs UL UR).(StateJump.jump_Dx) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Dx)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Dy) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Dy)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Dz) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Dz)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Bx) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bx)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_By) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_By)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Bz) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_phi) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_phi)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_psi) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_psi)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_alpha) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_alpha)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_beta_x) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_beta_x)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_beta_y) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_beta_y)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_beta_z) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_beta_z)).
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

Theorem zWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((zStateJumpExprs UL UR).(StateJump.jump_Dx) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Dx)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Dy) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Dy)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Dz) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Dz)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Bx) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bx)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_By) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_By)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Bz) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_phi) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_phi)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_psi) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_psi)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_alpha) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_alpha)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_beta_x) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_beta_x)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_beta_y) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_beta_y)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_beta_z) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_beta_z)).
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

Module Speeds3D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  ySpeedFamily : SpeedFamily.t;
  zSpeedFamily : SpeedFamily.t;
    }.
End Speeds3D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let expr2 := (-(expr1)) in
  let expr3 := (alpha_R * c) in
  let expr4 := (-(expr3)) in
  {|
    SpeedFamily.speed1 := (Rmin (expr2 - beta_x_L) (expr4 - beta_x_R));
    SpeedFamily.speed2 := (Rmax (expr1 - beta_x_L) (expr3 - beta_x_R));
  |}.

Definition ySpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let expr2 := (-(expr1)) in
  let expr3 := (alpha_R * c) in
  let expr4 := (-(expr3)) in
  {|
    SpeedFamily.speed1 := (Rmin (expr2 - beta_y_L) (expr4 - beta_y_R));
    SpeedFamily.speed2 := (Rmax (expr1 - beta_y_L) (expr3 - beta_y_R));
  |}.

Definition zSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let expr2 := (-(expr1)) in
  let expr3 := (alpha_R * c) in
  let expr4 := (-(expr3)) in
  {|
    SpeedFamily.speed1 := (Rmin (expr2 - beta_z_L) (expr4 - beta_z_R));
    SpeedFamily.speed2 := (Rmax (expr1 - beta_z_L) (expr3 - beta_z_R));
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds3D.t :=
  {|
    Speeds3D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds3D.ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P;
    Speeds3D.zSpeedFamily := zSpeedFamilyExprs CL CR UL UR P;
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

Module Fluctuations3D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  yFluctuation : Fluctuation.t;
  zFluctuation : Fluctuation.t;
    }.
End Fluctuations3D.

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

Definition yLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Dx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dy := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_alpha := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_x := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_y := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_z := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition zLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Dx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dy := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_alpha := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_x := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_y := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_z := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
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

Definition yRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Dx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dy := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_alpha := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_x := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_y := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_z := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition zRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Dx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dy := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Dz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_alpha := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_x := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_y := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_beta_z := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations3D.t :=
  {|
    Fluctuations3D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations3D.yFluctuation := yLeftFluctuationExprs CL CR UL UR P;
    Fluctuations3D.zFluctuation := zLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations3D.t :=
  {|
    Fluctuations3D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations3D.yFluctuation := yRightFluctuationExprs CL CR UL UR P;
    Fluctuations3D.zFluctuation := zRightFluctuationExprs CL CR UL UR P;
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

Theorem yLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dx)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dy)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dz)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_alpha)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_x)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_y)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_z)) = 0.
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

Theorem zLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dx)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dy)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dz)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_alpha)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_x)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_y)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_z)) = 0.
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

Theorem yRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dx)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dy)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dz)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_alpha)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_x)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_y)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_z)) = 0.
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

Theorem zRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dx)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dy)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Dz)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_alpha)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_x)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_y)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_beta_z)) = 0.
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

Module FluxJumps3D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  yFluxJump : FluxJump.t;
  zFluxJump : FluxJump.t;
    }.
End FluxJumps3D.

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

Definition yFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_Dx := (yFluxExprs CR P UR).(Flux.flux_Dx) - (yFluxExprs CL P UL).(Flux.flux_Dx);
    FluxJump.flux_jump_Dy := (yFluxExprs CR P UR).(Flux.flux_Dy) - (yFluxExprs CL P UL).(Flux.flux_Dy);
    FluxJump.flux_jump_Dz := (yFluxExprs CR P UR).(Flux.flux_Dz) - (yFluxExprs CL P UL).(Flux.flux_Dz);
    FluxJump.flux_jump_Bx := (yFluxExprs CR P UR).(Flux.flux_Bx) - (yFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (yFluxExprs CR P UR).(Flux.flux_By) - (yFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (yFluxExprs CR P UR).(Flux.flux_Bz) - (yFluxExprs CL P UL).(Flux.flux_Bz);
    FluxJump.flux_jump_phi := (yFluxExprs CR P UR).(Flux.flux_phi) - (yFluxExprs CL P UL).(Flux.flux_phi);
    FluxJump.flux_jump_psi := (yFluxExprs CR P UR).(Flux.flux_psi) - (yFluxExprs CL P UL).(Flux.flux_psi);
    FluxJump.flux_jump_alpha := (yFluxExprs CR P UR).(Flux.flux_alpha) - (yFluxExprs CL P UL).(Flux.flux_alpha);
    FluxJump.flux_jump_beta_x := (yFluxExprs CR P UR).(Flux.flux_beta_x) - (yFluxExprs CL P UL).(Flux.flux_beta_x);
    FluxJump.flux_jump_beta_y := (yFluxExprs CR P UR).(Flux.flux_beta_y) - (yFluxExprs CL P UL).(Flux.flux_beta_y);
    FluxJump.flux_jump_beta_z := (yFluxExprs CR P UR).(Flux.flux_beta_z) - (yFluxExprs CL P UL).(Flux.flux_beta_z)
  |}.

Definition zFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_Dx := (zFluxExprs CR P UR).(Flux.flux_Dx) - (zFluxExprs CL P UL).(Flux.flux_Dx);
    FluxJump.flux_jump_Dy := (zFluxExprs CR P UR).(Flux.flux_Dy) - (zFluxExprs CL P UL).(Flux.flux_Dy);
    FluxJump.flux_jump_Dz := (zFluxExprs CR P UR).(Flux.flux_Dz) - (zFluxExprs CL P UL).(Flux.flux_Dz);
    FluxJump.flux_jump_Bx := (zFluxExprs CR P UR).(Flux.flux_Bx) - (zFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (zFluxExprs CR P UR).(Flux.flux_By) - (zFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (zFluxExprs CR P UR).(Flux.flux_Bz) - (zFluxExprs CL P UL).(Flux.flux_Bz);
    FluxJump.flux_jump_phi := (zFluxExprs CR P UR).(Flux.flux_phi) - (zFluxExprs CL P UL).(Flux.flux_phi);
    FluxJump.flux_jump_psi := (zFluxExprs CR P UR).(Flux.flux_psi) - (zFluxExprs CL P UL).(Flux.flux_psi);
    FluxJump.flux_jump_alpha := (zFluxExprs CR P UR).(Flux.flux_alpha) - (zFluxExprs CL P UL).(Flux.flux_alpha);
    FluxJump.flux_jump_beta_x := (zFluxExprs CR P UR).(Flux.flux_beta_x) - (zFluxExprs CL P UL).(Flux.flux_beta_x);
    FluxJump.flux_jump_beta_y := (zFluxExprs CR P UR).(Flux.flux_beta_y) - (zFluxExprs CL P UL).(Flux.flux_beta_y);
    FluxJump.flux_jump_beta_z := (zFluxExprs CR P UR).(Flux.flux_beta_z) - (zFluxExprs CL P UL).(Flux.flux_beta_z)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps3D.t :=
  {|
    FluxJumps3D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps3D.yFluxJump := yFluxJumpExprs CL CR UL UR P;
    FluxJumps3D.zFluxJump := zFluxJumpExprs CL CR UL UR P;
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

Module FluctuationSums3D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  yFluctuationSum : FluctuationSum.t;
  zFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums3D.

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

Definition yFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_Dx := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dx) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dx);
    FluctuationSum.fluctuation_sum_Dy := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dy) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dy);
    FluctuationSum.fluctuation_sum_Dz := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dz) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dz);
    FluctuationSum.fluctuation_sum_Bx := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz);
    FluctuationSum.fluctuation_sum_phi := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi);
    FluctuationSum.fluctuation_sum_psi := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi);
    FluctuationSum.fluctuation_sum_alpha := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_alpha) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_alpha);
    FluctuationSum.fluctuation_sum_beta_x := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_x) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_x);
    FluctuationSum.fluctuation_sum_beta_y := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_y) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_y);
    FluctuationSum.fluctuation_sum_beta_z := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_z) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_z)
  |}.

Definition zFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_Dx := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dx) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dx);
    FluctuationSum.fluctuation_sum_Dy := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dy) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dy);
    FluctuationSum.fluctuation_sum_Dz := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dz) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Dz);
    FluctuationSum.fluctuation_sum_Bx := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz);
    FluctuationSum.fluctuation_sum_phi := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi);
    FluctuationSum.fluctuation_sum_psi := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi);
    FluctuationSum.fluctuation_sum_alpha := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_alpha) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_alpha);
    FluctuationSum.fluctuation_sum_beta_x := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_x) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_x);
    FluctuationSum.fluctuation_sum_beta_y := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_y) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_y);
    FluctuationSum.fluctuation_sum_beta_z := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_z) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_beta_z)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums3D.t :=
  {|
    FluctuationSums3D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums3D.yFluctuationSum := yFluctuationSumExprs CL CR UL UR P;
    FluctuationSums3D.zFluctuationSum := zFluctuationSumExprs CL CR UL UR P;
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
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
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
      let expr2 := (-(expr1)) in
      let expr3 := (alpha_R * c) in
      let expr4 := (-(expr3)) in
      ((Rmax (expr1 - beta_x_L) (expr3 - beta_x_R)) - (Rmin (expr2 - beta_x_L) (expr4 - beta_x_R)) <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dx) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dx)) /\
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

Theorem yFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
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
      let expr2 := (-(expr1)) in
      let expr3 := (alpha_R * c) in
      let expr4 := (-(expr3)) in
      ((Rmax (expr1 - beta_y_L) (expr3 - beta_y_R)) - (Rmin (expr2 - beta_y_L) (expr4 - beta_y_R)) <> 0))) :    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dx) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dx)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dy) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dy)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dz) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dz)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_phi) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_phi)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_psi) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_psi)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_alpha) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_alpha)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_beta_x) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_beta_x)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_beta_y) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_beta_y)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_beta_z) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_beta_z)).
Proof.
  set (sL := (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Dx (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Dx Fluctuation.fluctuation_Dx];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Dy (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Dy Fluctuation.fluctuation_Dy];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Dz (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Dz Fluctuation.fluctuation_Dz];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bx (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bx Fluctuation.fluctuation_Bx];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_By (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_By Fluctuation.fluctuation_By];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bz (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bz Fluctuation.fluctuation_Bz];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_phi (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_phi Fluctuation.fluctuation_phi];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_psi (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_psi Fluctuation.fluctuation_psi];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_alpha (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_alpha Fluctuation.fluctuation_alpha];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_beta_x (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_beta_x Fluctuation.fluctuation_beta_x];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_beta_y (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_beta_y Fluctuation.fluctuation_beta_y];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_beta_z (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_beta_z Fluctuation.fluctuation_beta_z];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

Theorem zFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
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
      let expr2 := (-(expr1)) in
      let expr3 := (alpha_R * c) in
      let expr4 := (-(expr3)) in
      ((Rmax (expr1 - beta_z_L) (expr3 - beta_z_R)) - (Rmin (expr2 - beta_z_L) (expr4 - beta_z_R)) <> 0))) :    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dx) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dx)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dy) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dy)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Dz) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Dz)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_phi) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_phi)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_psi) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_psi)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_alpha) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_alpha)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_beta_x) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_beta_x)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_beta_y) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_beta_y)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_beta_z) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_beta_z)).
Proof.
  set (sL := (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Dx (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Dx Fluctuation.fluctuation_Dx];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dx) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Dy (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Dy Fluctuation.fluctuation_Dy];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dy) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dy));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Dz (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Dz Fluctuation.fluctuation_Dz];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Dz) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Dz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bx (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bx Fluctuation.fluctuation_Bx];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_By (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_By Fluctuation.fluctuation_By];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bz (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bz Fluctuation.fluctuation_Bz];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_phi (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_phi Fluctuation.fluctuation_phi];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_psi (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_psi Fluctuation.fluctuation_psi];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_alpha (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_alpha Fluctuation.fluctuation_alpha];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_alpha) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_alpha));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_beta_x (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_beta_x Fluctuation.fluctuation_beta_x];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_x) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_x));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_beta_y (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_beta_y Fluctuation.fluctuation_beta_y];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_y) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_y));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_beta_z (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_beta_z Fluctuation.fluctuation_beta_z];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_beta_z) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_beta_z));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

End gr_hyperbolic_maxwell_3d_hll.

Module gr_hyperbolic_maxwell_3d_minmod.

Import gr_hyperbolic_maxwell_3d.

Module Reconstruction.
    Record t := mk {
          reconstruction_Dx : R;
  reconstruction_Dy : R;
  reconstruction_Dz : R;
  reconstruction_Bx : R;
  reconstruction_By : R;
  reconstruction_Bz : R;
  reconstruction_phi : R;
  reconstruction_psi : R;
  reconstruction_alpha : R;
  reconstruction_beta_x : R;
  reconstruction_beta_y : R;
  reconstruction_beta_z : R;
    }.
End Reconstruction.

Module Reconstruction3D.
    Record t := mk {
          xReconstruction : Reconstruction.t;
  yReconstruction : Reconstruction.t;
  zReconstruction : Reconstruction.t;
    }.
End Reconstruction3D.

Definition xLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Dx_L := UL.(State.Dx) in 
  let Dx := U.(State.Dx) in
  let Dx_R := UR.(State.Dx) in
  let Dy_L := UL.(State.Dy) in 
  let Dy := U.(State.Dy) in
  let Dy_R := UR.(State.Dy) in
  let Dz_L := UL.(State.Dz) in 
  let Dz := U.(State.Dz) in
  let Dz_R := UR.(State.Dz) in
  let Bx_L := UL.(State.Bx) in 
  let Bx := U.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in 
  let By := U.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in 
  let Bz := U.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in 
  let phi := U.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in 
  let psi := U.(State.psi) in
  let psi_R := UR.(State.psi) in
  let alpha_L := UL.(State.alpha) in 
  let alpha := U.(State.alpha) in
  let alpha_R := UR.(State.alpha) in
  let beta_x_L := UL.(State.beta_x) in 
  let beta_x := U.(State.beta_x) in
  let beta_x_R := UR.(State.beta_x) in
  let beta_y_L := UL.(State.beta_y) in 
  let beta_y := U.(State.beta_y) in
  let beta_y_R := UR.(State.beta_y) in
  let beta_z_L := UL.(State.beta_z) in 
  let beta_z := U.(State.beta_z) in
  let beta_z_R := UR.(State.beta_z) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    Reconstruction.reconstruction_Dx := (Dx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Dx - Dx_L) (Dx_R - Dx))) + (Rmin 0 (Rmax
      (Dx - Dx_L) (Dx_R - Dx))))));
    Reconstruction.reconstruction_Dy := (Dy - ((1 / 2 : R) * ((Rmax 0 (Rmin (Dy - Dy_L) (Dy_R - Dy))) + (Rmin 0 (Rmax
      (Dy - Dy_L) (Dy_R - Dy))))));
    Reconstruction.reconstruction_Dz := (Dz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Dz - Dz_L) (Dz_R - Dz))) + (Rmin 0 (Rmax
      (Dz - Dz_L) (Dz_R - Dz))))));
    Reconstruction.reconstruction_Bx := (Bx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By - ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi - ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi - ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))));
    Reconstruction.reconstruction_alpha := (alpha - ((1 / 2 : R) * ((Rmax 0 (Rmin (alpha - alpha_L) (alpha_R - alpha)))
      + (Rmin 0 (Rmax (alpha - alpha_L) (alpha_R - alpha))))));
    Reconstruction.reconstruction_beta_x := (beta_x - ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_x - beta_x_L) (beta_x_R -
      beta_x))) + (Rmin 0 (Rmax (beta_x - beta_x_L) (beta_x_R - beta_x))))));
    Reconstruction.reconstruction_beta_y := (beta_y - ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_y - beta_y_L) (beta_y_R -
      beta_y))) + (Rmin 0 (Rmax (beta_y - beta_y_L) (beta_y_R - beta_y))))));
    Reconstruction.reconstruction_beta_z := (beta_z - ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_z - beta_z_L) (beta_z_R -
      beta_z))) + (Rmin 0 (Rmax (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  |}.

Definition yLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Dx_L := UL.(State.Dx) in 
  let Dx := U.(State.Dx) in
  let Dx_R := UR.(State.Dx) in
  let Dy_L := UL.(State.Dy) in 
  let Dy := U.(State.Dy) in
  let Dy_R := UR.(State.Dy) in
  let Dz_L := UL.(State.Dz) in 
  let Dz := U.(State.Dz) in
  let Dz_R := UR.(State.Dz) in
  let Bx_L := UL.(State.Bx) in 
  let Bx := U.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in 
  let By := U.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in 
  let Bz := U.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in 
  let phi := U.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in 
  let psi := U.(State.psi) in
  let psi_R := UR.(State.psi) in
  let alpha_L := UL.(State.alpha) in 
  let alpha := U.(State.alpha) in
  let alpha_R := UR.(State.alpha) in
  let beta_x_L := UL.(State.beta_x) in 
  let beta_x := U.(State.beta_x) in
  let beta_x_R := UR.(State.beta_x) in
  let beta_y_L := UL.(State.beta_y) in 
  let beta_y := U.(State.beta_y) in
  let beta_y_R := UR.(State.beta_y) in
  let beta_z_L := UL.(State.beta_z) in 
  let beta_z := U.(State.beta_z) in
  let beta_z_R := UR.(State.beta_z) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    Reconstruction.reconstruction_Dx := (Dx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Dx - Dx_L) (Dx_R - Dx))) + (Rmin 0 (Rmax
      (Dx - Dx_L) (Dx_R - Dx))))));
    Reconstruction.reconstruction_Dy := (Dy - ((1 / 2 : R) * ((Rmax 0 (Rmin (Dy - Dy_L) (Dy_R - Dy))) + (Rmin 0 (Rmax
      (Dy - Dy_L) (Dy_R - Dy))))));
    Reconstruction.reconstruction_Dz := (Dz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Dz - Dz_L) (Dz_R - Dz))) + (Rmin 0 (Rmax
      (Dz - Dz_L) (Dz_R - Dz))))));
    Reconstruction.reconstruction_Bx := (Bx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By - ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi - ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi - ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))));
    Reconstruction.reconstruction_alpha := (alpha - ((1 / 2 : R) * ((Rmax 0 (Rmin (alpha - alpha_L) (alpha_R - alpha)))
      + (Rmin 0 (Rmax (alpha - alpha_L) (alpha_R - alpha))))));
    Reconstruction.reconstruction_beta_x := (beta_x - ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_x - beta_x_L) (beta_x_R -
      beta_x))) + (Rmin 0 (Rmax (beta_x - beta_x_L) (beta_x_R - beta_x))))));
    Reconstruction.reconstruction_beta_y := (beta_y - ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_y - beta_y_L) (beta_y_R -
      beta_y))) + (Rmin 0 (Rmax (beta_y - beta_y_L) (beta_y_R - beta_y))))));
    Reconstruction.reconstruction_beta_z := (beta_z - ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_z - beta_z_L) (beta_z_R -
      beta_z))) + (Rmin 0 (Rmax (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  |}.

Definition zLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Dx_L := UL.(State.Dx) in 
  let Dx := U.(State.Dx) in
  let Dx_R := UR.(State.Dx) in
  let Dy_L := UL.(State.Dy) in 
  let Dy := U.(State.Dy) in
  let Dy_R := UR.(State.Dy) in
  let Dz_L := UL.(State.Dz) in 
  let Dz := U.(State.Dz) in
  let Dz_R := UR.(State.Dz) in
  let Bx_L := UL.(State.Bx) in 
  let Bx := U.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in 
  let By := U.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in 
  let Bz := U.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in 
  let phi := U.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in 
  let psi := U.(State.psi) in
  let psi_R := UR.(State.psi) in
  let alpha_L := UL.(State.alpha) in 
  let alpha := U.(State.alpha) in
  let alpha_R := UR.(State.alpha) in
  let beta_x_L := UL.(State.beta_x) in 
  let beta_x := U.(State.beta_x) in
  let beta_x_R := UR.(State.beta_x) in
  let beta_y_L := UL.(State.beta_y) in 
  let beta_y := U.(State.beta_y) in
  let beta_y_R := UR.(State.beta_y) in
  let beta_z_L := UL.(State.beta_z) in 
  let beta_z := U.(State.beta_z) in
  let beta_z_R := UR.(State.beta_z) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    Reconstruction.reconstruction_Dx := (Dx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Dx - Dx_L) (Dx_R - Dx))) + (Rmin 0 (Rmax
      (Dx - Dx_L) (Dx_R - Dx))))));
    Reconstruction.reconstruction_Dy := (Dy - ((1 / 2 : R) * ((Rmax 0 (Rmin (Dy - Dy_L) (Dy_R - Dy))) + (Rmin 0 (Rmax
      (Dy - Dy_L) (Dy_R - Dy))))));
    Reconstruction.reconstruction_Dz := (Dz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Dz - Dz_L) (Dz_R - Dz))) + (Rmin 0 (Rmax
      (Dz - Dz_L) (Dz_R - Dz))))));
    Reconstruction.reconstruction_Bx := (Bx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By - ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi - ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi - ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))));
    Reconstruction.reconstruction_alpha := (alpha - ((1 / 2 : R) * ((Rmax 0 (Rmin (alpha - alpha_L) (alpha_R - alpha)))
      + (Rmin 0 (Rmax (alpha - alpha_L) (alpha_R - alpha))))));
    Reconstruction.reconstruction_beta_x := (beta_x - ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_x - beta_x_L) (beta_x_R -
      beta_x))) + (Rmin 0 (Rmax (beta_x - beta_x_L) (beta_x_R - beta_x))))));
    Reconstruction.reconstruction_beta_y := (beta_y - ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_y - beta_y_L) (beta_y_R -
      beta_y))) + (Rmin 0 (Rmax (beta_y - beta_y_L) (beta_y_R - beta_y))))));
    Reconstruction.reconstruction_beta_z := (beta_z - ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_z - beta_z_L) (beta_z_R -
      beta_z))) + (Rmin 0 (Rmax (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  |}.

Definition xRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Dx_L := UL.(State.Dx) in
  let Dx := U.(State.Dx) in 
  let Dx_R := UR.(State.Dx) in
  let Dy_L := UL.(State.Dy) in
  let Dy := U.(State.Dy) in 
  let Dy_R := UR.(State.Dy) in
  let Dz_L := UL.(State.Dz) in
  let Dz := U.(State.Dz) in 
  let Dz_R := UR.(State.Dz) in
  let Bx_L := UL.(State.Bx) in
  let Bx := U.(State.Bx) in 
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By := U.(State.By) in 
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz := U.(State.Bz) in 
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in
  let phi := U.(State.phi) in 
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi := U.(State.psi) in 
  let psi_R := UR.(State.psi) in
  let alpha_L := UL.(State.alpha) in
  let alpha := U.(State.alpha) in 
  let alpha_R := UR.(State.alpha) in
  let beta_x_L := UL.(State.beta_x) in
  let beta_x := U.(State.beta_x) in 
  let beta_x_R := UR.(State.beta_x) in
  let beta_y_L := UL.(State.beta_y) in
  let beta_y := U.(State.beta_y) in 
  let beta_y_R := UR.(State.beta_y) in
  let beta_z_L := UL.(State.beta_z) in
  let beta_z := U.(State.beta_z) in 
  let beta_z_R := UR.(State.beta_z) in
  let c := P.(Parameters.c) in 
  let chi := P.(Parameters.chi) in 
  let gamma := P.(Parameters.gamma) in 
  {|
    Reconstruction.reconstruction_Dx := (Dx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Dx - Dx_L) (Dx_R - Dx))) + (Rmin 0 (Rmax
      (Dx - Dx_L) (Dx_R - Dx))))));
    Reconstruction.reconstruction_Dy := (Dy + ((1 / 2 : R) * ((Rmax 0 (Rmin (Dy - Dy_L) (Dy_R - Dy))) + (Rmin 0 (Rmax
      (Dy - Dy_L) (Dy_R - Dy))))));
    Reconstruction.reconstruction_Dz := (Dz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Dz - Dz_L) (Dz_R - Dz))) + (Rmin 0 (Rmax
      (Dz - Dz_L) (Dz_R - Dz))))));
    Reconstruction.reconstruction_Bx := (Bx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By + ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi + ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi + ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))));
    Reconstruction.reconstruction_alpha := (alpha + ((1 / 2 : R) * ((Rmax 0 (Rmin (alpha - alpha_L) (alpha_R - alpha)))
      + (Rmin 0 (Rmax (alpha - alpha_L) (alpha_R - alpha))))));
    Reconstruction.reconstruction_beta_x := (beta_x + ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_x - beta_x_L) (beta_x_R -
      beta_x))) + (Rmin 0 (Rmax (beta_x - beta_x_L) (beta_x_R - beta_x))))));
    Reconstruction.reconstruction_beta_y := (beta_y + ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_y - beta_y_L) (beta_y_R -
      beta_y))) + (Rmin 0 (Rmax (beta_y - beta_y_L) (beta_y_R - beta_y))))));
    Reconstruction.reconstruction_beta_z := (beta_z + ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_z - beta_z_L) (beta_z_R -
      beta_z))) + (Rmin 0 (Rmax (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  |}.

Definition yRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Dx_L := UL.(State.Dx) in
  let Dx := U.(State.Dx) in 
  let Dx_R := UR.(State.Dx) in
  let Dy_L := UL.(State.Dy) in
  let Dy := U.(State.Dy) in 
  let Dy_R := UR.(State.Dy) in
  let Dz_L := UL.(State.Dz) in
  let Dz := U.(State.Dz) in 
  let Dz_R := UR.(State.Dz) in
  let Bx_L := UL.(State.Bx) in
  let Bx := U.(State.Bx) in 
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By := U.(State.By) in 
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz := U.(State.Bz) in 
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in
  let phi := U.(State.phi) in 
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi := U.(State.psi) in 
  let psi_R := UR.(State.psi) in
  let alpha_L := UL.(State.alpha) in
  let alpha := U.(State.alpha) in 
  let alpha_R := UR.(State.alpha) in
  let beta_x_L := UL.(State.beta_x) in
  let beta_x := U.(State.beta_x) in 
  let beta_x_R := UR.(State.beta_x) in
  let beta_y_L := UL.(State.beta_y) in
  let beta_y := U.(State.beta_y) in 
  let beta_y_R := UR.(State.beta_y) in
  let beta_z_L := UL.(State.beta_z) in
  let beta_z := U.(State.beta_z) in 
  let beta_z_R := UR.(State.beta_z) in
  let c := P.(Parameters.c) in 
  let chi := P.(Parameters.chi) in 
  let gamma := P.(Parameters.gamma) in 
  {|
    Reconstruction.reconstruction_Dx := (Dx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Dx - Dx_L) (Dx_R - Dx))) + (Rmin 0 (Rmax
      (Dx - Dx_L) (Dx_R - Dx))))));
    Reconstruction.reconstruction_Dy := (Dy + ((1 / 2 : R) * ((Rmax 0 (Rmin (Dy - Dy_L) (Dy_R - Dy))) + (Rmin 0 (Rmax
      (Dy - Dy_L) (Dy_R - Dy))))));
    Reconstruction.reconstruction_Dz := (Dz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Dz - Dz_L) (Dz_R - Dz))) + (Rmin 0 (Rmax
      (Dz - Dz_L) (Dz_R - Dz))))));
    Reconstruction.reconstruction_Bx := (Bx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By + ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi + ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi + ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))));
    Reconstruction.reconstruction_alpha := (alpha + ((1 / 2 : R) * ((Rmax 0 (Rmin (alpha - alpha_L) (alpha_R - alpha)))
      + (Rmin 0 (Rmax (alpha - alpha_L) (alpha_R - alpha))))));
    Reconstruction.reconstruction_beta_x := (beta_x + ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_x - beta_x_L) (beta_x_R -
      beta_x))) + (Rmin 0 (Rmax (beta_x - beta_x_L) (beta_x_R - beta_x))))));
    Reconstruction.reconstruction_beta_y := (beta_y + ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_y - beta_y_L) (beta_y_R -
      beta_y))) + (Rmin 0 (Rmax (beta_y - beta_y_L) (beta_y_R - beta_y))))));
    Reconstruction.reconstruction_beta_z := (beta_z + ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_z - beta_z_L) (beta_z_R -
      beta_z))) + (Rmin 0 (Rmax (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  |}.

Definition zRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Dx_L := UL.(State.Dx) in
  let Dx := U.(State.Dx) in 
  let Dx_R := UR.(State.Dx) in
  let Dy_L := UL.(State.Dy) in
  let Dy := U.(State.Dy) in 
  let Dy_R := UR.(State.Dy) in
  let Dz_L := UL.(State.Dz) in
  let Dz := U.(State.Dz) in 
  let Dz_R := UR.(State.Dz) in
  let Bx_L := UL.(State.Bx) in
  let Bx := U.(State.Bx) in 
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By := U.(State.By) in 
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz := U.(State.Bz) in 
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in
  let phi := U.(State.phi) in 
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi := U.(State.psi) in 
  let psi_R := UR.(State.psi) in
  let alpha_L := UL.(State.alpha) in
  let alpha := U.(State.alpha) in 
  let alpha_R := UR.(State.alpha) in
  let beta_x_L := UL.(State.beta_x) in
  let beta_x := U.(State.beta_x) in 
  let beta_x_R := UR.(State.beta_x) in
  let beta_y_L := UL.(State.beta_y) in
  let beta_y := U.(State.beta_y) in 
  let beta_y_R := UR.(State.beta_y) in
  let beta_z_L := UL.(State.beta_z) in
  let beta_z := U.(State.beta_z) in 
  let beta_z_R := UR.(State.beta_z) in
  let c := P.(Parameters.c) in 
  let chi := P.(Parameters.chi) in 
  let gamma := P.(Parameters.gamma) in 
  {|
    Reconstruction.reconstruction_Dx := (Dx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Dx - Dx_L) (Dx_R - Dx))) + (Rmin 0 (Rmax
      (Dx - Dx_L) (Dx_R - Dx))))));
    Reconstruction.reconstruction_Dy := (Dy + ((1 / 2 : R) * ((Rmax 0 (Rmin (Dy - Dy_L) (Dy_R - Dy))) + (Rmin 0 (Rmax
      (Dy - Dy_L) (Dy_R - Dy))))));
    Reconstruction.reconstruction_Dz := (Dz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Dz - Dz_L) (Dz_R - Dz))) + (Rmin 0 (Rmax
      (Dz - Dz_L) (Dz_R - Dz))))));
    Reconstruction.reconstruction_Bx := (Bx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By + ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi + ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi + ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))));
    Reconstruction.reconstruction_alpha := (alpha + ((1 / 2 : R) * ((Rmax 0 (Rmin (alpha - alpha_L) (alpha_R - alpha)))
      + (Rmin 0 (Rmax (alpha - alpha_L) (alpha_R - alpha))))));
    Reconstruction.reconstruction_beta_x := (beta_x + ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_x - beta_x_L) (beta_x_R -
      beta_x))) + (Rmin 0 (Rmax (beta_x - beta_x_L) (beta_x_R - beta_x))))));
    Reconstruction.reconstruction_beta_y := (beta_y + ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_y - beta_y_L) (beta_y_R -
      beta_y))) + (Rmin 0 (Rmax (beta_y - beta_y_L) (beta_y_R - beta_y))))));
    Reconstruction.reconstruction_beta_z := (beta_z + ((1 / 2 : R) * ((Rmax 0 (Rmin (beta_z - beta_z_L) (beta_z_R -
      beta_z))) + (Rmin 0 (Rmax (beta_z - beta_z_L) (beta_z_R - beta_z))))))
  |}.

Definition leftReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction3D.t :=
  {|
    Reconstruction3D.xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.yReconstruction := yLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.zReconstruction := zLeftReconstructionExprs CL C CR UL U UR P;
  |}.

Definition rightReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction3D.t :=
  {|
    Reconstruction3D.xReconstruction := xRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.yReconstruction := yRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.zReconstruction := zRightReconstructionExprs CL C CR UL U UR P;
  |}.

Theorem xLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Dx := U.(State.Dx) - D;
        State.Dy := U.(State.Dy) - D;
        State.Dz := U.(State.Dz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
        State.alpha := U.(State.alpha) - D;
        State.beta_x := U.(State.beta_x) - D;
        State.beta_y := U.(State.beta_y) - D;
        State.beta_z := U.(State.beta_z) - D;
      |} in
    let UR : State.t :=
      {|
        State.Dx := U.(State.Dx) + D;
        State.Dy := U.(State.Dy) + D;
        State.Dz := U.(State.Dz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
        State.alpha := U.(State.alpha) + D;
        State.beta_x := U.(State.beta_x) + D;
        State.beta_y := U.(State.beta_y) + D;
        State.beta_z := U.(State.beta_z) + D;
      |} in
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Dx := U.(State.Dx) - D;
        State.Dy := U.(State.Dy) - D;
        State.Dz := U.(State.Dz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
        State.alpha := U.(State.alpha) - D;
        State.beta_x := U.(State.beta_x) - D;
        State.beta_y := U.(State.beta_y) - D;
        State.beta_z := U.(State.beta_z) - D;
      |} in
    let UR : State.t :=
      {|
        State.Dx := U.(State.Dx) + D;
        State.Dy := U.(State.Dy) + D;
        State.Dz := U.(State.Dz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
        State.alpha := U.(State.alpha) + D;
        State.beta_x := U.(State.beta_x) + D;
        State.beta_y := U.(State.beta_y) + D;
        State.beta_z := U.(State.beta_z) + D;
      |} in
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Dx := U.(State.Dx) - D;
        State.Dy := U.(State.Dy) - D;
        State.Dz := U.(State.Dz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
        State.alpha := U.(State.alpha) - D;
        State.beta_x := U.(State.beta_x) - D;
        State.beta_y := U.(State.beta_y) - D;
        State.beta_z := U.(State.beta_z) - D;
      |} in
    let UR : State.t :=
      {|
        State.Dx := U.(State.Dx) + D;
        State.Dy := U.(State.Dy) + D;
        State.Dz := U.(State.Dz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
        State.alpha := U.(State.alpha) + D;
        State.beta_x := U.(State.beta_x) + D;
        State.beta_y := U.(State.beta_y) + D;
        State.beta_z := U.(State.beta_z) + D;
      |} in
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Dx := U.(State.Dx) - D;
        State.Dy := U.(State.Dy) - D;
        State.Dz := U.(State.Dz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
        State.alpha := U.(State.alpha) - D;
        State.beta_x := U.(State.beta_x) - D;
        State.beta_y := U.(State.beta_y) - D;
        State.beta_z := U.(State.beta_z) - D;
      |} in
    let UR : State.t :=
      {|
        State.Dx := U.(State.Dx) + D;
        State.Dy := U.(State.Dy) + D;
        State.Dz := U.(State.Dz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
        State.alpha := U.(State.alpha) + D;
        State.beta_x := U.(State.beta_x) + D;
        State.beta_y := U.(State.beta_y) + D;
        State.beta_z := U.(State.beta_z) + D;
      |} in
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Dx := U.(State.Dx) - D;
        State.Dy := U.(State.Dy) - D;
        State.Dz := U.(State.Dz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
        State.alpha := U.(State.alpha) - D;
        State.beta_x := U.(State.beta_x) - D;
        State.beta_y := U.(State.beta_y) - D;
        State.beta_z := U.(State.beta_z) - D;
      |} in
    let UR : State.t :=
      {|
        State.Dx := U.(State.Dx) + D;
        State.Dy := U.(State.Dy) + D;
        State.Dz := U.(State.Dz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
        State.alpha := U.(State.alpha) + D;
        State.beta_x := U.(State.beta_x) + D;
        State.beta_y := U.(State.beta_y) + D;
        State.beta_z := U.(State.beta_z) + D;
      |} in
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Dx := U.(State.Dx) - D;
        State.Dy := U.(State.Dy) - D;
        State.Dz := U.(State.Dz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
        State.alpha := U.(State.alpha) - D;
        State.beta_x := U.(State.beta_x) - D;
        State.beta_y := U.(State.beta_y) - D;
        State.beta_z := U.(State.beta_z) - D;
      |} in
    let UR : State.t :=
      {|
        State.Dx := U.(State.Dx) + D;
        State.Dy := U.(State.Dy) + D;
        State.Dz := U.(State.Dz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
        State.alpha := U.(State.alpha) + D;
        State.beta_x := U.(State.beta_x) + D;
        State.beta_y := U.(State.beta_y) + D;
        State.beta_z := U.(State.beta_z) + D;
      |} in
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dx)) = U.(State.Dx) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dy)) = U.(State.Dy) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dz)) = U.(State.Dz) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_alpha)) = U.(State.alpha) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_x)) = U.(State.beta_x) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_y)) = U.(State.beta_y) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_z)) = U.(State.beta_z) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dx)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Dx)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dy)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Dy)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dz)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Dz)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bx)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_By)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bz)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_phi)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_psi)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_alpha)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_alpha)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_x)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_beta_x)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_y)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_beta_y)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_z)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_beta_z)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dx)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Dx)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dy)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Dy)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dz)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Dz)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bx)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_By)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bz)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_phi)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_psi)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_alpha)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_alpha)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_x)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_beta_x)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_y)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_beta_y)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_z)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_beta_z)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dx)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Dx)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dy)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Dy)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Dz)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Dz)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bx)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_By)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bz)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_phi)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_psi)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_alpha)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_alpha)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_x)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_beta_x)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_y)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_beta_y)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_beta_z)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_beta_z)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

End gr_hyperbolic_maxwell_3d_minmod.

Module gr_hyperbolic_maxwell_3d_ssp_rk3.

Import gr_hyperbolic_maxwell_3d.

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

Module Stages3D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  yStageFamily : StageFamily.t;
  zStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages3D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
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

Definition yStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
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

Definition zStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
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
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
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
    (P : Parameters.t) (dt : R) : Stages3D.t :=
  {|
    Stages3D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.zStageFamily := zStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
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

Theorem yStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_z)) = U.(State.beta_z).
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

Theorem zStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_beta_z)) = U.(State.beta_z).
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

Theorem yStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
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
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_z)) = U.(State.beta_z).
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

Theorem zStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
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
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dx)) = U.(State.Dx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dy)) = U.(State.Dy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Dz)) = U.(State.Dz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_alpha)) = U.(State.alpha) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_x)) = U.(State.beta_x) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_y)) = U.(State.beta_y) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_beta_z)) = U.(State.beta_z) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_beta_z)) = U.(State.beta_z).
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

End gr_hyperbolic_maxwell_3d_ssp_rk3.