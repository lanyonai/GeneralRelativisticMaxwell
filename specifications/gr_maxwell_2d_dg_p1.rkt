
#lang racket

(define gr-maxwell-2d
  (hash
   'name "gr-maxwell-2d"
   'coordinates (list `x `y)
   'state (list `Dx `Dy `Dz `Bx `By `Bz `alpha `beta_x `beta_y `beta_z)
   'state-assumptions (list `(> alpha 0.0))
   'parameters (list `c)
   'parameters-assumptions (list `(> c 0.0))
   'fluxes (let ([Ex `(+ (* alpha Dx) (- (* beta_y Bz) (* beta_z By)))]
                 [Ey `(- (* alpha Dy) (- (* beta_x Bz) (* beta_z Bx)))]
                 [Ez `(+ (* alpha Dz) (- (* beta_x By) (* beta_y Bx)))]
                 [Hx `(- (* alpha Bx) (- (* beta_y Dz) (* beta_z Dy)))]
                 [Hy `(+ (* alpha By) (- (* beta_x Dz) (* beta_z Dx)))]
                 [Hz `(- (* alpha Bz) (- (* beta_x Dy) (* beta_y Dx)))])
             (list
              (list 0.0
                    `(* (* c c) ,Hz)
                    `(- (* (* c c) ,Hy))
                    0.0
                    `(- ,Ez)
                    `,Ey
                    0.0
                    0.0
                    0.0
                    0.0)
              (list `(- (* (* c c) ,Hz))
                    0.0
                    `(* (* c c) ,Hx)
                    `,Ez
                    0.0
                    `(- ,Ex)
                    0.0
                    0.0
                    0.0
                    0.0)))
   'wavespeeds (list
                (list `(- (- (* alpha c)) beta_x)
                      `(- (- (* alpha c)) beta_x)
                      `(- (* alpha c) beta_x)
                      `(- (* alpha c) beta_x)
                      0.0
                      0.0
                      0.0
                      0.0
                      0.0
                      0.0)
                (list `(- (- (* alpha c)) beta_y)
                      `(- (- (* alpha c)) beta_y)
                      `(- (* alpha c) beta_y)
                      `(- (* alpha c) beta_y)
                      0.0
                      0.0
                      0.0
                      0.0
                      0.0
                      0.0))
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   )
  )

(define hll-2d-p1-modal-dg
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
             (let ([flux_Dx_L 0.0]
                   [flux_Dx_R 0.0]
                   [flux_Dy_L `(* (* c c) ,Hz_L)]
                   [flux_Dy_R `(* (* c c) ,Hz_R)]
                   [flux_Dz_L `(- (* (* c c) ,Hy_L))]
                   [flux_Dz_R `(- (* (* c c) ,Hy_R))]
                   [flux_Bx_L 0.0]
                   [flux_Bx_R 0.0]
                   [flux_By_L `(- ,Ez_L)]
                   [flux_By_R `(- ,Ez_R)]
                   [flux_Bz_L `,Ey_L]
                   [flux_Bz_R `,Ey_R]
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
                   [flux_Dy_L 0.0]
                   [flux_Dy_R 0.0]
                   [flux_Dz_L `(* (* c c) ,Hx_L)]
                   [flux_Dz_R `(* (* c c) ,Hx_R)]
                   [flux_Bx_L `,Ez_L]
                   [flux_Bx_R `,Ez_R]
                   [flux_By_L 0.0]
                   [flux_By_R 0.0]
                   [flux_Bz_L `(- ,Ex_L)]
                   [flux_Bz_R `(- ,Ex_R)]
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

(define p1-modal-dg-2d
  (hash
   'name "p1-modal-dg"
   'order 2
   'basis (list
           (list
            1.0
            `xi)
           (list
            1.0
            `eta))
   'left-reconstruction
   (let ([modes (list
                 (list `Dx_0 `Dx_1 `Dx_2 `Dx_3)
                 (list `Dy_0 `Dy_1 `Dy_2 `Dy_3)
                 (list `Dz_0 `Dz_1 `Dz_2 `Dz_3)
                 (list `Bx_0 `Bx_1 `Bx_2 `Bx_3)
                 (list `By_0 `By_1 `By_2 `By_3)
                 (list `Bz_0 `Bz_1 `Bz_2 `Bz_3)
                 (list `alpha_0 `alpha_1 `alpha_2 `alpha_3)
                 (list `beta_x_0 `beta_x_1 `beta_x_2 `beta_x_3)
                 (list `beta_y_0 `beta_y_1 `beta_y_2 `beta_y_3)
                 (list `beta_z_0 `beta_z_1 `beta_z_2 `beta_z_3))])
     (list
      (map
       (lambda (mode)
         `(+ (- ,(list-ref mode 0) ,(list-ref mode 1))
             (* eta (- ,(list-ref mode 2) ,(list-ref mode 3)))))
       modes)
      (map
       (lambda (mode)
         `(+ (- ,(list-ref mode 0) ,(list-ref mode 2))
             (* xi (- ,(list-ref mode 1) ,(list-ref mode 3)))))
       modes)))
   'right-reconstruction
   (let ([modes (list
                 (list `Dx_0 `Dx_1 `Dx_2 `Dx_3)
                 (list `Dy_0 `Dy_1 `Dy_2 `Dy_3)
                 (list `Dz_0 `Dz_1 `Dz_2 `Dz_3)
                 (list `Bx_0 `Bx_1 `Bx_2 `Bx_3)
                 (list `By_0 `By_1 `By_2 `By_3)
                 (list `Bz_0 `Bz_1 `Bz_2 `Bz_3)
                 (list `alpha_0 `alpha_1 `alpha_2 `alpha_3)
                 (list `beta_x_0 `beta_x_1 `beta_x_2 `beta_x_3)
                 (list `beta_y_0 `beta_y_1 `beta_y_2 `beta_y_3)
                 (list `beta_z_0 `beta_z_1 `beta_z_2 `beta_z_3))])
     (list
      (map
       (lambda (mode)
         `(+ (+ ,(list-ref mode 0) ,(list-ref mode 1))
             (* eta (+ ,(list-ref mode 2) ,(list-ref mode 3)))))
       modes)
      (map
       (lambda (mode)
         `(+ (+ ,(list-ref mode 0) ,(list-ref mode 2))
             (* xi (+ ,(list-ref mode 1) ,(list-ref mode 3)))))
       modes)))
   'volume-integrals
   (let* ([modes (list
                  (list `Dx_0 `Dx_1 `Dx_2 `Dx_3)
                  (list `Dy_0 `Dy_1 `Dy_2 `Dy_3)
                  (list `Dz_0 `Dz_1 `Dz_2 `Dz_3)
                  (list `Bx_0 `Bx_1 `Bx_2 `Bx_3)
                  (list `By_0 `By_1 `By_2 `By_3)
                  (list `Bz_0 `Bz_1 `Bz_2 `Bz_3)
                  (list `alpha_0 `alpha_1 `alpha_2 `alpha_3)
                  (list `beta_x_0 `beta_x_1 `beta_x_2 `beta_x_3)
                  (list `beta_y_0 `beta_y_1 `beta_y_2 `beta_y_3)
                  (list `beta_z_0 `beta_z_1 `beta_z_2 `beta_z_3))]
          [quadrature-state
           (lambda (mode sx sy)
             `(+ (+ (+ ,(list-ref mode 0)
                       (* ,sx (* (/ 1.0 (sqrt 3.0))
                                 ,(list-ref mode 1))))
                    (* ,sy (* (/ 1.0 (sqrt 3.0))
                              ,(list-ref mode 2))))
                 (* ,(* sx sy)
                    (* (/ 1.0 3.0)
                       ,(list-ref mode 3)))))]
          [state-minus-minus
           (map
            (lambda (mode)
              (quadrature-state mode -1.0 -1.0))
            modes)]
          [state-plus-minus
           (map
            (lambda (mode)
              (quadrature-state mode 1.0 -1.0))
            modes)]
          [state-minus-plus
           (map
            (lambda (mode)
              (quadrature-state mode -1.0 1.0))
            modes)]
          [state-plus-plus
           (map
            (lambda (mode)
              (quadrature-state mode 1.0 1.0))
            modes)]
          [maxwell-fluxes
           (lambda (state)
             (let ([Dx (list-ref state 0)]
                   [Dy (list-ref state 1)]
                   [Dz (list-ref state 2)]
                   [Bx (list-ref state 3)]
                   [By (list-ref state 4)]
                   [Bz (list-ref state 5)]
                   [alpha (list-ref state 6)]
                   [beta_x (list-ref state 7)]
                   [beta_y (list-ref state 8)]
                   [beta_z (list-ref state 9)])
               (let ([Ex `(+ (* ,alpha ,Dx)
                             (- (* ,beta_y ,Bz)
                                (* ,beta_z ,By)))]
                     [Ey `(- (* ,alpha ,Dy)
                             (- (* ,beta_x ,Bz)
                                (* ,beta_z ,Bx)))]
                     [Ez `(+ (* ,alpha ,Dz)
                             (- (* ,beta_x ,By)
                                (* ,beta_y ,Bx)))]
                     [Hx `(- (* ,alpha ,Bx)
                             (- (* ,beta_y ,Dz)
                                (* ,beta_z ,Dy)))]
                     [Hy `(+ (* ,alpha ,By)
                             (- (* ,beta_x ,Dz)
                                (* ,beta_z ,Dx)))]
                     [Hz `(- (* ,alpha ,Bz)
                             (- (* ,beta_x ,Dy)
                                (* ,beta_y ,Dx)))])
                 (list
                  (list
                   `0.0
                   `(* (* c c) ,Hz)
                   `(- (* (* c c) ,Hy))
                   `0.0
                   `(- ,Ez)
                   `,Ey
                   `0.0
                   `0.0
                   `0.0
                   `0.0)
                  (list
                   `(- (* (* c c) ,Hz))
                   `0.0
                   `(* (* c c) ,Hx)
                   `,Ez
                   `0.0
                   `(- ,Ex)
                   `0.0
                   `0.0
                   `0.0
                   `0.0)))))]
          [flux-minus-minus
           (maxwell-fluxes state-minus-minus)]
          [flux-plus-minus
           (maxwell-fluxes state-plus-minus)]
          [flux-minus-plus
           (maxwell-fluxes state-minus-plus)]
          [flux-plus-plus
           (maxwell-fluxes state-plus-plus)]
          [flux-x-minus-minus (list-ref flux-minus-minus 0)]
          [flux-x-plus-minus (list-ref flux-plus-minus 0)]
          [flux-x-minus-plus (list-ref flux-minus-plus 0)]
          [flux-x-plus-plus (list-ref flux-plus-plus 0)]
          [flux-y-minus-minus (list-ref flux-minus-minus 1)]
          [flux-y-plus-minus (list-ref flux-plus-minus 1)]
          [flux-y-minus-plus (list-ref flux-minus-plus 1)]
          [flux-y-plus-plus (list-ref flux-plus-plus 1)]
          [zero-integrals
           (map
            (lambda (mode)
              `0.0)
            modes)]
          [sum-integrals
           (lambda (minus-minus plus-minus minus-plus plus-plus)
             (map
              (lambda (f-minus-minus
                       f-plus-minus
                       f-minus-plus
                       f-plus-plus)
                `(+ (+ (+ ,f-minus-minus ,f-plus-minus)
                          ,f-minus-plus)
                    ,f-plus-plus))
              minus-minus
              plus-minus
              minus-plus
              plus-plus))]
          [x-mixed-integrals
           (lambda (minus-minus plus-minus minus-plus plus-plus)
             (map
              (lambda (f-minus-minus
                       f-plus-minus
                       f-minus-plus
                       f-plus-plus)
                `(* (/ 1.0 (sqrt 3.0))
                    (- (+ ,f-minus-plus ,f-plus-plus)
                       (+ ,f-minus-minus ,f-plus-minus))))
              minus-minus
              plus-minus
              minus-plus
              plus-plus))]
          [y-mixed-integrals
           (lambda (minus-minus plus-minus minus-plus plus-plus)
             (map
              (lambda (f-minus-minus
                       f-plus-minus
                       f-minus-plus
                       f-plus-plus)
                `(* (/ 1.0 (sqrt 3.0))
                    (- (+ ,f-plus-minus ,f-plus-plus)
                       (+ ,f-minus-minus ,f-minus-plus))))
              minus-minus
              plus-minus
              minus-plus
              plus-plus))])
     (list
      (list
       zero-integrals
       (sum-integrals
        flux-x-minus-minus
        flux-x-plus-minus
        flux-x-minus-plus
        flux-x-plus-plus)
       zero-integrals
       (x-mixed-integrals
        flux-x-minus-minus
        flux-x-plus-minus
        flux-x-minus-plus
        flux-x-plus-plus))
      (list
       zero-integrals
       zero-integrals
       (sum-integrals
        flux-y-minus-minus
        flux-y-plus-minus
        flux-y-minus-plus
        flux-y-plus-plus)
       (y-mixed-integrals
        flux-y-minus-minus
        flux-y-plus-minus
        flux-y-minus-plus
        flux-y-plus-plus))))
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
                         `(+ (* (/ 1.0 3.0) alpha0) (* (/ 2.0 3.0) (+ alpha2 (* dt alpha2_rhs))))
                         `(+ (* (/ 1.0 3.0) beta_x0) (* (/ 2.0 3.0) (+ beta_x2 (* dt beta_x2_rhs))))
                         `(+ (* (/ 1.0 3.0) beta_y0) (* (/ 2.0 3.0) (+ beta_y2 (* dt beta_y2_rhs))))
                         `(+ (* (/ 1.0 3.0) beta_z0) (* (/ 2.0 3.0) (+ beta_z2 (* dt beta_z2_rhs)))))
                   )
   )
  )
                            