
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
} gr_maxwell_1d_coordinates;

typedef struct {
  double Dx;
  double Dy;
  double Dz;
  double Bx;
  double By;
  double Bz;
  double alpha;
  double beta_x;
  double beta_y;
  double beta_z;
} gr_maxwell_1d_state;

static inline bool
gr_maxwell_1d_state_valid(const gr_maxwell_1d_state *U)
{
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;
  
  return (alpha > 0.0);
}

typedef struct {
  double c;
} gr_maxwell_1d_parameters;

static inline bool
gr_maxwell_1d_parameters_valid(const gr_maxwell_1d_parameters *P)
{
  double c = P->c;

  return (c > 0.0);
}

typedef struct {
  double flux_Dx;
  double flux_Dy;
  double flux_Dz;
  double flux_Bx;
  double flux_By;
  double flux_Bz;
  double flux_alpha;
  double flux_beta_x;
  double flux_beta_y;
  double flux_beta_z;
} gr_maxwell_1d_flux;

typedef struct {
  void (*x_flux)(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
    const gr_maxwell_1d_state *U, gr_maxwell_1d_flux *flux);
} gr_maxwell_1d_fluxes_1D;

static inline void
gr_maxwell_1d_x_flux(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
  const gr_maxwell_1d_state *U, gr_maxwell_1d_flux *flux)
{
  double x = C->x;
  double c = P->c;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;

  double expr1 = (c * c);

  flux->flux_Dx = 0.0;
  flux->flux_Dy = (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))));
  flux->flux_Dz = -((expr1 * ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)))));
  flux->flux_Bx = 0.0;
  flux->flux_By = -(((alpha * Dz) + ((beta_x * By) - (beta_y * Bx))));
  flux->flux_Bz = ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)));
  flux->flux_alpha = 0.0;
  flux->flux_beta_x = 0.0;
  flux->flux_beta_y = 0.0;
  flux->flux_beta_z = 0.0;
}

static inline gr_maxwell_1d_fluxes_1D
create_fluxes()
{
  gr_maxwell_1d_fluxes_1D fluxes;

  fluxes.x_flux = gr_maxwell_1d_x_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
  double mu7;
  double mu8;
  double mu9;
  double mu10;
} gr_maxwell_1d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
    const gr_maxwell_1d_state *U, gr_maxwell_1d_wavespeed *wavespeed);
} gr_maxwell_1d_wavespeed_estimate_1D;

static inline void
gr_maxwell_1d_x_wavespeed(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
  const gr_maxwell_1d_state *U, gr_maxwell_1d_wavespeed *wavespeed)
{
  double x = C->x;
  double c = P->c;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;

  double expr1 = (alpha * c);
  double expr2 = (-(expr1) - beta_x);
  double expr3 = (expr1 - beta_x);

  wavespeed->mu1 = expr2;
  wavespeed->mu2 = expr2;
  wavespeed->mu3 = expr3;
  wavespeed->mu4 = expr3;
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
  wavespeed->mu7 = 0.0;
  wavespeed->mu8 = 0.0;
  wavespeed->mu9 = 0.0;
  wavespeed->mu10 = 0.0;
}

static inline gr_maxwell_1d_wavespeed_estimate_1D
create_wavespeeds()
{
  gr_maxwell_1d_wavespeed_estimate_1D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = gr_maxwell_1d_x_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double Dx_x;
  double Dy_x;
  double Dz_x;
  double Bx_x;
  double By_x;
  double Bz_x;
  double alpha_x;
  double beta_x_x;
  double beta_y_x;
  double beta_z_x;
} gr_maxwell_1d_gradient;

typedef struct {
  double diffusive_flux_Dx;
  double diffusive_flux_Dy;
  double diffusive_flux_Dz;
  double diffusive_flux_Bx;
  double diffusive_flux_By;
  double diffusive_flux_Bz;
  double diffusive_flux_alpha;
  double diffusive_flux_beta_x;
  double diffusive_flux_beta_y;
  double diffusive_flux_beta_z;
} gr_maxwell_1d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
    const gr_maxwell_1d_state *U, gr_maxwell_1d_gradient *DU, gr_maxwell_1d_diffusive_flux *flux);
} gr_maxwell_1d_diffusive_fluxes_1D;

static inline void
gr_maxwell_1d_x_diffusive_flux(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
  const gr_maxwell_1d_state *U, gr_maxwell_1d_gradient *DU, gr_maxwell_1d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double c = P->c;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;
  double Dx_x = DU->Dx_x;
  double Dy_x = DU->Dy_x;
  double Dz_x = DU->Dz_x;
  double Bx_x = DU->Bx_x;
  double By_x = DU->By_x;
  double Bz_x = DU->Bz_x;
  double alpha_x = DU->alpha_x;
  double beta_x_x = DU->beta_x_x;
  double beta_y_x = DU->beta_y_x;
  double beta_z_x = DU->beta_z_x;



  diffusive_flux->diffusive_flux_Dx = 0.0;
  diffusive_flux->diffusive_flux_Dy = 0.0;
  diffusive_flux->diffusive_flux_Dz = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
  diffusive_flux->diffusive_flux_alpha = 0.0;
  diffusive_flux->diffusive_flux_beta_x = 0.0;
  diffusive_flux->diffusive_flux_beta_y = 0.0;
  diffusive_flux->diffusive_flux_beta_z = 0.0;
}

static inline gr_maxwell_1d_diffusive_fluxes_1D
create_diffusive_fluxes()
{
  gr_maxwell_1d_diffusive_fluxes_1D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = gr_maxwell_1d_x_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_Dx;
  double source_Dy;
  double source_Dz;
  double source_Bx;
  double source_By;
  double source_Bz;
  double source_alpha;
  double source_beta_x;
  double source_beta_y;
  double source_beta_z;
} gr_maxwell_1d_source;

static inline void
gr_maxwell_1d_source_term(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
  const gr_maxwell_1d_state *U, gr_maxwell_1d_source *source)
{
  double x = C->x;
  double c = P->c;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;


  source->source_Dx = 0.0;
  source->source_Dy = 0.0;
  source->source_Dz = 0.0;
  source->source_Bx = 0.0;
  source->source_By = 0.0;
  source->source_Bz = 0.0;
  source->source_alpha = 0.0;
  source->source_beta_x = 0.0;
  source->source_beta_y = 0.0;
  source->source_beta_z = 0.0;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
  double mu7;
  double mu8;
  double mu9;
  double mu10;
} gr_maxwell_1d_source_speed;

static inline void
gr_maxwell_1d_source_speed_estimate(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
  const gr_maxwell_1d_state *U, gr_maxwell_1d_source_speed *source_speed)
{
  double x = C->x;
  double c = P->c;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;


  source_speed->mu1 = 0.0;
  source_speed->mu2 = 0.0;
  source_speed->mu3 = 0.0;
  source_speed->mu4 = 0.0;
  source_speed->mu5 = 0.0;
  source_speed->mu6 = 0.0;
  source_speed->mu7 = 0.0;
  source_speed->mu8 = 0.0;
  source_speed->mu9 = 0.0;
  source_speed->mu10 = 0.0;
}

typedef struct {
  double wave_Dx;
  double wave_Dy;
  double wave_Dz;
  double wave_Bx;
  double wave_By;
  double wave_Bz;
  double wave_alpha;
  double wave_beta_x;
  double wave_beta_y;
  double wave_beta_z;
} gr_maxwell_1d_hll_wave;

typedef struct {
  gr_maxwell_1d_hll_wave wave1;
  gr_maxwell_1d_hll_wave wave2;
} gr_maxwell_1d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C_R,
    const gr_maxwell_1d_state *U_L, const gr_maxwell_1d_state *U_R,
    const gr_maxwell_1d_parameters *P, gr_maxwell_1d_hll_wave_family *wave_family);
} gr_maxwell_1d_hll_waves_1D;

static inline void
gr_maxwell_1d_hll_x_wave_family(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C_R,
  const gr_maxwell_1d_state *U_L, const gr_maxwell_1d_state *U_R,
  const gr_maxwell_1d_parameters *P, gr_maxwell_1d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double Dx_L = U_L->Dx;
  double Dx_R = U_R->Dx;
  double Dy_L = U_L->Dy;
  double Dy_R = U_R->Dy;
  double Dz_L = U_L->Dz;
  double Dz_R = U_R->Dz;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double alpha_L = U_L->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;

  double expr1 = (Dx_R - Dx_L);
  double expr2 = (0.5 * expr1);
  double expr3 = (alpha_L * c);
  double expr4 = (alpha_R * c);
  double expr5 = fmin((-(expr3) - beta_x_L), (-(expr4) - beta_x_R));
  double expr6 = fmax((expr3 - beta_x_L), (expr4 - beta_x_R));
  double expr7 = (expr5 + expr6);
  double expr8 = (0.0 - 0.0);
  double expr9 = (expr6 - expr5);
  double expr10 = (((0.5 * (expr7 * expr1)) - expr8) / expr9);
  double expr11 = (Dy_R - Dy_L);
  double expr12 = (0.5 * expr11);
  double expr13 = (c * c);
  double expr14 = (((0.5 * (expr7 * expr11)) - ((expr13 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))))
    - (expr13 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))))) / expr9);
  double expr15 = (Dz_R - Dz_L);
  double expr16 = (0.5 * expr15);
  double expr17 = (((0.5 * (expr7 * expr15)) - (-((expr13 * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R *
    Dx_R))))) - -((expr13 * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))))))) / expr9);
  double expr18 = (Bx_R - Bx_L);
  double expr19 = (0.5 * expr18);
  double expr20 = (((0.5 * (expr7 * expr18)) - expr8) / expr9);
  double expr21 = (By_R - By_L);
  double expr22 = (0.5 * expr21);
  double expr23 = (((0.5 * (expr7 * expr21)) - (-(((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)))) -
    -(((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))))) / expr9);
  double expr24 = (Bz_R - Bz_L);
  double expr25 = (0.5 * expr24);
  double expr26 = (((0.5 * (expr7 * expr24)) - (((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) - ((alpha_L
    * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))))) / expr9);
  double expr27 = (alpha_R - alpha_L);
  double expr28 = (0.5 * expr27);
  double expr29 = (((0.5 * (expr7 * expr27)) - expr8) / expr9);
  double expr30 = (beta_x_R - beta_x_L);
  double expr31 = (0.5 * expr30);
  double expr32 = (((0.5 * (expr7 * expr30)) - expr8) / expr9);
  double expr33 = (beta_y_R - beta_y_L);
  double expr34 = (0.5 * expr33);
  double expr35 = (((0.5 * (expr7 * expr33)) - expr8) / expr9);
  double expr36 = (beta_z_R - beta_z_L);
  double expr37 = (0.5 * expr36);
  double expr38 = (((0.5 * (expr7 * expr36)) - expr8) / expr9);

  wave_family->wave1.wave_Dx = (expr2 + expr10);
  wave_family->wave1.wave_Dy = (expr12 + expr14);
  wave_family->wave1.wave_Dz = (expr16 + expr17);
  wave_family->wave1.wave_Bx = (expr19 + expr20);
  wave_family->wave1.wave_By = (expr22 + expr23);
  wave_family->wave1.wave_Bz = (expr25 + expr26);
  wave_family->wave1.wave_alpha = (expr28 + expr29);
  wave_family->wave1.wave_beta_x = (expr31 + expr32);
  wave_family->wave1.wave_beta_y = (expr34 + expr35);
  wave_family->wave1.wave_beta_z = (expr37 + expr38);

  wave_family->wave2.wave_Dx = (expr2 - expr10);
  wave_family->wave2.wave_Dy = (expr12 - expr14);
  wave_family->wave2.wave_Dz = (expr16 - expr17);
  wave_family->wave2.wave_Bx = (expr19 - expr20);
  wave_family->wave2.wave_By = (expr22 - expr23);
  wave_family->wave2.wave_Bz = (expr25 - expr26);
  wave_family->wave2.wave_alpha = (expr28 - expr29);
  wave_family->wave2.wave_beta_x = (expr31 - expr32);
  wave_family->wave2.wave_beta_y = (expr34 - expr35);
  wave_family->wave2.wave_beta_z = (expr37 - expr38);
}

static inline gr_maxwell_1d_hll_waves_1D
create_waves()
{
  gr_maxwell_1d_hll_waves_1D waves;

  waves.x_wave_family = gr_maxwell_1d_hll_x_wave_family;
  
  return waves;
}

static inline bool
gr_maxwell_1d_hll_x_waves_consistent(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_state *U,
  const gr_maxwell_1d_parameters *P)
{
  gr_maxwell_1d_hll_wave_family wave_family;
  gr_maxwell_1d_hll_x_wave_family(C, C, U, U, P, &wave_family);

  double Dx_wave1 = wave_family.wave1.wave_Dx;
  double Dx_wave2 = wave_family.wave2.wave_Dx;
  double Dy_wave1 = wave_family.wave1.wave_Dy;
  double Dy_wave2 = wave_family.wave2.wave_Dy;
  double Dz_wave1 = wave_family.wave1.wave_Dz;
  double Dz_wave2 = wave_family.wave2.wave_Dz;
  double Bx_wave1 = wave_family.wave1.wave_Bx;
  double Bx_wave2 = wave_family.wave2.wave_Bx;
  double By_wave1 = wave_family.wave1.wave_By;
  double By_wave2 = wave_family.wave2.wave_By;
  double Bz_wave1 = wave_family.wave1.wave_Bz;
  double Bz_wave2 = wave_family.wave2.wave_Bz;
  double alpha_wave1 = wave_family.wave1.wave_alpha;
  double alpha_wave2 = wave_family.wave2.wave_alpha;
  double beta_x_wave1 = wave_family.wave1.wave_beta_x;
  double beta_x_wave2 = wave_family.wave2.wave_beta_x;
  double beta_y_wave1 = wave_family.wave1.wave_beta_y;
  double beta_y_wave2 = wave_family.wave2.wave_beta_y;
  double beta_z_wave1 = wave_family.wave1.wave_beta_z;
  double beta_z_wave2 = wave_family.wave2.wave_beta_z;

  return ((fabs(Dx_wave1) < 1.0e-8) && (fabs(Dx_wave2) < 1.0e-8) &&
    (fabs(Dy_wave1) < 1.0e-8) && (fabs(Dy_wave2) < 1.0e-8) &&
    (fabs(Dz_wave1) < 1.0e-8) && (fabs(Dz_wave2) < 1.0e-8) &&
    (fabs(Bx_wave1) < 1.0e-8) && (fabs(Bx_wave2) < 1.0e-8) &&
    (fabs(By_wave1) < 1.0e-8) && (fabs(By_wave2) < 1.0e-8) &&
    (fabs(Bz_wave1) < 1.0e-8) && (fabs(Bz_wave2) < 1.0e-8) &&
    (fabs(alpha_wave1) < 1.0e-8) && (fabs(alpha_wave2) < 1.0e-8) &&
    (fabs(beta_x_wave1) < 1.0e-8) && (fabs(beta_x_wave2) < 1.0e-8) &&
    (fabs(beta_y_wave1) < 1.0e-8) && (fabs(beta_y_wave2) < 1.0e-8) &&
    (fabs(beta_z_wave1) < 1.0e-8) && (fabs(beta_z_wave2) < 1.0e-8));
}

static inline bool
gr_maxwell_1d_hll_x_waves_valid(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C_R,
  const gr_maxwell_1d_state *U_L, const gr_maxwell_1d_state *U_R, const gr_maxwell_1d_parameters *P)
{
  double Dx_L = U_L->Dx;
  double Dx_R = U_R->Dx;
  double Dy_L = U_L->Dy;
  double Dy_R = U_R->Dy;
  double Dz_L = U_L->Dz;
  double Dz_R = U_R->Dz;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double alpha_L = U_L->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z_R = U_R->beta_z;

  double Dx_jump = Dx_R - Dx_L;
  double Dy_jump = Dy_R - Dy_L;
  double Dz_jump = Dz_R - Dz_L;
  double Bx_jump = Bx_R - Bx_L;
  double By_jump = By_R - By_L;
  double Bz_jump = Bz_R - Bz_L;
  double alpha_jump = alpha_R - alpha_L;
  double beta_x_jump = beta_x_R - beta_x_L;
  double beta_y_jump = beta_y_R - beta_y_L;
  double beta_z_jump = beta_z_R - beta_z_L;

  gr_maxwell_1d_hll_wave_family wave_family;
  gr_maxwell_1d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double Dx_wave_sum = wave_family.wave1.wave_Dx + wave_family.wave2.wave_Dx;
  double Dy_wave_sum = wave_family.wave1.wave_Dy + wave_family.wave2.wave_Dy;
  double Dz_wave_sum = wave_family.wave1.wave_Dz + wave_family.wave2.wave_Dz;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;
  double alpha_wave_sum = wave_family.wave1.wave_alpha + wave_family.wave2.wave_alpha;
  double beta_x_wave_sum = wave_family.wave1.wave_beta_x + wave_family.wave2.wave_beta_x;
  double beta_y_wave_sum = wave_family.wave1.wave_beta_y + wave_family.wave2.wave_beta_y;
  double beta_z_wave_sum = wave_family.wave1.wave_beta_z + wave_family.wave2.wave_beta_z;

  return (fabs(Dx_jump - Dx_wave_sum) < 1.0e-8) && (fabs(Dy_jump - Dy_wave_sum) < 1.0e-8) && (fabs(Dz_jump -
    Dz_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) && (fabs(By_jump - By_wave_sum) < 1.0e-8) &&
    (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8) && (fabs(alpha_jump - alpha_wave_sum) < 1.0e-8) && (fabs(beta_x_jump -
    beta_x_wave_sum) < 1.0e-8) && (fabs(beta_y_jump - beta_y_wave_sum) < 1.0e-8) && (fabs(beta_z_jump - beta_z_wave_sum)
    < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} gr_maxwell_1d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C_R,
    const gr_maxwell_1d_state *U_L, const gr_maxwell_1d_state *U_R,
    const gr_maxwell_1d_parameters *P, gr_maxwell_1d_hll_speed_family *speed_family);
} gr_maxwell_1d_hll_speeds_1D;

static inline void
gr_maxwell_1d_hll_x_speed_family(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C_R,
  const gr_maxwell_1d_state *U_L, const gr_maxwell_1d_state *U_R,
  const gr_maxwell_1d_parameters *P, gr_maxwell_1d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double Dx_L = U_L->Dx;
  double Dx_R = U_R->Dx;
  double Dy_L = U_L->Dy;
  double Dy_R = U_R->Dy;
  double Dz_L = U_L->Dz;
  double Dz_R = U_R->Dz;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double alpha_L = U_L->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;

  double expr1 = (alpha_L * c);
  double expr2 = (alpha_R * c);

  speed_family->speed1 = fmin((-(expr1) - beta_x_L), (-(expr2) - beta_x_R));
  speed_family->speed2 = fmax((expr1 - beta_x_L), (expr2 - beta_x_R));
}

static inline gr_maxwell_1d_hll_speeds_1D
create_speeds()
{
  gr_maxwell_1d_hll_speeds_1D speeds;

  speeds.x_speed_family = gr_maxwell_1d_hll_x_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_Dx;
  double fluctuation_Dy;
  double fluctuation_Dz;
  double fluctuation_Bx;
  double fluctuation_By;
  double fluctuation_Bz;
  double fluctuation_alpha;
  double fluctuation_beta_x;
  double fluctuation_beta_y;
  double fluctuation_beta_z;
} gr_maxwell_1d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C_R,
    const gr_maxwell_1d_state *U_L, const gr_maxwell_1d_state *U_R,
    const gr_maxwell_1d_parameters *P, gr_maxwell_1d_hll_fluctuation *fluctuation);
} gr_maxwell_1d_hll_fluctuations_1D;

static inline void
gr_maxwell_1d_hll_x_left_fluctuation(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C_R,
  const gr_maxwell_1d_state *U_L, const gr_maxwell_1d_state *U_R,
  const gr_maxwell_1d_parameters *P, gr_maxwell_1d_hll_fluctuation *left_fluctuation)
{
  gr_maxwell_1d_hll_wave_family wave_family;
  gr_maxwell_1d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_1d_hll_speed_family speed_family;
  gr_maxwell_1d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_Dx = 
    (wave_family.wave1.wave_Dx * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Dx * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Dy = 
    (wave_family.wave1.wave_Dy * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Dy * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Dz = 
    (wave_family.wave1.wave_Dz * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Dz * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Bx = 
    (wave_family.wave1.wave_Bx * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bx * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_By = 
    (wave_family.wave1.wave_By * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_By * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Bz = 
    (wave_family.wave1.wave_Bz * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bz * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_alpha = 
    (wave_family.wave1.wave_alpha * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_alpha * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_beta_x = 
    (wave_family.wave1.wave_beta_x * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_beta_x * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_beta_y = 
    (wave_family.wave1.wave_beta_y * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_beta_y * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_beta_z = 
    (wave_family.wave1.wave_beta_z * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_beta_z * fmin(speed_family.speed2, 0.0));
}

static inline void
gr_maxwell_1d_hll_x_right_fluctuation(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C_R,
  const gr_maxwell_1d_state *U_L, const gr_maxwell_1d_state *U_R,
  const gr_maxwell_1d_parameters *P, gr_maxwell_1d_hll_fluctuation *right_fluctuation)
{
  gr_maxwell_1d_hll_wave_family wave_family;
  gr_maxwell_1d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_1d_hll_speed_family speed_family;
  gr_maxwell_1d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_Dx = 
    (wave_family.wave1.wave_Dx * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Dx * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Dy = 
    (wave_family.wave1.wave_Dy * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Dy * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Dz = 
    (wave_family.wave1.wave_Dz * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Dz * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Bx = 
    (wave_family.wave1.wave_Bx * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bx * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_By = 
    (wave_family.wave1.wave_By * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_By * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Bz = 
    (wave_family.wave1.wave_Bz * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bz * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_alpha = 
    (wave_family.wave1.wave_alpha * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_alpha * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_beta_x = 
    (wave_family.wave1.wave_beta_x * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_beta_x * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_beta_y = 
    (wave_family.wave1.wave_beta_y * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_beta_y * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_beta_z = 
    (wave_family.wave1.wave_beta_z * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_beta_z * fmax(speed_family.speed2, 0.0));
}

static inline gr_maxwell_1d_hll_fluctuations_1D
create_left_fluctuations()
{
  gr_maxwell_1d_hll_fluctuations_1D left_fluctuations;

  left_fluctuations.x_fluctuation = gr_maxwell_1d_hll_x_left_fluctuation;

  return left_fluctuations;
}

static inline gr_maxwell_1d_hll_fluctuations_1D
create_right_fluctuations()
{
  gr_maxwell_1d_hll_fluctuations_1D right_fluctuations;

  right_fluctuations.x_fluctuation = gr_maxwell_1d_hll_x_right_fluctuation;

  return right_fluctuations;
}

static inline bool
gr_maxwell_1d_hll_x_left_fluctuations_consistent(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_state *U,
  const gr_maxwell_1d_parameters *P)
{
  gr_maxwell_1d_hll_fluctuation left_fluctuation;
  gr_maxwell_1d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double Dx_left_fluctuation = left_fluctuation.fluctuation_Dx;
  double Dy_left_fluctuation = left_fluctuation.fluctuation_Dy;
  double Dz_left_fluctuation = left_fluctuation.fluctuation_Dz;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;
  double alpha_left_fluctuation = left_fluctuation.fluctuation_alpha;
  double beta_x_left_fluctuation = left_fluctuation.fluctuation_beta_x;
  double beta_y_left_fluctuation = left_fluctuation.fluctuation_beta_y;
  double beta_z_left_fluctuation = left_fluctuation.fluctuation_beta_z;

  return ((fabs(Dx_left_fluctuation) < 1.0e-8) && (fabs(Dy_left_fluctuation) < 1.0e-8) && (fabs(Dz_left_fluctuation) <
    1.0e-8) && (fabs(Bx_left_fluctuation) < 1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) &&
    (fabs(Bz_left_fluctuation) < 1.0e-8) && (fabs(alpha_left_fluctuation) < 1.0e-8) && (fabs(beta_x_left_fluctuation) <
    1.0e-8) && (fabs(beta_y_left_fluctuation) < 1.0e-8) && (fabs(beta_z_left_fluctuation) < 1.0e-8));
}

static inline bool
gr_maxwell_1d_hll_x_right_fluctuations_consistent(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_state *U,
  const gr_maxwell_1d_parameters *P)
{
  gr_maxwell_1d_hll_fluctuation right_fluctuation;
  gr_maxwell_1d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double Dx_right_fluctuation = right_fluctuation.fluctuation_Dx;
  double Dy_right_fluctuation = right_fluctuation.fluctuation_Dy;
  double Dz_right_fluctuation = right_fluctuation.fluctuation_Dz;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;
  double alpha_right_fluctuation = right_fluctuation.fluctuation_alpha;
  double beta_x_right_fluctuation = right_fluctuation.fluctuation_beta_x;
  double beta_y_right_fluctuation = right_fluctuation.fluctuation_beta_y;
  double beta_z_right_fluctuation = right_fluctuation.fluctuation_beta_z;

  return ((fabs(Dx_right_fluctuation) < 1.0e-8) && (fabs(Dy_right_fluctuation) < 1.0e-8) && (fabs(Dz_right_fluctuation)
    < 1.0e-8) && (fabs(Bx_right_fluctuation) < 1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) &&
    (fabs(Bz_right_fluctuation) < 1.0e-8) && (fabs(alpha_right_fluctuation) < 1.0e-8) && (fabs(beta_x_right_fluctuation)
    < 1.0e-8) && (fabs(beta_y_right_fluctuation) < 1.0e-8) && (fabs(beta_z_right_fluctuation) < 1.0e-8));
}

static inline bool
gr_maxwell_1d_hll_x_fluctuations_valid(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C_R,
  const gr_maxwell_1d_state *U_L, const gr_maxwell_1d_state *U_R, const gr_maxwell_1d_parameters *P)
{
  gr_maxwell_1d_flux left_flux;
  gr_maxwell_1d_x_flux(C_L, P, U_L, &left_flux);

  gr_maxwell_1d_flux right_flux;
  gr_maxwell_1d_x_flux(C_R, P, U_R, &right_flux);

  double Dx_flux_jump = right_flux.flux_Dx - left_flux.flux_Dx;
  double Dy_flux_jump = right_flux.flux_Dy - left_flux.flux_Dy;
  double Dz_flux_jump = right_flux.flux_Dz - left_flux.flux_Dz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double alpha_flux_jump = right_flux.flux_alpha - left_flux.flux_alpha;
  double beta_x_flux_jump = right_flux.flux_beta_x - left_flux.flux_beta_x;
  double beta_y_flux_jump = right_flux.flux_beta_y - left_flux.flux_beta_y;
  double beta_z_flux_jump = right_flux.flux_beta_z - left_flux.flux_beta_z;

  gr_maxwell_1d_hll_fluctuation left_fluctuation;
  gr_maxwell_1d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_maxwell_1d_hll_fluctuation right_fluctuation;
  gr_maxwell_1d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double Dx_fluctuation_sum = left_fluctuation.fluctuation_Dx + right_fluctuation.fluctuation_Dx;
  double Dy_fluctuation_sum = left_fluctuation.fluctuation_Dy + right_fluctuation.fluctuation_Dy;
  double Dz_fluctuation_sum = left_fluctuation.fluctuation_Dz + right_fluctuation.fluctuation_Dz;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;
  double alpha_fluctuation_sum = left_fluctuation.fluctuation_alpha + right_fluctuation.fluctuation_alpha;
  double beta_x_fluctuation_sum = left_fluctuation.fluctuation_beta_x + right_fluctuation.fluctuation_beta_x;
  double beta_y_fluctuation_sum = left_fluctuation.fluctuation_beta_y + right_fluctuation.fluctuation_beta_y;
  double beta_z_fluctuation_sum = left_fluctuation.fluctuation_beta_z + right_fluctuation.fluctuation_beta_z;

  return (fabs(Dx_flux_jump - Dx_fluctuation_sum) < 1.0e-8) && (fabs(Dy_flux_jump - Dy_fluctuation_sum) < 1.0e-8) &&
    (fabs(Dz_flux_jump - Dz_fluctuation_sum) < 1.0e-8) && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) &&
    (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) && (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8) &&
    (fabs(alpha_flux_jump - alpha_fluctuation_sum) < 1.0e-8) && (fabs(beta_x_flux_jump - beta_x_fluctuation_sum) <
    1.0e-8) && (fabs(beta_y_flux_jump - beta_y_fluctuation_sum) < 1.0e-8) && (fabs(beta_z_flux_jump -
    beta_z_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double dg_state_Dx_0;
  double dg_state_Dx_1;
  double dg_state_Dx_2;
  double dg_state_Dy_0;
  double dg_state_Dy_1;
  double dg_state_Dy_2;
  double dg_state_Dz_0;
  double dg_state_Dz_1;
  double dg_state_Dz_2;
  double dg_state_Bx_0;
  double dg_state_Bx_1;
  double dg_state_Bx_2;
  double dg_state_By_0;
  double dg_state_By_1;
  double dg_state_By_2;
  double dg_state_Bz_0;
  double dg_state_Bz_1;
  double dg_state_Bz_2;
  double dg_state_alpha_0;
  double dg_state_alpha_1;
  double dg_state_alpha_2;
  double dg_state_beta_x_0;
  double dg_state_beta_x_1;
  double dg_state_beta_x_2;
  double dg_state_beta_y_0;
  double dg_state_beta_y_1;
  double dg_state_beta_y_2;
  double dg_state_beta_z_0;
  double dg_state_beta_z_1;
  double dg_state_beta_z_2;
} gr_maxwell_1d_p2_modal_dg_gr_maxwell_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} gr_maxwell_1d_p2_modal_dg_gr_maxwell_basis;

typedef struct {
  void (*x_basis)(const double xi, gr_maxwell_1d_p2_modal_dg_gr_maxwell_basis *basis);
} gr_maxwell_1d_p2_modal_dg_gr_maxwell_basis_1D;

static inline void
gr_maxwell_1d_p2_modal_dg_gr_maxwell_x_basis(const double xi, gr_maxwell_1d_p2_modal_dg_gr_maxwell_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline gr_maxwell_1d_p2_modal_dg_gr_maxwell_basis_1D
create_basis()
{
  gr_maxwell_1d_p2_modal_dg_gr_maxwell_basis_1D basis;

  basis.x_basis = gr_maxwell_1d_p2_modal_dg_gr_maxwell_x_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_Dx;
  double dg_reconstruction_Dy;
  double dg_reconstruction_Dz;
  double dg_reconstruction_Bx;
  double dg_reconstruction_By;
  double dg_reconstruction_Bz;
  double dg_reconstruction_alpha;
  double dg_reconstruction_beta_x;
  double dg_reconstruction_beta_y;
  double dg_reconstruction_beta_z;
} gr_maxwell_1d_p2_modal_dg_gr_maxwell_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
    const gr_maxwell_1d_p2_modal_dg_gr_maxwell_state *dg_state, gr_maxwell_1d_p2_modal_dg_gr_maxwell_reconstruction *dg_reconstruction);
} gr_maxwell_1d_p2_modal_dg_gr_maxwell_reconstruction_1D;

static inline void
gr_maxwell_1d_p2_modal_dg_gr_maxwell_x_left_reconstruction(const double xi, const gr_maxwell_1d_coordinates *C,
  const gr_maxwell_1d_parameters *P, const gr_maxwell_1d_p2_modal_dg_gr_maxwell_state *dg_state,
  gr_maxwell_1d_p2_modal_dg_gr_maxwell_reconstruction *left_reconstruction)
{
  double x = C->x;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;

  left_reconstruction->dg_reconstruction_Dx = ((Dx_0 - Dx_1) + Dx_2);
  left_reconstruction->dg_reconstruction_Dy = ((Dy_0 - Dy_1) + Dy_2);
  left_reconstruction->dg_reconstruction_Dz = ((Dz_0 - Dz_1) + Dz_2);
  left_reconstruction->dg_reconstruction_Bx = ((Bx_0 - Bx_1) + Bx_2);
  left_reconstruction->dg_reconstruction_By = ((By_0 - By_1) + By_2);
  left_reconstruction->dg_reconstruction_Bz = ((Bz_0 - Bz_1) + Bz_2);
  left_reconstruction->dg_reconstruction_alpha = ((alpha_0 - alpha_1) + alpha_2);
  left_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 - beta_x_1) + beta_x_2);
  left_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 - beta_y_1) + beta_y_2);
  left_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 - beta_z_1) + beta_z_2);
}

static inline void
gr_maxwell_1d_p2_modal_dg_gr_maxwell_x_right_reconstruction(const double xi, const gr_maxwell_1d_coordinates *C,
  const gr_maxwell_1d_parameters *P, const gr_maxwell_1d_p2_modal_dg_gr_maxwell_state *dg_state,
  gr_maxwell_1d_p2_modal_dg_gr_maxwell_reconstruction *right_reconstruction)
{
  double x = C->x;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;

  right_reconstruction->dg_reconstruction_Dx = ((Dx_0 + Dx_1) + Dx_2);
  right_reconstruction->dg_reconstruction_Dy = ((Dy_0 + Dy_1) + Dy_2);
  right_reconstruction->dg_reconstruction_Dz = ((Dz_0 + Dz_1) + Dz_2);
  right_reconstruction->dg_reconstruction_Bx = ((Bx_0 + Bx_1) + Bx_2);
  right_reconstruction->dg_reconstruction_By = ((By_0 + By_1) + By_2);
  right_reconstruction->dg_reconstruction_Bz = ((Bz_0 + Bz_1) + Bz_2);
  right_reconstruction->dg_reconstruction_alpha = ((alpha_0 + alpha_1) + alpha_2);
  right_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 + beta_x_1) + beta_x_2);
  right_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 + beta_y_1) + beta_y_2);
  right_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 + beta_z_1) + beta_z_2);
}

static inline gr_maxwell_1d_p2_modal_dg_gr_maxwell_reconstruction_1D
create_left_reconstruction()
{
  gr_maxwell_1d_p2_modal_dg_gr_maxwell_reconstruction_1D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = gr_maxwell_1d_p2_modal_dg_gr_maxwell_x_left_reconstruction;

  return left_reconstruction;
}

static inline gr_maxwell_1d_p2_modal_dg_gr_maxwell_reconstruction_1D
create_right_reconstruction()
{
  gr_maxwell_1d_p2_modal_dg_gr_maxwell_reconstruction_1D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = gr_maxwell_1d_p2_modal_dg_gr_maxwell_x_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_Dx_0;
  double dg_volume_integral_Dx_1;
  double dg_volume_integral_Dx_2;
  double dg_volume_integral_Dy_0;
  double dg_volume_integral_Dy_1;
  double dg_volume_integral_Dy_2;
  double dg_volume_integral_Dz_0;
  double dg_volume_integral_Dz_1;
  double dg_volume_integral_Dz_2;
  double dg_volume_integral_Bx_0;
  double dg_volume_integral_Bx_1;
  double dg_volume_integral_Bx_2;
  double dg_volume_integral_By_0;
  double dg_volume_integral_By_1;
  double dg_volume_integral_By_2;
  double dg_volume_integral_Bz_0;
  double dg_volume_integral_Bz_1;
  double dg_volume_integral_Bz_2;
  double dg_volume_integral_alpha_0;
  double dg_volume_integral_alpha_1;
  double dg_volume_integral_alpha_2;
  double dg_volume_integral_beta_x_0;
  double dg_volume_integral_beta_x_1;
  double dg_volume_integral_beta_x_2;
  double dg_volume_integral_beta_y_0;
  double dg_volume_integral_beta_y_1;
  double dg_volume_integral_beta_y_2;
  double dg_volume_integral_beta_z_0;
  double dg_volume_integral_beta_z_1;
  double dg_volume_integral_beta_z_2;
} gr_maxwell_1d_p2_modal_dg_gr_maxwell_volume_integral;

typedef struct {
  void (*x_volume_integral)(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
    const gr_maxwell_1d_p2_modal_dg_gr_maxwell_state *dg_state, gr_maxwell_1d_p2_modal_dg_gr_maxwell_volume_integral *volume_integral);
} gr_maxwell_1d_p2_modal_dg_gr_maxwell_volume_integrals_1D;

static inline void
gr_maxwell_1d_p2_modal_dg_gr_maxwell_x_volume_integral(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_parameters *P,
  const gr_maxwell_1d_p2_modal_dg_gr_maxwell_state *dg_state, gr_maxwell_1d_p2_modal_dg_gr_maxwell_volume_integral *volume_integral)
{
  double x = C->x;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double expr1 = (5.0 / 9.0);
  double expr2 = (c * c);
  double expr3 = sqrt((3.0 / 5.0));
  double expr4 = (expr3 * alpha_1);
  double expr5 = (0.4 * alpha_2);
  double expr6 = ((alpha_0 - expr4) + expr5);
  double expr7 = (expr3 * Bz_1);
  double expr8 = (0.4 * Bz_2);
  double expr9 = ((Bz_0 - expr7) + expr8);
  double expr10 = (expr3 * beta_x_1);
  double expr11 = (0.4 * beta_x_2);
  double expr12 = ((beta_x_0 - expr10) + expr11);
  double expr13 = (expr3 * Dy_1);
  double expr14 = (0.4 * Dy_2);
  double expr15 = ((Dy_0 - expr13) + expr14);
  double expr16 = (expr3 * beta_y_1);
  double expr17 = (0.4 * beta_y_2);
  double expr18 = ((beta_y_0 - expr16) + expr17);
  double expr19 = (expr3 * Dx_1);
  double expr20 = (0.4 * Dx_2);
  double expr21 = ((Dx_0 - expr19) + expr20);
  double expr22 = (expr2 * ((expr6 * expr9) - ((expr12 * expr15) - (expr18 * expr21))));
  double expr23 = (8.0 / 9.0);
  double expr24 = (alpha_0 - (0.5 * alpha_2));
  double expr25 = (Bz_0 - (0.5 * Bz_2));
  double expr26 = (beta_x_0 - (0.5 * beta_x_2));
  double expr27 = (Dy_0 - (0.5 * Dy_2));
  double expr28 = (beta_y_0 - (0.5 * beta_y_2));
  double expr29 = (Dx_0 - (0.5 * Dx_2));
  double expr30 = ((alpha_0 + expr4) + expr5);
  double expr31 = ((Bz_0 + expr7) + expr8);
  double expr32 = ((beta_x_0 + expr10) + expr11);
  double expr33 = ((Dy_0 + expr13) + expr14);
  double expr34 = ((beta_y_0 + expr16) + expr17);
  double expr35 = ((Dx_0 + expr19) + expr20);
  double expr36 = (expr2 * ((expr30 * expr31) - ((expr32 * expr33) - (expr34 * expr35))));
  double expr37 = (expr3 * By_1);
  double expr38 = (0.4 * By_2);
  double expr39 = ((By_0 - expr37) + expr38);
  double expr40 = (expr3 * Dz_1);
  double expr41 = (0.4 * Dz_2);
  double expr42 = ((Dz_0 - expr40) + expr41);
  double expr43 = (expr3 * beta_z_1);
  double expr44 = (0.4 * beta_z_2);
  double expr45 = ((beta_z_0 - expr43) + expr44);
  double expr46 = -((expr2 * ((expr6 * expr39) + ((expr12 * expr42) - (expr45 * expr21)))));
  double expr47 = (By_0 - (0.5 * By_2));
  double expr48 = (Dz_0 - (0.5 * Dz_2));
  double expr49 = (beta_z_0 - (0.5 * beta_z_2));
  double expr50 = ((By_0 + expr37) + expr38);
  double expr51 = ((Dz_0 + expr40) + expr41);
  double expr52 = ((beta_z_0 + expr43) + expr44);
  double expr53 = -((expr2 * ((expr30 * expr50) + ((expr32 * expr51) - (expr52 * expr35)))));
  double expr54 = (expr3 * Bx_1);
  double expr55 = (0.4 * Bx_2);
  double expr56 = ((Bx_0 - expr54) + expr55);
  double expr57 = -(((expr6 * expr42) + ((expr12 * expr39) - (expr18 * expr56))));
  double expr58 = (Bx_0 - (0.5 * Bx_2));
  double expr59 = ((Bx_0 + expr54) + expr55);
  double expr60 = -(((expr30 * expr51) + ((expr32 * expr50) - (expr34 * expr59))));
  double expr61 = ((expr6 * expr15) - ((expr12 * expr9) - (expr45 * expr56)));
  double expr62 = ((expr30 * expr33) - ((expr32 * expr31) - (expr52 * expr59)));
  double expr63 = ((5.0 / 3.0) * expr3);

  volume_integral->dg_volume_integral_Dx_0 = 0.0;
  volume_integral->dg_volume_integral_Dx_1 = 0.0;
  volume_integral->dg_volume_integral_Dx_2 = 0.0;

  volume_integral->dg_volume_integral_Dy_0 = 0.0;
  volume_integral->dg_volume_integral_Dy_1 = (((expr1 * expr22) + (expr23 * (expr2 * ((expr24 * expr25) - ((expr26 *
    expr27) - (expr28 * expr29)))))) + (expr1 * expr36));
  volume_integral->dg_volume_integral_Dy_2 = (expr63 * (expr36 - expr22));

  volume_integral->dg_volume_integral_Dz_0 = 0.0;
  volume_integral->dg_volume_integral_Dz_1 = (((expr1 * expr46) + (expr23 * -((expr2 * ((expr24 * expr47) + ((expr26 *
    expr48) - (expr49 * expr29))))))) + (expr1 * expr53));
  volume_integral->dg_volume_integral_Dz_2 = (expr63 * (expr53 - expr46));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = (((expr1 * expr57) + (expr23 * -(((expr24 * expr48) + ((expr26 * expr47) -
    (expr28 * expr58)))))) + (expr1 * expr60));
  volume_integral->dg_volume_integral_By_2 = (expr63 * (expr60 - expr57));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = (((expr1 * expr61) + (expr23 * ((expr24 * expr27) - ((expr26 * expr25) -
    (expr49 * expr58))))) + (expr1 * expr62));
  volume_integral->dg_volume_integral_Bz_2 = (expr63 * (expr62 - expr61));

  volume_integral->dg_volume_integral_alpha_0 = 0.0;
  volume_integral->dg_volume_integral_alpha_1 = 0.0;
  volume_integral->dg_volume_integral_alpha_2 = 0.0;

  volume_integral->dg_volume_integral_beta_x_0 = 0.0;
  volume_integral->dg_volume_integral_beta_x_1 = 0.0;
  volume_integral->dg_volume_integral_beta_x_2 = 0.0;

  volume_integral->dg_volume_integral_beta_y_0 = 0.0;
  volume_integral->dg_volume_integral_beta_y_1 = 0.0;
  volume_integral->dg_volume_integral_beta_y_2 = 0.0;

  volume_integral->dg_volume_integral_beta_z_0 = 0.0;
  volume_integral->dg_volume_integral_beta_z_1 = 0.0;
  volume_integral->dg_volume_integral_beta_z_2 = 0.0;
}

static inline gr_maxwell_1d_p2_modal_dg_gr_maxwell_volume_integrals_1D
create_volume_integrals()
{
  gr_maxwell_1d_p2_modal_dg_gr_maxwell_volume_integrals_1D volume_integrals;

  volume_integrals.x_volume_integral = gr_maxwell_1d_p2_modal_dg_gr_maxwell_x_volume_integral;

  return volume_integrals;
}

static inline void
gr_maxwell_1d_p2_modal_dg_gr_maxwell_evaluate_reference(const double xi, const gr_maxwell_1d_p2_modal_dg_gr_maxwell_state *dg_state,
    gr_maxwell_1d_state *U_eval)
{
  gr_maxwell_1d_p2_modal_dg_gr_maxwell_basis x_basis;
  gr_maxwell_1d_p2_modal_dg_gr_maxwell_x_basis(xi, &x_basis);

  U_eval->Dx = 
    (dg_state->dg_state_Dx_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Dx_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Dx_2 * x_basis.dg_basis_2);

  U_eval->Dy = 
    (dg_state->dg_state_Dy_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Dy_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Dy_2 * x_basis.dg_basis_2);

  U_eval->Dz = 
    (dg_state->dg_state_Dz_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Dz_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Dz_2 * x_basis.dg_basis_2);

  U_eval->Bx = 
    (dg_state->dg_state_Bx_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_2 * x_basis.dg_basis_2);

  U_eval->By = 
    (dg_state->dg_state_By_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_By_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_By_2 * x_basis.dg_basis_2);

  U_eval->Bz = 
    (dg_state->dg_state_Bz_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_2 * x_basis.dg_basis_2);

  U_eval->alpha = 
    (dg_state->dg_state_alpha_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_alpha_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_alpha_2 * x_basis.dg_basis_2);

  U_eval->beta_x = 
    (dg_state->dg_state_beta_x_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_x_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_x_2 * x_basis.dg_basis_2);

  U_eval->beta_y = 
    (dg_state->dg_state_beta_y_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_y_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_y_2 * x_basis.dg_basis_2);

  U_eval->beta_z = 
    (dg_state->dg_state_beta_z_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_z_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_z_2 * x_basis.dg_basis_2);
}

static inline void
gr_maxwell_1d_p2_modal_dg_gr_maxwell_evaluate(const gr_maxwell_1d_coordinates *C_L, const gr_maxwell_1d_coordinates *C,
  const gr_maxwell_1d_coordinates *C_R, const gr_maxwell_1d_p2_modal_dg_gr_maxwell_state *dg_state,
  gr_maxwell_1d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);

  gr_maxwell_1d_p2_modal_dg_gr_maxwell_evaluate_reference(xi, dg_state, U_eval);
}

typedef struct {
  double stage_Dx;
  double stage_Dy;
  double stage_Dz;
  double stage_Bx;
  double stage_By;
  double stage_Bz;
  double stage_alpha;
  double stage_beta_x;
  double stage_beta_y;
  double stage_beta_z;
} gr_maxwell_1d_ssp_rk3_stage;

typedef struct {
  gr_maxwell_1d_ssp_rk3_stage stage1;
  gr_maxwell_1d_ssp_rk3_stage stage2;
  gr_maxwell_1d_ssp_rk3_stage stage3;
} gr_maxwell_1d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const gr_maxwell_1d_coordinates *C0, const gr_maxwell_1d_coordinates *C1,
    const gr_maxwell_1d_coordinates *C2, const gr_maxwell_1d_state *U0, const gr_maxwell_1d_state *U1,
    const gr_maxwell_1d_state *U2, const gr_maxwell_1d_state *U0_RHS, const gr_maxwell_1d_state *U1_RHS,
    const gr_maxwell_1d_state *U2_RHS, const gr_maxwell_1d_parameters *P, const double dt,
    gr_maxwell_1d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const gr_maxwell_1d_coordinates *C0, const gr_maxwell_1d_coordinates *C1,
    const gr_maxwell_1d_coordinates *C2, const gr_maxwell_1d_state *U0, const gr_maxwell_1d_state *U1,
    const gr_maxwell_1d_state *U2, const gr_maxwell_1d_state *U0_RHS, const gr_maxwell_1d_state *U1_RHS,
    const gr_maxwell_1d_state *U2_RHS, const gr_maxwell_1d_parameters *P, const double dt,
    gr_maxwell_1d_ssp_rk3_stage_family *stage_family);
} gr_maxwell_1d_ssp_rk3_stages_1D;

static inline void
gr_maxwell_1d_ssp_rk3_x_stage_family(const gr_maxwell_1d_coordinates *C0, const gr_maxwell_1d_coordinates *C1,
  const gr_maxwell_1d_coordinates *C2, const gr_maxwell_1d_state *U0, const gr_maxwell_1d_state *U1,
  const gr_maxwell_1d_state *U2, const gr_maxwell_1d_state *U0_RHS, const gr_maxwell_1d_state *U1_RHS,
  const gr_maxwell_1d_state *U2_RHS, const gr_maxwell_1d_parameters *P, const double dt,
  gr_maxwell_1d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double Dx0 = U0->Dx;
  double Dx1 = U1->Dx;
  double Dx2 = U2->Dx;
  double Dy0 = U0->Dy;
  double Dy1 = U1->Dy;
  double Dy2 = U2->Dy;
  double Dz0 = U0->Dz;
  double Dz1 = U1->Dz;
  double Dz2 = U2->Dz;
  double Bx0 = U0->Bx;
  double Bx1 = U1->Bx;
  double Bx2 = U2->Bx;
  double By0 = U0->By;
  double By1 = U1->By;
  double By2 = U2->By;
  double Bz0 = U0->Bz;
  double Bz1 = U1->Bz;
  double Bz2 = U2->Bz;
  double alpha0 = U0->alpha;
  double alpha1 = U1->alpha;
  double alpha2 = U2->alpha;
  double beta_x0 = U0->beta_x;
  double beta_x1 = U1->beta_x;
  double beta_x2 = U2->beta_x;
  double beta_y0 = U0->beta_y;
  double beta_y1 = U1->beta_y;
  double beta_y2 = U2->beta_y;
  double beta_z0 = U0->beta_z;
  double beta_z1 = U1->beta_z;
  double beta_z2 = U2->beta_z;
  double Dx0_rhs = U0_RHS->Dx;
  double Dx1_rhs = U1_RHS->Dx;
  double Dx2_rhs = U2_RHS->Dx;
  double Dy0_rhs = U0_RHS->Dy;
  double Dy1_rhs = U1_RHS->Dy;
  double Dy2_rhs = U2_RHS->Dy;
  double Dz0_rhs = U0_RHS->Dz;
  double Dz1_rhs = U1_RHS->Dz;
  double Dz2_rhs = U2_RHS->Dz;
  double Bx0_rhs = U0_RHS->Bx;
  double Bx1_rhs = U1_RHS->Bx;
  double Bx2_rhs = U2_RHS->Bx;
  double By0_rhs = U0_RHS->By;
  double By1_rhs = U1_RHS->By;
  double By2_rhs = U2_RHS->By;
  double Bz0_rhs = U0_RHS->Bz;
  double Bz1_rhs = U1_RHS->Bz;
  double Bz2_rhs = U2_RHS->Bz;
  double alpha0_rhs = U0_RHS->alpha;
  double alpha1_rhs = U1_RHS->alpha;
  double alpha2_rhs = U2_RHS->alpha;
  double beta_x0_rhs = U0_RHS->beta_x;
  double beta_x1_rhs = U1_RHS->beta_x;
  double beta_x2_rhs = U2_RHS->beta_x;
  double beta_y0_rhs = U0_RHS->beta_y;
  double beta_y1_rhs = U1_RHS->beta_y;
  double beta_y2_rhs = U2_RHS->beta_y;
  double beta_z0_rhs = U0_RHS->beta_z;
  double beta_z1_rhs = U1_RHS->beta_z;
  double beta_z2_rhs = U2_RHS->beta_z;
  double c = P->c;

  stage_family->stage1.stage_Dx = (Dx0 + (dt * Dx0_rhs));
  stage_family->stage1.stage_Dy = (Dy0 + (dt * Dy0_rhs));
  stage_family->stage1.stage_Dz = (Dz0 + (dt * Dz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_alpha = (alpha0 + (dt * alpha0_rhs));
  stage_family->stage1.stage_beta_x = (beta_x0 + (dt * beta_x0_rhs));
  stage_family->stage1.stage_beta_y = (beta_y0 + (dt * beta_y0_rhs));
  stage_family->stage1.stage_beta_z = (beta_z0 + (dt * beta_z0_rhs));

  stage_family->stage2.stage_Dx = ((0.75 * Dx0) + (0.25 * (Dx1 + (dt * Dx1_rhs))));
  stage_family->stage2.stage_Dy = ((0.75 * Dy0) + (0.25 * (Dy1 + (dt * Dy1_rhs))));
  stage_family->stage2.stage_Dz = ((0.75 * Dz0) + (0.25 * (Dz1 + (dt * Dz1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_alpha = ((0.75 * alpha0) + (0.25 * (alpha1 + (dt * alpha1_rhs))));
  stage_family->stage2.stage_beta_x = ((0.75 * beta_x0) + (0.25 * (beta_x1 + (dt * beta_x1_rhs))));
  stage_family->stage2.stage_beta_y = ((0.75 * beta_y0) + (0.25 * (beta_y1 + (dt * beta_y1_rhs))));
  stage_family->stage2.stage_beta_z = ((0.75 * beta_z0) + (0.25 * (beta_z1 + (dt * beta_z1_rhs))));

  stage_family->stage3.stage_Dx = (((1.0 / 3.0) * Dx0) + ((2.0 / 3.0) * (Dx2 + (dt * Dx2_rhs))));
  stage_family->stage3.stage_Dy = (((1.0 / 3.0) * Dy0) + ((2.0 / 3.0) * (Dy2 + (dt * Dy2_rhs))));
  stage_family->stage3.stage_Dz = (((1.0 / 3.0) * Dz0) + ((2.0 / 3.0) * (Dz2 + (dt * Dz2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_alpha = (((1.0 / 3.0) * alpha0) + ((2.0 / 3.0) * (alpha2 + (dt * alpha2_rhs))));
  stage_family->stage3.stage_beta_x = (((1.0 / 3.0) * beta_x0) + ((2.0 / 3.0) * (beta_x2 + (dt * beta_x2_rhs))));
  stage_family->stage3.stage_beta_y = (((1.0 / 3.0) * beta_y0) + ((2.0 / 3.0) * (beta_y2 + (dt * beta_y2_rhs))));
  stage_family->stage3.stage_beta_z = (((1.0 / 3.0) * beta_z0) + ((2.0 / 3.0) * (beta_z2 + (dt * beta_z2_rhs))));
}

static inline void
gr_maxwell_1d_ssp_rk3_source_stage_family(const gr_maxwell_1d_coordinates *C0, const gr_maxwell_1d_coordinates *C1,
  const gr_maxwell_1d_coordinates *C2, const gr_maxwell_1d_state *U0, const gr_maxwell_1d_state *U1,
  const gr_maxwell_1d_state *U2, const gr_maxwell_1d_state *U0_RHS, const gr_maxwell_1d_state *U1_RHS,
  const gr_maxwell_1d_state *U2_RHS, const gr_maxwell_1d_parameters *P, const double dt,
  gr_maxwell_1d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double Dx0 = U0->Dx;
  double Dx1 = U1->Dx;
  double Dx2 = U2->Dx;
  double Dy0 = U0->Dy;
  double Dy1 = U1->Dy;
  double Dy2 = U2->Dy;
  double Dz0 = U0->Dz;
  double Dz1 = U1->Dz;
  double Dz2 = U2->Dz;
  double Bx0 = U0->Bx;
  double Bx1 = U1->Bx;
  double Bx2 = U2->Bx;
  double By0 = U0->By;
  double By1 = U1->By;
  double By2 = U2->By;
  double Bz0 = U0->Bz;
  double Bz1 = U1->Bz;
  double Bz2 = U2->Bz;
  double alpha0 = U0->alpha;
  double alpha1 = U1->alpha;
  double alpha2 = U2->alpha;
  double beta_x0 = U0->beta_x;
  double beta_x1 = U1->beta_x;
  double beta_x2 = U2->beta_x;
  double beta_y0 = U0->beta_y;
  double beta_y1 = U1->beta_y;
  double beta_y2 = U2->beta_y;
  double beta_z0 = U0->beta_z;
  double beta_z1 = U1->beta_z;
  double beta_z2 = U2->beta_z;
  double Dx0_rhs = U0_RHS->Dx;
  double Dx1_rhs = U1_RHS->Dx;
  double Dx2_rhs = U2_RHS->Dx;
  double Dy0_rhs = U0_RHS->Dy;
  double Dy1_rhs = U1_RHS->Dy;
  double Dy2_rhs = U2_RHS->Dy;
  double Dz0_rhs = U0_RHS->Dz;
  double Dz1_rhs = U1_RHS->Dz;
  double Dz2_rhs = U2_RHS->Dz;
  double Bx0_rhs = U0_RHS->Bx;
  double Bx1_rhs = U1_RHS->Bx;
  double Bx2_rhs = U2_RHS->Bx;
  double By0_rhs = U0_RHS->By;
  double By1_rhs = U1_RHS->By;
  double By2_rhs = U2_RHS->By;
  double Bz0_rhs = U0_RHS->Bz;
  double Bz1_rhs = U1_RHS->Bz;
  double Bz2_rhs = U2_RHS->Bz;
  double alpha0_rhs = U0_RHS->alpha;
  double alpha1_rhs = U1_RHS->alpha;
  double alpha2_rhs = U2_RHS->alpha;
  double beta_x0_rhs = U0_RHS->beta_x;
  double beta_x1_rhs = U1_RHS->beta_x;
  double beta_x2_rhs = U2_RHS->beta_x;
  double beta_y0_rhs = U0_RHS->beta_y;
  double beta_y1_rhs = U1_RHS->beta_y;
  double beta_y2_rhs = U2_RHS->beta_y;
  double beta_z0_rhs = U0_RHS->beta_z;
  double beta_z1_rhs = U1_RHS->beta_z;
  double beta_z2_rhs = U2_RHS->beta_z;
  double c = P->c;

  stage_family->stage1.stage_Dx = (Dx0 + (dt * Dx0_rhs));
  stage_family->stage1.stage_Dy = (Dy0 + (dt * Dy0_rhs));
  stage_family->stage1.stage_Dz = (Dz0 + (dt * Dz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_alpha = (alpha0 + (dt * alpha0_rhs));
  stage_family->stage1.stage_beta_x = (beta_x0 + (dt * beta_x0_rhs));
  stage_family->stage1.stage_beta_y = (beta_y0 + (dt * beta_y0_rhs));
  stage_family->stage1.stage_beta_z = (beta_z0 + (dt * beta_z0_rhs));

  stage_family->stage2.stage_Dx = ((0.75 * Dx0) + (0.25 * (Dx1 + (dt * Dx1_rhs))));
  stage_family->stage2.stage_Dy = ((0.75 * Dy0) + (0.25 * (Dy1 + (dt * Dy1_rhs))));
  stage_family->stage2.stage_Dz = ((0.75 * Dz0) + (0.25 * (Dz1 + (dt * Dz1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_alpha = ((0.75 * alpha0) + (0.25 * (alpha1 + (dt * alpha1_rhs))));
  stage_family->stage2.stage_beta_x = ((0.75 * beta_x0) + (0.25 * (beta_x1 + (dt * beta_x1_rhs))));
  stage_family->stage2.stage_beta_y = ((0.75 * beta_y0) + (0.25 * (beta_y1 + (dt * beta_y1_rhs))));
  stage_family->stage2.stage_beta_z = ((0.75 * beta_z0) + (0.25 * (beta_z1 + (dt * beta_z1_rhs))));

  stage_family->stage3.stage_Dx = (((1.0 / 3.0) * Dx0) + ((2.0 / 3.0) * (Dx2 + (dt * Dx2_rhs))));
  stage_family->stage3.stage_Dy = (((1.0 / 3.0) * Dy0) + ((2.0 / 3.0) * (Dy2 + (dt * Dy2_rhs))));
  stage_family->stage3.stage_Dz = (((1.0 / 3.0) * Dz0) + ((2.0 / 3.0) * (Dz2 + (dt * Dz2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_alpha = (((1.0 / 3.0) * alpha0) + ((2.0 / 3.0) * (alpha2 + (dt * alpha2_rhs))));
  stage_family->stage3.stage_beta_x = (((1.0 / 3.0) * beta_x0) + ((2.0 / 3.0) * (beta_x2 + (dt * beta_x2_rhs))));
  stage_family->stage3.stage_beta_y = (((1.0 / 3.0) * beta_y0) + ((2.0 / 3.0) * (beta_y2 + (dt * beta_y2_rhs))));
  stage_family->stage3.stage_beta_z = (((1.0 / 3.0) * beta_z0) + ((2.0 / 3.0) * (beta_z2 + (dt * beta_z2_rhs))));
}

static inline gr_maxwell_1d_ssp_rk3_stages_1D
create_stages()
{
  gr_maxwell_1d_ssp_rk3_stages_1D stages;

  stages.x_stage_family = gr_maxwell_1d_ssp_rk3_x_stage_family;
  stages.source_stage_family = gr_maxwell_1d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
gr_maxwell_1d_ssp_rk3_x_stages_consistent(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_state *U,
  const gr_maxwell_1d_state *U_RHS, const gr_maxwell_1d_parameters *P)
{
  gr_maxwell_1d_ssp_rk3_stage_family stage_family;
  gr_maxwell_1d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double Dx_stage1 = stage_family.stage1.stage_Dx;
  double Dx_stage2 = stage_family.stage2.stage_Dx;
  double Dx_stage3 = stage_family.stage3.stage_Dx;
  double Dy_stage1 = stage_family.stage1.stage_Dy;
  double Dy_stage2 = stage_family.stage2.stage_Dy;
  double Dy_stage3 = stage_family.stage3.stage_Dy;
  double Dz_stage1 = stage_family.stage1.stage_Dz;
  double Dz_stage2 = stage_family.stage2.stage_Dz;
  double Dz_stage3 = stage_family.stage3.stage_Dz;
  double Bx_stage1 = stage_family.stage1.stage_Bx;
  double Bx_stage2 = stage_family.stage2.stage_Bx;
  double Bx_stage3 = stage_family.stage3.stage_Bx;
  double By_stage1 = stage_family.stage1.stage_By;
  double By_stage2 = stage_family.stage2.stage_By;
  double By_stage3 = stage_family.stage3.stage_By;
  double Bz_stage1 = stage_family.stage1.stage_Bz;
  double Bz_stage2 = stage_family.stage2.stage_Bz;
  double Bz_stage3 = stage_family.stage3.stage_Bz;
  double alpha_stage1 = stage_family.stage1.stage_alpha;
  double alpha_stage2 = stage_family.stage2.stage_alpha;
  double alpha_stage3 = stage_family.stage3.stage_alpha;
  double beta_x_stage1 = stage_family.stage1.stage_beta_x;
  double beta_x_stage2 = stage_family.stage2.stage_beta_x;
  double beta_x_stage3 = stage_family.stage3.stage_beta_x;
  double beta_y_stage1 = stage_family.stage1.stage_beta_y;
  double beta_y_stage2 = stage_family.stage2.stage_beta_y;
  double beta_y_stage3 = stage_family.stage3.stage_beta_y;
  double beta_z_stage1 = stage_family.stage1.stage_beta_z;
  double beta_z_stage2 = stage_family.stage2.stage_beta_z;
  double beta_z_stage3 = stage_family.stage3.stage_beta_z;

  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;

  return ((fabs(Dx_stage1 - Dx) < 1.0e-8) && (fabs(Dx_stage2 - Dx) < 1.0e-8) && (fabs(Dx_stage3 - Dx) < 1.0e-8) &&
    (fabs(Dy_stage1 - Dy) < 1.0e-8) && (fabs(Dy_stage2 - Dy) < 1.0e-8) && (fabs(Dy_stage3 - Dy) < 1.0e-8) &&
    (fabs(Dz_stage1 - Dz) < 1.0e-8) && (fabs(Dz_stage2 - Dz) < 1.0e-8) && (fabs(Dz_stage3 - Dz) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(alpha_stage1 - alpha) < 1.0e-8) && (fabs(alpha_stage2 - alpha) < 1.0e-8) && (fabs(alpha_stage3 - alpha) < 1.0e-8) &&
    (fabs(beta_x_stage1 - beta_x) < 1.0e-8) && (fabs(beta_x_stage2 - beta_x) < 1.0e-8) && (fabs(beta_x_stage3 - beta_x) < 1.0e-8) &&
    (fabs(beta_y_stage1 - beta_y) < 1.0e-8) && (fabs(beta_y_stage2 - beta_y) < 1.0e-8) && (fabs(beta_y_stage3 - beta_y) < 1.0e-8) &&
    (fabs(beta_z_stage1 - beta_z) < 1.0e-8) && (fabs(beta_z_stage2 - beta_z) < 1.0e-8) && (fabs(beta_z_stage3 - beta_z) < 1.0e-8));
}

static inline bool
gr_maxwell_1d_ssp_rk3_source_stages_consistent(const gr_maxwell_1d_coordinates *C, const gr_maxwell_1d_state *U,
  const gr_maxwell_1d_state *U_RHS, const gr_maxwell_1d_parameters *P)
{
  gr_maxwell_1d_ssp_rk3_stage_family stage_family;
  gr_maxwell_1d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double Dx_stage1 = stage_family.stage1.stage_Dx;
  double Dx_stage2 = stage_family.stage2.stage_Dx;
  double Dx_stage3 = stage_family.stage3.stage_Dx;
  double Dy_stage1 = stage_family.stage1.stage_Dy;
  double Dy_stage2 = stage_family.stage2.stage_Dy;
  double Dy_stage3 = stage_family.stage3.stage_Dy;
  double Dz_stage1 = stage_family.stage1.stage_Dz;
  double Dz_stage2 = stage_family.stage2.stage_Dz;
  double Dz_stage3 = stage_family.stage3.stage_Dz;
  double Bx_stage1 = stage_family.stage1.stage_Bx;
  double Bx_stage2 = stage_family.stage2.stage_Bx;
  double Bx_stage3 = stage_family.stage3.stage_Bx;
  double By_stage1 = stage_family.stage1.stage_By;
  double By_stage2 = stage_family.stage2.stage_By;
  double By_stage3 = stage_family.stage3.stage_By;
  double Bz_stage1 = stage_family.stage1.stage_Bz;
  double Bz_stage2 = stage_family.stage2.stage_Bz;
  double Bz_stage3 = stage_family.stage3.stage_Bz;
  double alpha_stage1 = stage_family.stage1.stage_alpha;
  double alpha_stage2 = stage_family.stage2.stage_alpha;
  double alpha_stage3 = stage_family.stage3.stage_alpha;
  double beta_x_stage1 = stage_family.stage1.stage_beta_x;
  double beta_x_stage2 = stage_family.stage2.stage_beta_x;
  double beta_x_stage3 = stage_family.stage3.stage_beta_x;
  double beta_y_stage1 = stage_family.stage1.stage_beta_y;
  double beta_y_stage2 = stage_family.stage2.stage_beta_y;
  double beta_y_stage3 = stage_family.stage3.stage_beta_y;
  double beta_z_stage1 = stage_family.stage1.stage_beta_z;
  double beta_z_stage2 = stage_family.stage2.stage_beta_z;
  double beta_z_stage3 = stage_family.stage3.stage_beta_z;

  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;

  return ((fabs(Dx_stage1 - Dx) < 1.0e-8) && (fabs(Dx_stage2 - Dx) < 1.0e-8) && (fabs(Dx_stage3 - Dx) < 1.0e-8) &&
    (fabs(Dy_stage1 - Dy) < 1.0e-8) && (fabs(Dy_stage2 - Dy) < 1.0e-8) && (fabs(Dy_stage3 - Dy) < 1.0e-8) &&
    (fabs(Dz_stage1 - Dz) < 1.0e-8) && (fabs(Dz_stage2 - Dz) < 1.0e-8) && (fabs(Dz_stage3 - Dz) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(alpha_stage1 - alpha) < 1.0e-8) && (fabs(alpha_stage2 - alpha) < 1.0e-8) && (fabs(alpha_stage3 - alpha) < 1.0e-8) &&
    (fabs(beta_x_stage1 - beta_x) < 1.0e-8) && (fabs(beta_x_stage2 - beta_x) < 1.0e-8) && (fabs(beta_x_stage3 - beta_x) < 1.0e-8) &&
    (fabs(beta_y_stage1 - beta_y) < 1.0e-8) && (fabs(beta_y_stage2 - beta_y) < 1.0e-8) && (fabs(beta_y_stage3 - beta_y) < 1.0e-8) &&
    (fabs(beta_z_stage1 - beta_z) < 1.0e-8) && (fabs(beta_z_stage2 - beta_z) < 1.0e-8) && (fabs(beta_z_stage3 - beta_z) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    