
#lang racket

(define gr-hyperbolic-maxwell-1d
  (hash
   'name "gr-hyperbolic-maxwell-1d"
   'coordinates (list `x)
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
                      0.0))
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   )
  )

(define hll-p2-modal-dg-1d
  (hash
   'name "hll-p2-modal-dg"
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
           )
   'speeds (list
            (let ([sl `(min (- (- (* alpha_L c)) beta_x_L)
                            (- (- (* alpha_R c)) beta_x_R))]
                  [sr `(max (- (* alpha_L c) beta_x_L)
                            (- (* alpha_R c) beta_x_R))])
              (list sl sr)))
   )
  )

(define p2-modal-dg-gr-hyperbolic-maxwell-1d
  (hash
   'name "p2-modal-dg-gr-hyperbolic-maxwell-1d"
   'order 3
   'basis (list
           (list
            1.0
            `xi
            `(* 0.5 (- (* 3.0 xi xi) 1.0))))
   'left-reconstruction (list
                         (list
                          `(+ (- Dx_0 Dx_1) Dx_2)
                          `(+ (- Dy_0 Dy_1) Dy_2)
                          `(+ (- Dz_0 Dz_1) Dz_2)
                          `(+ (- Bx_0 Bx_1) Bx_2)
                          `(+ (- By_0 By_1) By_2)
                          `(+ (- Bz_0 Bz_1) Bz_2)
                          `(+ (- phi_0 phi_1) phi_2)
                          `(+ (- psi_0 psi_1) psi_2)
                          `(+ (- alpha_0 alpha_1) alpha_2)
                          `(+ (- beta_x_0 beta_x_1) beta_x_2)
                          `(+ (- beta_y_0 beta_y_1) beta_y_2)
                          `(+ (- beta_z_0 beta_z_1) beta_z_2)))
   'right-reconstruction (list
                          (list
                           `(+ (+ Dx_0 Dx_1) Dx_2)
                           `(+ (+ Dy_0 Dy_1) Dy_2)
                           `(+ (+ Dz_0 Dz_1) Dz_2)
                           `(+ (+ Bx_0 Bx_1) Bx_2)
                           `(+ (+ By_0 By_1) By_2)
                           `(+ (+ Bz_0 Bz_1) Bz_2)
                           `(+ (+ phi_0 phi_1) phi_2)
                           `(+ (+ psi_0 psi_1) psi_2)
                           `(+ (+ alpha_0 alpha_1) alpha_2)
                           `(+ (+ beta_x_0 beta_x_1) beta_x_2)
                           `(+ (+ beta_y_0 beta_y_1) beta_y_2)
                           `(+ (+ beta_z_0 beta_z_1) beta_z_2)))
   'volume-integrals
   (let ([Dx_minus `(+ (- Dx_0 (* (sqrt (/ 3.0 5.0)) Dx_1)) (* 0.4 Dx_2))]
         [Dx_center `(- Dx_0 (* 0.5 Dx_2))]
         [Dx_plus `(+ (+ Dx_0 (* (sqrt (/ 3.0 5.0)) Dx_1)) (* 0.4 Dx_2))]
         [Dy_minus `(+ (- Dy_0 (* (sqrt (/ 3.0 5.0)) Dy_1)) (* 0.4 Dy_2))]
         [Dy_center `(- Dy_0 (* 0.5 Dy_2))]
         [Dy_plus `(+ (+ Dy_0 (* (sqrt (/ 3.0 5.0)) Dy_1)) (* 0.4 Dy_2))]
         [Dz_minus `(+ (- Dz_0 (* (sqrt (/ 3.0 5.0)) Dz_1)) (* 0.4 Dz_2))]
         [Dz_center `(- Dz_0 (* 0.5 Dz_2))]
         [Dz_plus `(+ (+ Dz_0 (* (sqrt (/ 3.0 5.0)) Dz_1)) (* 0.4 Dz_2))]
         [Bx_minus `(+ (- Bx_0 (* (sqrt (/ 3.0 5.0)) Bx_1)) (* 0.4 Bx_2))]
         [Bx_center `(- Bx_0 (* 0.5 Bx_2))]
         [Bx_plus `(+ (+ Bx_0 (* (sqrt (/ 3.0 5.0)) Bx_1)) (* 0.4 Bx_2))]
         [By_minus `(+ (- By_0 (* (sqrt (/ 3.0 5.0)) By_1)) (* 0.4 By_2))]
         [By_center `(- By_0 (* 0.5 By_2))]
         [By_plus `(+ (+ By_0 (* (sqrt (/ 3.0 5.0)) By_1)) (* 0.4 By_2))]
         [Bz_minus `(+ (- Bz_0 (* (sqrt (/ 3.0 5.0)) Bz_1)) (* 0.4 Bz_2))]
         [Bz_center `(- Bz_0 (* 0.5 Bz_2))]
         [Bz_plus `(+ (+ Bz_0 (* (sqrt (/ 3.0 5.0)) Bz_1)) (* 0.4 Bz_2))]
         [phi_minus `(+ (- phi_0 (* (sqrt (/ 3.0 5.0)) phi_1)) (* 0.4 phi_2))]
         [phi_center `(- phi_0 (* 0.5 phi_2))]
         [phi_plus `(+ (+ phi_0 (* (sqrt (/ 3.0 5.0)) phi_1)) (* 0.4 phi_2))]
         [psi_minus `(+ (- psi_0 (* (sqrt (/ 3.0 5.0)) psi_1)) (* 0.4 psi_2))]
         [psi_center `(- psi_0 (* 0.5 psi_2))]
         [psi_plus `(+ (+ psi_0 (* (sqrt (/ 3.0 5.0)) psi_1)) (* 0.4 psi_2))]
         [alpha_minus `(+ (- alpha_0 (* (sqrt (/ 3.0 5.0)) alpha_1)) (* 0.4 alpha_2))]
         [alpha_center `(- alpha_0 (* 0.5 alpha_2))]
         [alpha_plus `(+ (+ alpha_0 (* (sqrt (/ 3.0 5.0)) alpha_1)) (* 0.4 alpha_2))]
         [beta_x_minus `(+ (- beta_x_0 (* (sqrt (/ 3.0 5.0)) beta_x_1)) (* 0.4 beta_x_2))]
         [beta_x_center `(- beta_x_0 (* 0.5 beta_x_2))]
         [beta_x_plus `(+ (+ beta_x_0 (* (sqrt (/ 3.0 5.0)) beta_x_1)) (* 0.4 beta_x_2))]
         [beta_y_minus `(+ (- beta_y_0 (* (sqrt (/ 3.0 5.0)) beta_y_1)) (* 0.4 beta_y_2))]
         [beta_y_center `(- beta_y_0 (* 0.5 beta_y_2))]
         [beta_y_plus `(+ (+ beta_y_0 (* (sqrt (/ 3.0 5.0)) beta_y_1)) (* 0.4 beta_y_2))]
         [beta_z_minus `(+ (- beta_z_0 (* (sqrt (/ 3.0 5.0)) beta_z_1)) (* 0.4 beta_z_2))]
         [beta_z_center `(- beta_z_0 (* 0.5 beta_z_2))]
         [beta_z_plus `(+ (+ beta_z_0 (* (sqrt (/ 3.0 5.0)) beta_z_1)) (* 0.4 beta_z_2))])
     (let ([Ex_minus `(+ (* ,alpha_minus ,Dx_minus) (- (* ,beta_y_minus ,Bz_minus) (* ,beta_z_minus ,By_minus)))]
           [Ey_minus `(- (* ,alpha_minus ,Dy_minus) (- (* ,beta_x_minus ,Bz_minus) (* ,beta_z_minus ,Bx_minus)))]
           [Ez_minus `(+ (* ,alpha_minus ,Dz_minus) (- (* ,beta_x_minus ,By_minus) (* ,beta_y_minus ,Bx_minus)))]
           [Hx_minus `(- (* ,alpha_minus ,Bx_minus) (- (* ,beta_y_minus ,Dz_minus) (* ,beta_z_minus ,Dy_minus)))]
           [Hy_minus `(+ (* ,alpha_minus ,By_minus) (- (* ,beta_x_minus ,Dz_minus) (* ,beta_z_minus ,Dx_minus)))]
           [Hz_minus `(- (* ,alpha_minus ,Bz_minus) (- (* ,beta_x_minus ,Dy_minus) (* ,beta_y_minus ,Dx_minus)))]
           [Ex_center `(+ (* ,alpha_center ,Dx_center) (- (* ,beta_y_center ,Bz_center) (* ,beta_z_center ,By_center)))]
           [Ey_center `(- (* ,alpha_center ,Dy_center) (- (* ,beta_x_center ,Bz_center) (* ,beta_z_center ,Bx_center)))]
           [Ez_center `(+ (* ,alpha_center ,Dz_center) (- (* ,beta_x_center ,By_center) (* ,beta_y_center ,Bx_center)))]
           [Hx_center `(- (* ,alpha_center ,Bx_center) (- (* ,beta_y_center ,Dz_center) (* ,beta_z_center ,Dy_center)))]
           [Hy_center `(+ (* ,alpha_center ,By_center) (- (* ,beta_x_center ,Dz_center) (* ,beta_z_center ,Dx_center)))]
           [Hz_center `(- (* ,alpha_center ,Bz_center) (- (* ,beta_x_center ,Dy_center) (* ,beta_y_center ,Dx_center)))]
           [Ex_plus `(+ (* ,alpha_plus ,Dx_plus) (- (* ,beta_y_plus ,Bz_plus) (* ,beta_z_plus ,By_plus)))]
           [Ey_plus `(- (* ,alpha_plus ,Dy_plus) (- (* ,beta_x_plus ,Bz_plus) (* ,beta_z_plus ,Bx_plus)))]
           [Ez_plus `(+ (* ,alpha_plus ,Dz_plus) (- (* ,beta_x_plus ,By_plus) (* ,beta_y_plus ,Bx_plus)))]
           [Hx_plus `(- (* ,alpha_plus ,Bx_plus) (- (* ,beta_y_plus ,Dz_plus) (* ,beta_z_plus ,Dy_plus)))]
           [Hy_plus `(+ (* ,alpha_plus ,By_plus) (- (* ,beta_x_plus ,Dz_plus) (* ,beta_z_plus ,Dx_plus)))]
           [Hz_plus `(- (* ,alpha_plus ,Bz_plus) (- (* ,beta_x_plus ,Dy_plus) (* ,beta_y_plus ,Dx_plus)))])
       (let ([flux_Dx_minus `(* (* c c) (* chi ,phi_minus))]
             [flux_Dy_minus `(* (* c c) ,Hz_minus)]
             [flux_Dz_minus `(- (* (* c c) ,Hy_minus))]
             [flux_Bx_minus `(* gamma ,psi_minus)]
             [flux_By_minus `(- ,Ez_minus)]
             [flux_Bz_minus `,Ey_minus]
             [flux_phi_minus `(* chi ,Ex_minus)]
             [flux_psi_minus `(* (* c c) (* gamma ,Hx_minus))]
             [flux_Dx_center `(* (* c c) (* chi ,phi_center))]
             [flux_Dy_center `(* (* c c) ,Hz_center)]
             [flux_Dz_center `(- (* (* c c) ,Hy_center))]
             [flux_Bx_center `(* gamma ,psi_center)]
             [flux_By_center `(- ,Ez_center)]
             [flux_Bz_center `,Ey_center]
             [flux_phi_center `(* chi ,Ex_center)]
             [flux_psi_center `(* (* c c) (* gamma ,Hx_center))]
             [flux_Dx_plus `(* (* c c) (* chi ,phi_plus))]
             [flux_Dy_plus `(* (* c c) ,Hz_plus)]
             [flux_Dz_plus `(- (* (* c c) ,Hy_plus))]
             [flux_Bx_plus `(* gamma ,psi_plus)]
             [flux_By_plus `(- ,Ez_plus)]
             [flux_Bz_plus `,Ey_plus]
             [flux_phi_plus `(* chi ,Ex_plus)]
             [flux_psi_plus `(* (* c c) (* gamma ,Hx_plus))])
         (list
          (list
           (list
            `0.0
            `0.0
            `0.0
            `0.0
            `0.0
            `0.0
            `0.0
            `0.0
            `0.0
            `0.0
            `0.0
            `0.0)
           (list
            `(+ (+ (* (/ 5.0 9.0) ,flux_Dx_minus) (* (/ 8.0 9.0) ,flux_Dx_center)) (* (/ 5.0 9.0) ,flux_Dx_plus))
            `(+ (+ (* (/ 5.0 9.0) ,flux_Dy_minus) (* (/ 8.0 9.0) ,flux_Dy_center)) (* (/ 5.0 9.0) ,flux_Dy_plus))
            `(+ (+ (* (/ 5.0 9.0) ,flux_Dz_minus) (* (/ 8.0 9.0) ,flux_Dz_center)) (* (/ 5.0 9.0) ,flux_Dz_plus))
            `(+ (+ (* (/ 5.0 9.0) ,flux_Bx_minus) (* (/ 8.0 9.0) ,flux_Bx_center)) (* (/ 5.0 9.0) ,flux_Bx_plus))
            `(+ (+ (* (/ 5.0 9.0) ,flux_By_minus) (* (/ 8.0 9.0) ,flux_By_center)) (* (/ 5.0 9.0) ,flux_By_plus))
            `(+ (+ (* (/ 5.0 9.0) ,flux_Bz_minus) (* (/ 8.0 9.0) ,flux_Bz_center)) (* (/ 5.0 9.0) ,flux_Bz_plus))
            `(+ (+ (* (/ 5.0 9.0) ,flux_phi_minus) (* (/ 8.0 9.0) ,flux_phi_center)) (* (/ 5.0 9.0) ,flux_phi_plus))
            `(+ (+ (* (/ 5.0 9.0) ,flux_psi_minus) (* (/ 8.0 9.0) ,flux_psi_center)) (* (/ 5.0 9.0) ,flux_psi_plus))
            `0.0
            `0.0
            `0.0
            `0.0)
           (list
            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Dx_plus ,flux_Dx_minus))
            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Dy_plus ,flux_Dy_minus))
            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Dz_plus ,flux_Dz_minus))
            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Bx_plus ,flux_Bx_minus))
            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_By_plus ,flux_By_minus))
            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Bz_plus ,flux_Bz_minus))
            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_phi_plus ,flux_phi_minus))
            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_psi_plus ,flux_psi_minus))
            `0.0
            `0.0
            `0.0
            `0.0))))))
   )
  )

(define ssp-rk3-1d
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
                            