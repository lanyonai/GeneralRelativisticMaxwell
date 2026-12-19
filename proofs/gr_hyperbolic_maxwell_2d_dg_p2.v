(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module gr_hyperbolic_maxwell_2d.

Module Coordinates.
    Record t := mk {
          x : R;
  y : R;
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

Module Fluxes2D.
    Record t := mk {
          xFlux : Flux.t;
  yFlux : Flux.t;
    }.
End Fluxes2D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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
  let expr3 := (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx)))) in
  let expr4 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx))) in
  let expr5 := (gamma * psi) in
  let expr6 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx))) in
  let expr7 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx))) in
  let expr8 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))) in
  let expr9 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy))) in
  {|
    Flux.flux_Dx := expr2;
    Flux.flux_Dy := expr3;
    Flux.flux_Dz := (-((expr1 * expr4)));
    Flux.flux_Bx := expr5;
    Flux.flux_By := (-(expr6));
    Flux.flux_Bz := expr7;
    Flux.flux_phi := (chi * expr8);
    Flux.flux_psi := (expr1 * (gamma * expr9));
    Flux.flux_alpha := 0;
    Flux.flux_beta_x := 0;
    Flux.flux_beta_y := 0;
    Flux.flux_beta_z := 0;
  |}.

Definition yFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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
  let expr3 := (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx)))) in
  let expr4 := ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx))) in
  let expr5 := (gamma * psi) in
  let expr6 := ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx))) in
  let expr7 := ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx))) in
  let expr8 := ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))) in
  let expr9 := ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy))) in
  {|
    Flux.flux_Dx := (-(expr3));
    Flux.flux_Dy := expr2;
    Flux.flux_Dz := (expr1 * expr9);
    Flux.flux_Bx := expr6;
    Flux.flux_By := expr5;
    Flux.flux_Bz := (-(expr8));
    Flux.flux_phi := (chi * expr7);
    Flux.flux_psi := (expr1 * (gamma * expr4));
    Flux.flux_alpha := 0;
    Flux.flux_beta_x := 0;
    Flux.flux_beta_y := 0;
    Flux.flux_beta_z := 0;
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes2D.t :=
  {|
    Fluxes2D.xFlux := xFluxExprs C P U;
    Fluxes2D.yFlux := yFluxExprs C P U;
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

Module WaveSpeedEstimate2D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  yWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate2D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate2D.t :=
  {|
    WaveSpeedEstimate2D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate2D.yWaveSpeed := yWaveSpeedExprs C P U;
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

Module FluxJacobians2D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  yFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians2D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians2D.t :=
  {|
    FluxJacobians2D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians2D.yFluxJacobian := yFluxJacobianExprs C P U;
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

Module FluxJacobianEigendecomposition2D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  yFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition2D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition2D.t :=
  {|
    FluxJacobianEigendecomposition2D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition2D.yFluxJacobianEigen := yFluxJacobianEigenExprs C P U;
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

Module DiffusiveFluxes2D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  yDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes2D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes2D.t :=
  {|
    DiffusiveFluxes2D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes2D.yDiffusiveFlux := yDiffusiveFluxExprs C P U DU;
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

End gr_hyperbolic_maxwell_2d.

Module gr_hyperbolic_maxwell_2d_hll.

Import gr_hyperbolic_maxwell_2d.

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

Module Waves2D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  yWaveFamily : WaveFamily.t;
    }.
End Waves2D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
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
  let expr16 := (expr10 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R)))) in
  let expr17 := (expr10 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))) in
  let expr18 := ((((1 / 2 : R) * (expr9 * expr14)) - (expr16 - expr17)) / expr12) in
  let expr19 := (Dz_R - Dz_L) in
  let expr20 := ((1 / 2 : R) * expr19) in
  let expr21 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R))) in
  let expr22 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))) in
  let expr23 := ((((1 / 2 : R) * (expr9 * expr19)) - ((-((expr10 * expr21))) - (-((expr10 * expr22))))) / expr12) in
  let expr24 := (Bx_R - Bx_L) in
  let expr25 := ((1 / 2 : R) * expr24) in
  let expr26 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr27 := ((((1 / 2 : R) * (expr9 * expr24)) - expr26) / expr12) in
  let expr28 := (By_R - By_L) in
  let expr29 := ((1 / 2 : R) * expr28) in
  let expr30 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))) in
  let expr31 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))) in
  let expr32 := ((((1 / 2 : R) * (expr9 * expr28)) - ((-(expr30)) - (-(expr31)))) / expr12) in
  let expr33 := (Bz_R - Bz_L) in
  let expr34 := ((1 / 2 : R) * expr33) in
  let expr35 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) in
  let expr36 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))) in
  let expr37 := ((((1 / 2 : R) * (expr9 * expr33)) - (expr35 - expr36)) / expr12) in
  let expr38 := (phi_R - phi_L) in
  let expr39 := ((1 / 2 : R) * expr38) in
  let expr40 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R))) in
  let expr41 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))) in
  let expr42 := ((((1 / 2 : R) * (expr9 * expr38)) - ((chi * expr40) - (chi * expr41))) / expr12) in
  let expr43 := (psi_R - psi_L) in
  let expr44 := ((1 / 2 : R) * expr43) in
  let expr45 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R))) in
  let expr46 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L))) in
  let expr47 := ((((1 / 2 : R) * (expr9 * expr43)) - ((expr10 * (gamma * expr45)) - (expr10 * (gamma * expr46)))) /
    expr12) in
  let expr48 := (alpha_R - alpha_L) in
  let expr49 := ((1 / 2 : R) * expr48) in
  let expr50 := (0 - 0) in
  let expr51 := ((((1 / 2 : R) * (expr9 * expr48)) - expr50) / expr12) in
  let expr52 := (beta_x_R - beta_x_L) in
  let expr53 := ((1 / 2 : R) * expr52) in
  let expr54 := ((((1 / 2 : R) * (expr9 * expr52)) - expr50) / expr12) in
  let expr55 := (beta_y_R - beta_y_L) in
  let expr56 := ((1 / 2 : R) * expr55) in
  let expr57 := ((((1 / 2 : R) * (expr9 * expr55)) - expr50) / expr12) in
  let expr58 := (beta_z_R - beta_z_L) in
  let expr59 := ((1 / 2 : R) * expr58) in
  let expr60 := ((((1 / 2 : R) * (expr9 * expr58)) - expr50) / expr12) in
  let expr61 := (Rmin (expr4 - beta_y_L) (expr6 - beta_y_R)) in
  let expr62 := (Rmax (expr3 - beta_y_L) (expr5 - beta_y_R)) in
  let expr63 := (expr61 + expr62) in
  let expr64 := (expr62 - expr61) in
  let expr65 := ((((1 / 2 : R) * (expr63 * expr1)) - ((-(expr16)) - (-(expr17)))) / expr64) in
  let expr66 := ((((1 / 2 : R) * (expr63 * expr14)) - expr11) / expr64) in
  let expr67 := ((((1 / 2 : R) * (expr63 * expr19)) - ((expr10 * expr45) - (expr10 * expr46))) / expr64) in
  let expr68 := ((((1 / 2 : R) * (expr63 * expr24)) - (expr30 - expr31)) / expr64) in
  let expr69 := ((((1 / 2 : R) * (expr63 * expr28)) - expr26) / expr64) in
  let expr70 := ((((1 / 2 : R) * (expr63 * expr33)) - ((-(expr40)) - (-(expr41)))) / expr64) in
  let expr71 := ((((1 / 2 : R) * (expr63 * expr38)) - ((chi * expr35) - (chi * expr36))) / expr64) in
  let expr72 := ((((1 / 2 : R) * (expr63 * expr43)) - ((expr10 * (gamma * expr21)) - (expr10 * (gamma * expr22)))) /
    expr64) in
  let expr73 := ((((1 / 2 : R) * (expr63 * expr48)) - expr50) / expr64) in
  let expr74 := ((((1 / 2 : R) * (expr63 * expr52)) - expr50) / expr64) in
  let expr75 := ((((1 / 2 : R) * (expr63 * expr55)) - expr50) / expr64) in
  let expr76 := ((((1 / 2 : R) * (expr63 * expr58)) - expr50) / expr64) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Dx := (expr2 + expr13);
        Wave.wave_Dy := (expr15 + expr18);
        Wave.wave_Dz := (expr20 + expr23);
        Wave.wave_Bx := (expr25 + expr27);
        Wave.wave_By := (expr29 + expr32);
        Wave.wave_Bz := (expr34 + expr37);
        Wave.wave_phi := (expr39 + expr42);
        Wave.wave_psi := (expr44 + expr47);
        Wave.wave_alpha := (expr49 + expr51);
        Wave.wave_beta_x := (expr53 + expr54);
        Wave.wave_beta_y := (expr56 + expr57);
        Wave.wave_beta_z := (expr59 + expr60);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Dx := (expr2 - expr13);
        Wave.wave_Dy := (expr15 - expr18);
        Wave.wave_Dz := (expr20 - expr23);
        Wave.wave_Bx := (expr25 - expr27);
        Wave.wave_By := (expr29 - expr32);
        Wave.wave_Bz := (expr34 - expr37);
        Wave.wave_phi := (expr39 - expr42);
        Wave.wave_psi := (expr44 - expr47);
        Wave.wave_alpha := (expr49 - expr51);
        Wave.wave_beta_x := (expr53 - expr54);
        Wave.wave_beta_y := (expr56 - expr57);
        Wave.wave_beta_z := (expr59 - expr60);
      |};
  |}.

Definition yWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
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
  let expr16 := (expr10 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R)))) in
  let expr17 := (expr10 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))) in
  let expr18 := ((((1 / 2 : R) * (expr9 * expr14)) - (expr16 - expr17)) / expr12) in
  let expr19 := (Dz_R - Dz_L) in
  let expr20 := ((1 / 2 : R) * expr19) in
  let expr21 := ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R))) in
  let expr22 := ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))) in
  let expr23 := ((((1 / 2 : R) * (expr9 * expr19)) - ((-((expr10 * expr21))) - (-((expr10 * expr22))))) / expr12) in
  let expr24 := (Bx_R - Bx_L) in
  let expr25 := ((1 / 2 : R) * expr24) in
  let expr26 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr27 := ((((1 / 2 : R) * (expr9 * expr24)) - expr26) / expr12) in
  let expr28 := (By_R - By_L) in
  let expr29 := ((1 / 2 : R) * expr28) in
  let expr30 := ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))) in
  let expr31 := ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))) in
  let expr32 := ((((1 / 2 : R) * (expr9 * expr28)) - ((-(expr30)) - (-(expr31)))) / expr12) in
  let expr33 := (Bz_R - Bz_L) in
  let expr34 := ((1 / 2 : R) * expr33) in
  let expr35 := ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) in
  let expr36 := ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))) in
  let expr37 := ((((1 / 2 : R) * (expr9 * expr33)) - (expr35 - expr36)) / expr12) in
  let expr38 := (phi_R - phi_L) in
  let expr39 := ((1 / 2 : R) * expr38) in
  let expr40 := ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R))) in
  let expr41 := ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))) in
  let expr42 := ((((1 / 2 : R) * (expr9 * expr38)) - ((chi * expr40) - (chi * expr41))) / expr12) in
  let expr43 := (psi_R - psi_L) in
  let expr44 := ((1 / 2 : R) * expr43) in
  let expr45 := ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R))) in
  let expr46 := ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L))) in
  let expr47 := ((((1 / 2 : R) * (expr9 * expr43)) - ((expr10 * (gamma * expr45)) - (expr10 * (gamma * expr46)))) /
    expr12) in
  let expr48 := (alpha_R - alpha_L) in
  let expr49 := ((1 / 2 : R) * expr48) in
  let expr50 := (0 - 0) in
  let expr51 := ((((1 / 2 : R) * (expr9 * expr48)) - expr50) / expr12) in
  let expr52 := (beta_x_R - beta_x_L) in
  let expr53 := ((1 / 2 : R) * expr52) in
  let expr54 := ((((1 / 2 : R) * (expr9 * expr52)) - expr50) / expr12) in
  let expr55 := (beta_y_R - beta_y_L) in
  let expr56 := ((1 / 2 : R) * expr55) in
  let expr57 := ((((1 / 2 : R) * (expr9 * expr55)) - expr50) / expr12) in
  let expr58 := (beta_z_R - beta_z_L) in
  let expr59 := ((1 / 2 : R) * expr58) in
  let expr60 := ((((1 / 2 : R) * (expr9 * expr58)) - expr50) / expr12) in
  let expr61 := (Rmin (expr4 - beta_y_L) (expr6 - beta_y_R)) in
  let expr62 := (Rmax (expr3 - beta_y_L) (expr5 - beta_y_R)) in
  let expr63 := (expr61 + expr62) in
  let expr64 := (expr62 - expr61) in
  let expr65 := ((((1 / 2 : R) * (expr63 * expr1)) - ((-(expr16)) - (-(expr17)))) / expr64) in
  let expr66 := ((((1 / 2 : R) * (expr63 * expr14)) - expr11) / expr64) in
  let expr67 := ((((1 / 2 : R) * (expr63 * expr19)) - ((expr10 * expr45) - (expr10 * expr46))) / expr64) in
  let expr68 := ((((1 / 2 : R) * (expr63 * expr24)) - (expr30 - expr31)) / expr64) in
  let expr69 := ((((1 / 2 : R) * (expr63 * expr28)) - expr26) / expr64) in
  let expr70 := ((((1 / 2 : R) * (expr63 * expr33)) - ((-(expr40)) - (-(expr41)))) / expr64) in
  let expr71 := ((((1 / 2 : R) * (expr63 * expr38)) - ((chi * expr35) - (chi * expr36))) / expr64) in
  let expr72 := ((((1 / 2 : R) * (expr63 * expr43)) - ((expr10 * (gamma * expr21)) - (expr10 * (gamma * expr22)))) /
    expr64) in
  let expr73 := ((((1 / 2 : R) * (expr63 * expr48)) - expr50) / expr64) in
  let expr74 := ((((1 / 2 : R) * (expr63 * expr52)) - expr50) / expr64) in
  let expr75 := ((((1 / 2 : R) * (expr63 * expr55)) - expr50) / expr64) in
  let expr76 := ((((1 / 2 : R) * (expr63 * expr58)) - expr50) / expr64) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Dx := (expr2 + expr65);
        Wave.wave_Dy := (expr15 + expr66);
        Wave.wave_Dz := (expr20 + expr67);
        Wave.wave_Bx := (expr25 + expr68);
        Wave.wave_By := (expr29 + expr69);
        Wave.wave_Bz := (expr34 + expr70);
        Wave.wave_phi := (expr39 + expr71);
        Wave.wave_psi := (expr44 + expr72);
        Wave.wave_alpha := (expr49 + expr73);
        Wave.wave_beta_x := (expr53 + expr74);
        Wave.wave_beta_y := (expr56 + expr75);
        Wave.wave_beta_z := (expr59 + expr76);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Dx := (expr2 - expr65);
        Wave.wave_Dy := (expr15 - expr66);
        Wave.wave_Dz := (expr20 - expr67);
        Wave.wave_Bx := (expr25 - expr68);
        Wave.wave_By := (expr29 - expr69);
        Wave.wave_Bz := (expr34 - expr70);
        Wave.wave_phi := (expr39 - expr71);
        Wave.wave_psi := (expr44 - expr72);
        Wave.wave_alpha := (expr49 - expr73);
        Wave.wave_beta_x := (expr53 - expr74);
        Wave.wave_beta_y := (expr56 - expr75);
        Wave.wave_beta_z := (expr59 - expr76);
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves2D.t :=
  {|
    Waves2D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves2D.yWaveFamily := yWaveFamilyExprs CL CR UL UR P;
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

Module StateJumps2D.
    Record t := mk {
          xStateJump : StateJump.t;
  yStateJump : StateJump.t;
    }.
End StateJumps2D.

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

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps2D.t :=
  {|
    StateJumps2D.xStateJump := xStateJumpExprs UL UR;
    StateJumps2D.yStateJump := yStateJumpExprs UL UR;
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

Module WaveSums2D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  yWaveSum : WaveSum.t;
    }.
End WaveSums2D.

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

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums2D.t :=
  {|
    WaveSums2D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums2D.yWaveSum := yWaveSumExprs CL CR UL UR P;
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

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds2D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  ySpeedFamily : SpeedFamily.t;
    }.
End Speeds2D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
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

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds2D.t :=
  {|
    Speeds2D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds2D.ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P;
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

Module Fluctuations2D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  yFluctuation : Fluctuation.t;
    }.
End Fluctuations2D.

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

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations2D.yFluctuation := yLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations2D.yFluctuation := yRightFluctuationExprs CL CR UL UR P;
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

Module FluxJumps2D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  yFluxJump : FluxJump.t;
    }.
End FluxJumps2D.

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

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps2D.t :=
  {|
    FluxJumps2D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps2D.yFluxJump := yFluxJumpExprs CL CR UL UR P;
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

Module FluctuationSums2D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  yFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums2D.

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

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums2D.t :=
  {|
    FluctuationSums2D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums2D.yFluctuationSum := yFluctuationSumExprs CL CR UL UR P;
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

End gr_hyperbolic_maxwell_2d_hll.

Module gr_hyperbolic_maxwell_2d_p2_modal_dg.

Import gr_hyperbolic_maxwell_2d.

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
  dg_state_Dx_3 : R;
  dg_state_Dx_4 : R;
  dg_state_Dx_5 : R;
  dg_state_Dx_6 : R;
  dg_state_Dx_7 : R;
  dg_state_Dx_8 : R;
  dg_state_Dy_0 : R;
  dg_state_Dy_1 : R;
  dg_state_Dy_2 : R;
  dg_state_Dy_3 : R;
  dg_state_Dy_4 : R;
  dg_state_Dy_5 : R;
  dg_state_Dy_6 : R;
  dg_state_Dy_7 : R;
  dg_state_Dy_8 : R;
  dg_state_Dz_0 : R;
  dg_state_Dz_1 : R;
  dg_state_Dz_2 : R;
  dg_state_Dz_3 : R;
  dg_state_Dz_4 : R;
  dg_state_Dz_5 : R;
  dg_state_Dz_6 : R;
  dg_state_Dz_7 : R;
  dg_state_Dz_8 : R;
  dg_state_Bx_0 : R;
  dg_state_Bx_1 : R;
  dg_state_Bx_2 : R;
  dg_state_Bx_3 : R;
  dg_state_Bx_4 : R;
  dg_state_Bx_5 : R;
  dg_state_Bx_6 : R;
  dg_state_Bx_7 : R;
  dg_state_Bx_8 : R;
  dg_state_By_0 : R;
  dg_state_By_1 : R;
  dg_state_By_2 : R;
  dg_state_By_3 : R;
  dg_state_By_4 : R;
  dg_state_By_5 : R;
  dg_state_By_6 : R;
  dg_state_By_7 : R;
  dg_state_By_8 : R;
  dg_state_Bz_0 : R;
  dg_state_Bz_1 : R;
  dg_state_Bz_2 : R;
  dg_state_Bz_3 : R;
  dg_state_Bz_4 : R;
  dg_state_Bz_5 : R;
  dg_state_Bz_6 : R;
  dg_state_Bz_7 : R;
  dg_state_Bz_8 : R;
  dg_state_phi_0 : R;
  dg_state_phi_1 : R;
  dg_state_phi_2 : R;
  dg_state_phi_3 : R;
  dg_state_phi_4 : R;
  dg_state_phi_5 : R;
  dg_state_phi_6 : R;
  dg_state_phi_7 : R;
  dg_state_phi_8 : R;
  dg_state_psi_0 : R;
  dg_state_psi_1 : R;
  dg_state_psi_2 : R;
  dg_state_psi_3 : R;
  dg_state_psi_4 : R;
  dg_state_psi_5 : R;
  dg_state_psi_6 : R;
  dg_state_psi_7 : R;
  dg_state_psi_8 : R;
  dg_state_alpha_0 : R;
  dg_state_alpha_1 : R;
  dg_state_alpha_2 : R;
  dg_state_alpha_3 : R;
  dg_state_alpha_4 : R;
  dg_state_alpha_5 : R;
  dg_state_alpha_6 : R;
  dg_state_alpha_7 : R;
  dg_state_alpha_8 : R;
  dg_state_beta_x_0 : R;
  dg_state_beta_x_1 : R;
  dg_state_beta_x_2 : R;
  dg_state_beta_x_3 : R;
  dg_state_beta_x_4 : R;
  dg_state_beta_x_5 : R;
  dg_state_beta_x_6 : R;
  dg_state_beta_x_7 : R;
  dg_state_beta_x_8 : R;
  dg_state_beta_y_0 : R;
  dg_state_beta_y_1 : R;
  dg_state_beta_y_2 : R;
  dg_state_beta_y_3 : R;
  dg_state_beta_y_4 : R;
  dg_state_beta_y_5 : R;
  dg_state_beta_y_6 : R;
  dg_state_beta_y_7 : R;
  dg_state_beta_y_8 : R;
  dg_state_beta_z_0 : R;
  dg_state_beta_z_1 : R;
  dg_state_beta_z_2 : R;
  dg_state_beta_z_3 : R;
  dg_state_beta_z_4 : R;
  dg_state_beta_z_5 : R;
  dg_state_beta_z_6 : R;
  dg_state_beta_z_7 : R;
  dg_state_beta_z_8 : R;
    }.
End ModalState.

Module ModalBasis.
    Record t := mk {
          dg_basis_0 : R;
  dg_basis_1 : R;
  dg_basis_2 : R;
    }.
End ModalBasis.

Module ModalBasis2D.
    Record t := mk {
          xModalBasis : ModalBasis.t;
  yModalBasis : ModalBasis.t;
    }.
End ModalBasis2D.

Definition xModalBasisExprs (xi : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := xi;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * xi * xi) - 1))
  |}.

Definition yModalBasisExprs (eta : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := eta;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * eta * eta) - 1))
  |}.

Definition modalBasis (xi : R) (eta : R) : ModalBasis2D.t :=
  {|
    ModalBasis2D.xModalBasis := xModalBasisExprs xi;
    ModalBasis2D.yModalBasis := yModalBasisExprs eta;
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

Module ModalReconstruction2D.
    Record t := mk {
          xModalReconstruction : ModalReconstruction.t;
  yModalReconstruction : ModalReconstruction.t;
    }.
End ModalReconstruction2D.

Definition xLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Dx_0 := U_DG.(ModalState.dg_state_Dx_0) in
  let Dx_1 := U_DG.(ModalState.dg_state_Dx_1) in
  let Dx_2 := U_DG.(ModalState.dg_state_Dx_2) in
  let Dx_3 := U_DG.(ModalState.dg_state_Dx_3) in
  let Dx_4 := U_DG.(ModalState.dg_state_Dx_4) in
  let Dx_5 := U_DG.(ModalState.dg_state_Dx_5) in
  let Dx_6 := U_DG.(ModalState.dg_state_Dx_6) in
  let Dx_7 := U_DG.(ModalState.dg_state_Dx_7) in
  let Dx_8 := U_DG.(ModalState.dg_state_Dx_8) in
  let Dy_0 := U_DG.(ModalState.dg_state_Dy_0) in
  let Dy_1 := U_DG.(ModalState.dg_state_Dy_1) in
  let Dy_2 := U_DG.(ModalState.dg_state_Dy_2) in
  let Dy_3 := U_DG.(ModalState.dg_state_Dy_3) in
  let Dy_4 := U_DG.(ModalState.dg_state_Dy_4) in
  let Dy_5 := U_DG.(ModalState.dg_state_Dy_5) in
  let Dy_6 := U_DG.(ModalState.dg_state_Dy_6) in
  let Dy_7 := U_DG.(ModalState.dg_state_Dy_7) in
  let Dy_8 := U_DG.(ModalState.dg_state_Dy_8) in
  let Dz_0 := U_DG.(ModalState.dg_state_Dz_0) in
  let Dz_1 := U_DG.(ModalState.dg_state_Dz_1) in
  let Dz_2 := U_DG.(ModalState.dg_state_Dz_2) in
  let Dz_3 := U_DG.(ModalState.dg_state_Dz_3) in
  let Dz_4 := U_DG.(ModalState.dg_state_Dz_4) in
  let Dz_5 := U_DG.(ModalState.dg_state_Dz_5) in
  let Dz_6 := U_DG.(ModalState.dg_state_Dz_6) in
  let Dz_7 := U_DG.(ModalState.dg_state_Dz_7) in
  let Dz_8 := U_DG.(ModalState.dg_state_Dz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let alpha_0 := U_DG.(ModalState.dg_state_alpha_0) in
  let alpha_1 := U_DG.(ModalState.dg_state_alpha_1) in
  let alpha_2 := U_DG.(ModalState.dg_state_alpha_2) in
  let alpha_3 := U_DG.(ModalState.dg_state_alpha_3) in
  let alpha_4 := U_DG.(ModalState.dg_state_alpha_4) in
  let alpha_5 := U_DG.(ModalState.dg_state_alpha_5) in
  let alpha_6 := U_DG.(ModalState.dg_state_alpha_6) in
  let alpha_7 := U_DG.(ModalState.dg_state_alpha_7) in
  let alpha_8 := U_DG.(ModalState.dg_state_alpha_8) in
  let beta_x_0 := U_DG.(ModalState.dg_state_beta_x_0) in
  let beta_x_1 := U_DG.(ModalState.dg_state_beta_x_1) in
  let beta_x_2 := U_DG.(ModalState.dg_state_beta_x_2) in
  let beta_x_3 := U_DG.(ModalState.dg_state_beta_x_3) in
  let beta_x_4 := U_DG.(ModalState.dg_state_beta_x_4) in
  let beta_x_5 := U_DG.(ModalState.dg_state_beta_x_5) in
  let beta_x_6 := U_DG.(ModalState.dg_state_beta_x_6) in
  let beta_x_7 := U_DG.(ModalState.dg_state_beta_x_7) in
  let beta_x_8 := U_DG.(ModalState.dg_state_beta_x_8) in
  let beta_y_0 := U_DG.(ModalState.dg_state_beta_y_0) in
  let beta_y_1 := U_DG.(ModalState.dg_state_beta_y_1) in
  let beta_y_2 := U_DG.(ModalState.dg_state_beta_y_2) in
  let beta_y_3 := U_DG.(ModalState.dg_state_beta_y_3) in
  let beta_y_4 := U_DG.(ModalState.dg_state_beta_y_4) in
  let beta_y_5 := U_DG.(ModalState.dg_state_beta_y_5) in
  let beta_y_6 := U_DG.(ModalState.dg_state_beta_y_6) in
  let beta_y_7 := U_DG.(ModalState.dg_state_beta_y_7) in
  let beta_y_8 := U_DG.(ModalState.dg_state_beta_y_8) in
  let beta_z_0 := U_DG.(ModalState.dg_state_beta_z_0) in
  let beta_z_1 := U_DG.(ModalState.dg_state_beta_z_1) in
  let beta_z_2 := U_DG.(ModalState.dg_state_beta_z_2) in
  let beta_z_3 := U_DG.(ModalState.dg_state_beta_z_3) in
  let beta_z_4 := U_DG.(ModalState.dg_state_beta_z_4) in
  let beta_z_5 := U_DG.(ModalState.dg_state_beta_z_5) in
  let beta_z_6 := U_DG.(ModalState.dg_state_beta_z_6) in
  let beta_z_7 := U_DG.(ModalState.dg_state_beta_z_7) in
  let beta_z_8 := U_DG.(ModalState.dg_state_beta_z_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    ModalReconstruction.dg_reconstruction_Dx := (Dx_0 + (-1 * Dx_1) + Dx_2 + (eta * Dx_3) + (-1 * eta * Dx_4) + (eta *
      Dx_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dx_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dx_7) +
      (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dx_8));
    ModalReconstruction.dg_reconstruction_Dy := (Dy_0 + (-1 * Dy_1) + Dy_2 + (eta * Dy_3) + (-1 * eta * Dy_4) + (eta *
      Dy_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dy_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dy_7) +
      (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dy_8));
    ModalReconstruction.dg_reconstruction_Dz := (Dz_0 + (-1 * Dz_1) + Dz_2 + (eta * Dz_3) + (-1 * eta * Dz_4) + (eta *
      Dz_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dz_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dz_7) +
      (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dz_8));
    ModalReconstruction.dg_reconstruction_Bx := (Bx_0 + (-1 * Bx_1) + Bx_2 + (eta * Bx_3) + (-1 * eta * Bx_4) + (eta *
      Bx_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bx_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bx_7) +
      (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bx_8));
    ModalReconstruction.dg_reconstruction_By := (By_0 + (-1 * By_1) + By_2 + (eta * By_3) + (-1 * eta * By_4) + (eta *
      By_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * By_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * By_7) +
      (((1 / 2 : R) * ((3 * eta * eta) - 1)) * By_8));
    ModalReconstruction.dg_reconstruction_Bz := (Bz_0 + (-1 * Bz_1) + Bz_2 + (eta * Bz_3) + (-1 * eta * Bz_4) + (eta *
      Bz_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bz_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bz_7) +
      (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bz_8));
    ModalReconstruction.dg_reconstruction_phi := (phi_0 + (-1 * phi_1) + phi_2 + (eta * phi_3) + (-1 * eta * phi_4) +
      (eta * phi_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * phi_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) *
      phi_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * phi_8));
    ModalReconstruction.dg_reconstruction_psi := (psi_0 + (-1 * psi_1) + psi_2 + (eta * psi_3) + (-1 * eta * psi_4) +
      (eta * psi_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) *
      psi_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_8));
    ModalReconstruction.dg_reconstruction_alpha := (alpha_0 + (-1 * alpha_1) + alpha_2 + (eta * alpha_3) + (-1 * eta *
      alpha_4) + (eta * alpha_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * alpha_6) + (-1 * ((1 / 2 : R) * ((3 * eta *
      eta) - 1)) * alpha_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * alpha_8));
    ModalReconstruction.dg_reconstruction_beta_x := (beta_x_0 + (-1 * beta_x_1) + beta_x_2 + (eta * beta_x_3) + (-1 *
      eta * beta_x_4) + (eta * beta_x_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_x_6) + (-1 * ((1 / 2 : R) * ((3
      * eta * eta) - 1)) * beta_x_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_x_8));
    ModalReconstruction.dg_reconstruction_beta_y := (beta_y_0 + (-1 * beta_y_1) + beta_y_2 + (eta * beta_y_3) + (-1 *
      eta * beta_y_4) + (eta * beta_y_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_y_6) + (-1 * ((1 / 2 : R) * ((3
      * eta * eta) - 1)) * beta_y_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_y_8));
    ModalReconstruction.dg_reconstruction_beta_z := (beta_z_0 + (-1 * beta_z_1) + beta_z_2 + (eta * beta_z_3) + (-1 *
      eta * beta_z_4) + (eta * beta_z_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_z_6) + (-1 * ((1 / 2 : R) * ((3
      * eta * eta) - 1)) * beta_z_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_z_8))
  |}.

Definition yLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Dx_0 := U_DG.(ModalState.dg_state_Dx_0) in
  let Dx_1 := U_DG.(ModalState.dg_state_Dx_1) in
  let Dx_2 := U_DG.(ModalState.dg_state_Dx_2) in
  let Dx_3 := U_DG.(ModalState.dg_state_Dx_3) in
  let Dx_4 := U_DG.(ModalState.dg_state_Dx_4) in
  let Dx_5 := U_DG.(ModalState.dg_state_Dx_5) in
  let Dx_6 := U_DG.(ModalState.dg_state_Dx_6) in
  let Dx_7 := U_DG.(ModalState.dg_state_Dx_7) in
  let Dx_8 := U_DG.(ModalState.dg_state_Dx_8) in
  let Dy_0 := U_DG.(ModalState.dg_state_Dy_0) in
  let Dy_1 := U_DG.(ModalState.dg_state_Dy_1) in
  let Dy_2 := U_DG.(ModalState.dg_state_Dy_2) in
  let Dy_3 := U_DG.(ModalState.dg_state_Dy_3) in
  let Dy_4 := U_DG.(ModalState.dg_state_Dy_4) in
  let Dy_5 := U_DG.(ModalState.dg_state_Dy_5) in
  let Dy_6 := U_DG.(ModalState.dg_state_Dy_6) in
  let Dy_7 := U_DG.(ModalState.dg_state_Dy_7) in
  let Dy_8 := U_DG.(ModalState.dg_state_Dy_8) in
  let Dz_0 := U_DG.(ModalState.dg_state_Dz_0) in
  let Dz_1 := U_DG.(ModalState.dg_state_Dz_1) in
  let Dz_2 := U_DG.(ModalState.dg_state_Dz_2) in
  let Dz_3 := U_DG.(ModalState.dg_state_Dz_3) in
  let Dz_4 := U_DG.(ModalState.dg_state_Dz_4) in
  let Dz_5 := U_DG.(ModalState.dg_state_Dz_5) in
  let Dz_6 := U_DG.(ModalState.dg_state_Dz_6) in
  let Dz_7 := U_DG.(ModalState.dg_state_Dz_7) in
  let Dz_8 := U_DG.(ModalState.dg_state_Dz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let alpha_0 := U_DG.(ModalState.dg_state_alpha_0) in
  let alpha_1 := U_DG.(ModalState.dg_state_alpha_1) in
  let alpha_2 := U_DG.(ModalState.dg_state_alpha_2) in
  let alpha_3 := U_DG.(ModalState.dg_state_alpha_3) in
  let alpha_4 := U_DG.(ModalState.dg_state_alpha_4) in
  let alpha_5 := U_DG.(ModalState.dg_state_alpha_5) in
  let alpha_6 := U_DG.(ModalState.dg_state_alpha_6) in
  let alpha_7 := U_DG.(ModalState.dg_state_alpha_7) in
  let alpha_8 := U_DG.(ModalState.dg_state_alpha_8) in
  let beta_x_0 := U_DG.(ModalState.dg_state_beta_x_0) in
  let beta_x_1 := U_DG.(ModalState.dg_state_beta_x_1) in
  let beta_x_2 := U_DG.(ModalState.dg_state_beta_x_2) in
  let beta_x_3 := U_DG.(ModalState.dg_state_beta_x_3) in
  let beta_x_4 := U_DG.(ModalState.dg_state_beta_x_4) in
  let beta_x_5 := U_DG.(ModalState.dg_state_beta_x_5) in
  let beta_x_6 := U_DG.(ModalState.dg_state_beta_x_6) in
  let beta_x_7 := U_DG.(ModalState.dg_state_beta_x_7) in
  let beta_x_8 := U_DG.(ModalState.dg_state_beta_x_8) in
  let beta_y_0 := U_DG.(ModalState.dg_state_beta_y_0) in
  let beta_y_1 := U_DG.(ModalState.dg_state_beta_y_1) in
  let beta_y_2 := U_DG.(ModalState.dg_state_beta_y_2) in
  let beta_y_3 := U_DG.(ModalState.dg_state_beta_y_3) in
  let beta_y_4 := U_DG.(ModalState.dg_state_beta_y_4) in
  let beta_y_5 := U_DG.(ModalState.dg_state_beta_y_5) in
  let beta_y_6 := U_DG.(ModalState.dg_state_beta_y_6) in
  let beta_y_7 := U_DG.(ModalState.dg_state_beta_y_7) in
  let beta_y_8 := U_DG.(ModalState.dg_state_beta_y_8) in
  let beta_z_0 := U_DG.(ModalState.dg_state_beta_z_0) in
  let beta_z_1 := U_DG.(ModalState.dg_state_beta_z_1) in
  let beta_z_2 := U_DG.(ModalState.dg_state_beta_z_2) in
  let beta_z_3 := U_DG.(ModalState.dg_state_beta_z_3) in
  let beta_z_4 := U_DG.(ModalState.dg_state_beta_z_4) in
  let beta_z_5 := U_DG.(ModalState.dg_state_beta_z_5) in
  let beta_z_6 := U_DG.(ModalState.dg_state_beta_z_6) in
  let beta_z_7 := U_DG.(ModalState.dg_state_beta_z_7) in
  let beta_z_8 := U_DG.(ModalState.dg_state_beta_z_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    ModalReconstruction.dg_reconstruction_Dx := (Dx_0 + (xi * Dx_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Dx_2) + (-1
      * Dx_3) + (xi * -1 * Dx_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * Dx_5) + Dx_6 + (xi * Dx_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * Dx_8));
    ModalReconstruction.dg_reconstruction_Dy := (Dy_0 + (xi * Dy_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Dy_2) + (-1
      * Dy_3) + (xi * -1 * Dy_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * Dy_5) + Dy_6 + (xi * Dy_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * Dy_8));
    ModalReconstruction.dg_reconstruction_Dz := (Dz_0 + (xi * Dz_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Dz_2) + (-1
      * Dz_3) + (xi * -1 * Dz_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * Dz_5) + Dz_6 + (xi * Dz_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * Dz_8));
    ModalReconstruction.dg_reconstruction_Bx := (Bx_0 + (xi * Bx_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Bx_2) + (-1
      * Bx_3) + (xi * -1 * Bx_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * Bx_5) + Bx_6 + (xi * Bx_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * Bx_8));
    ModalReconstruction.dg_reconstruction_By := (By_0 + (xi * By_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * By_2) + (-1
      * By_3) + (xi * -1 * By_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * By_5) + By_6 + (xi * By_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * By_8));
    ModalReconstruction.dg_reconstruction_Bz := (Bz_0 + (xi * Bz_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Bz_2) + (-1
      * Bz_3) + (xi * -1 * Bz_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * Bz_5) + Bz_6 + (xi * Bz_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * Bz_8));
    ModalReconstruction.dg_reconstruction_phi := (phi_0 + (xi * phi_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * phi_2) +
      (-1 * phi_3) + (xi * -1 * phi_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * phi_5) + phi_6 + (xi * phi_7) +
      (((1 / 2 : R) * ((3 * xi * xi) - 1)) * phi_8));
    ModalReconstruction.dg_reconstruction_psi := (psi_0 + (xi * psi_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * psi_2) +
      (-1 * psi_3) + (xi * -1 * psi_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * psi_5) + psi_6 + (xi * psi_7) +
      (((1 / 2 : R) * ((3 * xi * xi) - 1)) * psi_8));
    ModalReconstruction.dg_reconstruction_alpha := (alpha_0 + (xi * alpha_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) *
      alpha_2) + (-1 * alpha_3) + (xi * -1 * alpha_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * alpha_5) + alpha_6 +
      (xi * alpha_7) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * alpha_8));
    ModalReconstruction.dg_reconstruction_beta_x := (beta_x_0 + (xi * beta_x_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) *
      beta_x_2) + (-1 * beta_x_3) + (xi * -1 * beta_x_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * beta_x_5) +
      beta_x_6 + (xi * beta_x_7) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * beta_x_8));
    ModalReconstruction.dg_reconstruction_beta_y := (beta_y_0 + (xi * beta_y_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) *
      beta_y_2) + (-1 * beta_y_3) + (xi * -1 * beta_y_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * beta_y_5) +
      beta_y_6 + (xi * beta_y_7) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * beta_y_8));
    ModalReconstruction.dg_reconstruction_beta_z := (beta_z_0 + (xi * beta_z_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) *
      beta_z_2) + (-1 * beta_z_3) + (xi * -1 * beta_z_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * beta_z_5) +
      beta_z_6 + (xi * beta_z_7) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * beta_z_8))
  |}.

Definition xRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Dx_0 := U_DG.(ModalState.dg_state_Dx_0) in
  let Dx_1 := U_DG.(ModalState.dg_state_Dx_1) in
  let Dx_2 := U_DG.(ModalState.dg_state_Dx_2) in
  let Dx_3 := U_DG.(ModalState.dg_state_Dx_3) in
  let Dx_4 := U_DG.(ModalState.dg_state_Dx_4) in
  let Dx_5 := U_DG.(ModalState.dg_state_Dx_5) in
  let Dx_6 := U_DG.(ModalState.dg_state_Dx_6) in
  let Dx_7 := U_DG.(ModalState.dg_state_Dx_7) in
  let Dx_8 := U_DG.(ModalState.dg_state_Dx_8) in
  let Dy_0 := U_DG.(ModalState.dg_state_Dy_0) in
  let Dy_1 := U_DG.(ModalState.dg_state_Dy_1) in
  let Dy_2 := U_DG.(ModalState.dg_state_Dy_2) in
  let Dy_3 := U_DG.(ModalState.dg_state_Dy_3) in
  let Dy_4 := U_DG.(ModalState.dg_state_Dy_4) in
  let Dy_5 := U_DG.(ModalState.dg_state_Dy_5) in
  let Dy_6 := U_DG.(ModalState.dg_state_Dy_6) in
  let Dy_7 := U_DG.(ModalState.dg_state_Dy_7) in
  let Dy_8 := U_DG.(ModalState.dg_state_Dy_8) in
  let Dz_0 := U_DG.(ModalState.dg_state_Dz_0) in
  let Dz_1 := U_DG.(ModalState.dg_state_Dz_1) in
  let Dz_2 := U_DG.(ModalState.dg_state_Dz_2) in
  let Dz_3 := U_DG.(ModalState.dg_state_Dz_3) in
  let Dz_4 := U_DG.(ModalState.dg_state_Dz_4) in
  let Dz_5 := U_DG.(ModalState.dg_state_Dz_5) in
  let Dz_6 := U_DG.(ModalState.dg_state_Dz_6) in
  let Dz_7 := U_DG.(ModalState.dg_state_Dz_7) in
  let Dz_8 := U_DG.(ModalState.dg_state_Dz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let alpha_0 := U_DG.(ModalState.dg_state_alpha_0) in
  let alpha_1 := U_DG.(ModalState.dg_state_alpha_1) in
  let alpha_2 := U_DG.(ModalState.dg_state_alpha_2) in
  let alpha_3 := U_DG.(ModalState.dg_state_alpha_3) in
  let alpha_4 := U_DG.(ModalState.dg_state_alpha_4) in
  let alpha_5 := U_DG.(ModalState.dg_state_alpha_5) in
  let alpha_6 := U_DG.(ModalState.dg_state_alpha_6) in
  let alpha_7 := U_DG.(ModalState.dg_state_alpha_7) in
  let alpha_8 := U_DG.(ModalState.dg_state_alpha_8) in
  let beta_x_0 := U_DG.(ModalState.dg_state_beta_x_0) in
  let beta_x_1 := U_DG.(ModalState.dg_state_beta_x_1) in
  let beta_x_2 := U_DG.(ModalState.dg_state_beta_x_2) in
  let beta_x_3 := U_DG.(ModalState.dg_state_beta_x_3) in
  let beta_x_4 := U_DG.(ModalState.dg_state_beta_x_4) in
  let beta_x_5 := U_DG.(ModalState.dg_state_beta_x_5) in
  let beta_x_6 := U_DG.(ModalState.dg_state_beta_x_6) in
  let beta_x_7 := U_DG.(ModalState.dg_state_beta_x_7) in
  let beta_x_8 := U_DG.(ModalState.dg_state_beta_x_8) in
  let beta_y_0 := U_DG.(ModalState.dg_state_beta_y_0) in
  let beta_y_1 := U_DG.(ModalState.dg_state_beta_y_1) in
  let beta_y_2 := U_DG.(ModalState.dg_state_beta_y_2) in
  let beta_y_3 := U_DG.(ModalState.dg_state_beta_y_3) in
  let beta_y_4 := U_DG.(ModalState.dg_state_beta_y_4) in
  let beta_y_5 := U_DG.(ModalState.dg_state_beta_y_5) in
  let beta_y_6 := U_DG.(ModalState.dg_state_beta_y_6) in
  let beta_y_7 := U_DG.(ModalState.dg_state_beta_y_7) in
  let beta_y_8 := U_DG.(ModalState.dg_state_beta_y_8) in
  let beta_z_0 := U_DG.(ModalState.dg_state_beta_z_0) in
  let beta_z_1 := U_DG.(ModalState.dg_state_beta_z_1) in
  let beta_z_2 := U_DG.(ModalState.dg_state_beta_z_2) in
  let beta_z_3 := U_DG.(ModalState.dg_state_beta_z_3) in
  let beta_z_4 := U_DG.(ModalState.dg_state_beta_z_4) in
  let beta_z_5 := U_DG.(ModalState.dg_state_beta_z_5) in
  let beta_z_6 := U_DG.(ModalState.dg_state_beta_z_6) in
  let beta_z_7 := U_DG.(ModalState.dg_state_beta_z_7) in
  let beta_z_8 := U_DG.(ModalState.dg_state_beta_z_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    ModalReconstruction.dg_reconstruction_Dx := (Dx_0 + Dx_1 + Dx_2 + (eta * Dx_3) + (eta * Dx_4) + (eta * Dx_5) + (((1
      / 2 : R) * ((3 * eta * eta) - 1)) * Dx_6) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dx_7) + (((1 / 2 : R) * ((3 *
      eta * eta) - 1)) * Dx_8));
    ModalReconstruction.dg_reconstruction_Dy := (Dy_0 + Dy_1 + Dy_2 + (eta * Dy_3) + (eta * Dy_4) + (eta * Dy_5) + (((1
      / 2 : R) * ((3 * eta * eta) - 1)) * Dy_6) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dy_7) + (((1 / 2 : R) * ((3 *
      eta * eta) - 1)) * Dy_8));
    ModalReconstruction.dg_reconstruction_Dz := (Dz_0 + Dz_1 + Dz_2 + (eta * Dz_3) + (eta * Dz_4) + (eta * Dz_5) + (((1
      / 2 : R) * ((3 * eta * eta) - 1)) * Dz_6) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Dz_7) + (((1 / 2 : R) * ((3 *
      eta * eta) - 1)) * Dz_8));
    ModalReconstruction.dg_reconstruction_Bx := (Bx_0 + Bx_1 + Bx_2 + (eta * Bx_3) + (eta * Bx_4) + (eta * Bx_5) + (((1
      / 2 : R) * ((3 * eta * eta) - 1)) * Bx_6) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bx_7) + (((1 / 2 : R) * ((3 *
      eta * eta) - 1)) * Bx_8));
    ModalReconstruction.dg_reconstruction_By := (By_0 + By_1 + By_2 + (eta * By_3) + (eta * By_4) + (eta * By_5) + (((1
      / 2 : R) * ((3 * eta * eta) - 1)) * By_6) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * By_7) + (((1 / 2 : R) * ((3 *
      eta * eta) - 1)) * By_8));
    ModalReconstruction.dg_reconstruction_Bz := (Bz_0 + Bz_1 + Bz_2 + (eta * Bz_3) + (eta * Bz_4) + (eta * Bz_5) + (((1
      / 2 : R) * ((3 * eta * eta) - 1)) * Bz_6) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bz_7) + (((1 / 2 : R) * ((3 *
      eta * eta) - 1)) * Bz_8));
    ModalReconstruction.dg_reconstruction_phi := (phi_0 + phi_1 + phi_2 + (eta * phi_3) + (eta * phi_4) + (eta * phi_5)
      + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * phi_6) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * phi_7) + (((1 / 2 :
      R) * ((3 * eta * eta) - 1)) * phi_8));
    ModalReconstruction.dg_reconstruction_psi := (psi_0 + psi_1 + psi_2 + (eta * psi_3) + (eta * psi_4) + (eta * psi_5)
      + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_6) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_7) + (((1 / 2 :
      R) * ((3 * eta * eta) - 1)) * psi_8));
    ModalReconstruction.dg_reconstruction_alpha := (alpha_0 + alpha_1 + alpha_2 + (eta * alpha_3) + (eta * alpha_4) +
      (eta * alpha_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * alpha_6) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) *
      alpha_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * alpha_8));
    ModalReconstruction.dg_reconstruction_beta_x := (beta_x_0 + beta_x_1 + beta_x_2 + (eta * beta_x_3) + (eta *
      beta_x_4) + (eta * beta_x_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_x_6) + (((1 / 2 : R) * ((3 * eta *
      eta) - 1)) * beta_x_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_x_8));
    ModalReconstruction.dg_reconstruction_beta_y := (beta_y_0 + beta_y_1 + beta_y_2 + (eta * beta_y_3) + (eta *
      beta_y_4) + (eta * beta_y_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_y_6) + (((1 / 2 : R) * ((3 * eta *
      eta) - 1)) * beta_y_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_y_8));
    ModalReconstruction.dg_reconstruction_beta_z := (beta_z_0 + beta_z_1 + beta_z_2 + (eta * beta_z_3) + (eta *
      beta_z_4) + (eta * beta_z_5) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_z_6) + (((1 / 2 : R) * ((3 * eta *
      eta) - 1)) * beta_z_7) + (((1 / 2 : R) * ((3 * eta * eta) - 1)) * beta_z_8))
  |}.

Definition yRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Dx_0 := U_DG.(ModalState.dg_state_Dx_0) in
  let Dx_1 := U_DG.(ModalState.dg_state_Dx_1) in
  let Dx_2 := U_DG.(ModalState.dg_state_Dx_2) in
  let Dx_3 := U_DG.(ModalState.dg_state_Dx_3) in
  let Dx_4 := U_DG.(ModalState.dg_state_Dx_4) in
  let Dx_5 := U_DG.(ModalState.dg_state_Dx_5) in
  let Dx_6 := U_DG.(ModalState.dg_state_Dx_6) in
  let Dx_7 := U_DG.(ModalState.dg_state_Dx_7) in
  let Dx_8 := U_DG.(ModalState.dg_state_Dx_8) in
  let Dy_0 := U_DG.(ModalState.dg_state_Dy_0) in
  let Dy_1 := U_DG.(ModalState.dg_state_Dy_1) in
  let Dy_2 := U_DG.(ModalState.dg_state_Dy_2) in
  let Dy_3 := U_DG.(ModalState.dg_state_Dy_3) in
  let Dy_4 := U_DG.(ModalState.dg_state_Dy_4) in
  let Dy_5 := U_DG.(ModalState.dg_state_Dy_5) in
  let Dy_6 := U_DG.(ModalState.dg_state_Dy_6) in
  let Dy_7 := U_DG.(ModalState.dg_state_Dy_7) in
  let Dy_8 := U_DG.(ModalState.dg_state_Dy_8) in
  let Dz_0 := U_DG.(ModalState.dg_state_Dz_0) in
  let Dz_1 := U_DG.(ModalState.dg_state_Dz_1) in
  let Dz_2 := U_DG.(ModalState.dg_state_Dz_2) in
  let Dz_3 := U_DG.(ModalState.dg_state_Dz_3) in
  let Dz_4 := U_DG.(ModalState.dg_state_Dz_4) in
  let Dz_5 := U_DG.(ModalState.dg_state_Dz_5) in
  let Dz_6 := U_DG.(ModalState.dg_state_Dz_6) in
  let Dz_7 := U_DG.(ModalState.dg_state_Dz_7) in
  let Dz_8 := U_DG.(ModalState.dg_state_Dz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let alpha_0 := U_DG.(ModalState.dg_state_alpha_0) in
  let alpha_1 := U_DG.(ModalState.dg_state_alpha_1) in
  let alpha_2 := U_DG.(ModalState.dg_state_alpha_2) in
  let alpha_3 := U_DG.(ModalState.dg_state_alpha_3) in
  let alpha_4 := U_DG.(ModalState.dg_state_alpha_4) in
  let alpha_5 := U_DG.(ModalState.dg_state_alpha_5) in
  let alpha_6 := U_DG.(ModalState.dg_state_alpha_6) in
  let alpha_7 := U_DG.(ModalState.dg_state_alpha_7) in
  let alpha_8 := U_DG.(ModalState.dg_state_alpha_8) in
  let beta_x_0 := U_DG.(ModalState.dg_state_beta_x_0) in
  let beta_x_1 := U_DG.(ModalState.dg_state_beta_x_1) in
  let beta_x_2 := U_DG.(ModalState.dg_state_beta_x_2) in
  let beta_x_3 := U_DG.(ModalState.dg_state_beta_x_3) in
  let beta_x_4 := U_DG.(ModalState.dg_state_beta_x_4) in
  let beta_x_5 := U_DG.(ModalState.dg_state_beta_x_5) in
  let beta_x_6 := U_DG.(ModalState.dg_state_beta_x_6) in
  let beta_x_7 := U_DG.(ModalState.dg_state_beta_x_7) in
  let beta_x_8 := U_DG.(ModalState.dg_state_beta_x_8) in
  let beta_y_0 := U_DG.(ModalState.dg_state_beta_y_0) in
  let beta_y_1 := U_DG.(ModalState.dg_state_beta_y_1) in
  let beta_y_2 := U_DG.(ModalState.dg_state_beta_y_2) in
  let beta_y_3 := U_DG.(ModalState.dg_state_beta_y_3) in
  let beta_y_4 := U_DG.(ModalState.dg_state_beta_y_4) in
  let beta_y_5 := U_DG.(ModalState.dg_state_beta_y_5) in
  let beta_y_6 := U_DG.(ModalState.dg_state_beta_y_6) in
  let beta_y_7 := U_DG.(ModalState.dg_state_beta_y_7) in
  let beta_y_8 := U_DG.(ModalState.dg_state_beta_y_8) in
  let beta_z_0 := U_DG.(ModalState.dg_state_beta_z_0) in
  let beta_z_1 := U_DG.(ModalState.dg_state_beta_z_1) in
  let beta_z_2 := U_DG.(ModalState.dg_state_beta_z_2) in
  let beta_z_3 := U_DG.(ModalState.dg_state_beta_z_3) in
  let beta_z_4 := U_DG.(ModalState.dg_state_beta_z_4) in
  let beta_z_5 := U_DG.(ModalState.dg_state_beta_z_5) in
  let beta_z_6 := U_DG.(ModalState.dg_state_beta_z_6) in
  let beta_z_7 := U_DG.(ModalState.dg_state_beta_z_7) in
  let beta_z_8 := U_DG.(ModalState.dg_state_beta_z_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    ModalReconstruction.dg_reconstruction_Dx := (Dx_0 + (xi * Dx_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Dx_2) +
      Dx_3 + (xi * Dx_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Dx_5) + Dx_6 + (xi * Dx_7) + (((1 / 2 : R) * ((3 * xi
      * xi) - 1)) * Dx_8));
    ModalReconstruction.dg_reconstruction_Dy := (Dy_0 + (xi * Dy_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Dy_2) +
      Dy_3 + (xi * Dy_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Dy_5) + Dy_6 + (xi * Dy_7) + (((1 / 2 : R) * ((3 * xi
      * xi) - 1)) * Dy_8));
    ModalReconstruction.dg_reconstruction_Dz := (Dz_0 + (xi * Dz_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Dz_2) +
      Dz_3 + (xi * Dz_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Dz_5) + Dz_6 + (xi * Dz_7) + (((1 / 2 : R) * ((3 * xi
      * xi) - 1)) * Dz_8));
    ModalReconstruction.dg_reconstruction_Bx := (Bx_0 + (xi * Bx_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Bx_2) +
      Bx_3 + (xi * Bx_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Bx_5) + Bx_6 + (xi * Bx_7) + (((1 / 2 : R) * ((3 * xi
      * xi) - 1)) * Bx_8));
    ModalReconstruction.dg_reconstruction_By := (By_0 + (xi * By_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * By_2) +
      By_3 + (xi * By_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * By_5) + By_6 + (xi * By_7) + (((1 / 2 : R) * ((3 * xi
      * xi) - 1)) * By_8));
    ModalReconstruction.dg_reconstruction_Bz := (Bz_0 + (xi * Bz_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Bz_2) +
      Bz_3 + (xi * Bz_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * Bz_5) + Bz_6 + (xi * Bz_7) + (((1 / 2 : R) * ((3 * xi
      * xi) - 1)) * Bz_8));
    ModalReconstruction.dg_reconstruction_phi := (phi_0 + (xi * phi_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * phi_2) +
      phi_3 + (xi * phi_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * phi_5) + phi_6 + (xi * phi_7) + (((1 / 2 : R) * ((3
      * xi * xi) - 1)) * phi_8));
    ModalReconstruction.dg_reconstruction_psi := (psi_0 + (xi * psi_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * psi_2) +
      psi_3 + (xi * psi_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * psi_5) + psi_6 + (xi * psi_7) + (((1 / 2 : R) * ((3
      * xi * xi) - 1)) * psi_8));
    ModalReconstruction.dg_reconstruction_alpha := (alpha_0 + (xi * alpha_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) *
      alpha_2) + alpha_3 + (xi * alpha_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * alpha_5) + alpha_6 + (xi * alpha_7) +
      (((1 / 2 : R) * ((3 * xi * xi) - 1)) * alpha_8));
    ModalReconstruction.dg_reconstruction_beta_x := (beta_x_0 + (xi * beta_x_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) *
      beta_x_2) + beta_x_3 + (xi * beta_x_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * beta_x_5) + beta_x_6 + (xi *
      beta_x_7) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * beta_x_8));
    ModalReconstruction.dg_reconstruction_beta_y := (beta_y_0 + (xi * beta_y_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) *
      beta_y_2) + beta_y_3 + (xi * beta_y_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * beta_y_5) + beta_y_6 + (xi *
      beta_y_7) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * beta_y_8));
    ModalReconstruction.dg_reconstruction_beta_z := (beta_z_0 + (xi * beta_z_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) *
      beta_z_2) + beta_z_3 + (xi * beta_z_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * beta_z_5) + beta_z_6 + (xi *
      beta_z_7) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * beta_z_8))
  |}.

Definition leftModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.yModalReconstruction := yLeftModalReconstructionExprs xi eta C P U_DG
  |}.

Definition rightModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.yModalReconstruction := yRightModalReconstructionExprs xi eta C P U_DG
  |}.

Theorem xLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z).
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

Theorem yLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z).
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

Theorem xRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z).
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

Theorem yRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z).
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

Theorem xLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := D;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := D;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := D;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := D;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := D;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := D;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := D;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := D;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z) - D.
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

Theorem yLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := D;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := D;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := D;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := D;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := D;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := D;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := D;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := D;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := D;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := D;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := D;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := D;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z) - D.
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

Theorem xRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := D;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := D;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := D;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := D;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := D;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := D;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := D;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := D;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z) + D.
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

Theorem yRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := D;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := D;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := D;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := D;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := D;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := D;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := D;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := D;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := D;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := D;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := D;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := D;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dx)) = U.(State.Dx) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dy)) = U.(State.Dy) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Dz)) = U.(State.Dz) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_alpha)) = U.(State.alpha) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_x)) = U.(State.beta_x) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_y)) = U.(State.beta_y) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_beta_z)) = U.(State.beta_z) + D.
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
  dg_volume_integral_Dx_3 : R;
  dg_volume_integral_Dx_4 : R;
  dg_volume_integral_Dx_5 : R;
  dg_volume_integral_Dx_6 : R;
  dg_volume_integral_Dx_7 : R;
  dg_volume_integral_Dx_8 : R;
  dg_volume_integral_Dy_0 : R;
  dg_volume_integral_Dy_1 : R;
  dg_volume_integral_Dy_2 : R;
  dg_volume_integral_Dy_3 : R;
  dg_volume_integral_Dy_4 : R;
  dg_volume_integral_Dy_5 : R;
  dg_volume_integral_Dy_6 : R;
  dg_volume_integral_Dy_7 : R;
  dg_volume_integral_Dy_8 : R;
  dg_volume_integral_Dz_0 : R;
  dg_volume_integral_Dz_1 : R;
  dg_volume_integral_Dz_2 : R;
  dg_volume_integral_Dz_3 : R;
  dg_volume_integral_Dz_4 : R;
  dg_volume_integral_Dz_5 : R;
  dg_volume_integral_Dz_6 : R;
  dg_volume_integral_Dz_7 : R;
  dg_volume_integral_Dz_8 : R;
  dg_volume_integral_Bx_0 : R;
  dg_volume_integral_Bx_1 : R;
  dg_volume_integral_Bx_2 : R;
  dg_volume_integral_Bx_3 : R;
  dg_volume_integral_Bx_4 : R;
  dg_volume_integral_Bx_5 : R;
  dg_volume_integral_Bx_6 : R;
  dg_volume_integral_Bx_7 : R;
  dg_volume_integral_Bx_8 : R;
  dg_volume_integral_By_0 : R;
  dg_volume_integral_By_1 : R;
  dg_volume_integral_By_2 : R;
  dg_volume_integral_By_3 : R;
  dg_volume_integral_By_4 : R;
  dg_volume_integral_By_5 : R;
  dg_volume_integral_By_6 : R;
  dg_volume_integral_By_7 : R;
  dg_volume_integral_By_8 : R;
  dg_volume_integral_Bz_0 : R;
  dg_volume_integral_Bz_1 : R;
  dg_volume_integral_Bz_2 : R;
  dg_volume_integral_Bz_3 : R;
  dg_volume_integral_Bz_4 : R;
  dg_volume_integral_Bz_5 : R;
  dg_volume_integral_Bz_6 : R;
  dg_volume_integral_Bz_7 : R;
  dg_volume_integral_Bz_8 : R;
  dg_volume_integral_phi_0 : R;
  dg_volume_integral_phi_1 : R;
  dg_volume_integral_phi_2 : R;
  dg_volume_integral_phi_3 : R;
  dg_volume_integral_phi_4 : R;
  dg_volume_integral_phi_5 : R;
  dg_volume_integral_phi_6 : R;
  dg_volume_integral_phi_7 : R;
  dg_volume_integral_phi_8 : R;
  dg_volume_integral_psi_0 : R;
  dg_volume_integral_psi_1 : R;
  dg_volume_integral_psi_2 : R;
  dg_volume_integral_psi_3 : R;
  dg_volume_integral_psi_4 : R;
  dg_volume_integral_psi_5 : R;
  dg_volume_integral_psi_6 : R;
  dg_volume_integral_psi_7 : R;
  dg_volume_integral_psi_8 : R;
  dg_volume_integral_alpha_0 : R;
  dg_volume_integral_alpha_1 : R;
  dg_volume_integral_alpha_2 : R;
  dg_volume_integral_alpha_3 : R;
  dg_volume_integral_alpha_4 : R;
  dg_volume_integral_alpha_5 : R;
  dg_volume_integral_alpha_6 : R;
  dg_volume_integral_alpha_7 : R;
  dg_volume_integral_alpha_8 : R;
  dg_volume_integral_beta_x_0 : R;
  dg_volume_integral_beta_x_1 : R;
  dg_volume_integral_beta_x_2 : R;
  dg_volume_integral_beta_x_3 : R;
  dg_volume_integral_beta_x_4 : R;
  dg_volume_integral_beta_x_5 : R;
  dg_volume_integral_beta_x_6 : R;
  dg_volume_integral_beta_x_7 : R;
  dg_volume_integral_beta_x_8 : R;
  dg_volume_integral_beta_y_0 : R;
  dg_volume_integral_beta_y_1 : R;
  dg_volume_integral_beta_y_2 : R;
  dg_volume_integral_beta_y_3 : R;
  dg_volume_integral_beta_y_4 : R;
  dg_volume_integral_beta_y_5 : R;
  dg_volume_integral_beta_y_6 : R;
  dg_volume_integral_beta_y_7 : R;
  dg_volume_integral_beta_y_8 : R;
  dg_volume_integral_beta_z_0 : R;
  dg_volume_integral_beta_z_1 : R;
  dg_volume_integral_beta_z_2 : R;
  dg_volume_integral_beta_z_3 : R;
  dg_volume_integral_beta_z_4 : R;
  dg_volume_integral_beta_z_5 : R;
  dg_volume_integral_beta_z_6 : R;
  dg_volume_integral_beta_z_7 : R;
  dg_volume_integral_beta_z_8 : R;
    }.
End VolumeIntegral.

Module VolumeIntegral2D.
    Record t := mk {
          xVolumeIntegral : VolumeIntegral.t;
  yVolumeIntegral : VolumeIntegral.t;
    }.
End VolumeIntegral2D.

Definition xVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Dx_0 := U_DG.(ModalState.dg_state_Dx_0) in
  let Dx_1 := U_DG.(ModalState.dg_state_Dx_1) in
  let Dx_2 := U_DG.(ModalState.dg_state_Dx_2) in
  let Dx_3 := U_DG.(ModalState.dg_state_Dx_3) in
  let Dx_4 := U_DG.(ModalState.dg_state_Dx_4) in
  let Dx_5 := U_DG.(ModalState.dg_state_Dx_5) in
  let Dx_6 := U_DG.(ModalState.dg_state_Dx_6) in
  let Dx_7 := U_DG.(ModalState.dg_state_Dx_7) in
  let Dx_8 := U_DG.(ModalState.dg_state_Dx_8) in
  let Dy_0 := U_DG.(ModalState.dg_state_Dy_0) in
  let Dy_1 := U_DG.(ModalState.dg_state_Dy_1) in
  let Dy_2 := U_DG.(ModalState.dg_state_Dy_2) in
  let Dy_3 := U_DG.(ModalState.dg_state_Dy_3) in
  let Dy_4 := U_DG.(ModalState.dg_state_Dy_4) in
  let Dy_5 := U_DG.(ModalState.dg_state_Dy_5) in
  let Dy_6 := U_DG.(ModalState.dg_state_Dy_6) in
  let Dy_7 := U_DG.(ModalState.dg_state_Dy_7) in
  let Dy_8 := U_DG.(ModalState.dg_state_Dy_8) in
  let Dz_0 := U_DG.(ModalState.dg_state_Dz_0) in
  let Dz_1 := U_DG.(ModalState.dg_state_Dz_1) in
  let Dz_2 := U_DG.(ModalState.dg_state_Dz_2) in
  let Dz_3 := U_DG.(ModalState.dg_state_Dz_3) in
  let Dz_4 := U_DG.(ModalState.dg_state_Dz_4) in
  let Dz_5 := U_DG.(ModalState.dg_state_Dz_5) in
  let Dz_6 := U_DG.(ModalState.dg_state_Dz_6) in
  let Dz_7 := U_DG.(ModalState.dg_state_Dz_7) in
  let Dz_8 := U_DG.(ModalState.dg_state_Dz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let alpha_0 := U_DG.(ModalState.dg_state_alpha_0) in
  let alpha_1 := U_DG.(ModalState.dg_state_alpha_1) in
  let alpha_2 := U_DG.(ModalState.dg_state_alpha_2) in
  let alpha_3 := U_DG.(ModalState.dg_state_alpha_3) in
  let alpha_4 := U_DG.(ModalState.dg_state_alpha_4) in
  let alpha_5 := U_DG.(ModalState.dg_state_alpha_5) in
  let alpha_6 := U_DG.(ModalState.dg_state_alpha_6) in
  let alpha_7 := U_DG.(ModalState.dg_state_alpha_7) in
  let alpha_8 := U_DG.(ModalState.dg_state_alpha_8) in
  let beta_x_0 := U_DG.(ModalState.dg_state_beta_x_0) in
  let beta_x_1 := U_DG.(ModalState.dg_state_beta_x_1) in
  let beta_x_2 := U_DG.(ModalState.dg_state_beta_x_2) in
  let beta_x_3 := U_DG.(ModalState.dg_state_beta_x_3) in
  let beta_x_4 := U_DG.(ModalState.dg_state_beta_x_4) in
  let beta_x_5 := U_DG.(ModalState.dg_state_beta_x_5) in
  let beta_x_6 := U_DG.(ModalState.dg_state_beta_x_6) in
  let beta_x_7 := U_DG.(ModalState.dg_state_beta_x_7) in
  let beta_x_8 := U_DG.(ModalState.dg_state_beta_x_8) in
  let beta_y_0 := U_DG.(ModalState.dg_state_beta_y_0) in
  let beta_y_1 := U_DG.(ModalState.dg_state_beta_y_1) in
  let beta_y_2 := U_DG.(ModalState.dg_state_beta_y_2) in
  let beta_y_3 := U_DG.(ModalState.dg_state_beta_y_3) in
  let beta_y_4 := U_DG.(ModalState.dg_state_beta_y_4) in
  let beta_y_5 := U_DG.(ModalState.dg_state_beta_y_5) in
  let beta_y_6 := U_DG.(ModalState.dg_state_beta_y_6) in
  let beta_y_7 := U_DG.(ModalState.dg_state_beta_y_7) in
  let beta_y_8 := U_DG.(ModalState.dg_state_beta_y_8) in
  let beta_z_0 := U_DG.(ModalState.dg_state_beta_z_0) in
  let beta_z_1 := U_DG.(ModalState.dg_state_beta_z_1) in
  let beta_z_2 := U_DG.(ModalState.dg_state_beta_z_2) in
  let beta_z_3 := U_DG.(ModalState.dg_state_beta_z_3) in
  let beta_z_4 := U_DG.(ModalState.dg_state_beta_z_4) in
  let beta_z_5 := U_DG.(ModalState.dg_state_beta_z_5) in
  let beta_z_6 := U_DG.(ModalState.dg_state_beta_z_6) in
  let beta_z_7 := U_DG.(ModalState.dg_state_beta_z_7) in
  let beta_z_8 := U_DG.(ModalState.dg_state_beta_z_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let expr1 := (5 / 9) in
  let expr2 := (c * c) in
  let expr3 := (sqrt (3 / 5)) in
  let expr4 := (-(expr3)) in
  let expr5 := (expr4 * phi_1) in
  let expr6 := ((2 / 5 : R) * phi_2) in
  let expr7 := (expr4 * phi_3) in
  let expr8 := ((2 / 5 : R) * expr4 * phi_5) in
  let expr9 := ((2 / 5 : R) * phi_6) in
  let expr10 := (expr4 * (2 / 5 : R) * phi_7) in
  let expr11 := ((2 / 5 : R) * (2 / 5 : R) * phi_8) in
  let expr12 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr7 + (expr4 * expr4 * phi_4) + expr8 + expr9 + expr10 +
    expr11))) in
  let expr13 := (8 / 9) in
  let expr14 := ((-1 / 2 : R) * phi_2) in
  let expr15 := ((-1 / 2 : R) * (2 / 5 : R) * phi_8) in
  let expr16 := (expr2 * (chi * (phi_0 + expr14 + expr7 + ((-1 / 2 : R) * expr4 * phi_5) + expr9 + expr15))) in
  let expr17 := (expr3 * phi_1) in
  let expr18 := (expr3 * (2 / 5 : R) * phi_7) in
  let expr19 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr7 + (expr3 * expr4 * phi_4) + expr8 + expr9 + expr18 +
    expr11))) in
  let expr20 := ((-1 / 2 : R) * phi_6) in
  let expr21 := ((2 / 5 : R) * (-1 / 2 : R) * phi_8) in
  let expr22 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr20 + (expr4 * (-1 / 2 : R) * phi_7) + expr21))) in
  let expr23 := (expr2 * (chi * (phi_0 + expr14 + expr20 + ((-1 / 2 : R) * (-1 / 2 : R) * phi_8)))) in
  let expr24 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr20 + (expr3 * (-1 / 2 : R) * phi_7) + expr21))) in
  let expr25 := (expr3 * phi_3) in
  let expr26 := ((2 / 5 : R) * expr3 * phi_5) in
  let expr27 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr25 + (expr4 * expr3 * phi_4) + expr26 + expr9 + expr10 +
    expr11))) in
  let expr28 := (expr2 * (chi * (phi_0 + expr14 + expr25 + ((-1 / 2 : R) * expr3 * phi_5) + expr9 + expr15))) in
  let expr29 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr25 + (expr3 * expr3 * phi_4) + expr26 + expr9 + expr18 +
    expr11))) in
  let expr30 := ((expr1 * expr1 * expr12) + (expr13 * expr1 * expr16) + (expr1 * expr1 * expr19) + (expr1 * expr13 *
    expr22) + (expr13 * expr13 * expr23) + (expr1 * expr13 * expr24) + (expr1 * expr1 * expr27) + (expr13 * expr1 *
    expr28) + (expr1 * expr1 * expr29)) in
  let expr31 := (expr4 * alpha_1) in
  let expr32 := ((2 / 5 : R) * alpha_2) in
  let expr33 := (expr4 * alpha_3) in
  let expr34 := ((2 / 5 : R) * expr4 * alpha_5) in
  let expr35 := ((2 / 5 : R) * alpha_6) in
  let expr36 := (expr4 * (2 / 5 : R) * alpha_7) in
  let expr37 := ((2 / 5 : R) * (2 / 5 : R) * alpha_8) in
  let expr38 := (alpha_0 + expr31 + expr32 + expr33 + (expr4 * expr4 * alpha_4) + expr34 + expr35 + expr36 + expr37) in
  let expr39 := (expr4 * Bz_1) in
  let expr40 := ((2 / 5 : R) * Bz_2) in
  let expr41 := (expr4 * Bz_3) in
  let expr42 := ((2 / 5 : R) * expr4 * Bz_5) in
  let expr43 := ((2 / 5 : R) * Bz_6) in
  let expr44 := (expr4 * (2 / 5 : R) * Bz_7) in
  let expr45 := ((2 / 5 : R) * (2 / 5 : R) * Bz_8) in
  let expr46 := (Bz_0 + expr39 + expr40 + expr41 + (expr4 * expr4 * Bz_4) + expr42 + expr43 + expr44 + expr45) in
  let expr47 := (expr4 * beta_x_1) in
  let expr48 := ((2 / 5 : R) * beta_x_2) in
  let expr49 := (expr4 * beta_x_3) in
  let expr50 := ((2 / 5 : R) * expr4 * beta_x_5) in
  let expr51 := ((2 / 5 : R) * beta_x_6) in
  let expr52 := (expr4 * (2 / 5 : R) * beta_x_7) in
  let expr53 := ((2 / 5 : R) * (2 / 5 : R) * beta_x_8) in
  let expr54 := (beta_x_0 + expr47 + expr48 + expr49 + (expr4 * expr4 * beta_x_4) + expr50 + expr51 + expr52 + expr53)
    in
  let expr55 := (expr4 * Dy_1) in
  let expr56 := ((2 / 5 : R) * Dy_2) in
  let expr57 := (expr4 * Dy_3) in
  let expr58 := ((2 / 5 : R) * expr4 * Dy_5) in
  let expr59 := ((2 / 5 : R) * Dy_6) in
  let expr60 := (expr4 * (2 / 5 : R) * Dy_7) in
  let expr61 := ((2 / 5 : R) * (2 / 5 : R) * Dy_8) in
  let expr62 := (Dy_0 + expr55 + expr56 + expr57 + (expr4 * expr4 * Dy_4) + expr58 + expr59 + expr60 + expr61) in
  let expr63 := (expr4 * beta_y_1) in
  let expr64 := ((2 / 5 : R) * beta_y_2) in
  let expr65 := (expr4 * beta_y_3) in
  let expr66 := ((2 / 5 : R) * expr4 * beta_y_5) in
  let expr67 := ((2 / 5 : R) * beta_y_6) in
  let expr68 := (expr4 * (2 / 5 : R) * beta_y_7) in
  let expr69 := ((2 / 5 : R) * (2 / 5 : R) * beta_y_8) in
  let expr70 := (beta_y_0 + expr63 + expr64 + expr65 + (expr4 * expr4 * beta_y_4) + expr66 + expr67 + expr68 + expr69)
    in
  let expr71 := (expr4 * Dx_1) in
  let expr72 := ((2 / 5 : R) * Dx_2) in
  let expr73 := (expr4 * Dx_3) in
  let expr74 := ((2 / 5 : R) * expr4 * Dx_5) in
  let expr75 := ((2 / 5 : R) * Dx_6) in
  let expr76 := (expr4 * (2 / 5 : R) * Dx_7) in
  let expr77 := ((2 / 5 : R) * (2 / 5 : R) * Dx_8) in
  let expr78 := (Dx_0 + expr71 + expr72 + expr73 + (expr4 * expr4 * Dx_4) + expr74 + expr75 + expr76 + expr77) in
  let expr79 := (expr2 * ((expr38 * expr46) - ((expr54 * expr62) - (expr70 * expr78)))) in
  let expr80 := ((-1 / 2 : R) * alpha_2) in
  let expr81 := ((-1 / 2 : R) * (2 / 5 : R) * alpha_8) in
  let expr82 := (alpha_0 + expr80 + expr33 + ((-1 / 2 : R) * expr4 * alpha_5) + expr35 + expr81) in
  let expr83 := ((-1 / 2 : R) * Bz_2) in
  let expr84 := ((-1 / 2 : R) * (2 / 5 : R) * Bz_8) in
  let expr85 := (Bz_0 + expr83 + expr41 + ((-1 / 2 : R) * expr4 * Bz_5) + expr43 + expr84) in
  let expr86 := ((-1 / 2 : R) * beta_x_2) in
  let expr87 := ((-1 / 2 : R) * (2 / 5 : R) * beta_x_8) in
  let expr88 := (beta_x_0 + expr86 + expr49 + ((-1 / 2 : R) * expr4 * beta_x_5) + expr51 + expr87) in
  let expr89 := ((-1 / 2 : R) * Dy_2) in
  let expr90 := ((-1 / 2 : R) * (2 / 5 : R) * Dy_8) in
  let expr91 := (Dy_0 + expr89 + expr57 + ((-1 / 2 : R) * expr4 * Dy_5) + expr59 + expr90) in
  let expr92 := ((-1 / 2 : R) * beta_y_2) in
  let expr93 := ((-1 / 2 : R) * (2 / 5 : R) * beta_y_8) in
  let expr94 := (beta_y_0 + expr92 + expr65 + ((-1 / 2 : R) * expr4 * beta_y_5) + expr67 + expr93) in
  let expr95 := ((-1 / 2 : R) * Dx_2) in
  let expr96 := ((-1 / 2 : R) * (2 / 5 : R) * Dx_8) in
  let expr97 := (Dx_0 + expr95 + expr73 + ((-1 / 2 : R) * expr4 * Dx_5) + expr75 + expr96) in
  let expr98 := (expr2 * ((expr82 * expr85) - ((expr88 * expr91) - (expr94 * expr97)))) in
  let expr99 := (expr3 * alpha_1) in
  let expr100 := (expr3 * (2 / 5 : R) * alpha_7) in
  let expr101 := (alpha_0 + expr99 + expr32 + expr33 + (expr3 * expr4 * alpha_4) + expr34 + expr35 + expr100 + expr37)
    in
  let expr102 := (expr3 * Bz_1) in
  let expr103 := (expr3 * (2 / 5 : R) * Bz_7) in
  let expr104 := (Bz_0 + expr102 + expr40 + expr41 + (expr3 * expr4 * Bz_4) + expr42 + expr43 + expr103 + expr45) in
  let expr105 := (expr3 * beta_x_1) in
  let expr106 := (expr3 * (2 / 5 : R) * beta_x_7) in
  let expr107 := (beta_x_0 + expr105 + expr48 + expr49 + (expr3 * expr4 * beta_x_4) + expr50 + expr51 + expr106 +
    expr53) in
  let expr108 := (expr3 * Dy_1) in
  let expr109 := (expr3 * (2 / 5 : R) * Dy_7) in
  let expr110 := (Dy_0 + expr108 + expr56 + expr57 + (expr3 * expr4 * Dy_4) + expr58 + expr59 + expr109 + expr61) in
  let expr111 := (expr3 * beta_y_1) in
  let expr112 := (expr3 * (2 / 5 : R) * beta_y_7) in
  let expr113 := (beta_y_0 + expr111 + expr64 + expr65 + (expr3 * expr4 * beta_y_4) + expr66 + expr67 + expr112 +
    expr69) in
  let expr114 := (expr3 * Dx_1) in
  let expr115 := (expr3 * (2 / 5 : R) * Dx_7) in
  let expr116 := (Dx_0 + expr114 + expr72 + expr73 + (expr3 * expr4 * Dx_4) + expr74 + expr75 + expr115 + expr77) in
  let expr117 := (expr2 * ((expr101 * expr104) - ((expr107 * expr110) - (expr113 * expr116)))) in
  let expr118 := ((-1 / 2 : R) * alpha_6) in
  let expr119 := ((2 / 5 : R) * (-1 / 2 : R) * alpha_8) in
  let expr120 := (alpha_0 + expr31 + expr32 + expr118 + (expr4 * (-1 / 2 : R) * alpha_7) + expr119) in
  let expr121 := ((-1 / 2 : R) * Bz_6) in
  let expr122 := ((2 / 5 : R) * (-1 / 2 : R) * Bz_8) in
  let expr123 := (Bz_0 + expr39 + expr40 + expr121 + (expr4 * (-1 / 2 : R) * Bz_7) + expr122) in
  let expr124 := ((-1 / 2 : R) * beta_x_6) in
  let expr125 := ((2 / 5 : R) * (-1 / 2 : R) * beta_x_8) in
  let expr126 := (beta_x_0 + expr47 + expr48 + expr124 + (expr4 * (-1 / 2 : R) * beta_x_7) + expr125) in
  let expr127 := ((-1 / 2 : R) * Dy_6) in
  let expr128 := ((2 / 5 : R) * (-1 / 2 : R) * Dy_8) in
  let expr129 := (Dy_0 + expr55 + expr56 + expr127 + (expr4 * (-1 / 2 : R) * Dy_7) + expr128) in
  let expr130 := ((-1 / 2 : R) * beta_y_6) in
  let expr131 := ((2 / 5 : R) * (-1 / 2 : R) * beta_y_8) in
  let expr132 := (beta_y_0 + expr63 + expr64 + expr130 + (expr4 * (-1 / 2 : R) * beta_y_7) + expr131) in
  let expr133 := ((-1 / 2 : R) * Dx_6) in
  let expr134 := ((2 / 5 : R) * (-1 / 2 : R) * Dx_8) in
  let expr135 := (Dx_0 + expr71 + expr72 + expr133 + (expr4 * (-1 / 2 : R) * Dx_7) + expr134) in
  let expr136 := (expr2 * ((expr120 * expr123) - ((expr126 * expr129) - (expr132 * expr135)))) in
  let expr137 := (alpha_0 + expr80 + expr118 + ((-1 / 2 : R) * (-1 / 2 : R) * alpha_8)) in
  let expr138 := (Bz_0 + expr83 + expr121 + ((-1 / 2 : R) * (-1 / 2 : R) * Bz_8)) in
  let expr139 := (beta_x_0 + expr86 + expr124 + ((-1 / 2 : R) * (-1 / 2 : R) * beta_x_8)) in
  let expr140 := (Dy_0 + expr89 + expr127 + ((-1 / 2 : R) * (-1 / 2 : R) * Dy_8)) in
  let expr141 := (beta_y_0 + expr92 + expr130 + ((-1 / 2 : R) * (-1 / 2 : R) * beta_y_8)) in
  let expr142 := (Dx_0 + expr95 + expr133 + ((-1 / 2 : R) * (-1 / 2 : R) * Dx_8)) in
  let expr143 := (expr2 * ((expr137 * expr138) - ((expr139 * expr140) - (expr141 * expr142)))) in
  let expr144 := (alpha_0 + expr99 + expr32 + expr118 + (expr3 * (-1 / 2 : R) * alpha_7) + expr119) in
  let expr145 := (Bz_0 + expr102 + expr40 + expr121 + (expr3 * (-1 / 2 : R) * Bz_7) + expr122) in
  let expr146 := (beta_x_0 + expr105 + expr48 + expr124 + (expr3 * (-1 / 2 : R) * beta_x_7) + expr125) in
  let expr147 := (Dy_0 + expr108 + expr56 + expr127 + (expr3 * (-1 / 2 : R) * Dy_7) + expr128) in
  let expr148 := (beta_y_0 + expr111 + expr64 + expr130 + (expr3 * (-1 / 2 : R) * beta_y_7) + expr131) in
  let expr149 := (Dx_0 + expr114 + expr72 + expr133 + (expr3 * (-1 / 2 : R) * Dx_7) + expr134) in
  let expr150 := (expr2 * ((expr144 * expr145) - ((expr146 * expr147) - (expr148 * expr149)))) in
  let expr151 := (expr3 * alpha_3) in
  let expr152 := ((2 / 5 : R) * expr3 * alpha_5) in
  let expr153 := (alpha_0 + expr31 + expr32 + expr151 + (expr4 * expr3 * alpha_4) + expr152 + expr35 + expr36 + expr37)
    in
  let expr154 := (expr3 * Bz_3) in
  let expr155 := ((2 / 5 : R) * expr3 * Bz_5) in
  let expr156 := (Bz_0 + expr39 + expr40 + expr154 + (expr4 * expr3 * Bz_4) + expr155 + expr43 + expr44 + expr45) in
  let expr157 := (expr3 * beta_x_3) in
  let expr158 := ((2 / 5 : R) * expr3 * beta_x_5) in
  let expr159 := (beta_x_0 + expr47 + expr48 + expr157 + (expr4 * expr3 * beta_x_4) + expr158 + expr51 + expr52 +
    expr53) in
  let expr160 := (expr3 * Dy_3) in
  let expr161 := ((2 / 5 : R) * expr3 * Dy_5) in
  let expr162 := (Dy_0 + expr55 + expr56 + expr160 + (expr4 * expr3 * Dy_4) + expr161 + expr59 + expr60 + expr61) in
  let expr163 := (expr3 * beta_y_3) in
  let expr164 := ((2 / 5 : R) * expr3 * beta_y_5) in
  let expr165 := (beta_y_0 + expr63 + expr64 + expr163 + (expr4 * expr3 * beta_y_4) + expr164 + expr67 + expr68 +
    expr69) in
  let expr166 := (expr3 * Dx_3) in
  let expr167 := ((2 / 5 : R) * expr3 * Dx_5) in
  let expr168 := (Dx_0 + expr71 + expr72 + expr166 + (expr4 * expr3 * Dx_4) + expr167 + expr75 + expr76 + expr77) in
  let expr169 := (expr2 * ((expr153 * expr156) - ((expr159 * expr162) - (expr165 * expr168)))) in
  let expr170 := (alpha_0 + expr80 + expr151 + ((-1 / 2 : R) * expr3 * alpha_5) + expr35 + expr81) in
  let expr171 := (Bz_0 + expr83 + expr154 + ((-1 / 2 : R) * expr3 * Bz_5) + expr43 + expr84) in
  let expr172 := (beta_x_0 + expr86 + expr157 + ((-1 / 2 : R) * expr3 * beta_x_5) + expr51 + expr87) in
  let expr173 := (Dy_0 + expr89 + expr160 + ((-1 / 2 : R) * expr3 * Dy_5) + expr59 + expr90) in
  let expr174 := (beta_y_0 + expr92 + expr163 + ((-1 / 2 : R) * expr3 * beta_y_5) + expr67 + expr93) in
  let expr175 := (Dx_0 + expr95 + expr166 + ((-1 / 2 : R) * expr3 * Dx_5) + expr75 + expr96) in
  let expr176 := (expr2 * ((expr170 * expr171) - ((expr172 * expr173) - (expr174 * expr175)))) in
  let expr177 := (alpha_0 + expr99 + expr32 + expr151 + (expr3 * expr3 * alpha_4) + expr152 + expr35 + expr100 + expr37)
    in
  let expr178 := (Bz_0 + expr102 + expr40 + expr154 + (expr3 * expr3 * Bz_4) + expr155 + expr43 + expr103 + expr45) in
  let expr179 := (beta_x_0 + expr105 + expr48 + expr157 + (expr3 * expr3 * beta_x_4) + expr158 + expr51 + expr106 +
    expr53) in
  let expr180 := (Dy_0 + expr108 + expr56 + expr160 + (expr3 * expr3 * Dy_4) + expr161 + expr59 + expr109 + expr61) in
  let expr181 := (beta_y_0 + expr111 + expr64 + expr163 + (expr3 * expr3 * beta_y_4) + expr164 + expr67 + expr112 +
    expr69) in
  let expr182 := (Dx_0 + expr114 + expr72 + expr166 + (expr3 * expr3 * Dx_4) + expr167 + expr75 + expr115 + expr77) in
  let expr183 := (expr2 * ((expr177 * expr178) - ((expr179 * expr180) - (expr181 * expr182)))) in
  let expr184 := (expr4 * By_1) in
  let expr185 := ((2 / 5 : R) * By_2) in
  let expr186 := (expr4 * By_3) in
  let expr187 := ((2 / 5 : R) * expr4 * By_5) in
  let expr188 := ((2 / 5 : R) * By_6) in
  let expr189 := (expr4 * (2 / 5 : R) * By_7) in
  let expr190 := ((2 / 5 : R) * (2 / 5 : R) * By_8) in
  let expr191 := (By_0 + expr184 + expr185 + expr186 + (expr4 * expr4 * By_4) + expr187 + expr188 + expr189 + expr190)
    in
  let expr192 := (expr4 * Dz_1) in
  let expr193 := ((2 / 5 : R) * Dz_2) in
  let expr194 := (expr4 * Dz_3) in
  let expr195 := ((2 / 5 : R) * expr4 * Dz_5) in
  let expr196 := ((2 / 5 : R) * Dz_6) in
  let expr197 := (expr4 * (2 / 5 : R) * Dz_7) in
  let expr198 := ((2 / 5 : R) * (2 / 5 : R) * Dz_8) in
  let expr199 := (Dz_0 + expr192 + expr193 + expr194 + (expr4 * expr4 * Dz_4) + expr195 + expr196 + expr197 + expr198)
    in
  let expr200 := (expr4 * beta_z_1) in
  let expr201 := ((2 / 5 : R) * beta_z_2) in
  let expr202 := (expr4 * beta_z_3) in
  let expr203 := ((2 / 5 : R) * expr4 * beta_z_5) in
  let expr204 := ((2 / 5 : R) * beta_z_6) in
  let expr205 := (expr4 * (2 / 5 : R) * beta_z_7) in
  let expr206 := ((2 / 5 : R) * (2 / 5 : R) * beta_z_8) in
  let expr207 := (beta_z_0 + expr200 + expr201 + expr202 + (expr4 * expr4 * beta_z_4) + expr203 + expr204 + expr205 +
    expr206) in
  let expr208 := ((expr38 * expr191) + (-(((expr54 * expr199) - (expr207 * expr78))))) in
  let expr209 := (-((expr2 * expr208))) in
  let expr210 := ((-1 / 2 : R) * By_2) in
  let expr211 := ((-1 / 2 : R) * (2 / 5 : R) * By_8) in
  let expr212 := (By_0 + expr210 + expr186 + ((-1 / 2 : R) * expr4 * By_5) + expr188 + expr211) in
  let expr213 := ((-1 / 2 : R) * Dz_2) in
  let expr214 := ((-1 / 2 : R) * (2 / 5 : R) * Dz_8) in
  let expr215 := (Dz_0 + expr213 + expr194 + ((-1 / 2 : R) * expr4 * Dz_5) + expr196 + expr214) in
  let expr216 := ((-1 / 2 : R) * beta_z_2) in
  let expr217 := ((-1 / 2 : R) * (2 / 5 : R) * beta_z_8) in
  let expr218 := (beta_z_0 + expr216 + expr202 + ((-1 / 2 : R) * expr4 * beta_z_5) + expr204 + expr217) in
  let expr219 := ((expr82 * expr212) + (-(((expr88 * expr215) - (expr218 * expr97))))) in
  let expr220 := (-((expr2 * expr219))) in
  let expr221 := (expr3 * By_1) in
  let expr222 := (expr3 * (2 / 5 : R) * By_7) in
  let expr223 := (By_0 + expr221 + expr185 + expr186 + (expr3 * expr4 * By_4) + expr187 + expr188 + expr222 + expr190)
    in
  let expr224 := (expr3 * Dz_1) in
  let expr225 := (expr3 * (2 / 5 : R) * Dz_7) in
  let expr226 := (Dz_0 + expr224 + expr193 + expr194 + (expr3 * expr4 * Dz_4) + expr195 + expr196 + expr225 + expr198)
    in
  let expr227 := (expr3 * beta_z_1) in
  let expr228 := (expr3 * (2 / 5 : R) * beta_z_7) in
  let expr229 := (beta_z_0 + expr227 + expr201 + expr202 + (expr3 * expr4 * beta_z_4) + expr203 + expr204 + expr228 +
    expr206) in
  let expr230 := ((expr101 * expr223) + (-(((expr107 * expr226) - (expr229 * expr116))))) in
  let expr231 := (-((expr2 * expr230))) in
  let expr232 := ((-1 / 2 : R) * By_6) in
  let expr233 := ((2 / 5 : R) * (-1 / 2 : R) * By_8) in
  let expr234 := (By_0 + expr184 + expr185 + expr232 + (expr4 * (-1 / 2 : R) * By_7) + expr233) in
  let expr235 := ((-1 / 2 : R) * Dz_6) in
  let expr236 := ((2 / 5 : R) * (-1 / 2 : R) * Dz_8) in
  let expr237 := (Dz_0 + expr192 + expr193 + expr235 + (expr4 * (-1 / 2 : R) * Dz_7) + expr236) in
  let expr238 := ((-1 / 2 : R) * beta_z_6) in
  let expr239 := ((2 / 5 : R) * (-1 / 2 : R) * beta_z_8) in
  let expr240 := (beta_z_0 + expr200 + expr201 + expr238 + (expr4 * (-1 / 2 : R) * beta_z_7) + expr239) in
  let expr241 := ((expr120 * expr234) + (-(((expr126 * expr237) - (expr240 * expr135))))) in
  let expr242 := (-((expr2 * expr241))) in
  let expr243 := (By_0 + expr210 + expr232 + ((-1 / 2 : R) * (-1 / 2 : R) * By_8)) in
  let expr244 := (Dz_0 + expr213 + expr235 + ((-1 / 2 : R) * (-1 / 2 : R) * Dz_8)) in
  let expr245 := (beta_z_0 + expr216 + expr238 + ((-1 / 2 : R) * (-1 / 2 : R) * beta_z_8)) in
  let expr246 := ((expr137 * expr243) + (-(((expr139 * expr244) - (expr245 * expr142))))) in
  let expr247 := (-((expr2 * expr246))) in
  let expr248 := (By_0 + expr221 + expr185 + expr232 + (expr3 * (-1 / 2 : R) * By_7) + expr233) in
  let expr249 := (Dz_0 + expr224 + expr193 + expr235 + (expr3 * (-1 / 2 : R) * Dz_7) + expr236) in
  let expr250 := (beta_z_0 + expr227 + expr201 + expr238 + (expr3 * (-1 / 2 : R) * beta_z_7) + expr239) in
  let expr251 := ((expr144 * expr248) + (-(((expr146 * expr249) - (expr250 * expr149))))) in
  let expr252 := (-((expr2 * expr251))) in
  let expr253 := (expr3 * By_3) in
  let expr254 := ((2 / 5 : R) * expr3 * By_5) in
  let expr255 := (By_0 + expr184 + expr185 + expr253 + (expr4 * expr3 * By_4) + expr254 + expr188 + expr189 + expr190)
    in
  let expr256 := (expr3 * Dz_3) in
  let expr257 := ((2 / 5 : R) * expr3 * Dz_5) in
  let expr258 := (Dz_0 + expr192 + expr193 + expr256 + (expr4 * expr3 * Dz_4) + expr257 + expr196 + expr197 + expr198)
    in
  let expr259 := (expr3 * beta_z_3) in
  let expr260 := ((2 / 5 : R) * expr3 * beta_z_5) in
  let expr261 := (beta_z_0 + expr200 + expr201 + expr259 + (expr4 * expr3 * beta_z_4) + expr260 + expr204 + expr205 +
    expr206) in
  let expr262 := ((expr153 * expr255) + (-(((expr159 * expr258) - (expr261 * expr168))))) in
  let expr263 := (-((expr2 * expr262))) in
  let expr264 := (By_0 + expr210 + expr253 + ((-1 / 2 : R) * expr3 * By_5) + expr188 + expr211) in
  let expr265 := (Dz_0 + expr213 + expr256 + ((-1 / 2 : R) * expr3 * Dz_5) + expr196 + expr214) in
  let expr266 := (beta_z_0 + expr216 + expr259 + ((-1 / 2 : R) * expr3 * beta_z_5) + expr204 + expr217) in
  let expr267 := ((expr170 * expr264) + (-(((expr172 * expr265) - (expr266 * expr175))))) in
  let expr268 := (-((expr2 * expr267))) in
  let expr269 := (By_0 + expr221 + expr185 + expr253 + (expr3 * expr3 * By_4) + expr254 + expr188 + expr222 + expr190)
    in
  let expr270 := (Dz_0 + expr224 + expr193 + expr256 + (expr3 * expr3 * Dz_4) + expr257 + expr196 + expr225 + expr198)
    in
  let expr271 := (beta_z_0 + expr227 + expr201 + expr259 + (expr3 * expr3 * beta_z_4) + expr260 + expr204 + expr228 +
    expr206) in
  let expr272 := ((expr177 * expr269) + (-(((expr179 * expr270) - (expr271 * expr182))))) in
  let expr273 := (-((expr2 * expr272))) in
  let expr274 := (expr4 * psi_1) in
  let expr275 := ((2 / 5 : R) * psi_2) in
  let expr276 := (expr4 * psi_3) in
  let expr277 := ((2 / 5 : R) * expr4 * psi_5) in
  let expr278 := ((2 / 5 : R) * psi_6) in
  let expr279 := (expr4 * (2 / 5 : R) * psi_7) in
  let expr280 := ((2 / 5 : R) * (2 / 5 : R) * psi_8) in
  let expr281 := (gamma * (psi_0 + expr274 + expr275 + expr276 + (expr4 * expr4 * psi_4) + expr277 + expr278 + expr279 +
    expr280)) in
  let expr282 := ((-1 / 2 : R) * psi_2) in
  let expr283 := ((-1 / 2 : R) * (2 / 5 : R) * psi_8) in
  let expr284 := (gamma * (psi_0 + expr282 + expr276 + ((-1 / 2 : R) * expr4 * psi_5) + expr278 + expr283)) in
  let expr285 := (expr3 * psi_1) in
  let expr286 := (expr3 * (2 / 5 : R) * psi_7) in
  let expr287 := (gamma * (psi_0 + expr285 + expr275 + expr276 + (expr3 * expr4 * psi_4) + expr277 + expr278 + expr286 +
    expr280)) in
  let expr288 := ((-1 / 2 : R) * psi_6) in
  let expr289 := ((2 / 5 : R) * (-1 / 2 : R) * psi_8) in
  let expr290 := (gamma * (psi_0 + expr274 + expr275 + expr288 + (expr4 * (-1 / 2 : R) * psi_7) + expr289)) in
  let expr291 := (gamma * (psi_0 + expr282 + expr288 + ((-1 / 2 : R) * (-1 / 2 : R) * psi_8))) in
  let expr292 := (gamma * (psi_0 + expr285 + expr275 + expr288 + (expr3 * (-1 / 2 : R) * psi_7) + expr289)) in
  let expr293 := (expr3 * psi_3) in
  let expr294 := ((2 / 5 : R) * expr3 * psi_5) in
  let expr295 := (gamma * (psi_0 + expr274 + expr275 + expr293 + (expr4 * expr3 * psi_4) + expr294 + expr278 + expr279 +
    expr280)) in
  let expr296 := (gamma * (psi_0 + expr282 + expr293 + ((-1 / 2 : R) * expr3 * psi_5) + expr278 + expr283)) in
  let expr297 := (gamma * (psi_0 + expr285 + expr275 + expr293 + (expr3 * expr3 * psi_4) + expr294 + expr278 + expr286 +
    expr280)) in
  let expr298 := ((expr1 * expr1 * expr281) + (expr13 * expr1 * expr284) + (expr1 * expr1 * expr287) + (expr1 * expr13 *
    expr290) + (expr13 * expr13 * expr291) + (expr1 * expr13 * expr292) + (expr1 * expr1 * expr295) + (expr13 * expr1 *
    expr296) + (expr1 * expr1 * expr297)) in
  let expr299 := (expr4 * Bx_1) in
  let expr300 := ((2 / 5 : R) * Bx_2) in
  let expr301 := (expr4 * Bx_3) in
  let expr302 := ((2 / 5 : R) * expr4 * Bx_5) in
  let expr303 := ((2 / 5 : R) * Bx_6) in
  let expr304 := (expr4 * (2 / 5 : R) * Bx_7) in
  let expr305 := ((2 / 5 : R) * (2 / 5 : R) * Bx_8) in
  let expr306 := (Bx_0 + expr299 + expr300 + expr301 + (expr4 * expr4 * Bx_4) + expr302 + expr303 + expr304 + expr305)
    in
  let expr307 := ((expr38 * expr199) + (-(((expr54 * expr191) - (expr70 * expr306))))) in
  let expr308 := (-(expr307)) in
  let expr309 := ((-1 / 2 : R) * Bx_2) in
  let expr310 := ((-1 / 2 : R) * (2 / 5 : R) * Bx_8) in
  let expr311 := (Bx_0 + expr309 + expr301 + ((-1 / 2 : R) * expr4 * Bx_5) + expr303 + expr310) in
  let expr312 := ((expr82 * expr215) + (-(((expr88 * expr212) - (expr94 * expr311))))) in
  let expr313 := (-(expr312)) in
  let expr314 := (expr3 * Bx_1) in
  let expr315 := (expr3 * (2 / 5 : R) * Bx_7) in
  let expr316 := (Bx_0 + expr314 + expr300 + expr301 + (expr3 * expr4 * Bx_4) + expr302 + expr303 + expr315 + expr305)
    in
  let expr317 := ((expr101 * expr226) + (-(((expr107 * expr223) - (expr113 * expr316))))) in
  let expr318 := (-(expr317)) in
  let expr319 := ((-1 / 2 : R) * Bx_6) in
  let expr320 := ((2 / 5 : R) * (-1 / 2 : R) * Bx_8) in
  let expr321 := (Bx_0 + expr299 + expr300 + expr319 + (expr4 * (-1 / 2 : R) * Bx_7) + expr320) in
  let expr322 := ((expr120 * expr237) + (-(((expr126 * expr234) - (expr132 * expr321))))) in
  let expr323 := (-(expr322)) in
  let expr324 := (Bx_0 + expr309 + expr319 + ((-1 / 2 : R) * (-1 / 2 : R) * Bx_8)) in
  let expr325 := ((expr137 * expr244) + (-(((expr139 * expr243) - (expr141 * expr324))))) in
  let expr326 := (-(expr325)) in
  let expr327 := (Bx_0 + expr314 + expr300 + expr319 + (expr3 * (-1 / 2 : R) * Bx_7) + expr320) in
  let expr328 := ((expr144 * expr249) + (-(((expr146 * expr248) - (expr148 * expr327))))) in
  let expr329 := (-(expr328)) in
  let expr330 := (expr3 * Bx_3) in
  let expr331 := ((2 / 5 : R) * expr3 * Bx_5) in
  let expr332 := (Bx_0 + expr299 + expr300 + expr330 + (expr4 * expr3 * Bx_4) + expr331 + expr303 + expr304 + expr305)
    in
  let expr333 := ((expr153 * expr258) + (-(((expr159 * expr255) - (expr165 * expr332))))) in
  let expr334 := (-(expr333)) in
  let expr335 := (Bx_0 + expr309 + expr330 + ((-1 / 2 : R) * expr3 * Bx_5) + expr303 + expr310) in
  let expr336 := ((expr170 * expr265) + (-(((expr172 * expr264) - (expr174 * expr335))))) in
  let expr337 := (-(expr336)) in
  let expr338 := (Bx_0 + expr314 + expr300 + expr330 + (expr3 * expr3 * Bx_4) + expr331 + expr303 + expr315 + expr305)
    in
  let expr339 := ((expr177 * expr270) + (-(((expr179 * expr269) - (expr181 * expr338))))) in
  let expr340 := (-(expr339)) in
  let expr341 := ((expr38 * expr62) - ((expr54 * expr46) - (expr207 * expr306))) in
  let expr342 := ((expr82 * expr91) - ((expr88 * expr85) - (expr218 * expr311))) in
  let expr343 := ((expr101 * expr110) - ((expr107 * expr104) - (expr229 * expr316))) in
  let expr344 := ((expr120 * expr129) - ((expr126 * expr123) - (expr240 * expr321))) in
  let expr345 := ((expr137 * expr140) - ((expr139 * expr138) - (expr245 * expr324))) in
  let expr346 := ((expr144 * expr147) - ((expr146 * expr145) - (expr250 * expr327))) in
  let expr347 := ((expr153 * expr162) - ((expr159 * expr156) - (expr261 * expr332))) in
  let expr348 := ((expr170 * expr173) - ((expr172 * expr171) - (expr266 * expr335))) in
  let expr349 := ((expr177 * expr180) - ((expr179 * expr178) - (expr271 * expr338))) in
  let expr350 := ((expr38 * expr78) + (-(((expr70 * expr46) - (expr207 * expr191))))) in
  let expr351 := (chi * expr350) in
  let expr352 := ((expr82 * expr97) + (-(((expr94 * expr85) - (expr218 * expr212))))) in
  let expr353 := (chi * expr352) in
  let expr354 := ((expr101 * expr116) + (-(((expr113 * expr104) - (expr229 * expr223))))) in
  let expr355 := (chi * expr354) in
  let expr356 := ((expr120 * expr135) + (-(((expr132 * expr123) - (expr240 * expr234))))) in
  let expr357 := (chi * expr356) in
  let expr358 := ((expr137 * expr142) + (-(((expr141 * expr138) - (expr245 * expr243))))) in
  let expr359 := (chi * expr358) in
  let expr360 := ((expr144 * expr149) + (-(((expr148 * expr145) - (expr250 * expr248))))) in
  let expr361 := (chi * expr360) in
  let expr362 := ((expr153 * expr168) + (-(((expr165 * expr156) - (expr261 * expr255))))) in
  let expr363 := (chi * expr362) in
  let expr364 := ((expr170 * expr175) + (-(((expr174 * expr171) - (expr266 * expr264))))) in
  let expr365 := (chi * expr364) in
  let expr366 := ((expr177 * expr182) + (-(((expr181 * expr178) - (expr271 * expr269))))) in
  let expr367 := (chi * expr366) in
  let expr368 := ((expr38 * expr306) - ((expr70 * expr199) - (expr207 * expr62))) in
  let expr369 := (expr2 * (gamma * expr368)) in
  let expr370 := ((expr82 * expr311) - ((expr94 * expr215) - (expr218 * expr91))) in
  let expr371 := (expr2 * (gamma * expr370)) in
  let expr372 := ((expr101 * expr316) - ((expr113 * expr226) - (expr229 * expr110))) in
  let expr373 := (expr2 * (gamma * expr372)) in
  let expr374 := ((expr120 * expr321) - ((expr132 * expr237) - (expr240 * expr129))) in
  let expr375 := (expr2 * (gamma * expr374)) in
  let expr376 := ((expr137 * expr324) - ((expr141 * expr244) - (expr245 * expr140))) in
  let expr377 := (expr2 * (gamma * expr376)) in
  let expr378 := ((expr144 * expr327) - ((expr148 * expr249) - (expr250 * expr147))) in
  let expr379 := (expr2 * (gamma * expr378)) in
  let expr380 := ((expr153 * expr332) - ((expr165 * expr258) - (expr261 * expr162))) in
  let expr381 := (expr2 * (gamma * expr380)) in
  let expr382 := ((expr170 * expr335) - ((expr174 * expr265) - (expr266 * expr173))) in
  let expr383 := (expr2 * (gamma * expr382)) in
  let expr384 := ((expr177 * expr338) - ((expr181 * expr270) - (expr271 * expr180))) in
  let expr385 := (expr2 * (gamma * expr384)) in
  let expr386 := (3 * expr3) in
  let expr387 := (-(expr386)) in
  let expr388 := (expr1 * expr1 * expr387 * expr12) in
  let expr389 := (expr1 * expr1 * expr386 * expr29) in
  let expr390 := (expr1 * expr1 * expr387 * expr281) in
  let expr391 := (expr1 * expr1 * expr386 * expr297) in
  let expr392 := (expr1 * expr1 * expr4 * expr12) in
  let expr393 := (expr1 * expr1 * expr3 * expr29) in
  let expr394 := (expr1 * expr1 * expr4 * expr281) in
  let expr395 := (expr1 * expr1 * expr3 * expr297) in
  let expr396 := (expr1 * expr1 * (2 / 5 : R) * expr12) in
  let expr397 := (expr1 * expr1 * (2 / 5 : R) * expr19) in
  let expr398 := (expr13 * expr13 * (-1 / 2 : R) * expr23) in
  let expr399 := (expr1 * expr1 * (2 / 5 : R) * expr27) in
  let expr400 := (expr1 * expr1 * (2 / 5 : R) * expr29) in
  let expr401 := (expr1 * expr1 * (2 / 5 : R) * expr281) in
  let expr402 := (expr1 * expr1 * (2 / 5 : R) * expr287) in
  let expr403 := (expr13 * expr13 * (-1 / 2 : R) * expr291) in
  let expr404 := (expr1 * expr1 * (2 / 5 : R) * expr295) in
  let expr405 := (expr1 * expr1 * (2 / 5 : R) * expr297) in
  let expr406 := (-(expr79)) in
  let expr407 := (-(expr98)) in
  let expr408 := (-(expr117)) in
  let expr409 := (-(expr136)) in
  let expr410 := (-(expr143)) in
  let expr411 := (-(expr150)) in
  let expr412 := (-(expr169)) in
  let expr413 := (-(expr176)) in
  let expr414 := (-(expr183)) in
  let expr415 := (expr2 * expr368) in
  let expr416 := (expr2 * expr370) in
  let expr417 := (expr2 * expr372) in
  let expr418 := (expr2 * expr374) in
  let expr419 := (expr2 * expr376) in
  let expr420 := (expr2 * expr378) in
  let expr421 := (expr2 * expr380) in
  let expr422 := (expr2 * expr382) in
  let expr423 := (expr2 * expr384) in
  let expr424 := (-(expr350)) in
  let expr425 := (-(expr352)) in
  let expr426 := (-(expr354)) in
  let expr427 := (-(expr356)) in
  let expr428 := (-(expr358)) in
  let expr429 := (-(expr360)) in
  let expr430 := (-(expr362)) in
  let expr431 := (-(expr364)) in
  let expr432 := (-(expr366)) in
  let expr433 := (chi * expr341) in
  let expr434 := (chi * expr342) in
  let expr435 := (chi * expr343) in
  let expr436 := (chi * expr344) in
  let expr437 := (chi * expr345) in
  let expr438 := (chi * expr346) in
  let expr439 := (chi * expr347) in
  let expr440 := (chi * expr348) in
  let expr441 := (chi * expr349) in
  let expr442 := (expr2 * (gamma * expr208)) in
  let expr443 := (expr2 * (gamma * expr219)) in
  let expr444 := (expr2 * (gamma * expr230)) in
  let expr445 := (expr2 * (gamma * expr241)) in
  let expr446 := (expr2 * (gamma * expr246)) in
  let expr447 := (expr2 * (gamma * expr251)) in
  let expr448 := (expr2 * (gamma * expr262)) in
  let expr449 := (expr2 * (gamma * expr267)) in
  let expr450 := (expr2 * (gamma * expr272)) in
  {|
    VolumeIntegral.dg_volume_integral_Dx_0 := 0;
    VolumeIntegral.dg_volume_integral_Dx_1 := expr30;
    VolumeIntegral.dg_volume_integral_Dx_2 := (expr388 + (expr1 * expr1 * expr386 * expr19) + (expr1 * expr13 * expr387
      * expr22) + (expr1 * expr13 * expr386 * expr24) + (expr1 * expr1 * expr387 * expr27) + expr389);
    VolumeIntegral.dg_volume_integral_Dx_3 := 0;
    VolumeIntegral.dg_volume_integral_Dx_4 := (expr392 + (expr13 * expr1 * expr4 * expr16) + (expr1 * expr1 * expr4 *
      expr19) + (expr1 * expr1 * expr3 * expr27) + (expr13 * expr1 * expr3 * expr28) + expr393);
    VolumeIntegral.dg_volume_integral_Dx_5 := ((expr1 * expr1 * expr387 * expr4 * expr12) + (expr1 * expr1 * expr386 *
      expr4 * expr19) + (expr1 * expr1 * expr387 * expr3 * expr27) + (expr1 * expr1 * expr386 * expr3 * expr29));
    VolumeIntegral.dg_volume_integral_Dx_6 := 0;
    VolumeIntegral.dg_volume_integral_Dx_7 := (expr396 + (expr13 * expr1 * (2 / 5 : R) * expr16) + expr397 + (expr1 *
      expr13 * (-1 / 2 : R) * expr22) + expr398 + (expr1 * expr13 * (-1 / 2 : R) * expr24) + expr399 + (expr13 * expr1 *
      (2 / 5 : R) * expr28) + expr400);
    VolumeIntegral.dg_volume_integral_Dx_8 := ((expr1 * expr1 * expr387 * (2 / 5 : R) * expr12) + (expr1 * expr1 *
      expr386 * (2 / 5 : R) * expr19) + (expr1 * expr13 * expr387 * (-1 / 2 : R) * expr22) + (expr1 * expr13 * expr386 *
      (-1 / 2 : R) * expr24) + (expr1 * expr1 * expr387 * (2 / 5 : R) * expr27) + (expr1 * expr1 * expr386 * (2 / 5 : R)
      * expr29));
    VolumeIntegral.dg_volume_integral_Dy_0 := 0;
    VolumeIntegral.dg_volume_integral_Dy_1 := ((expr1 * expr1 * expr79) + (expr13 * expr1 * expr98) + (expr1 * expr1 *
      expr117) + (expr1 * expr13 * expr136) + (expr13 * expr13 * expr143) + (expr1 * expr13 * expr150) + (expr1 * expr1
      * expr169) + (expr13 * expr1 * expr176) + (expr1 * expr1 * expr183));
    VolumeIntegral.dg_volume_integral_Dy_2 := ((expr1 * expr1 * expr387 * expr79) + (expr1 * expr1 * expr386 * expr117)
      + (expr1 * expr13 * expr387 * expr136) + (expr1 * expr13 * expr386 * expr150) + (expr1 * expr1 * expr387 *
      expr169) + (expr1 * expr1 * expr386 * expr183));
    VolumeIntegral.dg_volume_integral_Dy_3 := 0;
    VolumeIntegral.dg_volume_integral_Dy_4 := ((expr1 * expr1 * expr4 * expr79) + (expr13 * expr1 * expr4 * expr98) +
      (expr1 * expr1 * expr4 * expr117) + (expr1 * expr1 * expr3 * expr169) + (expr13 * expr1 * expr3 * expr176) +
      (expr1 * expr1 * expr3 * expr183));
    VolumeIntegral.dg_volume_integral_Dy_5 := ((expr1 * expr1 * expr387 * expr4 * expr79) + (expr1 * expr1 * expr386 *
      expr4 * expr117) + (expr1 * expr1 * expr387 * expr3 * expr169) + (expr1 * expr1 * expr386 * expr3 * expr183));
    VolumeIntegral.dg_volume_integral_Dy_6 := 0;
    VolumeIntegral.dg_volume_integral_Dy_7 := ((expr1 * expr1 * (2 / 5 : R) * expr79) + (expr13 * expr1 * (2 / 5 : R) *
      expr98) + (expr1 * expr1 * (2 / 5 : R) * expr117) + (expr1 * expr13 * (-1 / 2 : R) * expr136) + (expr13 * expr13 *
      (-1 / 2 : R) * expr143) + (expr1 * expr13 * (-1 / 2 : R) * expr150) + (expr1 * expr1 * (2 / 5 : R) * expr169) +
      (expr13 * expr1 * (2 / 5 : R) * expr176) + (expr1 * expr1 * (2 / 5 : R) * expr183));
    VolumeIntegral.dg_volume_integral_Dy_8 := ((expr1 * expr1 * expr387 * (2 / 5 : R) * expr79) + (expr1 * expr1 *
      expr386 * (2 / 5 : R) * expr117) + (expr1 * expr13 * expr387 * (-1 / 2 : R) * expr136) + (expr1 * expr13 * expr386
      * (-1 / 2 : R) * expr150) + (expr1 * expr1 * expr387 * (2 / 5 : R) * expr169) + (expr1 * expr1 * expr386 * (2 / 5
      : R) * expr183));
    VolumeIntegral.dg_volume_integral_Dz_0 := 0;
    VolumeIntegral.dg_volume_integral_Dz_1 := ((expr1 * expr1 * expr209) + (expr13 * expr1 * expr220) + (expr1 * expr1 *
      expr231) + (expr1 * expr13 * expr242) + (expr13 * expr13 * expr247) + (expr1 * expr13 * expr252) + (expr1 * expr1
      * expr263) + (expr13 * expr1 * expr268) + (expr1 * expr1 * expr273));
    VolumeIntegral.dg_volume_integral_Dz_2 := ((expr1 * expr1 * expr387 * expr209) + (expr1 * expr1 * expr386 * expr231)
      + (expr1 * expr13 * expr387 * expr242) + (expr1 * expr13 * expr386 * expr252) + (expr1 * expr1 * expr387 *
      expr263) + (expr1 * expr1 * expr386 * expr273));
    VolumeIntegral.dg_volume_integral_Dz_3 := 0;
    VolumeIntegral.dg_volume_integral_Dz_4 := ((expr1 * expr1 * expr4 * expr209) + (expr13 * expr1 * expr4 * expr220) +
      (expr1 * expr1 * expr4 * expr231) + (expr1 * expr1 * expr3 * expr263) + (expr13 * expr1 * expr3 * expr268) +
      (expr1 * expr1 * expr3 * expr273));
    VolumeIntegral.dg_volume_integral_Dz_5 := ((expr1 * expr1 * expr387 * expr4 * expr209) + (expr1 * expr1 * expr386 *
      expr4 * expr231) + (expr1 * expr1 * expr387 * expr3 * expr263) + (expr1 * expr1 * expr386 * expr3 * expr273));
    VolumeIntegral.dg_volume_integral_Dz_6 := 0;
    VolumeIntegral.dg_volume_integral_Dz_7 := ((expr1 * expr1 * (2 / 5 : R) * expr209) + (expr13 * expr1 * (2 / 5 : R) *
      expr220) + (expr1 * expr1 * (2 / 5 : R) * expr231) + (expr1 * expr13 * (-1 / 2 : R) * expr242) + (expr13 * expr13
      * (-1 / 2 : R) * expr247) + (expr1 * expr13 * (-1 / 2 : R) * expr252) + (expr1 * expr1 * (2 / 5 : R) * expr263) +
      (expr13 * expr1 * (2 / 5 : R) * expr268) + (expr1 * expr1 * (2 / 5 : R) * expr273));
    VolumeIntegral.dg_volume_integral_Dz_8 := ((expr1 * expr1 * expr387 * (2 / 5 : R) * expr209) + (expr1 * expr1 *
      expr386 * (2 / 5 : R) * expr231) + (expr1 * expr13 * expr387 * (-1 / 2 : R) * expr242) + (expr1 * expr13 * expr386
      * (-1 / 2 : R) * expr252) + (expr1 * expr1 * expr387 * (2 / 5 : R) * expr263) + (expr1 * expr1 * expr386 * (2 / 5
      : R) * expr273));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := expr298;
    VolumeIntegral.dg_volume_integral_Bx_2 := (expr390 + (expr1 * expr1 * expr386 * expr287) + (expr1 * expr13 * expr387
      * expr290) + (expr1 * expr13 * expr386 * expr292) + (expr1 * expr1 * expr387 * expr295) + expr391);
    VolumeIntegral.dg_volume_integral_Bx_3 := 0;
    VolumeIntegral.dg_volume_integral_Bx_4 := (expr394 + (expr13 * expr1 * expr4 * expr284) + (expr1 * expr1 * expr4 *
      expr287) + (expr1 * expr1 * expr3 * expr295) + (expr13 * expr1 * expr3 * expr296) + expr395);
    VolumeIntegral.dg_volume_integral_Bx_5 := ((expr1 * expr1 * expr387 * expr4 * expr281) + (expr1 * expr1 * expr386 *
      expr4 * expr287) + (expr1 * expr1 * expr387 * expr3 * expr295) + (expr1 * expr1 * expr386 * expr3 * expr297));
    VolumeIntegral.dg_volume_integral_Bx_6 := 0;
    VolumeIntegral.dg_volume_integral_Bx_7 := (expr401 + (expr13 * expr1 * (2 / 5 : R) * expr284) + expr402 + (expr1 *
      expr13 * (-1 / 2 : R) * expr290) + expr403 + (expr1 * expr13 * (-1 / 2 : R) * expr292) + expr404 + (expr13 * expr1
      * (2 / 5 : R) * expr296) + expr405);
    VolumeIntegral.dg_volume_integral_Bx_8 := ((expr1 * expr1 * expr387 * (2 / 5 : R) * expr281) + (expr1 * expr1 *
      expr386 * (2 / 5 : R) * expr287) + (expr1 * expr13 * expr387 * (-1 / 2 : R) * expr290) + (expr1 * expr13 * expr386
      * (-1 / 2 : R) * expr292) + (expr1 * expr1 * expr387 * (2 / 5 : R) * expr295) + (expr1 * expr1 * expr386 * (2 / 5
      : R) * expr297));
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := ((expr1 * expr1 * expr308) + (expr13 * expr1 * expr313) + (expr1 * expr1 *
      expr318) + (expr1 * expr13 * expr323) + (expr13 * expr13 * expr326) + (expr1 * expr13 * expr329) + (expr1 * expr1
      * expr334) + (expr13 * expr1 * expr337) + (expr1 * expr1 * expr340));
    VolumeIntegral.dg_volume_integral_By_2 := ((expr1 * expr1 * expr387 * expr308) + (expr1 * expr1 * expr386 * expr318)
      + (expr1 * expr13 * expr387 * expr323) + (expr1 * expr13 * expr386 * expr329) + (expr1 * expr1 * expr387 *
      expr334) + (expr1 * expr1 * expr386 * expr340));
    VolumeIntegral.dg_volume_integral_By_3 := 0;
    VolumeIntegral.dg_volume_integral_By_4 := ((expr1 * expr1 * expr4 * expr308) + (expr13 * expr1 * expr4 * expr313) +
      (expr1 * expr1 * expr4 * expr318) + (expr1 * expr1 * expr3 * expr334) + (expr13 * expr1 * expr3 * expr337) +
      (expr1 * expr1 * expr3 * expr340));
    VolumeIntegral.dg_volume_integral_By_5 := ((expr1 * expr1 * expr387 * expr4 * expr308) + (expr1 * expr1 * expr386 *
      expr4 * expr318) + (expr1 * expr1 * expr387 * expr3 * expr334) + (expr1 * expr1 * expr386 * expr3 * expr340));
    VolumeIntegral.dg_volume_integral_By_6 := 0;
    VolumeIntegral.dg_volume_integral_By_7 := ((expr1 * expr1 * (2 / 5 : R) * expr308) + (expr13 * expr1 * (2 / 5 : R) *
      expr313) + (expr1 * expr1 * (2 / 5 : R) * expr318) + (expr1 * expr13 * (-1 / 2 : R) * expr323) + (expr13 * expr13
      * (-1 / 2 : R) * expr326) + (expr1 * expr13 * (-1 / 2 : R) * expr329) + (expr1 * expr1 * (2 / 5 : R) * expr334) +
      (expr13 * expr1 * (2 / 5 : R) * expr337) + (expr1 * expr1 * (2 / 5 : R) * expr340));
    VolumeIntegral.dg_volume_integral_By_8 := ((expr1 * expr1 * expr387 * (2 / 5 : R) * expr308) + (expr1 * expr1 *
      expr386 * (2 / 5 : R) * expr318) + (expr1 * expr13 * expr387 * (-1 / 2 : R) * expr323) + (expr1 * expr13 * expr386
      * (-1 / 2 : R) * expr329) + (expr1 * expr1 * expr387 * (2 / 5 : R) * expr334) + (expr1 * expr1 * expr386 * (2 / 5
      : R) * expr340));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := ((expr1 * expr1 * expr341) + (expr13 * expr1 * expr342) + (expr1 * expr1 *
      expr343) + (expr1 * expr13 * expr344) + (expr13 * expr13 * expr345) + (expr1 * expr13 * expr346) + (expr1 * expr1
      * expr347) + (expr13 * expr1 * expr348) + (expr1 * expr1 * expr349));
    VolumeIntegral.dg_volume_integral_Bz_2 := ((expr1 * expr1 * expr387 * expr341) + (expr1 * expr1 * expr386 * expr343)
      + (expr1 * expr13 * expr387 * expr344) + (expr1 * expr13 * expr386 * expr346) + (expr1 * expr1 * expr387 *
      expr347) + (expr1 * expr1 * expr386 * expr349));
    VolumeIntegral.dg_volume_integral_Bz_3 := 0;
    VolumeIntegral.dg_volume_integral_Bz_4 := ((expr1 * expr1 * expr4 * expr341) + (expr13 * expr1 * expr4 * expr342) +
      (expr1 * expr1 * expr4 * expr343) + (expr1 * expr1 * expr3 * expr347) + (expr13 * expr1 * expr3 * expr348) +
      (expr1 * expr1 * expr3 * expr349));
    VolumeIntegral.dg_volume_integral_Bz_5 := ((expr1 * expr1 * expr387 * expr4 * expr341) + (expr1 * expr1 * expr386 *
      expr4 * expr343) + (expr1 * expr1 * expr387 * expr3 * expr347) + (expr1 * expr1 * expr386 * expr3 * expr349));
    VolumeIntegral.dg_volume_integral_Bz_6 := 0;
    VolumeIntegral.dg_volume_integral_Bz_7 := ((expr1 * expr1 * (2 / 5 : R) * expr341) + (expr13 * expr1 * (2 / 5 : R) *
      expr342) + (expr1 * expr1 * (2 / 5 : R) * expr343) + (expr1 * expr13 * (-1 / 2 : R) * expr344) + (expr13 * expr13
      * (-1 / 2 : R) * expr345) + (expr1 * expr13 * (-1 / 2 : R) * expr346) + (expr1 * expr1 * (2 / 5 : R) * expr347) +
      (expr13 * expr1 * (2 / 5 : R) * expr348) + (expr1 * expr1 * (2 / 5 : R) * expr349));
    VolumeIntegral.dg_volume_integral_Bz_8 := ((expr1 * expr1 * expr387 * (2 / 5 : R) * expr341) + (expr1 * expr1 *
      expr386 * (2 / 5 : R) * expr343) + (expr1 * expr13 * expr387 * (-1 / 2 : R) * expr344) + (expr1 * expr13 * expr386
      * (-1 / 2 : R) * expr346) + (expr1 * expr1 * expr387 * (2 / 5 : R) * expr347) + (expr1 * expr1 * expr386 * (2 / 5
      : R) * expr349));
    VolumeIntegral.dg_volume_integral_phi_0 := 0;
    VolumeIntegral.dg_volume_integral_phi_1 := ((expr1 * expr1 * expr351) + (expr13 * expr1 * expr353) + (expr1 * expr1
      * expr355) + (expr1 * expr13 * expr357) + (expr13 * expr13 * expr359) + (expr1 * expr13 * expr361) + (expr1 *
      expr1 * expr363) + (expr13 * expr1 * expr365) + (expr1 * expr1 * expr367));
    VolumeIntegral.dg_volume_integral_phi_2 := ((expr1 * expr1 * expr387 * expr351) + (expr1 * expr1 * expr386 *
      expr355) + (expr1 * expr13 * expr387 * expr357) + (expr1 * expr13 * expr386 * expr361) + (expr1 * expr1 * expr387
      * expr363) + (expr1 * expr1 * expr386 * expr367));
    VolumeIntegral.dg_volume_integral_phi_3 := 0;
    VolumeIntegral.dg_volume_integral_phi_4 := ((expr1 * expr1 * expr4 * expr351) + (expr13 * expr1 * expr4 * expr353) +
      (expr1 * expr1 * expr4 * expr355) + (expr1 * expr1 * expr3 * expr363) + (expr13 * expr1 * expr3 * expr365) +
      (expr1 * expr1 * expr3 * expr367));
    VolumeIntegral.dg_volume_integral_phi_5 := ((expr1 * expr1 * expr387 * expr4 * expr351) + (expr1 * expr1 * expr386 *
      expr4 * expr355) + (expr1 * expr1 * expr387 * expr3 * expr363) + (expr1 * expr1 * expr386 * expr3 * expr367));
    VolumeIntegral.dg_volume_integral_phi_6 := 0;
    VolumeIntegral.dg_volume_integral_phi_7 := ((expr1 * expr1 * (2 / 5 : R) * expr351) + (expr13 * expr1 * (2 / 5 : R)
      * expr353) + (expr1 * expr1 * (2 / 5 : R) * expr355) + (expr1 * expr13 * (-1 / 2 : R) * expr357) + (expr13 *
      expr13 * (-1 / 2 : R) * expr359) + (expr1 * expr13 * (-1 / 2 : R) * expr361) + (expr1 * expr1 * (2 / 5 : R) *
      expr363) + (expr13 * expr1 * (2 / 5 : R) * expr365) + (expr1 * expr1 * (2 / 5 : R) * expr367));
    VolumeIntegral.dg_volume_integral_phi_8 := ((expr1 * expr1 * expr387 * (2 / 5 : R) * expr351) + (expr1 * expr1 *
      expr386 * (2 / 5 : R) * expr355) + (expr1 * expr13 * expr387 * (-1 / 2 : R) * expr357) + (expr1 * expr13 * expr386
      * (-1 / 2 : R) * expr361) + (expr1 * expr1 * expr387 * (2 / 5 : R) * expr363) + (expr1 * expr1 * expr386 * (2 / 5
      : R) * expr367));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := ((expr1 * expr1 * expr369) + (expr13 * expr1 * expr371) + (expr1 * expr1
      * expr373) + (expr1 * expr13 * expr375) + (expr13 * expr13 * expr377) + (expr1 * expr13 * expr379) + (expr1 *
      expr1 * expr381) + (expr13 * expr1 * expr383) + (expr1 * expr1 * expr385));
    VolumeIntegral.dg_volume_integral_psi_2 := ((expr1 * expr1 * expr387 * expr369) + (expr1 * expr1 * expr386 *
      expr373) + (expr1 * expr13 * expr387 * expr375) + (expr1 * expr13 * expr386 * expr379) + (expr1 * expr1 * expr387
      * expr381) + (expr1 * expr1 * expr386 * expr385));
    VolumeIntegral.dg_volume_integral_psi_3 := 0;
    VolumeIntegral.dg_volume_integral_psi_4 := ((expr1 * expr1 * expr4 * expr369) + (expr13 * expr1 * expr4 * expr371) +
      (expr1 * expr1 * expr4 * expr373) + (expr1 * expr1 * expr3 * expr381) + (expr13 * expr1 * expr3 * expr383) +
      (expr1 * expr1 * expr3 * expr385));
    VolumeIntegral.dg_volume_integral_psi_5 := ((expr1 * expr1 * expr387 * expr4 * expr369) + (expr1 * expr1 * expr386 *
      expr4 * expr373) + (expr1 * expr1 * expr387 * expr3 * expr381) + (expr1 * expr1 * expr386 * expr3 * expr385));
    VolumeIntegral.dg_volume_integral_psi_6 := 0;
    VolumeIntegral.dg_volume_integral_psi_7 := ((expr1 * expr1 * (2 / 5 : R) * expr369) + (expr13 * expr1 * (2 / 5 : R)
      * expr371) + (expr1 * expr1 * (2 / 5 : R) * expr373) + (expr1 * expr13 * (-1 / 2 : R) * expr375) + (expr13 *
      expr13 * (-1 / 2 : R) * expr377) + (expr1 * expr13 * (-1 / 2 : R) * expr379) + (expr1 * expr1 * (2 / 5 : R) *
      expr381) + (expr13 * expr1 * (2 / 5 : R) * expr383) + (expr1 * expr1 * (2 / 5 : R) * expr385));
    VolumeIntegral.dg_volume_integral_psi_8 := ((expr1 * expr1 * expr387 * (2 / 5 : R) * expr369) + (expr1 * expr1 *
      expr386 * (2 / 5 : R) * expr373) + (expr1 * expr13 * expr387 * (-1 / 2 : R) * expr375) + (expr1 * expr13 * expr386
      * (-1 / 2 : R) * expr379) + (expr1 * expr1 * expr387 * (2 / 5 : R) * expr381) + (expr1 * expr1 * expr386 * (2 / 5
      : R) * expr385));
    VolumeIntegral.dg_volume_integral_alpha_0 := 0;
    VolumeIntegral.dg_volume_integral_alpha_1 := 0;
    VolumeIntegral.dg_volume_integral_alpha_2 := 0;
    VolumeIntegral.dg_volume_integral_alpha_3 := 0;
    VolumeIntegral.dg_volume_integral_alpha_4 := 0;
    VolumeIntegral.dg_volume_integral_alpha_5 := 0;
    VolumeIntegral.dg_volume_integral_alpha_6 := 0;
    VolumeIntegral.dg_volume_integral_alpha_7 := 0;
    VolumeIntegral.dg_volume_integral_alpha_8 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_0 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_1 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_2 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_3 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_4 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_5 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_6 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_7 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_8 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_0 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_1 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_2 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_3 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_4 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_5 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_6 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_7 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_8 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_0 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_1 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_2 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_3 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_4 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_5 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_6 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_7 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_8 := 0;
  |}.

Definition yVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Dx_0 := U_DG.(ModalState.dg_state_Dx_0) in
  let Dx_1 := U_DG.(ModalState.dg_state_Dx_1) in
  let Dx_2 := U_DG.(ModalState.dg_state_Dx_2) in
  let Dx_3 := U_DG.(ModalState.dg_state_Dx_3) in
  let Dx_4 := U_DG.(ModalState.dg_state_Dx_4) in
  let Dx_5 := U_DG.(ModalState.dg_state_Dx_5) in
  let Dx_6 := U_DG.(ModalState.dg_state_Dx_6) in
  let Dx_7 := U_DG.(ModalState.dg_state_Dx_7) in
  let Dx_8 := U_DG.(ModalState.dg_state_Dx_8) in
  let Dy_0 := U_DG.(ModalState.dg_state_Dy_0) in
  let Dy_1 := U_DG.(ModalState.dg_state_Dy_1) in
  let Dy_2 := U_DG.(ModalState.dg_state_Dy_2) in
  let Dy_3 := U_DG.(ModalState.dg_state_Dy_3) in
  let Dy_4 := U_DG.(ModalState.dg_state_Dy_4) in
  let Dy_5 := U_DG.(ModalState.dg_state_Dy_5) in
  let Dy_6 := U_DG.(ModalState.dg_state_Dy_6) in
  let Dy_7 := U_DG.(ModalState.dg_state_Dy_7) in
  let Dy_8 := U_DG.(ModalState.dg_state_Dy_8) in
  let Dz_0 := U_DG.(ModalState.dg_state_Dz_0) in
  let Dz_1 := U_DG.(ModalState.dg_state_Dz_1) in
  let Dz_2 := U_DG.(ModalState.dg_state_Dz_2) in
  let Dz_3 := U_DG.(ModalState.dg_state_Dz_3) in
  let Dz_4 := U_DG.(ModalState.dg_state_Dz_4) in
  let Dz_5 := U_DG.(ModalState.dg_state_Dz_5) in
  let Dz_6 := U_DG.(ModalState.dg_state_Dz_6) in
  let Dz_7 := U_DG.(ModalState.dg_state_Dz_7) in
  let Dz_8 := U_DG.(ModalState.dg_state_Dz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let alpha_0 := U_DG.(ModalState.dg_state_alpha_0) in
  let alpha_1 := U_DG.(ModalState.dg_state_alpha_1) in
  let alpha_2 := U_DG.(ModalState.dg_state_alpha_2) in
  let alpha_3 := U_DG.(ModalState.dg_state_alpha_3) in
  let alpha_4 := U_DG.(ModalState.dg_state_alpha_4) in
  let alpha_5 := U_DG.(ModalState.dg_state_alpha_5) in
  let alpha_6 := U_DG.(ModalState.dg_state_alpha_6) in
  let alpha_7 := U_DG.(ModalState.dg_state_alpha_7) in
  let alpha_8 := U_DG.(ModalState.dg_state_alpha_8) in
  let beta_x_0 := U_DG.(ModalState.dg_state_beta_x_0) in
  let beta_x_1 := U_DG.(ModalState.dg_state_beta_x_1) in
  let beta_x_2 := U_DG.(ModalState.dg_state_beta_x_2) in
  let beta_x_3 := U_DG.(ModalState.dg_state_beta_x_3) in
  let beta_x_4 := U_DG.(ModalState.dg_state_beta_x_4) in
  let beta_x_5 := U_DG.(ModalState.dg_state_beta_x_5) in
  let beta_x_6 := U_DG.(ModalState.dg_state_beta_x_6) in
  let beta_x_7 := U_DG.(ModalState.dg_state_beta_x_7) in
  let beta_x_8 := U_DG.(ModalState.dg_state_beta_x_8) in
  let beta_y_0 := U_DG.(ModalState.dg_state_beta_y_0) in
  let beta_y_1 := U_DG.(ModalState.dg_state_beta_y_1) in
  let beta_y_2 := U_DG.(ModalState.dg_state_beta_y_2) in
  let beta_y_3 := U_DG.(ModalState.dg_state_beta_y_3) in
  let beta_y_4 := U_DG.(ModalState.dg_state_beta_y_4) in
  let beta_y_5 := U_DG.(ModalState.dg_state_beta_y_5) in
  let beta_y_6 := U_DG.(ModalState.dg_state_beta_y_6) in
  let beta_y_7 := U_DG.(ModalState.dg_state_beta_y_7) in
  let beta_y_8 := U_DG.(ModalState.dg_state_beta_y_8) in
  let beta_z_0 := U_DG.(ModalState.dg_state_beta_z_0) in
  let beta_z_1 := U_DG.(ModalState.dg_state_beta_z_1) in
  let beta_z_2 := U_DG.(ModalState.dg_state_beta_z_2) in
  let beta_z_3 := U_DG.(ModalState.dg_state_beta_z_3) in
  let beta_z_4 := U_DG.(ModalState.dg_state_beta_z_4) in
  let beta_z_5 := U_DG.(ModalState.dg_state_beta_z_5) in
  let beta_z_6 := U_DG.(ModalState.dg_state_beta_z_6) in
  let beta_z_7 := U_DG.(ModalState.dg_state_beta_z_7) in
  let beta_z_8 := U_DG.(ModalState.dg_state_beta_z_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let expr1 := (5 / 9) in
  let expr2 := (c * c) in
  let expr3 := (sqrt (3 / 5)) in
  let expr4 := (-(expr3)) in
  let expr5 := (expr4 * phi_1) in
  let expr6 := ((2 / 5 : R) * phi_2) in
  let expr7 := (expr4 * phi_3) in
  let expr8 := ((2 / 5 : R) * expr4 * phi_5) in
  let expr9 := ((2 / 5 : R) * phi_6) in
  let expr10 := (expr4 * (2 / 5 : R) * phi_7) in
  let expr11 := ((2 / 5 : R) * (2 / 5 : R) * phi_8) in
  let expr12 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr7 + (expr4 * expr4 * phi_4) + expr8 + expr9 + expr10 +
    expr11))) in
  let expr13 := (8 / 9) in
  let expr14 := ((-1 / 2 : R) * phi_2) in
  let expr15 := ((-1 / 2 : R) * (2 / 5 : R) * phi_8) in
  let expr16 := (expr2 * (chi * (phi_0 + expr14 + expr7 + ((-1 / 2 : R) * expr4 * phi_5) + expr9 + expr15))) in
  let expr17 := (expr3 * phi_1) in
  let expr18 := (expr3 * (2 / 5 : R) * phi_7) in
  let expr19 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr7 + (expr3 * expr4 * phi_4) + expr8 + expr9 + expr18 +
    expr11))) in
  let expr20 := ((-1 / 2 : R) * phi_6) in
  let expr21 := ((2 / 5 : R) * (-1 / 2 : R) * phi_8) in
  let expr22 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr20 + (expr4 * (-1 / 2 : R) * phi_7) + expr21))) in
  let expr23 := (expr2 * (chi * (phi_0 + expr14 + expr20 + ((-1 / 2 : R) * (-1 / 2 : R) * phi_8)))) in
  let expr24 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr20 + (expr3 * (-1 / 2 : R) * phi_7) + expr21))) in
  let expr25 := (expr3 * phi_3) in
  let expr26 := ((2 / 5 : R) * expr3 * phi_5) in
  let expr27 := (expr2 * (chi * (phi_0 + expr5 + expr6 + expr25 + (expr4 * expr3 * phi_4) + expr26 + expr9 + expr10 +
    expr11))) in
  let expr28 := (expr2 * (chi * (phi_0 + expr14 + expr25 + ((-1 / 2 : R) * expr3 * phi_5) + expr9 + expr15))) in
  let expr29 := (expr2 * (chi * (phi_0 + expr17 + expr6 + expr25 + (expr3 * expr3 * phi_4) + expr26 + expr9 + expr18 +
    expr11))) in
  let expr30 := ((expr1 * expr1 * expr12) + (expr13 * expr1 * expr16) + (expr1 * expr1 * expr19) + (expr1 * expr13 *
    expr22) + (expr13 * expr13 * expr23) + (expr1 * expr13 * expr24) + (expr1 * expr1 * expr27) + (expr13 * expr1 *
    expr28) + (expr1 * expr1 * expr29)) in
  let expr31 := (expr4 * alpha_1) in
  let expr32 := ((2 / 5 : R) * alpha_2) in
  let expr33 := (expr4 * alpha_3) in
  let expr34 := ((2 / 5 : R) * expr4 * alpha_5) in
  let expr35 := ((2 / 5 : R) * alpha_6) in
  let expr36 := (expr4 * (2 / 5 : R) * alpha_7) in
  let expr37 := ((2 / 5 : R) * (2 / 5 : R) * alpha_8) in
  let expr38 := (alpha_0 + expr31 + expr32 + expr33 + (expr4 * expr4 * alpha_4) + expr34 + expr35 + expr36 + expr37) in
  let expr39 := (expr4 * Bz_1) in
  let expr40 := ((2 / 5 : R) * Bz_2) in
  let expr41 := (expr4 * Bz_3) in
  let expr42 := ((2 / 5 : R) * expr4 * Bz_5) in
  let expr43 := ((2 / 5 : R) * Bz_6) in
  let expr44 := (expr4 * (2 / 5 : R) * Bz_7) in
  let expr45 := ((2 / 5 : R) * (2 / 5 : R) * Bz_8) in
  let expr46 := (Bz_0 + expr39 + expr40 + expr41 + (expr4 * expr4 * Bz_4) + expr42 + expr43 + expr44 + expr45) in
  let expr47 := (expr4 * beta_x_1) in
  let expr48 := ((2 / 5 : R) * beta_x_2) in
  let expr49 := (expr4 * beta_x_3) in
  let expr50 := ((2 / 5 : R) * expr4 * beta_x_5) in
  let expr51 := ((2 / 5 : R) * beta_x_6) in
  let expr52 := (expr4 * (2 / 5 : R) * beta_x_7) in
  let expr53 := ((2 / 5 : R) * (2 / 5 : R) * beta_x_8) in
  let expr54 := (beta_x_0 + expr47 + expr48 + expr49 + (expr4 * expr4 * beta_x_4) + expr50 + expr51 + expr52 + expr53)
    in
  let expr55 := (expr4 * Dy_1) in
  let expr56 := ((2 / 5 : R) * Dy_2) in
  let expr57 := (expr4 * Dy_3) in
  let expr58 := ((2 / 5 : R) * expr4 * Dy_5) in
  let expr59 := ((2 / 5 : R) * Dy_6) in
  let expr60 := (expr4 * (2 / 5 : R) * Dy_7) in
  let expr61 := ((2 / 5 : R) * (2 / 5 : R) * Dy_8) in
  let expr62 := (Dy_0 + expr55 + expr56 + expr57 + (expr4 * expr4 * Dy_4) + expr58 + expr59 + expr60 + expr61) in
  let expr63 := (expr4 * beta_y_1) in
  let expr64 := ((2 / 5 : R) * beta_y_2) in
  let expr65 := (expr4 * beta_y_3) in
  let expr66 := ((2 / 5 : R) * expr4 * beta_y_5) in
  let expr67 := ((2 / 5 : R) * beta_y_6) in
  let expr68 := (expr4 * (2 / 5 : R) * beta_y_7) in
  let expr69 := ((2 / 5 : R) * (2 / 5 : R) * beta_y_8) in
  let expr70 := (beta_y_0 + expr63 + expr64 + expr65 + (expr4 * expr4 * beta_y_4) + expr66 + expr67 + expr68 + expr69)
    in
  let expr71 := (expr4 * Dx_1) in
  let expr72 := ((2 / 5 : R) * Dx_2) in
  let expr73 := (expr4 * Dx_3) in
  let expr74 := ((2 / 5 : R) * expr4 * Dx_5) in
  let expr75 := ((2 / 5 : R) * Dx_6) in
  let expr76 := (expr4 * (2 / 5 : R) * Dx_7) in
  let expr77 := ((2 / 5 : R) * (2 / 5 : R) * Dx_8) in
  let expr78 := (Dx_0 + expr71 + expr72 + expr73 + (expr4 * expr4 * Dx_4) + expr74 + expr75 + expr76 + expr77) in
  let expr79 := (expr2 * ((expr38 * expr46) - ((expr54 * expr62) - (expr70 * expr78)))) in
  let expr80 := ((-1 / 2 : R) * alpha_2) in
  let expr81 := ((-1 / 2 : R) * (2 / 5 : R) * alpha_8) in
  let expr82 := (alpha_0 + expr80 + expr33 + ((-1 / 2 : R) * expr4 * alpha_5) + expr35 + expr81) in
  let expr83 := ((-1 / 2 : R) * Bz_2) in
  let expr84 := ((-1 / 2 : R) * (2 / 5 : R) * Bz_8) in
  let expr85 := (Bz_0 + expr83 + expr41 + ((-1 / 2 : R) * expr4 * Bz_5) + expr43 + expr84) in
  let expr86 := ((-1 / 2 : R) * beta_x_2) in
  let expr87 := ((-1 / 2 : R) * (2 / 5 : R) * beta_x_8) in
  let expr88 := (beta_x_0 + expr86 + expr49 + ((-1 / 2 : R) * expr4 * beta_x_5) + expr51 + expr87) in
  let expr89 := ((-1 / 2 : R) * Dy_2) in
  let expr90 := ((-1 / 2 : R) * (2 / 5 : R) * Dy_8) in
  let expr91 := (Dy_0 + expr89 + expr57 + ((-1 / 2 : R) * expr4 * Dy_5) + expr59 + expr90) in
  let expr92 := ((-1 / 2 : R) * beta_y_2) in
  let expr93 := ((-1 / 2 : R) * (2 / 5 : R) * beta_y_8) in
  let expr94 := (beta_y_0 + expr92 + expr65 + ((-1 / 2 : R) * expr4 * beta_y_5) + expr67 + expr93) in
  let expr95 := ((-1 / 2 : R) * Dx_2) in
  let expr96 := ((-1 / 2 : R) * (2 / 5 : R) * Dx_8) in
  let expr97 := (Dx_0 + expr95 + expr73 + ((-1 / 2 : R) * expr4 * Dx_5) + expr75 + expr96) in
  let expr98 := (expr2 * ((expr82 * expr85) - ((expr88 * expr91) - (expr94 * expr97)))) in
  let expr99 := (expr3 * alpha_1) in
  let expr100 := (expr3 * (2 / 5 : R) * alpha_7) in
  let expr101 := (alpha_0 + expr99 + expr32 + expr33 + (expr3 * expr4 * alpha_4) + expr34 + expr35 + expr100 + expr37)
    in
  let expr102 := (expr3 * Bz_1) in
  let expr103 := (expr3 * (2 / 5 : R) * Bz_7) in
  let expr104 := (Bz_0 + expr102 + expr40 + expr41 + (expr3 * expr4 * Bz_4) + expr42 + expr43 + expr103 + expr45) in
  let expr105 := (expr3 * beta_x_1) in
  let expr106 := (expr3 * (2 / 5 : R) * beta_x_7) in
  let expr107 := (beta_x_0 + expr105 + expr48 + expr49 + (expr3 * expr4 * beta_x_4) + expr50 + expr51 + expr106 +
    expr53) in
  let expr108 := (expr3 * Dy_1) in
  let expr109 := (expr3 * (2 / 5 : R) * Dy_7) in
  let expr110 := (Dy_0 + expr108 + expr56 + expr57 + (expr3 * expr4 * Dy_4) + expr58 + expr59 + expr109 + expr61) in
  let expr111 := (expr3 * beta_y_1) in
  let expr112 := (expr3 * (2 / 5 : R) * beta_y_7) in
  let expr113 := (beta_y_0 + expr111 + expr64 + expr65 + (expr3 * expr4 * beta_y_4) + expr66 + expr67 + expr112 +
    expr69) in
  let expr114 := (expr3 * Dx_1) in
  let expr115 := (expr3 * (2 / 5 : R) * Dx_7) in
  let expr116 := (Dx_0 + expr114 + expr72 + expr73 + (expr3 * expr4 * Dx_4) + expr74 + expr75 + expr115 + expr77) in
  let expr117 := (expr2 * ((expr101 * expr104) - ((expr107 * expr110) - (expr113 * expr116)))) in
  let expr118 := ((-1 / 2 : R) * alpha_6) in
  let expr119 := ((2 / 5 : R) * (-1 / 2 : R) * alpha_8) in
  let expr120 := (alpha_0 + expr31 + expr32 + expr118 + (expr4 * (-1 / 2 : R) * alpha_7) + expr119) in
  let expr121 := ((-1 / 2 : R) * Bz_6) in
  let expr122 := ((2 / 5 : R) * (-1 / 2 : R) * Bz_8) in
  let expr123 := (Bz_0 + expr39 + expr40 + expr121 + (expr4 * (-1 / 2 : R) * Bz_7) + expr122) in
  let expr124 := ((-1 / 2 : R) * beta_x_6) in
  let expr125 := ((2 / 5 : R) * (-1 / 2 : R) * beta_x_8) in
  let expr126 := (beta_x_0 + expr47 + expr48 + expr124 + (expr4 * (-1 / 2 : R) * beta_x_7) + expr125) in
  let expr127 := ((-1 / 2 : R) * Dy_6) in
  let expr128 := ((2 / 5 : R) * (-1 / 2 : R) * Dy_8) in
  let expr129 := (Dy_0 + expr55 + expr56 + expr127 + (expr4 * (-1 / 2 : R) * Dy_7) + expr128) in
  let expr130 := ((-1 / 2 : R) * beta_y_6) in
  let expr131 := ((2 / 5 : R) * (-1 / 2 : R) * beta_y_8) in
  let expr132 := (beta_y_0 + expr63 + expr64 + expr130 + (expr4 * (-1 / 2 : R) * beta_y_7) + expr131) in
  let expr133 := ((-1 / 2 : R) * Dx_6) in
  let expr134 := ((2 / 5 : R) * (-1 / 2 : R) * Dx_8) in
  let expr135 := (Dx_0 + expr71 + expr72 + expr133 + (expr4 * (-1 / 2 : R) * Dx_7) + expr134) in
  let expr136 := (expr2 * ((expr120 * expr123) - ((expr126 * expr129) - (expr132 * expr135)))) in
  let expr137 := (alpha_0 + expr80 + expr118 + ((-1 / 2 : R) * (-1 / 2 : R) * alpha_8)) in
  let expr138 := (Bz_0 + expr83 + expr121 + ((-1 / 2 : R) * (-1 / 2 : R) * Bz_8)) in
  let expr139 := (beta_x_0 + expr86 + expr124 + ((-1 / 2 : R) * (-1 / 2 : R) * beta_x_8)) in
  let expr140 := (Dy_0 + expr89 + expr127 + ((-1 / 2 : R) * (-1 / 2 : R) * Dy_8)) in
  let expr141 := (beta_y_0 + expr92 + expr130 + ((-1 / 2 : R) * (-1 / 2 : R) * beta_y_8)) in
  let expr142 := (Dx_0 + expr95 + expr133 + ((-1 / 2 : R) * (-1 / 2 : R) * Dx_8)) in
  let expr143 := (expr2 * ((expr137 * expr138) - ((expr139 * expr140) - (expr141 * expr142)))) in
  let expr144 := (alpha_0 + expr99 + expr32 + expr118 + (expr3 * (-1 / 2 : R) * alpha_7) + expr119) in
  let expr145 := (Bz_0 + expr102 + expr40 + expr121 + (expr3 * (-1 / 2 : R) * Bz_7) + expr122) in
  let expr146 := (beta_x_0 + expr105 + expr48 + expr124 + (expr3 * (-1 / 2 : R) * beta_x_7) + expr125) in
  let expr147 := (Dy_0 + expr108 + expr56 + expr127 + (expr3 * (-1 / 2 : R) * Dy_7) + expr128) in
  let expr148 := (beta_y_0 + expr111 + expr64 + expr130 + (expr3 * (-1 / 2 : R) * beta_y_7) + expr131) in
  let expr149 := (Dx_0 + expr114 + expr72 + expr133 + (expr3 * (-1 / 2 : R) * Dx_7) + expr134) in
  let expr150 := (expr2 * ((expr144 * expr145) - ((expr146 * expr147) - (expr148 * expr149)))) in
  let expr151 := (expr3 * alpha_3) in
  let expr152 := ((2 / 5 : R) * expr3 * alpha_5) in
  let expr153 := (alpha_0 + expr31 + expr32 + expr151 + (expr4 * expr3 * alpha_4) + expr152 + expr35 + expr36 + expr37)
    in
  let expr154 := (expr3 * Bz_3) in
  let expr155 := ((2 / 5 : R) * expr3 * Bz_5) in
  let expr156 := (Bz_0 + expr39 + expr40 + expr154 + (expr4 * expr3 * Bz_4) + expr155 + expr43 + expr44 + expr45) in
  let expr157 := (expr3 * beta_x_3) in
  let expr158 := ((2 / 5 : R) * expr3 * beta_x_5) in
  let expr159 := (beta_x_0 + expr47 + expr48 + expr157 + (expr4 * expr3 * beta_x_4) + expr158 + expr51 + expr52 +
    expr53) in
  let expr160 := (expr3 * Dy_3) in
  let expr161 := ((2 / 5 : R) * expr3 * Dy_5) in
  let expr162 := (Dy_0 + expr55 + expr56 + expr160 + (expr4 * expr3 * Dy_4) + expr161 + expr59 + expr60 + expr61) in
  let expr163 := (expr3 * beta_y_3) in
  let expr164 := ((2 / 5 : R) * expr3 * beta_y_5) in
  let expr165 := (beta_y_0 + expr63 + expr64 + expr163 + (expr4 * expr3 * beta_y_4) + expr164 + expr67 + expr68 +
    expr69) in
  let expr166 := (expr3 * Dx_3) in
  let expr167 := ((2 / 5 : R) * expr3 * Dx_5) in
  let expr168 := (Dx_0 + expr71 + expr72 + expr166 + (expr4 * expr3 * Dx_4) + expr167 + expr75 + expr76 + expr77) in
  let expr169 := (expr2 * ((expr153 * expr156) - ((expr159 * expr162) - (expr165 * expr168)))) in
  let expr170 := (alpha_0 + expr80 + expr151 + ((-1 / 2 : R) * expr3 * alpha_5) + expr35 + expr81) in
  let expr171 := (Bz_0 + expr83 + expr154 + ((-1 / 2 : R) * expr3 * Bz_5) + expr43 + expr84) in
  let expr172 := (beta_x_0 + expr86 + expr157 + ((-1 / 2 : R) * expr3 * beta_x_5) + expr51 + expr87) in
  let expr173 := (Dy_0 + expr89 + expr160 + ((-1 / 2 : R) * expr3 * Dy_5) + expr59 + expr90) in
  let expr174 := (beta_y_0 + expr92 + expr163 + ((-1 / 2 : R) * expr3 * beta_y_5) + expr67 + expr93) in
  let expr175 := (Dx_0 + expr95 + expr166 + ((-1 / 2 : R) * expr3 * Dx_5) + expr75 + expr96) in
  let expr176 := (expr2 * ((expr170 * expr171) - ((expr172 * expr173) - (expr174 * expr175)))) in
  let expr177 := (alpha_0 + expr99 + expr32 + expr151 + (expr3 * expr3 * alpha_4) + expr152 + expr35 + expr100 + expr37)
    in
  let expr178 := (Bz_0 + expr102 + expr40 + expr154 + (expr3 * expr3 * Bz_4) + expr155 + expr43 + expr103 + expr45) in
  let expr179 := (beta_x_0 + expr105 + expr48 + expr157 + (expr3 * expr3 * beta_x_4) + expr158 + expr51 + expr106 +
    expr53) in
  let expr180 := (Dy_0 + expr108 + expr56 + expr160 + (expr3 * expr3 * Dy_4) + expr161 + expr59 + expr109 + expr61) in
  let expr181 := (beta_y_0 + expr111 + expr64 + expr163 + (expr3 * expr3 * beta_y_4) + expr164 + expr67 + expr112 +
    expr69) in
  let expr182 := (Dx_0 + expr114 + expr72 + expr166 + (expr3 * expr3 * Dx_4) + expr167 + expr75 + expr115 + expr77) in
  let expr183 := (expr2 * ((expr177 * expr178) - ((expr179 * expr180) - (expr181 * expr182)))) in
  let expr184 := (expr4 * By_1) in
  let expr185 := ((2 / 5 : R) * By_2) in
  let expr186 := (expr4 * By_3) in
  let expr187 := ((2 / 5 : R) * expr4 * By_5) in
  let expr188 := ((2 / 5 : R) * By_6) in
  let expr189 := (expr4 * (2 / 5 : R) * By_7) in
  let expr190 := ((2 / 5 : R) * (2 / 5 : R) * By_8) in
  let expr191 := (By_0 + expr184 + expr185 + expr186 + (expr4 * expr4 * By_4) + expr187 + expr188 + expr189 + expr190)
    in
  let expr192 := (expr4 * Dz_1) in
  let expr193 := ((2 / 5 : R) * Dz_2) in
  let expr194 := (expr4 * Dz_3) in
  let expr195 := ((2 / 5 : R) * expr4 * Dz_5) in
  let expr196 := ((2 / 5 : R) * Dz_6) in
  let expr197 := (expr4 * (2 / 5 : R) * Dz_7) in
  let expr198 := ((2 / 5 : R) * (2 / 5 : R) * Dz_8) in
  let expr199 := (Dz_0 + expr192 + expr193 + expr194 + (expr4 * expr4 * Dz_4) + expr195 + expr196 + expr197 + expr198)
    in
  let expr200 := (expr4 * beta_z_1) in
  let expr201 := ((2 / 5 : R) * beta_z_2) in
  let expr202 := (expr4 * beta_z_3) in
  let expr203 := ((2 / 5 : R) * expr4 * beta_z_5) in
  let expr204 := ((2 / 5 : R) * beta_z_6) in
  let expr205 := (expr4 * (2 / 5 : R) * beta_z_7) in
  let expr206 := ((2 / 5 : R) * (2 / 5 : R) * beta_z_8) in
  let expr207 := (beta_z_0 + expr200 + expr201 + expr202 + (expr4 * expr4 * beta_z_4) + expr203 + expr204 + expr205 +
    expr206) in
  let expr208 := ((expr38 * expr191) + (-(((expr54 * expr199) - (expr207 * expr78))))) in
  let expr209 := (-((expr2 * expr208))) in
  let expr210 := ((-1 / 2 : R) * By_2) in
  let expr211 := ((-1 / 2 : R) * (2 / 5 : R) * By_8) in
  let expr212 := (By_0 + expr210 + expr186 + ((-1 / 2 : R) * expr4 * By_5) + expr188 + expr211) in
  let expr213 := ((-1 / 2 : R) * Dz_2) in
  let expr214 := ((-1 / 2 : R) * (2 / 5 : R) * Dz_8) in
  let expr215 := (Dz_0 + expr213 + expr194 + ((-1 / 2 : R) * expr4 * Dz_5) + expr196 + expr214) in
  let expr216 := ((-1 / 2 : R) * beta_z_2) in
  let expr217 := ((-1 / 2 : R) * (2 / 5 : R) * beta_z_8) in
  let expr218 := (beta_z_0 + expr216 + expr202 + ((-1 / 2 : R) * expr4 * beta_z_5) + expr204 + expr217) in
  let expr219 := ((expr82 * expr212) + (-(((expr88 * expr215) - (expr218 * expr97))))) in
  let expr220 := (-((expr2 * expr219))) in
  let expr221 := (expr3 * By_1) in
  let expr222 := (expr3 * (2 / 5 : R) * By_7) in
  let expr223 := (By_0 + expr221 + expr185 + expr186 + (expr3 * expr4 * By_4) + expr187 + expr188 + expr222 + expr190)
    in
  let expr224 := (expr3 * Dz_1) in
  let expr225 := (expr3 * (2 / 5 : R) * Dz_7) in
  let expr226 := (Dz_0 + expr224 + expr193 + expr194 + (expr3 * expr4 * Dz_4) + expr195 + expr196 + expr225 + expr198)
    in
  let expr227 := (expr3 * beta_z_1) in
  let expr228 := (expr3 * (2 / 5 : R) * beta_z_7) in
  let expr229 := (beta_z_0 + expr227 + expr201 + expr202 + (expr3 * expr4 * beta_z_4) + expr203 + expr204 + expr228 +
    expr206) in
  let expr230 := ((expr101 * expr223) + (-(((expr107 * expr226) - (expr229 * expr116))))) in
  let expr231 := (-((expr2 * expr230))) in
  let expr232 := ((-1 / 2 : R) * By_6) in
  let expr233 := ((2 / 5 : R) * (-1 / 2 : R) * By_8) in
  let expr234 := (By_0 + expr184 + expr185 + expr232 + (expr4 * (-1 / 2 : R) * By_7) + expr233) in
  let expr235 := ((-1 / 2 : R) * Dz_6) in
  let expr236 := ((2 / 5 : R) * (-1 / 2 : R) * Dz_8) in
  let expr237 := (Dz_0 + expr192 + expr193 + expr235 + (expr4 * (-1 / 2 : R) * Dz_7) + expr236) in
  let expr238 := ((-1 / 2 : R) * beta_z_6) in
  let expr239 := ((2 / 5 : R) * (-1 / 2 : R) * beta_z_8) in
  let expr240 := (beta_z_0 + expr200 + expr201 + expr238 + (expr4 * (-1 / 2 : R) * beta_z_7) + expr239) in
  let expr241 := ((expr120 * expr234) + (-(((expr126 * expr237) - (expr240 * expr135))))) in
  let expr242 := (-((expr2 * expr241))) in
  let expr243 := (By_0 + expr210 + expr232 + ((-1 / 2 : R) * (-1 / 2 : R) * By_8)) in
  let expr244 := (Dz_0 + expr213 + expr235 + ((-1 / 2 : R) * (-1 / 2 : R) * Dz_8)) in
  let expr245 := (beta_z_0 + expr216 + expr238 + ((-1 / 2 : R) * (-1 / 2 : R) * beta_z_8)) in
  let expr246 := ((expr137 * expr243) + (-(((expr139 * expr244) - (expr245 * expr142))))) in
  let expr247 := (-((expr2 * expr246))) in
  let expr248 := (By_0 + expr221 + expr185 + expr232 + (expr3 * (-1 / 2 : R) * By_7) + expr233) in
  let expr249 := (Dz_0 + expr224 + expr193 + expr235 + (expr3 * (-1 / 2 : R) * Dz_7) + expr236) in
  let expr250 := (beta_z_0 + expr227 + expr201 + expr238 + (expr3 * (-1 / 2 : R) * beta_z_7) + expr239) in
  let expr251 := ((expr144 * expr248) + (-(((expr146 * expr249) - (expr250 * expr149))))) in
  let expr252 := (-((expr2 * expr251))) in
  let expr253 := (expr3 * By_3) in
  let expr254 := ((2 / 5 : R) * expr3 * By_5) in
  let expr255 := (By_0 + expr184 + expr185 + expr253 + (expr4 * expr3 * By_4) + expr254 + expr188 + expr189 + expr190)
    in
  let expr256 := (expr3 * Dz_3) in
  let expr257 := ((2 / 5 : R) * expr3 * Dz_5) in
  let expr258 := (Dz_0 + expr192 + expr193 + expr256 + (expr4 * expr3 * Dz_4) + expr257 + expr196 + expr197 + expr198)
    in
  let expr259 := (expr3 * beta_z_3) in
  let expr260 := ((2 / 5 : R) * expr3 * beta_z_5) in
  let expr261 := (beta_z_0 + expr200 + expr201 + expr259 + (expr4 * expr3 * beta_z_4) + expr260 + expr204 + expr205 +
    expr206) in
  let expr262 := ((expr153 * expr255) + (-(((expr159 * expr258) - (expr261 * expr168))))) in
  let expr263 := (-((expr2 * expr262))) in
  let expr264 := (By_0 + expr210 + expr253 + ((-1 / 2 : R) * expr3 * By_5) + expr188 + expr211) in
  let expr265 := (Dz_0 + expr213 + expr256 + ((-1 / 2 : R) * expr3 * Dz_5) + expr196 + expr214) in
  let expr266 := (beta_z_0 + expr216 + expr259 + ((-1 / 2 : R) * expr3 * beta_z_5) + expr204 + expr217) in
  let expr267 := ((expr170 * expr264) + (-(((expr172 * expr265) - (expr266 * expr175))))) in
  let expr268 := (-((expr2 * expr267))) in
  let expr269 := (By_0 + expr221 + expr185 + expr253 + (expr3 * expr3 * By_4) + expr254 + expr188 + expr222 + expr190)
    in
  let expr270 := (Dz_0 + expr224 + expr193 + expr256 + (expr3 * expr3 * Dz_4) + expr257 + expr196 + expr225 + expr198)
    in
  let expr271 := (beta_z_0 + expr227 + expr201 + expr259 + (expr3 * expr3 * beta_z_4) + expr260 + expr204 + expr228 +
    expr206) in
  let expr272 := ((expr177 * expr269) + (-(((expr179 * expr270) - (expr271 * expr182))))) in
  let expr273 := (-((expr2 * expr272))) in
  let expr274 := (expr4 * psi_1) in
  let expr275 := ((2 / 5 : R) * psi_2) in
  let expr276 := (expr4 * psi_3) in
  let expr277 := ((2 / 5 : R) * expr4 * psi_5) in
  let expr278 := ((2 / 5 : R) * psi_6) in
  let expr279 := (expr4 * (2 / 5 : R) * psi_7) in
  let expr280 := ((2 / 5 : R) * (2 / 5 : R) * psi_8) in
  let expr281 := (gamma * (psi_0 + expr274 + expr275 + expr276 + (expr4 * expr4 * psi_4) + expr277 + expr278 + expr279 +
    expr280)) in
  let expr282 := ((-1 / 2 : R) * psi_2) in
  let expr283 := ((-1 / 2 : R) * (2 / 5 : R) * psi_8) in
  let expr284 := (gamma * (psi_0 + expr282 + expr276 + ((-1 / 2 : R) * expr4 * psi_5) + expr278 + expr283)) in
  let expr285 := (expr3 * psi_1) in
  let expr286 := (expr3 * (2 / 5 : R) * psi_7) in
  let expr287 := (gamma * (psi_0 + expr285 + expr275 + expr276 + (expr3 * expr4 * psi_4) + expr277 + expr278 + expr286 +
    expr280)) in
  let expr288 := ((-1 / 2 : R) * psi_6) in
  let expr289 := ((2 / 5 : R) * (-1 / 2 : R) * psi_8) in
  let expr290 := (gamma * (psi_0 + expr274 + expr275 + expr288 + (expr4 * (-1 / 2 : R) * psi_7) + expr289)) in
  let expr291 := (gamma * (psi_0 + expr282 + expr288 + ((-1 / 2 : R) * (-1 / 2 : R) * psi_8))) in
  let expr292 := (gamma * (psi_0 + expr285 + expr275 + expr288 + (expr3 * (-1 / 2 : R) * psi_7) + expr289)) in
  let expr293 := (expr3 * psi_3) in
  let expr294 := ((2 / 5 : R) * expr3 * psi_5) in
  let expr295 := (gamma * (psi_0 + expr274 + expr275 + expr293 + (expr4 * expr3 * psi_4) + expr294 + expr278 + expr279 +
    expr280)) in
  let expr296 := (gamma * (psi_0 + expr282 + expr293 + ((-1 / 2 : R) * expr3 * psi_5) + expr278 + expr283)) in
  let expr297 := (gamma * (psi_0 + expr285 + expr275 + expr293 + (expr3 * expr3 * psi_4) + expr294 + expr278 + expr286 +
    expr280)) in
  let expr298 := ((expr1 * expr1 * expr281) + (expr13 * expr1 * expr284) + (expr1 * expr1 * expr287) + (expr1 * expr13 *
    expr290) + (expr13 * expr13 * expr291) + (expr1 * expr13 * expr292) + (expr1 * expr1 * expr295) + (expr13 * expr1 *
    expr296) + (expr1 * expr1 * expr297)) in
  let expr299 := (expr4 * Bx_1) in
  let expr300 := ((2 / 5 : R) * Bx_2) in
  let expr301 := (expr4 * Bx_3) in
  let expr302 := ((2 / 5 : R) * expr4 * Bx_5) in
  let expr303 := ((2 / 5 : R) * Bx_6) in
  let expr304 := (expr4 * (2 / 5 : R) * Bx_7) in
  let expr305 := ((2 / 5 : R) * (2 / 5 : R) * Bx_8) in
  let expr306 := (Bx_0 + expr299 + expr300 + expr301 + (expr4 * expr4 * Bx_4) + expr302 + expr303 + expr304 + expr305)
    in
  let expr307 := ((expr38 * expr199) + (-(((expr54 * expr191) - (expr70 * expr306))))) in
  let expr308 := (-(expr307)) in
  let expr309 := ((-1 / 2 : R) * Bx_2) in
  let expr310 := ((-1 / 2 : R) * (2 / 5 : R) * Bx_8) in
  let expr311 := (Bx_0 + expr309 + expr301 + ((-1 / 2 : R) * expr4 * Bx_5) + expr303 + expr310) in
  let expr312 := ((expr82 * expr215) + (-(((expr88 * expr212) - (expr94 * expr311))))) in
  let expr313 := (-(expr312)) in
  let expr314 := (expr3 * Bx_1) in
  let expr315 := (expr3 * (2 / 5 : R) * Bx_7) in
  let expr316 := (Bx_0 + expr314 + expr300 + expr301 + (expr3 * expr4 * Bx_4) + expr302 + expr303 + expr315 + expr305)
    in
  let expr317 := ((expr101 * expr226) + (-(((expr107 * expr223) - (expr113 * expr316))))) in
  let expr318 := (-(expr317)) in
  let expr319 := ((-1 / 2 : R) * Bx_6) in
  let expr320 := ((2 / 5 : R) * (-1 / 2 : R) * Bx_8) in
  let expr321 := (Bx_0 + expr299 + expr300 + expr319 + (expr4 * (-1 / 2 : R) * Bx_7) + expr320) in
  let expr322 := ((expr120 * expr237) + (-(((expr126 * expr234) - (expr132 * expr321))))) in
  let expr323 := (-(expr322)) in
  let expr324 := (Bx_0 + expr309 + expr319 + ((-1 / 2 : R) * (-1 / 2 : R) * Bx_8)) in
  let expr325 := ((expr137 * expr244) + (-(((expr139 * expr243) - (expr141 * expr324))))) in
  let expr326 := (-(expr325)) in
  let expr327 := (Bx_0 + expr314 + expr300 + expr319 + (expr3 * (-1 / 2 : R) * Bx_7) + expr320) in
  let expr328 := ((expr144 * expr249) + (-(((expr146 * expr248) - (expr148 * expr327))))) in
  let expr329 := (-(expr328)) in
  let expr330 := (expr3 * Bx_3) in
  let expr331 := ((2 / 5 : R) * expr3 * Bx_5) in
  let expr332 := (Bx_0 + expr299 + expr300 + expr330 + (expr4 * expr3 * Bx_4) + expr331 + expr303 + expr304 + expr305)
    in
  let expr333 := ((expr153 * expr258) + (-(((expr159 * expr255) - (expr165 * expr332))))) in
  let expr334 := (-(expr333)) in
  let expr335 := (Bx_0 + expr309 + expr330 + ((-1 / 2 : R) * expr3 * Bx_5) + expr303 + expr310) in
  let expr336 := ((expr170 * expr265) + (-(((expr172 * expr264) - (expr174 * expr335))))) in
  let expr337 := (-(expr336)) in
  let expr338 := (Bx_0 + expr314 + expr300 + expr330 + (expr3 * expr3 * Bx_4) + expr331 + expr303 + expr315 + expr305)
    in
  let expr339 := ((expr177 * expr270) + (-(((expr179 * expr269) - (expr181 * expr338))))) in
  let expr340 := (-(expr339)) in
  let expr341 := ((expr38 * expr62) - ((expr54 * expr46) - (expr207 * expr306))) in
  let expr342 := ((expr82 * expr91) - ((expr88 * expr85) - (expr218 * expr311))) in
  let expr343 := ((expr101 * expr110) - ((expr107 * expr104) - (expr229 * expr316))) in
  let expr344 := ((expr120 * expr129) - ((expr126 * expr123) - (expr240 * expr321))) in
  let expr345 := ((expr137 * expr140) - ((expr139 * expr138) - (expr245 * expr324))) in
  let expr346 := ((expr144 * expr147) - ((expr146 * expr145) - (expr250 * expr327))) in
  let expr347 := ((expr153 * expr162) - ((expr159 * expr156) - (expr261 * expr332))) in
  let expr348 := ((expr170 * expr173) - ((expr172 * expr171) - (expr266 * expr335))) in
  let expr349 := ((expr177 * expr180) - ((expr179 * expr178) - (expr271 * expr338))) in
  let expr350 := ((expr38 * expr78) + (-(((expr70 * expr46) - (expr207 * expr191))))) in
  let expr351 := (chi * expr350) in
  let expr352 := ((expr82 * expr97) + (-(((expr94 * expr85) - (expr218 * expr212))))) in
  let expr353 := (chi * expr352) in
  let expr354 := ((expr101 * expr116) + (-(((expr113 * expr104) - (expr229 * expr223))))) in
  let expr355 := (chi * expr354) in
  let expr356 := ((expr120 * expr135) + (-(((expr132 * expr123) - (expr240 * expr234))))) in
  let expr357 := (chi * expr356) in
  let expr358 := ((expr137 * expr142) + (-(((expr141 * expr138) - (expr245 * expr243))))) in
  let expr359 := (chi * expr358) in
  let expr360 := ((expr144 * expr149) + (-(((expr148 * expr145) - (expr250 * expr248))))) in
  let expr361 := (chi * expr360) in
  let expr362 := ((expr153 * expr168) + (-(((expr165 * expr156) - (expr261 * expr255))))) in
  let expr363 := (chi * expr362) in
  let expr364 := ((expr170 * expr175) + (-(((expr174 * expr171) - (expr266 * expr264))))) in
  let expr365 := (chi * expr364) in
  let expr366 := ((expr177 * expr182) + (-(((expr181 * expr178) - (expr271 * expr269))))) in
  let expr367 := (chi * expr366) in
  let expr368 := ((expr38 * expr306) - ((expr70 * expr199) - (expr207 * expr62))) in
  let expr369 := (expr2 * (gamma * expr368)) in
  let expr370 := ((expr82 * expr311) - ((expr94 * expr215) - (expr218 * expr91))) in
  let expr371 := (expr2 * (gamma * expr370)) in
  let expr372 := ((expr101 * expr316) - ((expr113 * expr226) - (expr229 * expr110))) in
  let expr373 := (expr2 * (gamma * expr372)) in
  let expr374 := ((expr120 * expr321) - ((expr132 * expr237) - (expr240 * expr129))) in
  let expr375 := (expr2 * (gamma * expr374)) in
  let expr376 := ((expr137 * expr324) - ((expr141 * expr244) - (expr245 * expr140))) in
  let expr377 := (expr2 * (gamma * expr376)) in
  let expr378 := ((expr144 * expr327) - ((expr148 * expr249) - (expr250 * expr147))) in
  let expr379 := (expr2 * (gamma * expr378)) in
  let expr380 := ((expr153 * expr332) - ((expr165 * expr258) - (expr261 * expr162))) in
  let expr381 := (expr2 * (gamma * expr380)) in
  let expr382 := ((expr170 * expr335) - ((expr174 * expr265) - (expr266 * expr173))) in
  let expr383 := (expr2 * (gamma * expr382)) in
  let expr384 := ((expr177 * expr338) - ((expr181 * expr270) - (expr271 * expr180))) in
  let expr385 := (expr2 * (gamma * expr384)) in
  let expr386 := (3 * expr3) in
  let expr387 := (-(expr386)) in
  let expr388 := (expr1 * expr1 * expr387 * expr12) in
  let expr389 := (expr1 * expr1 * expr386 * expr29) in
  let expr390 := (expr1 * expr1 * expr387 * expr281) in
  let expr391 := (expr1 * expr1 * expr386 * expr297) in
  let expr392 := (expr1 * expr1 * expr4 * expr12) in
  let expr393 := (expr1 * expr1 * expr3 * expr29) in
  let expr394 := (expr1 * expr1 * expr4 * expr281) in
  let expr395 := (expr1 * expr1 * expr3 * expr297) in
  let expr396 := (expr1 * expr1 * (2 / 5 : R) * expr12) in
  let expr397 := (expr1 * expr1 * (2 / 5 : R) * expr19) in
  let expr398 := (expr13 * expr13 * (-1 / 2 : R) * expr23) in
  let expr399 := (expr1 * expr1 * (2 / 5 : R) * expr27) in
  let expr400 := (expr1 * expr1 * (2 / 5 : R) * expr29) in
  let expr401 := (expr1 * expr1 * (2 / 5 : R) * expr281) in
  let expr402 := (expr1 * expr1 * (2 / 5 : R) * expr287) in
  let expr403 := (expr13 * expr13 * (-1 / 2 : R) * expr291) in
  let expr404 := (expr1 * expr1 * (2 / 5 : R) * expr295) in
  let expr405 := (expr1 * expr1 * (2 / 5 : R) * expr297) in
  let expr406 := (-(expr79)) in
  let expr407 := (-(expr98)) in
  let expr408 := (-(expr117)) in
  let expr409 := (-(expr136)) in
  let expr410 := (-(expr143)) in
  let expr411 := (-(expr150)) in
  let expr412 := (-(expr169)) in
  let expr413 := (-(expr176)) in
  let expr414 := (-(expr183)) in
  let expr415 := (expr2 * expr368) in
  let expr416 := (expr2 * expr370) in
  let expr417 := (expr2 * expr372) in
  let expr418 := (expr2 * expr374) in
  let expr419 := (expr2 * expr376) in
  let expr420 := (expr2 * expr378) in
  let expr421 := (expr2 * expr380) in
  let expr422 := (expr2 * expr382) in
  let expr423 := (expr2 * expr384) in
  let expr424 := (-(expr350)) in
  let expr425 := (-(expr352)) in
  let expr426 := (-(expr354)) in
  let expr427 := (-(expr356)) in
  let expr428 := (-(expr358)) in
  let expr429 := (-(expr360)) in
  let expr430 := (-(expr362)) in
  let expr431 := (-(expr364)) in
  let expr432 := (-(expr366)) in
  let expr433 := (chi * expr341) in
  let expr434 := (chi * expr342) in
  let expr435 := (chi * expr343) in
  let expr436 := (chi * expr344) in
  let expr437 := (chi * expr345) in
  let expr438 := (chi * expr346) in
  let expr439 := (chi * expr347) in
  let expr440 := (chi * expr348) in
  let expr441 := (chi * expr349) in
  let expr442 := (expr2 * (gamma * expr208)) in
  let expr443 := (expr2 * (gamma * expr219)) in
  let expr444 := (expr2 * (gamma * expr230)) in
  let expr445 := (expr2 * (gamma * expr241)) in
  let expr446 := (expr2 * (gamma * expr246)) in
  let expr447 := (expr2 * (gamma * expr251)) in
  let expr448 := (expr2 * (gamma * expr262)) in
  let expr449 := (expr2 * (gamma * expr267)) in
  let expr450 := (expr2 * (gamma * expr272)) in
  {|
    VolumeIntegral.dg_volume_integral_Dx_0 := 0;
    VolumeIntegral.dg_volume_integral_Dx_1 := 0;
    VolumeIntegral.dg_volume_integral_Dx_2 := 0;
    VolumeIntegral.dg_volume_integral_Dx_3 := ((expr1 * expr1 * expr406) + (expr13 * expr1 * expr407) + (expr1 * expr1 *
      expr408) + (expr1 * expr13 * expr409) + (expr13 * expr13 * expr410) + (expr1 * expr13 * expr411) + (expr1 * expr1
      * expr412) + (expr13 * expr1 * expr413) + (expr1 * expr1 * expr414));
    VolumeIntegral.dg_volume_integral_Dx_4 := ((expr1 * expr1 * expr4 * expr406) + (expr1 * expr1 * expr3 * expr408) +
      (expr1 * expr13 * expr4 * expr409) + (expr1 * expr13 * expr3 * expr411) + (expr1 * expr1 * expr4 * expr412) +
      (expr1 * expr1 * expr3 * expr414));
    VolumeIntegral.dg_volume_integral_Dx_5 := ((expr1 * expr1 * (2 / 5 : R) * expr406) + (expr13 * expr1 * (-1 / 2 : R)
      * expr407) + (expr1 * expr1 * (2 / 5 : R) * expr408) + (expr1 * expr13 * (2 / 5 : R) * expr409) + (expr13 * expr13
      * (-1 / 2 : R) * expr410) + (expr1 * expr13 * (2 / 5 : R) * expr411) + (expr1 * expr1 * (2 / 5 : R) * expr412) +
      (expr13 * expr1 * (-1 / 2 : R) * expr413) + (expr1 * expr1 * (2 / 5 : R) * expr414));
    VolumeIntegral.dg_volume_integral_Dx_6 := ((expr1 * expr1 * expr387 * expr406) + (expr13 * expr1 * expr387 *
      expr407) + (expr1 * expr1 * expr387 * expr408) + (expr1 * expr1 * expr386 * expr412) + (expr13 * expr1 * expr386 *
      expr413) + (expr1 * expr1 * expr386 * expr414));
    VolumeIntegral.dg_volume_integral_Dx_7 := ((expr1 * expr1 * expr4 * expr387 * expr406) + (expr1 * expr1 * expr3 *
      expr387 * expr408) + (expr1 * expr1 * expr4 * expr386 * expr412) + (expr1 * expr1 * expr3 * expr386 * expr414));
    VolumeIntegral.dg_volume_integral_Dx_8 := ((expr1 * expr1 * (2 / 5 : R) * expr387 * expr406) + (expr13 * expr1 * (-1
      / 2 : R) * expr387 * expr407) + (expr1 * expr1 * (2 / 5 : R) * expr387 * expr408) + (expr1 * expr1 * (2 / 5 : R) *
      expr386 * expr412) + (expr13 * expr1 * (-1 / 2 : R) * expr386 * expr413) + (expr1 * expr1 * (2 / 5 : R) * expr386
      * expr414));
    VolumeIntegral.dg_volume_integral_Dy_0 := 0;
    VolumeIntegral.dg_volume_integral_Dy_1 := 0;
    VolumeIntegral.dg_volume_integral_Dy_2 := 0;
    VolumeIntegral.dg_volume_integral_Dy_3 := expr30;
    VolumeIntegral.dg_volume_integral_Dy_4 := (expr392 + (expr1 * expr1 * expr3 * expr19) + (expr1 * expr13 * expr4 *
      expr22) + (expr1 * expr13 * expr3 * expr24) + (expr1 * expr1 * expr4 * expr27) + expr393);
    VolumeIntegral.dg_volume_integral_Dy_5 := (expr396 + (expr13 * expr1 * (-1 / 2 : R) * expr16) + expr397 + (expr1 *
      expr13 * (2 / 5 : R) * expr22) + expr398 + (expr1 * expr13 * (2 / 5 : R) * expr24) + expr399 + (expr13 * expr1 *
      (-1 / 2 : R) * expr28) + expr400);
    VolumeIntegral.dg_volume_integral_Dy_6 := (expr388 + (expr13 * expr1 * expr387 * expr16) + (expr1 * expr1 * expr387
      * expr19) + (expr1 * expr1 * expr386 * expr27) + (expr13 * expr1 * expr386 * expr28) + expr389);
    VolumeIntegral.dg_volume_integral_Dy_7 := ((expr1 * expr1 * expr4 * expr387 * expr12) + (expr1 * expr1 * expr3 *
      expr387 * expr19) + (expr1 * expr1 * expr4 * expr386 * expr27) + (expr1 * expr1 * expr3 * expr386 * expr29));
    VolumeIntegral.dg_volume_integral_Dy_8 := ((expr1 * expr1 * (2 / 5 : R) * expr387 * expr12) + (expr13 * expr1 * (-1
      / 2 : R) * expr387 * expr16) + (expr1 * expr1 * (2 / 5 : R) * expr387 * expr19) + (expr1 * expr1 * (2 / 5 : R) *
      expr386 * expr27) + (expr13 * expr1 * (-1 / 2 : R) * expr386 * expr28) + (expr1 * expr1 * (2 / 5 : R) * expr386 *
      expr29));
    VolumeIntegral.dg_volume_integral_Dz_0 := 0;
    VolumeIntegral.dg_volume_integral_Dz_1 := 0;
    VolumeIntegral.dg_volume_integral_Dz_2 := 0;
    VolumeIntegral.dg_volume_integral_Dz_3 := ((expr1 * expr1 * expr415) + (expr13 * expr1 * expr416) + (expr1 * expr1 *
      expr417) + (expr1 * expr13 * expr418) + (expr13 * expr13 * expr419) + (expr1 * expr13 * expr420) + (expr1 * expr1
      * expr421) + (expr13 * expr1 * expr422) + (expr1 * expr1 * expr423));
    VolumeIntegral.dg_volume_integral_Dz_4 := ((expr1 * expr1 * expr4 * expr415) + (expr1 * expr1 * expr3 * expr417) +
      (expr1 * expr13 * expr4 * expr418) + (expr1 * expr13 * expr3 * expr420) + (expr1 * expr1 * expr4 * expr421) +
      (expr1 * expr1 * expr3 * expr423));
    VolumeIntegral.dg_volume_integral_Dz_5 := ((expr1 * expr1 * (2 / 5 : R) * expr415) + (expr13 * expr1 * (-1 / 2 : R)
      * expr416) + (expr1 * expr1 * (2 / 5 : R) * expr417) + (expr1 * expr13 * (2 / 5 : R) * expr418) + (expr13 * expr13
      * (-1 / 2 : R) * expr419) + (expr1 * expr13 * (2 / 5 : R) * expr420) + (expr1 * expr1 * (2 / 5 : R) * expr421) +
      (expr13 * expr1 * (-1 / 2 : R) * expr422) + (expr1 * expr1 * (2 / 5 : R) * expr423));
    VolumeIntegral.dg_volume_integral_Dz_6 := ((expr1 * expr1 * expr387 * expr415) + (expr13 * expr1 * expr387 *
      expr416) + (expr1 * expr1 * expr387 * expr417) + (expr1 * expr1 * expr386 * expr421) + (expr13 * expr1 * expr386 *
      expr422) + (expr1 * expr1 * expr386 * expr423));
    VolumeIntegral.dg_volume_integral_Dz_7 := ((expr1 * expr1 * expr4 * expr387 * expr415) + (expr1 * expr1 * expr3 *
      expr387 * expr417) + (expr1 * expr1 * expr4 * expr386 * expr421) + (expr1 * expr1 * expr3 * expr386 * expr423));
    VolumeIntegral.dg_volume_integral_Dz_8 := ((expr1 * expr1 * (2 / 5 : R) * expr387 * expr415) + (expr13 * expr1 * (-1
      / 2 : R) * expr387 * expr416) + (expr1 * expr1 * (2 / 5 : R) * expr387 * expr417) + (expr1 * expr1 * (2 / 5 : R) *
      expr386 * expr421) + (expr13 * expr1 * (-1 / 2 : R) * expr386 * expr422) + (expr1 * expr1 * (2 / 5 : R) * expr386
      * expr423));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := 0;
    VolumeIntegral.dg_volume_integral_Bx_2 := 0;
    VolumeIntegral.dg_volume_integral_Bx_3 := ((expr1 * expr1 * expr307) + (expr13 * expr1 * expr312) + (expr1 * expr1 *
      expr317) + (expr1 * expr13 * expr322) + (expr13 * expr13 * expr325) + (expr1 * expr13 * expr328) + (expr1 * expr1
      * expr333) + (expr13 * expr1 * expr336) + (expr1 * expr1 * expr339));
    VolumeIntegral.dg_volume_integral_Bx_4 := ((expr1 * expr1 * expr4 * expr307) + (expr1 * expr1 * expr3 * expr317) +
      (expr1 * expr13 * expr4 * expr322) + (expr1 * expr13 * expr3 * expr328) + (expr1 * expr1 * expr4 * expr333) +
      (expr1 * expr1 * expr3 * expr339));
    VolumeIntegral.dg_volume_integral_Bx_5 := ((expr1 * expr1 * (2 / 5 : R) * expr307) + (expr13 * expr1 * (-1 / 2 : R)
      * expr312) + (expr1 * expr1 * (2 / 5 : R) * expr317) + (expr1 * expr13 * (2 / 5 : R) * expr322) + (expr13 * expr13
      * (-1 / 2 : R) * expr325) + (expr1 * expr13 * (2 / 5 : R) * expr328) + (expr1 * expr1 * (2 / 5 : R) * expr333) +
      (expr13 * expr1 * (-1 / 2 : R) * expr336) + (expr1 * expr1 * (2 / 5 : R) * expr339));
    VolumeIntegral.dg_volume_integral_Bx_6 := ((expr1 * expr1 * expr387 * expr307) + (expr13 * expr1 * expr387 *
      expr312) + (expr1 * expr1 * expr387 * expr317) + (expr1 * expr1 * expr386 * expr333) + (expr13 * expr1 * expr386 *
      expr336) + (expr1 * expr1 * expr386 * expr339));
    VolumeIntegral.dg_volume_integral_Bx_7 := ((expr1 * expr1 * expr4 * expr387 * expr307) + (expr1 * expr1 * expr3 *
      expr387 * expr317) + (expr1 * expr1 * expr4 * expr386 * expr333) + (expr1 * expr1 * expr3 * expr386 * expr339));
    VolumeIntegral.dg_volume_integral_Bx_8 := ((expr1 * expr1 * (2 / 5 : R) * expr387 * expr307) + (expr13 * expr1 * (-1
      / 2 : R) * expr387 * expr312) + (expr1 * expr1 * (2 / 5 : R) * expr387 * expr317) + (expr1 * expr1 * (2 / 5 : R) *
      expr386 * expr333) + (expr13 * expr1 * (-1 / 2 : R) * expr386 * expr336) + (expr1 * expr1 * (2 / 5 : R) * expr386
      * expr339));
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := 0;
    VolumeIntegral.dg_volume_integral_By_2 := 0;
    VolumeIntegral.dg_volume_integral_By_3 := expr298;
    VolumeIntegral.dg_volume_integral_By_4 := (expr394 + (expr1 * expr1 * expr3 * expr287) + (expr1 * expr13 * expr4 *
      expr290) + (expr1 * expr13 * expr3 * expr292) + (expr1 * expr1 * expr4 * expr295) + expr395);
    VolumeIntegral.dg_volume_integral_By_5 := (expr401 + (expr13 * expr1 * (-1 / 2 : R) * expr284) + expr402 + (expr1 *
      expr13 * (2 / 5 : R) * expr290) + expr403 + (expr1 * expr13 * (2 / 5 : R) * expr292) + expr404 + (expr13 * expr1 *
      (-1 / 2 : R) * expr296) + expr405);
    VolumeIntegral.dg_volume_integral_By_6 := (expr390 + (expr13 * expr1 * expr387 * expr284) + (expr1 * expr1 * expr387
      * expr287) + (expr1 * expr1 * expr386 * expr295) + (expr13 * expr1 * expr386 * expr296) + expr391);
    VolumeIntegral.dg_volume_integral_By_7 := ((expr1 * expr1 * expr4 * expr387 * expr281) + (expr1 * expr1 * expr3 *
      expr387 * expr287) + (expr1 * expr1 * expr4 * expr386 * expr295) + (expr1 * expr1 * expr3 * expr386 * expr297));
    VolumeIntegral.dg_volume_integral_By_8 := ((expr1 * expr1 * (2 / 5 : R) * expr387 * expr281) + (expr13 * expr1 * (-1
      / 2 : R) * expr387 * expr284) + (expr1 * expr1 * (2 / 5 : R) * expr387 * expr287) + (expr1 * expr1 * (2 / 5 : R) *
      expr386 * expr295) + (expr13 * expr1 * (-1 / 2 : R) * expr386 * expr296) + (expr1 * expr1 * (2 / 5 : R) * expr386
      * expr297));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := 0;
    VolumeIntegral.dg_volume_integral_Bz_2 := 0;
    VolumeIntegral.dg_volume_integral_Bz_3 := ((expr1 * expr1 * expr424) + (expr13 * expr1 * expr425) + (expr1 * expr1 *
      expr426) + (expr1 * expr13 * expr427) + (expr13 * expr13 * expr428) + (expr1 * expr13 * expr429) + (expr1 * expr1
      * expr430) + (expr13 * expr1 * expr431) + (expr1 * expr1 * expr432));
    VolumeIntegral.dg_volume_integral_Bz_4 := ((expr1 * expr1 * expr4 * expr424) + (expr1 * expr1 * expr3 * expr426) +
      (expr1 * expr13 * expr4 * expr427) + (expr1 * expr13 * expr3 * expr429) + (expr1 * expr1 * expr4 * expr430) +
      (expr1 * expr1 * expr3 * expr432));
    VolumeIntegral.dg_volume_integral_Bz_5 := ((expr1 * expr1 * (2 / 5 : R) * expr424) + (expr13 * expr1 * (-1 / 2 : R)
      * expr425) + (expr1 * expr1 * (2 / 5 : R) * expr426) + (expr1 * expr13 * (2 / 5 : R) * expr427) + (expr13 * expr13
      * (-1 / 2 : R) * expr428) + (expr1 * expr13 * (2 / 5 : R) * expr429) + (expr1 * expr1 * (2 / 5 : R) * expr430) +
      (expr13 * expr1 * (-1 / 2 : R) * expr431) + (expr1 * expr1 * (2 / 5 : R) * expr432));
    VolumeIntegral.dg_volume_integral_Bz_6 := ((expr1 * expr1 * expr387 * expr424) + (expr13 * expr1 * expr387 *
      expr425) + (expr1 * expr1 * expr387 * expr426) + (expr1 * expr1 * expr386 * expr430) + (expr13 * expr1 * expr386 *
      expr431) + (expr1 * expr1 * expr386 * expr432));
    VolumeIntegral.dg_volume_integral_Bz_7 := ((expr1 * expr1 * expr4 * expr387 * expr424) + (expr1 * expr1 * expr3 *
      expr387 * expr426) + (expr1 * expr1 * expr4 * expr386 * expr430) + (expr1 * expr1 * expr3 * expr386 * expr432));
    VolumeIntegral.dg_volume_integral_Bz_8 := ((expr1 * expr1 * (2 / 5 : R) * expr387 * expr424) + (expr13 * expr1 * (-1
      / 2 : R) * expr387 * expr425) + (expr1 * expr1 * (2 / 5 : R) * expr387 * expr426) + (expr1 * expr1 * (2 / 5 : R) *
      expr386 * expr430) + (expr13 * expr1 * (-1 / 2 : R) * expr386 * expr431) + (expr1 * expr1 * (2 / 5 : R) * expr386
      * expr432));
    VolumeIntegral.dg_volume_integral_phi_0 := 0;
    VolumeIntegral.dg_volume_integral_phi_1 := 0;
    VolumeIntegral.dg_volume_integral_phi_2 := 0;
    VolumeIntegral.dg_volume_integral_phi_3 := ((expr1 * expr1 * expr433) + (expr13 * expr1 * expr434) + (expr1 * expr1
      * expr435) + (expr1 * expr13 * expr436) + (expr13 * expr13 * expr437) + (expr1 * expr13 * expr438) + (expr1 *
      expr1 * expr439) + (expr13 * expr1 * expr440) + (expr1 * expr1 * expr441));
    VolumeIntegral.dg_volume_integral_phi_4 := ((expr1 * expr1 * expr4 * expr433) + (expr1 * expr1 * expr3 * expr435) +
      (expr1 * expr13 * expr4 * expr436) + (expr1 * expr13 * expr3 * expr438) + (expr1 * expr1 * expr4 * expr439) +
      (expr1 * expr1 * expr3 * expr441));
    VolumeIntegral.dg_volume_integral_phi_5 := ((expr1 * expr1 * (2 / 5 : R) * expr433) + (expr13 * expr1 * (-1 / 2 : R)
      * expr434) + (expr1 * expr1 * (2 / 5 : R) * expr435) + (expr1 * expr13 * (2 / 5 : R) * expr436) + (expr13 * expr13
      * (-1 / 2 : R) * expr437) + (expr1 * expr13 * (2 / 5 : R) * expr438) + (expr1 * expr1 * (2 / 5 : R) * expr439) +
      (expr13 * expr1 * (-1 / 2 : R) * expr440) + (expr1 * expr1 * (2 / 5 : R) * expr441));
    VolumeIntegral.dg_volume_integral_phi_6 := ((expr1 * expr1 * expr387 * expr433) + (expr13 * expr1 * expr387 *
      expr434) + (expr1 * expr1 * expr387 * expr435) + (expr1 * expr1 * expr386 * expr439) + (expr13 * expr1 * expr386 *
      expr440) + (expr1 * expr1 * expr386 * expr441));
    VolumeIntegral.dg_volume_integral_phi_7 := ((expr1 * expr1 * expr4 * expr387 * expr433) + (expr1 * expr1 * expr3 *
      expr387 * expr435) + (expr1 * expr1 * expr4 * expr386 * expr439) + (expr1 * expr1 * expr3 * expr386 * expr441));
    VolumeIntegral.dg_volume_integral_phi_8 := ((expr1 * expr1 * (2 / 5 : R) * expr387 * expr433) + (expr13 * expr1 *
      (-1 / 2 : R) * expr387 * expr434) + (expr1 * expr1 * (2 / 5 : R) * expr387 * expr435) + (expr1 * expr1 * (2 / 5 :
      R) * expr386 * expr439) + (expr13 * expr1 * (-1 / 2 : R) * expr386 * expr440) + (expr1 * expr1 * (2 / 5 : R) *
      expr386 * expr441));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := 0;
    VolumeIntegral.dg_volume_integral_psi_2 := 0;
    VolumeIntegral.dg_volume_integral_psi_3 := ((expr1 * expr1 * expr442) + (expr13 * expr1 * expr443) + (expr1 * expr1
      * expr444) + (expr1 * expr13 * expr445) + (expr13 * expr13 * expr446) + (expr1 * expr13 * expr447) + (expr1 *
      expr1 * expr448) + (expr13 * expr1 * expr449) + (expr1 * expr1 * expr450));
    VolumeIntegral.dg_volume_integral_psi_4 := ((expr1 * expr1 * expr4 * expr442) + (expr1 * expr1 * expr3 * expr444) +
      (expr1 * expr13 * expr4 * expr445) + (expr1 * expr13 * expr3 * expr447) + (expr1 * expr1 * expr4 * expr448) +
      (expr1 * expr1 * expr3 * expr450));
    VolumeIntegral.dg_volume_integral_psi_5 := ((expr1 * expr1 * (2 / 5 : R) * expr442) + (expr13 * expr1 * (-1 / 2 : R)
      * expr443) + (expr1 * expr1 * (2 / 5 : R) * expr444) + (expr1 * expr13 * (2 / 5 : R) * expr445) + (expr13 * expr13
      * (-1 / 2 : R) * expr446) + (expr1 * expr13 * (2 / 5 : R) * expr447) + (expr1 * expr1 * (2 / 5 : R) * expr448) +
      (expr13 * expr1 * (-1 / 2 : R) * expr449) + (expr1 * expr1 * (2 / 5 : R) * expr450));
    VolumeIntegral.dg_volume_integral_psi_6 := ((expr1 * expr1 * expr387 * expr442) + (expr13 * expr1 * expr387 *
      expr443) + (expr1 * expr1 * expr387 * expr444) + (expr1 * expr1 * expr386 * expr448) + (expr13 * expr1 * expr386 *
      expr449) + (expr1 * expr1 * expr386 * expr450));
    VolumeIntegral.dg_volume_integral_psi_7 := ((expr1 * expr1 * expr4 * expr387 * expr442) + (expr1 * expr1 * expr3 *
      expr387 * expr444) + (expr1 * expr1 * expr4 * expr386 * expr448) + (expr1 * expr1 * expr3 * expr386 * expr450));
    VolumeIntegral.dg_volume_integral_psi_8 := ((expr1 * expr1 * (2 / 5 : R) * expr387 * expr442) + (expr13 * expr1 *
      (-1 / 2 : R) * expr387 * expr443) + (expr1 * expr1 * (2 / 5 : R) * expr387 * expr444) + (expr1 * expr1 * (2 / 5 :
      R) * expr386 * expr448) + (expr13 * expr1 * (-1 / 2 : R) * expr386 * expr449) + (expr1 * expr1 * (2 / 5 : R) *
      expr386 * expr450));
    VolumeIntegral.dg_volume_integral_alpha_0 := 0;
    VolumeIntegral.dg_volume_integral_alpha_1 := 0;
    VolumeIntegral.dg_volume_integral_alpha_2 := 0;
    VolumeIntegral.dg_volume_integral_alpha_3 := 0;
    VolumeIntegral.dg_volume_integral_alpha_4 := 0;
    VolumeIntegral.dg_volume_integral_alpha_5 := 0;
    VolumeIntegral.dg_volume_integral_alpha_6 := 0;
    VolumeIntegral.dg_volume_integral_alpha_7 := 0;
    VolumeIntegral.dg_volume_integral_alpha_8 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_0 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_1 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_2 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_3 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_4 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_5 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_6 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_7 := 0;
    VolumeIntegral.dg_volume_integral_beta_x_8 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_0 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_1 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_2 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_3 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_4 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_5 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_6 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_7 := 0;
    VolumeIntegral.dg_volume_integral_beta_y_8 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_0 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_1 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_2 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_3 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_4 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_5 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_6 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_7 := 0;
    VolumeIntegral.dg_volume_integral_beta_z_8 := 0;
  |}.

Definition volumeIntegrals (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral2D.t :=
  {|
    VolumeIntegral2D.xVolumeIntegral := xVolumeIntegralExprs C P U_DG;
    VolumeIntegral2D.yVolumeIntegral := yVolumeIntegralExprs C P U_DG;
  |}.

Theorem xVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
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

Theorem yVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dx_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dy_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dz_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_phi_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_alpha_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_x_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_y_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_z_0)) = 0.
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
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dx_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Dx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dy_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Dy) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dz_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Dz) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Bx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_1)) = 4 * (xFluxExprs C P U).(Flux.flux_By) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Bz) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_phi_1)) = 4 * (xFluxExprs C P U).(Flux.flux_phi) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_1)) = 4 * (xFluxExprs C P U).(Flux.flux_psi) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_alpha_1)) = 4 * (xFluxExprs C P U).(Flux.flux_alpha) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_x_1)) = 4 * (xFluxExprs C P U).(Flux.flux_beta_x) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_y_1)) = 4 * (xFluxExprs C P U).(Flux.flux_beta_y) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_z_1)) = 4 * (xFluxExprs C P U).(Flux.flux_beta_z).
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

Theorem yVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Dx_0 := U.(State.Dx);
        ModalState.dg_state_Dx_1 := 0;
        ModalState.dg_state_Dx_2 := 0;
        ModalState.dg_state_Dx_3 := 0;
        ModalState.dg_state_Dx_4 := 0;
        ModalState.dg_state_Dx_5 := 0;
        ModalState.dg_state_Dx_6 := 0;
        ModalState.dg_state_Dx_7 := 0;
        ModalState.dg_state_Dx_8 := 0;
        ModalState.dg_state_Dy_0 := U.(State.Dy);
        ModalState.dg_state_Dy_1 := 0;
        ModalState.dg_state_Dy_2 := 0;
        ModalState.dg_state_Dy_3 := 0;
        ModalState.dg_state_Dy_4 := 0;
        ModalState.dg_state_Dy_5 := 0;
        ModalState.dg_state_Dy_6 := 0;
        ModalState.dg_state_Dy_7 := 0;
        ModalState.dg_state_Dy_8 := 0;
        ModalState.dg_state_Dz_0 := U.(State.Dz);
        ModalState.dg_state_Dz_1 := 0;
        ModalState.dg_state_Dz_2 := 0;
        ModalState.dg_state_Dz_3 := 0;
        ModalState.dg_state_Dz_4 := 0;
        ModalState.dg_state_Dz_5 := 0;
        ModalState.dg_state_Dz_6 := 0;
        ModalState.dg_state_Dz_7 := 0;
        ModalState.dg_state_Dz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
        ModalState.dg_state_alpha_0 := U.(State.alpha);
        ModalState.dg_state_alpha_1 := 0;
        ModalState.dg_state_alpha_2 := 0;
        ModalState.dg_state_alpha_3 := 0;
        ModalState.dg_state_alpha_4 := 0;
        ModalState.dg_state_alpha_5 := 0;
        ModalState.dg_state_alpha_6 := 0;
        ModalState.dg_state_alpha_7 := 0;
        ModalState.dg_state_alpha_8 := 0;
        ModalState.dg_state_beta_x_0 := U.(State.beta_x);
        ModalState.dg_state_beta_x_1 := 0;
        ModalState.dg_state_beta_x_2 := 0;
        ModalState.dg_state_beta_x_3 := 0;
        ModalState.dg_state_beta_x_4 := 0;
        ModalState.dg_state_beta_x_5 := 0;
        ModalState.dg_state_beta_x_6 := 0;
        ModalState.dg_state_beta_x_7 := 0;
        ModalState.dg_state_beta_x_8 := 0;
        ModalState.dg_state_beta_y_0 := U.(State.beta_y);
        ModalState.dg_state_beta_y_1 := 0;
        ModalState.dg_state_beta_y_2 := 0;
        ModalState.dg_state_beta_y_3 := 0;
        ModalState.dg_state_beta_y_4 := 0;
        ModalState.dg_state_beta_y_5 := 0;
        ModalState.dg_state_beta_y_6 := 0;
        ModalState.dg_state_beta_y_7 := 0;
        ModalState.dg_state_beta_y_8 := 0;
        ModalState.dg_state_beta_z_0 := U.(State.beta_z);
        ModalState.dg_state_beta_z_1 := 0;
        ModalState.dg_state_beta_z_2 := 0;
        ModalState.dg_state_beta_z_3 := 0;
        ModalState.dg_state_beta_z_4 := 0;
        ModalState.dg_state_beta_z_5 := 0;
        ModalState.dg_state_beta_z_6 := 0;
        ModalState.dg_state_beta_z_7 := 0;
        ModalState.dg_state_beta_z_8 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dx_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Dx) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dy_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Dy) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Dz_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Dz) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Bx) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_3)) = 4 * (yFluxExprs C P U).(Flux.flux_By) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Bz) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_phi_3)) = 4 * (yFluxExprs C P U).(Flux.flux_phi) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_3)) = 4 * (yFluxExprs C P U).(Flux.flux_psi) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_alpha_3)) = 4 * (yFluxExprs C P U).(Flux.flux_alpha) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_x_3)) = 4 * (yFluxExprs C P U).(Flux.flux_beta_x) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_y_3)) = 4 * (yFluxExprs C P U).(Flux.flux_beta_y) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_beta_z_3)) = 4 * (yFluxExprs C P U).(Flux.flux_beta_z).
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

End gr_hyperbolic_maxwell_2d_p2_modal_dg.

  Module gr_hyperbolic_maxwell_2d_ssp_rk3.

Import gr_hyperbolic_maxwell_2d.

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

Module Stages2D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  yStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages2D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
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
    (P : Parameters.t) (dt : R) : Stages2D.t :=
  {|
    Stages2D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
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

End gr_hyperbolic_maxwell_2d_ssp_rk3.