
#lang racket

(define gr-hyperbolic-maxwell-3d
  (hash
   'name "gr-hyperbolic-maxwell-3d"
   'coordinates (list `x `y `z)
   'state (list `Dx `Dy `Dz `Bx `By `Bz `phi `psi `alpha `beta_x `beta_y `beta_z)
   'state-assumptions (list `(> alpha 0.0))
   'parameters (list `c `chi `gamma)
   'parameters-assumptions (list `(> c 0.0) `(>= chi 0.0) `(>= gamma 0.0) `(<= chi c) `(<= gamma c))
   'fluxes (let ([Ex `(+ (* alpha Dx) (- (* beta_y Bz) (* beta_z By)))]
                 [Ey `(- (* alpha Dy) (- (* beta_x Bz) (* beta_z Bx)))]
                 [Ez `(+ (* alpha Dz) (- (* beta_x By) (* beta_y Bx)))]
                 [Hx `(- (* alpha Bx) (- (* beta_y Dz) (* beta_z Dy)))]
                 [Hy `(+ (* alpha By) (- (* beta_x Dz) (* beta_z Dx)))]
                 [Hz `(- (* alpha Bz) (- (* beta_x Dy) (* beta_y Dx)))])
             (list
              (list `(* (* c c) (* chi phi))
                    `(* (* c c) ,Hz)
                    `(- (* (* c c) ,Hy))
                    `(* gamma psi)
                    `(- ,Ez)
                    `,Ey
                    `(* chi ,Ex)
                    `(* (* c c) (* gamma ,Hx))
                    0.0
                    0.0
                    0.0
                    0.0)
              (list `(- (* (* c c) ,Hz))
                    `(* (* c c) (* chi phi))
                    `(* (* c c) ,Hx)
                    `,Ez
                    `(* gamma psi)
                    `(- ,Ex)
                    `(* chi ,Ey)
                    `(* (* c c) (* gamma ,Hy))
                    0.0
                    0.0
                    0.0
                    0.0)
              (list `(* (* c c) ,Hy)
                    `(- (* (* c c) ,Hx))
                    `(* (* c c) (* chi phi))
                    `(- ,Ey)
                    `,Ex
                    `(* gamma psi)
                    `(* chi ,Ez)
                    `(* (* c c) (* gamma ,Hz))
                    0.0
                    0.0
                    0.0
                    0.0)))
   'wavespeeds (list
                (list `(- (* (- (* alpha c) beta_x) gamma))
                      `(* (- (* alpha c) beta_x) gamma)
                      `(- (* (- (* alpha c) beta_x) chi))
                      `(* (- (* alpha c) beta_x) chi)
                      `(- (- (* alpha c)) beta_x)
                      `(- (- (* alpha c)) beta_x)
                      `(- (* alpha c) beta_x)
                      `(- (* alpha c) beta_x)
                      0.0
                      0.0
                      0.0
                      0.0)
                (list `(- (* (- (* alpha c) beta_y) gamma))
                      `(* (- (* alpha c) beta_y) gamma)
                      `(- (* (- (* alpha c) beta_y) chi))
                      `(* (- (* alpha c) beta_y) chi)
                      `(- (- (* alpha c)) beta_y)
                      `(- (- (* alpha c)) beta_y)
                      `(- (* alpha c) beta_y)
                      `(- (* alpha c) beta_y)
                      0.0
                      0.0
                      0.0
                      0.0)
                (list `(- (* (- (* alpha c) beta_z) gamma))
                      `(* (- (* alpha c) beta_z) gamma)
                      `(- (* (- (* alpha c) beta_z) chi))
                      `(* (- (* alpha c) beta_z) chi)
                      `(- (- (* alpha c)) beta_z)
                      `(- (- (* alpha c)) beta_z)
                      `(- (* alpha c) beta_z)
                      `(- (* alpha c) beta_z)
                      0.0
                      0.0
                      0.0
                      0.0))
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   )
  )

(define hll-3d
  (hash
   'name "hll"
   'waves (list
           (let ([Ex_L `(+ (* alpha_L Dx_L) (- (* beta_y_L Bz_L) (* beta_z_L By_L)))]
                 [Ey_L `(- (* alpha_L Dy_L) (- (* beta_x_L Bz_L) (* beta_z_L Bx_L)))]
                 [Ez_L `(+ (* alpha_L Dz_L) (- (* beta_x_L By_L) (* beta_y_L Bx_L)))]
                 [Hx_L `(- (* alpha_L Bx_L) (- (* beta_y_L Dz_L) (* beta_z_L Dy_L)))]
                 [Hy_L `(+ (* alpha_L By_L) (- (* beta_x_L Dz_L) (* beta_z_L Dx_L)))]
                 [Hz_L `(- (* alpha_L Bz_L) (- (* beta_x_L Dy_L) (* beta_y_L Dx_L)))]
                 [Ex_R `(+ (* alpha_R Dx_R) (- (* beta_y_R Bz_R) (* beta_z_R By_R)))]
                 [Ey_R `(- (* alpha_R Dy_R) (- (* beta_x_R Bz_R) (* beta_z_R Bx_R)))]
                 [Ez_R `(+ (* alpha_R Dz_R) (- (* beta_x_R By_R) (* beta_y_R Bx_R)))]
                 [Hx_R `(- (* alpha_R Bx_R) (- (* beta_y_R Dz_R) (* beta_z_R Dy_R)))]
                 [Hy_R `(+ (* alpha_R By_R) (- (* beta_x_R Dz_R) (* beta_z_R Dx_R)))]
                 [Hz_R `(- (* alpha_R Bz_R) (- (* beta_x_R Dy_R) (* beta_y_R Dx_R)))])
             (let ([flux_Dx_L `(* (* c c) (* chi phi_L))]
                   [flux_Dx_R `(* (* c c) (* chi phi_R))]
                   [flux_Dy_L `(* (* c c) ,Hz_L)]
                   [flux_Dy_R `(* (* c c) ,Hz_R)]
                   [flux_Dz_L `(- (* (* c c) ,Hy_L))]
                   [flux_Dz_R `(- (* (* c c) ,Hy_R))]
                   [flux_Bx_L `(* gamma psi_L)]
                   [flux_Bx_R `(* gamma psi_R)]
                   [flux_By_L `(- ,Ez_L)]
                   [flux_By_R `(- ,Ez_R)]
                   [flux_Bz_L `,Ey_L]
                   [flux_Bz_R `,Ey_R]
                   [flux_phi_L `(* chi ,Ex_L)]
                   [flux_phi_R `(* chi ,Ex_R)]
                   [flux_psi_L `(* (* c c) (* gamma ,Hx_L))]
                   [flux_psi_R `(* (* c c) (* gamma ,Hx_R))]
                   [flux_alpha_L 0.0]
                   [flux_alpha_R 0.0]
                   [flux_beta_x_L 0.0]
                   [flux_beta_x_R 0.0]
                   [flux_beta_y_L 0.0]
                   [flux_beta_y_R 0.0]
                   [flux_beta_z_L 0.0]
                   [flux_beta_z_R 0.0]
                   [sl `(min (- (- (* alpha_L c)) beta_x_L)
                             (- (- (* alpha_R c)) beta_x_R))]
                   [sr `(max (- (* alpha_L c) beta_x_L)
                             (- (* alpha_R c) beta_x_R))])
               (list
                (list `(+ (* 0.5 (- Dx_R Dx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dx_R Dx_L))) (- ,flux_Dx_R ,flux_Dx_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Dy_R Dy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dy_R Dy_L))) (- ,flux_Dy_R ,flux_Dy_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Dz_R Dz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dz_R Dz_L))) (- ,flux_Dz_R ,flux_Dz_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- phi_R phi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- phi_R phi_L))) (- ,flux_phi_R ,flux_phi_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- alpha_R alpha_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- alpha_R alpha_L))) (- ,flux_alpha_R ,flux_alpha_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- beta_x_R beta_x_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_x_R beta_x_L))) (- ,flux_beta_x_R ,flux_beta_x_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- beta_y_R beta_y_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_y_R beta_y_L))) (- ,flux_beta_y_R ,flux_beta_y_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- beta_z_R beta_z_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_z_R beta_z_L))) (- ,flux_beta_z_R ,flux_beta_z_L)) (- ,sr ,sl))))
                (list `(- (* 0.5 (- Dx_R Dx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dx_R Dx_L))) (- ,flux_Dx_R ,flux_Dx_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Dy_R Dy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dy_R Dy_L))) (- ,flux_Dy_R ,flux_Dy_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Dz_R Dz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dz_R Dz_L))) (- ,flux_Dz_R ,flux_Dz_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- phi_R phi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- phi_R phi_L))) (- ,flux_phi_R ,flux_phi_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- alpha_R alpha_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- alpha_R alpha_L))) (- ,flux_alpha_R ,flux_alpha_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- beta_x_R beta_x_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_x_R beta_x_L))) (- ,flux_beta_x_R ,flux_beta_x_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- beta_y_R beta_y_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_y_R beta_y_L))) (- ,flux_beta_y_R ,flux_beta_y_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- beta_z_R beta_z_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_z_R beta_z_L))) (- ,flux_beta_z_R ,flux_beta_z_L)) (- ,sr ,sl))))
                )
               )
             )
           (let ([Ex_L `(+ (* alpha_L Dx_L) (- (* beta_y_L Bz_L) (* beta_z_L By_L)))]
                 [Ey_L `(- (* alpha_L Dy_L) (- (* beta_x_L Bz_L) (* beta_z_L Bx_L)))]
                 [Ez_L `(+ (* alpha_L Dz_L) (- (* beta_x_L By_L) (* beta_y_L Bx_L)))]
                 [Hx_L `(- (* alpha_L Bx_L) (- (* beta_y_L Dz_L) (* beta_z_L Dy_L)))]
                 [Hy_L `(+ (* alpha_L By_L) (- (* beta_x_L Dz_L) (* beta_z_L Dx_L)))]
                 [Hz_L `(- (* alpha_L Bz_L) (- (* beta_x_L Dy_L) (* beta_y_L Dx_L)))]
                 [Ex_R `(+ (* alpha_R Dx_R) (- (* beta_y_R Bz_R) (* beta_z_R By_R)))]
                 [Ey_R `(- (* alpha_R Dy_R) (- (* beta_x_R Bz_R) (* beta_z_R Bx_R)))]
                 [Ez_R `(+ (* alpha_R Dz_R) (- (* beta_x_R By_R) (* beta_y_R Bx_R)))]
                 [Hx_R `(- (* alpha_R Bx_R) (- (* beta_y_R Dz_R) (* beta_z_R Dy_R)))]
                 [Hy_R `(+ (* alpha_R By_R) (- (* beta_x_R Dz_R) (* beta_z_R Dx_R)))]
                 [Hz_R `(- (* alpha_R Bz_R) (- (* beta_x_R Dy_R) (* beta_y_R Dx_R)))])
             (let ([flux_Dx_L `(- (* (* c c) ,Hz_L))]
                   [flux_Dx_R `(- (* (* c c) ,Hz_R))]
                   [flux_Dy_L `(* (* c c) (* chi phi_L))]
                   [flux_Dy_R `(* (* c c) (* chi phi_R))]
                   [flux_Dz_L `(* (* c c) ,Hx_L)]
                   [flux_Dz_R `(* (* c c) ,Hx_R)]
                   [flux_Bx_L `,Ez_L]
                   [flux_Bx_R `,Ez_R]
                   [flux_By_L `(* gamma psi_L)]
                   [flux_By_R `(* gamma psi_R)]
                   [flux_Bz_L `(- ,Ex_L)]
                   [flux_Bz_R `(- ,Ex_R)]
                   [flux_phi_L `(* chi ,Ey_L)]
                   [flux_phi_R `(* chi ,Ey_R)]
                   [flux_psi_L `(* (* c c) (* gamma ,Hy_L))]
                   [flux_psi_R `(* (* c c) (* gamma ,Hy_R))]
                   [flux_alpha_L 0.0]
                   [flux_alpha_R 0.0]
                   [flux_beta_x_L 0.0]
                   [flux_beta_x_R 0.0]
                   [flux_beta_y_L 0.0]
                   [flux_beta_y_R 0.0]
                   [flux_beta_z_L 0.0]
                   [flux_beta_z_R 0.0]
                   [sl `(min (- (- (* alpha_L c)) beta_y_L)
                             (- (- (* alpha_R c)) beta_y_R))]
                   [sr `(max (- (* alpha_L c) beta_y_L)
                             (- (* alpha_R c) beta_y_R))])
               (list
                (list `(+ (* 0.5 (- Dx_R Dx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dx_R Dx_L))) (- ,flux_Dx_R ,flux_Dx_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Dy_R Dy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dy_R Dy_L))) (- ,flux_Dy_R ,flux_Dy_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Dz_R Dz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dz_R Dz_L))) (- ,flux_Dz_R ,flux_Dz_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- phi_R phi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- phi_R phi_L))) (- ,flux_phi_R ,flux_phi_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- alpha_R alpha_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- alpha_R alpha_L))) (- ,flux_alpha_R ,flux_alpha_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- beta_x_R beta_x_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_x_R beta_x_L))) (- ,flux_beta_x_R ,flux_beta_x_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- beta_y_R beta_y_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_y_R beta_y_L))) (- ,flux_beta_y_R ,flux_beta_y_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- beta_z_R beta_z_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_z_R beta_z_L))) (- ,flux_beta_z_R ,flux_beta_z_L)) (- ,sr ,sl))))
                (list `(- (* 0.5 (- Dx_R Dx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dx_R Dx_L))) (- ,flux_Dx_R ,flux_Dx_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Dy_R Dy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dy_R Dy_L))) (- ,flux_Dy_R ,flux_Dy_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Dz_R Dz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dz_R Dz_L))) (- ,flux_Dz_R ,flux_Dz_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- phi_R phi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- phi_R phi_L))) (- ,flux_phi_R ,flux_phi_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- alpha_R alpha_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- alpha_R alpha_L))) (- ,flux_alpha_R ,flux_alpha_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- beta_x_R beta_x_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_x_R beta_x_L))) (- ,flux_beta_x_R ,flux_beta_x_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- beta_y_R beta_y_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_y_R beta_y_L))) (- ,flux_beta_y_R ,flux_beta_y_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- beta_z_R beta_z_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_z_R beta_z_L))) (- ,flux_beta_z_R ,flux_beta_z_L)) (- ,sr ,sl))))
                )
               )
             )
           (let ([Ex_L `(+ (* alpha_L Dx_L) (- (* beta_y_L Bz_L) (* beta_z_L By_L)))]
                 [Ey_L `(- (* alpha_L Dy_L) (- (* beta_x_L Bz_L) (* beta_z_L Bx_L)))]
                 [Ez_L `(+ (* alpha_L Dz_L) (- (* beta_x_L By_L) (* beta_y_L Bx_L)))]
                 [Hx_L `(- (* alpha_L Bx_L) (- (* beta_y_L Dz_L) (* beta_z_L Dy_L)))]
                 [Hy_L `(+ (* alpha_L By_L) (- (* beta_x_L Dz_L) (* beta_z_L Dx_L)))]
                 [Hz_L `(- (* alpha_L Bz_L) (- (* beta_x_L Dy_L) (* beta_y_L Dx_L)))]
                 [Ex_R `(+ (* alpha_R Dx_R) (- (* beta_y_R Bz_R) (* beta_z_R By_R)))]
                 [Ey_R `(- (* alpha_R Dy_R) (- (* beta_x_R Bz_R) (* beta_z_R Bx_R)))]
                 [Ez_R `(+ (* alpha_R Dz_R) (- (* beta_x_R By_R) (* beta_y_R Bx_R)))]
                 [Hx_R `(- (* alpha_R Bx_R) (- (* beta_y_R Dz_R) (* beta_z_R Dy_R)))]
                 [Hy_R `(+ (* alpha_R By_R) (- (* beta_x_R Dz_R) (* beta_z_R Dx_R)))]
                 [Hz_R `(- (* alpha_R Bz_R) (- (* beta_x_R Dy_R) (* beta_y_R Dx_R)))])
             (let ([flux_Dx_L `(* (* c c) ,Hy_L)]
                   [flux_Dx_R `(* (* c c) ,Hy_R)]
                   [flux_Dy_L `(- (* (* c c) ,Hx_L))]
                   [flux_Dy_R `(- (* (* c c) ,Hx_R))]
                   [flux_Dz_L `(* (* c c) (* chi phi_L))]
                   [flux_Dz_R `(* (* c c) (* chi phi_R))]
                   [flux_Bx_L `(- ,Ey_L)]
                   [flux_Bx_R `(- ,Ey_R)]
                   [flux_By_L `,Ex_L]
                   [flux_By_R `,Ex_R]
                   [flux_Bz_L `(* gamma psi_L)]
                   [flux_Bz_R `(* gamma psi_R)]
                   [flux_phi_L `(* chi ,Ez_L)]
                   [flux_phi_R `(* chi ,Ez_R)]
                   [flux_psi_L `(* (* c c) (* gamma ,Hz_L))]
                   [flux_psi_R `(* (* c c) (* gamma ,Hz_R))]
                   [flux_alpha_L 0.0]
                   [flux_alpha_R 0.0]
                   [flux_beta_x_L 0.0]
                   [flux_beta_x_R 0.0]
                   [flux_beta_y_L 0.0]
                   [flux_beta_y_R 0.0]
                   [flux_beta_z_L 0.0]
                   [flux_beta_z_R 0.0]
                   [sl `(min (- (- (* alpha_L c)) beta_z_L)
                             (- (- (* alpha_R c)) beta_z_R))]
                   [sr `(max (- (* alpha_L c) beta_z_L)
                             (- (* alpha_R c) beta_z_R))])
               (list
                (list `(+ (* 0.5 (- Dx_R Dx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dx_R Dx_L))) (- ,flux_Dx_R ,flux_Dx_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Dy_R Dy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dy_R Dy_L))) (- ,flux_Dy_R ,flux_Dy_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Dz_R Dz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dz_R Dz_L))) (- ,flux_Dz_R ,flux_Dz_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- phi_R phi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- phi_R phi_L))) (- ,flux_phi_R ,flux_phi_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- alpha_R alpha_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- alpha_R alpha_L))) (- ,flux_alpha_R ,flux_alpha_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- beta_x_R beta_x_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_x_R beta_x_L))) (- ,flux_beta_x_R ,flux_beta_x_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- beta_y_R beta_y_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_y_R beta_y_L))) (- ,flux_beta_y_R ,flux_beta_y_L)) (- ,sr ,sl)))
                      `(+ (* 0.5 (- beta_z_R beta_z_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_z_R beta_z_L))) (- ,flux_beta_z_R ,flux_beta_z_L)) (- ,sr ,sl))))
                (list `(- (* 0.5 (- Dx_R Dx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dx_R Dx_L))) (- ,flux_Dx_R ,flux_Dx_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Dy_R Dy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dy_R Dy_L))) (- ,flux_Dy_R ,flux_Dy_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Dz_R Dz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Dz_R Dz_L))) (- ,flux_Dz_R ,flux_Dz_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- phi_R phi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- phi_R phi_L))) (- ,flux_phi_R ,flux_phi_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- alpha_R alpha_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- alpha_R alpha_L))) (- ,flux_alpha_R ,flux_alpha_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- beta_x_R beta_x_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_x_R beta_x_L))) (- ,flux_beta_x_R ,flux_beta_x_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- beta_y_R beta_y_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_y_R beta_y_L))) (- ,flux_beta_y_R ,flux_beta_y_L)) (- ,sr ,sl)))
                      `(- (* 0.5 (- beta_z_R beta_z_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- beta_z_R beta_z_L))) (- ,flux_beta_z_R ,flux_beta_z_L)) (- ,sr ,sl))))
                )
               )
             )
           )
   'speeds (list
            (let ([sl `(min (- (- (* alpha_L c)) beta_x_L)
                            (- (- (* alpha_R c)) beta_x_R))]
                  [sr `(max (- (* alpha_L c) beta_x_L)
                            (- (* alpha_R c) beta_x_R))])
              (list sl sr))
            (let ([sl `(min (- (- (* alpha_L c)) beta_y_L)
                            (- (- (* alpha_R c)) beta_y_R))]
                  [sr `(max (- (* alpha_L c) beta_y_L)
                            (- (* alpha_R c) beta_y_R))])
              (list sl sr))
            (let ([sl `(min (- (- (* alpha_L c)) beta_z_L)
                            (- (- (* alpha_R c)) beta_z_R))]
                  [sr `(max (- (* alpha_L c) beta_z_L)
                            (- (* alpha_R c) beta_z_R))])
              (list sl sr)))
   )
  )

(define minmod-3d
  (hash
   'name "minmod"
   'order 2
   'left-reconstruction (list
                         (let ([minmod_Dx `(+ (max 0.0 (min (- Dx Dx_L) (- Dx_R Dx))) (min 0.0 (max (- Dx Dx_L) (- Dx_R Dx))))]
                               [minmod_Dy `(+ (max 0.0 (min (- Dy Dy_L) (- Dy_R Dy))) (min 0.0 (max (- Dy Dy_L) (- Dy_R Dy))))]
                               [minmod_Dz `(+ (max 0.0 (min (- Dz Dz_L) (- Dz_R Dz))) (min 0.0 (max (- Dz Dz_L) (- Dz_R Dz))))]
                               [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                               [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                               [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                               [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                               [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))]
                               [minmod_alpha `(+ (max 0.0 (min (- alpha alpha_L) (- alpha_R alpha))) (min 0.0 (max (- alpha alpha_L) (- alpha_R alpha))))]
                               [minmod_beta_x `(+ (max 0.0 (min (- beta_x beta_x_L) (- beta_x_R beta_x))) (min 0.0 (max (- beta_x beta_x_L) (- beta_x_R beta_x))))]
                               [minmod_beta_y `(+ (max 0.0 (min (- beta_y beta_y_L) (- beta_y_R beta_y))) (min 0.0 (max (- beta_y beta_y_L) (- beta_y_R beta_y))))]
                               [minmod_beta_z `(+ (max 0.0 (min (- beta_z beta_z_L) (- beta_z_R beta_z))) (min 0.0 (max (- beta_z beta_z_L) (- beta_z_R beta_z))))])
                           (list `(- Dx (* 0.5 ,minmod_Dx))
                                 `(- Dy (* 0.5 ,minmod_Dy))
                                 `(- Dz (* 0.5 ,minmod_Dz))
                                 `(- Bx (* 0.5 ,minmod_Bx))
                                 `(- By (* 0.5 ,minmod_By))
                                 `(- Bz (* 0.5 ,minmod_Bz))
                                 `(- phi (* 0.5 ,minmod_phi))
                                 `(- psi (* 0.5 ,minmod_psi))
                                 `(- alpha (* 0.5 ,minmod_alpha))
                                 `(- beta_x (* 0.5 ,minmod_beta_x))
                                 `(- beta_y (* 0.5 ,minmod_beta_y))
                                 `(- beta_z (* 0.5 ,minmod_beta_z))))
                         (let ([minmod_Dx `(+ (max 0.0 (min (- Dx Dx_L) (- Dx_R Dx))) (min 0.0 (max (- Dx Dx_L) (- Dx_R Dx))))]
                               [minmod_Dy `(+ (max 0.0 (min (- Dy Dy_L) (- Dy_R Dy))) (min 0.0 (max (- Dy Dy_L) (- Dy_R Dy))))]
                               [minmod_Dz `(+ (max 0.0 (min (- Dz Dz_L) (- Dz_R Dz))) (min 0.0 (max (- Dz Dz_L) (- Dz_R Dz))))]
                               [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                               [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                               [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                               [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                               [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))]
                               [minmod_alpha `(+ (max 0.0 (min (- alpha alpha_L) (- alpha_R alpha))) (min 0.0 (max (- alpha alpha_L) (- alpha_R alpha))))]
                               [minmod_beta_x `(+ (max 0.0 (min (- beta_x beta_x_L) (- beta_x_R beta_x))) (min 0.0 (max (- beta_x beta_x_L) (- beta_x_R beta_x))))]
                               [minmod_beta_y `(+ (max 0.0 (min (- beta_y beta_y_L) (- beta_y_R beta_y))) (min 0.0 (max (- beta_y beta_y_L) (- beta_y_R beta_y))))]
                               [minmod_beta_z `(+ (max 0.0 (min (- beta_z beta_z_L) (- beta_z_R beta_z))) (min 0.0 (max (- beta_z beta_z_L) (- beta_z_R beta_z))))])
                           (list `(- Dx (* 0.5 ,minmod_Dx))
                                 `(- Dy (* 0.5 ,minmod_Dy))
                                 `(- Dz (* 0.5 ,minmod_Dz))
                                 `(- Bx (* 0.5 ,minmod_Bx))
                                 `(- By (* 0.5 ,minmod_By))
                                 `(- Bz (* 0.5 ,minmod_Bz))
                                 `(- phi (* 0.5 ,minmod_phi))
                                 `(- psi (* 0.5 ,minmod_psi))
                                 `(- alpha (* 0.5 ,minmod_alpha))
                                 `(- beta_x (* 0.5 ,minmod_beta_x))
                                 `(- beta_y (* 0.5 ,minmod_beta_y))
                                 `(- beta_z (* 0.5 ,minmod_beta_z))))
                         (let ([minmod_Dx `(+ (max 0.0 (min (- Dx Dx_L) (- Dx_R Dx))) (min 0.0 (max (- Dx Dx_L) (- Dx_R Dx))))]
                               [minmod_Dy `(+ (max 0.0 (min (- Dy Dy_L) (- Dy_R Dy))) (min 0.0 (max (- Dy Dy_L) (- Dy_R Dy))))]
                               [minmod_Dz `(+ (max 0.0 (min (- Dz Dz_L) (- Dz_R Dz))) (min 0.0 (max (- Dz Dz_L) (- Dz_R Dz))))]
                               [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                               [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                               [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                               [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                               [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))]
                               [minmod_alpha `(+ (max 0.0 (min (- alpha alpha_L) (- alpha_R alpha))) (min 0.0 (max (- alpha alpha_L) (- alpha_R alpha))))]
                               [minmod_beta_x `(+ (max 0.0 (min (- beta_x beta_x_L) (- beta_x_R beta_x))) (min 0.0 (max (- beta_x beta_x_L) (- beta_x_R beta_x))))]
                               [minmod_beta_y `(+ (max 0.0 (min (- beta_y beta_y_L) (- beta_y_R beta_y))) (min 0.0 (max (- beta_y beta_y_L) (- beta_y_R beta_y))))]
                               [minmod_beta_z `(+ (max 0.0 (min (- beta_z beta_z_L) (- beta_z_R beta_z))) (min 0.0 (max (- beta_z beta_z_L) (- beta_z_R beta_z))))])
                           (list `(- Dx (* 0.5 ,minmod_Dx))
                                 `(- Dy (* 0.5 ,minmod_Dy))
                                 `(- Dz (* 0.5 ,minmod_Dz))
                                 `(- Bx (* 0.5 ,minmod_Bx))
                                 `(- By (* 0.5 ,minmod_By))
                                 `(- Bz (* 0.5 ,minmod_Bz))
                                 `(- phi (* 0.5 ,minmod_phi))
                                 `(- psi (* 0.5 ,minmod_psi))
                                 `(- alpha (* 0.5 ,minmod_alpha))
                                 `(- beta_x (* 0.5 ,minmod_beta_x))
                                 `(- beta_y (* 0.5 ,minmod_beta_y))
                                 `(- beta_z (* 0.5 ,minmod_beta_z)))))
   'right-reconstruction (list
                          (let ([minmod_Dx `(+ (max 0.0 (min (- Dx Dx_L) (- Dx_R Dx))) (min 0.0 (max (- Dx Dx_L) (- Dx_R Dx))))]
                                [minmod_Dy `(+ (max 0.0 (min (- Dy Dy_L) (- Dy_R Dy))) (min 0.0 (max (- Dy Dy_L) (- Dy_R Dy))))]
                                [minmod_Dz `(+ (max 0.0 (min (- Dz Dz_L) (- Dz_R Dz))) (min 0.0 (max (- Dz Dz_L) (- Dz_R Dz))))]
                                [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                                [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                                [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                                [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                                [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))]
                                [minmod_alpha `(+ (max 0.0 (min (- alpha alpha_L) (- alpha_R alpha))) (min 0.0 (max (- alpha alpha_L) (- alpha_R alpha))))]
                                [minmod_beta_x `(+ (max 0.0 (min (- beta_x beta_x_L) (- beta_x_R beta_x))) (min 0.0 (max (- beta_x beta_x_L) (- beta_x_R beta_x))))]
                                [minmod_beta_y `(+ (max 0.0 (min (- beta_y beta_y_L) (- beta_y_R beta_y))) (min 0.0 (max (- beta_y beta_y_L) (- beta_y_R beta_y))))]
                                [minmod_beta_z `(+ (max 0.0 (min (- beta_z beta_z_L) (- beta_z_R beta_z))) (min 0.0 (max (- beta_z beta_z_L) (- beta_z_R beta_z))))])
                            (list `(+ Dx (* 0.5 ,minmod_Dx))
                                  `(+ Dy (* 0.5 ,minmod_Dy))
                                  `(+ Dz (* 0.5 ,minmod_Dz))
                                  `(+ Bx (* 0.5 ,minmod_Bx))
                                  `(+ By (* 0.5 ,minmod_By))
                                  `(+ Bz (* 0.5 ,minmod_Bz))
                                  `(+ phi (* 0.5 ,minmod_phi))
                                  `(+ psi (* 0.5 ,minmod_psi))
                                  `(+ alpha (* 0.5 ,minmod_alpha))
                                  `(+ beta_x (* 0.5 ,minmod_beta_x))
                                  `(+ beta_y (* 0.5 ,minmod_beta_y))
                                  `(+ beta_z (* 0.5 ,minmod_beta_z))))
                          (let ([minmod_Dx `(+ (max 0.0 (min (- Dx Dx_L) (- Dx_R Dx))) (min 0.0 (max (- Dx Dx_L) (- Dx_R Dx))))]
                                [minmod_Dy `(+ (max 0.0 (min (- Dy Dy_L) (- Dy_R Dy))) (min 0.0 (max (- Dy Dy_L) (- Dy_R Dy))))]
                                [minmod_Dz `(+ (max 0.0 (min (- Dz Dz_L) (- Dz_R Dz))) (min 0.0 (max (- Dz Dz_L) (- Dz_R Dz))))]
                                [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                                [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                                [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                                [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                                [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))]
                                [minmod_alpha `(+ (max 0.0 (min (- alpha alpha_L) (- alpha_R alpha))) (min 0.0 (max (- alpha alpha_L) (- alpha_R alpha))))]
                                [minmod_beta_x `(+ (max 0.0 (min (- beta_x beta_x_L) (- beta_x_R beta_x))) (min 0.0 (max (- beta_x beta_x_L) (- beta_x_R beta_x))))]
                                [minmod_beta_y `(+ (max 0.0 (min (- beta_y beta_y_L) (- beta_y_R beta_y))) (min 0.0 (max (- beta_y beta_y_L) (- beta_y_R beta_y))))]
                                [minmod_beta_z `(+ (max 0.0 (min (- beta_z beta_z_L) (- beta_z_R beta_z))) (min 0.0 (max (- beta_z beta_z_L) (- beta_z_R beta_z))))])
                            (list `(+ Dx (* 0.5 ,minmod_Dx))
                                  `(+ Dy (* 0.5 ,minmod_Dy))
                                  `(+ Dz (* 0.5 ,minmod_Dz))
                                  `(+ Bx (* 0.5 ,minmod_Bx))
                                  `(+ By (* 0.5 ,minmod_By))
                                  `(+ Bz (* 0.5 ,minmod_Bz))
                                  `(+ phi (* 0.5 ,minmod_phi))
                                  `(+ psi (* 0.5 ,minmod_psi))
                                  `(+ alpha (* 0.5 ,minmod_alpha))
                                  `(+ beta_x (* 0.5 ,minmod_beta_x))
                                  `(+ beta_y (* 0.5 ,minmod_beta_y))
                                  `(+ beta_z (* 0.5 ,minmod_beta_z))))
                          (let ([minmod_Dx `(+ (max 0.0 (min (- Dx Dx_L) (- Dx_R Dx))) (min 0.0 (max (- Dx Dx_L) (- Dx_R Dx))))]
                                [minmod_Dy `(+ (max 0.0 (min (- Dy Dy_L) (- Dy_R Dy))) (min 0.0 (max (- Dy Dy_L) (- Dy_R Dy))))]
                                [minmod_Dz `(+ (max 0.0 (min (- Dz Dz_L) (- Dz_R Dz))) (min 0.0 (max (- Dz Dz_L) (- Dz_R Dz))))]
                                [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                                [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                                [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                                [minmod_phi `(+ (max 0.0 (min (- phi phi_L) (- phi_R phi))) (min 0.0 (max (- phi phi_L) (- phi_R phi))))]
                                [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))]
                                [minmod_alpha `(+ (max 0.0 (min (- alpha alpha_L) (- alpha_R alpha))) (min 0.0 (max (- alpha alpha_L) (- alpha_R alpha))))]
                                [minmod_beta_x `(+ (max 0.0 (min (- beta_x beta_x_L) (- beta_x_R beta_x))) (min 0.0 (max (- beta_x beta_x_L) (- beta_x_R beta_x))))]
                                [minmod_beta_y `(+ (max 0.0 (min (- beta_y beta_y_L) (- beta_y_R beta_y))) (min 0.0 (max (- beta_y beta_y_L) (- beta_y_R beta_y))))]
                                [minmod_beta_z `(+ (max 0.0 (min (- beta_z beta_z_L) (- beta_z_R beta_z))) (min 0.0 (max (- beta_z beta_z_L) (- beta_z_R beta_z))))])
                            (list `(+ Dx (* 0.5 ,minmod_Dx))
                                  `(+ Dy (* 0.5 ,minmod_Dy))
                                  `(+ Dz (* 0.5 ,minmod_Dz))
                                  `(+ Bx (* 0.5 ,minmod_Bx))
                                  `(+ By (* 0.5 ,minmod_By))
                                  `(+ Bz (* 0.5 ,minmod_Bz))
                                  `(+ phi (* 0.5 ,minmod_phi))
                                  `(+ psi (* 0.5 ,minmod_psi))
                                  `(+ alpha (* 0.5 ,minmod_alpha))
                                  `(+ beta_x (* 0.5 ,minmod_beta_x))
                                  `(+ beta_y (* 0.5 ,minmod_beta_y))
                                  `(+ beta_z (* 0.5 ,minmod_beta_z)))))
   )
  )

(define ssp-rk3-3d
  (hash
   'name "ssp-rk3"
   'order 3
   'stages (list
            (list
             (list `(+ Dx0 (* dt Dx0_rhs))
                   `(+ Dy0 (* dt Dy0_rhs))
                   `(+ Dz0 (* dt Dz0_rhs))
                   `(+ Bx0 (* dt Bx0_rhs))
                   `(+ By0 (* dt By0_rhs))
                   `(+ Bz0 (* dt Bz0_rhs))
                   `(+ phi0 (* dt phi0_rhs))
                   `(+ psi0 (* dt psi0_rhs))
                   `(+ alpha0 (* dt alpha0_rhs))
                   `(+ beta_x0 (* dt beta_x0_rhs))
                   `(+ beta_y0 (* dt beta_y0_rhs))
                   `(+ beta_z0 (* dt beta_z0_rhs)))
             (list `(+ (* 0.75 Dx0) (* 0.25 (+ Dx1 (* dt Dx1_rhs))))
                   `(+ (* 0.75 Dy0) (* 0.25 (+ Dy1 (* dt Dy1_rhs))))
                   `(+ (* 0.75 Dz0) (* 0.25 (+ Dz1 (* dt Dz1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                   `(+ (* 0.75 phi0) (* 0.25 (+ phi1 (* dt phi1_rhs))))
                   `(+ (* 0.75 psi0) (* 0.25 (+ psi1 (* dt psi1_rhs))))
                   `(+ (* 0.75 alpha0) (* 0.25 (+ alpha1 (* dt alpha1_rhs))))
                   `(+ (* 0.75 beta_x0) (* 0.25 (+ beta_x1 (* dt beta_x1_rhs))))
                   `(+ (* 0.75 beta_y0) (* 0.25 (+ beta_y1 (* dt beta_y1_rhs))))
                   `(+ (* 0.75 beta_z0) (* 0.25 (+ beta_z1 (* dt beta_z1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) Dx0) (* (/ 2.0 3.0) (+ Dx2 (* dt Dx2_rhs))))
                   `(+ (* (/ 1.0 3.0) Dy0) (* (/ 2.0 3.0) (+ Dy2 (* dt Dy2_rhs))))
                   `(+ (* (/ 1.0 3.0) Dz0) (* (/ 2.0 3.0) (+ Dz2 (* dt Dz2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                   `(+ (* (/ 1.0 3.0) phi0) (* (/ 2.0 3.0) (+ phi2 (* dt phi2_rhs))))
                   `(+ (* (/ 1.0 3.0) psi0) (* (/ 2.0 3.0) (+ psi2 (* dt psi2_rhs))))
                   `(+ (* (/ 1.0 3.0) alpha0) (* (/ 2.0 3.0) (+ alpha2 (* dt alpha2_rhs))))
                   `(+ (* (/ 1.0 3.0) beta_x0) (* (/ 2.0 3.0) (+ beta_x2 (* dt beta_x2_rhs))))
                   `(+ (* (/ 1.0 3.0) beta_y0) (* (/ 2.0 3.0) (+ beta_y2 (* dt beta_y2_rhs))))
                   `(+ (* (/ 1.0 3.0) beta_z0) (* (/ 2.0 3.0) (+ beta_z2 (* dt beta_z2_rhs)))))
             )
            (list
             (list `(+ Dx0 (* dt Dx0_rhs))
                   `(+ Dy0 (* dt Dy0_rhs))
                   `(+ Dz0 (* dt Dz0_rhs))
                   `(+ Bx0 (* dt Bx0_rhs))
                   `(+ By0 (* dt By0_rhs))
                   `(+ Bz0 (* dt Bz0_rhs))
                   `(+ phi0 (* dt phi0_rhs))
                   `(+ psi0 (* dt psi0_rhs))
                   `(+ alpha0 (* dt alpha0_rhs))
                   `(+ beta_x0 (* dt beta_x0_rhs))
                   `(+ beta_y0 (* dt beta_y0_rhs))
                   `(+ beta_z0 (* dt beta_z0_rhs)))
             (list `(+ (* 0.75 Dx0) (* 0.25 (+ Dx1 (* dt Dx1_rhs))))
                   `(+ (* 0.75 Dy0) (* 0.25 (+ Dy1 (* dt Dy1_rhs))))
                   `(+ (* 0.75 Dz0) (* 0.25 (+ Dz1 (* dt Dz1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                   `(+ (* 0.75 phi0) (* 0.25 (+ phi1 (* dt phi1_rhs))))
                   `(+ (* 0.75 psi0) (* 0.25 (+ psi1 (* dt psi1_rhs))))
                   `(+ (* 0.75 alpha0) (* 0.25 (+ alpha1 (* dt alpha1_rhs))))
                   `(+ (* 0.75 beta_x0) (* 0.25 (+ beta_x1 (* dt beta_x1_rhs))))
                   `(+ (* 0.75 beta_y0) (* 0.25 (+ beta_y1 (* dt beta_y1_rhs))))
                   `(+ (* 0.75 beta_z0) (* 0.25 (+ beta_z1 (* dt beta_z1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) Dx0) (* (/ 2.0 3.0) (+ Dx2 (* dt Dx2_rhs))))
                   `(+ (* (/ 1.0 3.0) Dy0) (* (/ 2.0 3.0) (+ Dy2 (* dt Dy2_rhs))))
                   `(+ (* (/ 1.0 3.0) Dz0) (* (/ 2.0 3.0) (+ Dz2 (* dt Dz2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                   `(+ (* (/ 1.0 3.0) phi0) (* (/ 2.0 3.0) (+ phi2 (* dt phi2_rhs))))
                   `(+ (* (/ 1.0 3.0) psi0) (* (/ 2.0 3.0) (+ psi2 (* dt psi2_rhs))))
                   `(+ (* (/ 1.0 3.0) alpha0) (* (/ 2.0 3.0) (+ alpha2 (* dt alpha2_rhs))))
                   `(+ (* (/ 1.0 3.0) beta_x0) (* (/ 2.0 3.0) (+ beta_x2 (* dt beta_x2_rhs))))
                   `(+ (* (/ 1.0 3.0) beta_y0) (* (/ 2.0 3.0) (+ beta_y2 (* dt beta_y2_rhs))))
                   `(+ (* (/ 1.0 3.0) beta_z0) (* (/ 2.0 3.0) (+ beta_z2 (* dt beta_z2_rhs)))))
             )
            (list
             (list `(+ Dx0 (* dt Dx0_rhs))
                   `(+ Dy0 (* dt Dy0_rhs))
                   `(+ Dz0 (* dt Dz0_rhs))
                   `(+ Bx0 (* dt Bx0_rhs))
                   `(+ By0 (* dt By0_rhs))
                   `(+ Bz0 (* dt Bz0_rhs))
                   `(+ phi0 (* dt phi0_rhs))
                   `(+ psi0 (* dt psi0_rhs))
                   `(+ alpha0 (* dt alpha0_rhs))
                   `(+ beta_x0 (* dt beta_x0_rhs))
                   `(+ beta_y0 (* dt beta_y0_rhs))
                   `(+ beta_z0 (* dt beta_z0_rhs)))
             (list `(+ (* 0.75 Dx0) (* 0.25 (+ Dx1 (* dt Dx1_rhs))))
                   `(+ (* 0.75 Dy0) (* 0.25 (+ Dy1 (* dt Dy1_rhs))))
                   `(+ (* 0.75 Dz0) (* 0.25 (+ Dz1 (* dt Dz1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                   `(+ (* 0.75 phi0) (* 0.25 (+ phi1 (* dt phi1_rhs))))
                   `(+ (* 0.75 psi0) (* 0.25 (+ psi1 (* dt psi1_rhs))))
                   `(+ (* 0.75 alpha0) (* 0.25 (+ alpha1 (* dt alpha1_rhs))))
                   `(+ (* 0.75 beta_x0) (* 0.25 (+ beta_x1 (* dt beta_x1_rhs))))
                   `(+ (* 0.75 beta_y0) (* 0.25 (+ beta_y1 (* dt beta_y1_rhs))))
                   `(+ (* 0.75 beta_z0) (* 0.25 (+ beta_z1 (* dt beta_z1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) Dx0) (* (/ 2.0 3.0) (+ Dx2 (* dt Dx2_rhs))))
                   `(+ (* (/ 1.0 3.0) Dy0) (* (/ 2.0 3.0) (+ Dy2 (* dt Dy2_rhs))))
                   `(+ (* (/ 1.0 3.0) Dz0) (* (/ 2.0 3.0) (+ Dz2 (* dt Dz2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                   `(+ (* (/ 1.0 3.0) phi0) (* (/ 2.0 3.0) (+ phi2 (* dt phi2_rhs))))
                   `(+ (* (/ 1.0 3.0) psi0) (* (/ 2.0 3.0) (+ psi2 (* dt psi2_rhs))))
                   `(+ (* (/ 1.0 3.0) alpha0) (* (/ 2.0 3.0) (+ alpha2 (* dt alpha2_rhs))))
                   `(+ (* (/ 1.0 3.0) beta_x0) (* (/ 2.0 3.0) (+ beta_x2 (* dt beta_x2_rhs))))
                   `(+ (* (/ 1.0 3.0) beta_y0) (* (/ 2.0 3.0) (+ beta_y2 (* dt beta_y2_rhs))))
                   `(+ (* (/ 1.0 3.0) beta_z0) (* (/ 2.0 3.0) (+ beta_z2 (* dt beta_z2_rhs)))))
             )
            )
   'source-stages (list
                   (list `(+ Dx0 (* dt Dx0_rhs))
                         `(+ Dy0 (* dt Dy0_rhs))
                         `(+ Dz0 (* dt Dz0_rhs))
                         `(+ Bx0 (* dt Bx0_rhs))
                         `(+ By0 (* dt By0_rhs))
                         `(+ Bz0 (* dt Bz0_rhs))
                         `(+ phi0 (* dt phi0_rhs))
                         `(+ psi0 (* dt psi0_rhs))
                         `(+ alpha0 (* dt alpha0_rhs))
                         `(+ beta_x0 (* dt beta_x0_rhs))
                         `(+ beta_y0 (* dt beta_y0_rhs))
                         `(+ beta_z0 (* dt beta_z0_rhs)))
                   (list `(+ (* 0.75 Dx0) (* 0.25 (+ Dx1 (* dt Dx1_rhs))))
                         `(+ (* 0.75 Dy0) (* 0.25 (+ Dy1 (* dt Dy1_rhs))))
                         `(+ (* 0.75 Dz0) (* 0.25 (+ Dz1 (* dt Dz1_rhs))))
                         `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                         `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                         `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                         `(+ (* 0.75 phi0) (* 0.25 (+ phi1 (* dt phi1_rhs))))
                         `(+ (* 0.75 psi0) (* 0.25 (+ psi1 (* dt psi1_rhs))))
                         `(+ (* 0.75 alpha0) (* 0.25 (+ alpha1 (* dt alpha1_rhs))))
                         `(+ (* 0.75 beta_x0) (* 0.25 (+ beta_x1 (* dt beta_x1_rhs))))
                         `(+ (* 0.75 beta_y0) (* 0.25 (+ beta_y1 (* dt beta_y1_rhs))))
                         `(+ (* 0.75 beta_z0) (* 0.25 (+ beta_z1 (* dt beta_z1_rhs)))))
                   (list `(+ (* (/ 1.0 3.0) Dx0) (* (/ 2.0 3.0) (+ Dx2 (* dt Dx2_rhs))))
                         `(+ (* (/ 1.0 3.0) Dy0) (* (/ 2.0 3.0) (+ Dy2 (* dt Dy2_rhs))))
                         `(+ (* (/ 1.0 3.0) Dz0) (* (/ 2.0 3.0) (+ Dz2 (* dt Dz2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                         `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                         `(+ (* (/ 1.0 3.0) phi0) (* (/ 2.0 3.0) (+ phi2 (* dt phi2_rhs))))
                         `(+ (* (/ 1.0 3.0) psi0) (* (/ 2.0 3.0) (+ psi2 (* dt psi2_rhs))))
                         `(+ (* (/ 1.0 3.0) alpha0) (* (/ 2.0 3.0) (+ alpha2 (* dt alpha2_rhs))))
                         `(+ (* (/ 1.0 3.0) beta_x0) (* (/ 2.0 3.0) (+ beta_x2 (* dt beta_x2_rhs))))
                         `(+ (* (/ 1.0 3.0) beta_y0) (* (/ 2.0 3.0) (+ beta_y2 (* dt beta_y2_rhs))))
                         `(+ (* (/ 1.0 3.0) beta_z0) (* (/ 2.0 3.0) (+ beta_z2 (* dt beta_z2_rhs)))))
                   )
   )
  )
                            