
#lang racket

(define gr-hyperbolic-maxwell-2d
  (hash
   'name "gr-hyperbolic-maxwell-2d"
   'coordinates (list `x `y)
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
                      0.0))
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   )
  )

(define hll-p1-modal-dg-2d
  (hash
   'name "hll-p1-modal-dg"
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
              (list sl sr)))
   )
  )

(define p1-modal-dg-gr-hyperbolic-maxwell-2d
  (hash
   'name "p1-modal-dg-gr-hyperbolic-maxwell-2d"
   'order 2
   'basis (list
           (list
            1.0
            `xi)
           (list
            1.0
            `eta))
   'left-reconstruction (list
                         (list
                          `(+ (- Dx_0 Dx_1) (* eta (- Dx_2 Dx_3)))
                          `(+ (- Dy_0 Dy_1) (* eta (- Dy_2 Dy_3)))
                          `(+ (- Dz_0 Dz_1) (* eta (- Dz_2 Dz_3)))
                          `(+ (- Bx_0 Bx_1) (* eta (- Bx_2 Bx_3)))
                          `(+ (- By_0 By_1) (* eta (- By_2 By_3)))
                          `(+ (- Bz_0 Bz_1) (* eta (- Bz_2 Bz_3)))
                          `(+ (- phi_0 phi_1) (* eta (- phi_2 phi_3)))
                          `(+ (- psi_0 psi_1) (* eta (- psi_2 psi_3)))
                          `(+ (- alpha_0 alpha_1) (* eta (- alpha_2 alpha_3)))
                          `(+ (- beta_x_0 beta_x_1) (* eta (- beta_x_2 beta_x_3)))
                          `(+ (- beta_y_0 beta_y_1) (* eta (- beta_y_2 beta_y_3)))
                          `(+ (- beta_z_0 beta_z_1) (* eta (- beta_z_2 beta_z_3))))
                         (list
                          `(+ (- Dx_0 Dx_2) (* xi (- Dx_1 Dx_3)))
                          `(+ (- Dy_0 Dy_2) (* xi (- Dy_1 Dy_3)))
                          `(+ (- Dz_0 Dz_2) (* xi (- Dz_1 Dz_3)))
                          `(+ (- Bx_0 Bx_2) (* xi (- Bx_1 Bx_3)))
                          `(+ (- By_0 By_2) (* xi (- By_1 By_3)))
                          `(+ (- Bz_0 Bz_2) (* xi (- Bz_1 Bz_3)))
                          `(+ (- phi_0 phi_2) (* xi (- phi_1 phi_3)))
                          `(+ (- psi_0 psi_2) (* xi (- psi_1 psi_3)))
                          `(+ (- alpha_0 alpha_2) (* xi (- alpha_1 alpha_3)))
                          `(+ (- beta_x_0 beta_x_2) (* xi (- beta_x_1 beta_x_3)))
                          `(+ (- beta_y_0 beta_y_2) (* xi (- beta_y_1 beta_y_3)))
                          `(+ (- beta_z_0 beta_z_2) (* xi (- beta_z_1 beta_z_3)))))
   'right-reconstruction (list
                          (list
                           `(+ (+ Dx_0 Dx_1) (* eta (+ Dx_2 Dx_3)))
                           `(+ (+ Dy_0 Dy_1) (* eta (+ Dy_2 Dy_3)))
                           `(+ (+ Dz_0 Dz_1) (* eta (+ Dz_2 Dz_3)))
                           `(+ (+ Bx_0 Bx_1) (* eta (+ Bx_2 Bx_3)))
                           `(+ (+ By_0 By_1) (* eta (+ By_2 By_3)))
                           `(+ (+ Bz_0 Bz_1) (* eta (+ Bz_2 Bz_3)))
                           `(+ (+ phi_0 phi_1) (* eta (+ phi_2 phi_3)))
                           `(+ (+ psi_0 psi_1) (* eta (+ psi_2 psi_3)))
                           `(+ (+ alpha_0 alpha_1) (* eta (+ alpha_2 alpha_3)))
                           `(+ (+ beta_x_0 beta_x_1) (* eta (+ beta_x_2 beta_x_3)))
                           `(+ (+ beta_y_0 beta_y_1) (* eta (+ beta_y_2 beta_y_3)))
                           `(+ (+ beta_z_0 beta_z_1) (* eta (+ beta_z_2 beta_z_3))))
                          (list
                           `(+ (+ Dx_0 Dx_2) (* xi (+ Dx_1 Dx_3)))
                           `(+ (+ Dy_0 Dy_2) (* xi (+ Dy_1 Dy_3)))
                           `(+ (+ Dz_0 Dz_2) (* xi (+ Dz_1 Dz_3)))
                           `(+ (+ Bx_0 Bx_2) (* xi (+ Bx_1 Bx_3)))
                           `(+ (+ By_0 By_2) (* xi (+ By_1 By_3)))
                           `(+ (+ Bz_0 Bz_2) (* xi (+ Bz_1 Bz_3)))
                           `(+ (+ phi_0 phi_2) (* xi (+ phi_1 phi_3)))
                           `(+ (+ psi_0 psi_2) (* xi (+ psi_1 psi_3)))
                           `(+ (+ alpha_0 alpha_2) (* xi (+ alpha_1 alpha_3)))
                           `(+ (+ beta_x_0 beta_x_2) (* xi (+ beta_x_1 beta_x_3)))
                           `(+ (+ beta_y_0 beta_y_2) (* xi (+ beta_y_1 beta_y_3)))
                           `(+ (+ beta_z_0 beta_z_2) (* xi (+ beta_z_1 beta_z_3)))))
   'volume-integrals
   (let ([Dx_mm `(+ (- (- Dx_0 (* (/ 1.0 (sqrt 3.0)) Dx_1)) (* (/ 1.0 (sqrt 3.0)) Dx_2)) (* (/ 1.0 3.0) Dx_3))]
         [Dx_pm `(- (+ (- Dx_0 (* (/ 1.0 (sqrt 3.0)) Dx_2)) (* (/ 1.0 (sqrt 3.0)) Dx_1)) (* (/ 1.0 3.0) Dx_3))]
         [Dx_mp `(- (+ (- Dx_0 (* (/ 1.0 (sqrt 3.0)) Dx_1)) (* (/ 1.0 (sqrt 3.0)) Dx_2)) (* (/ 1.0 3.0) Dx_3))]
         [Dx_pp `(+ (+ (+ Dx_0 (* (/ 1.0 (sqrt 3.0)) Dx_1)) (* (/ 1.0 (sqrt 3.0)) Dx_2)) (* (/ 1.0 3.0) Dx_3))]
         [Dy_mm `(+ (- (- Dy_0 (* (/ 1.0 (sqrt 3.0)) Dy_1)) (* (/ 1.0 (sqrt 3.0)) Dy_2)) (* (/ 1.0 3.0) Dy_3))]
         [Dy_pm `(- (+ (- Dy_0 (* (/ 1.0 (sqrt 3.0)) Dy_2)) (* (/ 1.0 (sqrt 3.0)) Dy_1)) (* (/ 1.0 3.0) Dy_3))]
         [Dy_mp `(- (+ (- Dy_0 (* (/ 1.0 (sqrt 3.0)) Dy_1)) (* (/ 1.0 (sqrt 3.0)) Dy_2)) (* (/ 1.0 3.0) Dy_3))]
         [Dy_pp `(+ (+ (+ Dy_0 (* (/ 1.0 (sqrt 3.0)) Dy_1)) (* (/ 1.0 (sqrt 3.0)) Dy_2)) (* (/ 1.0 3.0) Dy_3))]
         [Dz_mm `(+ (- (- Dz_0 (* (/ 1.0 (sqrt 3.0)) Dz_1)) (* (/ 1.0 (sqrt 3.0)) Dz_2)) (* (/ 1.0 3.0) Dz_3))]
         [Dz_pm `(- (+ (- Dz_0 (* (/ 1.0 (sqrt 3.0)) Dz_2)) (* (/ 1.0 (sqrt 3.0)) Dz_1)) (* (/ 1.0 3.0) Dz_3))]
         [Dz_mp `(- (+ (- Dz_0 (* (/ 1.0 (sqrt 3.0)) Dz_1)) (* (/ 1.0 (sqrt 3.0)) Dz_2)) (* (/ 1.0 3.0) Dz_3))]
         [Dz_pp `(+ (+ (+ Dz_0 (* (/ 1.0 (sqrt 3.0)) Dz_1)) (* (/ 1.0 (sqrt 3.0)) Dz_2)) (* (/ 1.0 3.0) Dz_3))]
         [Bx_mm `(+ (- (- Bx_0 (* (/ 1.0 (sqrt 3.0)) Bx_1)) (* (/ 1.0 (sqrt 3.0)) Bx_2)) (* (/ 1.0 3.0) Bx_3))]
         [Bx_pm `(- (+ (- Bx_0 (* (/ 1.0 (sqrt 3.0)) Bx_2)) (* (/ 1.0 (sqrt 3.0)) Bx_1)) (* (/ 1.0 3.0) Bx_3))]
         [Bx_mp `(- (+ (- Bx_0 (* (/ 1.0 (sqrt 3.0)) Bx_1)) (* (/ 1.0 (sqrt 3.0)) Bx_2)) (* (/ 1.0 3.0) Bx_3))]
         [Bx_pp `(+ (+ (+ Bx_0 (* (/ 1.0 (sqrt 3.0)) Bx_1)) (* (/ 1.0 (sqrt 3.0)) Bx_2)) (* (/ 1.0 3.0) Bx_3))]
         [By_mm `(+ (- (- By_0 (* (/ 1.0 (sqrt 3.0)) By_1)) (* (/ 1.0 (sqrt 3.0)) By_2)) (* (/ 1.0 3.0) By_3))]
         [By_pm `(- (+ (- By_0 (* (/ 1.0 (sqrt 3.0)) By_2)) (* (/ 1.0 (sqrt 3.0)) By_1)) (* (/ 1.0 3.0) By_3))]
         [By_mp `(- (+ (- By_0 (* (/ 1.0 (sqrt 3.0)) By_1)) (* (/ 1.0 (sqrt 3.0)) By_2)) (* (/ 1.0 3.0) By_3))]
         [By_pp `(+ (+ (+ By_0 (* (/ 1.0 (sqrt 3.0)) By_1)) (* (/ 1.0 (sqrt 3.0)) By_2)) (* (/ 1.0 3.0) By_3))]
         [Bz_mm `(+ (- (- Bz_0 (* (/ 1.0 (sqrt 3.0)) Bz_1)) (* (/ 1.0 (sqrt 3.0)) Bz_2)) (* (/ 1.0 3.0) Bz_3))]
         [Bz_pm `(- (+ (- Bz_0 (* (/ 1.0 (sqrt 3.0)) Bz_2)) (* (/ 1.0 (sqrt 3.0)) Bz_1)) (* (/ 1.0 3.0) Bz_3))]
         [Bz_mp `(- (+ (- Bz_0 (* (/ 1.0 (sqrt 3.0)) Bz_1)) (* (/ 1.0 (sqrt 3.0)) Bz_2)) (* (/ 1.0 3.0) Bz_3))]
         [Bz_pp `(+ (+ (+ Bz_0 (* (/ 1.0 (sqrt 3.0)) Bz_1)) (* (/ 1.0 (sqrt 3.0)) Bz_2)) (* (/ 1.0 3.0) Bz_3))]
         [phi_mm `(+ (- (- phi_0 (* (/ 1.0 (sqrt 3.0)) phi_1)) (* (/ 1.0 (sqrt 3.0)) phi_2)) (* (/ 1.0 3.0) phi_3))]
         [phi_pm `(- (+ (- phi_0 (* (/ 1.0 (sqrt 3.0)) phi_2)) (* (/ 1.0 (sqrt 3.0)) phi_1)) (* (/ 1.0 3.0) phi_3))]
         [phi_mp `(- (+ (- phi_0 (* (/ 1.0 (sqrt 3.0)) phi_1)) (* (/ 1.0 (sqrt 3.0)) phi_2)) (* (/ 1.0 3.0) phi_3))]
         [phi_pp `(+ (+ (+ phi_0 (* (/ 1.0 (sqrt 3.0)) phi_1)) (* (/ 1.0 (sqrt 3.0)) phi_2)) (* (/ 1.0 3.0) phi_3))]
         [psi_mm `(+ (- (- psi_0 (* (/ 1.0 (sqrt 3.0)) psi_1)) (* (/ 1.0 (sqrt 3.0)) psi_2)) (* (/ 1.0 3.0) psi_3))]
         [psi_pm `(- (+ (- psi_0 (* (/ 1.0 (sqrt 3.0)) psi_2)) (* (/ 1.0 (sqrt 3.0)) psi_1)) (* (/ 1.0 3.0) psi_3))]
         [psi_mp `(- (+ (- psi_0 (* (/ 1.0 (sqrt 3.0)) psi_1)) (* (/ 1.0 (sqrt 3.0)) psi_2)) (* (/ 1.0 3.0) psi_3))]
         [psi_pp `(+ (+ (+ psi_0 (* (/ 1.0 (sqrt 3.0)) psi_1)) (* (/ 1.0 (sqrt 3.0)) psi_2)) (* (/ 1.0 3.0) psi_3))]
         [alpha_mm `(+ (- (- alpha_0 (* (/ 1.0 (sqrt 3.0)) alpha_1)) (* (/ 1.0 (sqrt 3.0)) alpha_2)) (* (/ 1.0 3.0) alpha_3))]
         [alpha_pm `(- (+ (- alpha_0 (* (/ 1.0 (sqrt 3.0)) alpha_2)) (* (/ 1.0 (sqrt 3.0)) alpha_1)) (* (/ 1.0 3.0) alpha_3))]
         [alpha_mp `(- (+ (- alpha_0 (* (/ 1.0 (sqrt 3.0)) alpha_1)) (* (/ 1.0 (sqrt 3.0)) alpha_2)) (* (/ 1.0 3.0) alpha_3))]
         [alpha_pp `(+ (+ (+ alpha_0 (* (/ 1.0 (sqrt 3.0)) alpha_1)) (* (/ 1.0 (sqrt 3.0)) alpha_2)) (* (/ 1.0 3.0) alpha_3))]
         [beta_x_mm `(+ (- (- beta_x_0 (* (/ 1.0 (sqrt 3.0)) beta_x_1)) (* (/ 1.0 (sqrt 3.0)) beta_x_2)) (* (/ 1.0 3.0) beta_x_3))]
         [beta_x_pm `(- (+ (- beta_x_0 (* (/ 1.0 (sqrt 3.0)) beta_x_2)) (* (/ 1.0 (sqrt 3.0)) beta_x_1)) (* (/ 1.0 3.0) beta_x_3))]
         [beta_x_mp `(- (+ (- beta_x_0 (* (/ 1.0 (sqrt 3.0)) beta_x_1)) (* (/ 1.0 (sqrt 3.0)) beta_x_2)) (* (/ 1.0 3.0) beta_x_3))]
         [beta_x_pp `(+ (+ (+ beta_x_0 (* (/ 1.0 (sqrt 3.0)) beta_x_1)) (* (/ 1.0 (sqrt 3.0)) beta_x_2)) (* (/ 1.0 3.0) beta_x_3))]
         [beta_y_mm `(+ (- (- beta_y_0 (* (/ 1.0 (sqrt 3.0)) beta_y_1)) (* (/ 1.0 (sqrt 3.0)) beta_y_2)) (* (/ 1.0 3.0) beta_y_3))]
         [beta_y_pm `(- (+ (- beta_y_0 (* (/ 1.0 (sqrt 3.0)) beta_y_2)) (* (/ 1.0 (sqrt 3.0)) beta_y_1)) (* (/ 1.0 3.0) beta_y_3))]
         [beta_y_mp `(- (+ (- beta_y_0 (* (/ 1.0 (sqrt 3.0)) beta_y_1)) (* (/ 1.0 (sqrt 3.0)) beta_y_2)) (* (/ 1.0 3.0) beta_y_3))]
         [beta_y_pp `(+ (+ (+ beta_y_0 (* (/ 1.0 (sqrt 3.0)) beta_y_1)) (* (/ 1.0 (sqrt 3.0)) beta_y_2)) (* (/ 1.0 3.0) beta_y_3))]
         [beta_z_mm `(+ (- (- beta_z_0 (* (/ 1.0 (sqrt 3.0)) beta_z_1)) (* (/ 1.0 (sqrt 3.0)) beta_z_2)) (* (/ 1.0 3.0) beta_z_3))]
         [beta_z_pm `(- (+ (- beta_z_0 (* (/ 1.0 (sqrt 3.0)) beta_z_2)) (* (/ 1.0 (sqrt 3.0)) beta_z_1)) (* (/ 1.0 3.0) beta_z_3))]
         [beta_z_mp `(- (+ (- beta_z_0 (* (/ 1.0 (sqrt 3.0)) beta_z_1)) (* (/ 1.0 (sqrt 3.0)) beta_z_2)) (* (/ 1.0 3.0) beta_z_3))]
         [beta_z_pp `(+ (+ (+ beta_z_0 (* (/ 1.0 (sqrt 3.0)) beta_z_1)) (* (/ 1.0 (sqrt 3.0)) beta_z_2)) (* (/ 1.0 3.0) beta_z_3))])
     (let ([Ex_mm `(+ (* ,alpha_mm ,Dx_mm) (- (* ,beta_y_mm ,Bz_mm) (* ,beta_z_mm ,By_mm)))]
           [Ex_pm `(+ (* ,alpha_pm ,Dx_pm) (- (* ,beta_y_pm ,Bz_pm) (* ,beta_z_pm ,By_pm)))]
           [Ex_mp `(+ (* ,alpha_mp ,Dx_mp) (- (* ,beta_y_mp ,Bz_mp) (* ,beta_z_mp ,By_mp)))]
           [Ex_pp `(+ (* ,alpha_pp ,Dx_pp) (- (* ,beta_y_pp ,Bz_pp) (* ,beta_z_pp ,By_pp)))]
           [Ey_mm `(- (* ,alpha_mm ,Dy_mm) (- (* ,beta_x_mm ,Bz_mm) (* ,beta_z_mm ,Bx_mm)))]
           [Ey_pm `(- (* ,alpha_pm ,Dy_pm) (- (* ,beta_x_pm ,Bz_pm) (* ,beta_z_pm ,Bx_pm)))]
           [Ey_mp `(- (* ,alpha_mp ,Dy_mp) (- (* ,beta_x_mp ,Bz_mp) (* ,beta_z_mp ,Bx_mp)))]
           [Ey_pp `(- (* ,alpha_pp ,Dy_pp) (- (* ,beta_x_pp ,Bz_pp) (* ,beta_z_pp ,Bx_pp)))]
           [Ez_mm `(+ (* ,alpha_mm ,Dz_mm) (- (* ,beta_x_mm ,By_mm) (* ,beta_y_mm ,Bx_mm)))]
           [Ez_pm `(+ (* ,alpha_pm ,Dz_pm) (- (* ,beta_x_pm ,By_pm) (* ,beta_y_pm ,Bx_pm)))]
           [Ez_mp `(+ (* ,alpha_mp ,Dz_mp) (- (* ,beta_x_mp ,By_mp) (* ,beta_y_mp ,Bx_mp)))]
           [Ez_pp `(+ (* ,alpha_pp ,Dz_pp) (- (* ,beta_x_pp ,By_pp) (* ,beta_y_pp ,Bx_pp)))]
           [Hx_mm `(- (* ,alpha_mm ,Bx_mm) (- (* ,beta_y_mm ,Dz_mm) (* ,beta_z_mm ,Dy_mm)))]
           [Hx_pm `(- (* ,alpha_pm ,Bx_pm) (- (* ,beta_y_pm ,Dz_pm) (* ,beta_z_pm ,Dy_pm)))]
           [Hx_mp `(- (* ,alpha_mp ,Bx_mp) (- (* ,beta_y_mp ,Dz_mp) (* ,beta_z_mp ,Dy_mp)))]
           [Hx_pp `(- (* ,alpha_pp ,Bx_pp) (- (* ,beta_y_pp ,Dz_pp) (* ,beta_z_pp ,Dy_pp)))]
           [Hy_mm `(+ (* ,alpha_mm ,By_mm) (- (* ,beta_x_mm ,Dz_mm) (* ,beta_z_mm ,Dx_mm)))]
           [Hy_pm `(+ (* ,alpha_pm ,By_pm) (- (* ,beta_x_pm ,Dz_pm) (* ,beta_z_pm ,Dx_pm)))]
           [Hy_mp `(+ (* ,alpha_mp ,By_mp) (- (* ,beta_x_mp ,Dz_mp) (* ,beta_z_mp ,Dx_mp)))]
           [Hy_pp `(+ (* ,alpha_pp ,By_pp) (- (* ,beta_x_pp ,Dz_pp) (* ,beta_z_pp ,Dx_pp)))]
           [Hz_mm `(- (* ,alpha_mm ,Bz_mm) (- (* ,beta_x_mm ,Dy_mm) (* ,beta_y_mm ,Dx_mm)))]
           [Hz_pm `(- (* ,alpha_pm ,Bz_pm) (- (* ,beta_x_pm ,Dy_pm) (* ,beta_y_pm ,Dx_pm)))]
           [Hz_mp `(- (* ,alpha_mp ,Bz_mp) (- (* ,beta_x_mp ,Dy_mp) (* ,beta_y_mp ,Dx_mp)))]
           [Hz_pp `(- (* ,alpha_pp ,Bz_pp) (- (* ,beta_x_pp ,Dy_pp) (* ,beta_y_pp ,Dx_pp)))])
       (list
        (list
         (list
          `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
         (list
          `(* (* c c) (* chi (+ (+ (+ ,phi_mm ,phi_pm) ,phi_mp) ,phi_pp)))
          `(* (* c c) (+ (+ (+ ,Hz_mm ,Hz_pm) ,Hz_mp) ,Hz_pp))
          `(- (* (* c c) (+ (+ (+ ,Hy_mm ,Hy_pm) ,Hy_mp) ,Hy_pp)))
          `(* gamma (+ (+ (+ ,psi_mm ,psi_pm) ,psi_mp) ,psi_pp))
          `(- (+ (+ (+ ,Ez_mm ,Ez_pm) ,Ez_mp) ,Ez_pp))
          `(+ (+ (+ ,Ey_mm ,Ey_pm) ,Ey_mp) ,Ey_pp)
          `(* chi (+ (+ (+ ,Ex_mm ,Ex_pm) ,Ex_mp) ,Ex_pp))
          `(* (* c c) (* gamma (+ (+ (+ ,Hx_mm ,Hx_pm) ,Hx_mp) ,Hx_pp)))
          `0.0 `0.0 `0.0 `0.0)
         (list
          `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
         (list
          `(* (/ 1.0 (sqrt 3.0)) (* (* c c) (* chi (- (+ ,phi_mp ,phi_pp) (+ ,phi_mm ,phi_pm)))))
          `(* (/ 1.0 (sqrt 3.0)) (* (* c c) (- (+ ,Hz_mp ,Hz_pp) (+ ,Hz_mm ,Hz_pm))))
          `(- (* (/ 1.0 (sqrt 3.0)) (* (* c c) (- (+ ,Hy_mp ,Hy_pp) (+ ,Hy_mm ,Hy_pm)))))
          `(* (/ 1.0 (sqrt 3.0)) (* gamma (- (+ ,psi_mp ,psi_pp) (+ ,psi_mm ,psi_pm))))
          `(- (* (/ 1.0 (sqrt 3.0)) (- (+ ,Ez_mp ,Ez_pp) (+ ,Ez_mm ,Ez_pm))))
          `(* (/ 1.0 (sqrt 3.0)) (- (+ ,Ey_mp ,Ey_pp) (+ ,Ey_mm ,Ey_pm)))
          `(* (/ 1.0 (sqrt 3.0)) (* chi (- (+ ,Ex_mp ,Ex_pp) (+ ,Ex_mm ,Ex_pm))))
          `(* (/ 1.0 (sqrt 3.0)) (* (* c c) (* gamma (- (+ ,Hx_mp ,Hx_pp) (+ ,Hx_mm ,Hx_pm)))))
          `0.0 `0.0 `0.0 `0.0))
        (list
         (list
          `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
         (list
          `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0 `0.0)
         (list
          `(- (* (* c c) (+ (+ (+ ,Hz_mm ,Hz_pm) ,Hz_mp) ,Hz_pp)))
          `(* (* c c) (* chi (+ (+ (+ ,phi_mm ,phi_pm) ,phi_mp) ,phi_pp)))
          `(* (* c c) (+ (+ (+ ,Hx_mm ,Hx_pm) ,Hx_mp) ,Hx_pp))
          `(+ (+ (+ ,Ez_mm ,Ez_pm) ,Ez_mp) ,Ez_pp)
          `(* gamma (+ (+ (+ ,psi_mm ,psi_pm) ,psi_mp) ,psi_pp))
          `(- (+ (+ (+ ,Ex_mm ,Ex_pm) ,Ex_mp) ,Ex_pp))
          `(* chi (+ (+ (+ ,Ey_mm ,Ey_pm) ,Ey_mp) ,Ey_pp))
          `(* (* c c) (* gamma (+ (+ (+ ,Hy_mm ,Hy_pm) ,Hy_mp) ,Hy_pp)))
          `0.0 `0.0 `0.0 `0.0)
         (list
          `(- (* (/ 1.0 (sqrt 3.0)) (* (* c c) (- (+ ,Hz_pm ,Hz_pp) (+ ,Hz_mm ,Hz_mp)))))
          `(* (/ 1.0 (sqrt 3.0)) (* (* c c) (* chi (- (+ ,phi_pm ,phi_pp) (+ ,phi_mm ,phi_mp)))))
          `(* (/ 1.0 (sqrt 3.0)) (* (* c c) (- (+ ,Hx_pm ,Hx_pp) (+ ,Hx_mm ,Hx_mp))))
          `(* (/ 1.0 (sqrt 3.0)) (- (+ ,Ez_pm ,Ez_pp) (+ ,Ez_mm ,Ez_mp)))
          `(* (/ 1.0 (sqrt 3.0)) (* gamma (- (+ ,psi_pm ,psi_pp) (+ ,psi_mm ,psi_mp))))
          `(- (* (/ 1.0 (sqrt 3.0)) (- (+ ,Ex_pm ,Ex_pp) (+ ,Ex_mm ,Ex_mp))))
          `(* (/ 1.0 (sqrt 3.0)) (* chi (- (+ ,Ey_pm ,Ey_pp) (+ ,Ey_mm ,Ey_mp))))
          `(* (/ 1.0 (sqrt 3.0)) (* (* c c) (* gamma (- (+ ,Hy_pm ,Hy_pp) (+ ,Hy_mm ,Hy_mp)))))
          `0.0 `0.0 `0.0 `0.0)))))
   )
  )

(define ssp-rk3-2d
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
                            