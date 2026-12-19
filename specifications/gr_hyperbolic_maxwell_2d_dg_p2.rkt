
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

(define hll-p2-modal-dg-2d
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

(define p2-modal-dg-2d
  (letrec ([states
            (list 'Dx 'Dy 'Dz 'Bx 'By 'Bz 'phi 'psi 'alpha 'beta_x 'beta_y 'beta_z)]
           [zero-expression?
            (lambda (expression)
              (and (number? expression) (= expression 0.0)))]
           [one-expression?
            (lambda (expression)
              (and (number? expression) (= expression 1.0)))]
           [make-sum
            (lambda expressions
              (let ([terms (filter (lambda (expression)
                                     (not (zero-expression? expression)))
                                   expressions)])
                (cond
                  [(null? terms) 0.0]
                  [(null? (cdr terms)) (car terms)]
                  [else (cons '+ terms)])))]
           [make-product
            (lambda expressions
              (if (ormap zero-expression? expressions)
                  0.0
                  (let ([factors (filter (lambda (expression)
                                          (not (one-expression? expression)))
                                        expressions)])
                    (cond
                      [(null? factors) 1.0]
                      [(null? (cdr factors)) (car factors)]
                      [else (cons '* factors)]))))]
           [modal-symbol
            (lambda (state mode)
              (string->symbol
               (string-append (symbol->string state)
                              "_"
                              (number->string mode))))]
           [basis-expression
            (lambda (degree coordinate)
              (cond
                [(= degree 0) 1.0]
                [(= degree 1) coordinate]
                [else `(* 0.5 (- (* 3.0 ,coordinate ,coordinate) 1.0))]))]
           [face-normal-value
            (lambda (degree side)
              (cond
                [(= degree 0) 1.0]
                [(= degree 1) (if (eq? side 'left) -1.0 1.0)]
                [else 1.0]))]
           [face-reconstruction
            (lambda (state direction side)
              (apply
               make-sum
               (for*/list ([j (in-range 3)]
                           [i (in-range 3)])
                 (let ([mode (+ i (* 3 j))])
                   (if (= direction 0)
                       (make-product
                        (face-normal-value i side)
                        (basis-expression j 'eta)
                        (modal-symbol state mode))
                       (make-product
                        (basis-expression i 'xi)
                        (face-normal-value j side)
                        (modal-symbol state mode)))))))]
           [quadrature-basis-value
            (lambda (degree node)
              (cond
                [(= degree 0) 1.0]
                [(= degree 1)
                 (cond
                   [(= node 0) `(- (sqrt (/ 3.0 5.0)))]
                   [(= node 1) 0.0]
                   [else `(sqrt (/ 3.0 5.0))])]
                [else
                 (if (= node 1) -0.5 0.4)]))]
           [quadrature-basis-derivative
            (lambda (degree node)
              (cond
                [(= degree 0) 0.0]
                [(= degree 1) 1.0]
                [else
                 (cond
                   [(= node 0) `(- (* 3.0 (sqrt (/ 3.0 5.0))))]
                   [(= node 1) 0.0]
                   [else `(* 3.0 (sqrt (/ 3.0 5.0)))])]))]
           [quadrature-weight
            (lambda (node)
              (if (= node 1)
                  `(/ 8.0 9.0)
                  `(/ 5.0 9.0)))]
           [node-reconstruction
            (lambda (state x-node y-node)
              (apply
               make-sum
               (for*/list ([j (in-range 3)]
                           [i (in-range 3)])
                 (make-product
                  (quadrature-basis-value i x-node)
                  (quadrature-basis-value j y-node)
                  (modal-symbol state (+ i (* 3 j)))))))]
           [node-state
            (lambda (x-node y-node)
              (map (lambda (state)
                     (node-reconstruction state x-node y-node))
                   states))]
           [maxwell-fluxes
            (lambda (reconstructed-state)
              (let* ([Dx (list-ref reconstructed-state 0)]
                     [Dy (list-ref reconstructed-state 1)]
                     [Dz (list-ref reconstructed-state 2)]
                     [Bx (list-ref reconstructed-state 3)]
                     [By (list-ref reconstructed-state 4)]
                     [Bz (list-ref reconstructed-state 5)]
                     [phi (list-ref reconstructed-state 6)]
                     [psi (list-ref reconstructed-state 7)]
                     [alpha (list-ref reconstructed-state 8)]
                     [beta_x (list-ref reconstructed-state 9)]
                     [beta_y (list-ref reconstructed-state 10)]
                     [beta_z (list-ref reconstructed-state 11)]
                     [Ex `(+ (* ,alpha ,Dx)
                             (- (- (* ,beta_y ,Bz) (* ,beta_z ,By))))]
                     [Ey `(- (* ,alpha ,Dy)
                             (- (* ,beta_x ,Bz) (* ,beta_z ,Bx)))]
                     [Ez `(+ (* ,alpha ,Dz)
                             (- (- (* ,beta_x ,By) (* ,beta_y ,Bx))))]
                     [Hx `(- (* ,alpha ,Bx)
                             (- (* ,beta_y ,Dz) (* ,beta_z ,Dy)))]
                     [Hy `(+ (* ,alpha ,By)
                             (- (- (* ,beta_x ,Dz) (* ,beta_z ,Dx))))]
                     [Hz `(- (* ,alpha ,Bz)
                             (- (* ,beta_x ,Dy) (* ,beta_y ,Dx)))])
                (list
                 (list `(* (* c c) (* chi ,phi))
                       `(* (* c c) ,Hz)
                       `(- (* (* c c) ,Hy))
                       `(* gamma ,psi)
                       `(- ,Ez)
                       Ey
                       `(* chi ,Ex)
                       `(* (* c c) (* gamma ,Hx))
                       0.0
                       0.0
                       0.0
                       0.0)
                 (list `(- (* (* c c) ,Hz))
                       `(* (* c c) (* chi ,phi))
                       `(* (* c c) ,Hx)
                       Ez
                       `(* gamma ,psi)
                       `(- ,Ex)
                       `(* chi ,Ey)
                       `(* (* c c) (* gamma ,Hy))
                       0.0
                       0.0
                       0.0
                       0.0))))]
           [node-flux
            (lambda (direction x-node y-node)
              (list-ref
               (maxwell-fluxes (node-state x-node y-node))
               direction))]
           [volume-integral
            (lambda (direction i j component)
              (apply
               make-sum
               (for*/list ([y-node (in-range 3)]
                           [x-node (in-range 3)])
                 (make-product
                  (quadrature-weight x-node)
                  (quadrature-weight y-node)
                  (if (= direction 0)
                      (quadrature-basis-derivative i x-node)
                      (quadrature-basis-value i x-node))
                  (if (= direction 0)
                      (quadrature-basis-value j y-node)
                      (quadrature-basis-derivative j y-node))
                  (list-ref
                   (node-flux direction x-node y-node)
                   component)))))]
           [direction-volume-integrals
            (lambda (direction)
              (for*/list ([j (in-range 3)]
                          [i (in-range 3)])
                (for/list ([component (in-range 12)])
                  (volume-integral direction i j component))))])
    (hash
     'name "p2-modal-dg"
     'order 3
     'basis (list
             (list
              1.0
              `xi
              `(* 0.5 (- (* 3.0 xi xi) 1.0)))
             (list
              1.0
              `eta
              `(* 0.5 (- (* 3.0 eta eta) 1.0))))
     'left-reconstruction
     (list
      (map (lambda (state)
             (face-reconstruction state 0 'left))
           states)
      (map (lambda (state)
             (face-reconstruction state 1 'left))
           states))
     'right-reconstruction
     (list
      (map (lambda (state)
             (face-reconstruction state 0 'right))
           states)
      (map (lambda (state)
             (face-reconstruction state 1 'right))
           states))
     'volume-integrals
     (list
      (direction-volume-integrals 0)
      (direction-volume-integrals 1)))))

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
                            