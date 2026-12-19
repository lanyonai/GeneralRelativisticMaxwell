
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
} gr_maxwell_2d_coordinates;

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
} gr_maxwell_2d_state;

static inline bool
gr_maxwell_2d_state_valid(const gr_maxwell_2d_state *U)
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
} gr_maxwell_2d_parameters;

static inline bool
gr_maxwell_2d_parameters_valid(const gr_maxwell_2d_parameters *P)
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
} gr_maxwell_2d_flux;

typedef struct {
  void (*x_flux)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_state *U, gr_maxwell_2d_flux *flux);
  void (*y_flux)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_state *U, gr_maxwell_2d_flux *flux);
} gr_maxwell_2d_fluxes_2D;

static inline void
gr_maxwell_2d_x_flux(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_state *U, gr_maxwell_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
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
  double expr2 = (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))));
  double expr3 = ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)));

  flux->flux_Dx = 0.0;
  flux->flux_Dy = expr2;
  flux->flux_Dz = -((expr1 * ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)))));
  flux->flux_Bx = 0.0;
  flux->flux_By = -(expr3);
  flux->flux_Bz = ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)));
  flux->flux_alpha = 0.0;
  flux->flux_beta_x = 0.0;
  flux->flux_beta_y = 0.0;
  flux->flux_beta_z = 0.0;
}

static inline void
gr_maxwell_2d_y_flux(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_state *U, gr_maxwell_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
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
  double expr2 = (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))));
  double expr3 = ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)));

  flux->flux_Dx = -(expr2);
  flux->flux_Dy = 0.0;
  flux->flux_Dz = (expr1 * ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy))));
  flux->flux_Bx = expr3;
  flux->flux_By = 0.0;
  flux->flux_Bz = -(((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))));
  flux->flux_alpha = 0.0;
  flux->flux_beta_x = 0.0;
  flux->flux_beta_y = 0.0;
  flux->flux_beta_z = 0.0;
}

static inline gr_maxwell_2d_fluxes_2D
create_fluxes()
{
  gr_maxwell_2d_fluxes_2D fluxes;

  fluxes.x_flux = gr_maxwell_2d_x_flux;
  fluxes.y_flux = gr_maxwell_2d_y_flux;
  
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
} gr_maxwell_2d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_state *U, gr_maxwell_2d_wavespeed *wavespeed);
  void (*y_wavespeed)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_state *U, gr_maxwell_2d_wavespeed *wavespeed);
} gr_maxwell_2d_wavespeed_estimate_2D;

static inline void
gr_maxwell_2d_x_wavespeed(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_state *U, gr_maxwell_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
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
  double expr2 = -(expr1);
  double expr3 = (expr2 - beta_x);
  double expr4 = (expr1 - beta_x);
  double expr5 = (expr2 - beta_y);
  double expr6 = (expr1 - beta_y);

  wavespeed->mu1 = expr3;
  wavespeed->mu2 = expr3;
  wavespeed->mu3 = expr4;
  wavespeed->mu4 = expr4;
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
  wavespeed->mu7 = 0.0;
  wavespeed->mu8 = 0.0;
  wavespeed->mu9 = 0.0;
  wavespeed->mu10 = 0.0;
}

static inline void
gr_maxwell_2d_y_wavespeed(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_state *U, gr_maxwell_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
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
  double expr2 = -(expr1);
  double expr3 = (expr2 - beta_x);
  double expr4 = (expr1 - beta_x);
  double expr5 = (expr2 - beta_y);
  double expr6 = (expr1 - beta_y);

  wavespeed->mu1 = expr5;
  wavespeed->mu2 = expr5;
  wavespeed->mu3 = expr6;
  wavespeed->mu4 = expr6;
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
  wavespeed->mu7 = 0.0;
  wavespeed->mu8 = 0.0;
  wavespeed->mu9 = 0.0;
  wavespeed->mu10 = 0.0;
}

static inline gr_maxwell_2d_wavespeed_estimate_2D
create_wavespeeds()
{
  gr_maxwell_2d_wavespeed_estimate_2D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = gr_maxwell_2d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = gr_maxwell_2d_y_wavespeed;
  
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
  double Dx_y;
  double Dy_y;
  double Dz_y;
  double Bx_y;
  double By_y;
  double Bz_y;
  double alpha_y;
  double beta_x_y;
  double beta_y_y;
  double beta_z_y;
} gr_maxwell_2d_gradient;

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
} gr_maxwell_2d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_state *U, gr_maxwell_2d_gradient *DU, gr_maxwell_2d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_state *U, gr_maxwell_2d_gradient *DU, gr_maxwell_2d_diffusive_flux *flux);
} gr_maxwell_2d_diffusive_fluxes_2D;

static inline void
gr_maxwell_2d_x_diffusive_flux(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_state *U, gr_maxwell_2d_gradient *DU, gr_maxwell_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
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
  double Dx_y = DU->Dx_y;
  double Dy_y = DU->Dy_y;
  double Dz_y = DU->Dz_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;
  double alpha_y = DU->alpha_y;
  double beta_x_y = DU->beta_x_y;
  double beta_y_y = DU->beta_y_y;
  double beta_z_y = DU->beta_z_y;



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

static inline void
gr_maxwell_2d_y_diffusive_flux(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_state *U, gr_maxwell_2d_gradient *DU, gr_maxwell_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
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
  double Dx_y = DU->Dx_y;
  double Dy_y = DU->Dy_y;
  double Dz_y = DU->Dz_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;
  double alpha_y = DU->alpha_y;
  double beta_x_y = DU->beta_x_y;
  double beta_y_y = DU->beta_y_y;
  double beta_z_y = DU->beta_z_y;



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

static inline gr_maxwell_2d_diffusive_fluxes_2D
create_diffusive_fluxes()
{
  gr_maxwell_2d_diffusive_fluxes_2D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = gr_maxwell_2d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = gr_maxwell_2d_y_diffusive_flux;
  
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
} gr_maxwell_2d_source;

static inline void
gr_maxwell_2d_source_term(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_state *U, gr_maxwell_2d_source *source)
{
  double x = C->x;
  double y = C->y;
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
} gr_maxwell_2d_source_speed;

static inline void
gr_maxwell_2d_source_speed_estimate(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_state *U, gr_maxwell_2d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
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
} gr_maxwell_2d_hll_wave;

typedef struct {
  gr_maxwell_2d_hll_wave wave1;
  gr_maxwell_2d_hll_wave wave2;
} gr_maxwell_2d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
    const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
    const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_wave_family *wave_family);
  void (*y_wave_family)(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
    const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
    const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_wave_family *wave_family);
} gr_maxwell_2d_hll_waves_2D;

static inline void
gr_maxwell_2d_hll_x_wave_family(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
  const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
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
  double expr4 = -(expr3);
  double expr5 = (alpha_R * c);
  double expr6 = -(expr5);
  double expr7 = fmin((expr4 - beta_x_L), (expr6 - beta_x_R));
  double expr8 = fmax((expr3 - beta_x_L), (expr5 - beta_x_R));
  double expr9 = (expr7 + expr8);
  double expr10 = (0.0 - 0.0);
  double expr11 = (expr8 - expr7);
  double expr12 = (((0.5 * (expr9 * expr1)) - expr10) / expr11);
  double expr13 = (Dy_R - Dy_L);
  double expr14 = (0.5 * expr13);
  double expr15 = (c * c);
  double expr16 = (expr15 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))));
  double expr17 = (expr15 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))));
  double expr18 = (((0.5 * (expr9 * expr13)) - (expr16 - expr17)) / expr11);
  double expr19 = (Dz_R - Dz_L);
  double expr20 = (0.5 * expr19);
  double expr21 = (((0.5 * (expr9 * expr19)) - (-((expr15 * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R *
    Dx_R))))) - -((expr15 * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))))))) / expr11);
  double expr22 = (Bx_R - Bx_L);
  double expr23 = (0.5 * expr22);
  double expr24 = (((0.5 * (expr9 * expr22)) - expr10) / expr11);
  double expr25 = (By_R - By_L);
  double expr26 = (0.5 * expr25);
  double expr27 = ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)));
  double expr28 = ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)));
  double expr29 = (((0.5 * (expr9 * expr25)) - (-(expr27) - -(expr28))) / expr11);
  double expr30 = (Bz_R - Bz_L);
  double expr31 = (0.5 * expr30);
  double expr32 = (((0.5 * (expr9 * expr30)) - (((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) - ((alpha_L
    * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))))) / expr11);
  double expr33 = (alpha_R - alpha_L);
  double expr34 = (0.5 * expr33);
  double expr35 = (((0.5 * (expr9 * expr33)) - expr10) / expr11);
  double expr36 = (beta_x_R - beta_x_L);
  double expr37 = (0.5 * expr36);
  double expr38 = (((0.5 * (expr9 * expr36)) - expr10) / expr11);
  double expr39 = (beta_y_R - beta_y_L);
  double expr40 = (0.5 * expr39);
  double expr41 = (((0.5 * (expr9 * expr39)) - expr10) / expr11);
  double expr42 = (beta_z_R - beta_z_L);
  double expr43 = (0.5 * expr42);
  double expr44 = (((0.5 * (expr9 * expr42)) - expr10) / expr11);
  double expr45 = fmin((expr4 - beta_y_L), (expr6 - beta_y_R));
  double expr46 = fmax((expr3 - beta_y_L), (expr5 - beta_y_R));
  double expr47 = (expr45 + expr46);
  double expr48 = (expr46 - expr45);
  double expr49 = (((0.5 * (expr47 * expr1)) - (-(expr16) - -(expr17))) / expr48);
  double expr50 = (((0.5 * (expr47 * expr13)) - expr10) / expr48);
  double expr51 = (((0.5 * (expr47 * expr19)) - ((expr15 * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R))))
    - (expr15 * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))))) / expr48);
  double expr52 = (((0.5 * (expr47 * expr22)) - (expr27 - expr28)) / expr48);
  double expr53 = (((0.5 * (expr47 * expr25)) - expr10) / expr48);
  double expr54 = (((0.5 * (expr47 * expr30)) - (-(((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R)))) -
    -(((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))))) / expr48);
  double expr55 = (((0.5 * (expr47 * expr33)) - expr10) / expr48);
  double expr56 = (((0.5 * (expr47 * expr36)) - expr10) / expr48);
  double expr57 = (((0.5 * (expr47 * expr39)) - expr10) / expr48);
  double expr58 = (((0.5 * (expr47 * expr42)) - expr10) / expr48);

  wave_family->wave1.wave_Dx = (expr2 + expr12);
  wave_family->wave1.wave_Dy = (expr14 + expr18);
  wave_family->wave1.wave_Dz = (expr20 + expr21);
  wave_family->wave1.wave_Bx = (expr23 + expr24);
  wave_family->wave1.wave_By = (expr26 + expr29);
  wave_family->wave1.wave_Bz = (expr31 + expr32);
  wave_family->wave1.wave_alpha = (expr34 + expr35);
  wave_family->wave1.wave_beta_x = (expr37 + expr38);
  wave_family->wave1.wave_beta_y = (expr40 + expr41);
  wave_family->wave1.wave_beta_z = (expr43 + expr44);

  wave_family->wave2.wave_Dx = (expr2 - expr12);
  wave_family->wave2.wave_Dy = (expr14 - expr18);
  wave_family->wave2.wave_Dz = (expr20 - expr21);
  wave_family->wave2.wave_Bx = (expr23 - expr24);
  wave_family->wave2.wave_By = (expr26 - expr29);
  wave_family->wave2.wave_Bz = (expr31 - expr32);
  wave_family->wave2.wave_alpha = (expr34 - expr35);
  wave_family->wave2.wave_beta_x = (expr37 - expr38);
  wave_family->wave2.wave_beta_y = (expr40 - expr41);
  wave_family->wave2.wave_beta_z = (expr43 - expr44);
}

static inline void
gr_maxwell_2d_hll_y_wave_family(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
  const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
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
  double expr4 = -(expr3);
  double expr5 = (alpha_R * c);
  double expr6 = -(expr5);
  double expr7 = fmin((expr4 - beta_x_L), (expr6 - beta_x_R));
  double expr8 = fmax((expr3 - beta_x_L), (expr5 - beta_x_R));
  double expr9 = (expr7 + expr8);
  double expr10 = (0.0 - 0.0);
  double expr11 = (expr8 - expr7);
  double expr12 = (((0.5 * (expr9 * expr1)) - expr10) / expr11);
  double expr13 = (Dy_R - Dy_L);
  double expr14 = (0.5 * expr13);
  double expr15 = (c * c);
  double expr16 = (expr15 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))));
  double expr17 = (expr15 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))));
  double expr18 = (((0.5 * (expr9 * expr13)) - (expr16 - expr17)) / expr11);
  double expr19 = (Dz_R - Dz_L);
  double expr20 = (0.5 * expr19);
  double expr21 = (((0.5 * (expr9 * expr19)) - (-((expr15 * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R *
    Dx_R))))) - -((expr15 * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))))))) / expr11);
  double expr22 = (Bx_R - Bx_L);
  double expr23 = (0.5 * expr22);
  double expr24 = (((0.5 * (expr9 * expr22)) - expr10) / expr11);
  double expr25 = (By_R - By_L);
  double expr26 = (0.5 * expr25);
  double expr27 = ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)));
  double expr28 = ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)));
  double expr29 = (((0.5 * (expr9 * expr25)) - (-(expr27) - -(expr28))) / expr11);
  double expr30 = (Bz_R - Bz_L);
  double expr31 = (0.5 * expr30);
  double expr32 = (((0.5 * (expr9 * expr30)) - (((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) - ((alpha_L
    * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))))) / expr11);
  double expr33 = (alpha_R - alpha_L);
  double expr34 = (0.5 * expr33);
  double expr35 = (((0.5 * (expr9 * expr33)) - expr10) / expr11);
  double expr36 = (beta_x_R - beta_x_L);
  double expr37 = (0.5 * expr36);
  double expr38 = (((0.5 * (expr9 * expr36)) - expr10) / expr11);
  double expr39 = (beta_y_R - beta_y_L);
  double expr40 = (0.5 * expr39);
  double expr41 = (((0.5 * (expr9 * expr39)) - expr10) / expr11);
  double expr42 = (beta_z_R - beta_z_L);
  double expr43 = (0.5 * expr42);
  double expr44 = (((0.5 * (expr9 * expr42)) - expr10) / expr11);
  double expr45 = fmin((expr4 - beta_y_L), (expr6 - beta_y_R));
  double expr46 = fmax((expr3 - beta_y_L), (expr5 - beta_y_R));
  double expr47 = (expr45 + expr46);
  double expr48 = (expr46 - expr45);
  double expr49 = (((0.5 * (expr47 * expr1)) - (-(expr16) - -(expr17))) / expr48);
  double expr50 = (((0.5 * (expr47 * expr13)) - expr10) / expr48);
  double expr51 = (((0.5 * (expr47 * expr19)) - ((expr15 * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R))))
    - (expr15 * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))))) / expr48);
  double expr52 = (((0.5 * (expr47 * expr22)) - (expr27 - expr28)) / expr48);
  double expr53 = (((0.5 * (expr47 * expr25)) - expr10) / expr48);
  double expr54 = (((0.5 * (expr47 * expr30)) - (-(((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R)))) -
    -(((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))))) / expr48);
  double expr55 = (((0.5 * (expr47 * expr33)) - expr10) / expr48);
  double expr56 = (((0.5 * (expr47 * expr36)) - expr10) / expr48);
  double expr57 = (((0.5 * (expr47 * expr39)) - expr10) / expr48);
  double expr58 = (((0.5 * (expr47 * expr42)) - expr10) / expr48);

  wave_family->wave1.wave_Dx = (expr2 + expr49);
  wave_family->wave1.wave_Dy = (expr14 + expr50);
  wave_family->wave1.wave_Dz = (expr20 + expr51);
  wave_family->wave1.wave_Bx = (expr23 + expr52);
  wave_family->wave1.wave_By = (expr26 + expr53);
  wave_family->wave1.wave_Bz = (expr31 + expr54);
  wave_family->wave1.wave_alpha = (expr34 + expr55);
  wave_family->wave1.wave_beta_x = (expr37 + expr56);
  wave_family->wave1.wave_beta_y = (expr40 + expr57);
  wave_family->wave1.wave_beta_z = (expr43 + expr58);

  wave_family->wave2.wave_Dx = (expr2 - expr49);
  wave_family->wave2.wave_Dy = (expr14 - expr50);
  wave_family->wave2.wave_Dz = (expr20 - expr51);
  wave_family->wave2.wave_Bx = (expr23 - expr52);
  wave_family->wave2.wave_By = (expr26 - expr53);
  wave_family->wave2.wave_Bz = (expr31 - expr54);
  wave_family->wave2.wave_alpha = (expr34 - expr55);
  wave_family->wave2.wave_beta_x = (expr37 - expr56);
  wave_family->wave2.wave_beta_y = (expr40 - expr57);
  wave_family->wave2.wave_beta_z = (expr43 - expr58);
}

static inline gr_maxwell_2d_hll_waves_2D
create_waves()
{
  gr_maxwell_2d_hll_waves_2D waves;

  waves.x_wave_family = gr_maxwell_2d_hll_x_wave_family;
  waves.y_wave_family = gr_maxwell_2d_hll_y_wave_family;
  
  return waves;
}

static inline bool
gr_maxwell_2d_hll_x_waves_consistent(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_state *U,
  const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_hll_wave_family wave_family;
  gr_maxwell_2d_hll_x_wave_family(C, C, U, U, P, &wave_family);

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
gr_maxwell_2d_hll_y_waves_consistent(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_state *U,
  const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_hll_wave_family wave_family;
  gr_maxwell_2d_hll_y_wave_family(C, C, U, U, P, &wave_family);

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
gr_maxwell_2d_hll_x_waves_valid(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R, const gr_maxwell_2d_parameters *P)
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

  gr_maxwell_2d_hll_wave_family wave_family;
  gr_maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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

static inline bool
gr_maxwell_2d_hll_y_waves_valid(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R, const gr_maxwell_2d_parameters *P)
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

  gr_maxwell_2d_hll_wave_family wave_family;
  gr_maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} gr_maxwell_2d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
    const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
    const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_speed_family *speed_family);
  void (*y_speed_family)(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
    const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
    const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_speed_family *speed_family);
} gr_maxwell_2d_hll_speeds_2D;

static inline void
gr_maxwell_2d_hll_x_speed_family(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
  const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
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
  double expr2 = -(expr1);
  double expr3 = (alpha_R * c);
  double expr4 = -(expr3);

  speed_family->speed1 = fmin((expr2 - beta_x_L), (expr4 - beta_x_R));
  speed_family->speed2 = fmax((expr1 - beta_x_L), (expr3 - beta_x_R));
}

static inline void
gr_maxwell_2d_hll_y_speed_family(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
  const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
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
  double expr2 = -(expr1);
  double expr3 = (alpha_R * c);
  double expr4 = -(expr3);

  speed_family->speed1 = fmin((expr2 - beta_y_L), (expr4 - beta_y_R));
  speed_family->speed2 = fmax((expr1 - beta_y_L), (expr3 - beta_y_R));
}

static inline gr_maxwell_2d_hll_speeds_2D
create_speeds()
{
  gr_maxwell_2d_hll_speeds_2D speeds;

  speeds.x_speed_family = gr_maxwell_2d_hll_x_speed_family;
  speeds.y_speed_family = gr_maxwell_2d_hll_y_speed_family;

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
} gr_maxwell_2d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
    const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
    const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_fluctuation *fluctuation);
  void (*y_fluctuation)(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
    const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
    const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_fluctuation *fluctuation);
} gr_maxwell_2d_hll_fluctuations_2D;

static inline void
gr_maxwell_2d_hll_x_left_fluctuation(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
  const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_fluctuation *left_fluctuation)
{
  gr_maxwell_2d_hll_wave_family wave_family;
  gr_maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_2d_hll_speed_family speed_family;
  gr_maxwell_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_maxwell_2d_hll_y_left_fluctuation(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
  const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_fluctuation *left_fluctuation)
{
  gr_maxwell_2d_hll_wave_family wave_family;
  gr_maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_2d_hll_speed_family speed_family;
  gr_maxwell_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_maxwell_2d_hll_x_right_fluctuation(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
  const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_fluctuation *right_fluctuation)
{
  gr_maxwell_2d_hll_wave_family wave_family;
  gr_maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_2d_hll_speed_family speed_family;
  gr_maxwell_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline void
gr_maxwell_2d_hll_y_right_fluctuation(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R,
  const gr_maxwell_2d_parameters *P, gr_maxwell_2d_hll_fluctuation *right_fluctuation)
{
  gr_maxwell_2d_hll_wave_family wave_family;
  gr_maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_2d_hll_speed_family speed_family;
  gr_maxwell_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline gr_maxwell_2d_hll_fluctuations_2D
create_left_fluctuations()
{
  gr_maxwell_2d_hll_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = gr_maxwell_2d_hll_x_left_fluctuation;
  left_fluctuations.y_fluctuation = gr_maxwell_2d_hll_y_left_fluctuation;

  return left_fluctuations;
}

static inline gr_maxwell_2d_hll_fluctuations_2D
create_right_fluctuations()
{
  gr_maxwell_2d_hll_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = gr_maxwell_2d_hll_x_right_fluctuation;
  right_fluctuations.y_fluctuation = gr_maxwell_2d_hll_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
gr_maxwell_2d_hll_x_left_fluctuations_consistent(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_state *U,
  const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_hll_fluctuation left_fluctuation;
  gr_maxwell_2d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
gr_maxwell_2d_hll_y_left_fluctuations_consistent(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_state *U,
  const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_hll_fluctuation left_fluctuation;
  gr_maxwell_2d_hll_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
gr_maxwell_2d_hll_x_right_fluctuations_consistent(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_state *U,
  const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_hll_fluctuation right_fluctuation;
  gr_maxwell_2d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
gr_maxwell_2d_hll_y_right_fluctuations_consistent(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_state *U,
  const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_hll_fluctuation right_fluctuation;
  gr_maxwell_2d_hll_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
gr_maxwell_2d_hll_x_fluctuations_valid(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R, const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_flux left_flux;
  gr_maxwell_2d_x_flux(C_L, P, U_L, &left_flux);

  gr_maxwell_2d_flux right_flux;
  gr_maxwell_2d_x_flux(C_R, P, U_R, &right_flux);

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

  gr_maxwell_2d_hll_fluctuation left_fluctuation;
  gr_maxwell_2d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_maxwell_2d_hll_fluctuation right_fluctuation;
  gr_maxwell_2d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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

static inline bool
gr_maxwell_2d_hll_y_fluctuations_valid(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C_R,
  const gr_maxwell_2d_state *U_L, const gr_maxwell_2d_state *U_R, const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_flux left_flux;
  gr_maxwell_2d_y_flux(C_L, P, U_L, &left_flux);

  gr_maxwell_2d_flux right_flux;
  gr_maxwell_2d_y_flux(C_R, P, U_R, &right_flux);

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

  gr_maxwell_2d_hll_fluctuation left_fluctuation;
  gr_maxwell_2d_hll_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_maxwell_2d_hll_fluctuation right_fluctuation;
  gr_maxwell_2d_hll_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double dg_state_Dx_3;
  double dg_state_Dy_0;
  double dg_state_Dy_1;
  double dg_state_Dy_2;
  double dg_state_Dy_3;
  double dg_state_Dz_0;
  double dg_state_Dz_1;
  double dg_state_Dz_2;
  double dg_state_Dz_3;
  double dg_state_Bx_0;
  double dg_state_Bx_1;
  double dg_state_Bx_2;
  double dg_state_Bx_3;
  double dg_state_By_0;
  double dg_state_By_1;
  double dg_state_By_2;
  double dg_state_By_3;
  double dg_state_Bz_0;
  double dg_state_Bz_1;
  double dg_state_Bz_2;
  double dg_state_Bz_3;
  double dg_state_alpha_0;
  double dg_state_alpha_1;
  double dg_state_alpha_2;
  double dg_state_alpha_3;
  double dg_state_beta_x_0;
  double dg_state_beta_x_1;
  double dg_state_beta_x_2;
  double dg_state_beta_x_3;
  double dg_state_beta_y_0;
  double dg_state_beta_y_1;
  double dg_state_beta_y_2;
  double dg_state_beta_y_3;
  double dg_state_beta_z_0;
  double dg_state_beta_z_1;
  double dg_state_beta_z_2;
  double dg_state_beta_z_3;
} gr_maxwell_2d_p1_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
} gr_maxwell_2d_p1_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, gr_maxwell_2d_p1_modal_dg_basis *basis);
  void (*y_basis)(const double eta, gr_maxwell_2d_p1_modal_dg_basis *basis);
} gr_maxwell_2d_p1_modal_dg_basis_2D;

static inline void
gr_maxwell_2d_p1_modal_dg_x_basis(const double xi, gr_maxwell_2d_p1_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
}

static inline void
gr_maxwell_2d_p1_modal_dg_y_basis(const double eta, gr_maxwell_2d_p1_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
}

static inline gr_maxwell_2d_p1_modal_dg_basis_2D
create_basis()
{
  gr_maxwell_2d_p1_modal_dg_basis_2D basis;

  basis.x_basis = gr_maxwell_2d_p1_modal_dg_x_basis;
  basis.y_basis = gr_maxwell_2d_p1_modal_dg_y_basis;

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
} gr_maxwell_2d_p1_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_p1_modal_dg_state *dg_state, gr_maxwell_2d_p1_modal_dg_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_p1_modal_dg_state *dg_state, gr_maxwell_2d_p1_modal_dg_reconstruction *dg_reconstruction);
} gr_maxwell_2d_p1_modal_dg_reconstruction_2D;

static inline void
gr_maxwell_2d_p1_modal_dg_x_left_reconstruction(const double xi, const double eta, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_parameters *P, const gr_maxwell_2d_p1_modal_dg_state *dg_state,
  gr_maxwell_2d_p1_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;

  left_reconstruction->dg_reconstruction_Dx = ((Dx_0 - Dx_1) + (eta * (Dx_2 - Dx_3)));
  left_reconstruction->dg_reconstruction_Dy = ((Dy_0 - Dy_1) + (eta * (Dy_2 - Dy_3)));
  left_reconstruction->dg_reconstruction_Dz = ((Dz_0 - Dz_1) + (eta * (Dz_2 - Dz_3)));
  left_reconstruction->dg_reconstruction_Bx = ((Bx_0 - Bx_1) + (eta * (Bx_2 - Bx_3)));
  left_reconstruction->dg_reconstruction_By = ((By_0 - By_1) + (eta * (By_2 - By_3)));
  left_reconstruction->dg_reconstruction_Bz = ((Bz_0 - Bz_1) + (eta * (Bz_2 - Bz_3)));
  left_reconstruction->dg_reconstruction_alpha = ((alpha_0 - alpha_1) + (eta * (alpha_2 - alpha_3)));
  left_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 - beta_x_1) + (eta * (beta_x_2 - beta_x_3)));
  left_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 - beta_y_1) + (eta * (beta_y_2 - beta_y_3)));
  left_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 - beta_z_1) + (eta * (beta_z_2 - beta_z_3)));
}

static inline void
gr_maxwell_2d_p1_modal_dg_y_left_reconstruction(const double xi, const double eta, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_parameters *P, const gr_maxwell_2d_p1_modal_dg_state *dg_state,
  gr_maxwell_2d_p1_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;

  left_reconstruction->dg_reconstruction_Dx = ((Dx_0 - Dx_2) + (xi * (Dx_1 - Dx_3)));
  left_reconstruction->dg_reconstruction_Dy = ((Dy_0 - Dy_2) + (xi * (Dy_1 - Dy_3)));
  left_reconstruction->dg_reconstruction_Dz = ((Dz_0 - Dz_2) + (xi * (Dz_1 - Dz_3)));
  left_reconstruction->dg_reconstruction_Bx = ((Bx_0 - Bx_2) + (xi * (Bx_1 - Bx_3)));
  left_reconstruction->dg_reconstruction_By = ((By_0 - By_2) + (xi * (By_1 - By_3)));
  left_reconstruction->dg_reconstruction_Bz = ((Bz_0 - Bz_2) + (xi * (Bz_1 - Bz_3)));
  left_reconstruction->dg_reconstruction_alpha = ((alpha_0 - alpha_2) + (xi * (alpha_1 - alpha_3)));
  left_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 - beta_x_2) + (xi * (beta_x_1 - beta_x_3)));
  left_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 - beta_y_2) + (xi * (beta_y_1 - beta_y_3)));
  left_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 - beta_z_2) + (xi * (beta_z_1 - beta_z_3)));
}

static inline void
gr_maxwell_2d_p1_modal_dg_x_right_reconstruction(const double xi, const double eta, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_parameters *P, const gr_maxwell_2d_p1_modal_dg_state *dg_state,
  gr_maxwell_2d_p1_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;

  right_reconstruction->dg_reconstruction_Dx = ((Dx_0 + Dx_1) + (eta * (Dx_2 + Dx_3)));
  right_reconstruction->dg_reconstruction_Dy = ((Dy_0 + Dy_1) + (eta * (Dy_2 + Dy_3)));
  right_reconstruction->dg_reconstruction_Dz = ((Dz_0 + Dz_1) + (eta * (Dz_2 + Dz_3)));
  right_reconstruction->dg_reconstruction_Bx = ((Bx_0 + Bx_1) + (eta * (Bx_2 + Bx_3)));
  right_reconstruction->dg_reconstruction_By = ((By_0 + By_1) + (eta * (By_2 + By_3)));
  right_reconstruction->dg_reconstruction_Bz = ((Bz_0 + Bz_1) + (eta * (Bz_2 + Bz_3)));
  right_reconstruction->dg_reconstruction_alpha = ((alpha_0 + alpha_1) + (eta * (alpha_2 + alpha_3)));
  right_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 + beta_x_1) + (eta * (beta_x_2 + beta_x_3)));
  right_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 + beta_y_1) + (eta * (beta_y_2 + beta_y_3)));
  right_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 + beta_z_1) + (eta * (beta_z_2 + beta_z_3)));
}

static inline void
gr_maxwell_2d_p1_modal_dg_y_right_reconstruction(const double xi, const double eta, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_parameters *P, const gr_maxwell_2d_p1_modal_dg_state *dg_state,
  gr_maxwell_2d_p1_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;

  right_reconstruction->dg_reconstruction_Dx = ((Dx_0 + Dx_2) + (xi * (Dx_1 + Dx_3)));
  right_reconstruction->dg_reconstruction_Dy = ((Dy_0 + Dy_2) + (xi * (Dy_1 + Dy_3)));
  right_reconstruction->dg_reconstruction_Dz = ((Dz_0 + Dz_2) + (xi * (Dz_1 + Dz_3)));
  right_reconstruction->dg_reconstruction_Bx = ((Bx_0 + Bx_2) + (xi * (Bx_1 + Bx_3)));
  right_reconstruction->dg_reconstruction_By = ((By_0 + By_2) + (xi * (By_1 + By_3)));
  right_reconstruction->dg_reconstruction_Bz = ((Bz_0 + Bz_2) + (xi * (Bz_1 + Bz_3)));
  right_reconstruction->dg_reconstruction_alpha = ((alpha_0 + alpha_2) + (xi * (alpha_1 + alpha_3)));
  right_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 + beta_x_2) + (xi * (beta_x_1 + beta_x_3)));
  right_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 + beta_y_2) + (xi * (beta_y_1 + beta_y_3)));
  right_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 + beta_z_2) + (xi * (beta_z_1 + beta_z_3)));
}

static inline gr_maxwell_2d_p1_modal_dg_reconstruction_2D
create_left_reconstruction()
{
  gr_maxwell_2d_p1_modal_dg_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = gr_maxwell_2d_p1_modal_dg_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = gr_maxwell_2d_p1_modal_dg_y_left_reconstruction;

  return left_reconstruction;
}

static inline gr_maxwell_2d_p1_modal_dg_reconstruction_2D
create_right_reconstruction()
{
  gr_maxwell_2d_p1_modal_dg_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = gr_maxwell_2d_p1_modal_dg_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = gr_maxwell_2d_p1_modal_dg_y_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_Dx_0;
  double dg_volume_integral_Dx_1;
  double dg_volume_integral_Dx_2;
  double dg_volume_integral_Dx_3;
  double dg_volume_integral_Dy_0;
  double dg_volume_integral_Dy_1;
  double dg_volume_integral_Dy_2;
  double dg_volume_integral_Dy_3;
  double dg_volume_integral_Dz_0;
  double dg_volume_integral_Dz_1;
  double dg_volume_integral_Dz_2;
  double dg_volume_integral_Dz_3;
  double dg_volume_integral_Bx_0;
  double dg_volume_integral_Bx_1;
  double dg_volume_integral_Bx_2;
  double dg_volume_integral_Bx_3;
  double dg_volume_integral_By_0;
  double dg_volume_integral_By_1;
  double dg_volume_integral_By_2;
  double dg_volume_integral_By_3;
  double dg_volume_integral_Bz_0;
  double dg_volume_integral_Bz_1;
  double dg_volume_integral_Bz_2;
  double dg_volume_integral_Bz_3;
  double dg_volume_integral_alpha_0;
  double dg_volume_integral_alpha_1;
  double dg_volume_integral_alpha_2;
  double dg_volume_integral_alpha_3;
  double dg_volume_integral_beta_x_0;
  double dg_volume_integral_beta_x_1;
  double dg_volume_integral_beta_x_2;
  double dg_volume_integral_beta_x_3;
  double dg_volume_integral_beta_y_0;
  double dg_volume_integral_beta_y_1;
  double dg_volume_integral_beta_y_2;
  double dg_volume_integral_beta_y_3;
  double dg_volume_integral_beta_z_0;
  double dg_volume_integral_beta_z_1;
  double dg_volume_integral_beta_z_2;
  double dg_volume_integral_beta_z_3;
} gr_maxwell_2d_p1_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_p1_modal_dg_state *dg_state, gr_maxwell_2d_p1_modal_dg_volume_integral *volume_integral);
  void (*y_volume_integral)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_p1_modal_dg_state *dg_state, gr_maxwell_2d_p1_modal_dg_volume_integral *volume_integral);
} gr_maxwell_2d_p1_modal_dg_volume_integrals_2D;

static inline void
gr_maxwell_2d_p1_modal_dg_x_volume_integral(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_p1_modal_dg_state *dg_state, gr_maxwell_2d_p1_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;
  double expr1 = (0.0 + 0.0);
  double expr2 = ((expr1 + 0.0) + 0.0);
  double expr3 = (c * c);
  double expr4 = (1.0 / sqrt(3.0));
  double expr5 = (expr4 * alpha_1);
  double expr6 = (alpha_0 + (-1.0 * expr5));
  double expr7 = (expr4 * alpha_2);
  double expr8 = (-1.0 * expr7);
  double expr9 = (1.0 / 3.0);
  double expr10 = (expr9 * alpha_3);
  double expr11 = (1.0 * expr10);
  double expr12 = ((expr6 + expr8) + expr11);
  double expr13 = (expr4 * Bz_1);
  double expr14 = (Bz_0 + (-1.0 * expr13));
  double expr15 = (expr4 * Bz_2);
  double expr16 = (-1.0 * expr15);
  double expr17 = (expr9 * Bz_3);
  double expr18 = (1.0 * expr17);
  double expr19 = ((expr14 + expr16) + expr18);
  double expr20 = (expr4 * beta_x_1);
  double expr21 = (beta_x_0 + (-1.0 * expr20));
  double expr22 = (expr4 * beta_x_2);
  double expr23 = (-1.0 * expr22);
  double expr24 = (expr9 * beta_x_3);
  double expr25 = (1.0 * expr24);
  double expr26 = ((expr21 + expr23) + expr25);
  double expr27 = (expr4 * Dy_1);
  double expr28 = (Dy_0 + (-1.0 * expr27));
  double expr29 = (expr4 * Dy_2);
  double expr30 = (-1.0 * expr29);
  double expr31 = (expr9 * Dy_3);
  double expr32 = (1.0 * expr31);
  double expr33 = ((expr28 + expr30) + expr32);
  double expr34 = (expr4 * beta_y_1);
  double expr35 = (beta_y_0 + (-1.0 * expr34));
  double expr36 = (expr4 * beta_y_2);
  double expr37 = (-1.0 * expr36);
  double expr38 = (expr9 * beta_y_3);
  double expr39 = (1.0 * expr38);
  double expr40 = ((expr35 + expr37) + expr39);
  double expr41 = (expr4 * Dx_1);
  double expr42 = (Dx_0 + (-1.0 * expr41));
  double expr43 = (expr4 * Dx_2);
  double expr44 = (-1.0 * expr43);
  double expr45 = (expr9 * Dx_3);
  double expr46 = (1.0 * expr45);
  double expr47 = ((expr42 + expr44) + expr46);
  double expr48 = (expr3 * ((expr12 * expr19) - ((expr26 * expr33) - (expr40 * expr47))));
  double expr49 = (alpha_0 + (1.0 * expr5));
  double expr50 = (-1.0 * expr10);
  double expr51 = ((expr49 + expr8) + expr50);
  double expr52 = (Bz_0 + (1.0 * expr13));
  double expr53 = (-1.0 * expr17);
  double expr54 = ((expr52 + expr16) + expr53);
  double expr55 = (beta_x_0 + (1.0 * expr20));
  double expr56 = (-1.0 * expr24);
  double expr57 = ((expr55 + expr23) + expr56);
  double expr58 = (Dy_0 + (1.0 * expr27));
  double expr59 = (-1.0 * expr31);
  double expr60 = ((expr58 + expr30) + expr59);
  double expr61 = (beta_y_0 + (1.0 * expr34));
  double expr62 = (-1.0 * expr38);
  double expr63 = ((expr61 + expr37) + expr62);
  double expr64 = (Dx_0 + (1.0 * expr41));
  double expr65 = (-1.0 * expr45);
  double expr66 = ((expr64 + expr44) + expr65);
  double expr67 = (expr3 * ((expr51 * expr54) - ((expr57 * expr60) - (expr63 * expr66))));
  double expr68 = (expr48 + expr67);
  double expr69 = (1.0 * expr7);
  double expr70 = ((expr6 + expr69) + expr50);
  double expr71 = (1.0 * expr15);
  double expr72 = ((expr14 + expr71) + expr53);
  double expr73 = (1.0 * expr22);
  double expr74 = ((expr21 + expr73) + expr56);
  double expr75 = (1.0 * expr29);
  double expr76 = ((expr28 + expr75) + expr59);
  double expr77 = (1.0 * expr36);
  double expr78 = ((expr35 + expr77) + expr62);
  double expr79 = (1.0 * expr43);
  double expr80 = ((expr42 + expr79) + expr65);
  double expr81 = (expr3 * ((expr70 * expr72) - ((expr74 * expr76) - (expr78 * expr80))));
  double expr82 = ((expr49 + expr69) + expr11);
  double expr83 = ((expr52 + expr71) + expr18);
  double expr84 = ((expr55 + expr73) + expr25);
  double expr85 = ((expr58 + expr75) + expr32);
  double expr86 = ((expr61 + expr77) + expr39);
  double expr87 = ((expr64 + expr79) + expr46);
  double expr88 = (expr3 * ((expr82 * expr83) - ((expr84 * expr85) - (expr86 * expr87))));
  double expr89 = (expr4 * By_1);
  double expr90 = (By_0 + (-1.0 * expr89));
  double expr91 = (expr4 * By_2);
  double expr92 = (-1.0 * expr91);
  double expr93 = (expr9 * By_3);
  double expr94 = (1.0 * expr93);
  double expr95 = ((expr90 + expr92) + expr94);
  double expr96 = (expr4 * Dz_1);
  double expr97 = (Dz_0 + (-1.0 * expr96));
  double expr98 = (expr4 * Dz_2);
  double expr99 = (-1.0 * expr98);
  double expr100 = (expr9 * Dz_3);
  double expr101 = (1.0 * expr100);
  double expr102 = ((expr97 + expr99) + expr101);
  double expr103 = (expr4 * beta_z_1);
  double expr104 = (beta_z_0 + (-1.0 * expr103));
  double expr105 = (expr4 * beta_z_2);
  double expr106 = (-1.0 * expr105);
  double expr107 = (expr9 * beta_z_3);
  double expr108 = (1.0 * expr107);
  double expr109 = ((expr104 + expr106) + expr108);
  double expr110 = (By_0 + (1.0 * expr89));
  double expr111 = (-1.0 * expr93);
  double expr112 = ((expr110 + expr92) + expr111);
  double expr113 = (Dz_0 + (1.0 * expr96));
  double expr114 = (-1.0 * expr100);
  double expr115 = ((expr113 + expr99) + expr114);
  double expr116 = (beta_z_0 + (1.0 * expr103));
  double expr117 = (-1.0 * expr107);
  double expr118 = ((expr116 + expr106) + expr117);
  double expr119 = (-((expr3 * ((expr12 * expr95) + ((expr26 * expr102) - (expr109 * expr47))))) + -((expr3 * ((expr51 *
    expr112) + ((expr57 * expr115) - (expr118 * expr66))))));
  double expr120 = (1.0 * expr91);
  double expr121 = ((expr90 + expr120) + expr111);
  double expr122 = (1.0 * expr98);
  double expr123 = ((expr97 + expr122) + expr114);
  double expr124 = (1.0 * expr105);
  double expr125 = ((expr104 + expr124) + expr117);
  double expr126 = -((expr3 * ((expr70 * expr121) + ((expr74 * expr123) - (expr125 * expr80)))));
  double expr127 = ((expr110 + expr120) + expr94);
  double expr128 = ((expr113 + expr122) + expr101);
  double expr129 = ((expr116 + expr124) + expr108);
  double expr130 = -((expr3 * ((expr82 * expr127) + ((expr84 * expr128) - (expr129 * expr87)))));
  double expr131 = (expr4 * Bx_1);
  double expr132 = (Bx_0 + (-1.0 * expr131));
  double expr133 = (expr4 * Bx_2);
  double expr134 = (-1.0 * expr133);
  double expr135 = (expr9 * Bx_3);
  double expr136 = (1.0 * expr135);
  double expr137 = ((expr132 + expr134) + expr136);
  double expr138 = ((expr12 * expr102) + ((expr26 * expr95) - (expr40 * expr137)));
  double expr139 = (Bx_0 + (1.0 * expr131));
  double expr140 = (-1.0 * expr135);
  double expr141 = ((expr139 + expr134) + expr140);
  double expr142 = ((expr51 * expr115) + ((expr57 * expr112) - (expr63 * expr141)));
  double expr143 = (-(expr138) + -(expr142));
  double expr144 = (1.0 * expr133);
  double expr145 = ((expr132 + expr144) + expr140);
  double expr146 = ((expr70 * expr123) + ((expr74 * expr121) - (expr78 * expr145)));
  double expr147 = -(expr146);
  double expr148 = ((expr139 + expr144) + expr136);
  double expr149 = ((expr82 * expr128) + ((expr84 * expr127) - (expr86 * expr148)));
  double expr150 = -(expr149);
  double expr151 = (((expr12 * expr33) - ((expr26 * expr19) - (expr109 * expr137))) + ((expr51 * expr60) - ((expr57 *
    expr54) - (expr118 * expr141))));
  double expr152 = ((expr70 * expr76) - ((expr74 * expr72) - (expr125 * expr145)));
  double expr153 = ((expr82 * expr85) - ((expr84 * expr83) - (expr129 * expr148)));
  double expr154 = (expr4 * (expr1 - expr1));
  double expr155 = -(expr48);
  double expr156 = -(expr67);
  double expr157 = -(expr81);
  double expr158 = -(expr88);
  double expr159 = (expr3 * ((expr12 * expr137) - ((expr40 * expr102) - (expr109 * expr33))));
  double expr160 = (expr3 * ((expr51 * expr141) - ((expr63 * expr115) - (expr118 * expr60))));
  double expr161 = (expr3 * ((expr70 * expr145) - ((expr78 * expr123) - (expr125 * expr76))));
  double expr162 = (expr3 * ((expr82 * expr148) - ((expr86 * expr128) - (expr129 * expr85))));
  double expr163 = -(((expr12 * expr47) + ((expr40 * expr19) - (expr109 * expr95))));
  double expr164 = -(((expr51 * expr66) + ((expr63 * expr54) - (expr118 * expr112))));
  double expr165 = -(((expr70 * expr80) + ((expr78 * expr72) - (expr125 * expr121))));
  double expr166 = -(((expr82 * expr87) + ((expr86 * expr83) - (expr129 * expr127))));

  volume_integral->dg_volume_integral_Dx_0 = 0.0;
  volume_integral->dg_volume_integral_Dx_1 = expr2;
  volume_integral->dg_volume_integral_Dx_2 = 0.0;
  volume_integral->dg_volume_integral_Dx_3 = expr154;

  volume_integral->dg_volume_integral_Dy_0 = 0.0;
  volume_integral->dg_volume_integral_Dy_1 = ((expr68 + expr81) + expr88);
  volume_integral->dg_volume_integral_Dy_2 = 0.0;
  volume_integral->dg_volume_integral_Dy_3 = (expr4 * ((expr81 + expr88) - expr68));

  volume_integral->dg_volume_integral_Dz_0 = 0.0;
  volume_integral->dg_volume_integral_Dz_1 = ((expr119 + expr126) + expr130);
  volume_integral->dg_volume_integral_Dz_2 = 0.0;
  volume_integral->dg_volume_integral_Dz_3 = (expr4 * ((expr126 + expr130) - expr119));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = expr2;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = expr154;

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = ((expr143 + expr147) + expr150);
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = (expr4 * ((expr147 + expr150) - expr143));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = ((expr151 + expr152) + expr153);
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = (expr4 * ((expr152 + expr153) - expr151));

  volume_integral->dg_volume_integral_alpha_0 = 0.0;
  volume_integral->dg_volume_integral_alpha_1 = expr2;
  volume_integral->dg_volume_integral_alpha_2 = 0.0;
  volume_integral->dg_volume_integral_alpha_3 = expr154;

  volume_integral->dg_volume_integral_beta_x_0 = 0.0;
  volume_integral->dg_volume_integral_beta_x_1 = expr2;
  volume_integral->dg_volume_integral_beta_x_2 = 0.0;
  volume_integral->dg_volume_integral_beta_x_3 = expr154;

  volume_integral->dg_volume_integral_beta_y_0 = 0.0;
  volume_integral->dg_volume_integral_beta_y_1 = expr2;
  volume_integral->dg_volume_integral_beta_y_2 = 0.0;
  volume_integral->dg_volume_integral_beta_y_3 = expr154;

  volume_integral->dg_volume_integral_beta_z_0 = 0.0;
  volume_integral->dg_volume_integral_beta_z_1 = expr2;
  volume_integral->dg_volume_integral_beta_z_2 = 0.0;
  volume_integral->dg_volume_integral_beta_z_3 = expr154;
}

static inline void
gr_maxwell_2d_p1_modal_dg_y_volume_integral(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_p1_modal_dg_state *dg_state, gr_maxwell_2d_p1_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;
  double expr1 = (0.0 + 0.0);
  double expr2 = ((expr1 + 0.0) + 0.0);
  double expr3 = (c * c);
  double expr4 = (1.0 / sqrt(3.0));
  double expr5 = (expr4 * alpha_1);
  double expr6 = (alpha_0 + (-1.0 * expr5));
  double expr7 = (expr4 * alpha_2);
  double expr8 = (-1.0 * expr7);
  double expr9 = (1.0 / 3.0);
  double expr10 = (expr9 * alpha_3);
  double expr11 = (1.0 * expr10);
  double expr12 = ((expr6 + expr8) + expr11);
  double expr13 = (expr4 * Bz_1);
  double expr14 = (Bz_0 + (-1.0 * expr13));
  double expr15 = (expr4 * Bz_2);
  double expr16 = (-1.0 * expr15);
  double expr17 = (expr9 * Bz_3);
  double expr18 = (1.0 * expr17);
  double expr19 = ((expr14 + expr16) + expr18);
  double expr20 = (expr4 * beta_x_1);
  double expr21 = (beta_x_0 + (-1.0 * expr20));
  double expr22 = (expr4 * beta_x_2);
  double expr23 = (-1.0 * expr22);
  double expr24 = (expr9 * beta_x_3);
  double expr25 = (1.0 * expr24);
  double expr26 = ((expr21 + expr23) + expr25);
  double expr27 = (expr4 * Dy_1);
  double expr28 = (Dy_0 + (-1.0 * expr27));
  double expr29 = (expr4 * Dy_2);
  double expr30 = (-1.0 * expr29);
  double expr31 = (expr9 * Dy_3);
  double expr32 = (1.0 * expr31);
  double expr33 = ((expr28 + expr30) + expr32);
  double expr34 = (expr4 * beta_y_1);
  double expr35 = (beta_y_0 + (-1.0 * expr34));
  double expr36 = (expr4 * beta_y_2);
  double expr37 = (-1.0 * expr36);
  double expr38 = (expr9 * beta_y_3);
  double expr39 = (1.0 * expr38);
  double expr40 = ((expr35 + expr37) + expr39);
  double expr41 = (expr4 * Dx_1);
  double expr42 = (Dx_0 + (-1.0 * expr41));
  double expr43 = (expr4 * Dx_2);
  double expr44 = (-1.0 * expr43);
  double expr45 = (expr9 * Dx_3);
  double expr46 = (1.0 * expr45);
  double expr47 = ((expr42 + expr44) + expr46);
  double expr48 = (expr3 * ((expr12 * expr19) - ((expr26 * expr33) - (expr40 * expr47))));
  double expr49 = (alpha_0 + (1.0 * expr5));
  double expr50 = (-1.0 * expr10);
  double expr51 = ((expr49 + expr8) + expr50);
  double expr52 = (Bz_0 + (1.0 * expr13));
  double expr53 = (-1.0 * expr17);
  double expr54 = ((expr52 + expr16) + expr53);
  double expr55 = (beta_x_0 + (1.0 * expr20));
  double expr56 = (-1.0 * expr24);
  double expr57 = ((expr55 + expr23) + expr56);
  double expr58 = (Dy_0 + (1.0 * expr27));
  double expr59 = (-1.0 * expr31);
  double expr60 = ((expr58 + expr30) + expr59);
  double expr61 = (beta_y_0 + (1.0 * expr34));
  double expr62 = (-1.0 * expr38);
  double expr63 = ((expr61 + expr37) + expr62);
  double expr64 = (Dx_0 + (1.0 * expr41));
  double expr65 = (-1.0 * expr45);
  double expr66 = ((expr64 + expr44) + expr65);
  double expr67 = (expr3 * ((expr51 * expr54) - ((expr57 * expr60) - (expr63 * expr66))));
  double expr68 = (expr48 + expr67);
  double expr69 = (1.0 * expr7);
  double expr70 = ((expr6 + expr69) + expr50);
  double expr71 = (1.0 * expr15);
  double expr72 = ((expr14 + expr71) + expr53);
  double expr73 = (1.0 * expr22);
  double expr74 = ((expr21 + expr73) + expr56);
  double expr75 = (1.0 * expr29);
  double expr76 = ((expr28 + expr75) + expr59);
  double expr77 = (1.0 * expr36);
  double expr78 = ((expr35 + expr77) + expr62);
  double expr79 = (1.0 * expr43);
  double expr80 = ((expr42 + expr79) + expr65);
  double expr81 = (expr3 * ((expr70 * expr72) - ((expr74 * expr76) - (expr78 * expr80))));
  double expr82 = ((expr49 + expr69) + expr11);
  double expr83 = ((expr52 + expr71) + expr18);
  double expr84 = ((expr55 + expr73) + expr25);
  double expr85 = ((expr58 + expr75) + expr32);
  double expr86 = ((expr61 + expr77) + expr39);
  double expr87 = ((expr64 + expr79) + expr46);
  double expr88 = (expr3 * ((expr82 * expr83) - ((expr84 * expr85) - (expr86 * expr87))));
  double expr89 = (expr4 * By_1);
  double expr90 = (By_0 + (-1.0 * expr89));
  double expr91 = (expr4 * By_2);
  double expr92 = (-1.0 * expr91);
  double expr93 = (expr9 * By_3);
  double expr94 = (1.0 * expr93);
  double expr95 = ((expr90 + expr92) + expr94);
  double expr96 = (expr4 * Dz_1);
  double expr97 = (Dz_0 + (-1.0 * expr96));
  double expr98 = (expr4 * Dz_2);
  double expr99 = (-1.0 * expr98);
  double expr100 = (expr9 * Dz_3);
  double expr101 = (1.0 * expr100);
  double expr102 = ((expr97 + expr99) + expr101);
  double expr103 = (expr4 * beta_z_1);
  double expr104 = (beta_z_0 + (-1.0 * expr103));
  double expr105 = (expr4 * beta_z_2);
  double expr106 = (-1.0 * expr105);
  double expr107 = (expr9 * beta_z_3);
  double expr108 = (1.0 * expr107);
  double expr109 = ((expr104 + expr106) + expr108);
  double expr110 = (By_0 + (1.0 * expr89));
  double expr111 = (-1.0 * expr93);
  double expr112 = ((expr110 + expr92) + expr111);
  double expr113 = (Dz_0 + (1.0 * expr96));
  double expr114 = (-1.0 * expr100);
  double expr115 = ((expr113 + expr99) + expr114);
  double expr116 = (beta_z_0 + (1.0 * expr103));
  double expr117 = (-1.0 * expr107);
  double expr118 = ((expr116 + expr106) + expr117);
  double expr119 = (-((expr3 * ((expr12 * expr95) + ((expr26 * expr102) - (expr109 * expr47))))) + -((expr3 * ((expr51 *
    expr112) + ((expr57 * expr115) - (expr118 * expr66))))));
  double expr120 = (1.0 * expr91);
  double expr121 = ((expr90 + expr120) + expr111);
  double expr122 = (1.0 * expr98);
  double expr123 = ((expr97 + expr122) + expr114);
  double expr124 = (1.0 * expr105);
  double expr125 = ((expr104 + expr124) + expr117);
  double expr126 = -((expr3 * ((expr70 * expr121) + ((expr74 * expr123) - (expr125 * expr80)))));
  double expr127 = ((expr110 + expr120) + expr94);
  double expr128 = ((expr113 + expr122) + expr101);
  double expr129 = ((expr116 + expr124) + expr108);
  double expr130 = -((expr3 * ((expr82 * expr127) + ((expr84 * expr128) - (expr129 * expr87)))));
  double expr131 = (expr4 * Bx_1);
  double expr132 = (Bx_0 + (-1.0 * expr131));
  double expr133 = (expr4 * Bx_2);
  double expr134 = (-1.0 * expr133);
  double expr135 = (expr9 * Bx_3);
  double expr136 = (1.0 * expr135);
  double expr137 = ((expr132 + expr134) + expr136);
  double expr138 = ((expr12 * expr102) + ((expr26 * expr95) - (expr40 * expr137)));
  double expr139 = (Bx_0 + (1.0 * expr131));
  double expr140 = (-1.0 * expr135);
  double expr141 = ((expr139 + expr134) + expr140);
  double expr142 = ((expr51 * expr115) + ((expr57 * expr112) - (expr63 * expr141)));
  double expr143 = (-(expr138) + -(expr142));
  double expr144 = (1.0 * expr133);
  double expr145 = ((expr132 + expr144) + expr140);
  double expr146 = ((expr70 * expr123) + ((expr74 * expr121) - (expr78 * expr145)));
  double expr147 = -(expr146);
  double expr148 = ((expr139 + expr144) + expr136);
  double expr149 = ((expr82 * expr128) + ((expr84 * expr127) - (expr86 * expr148)));
  double expr150 = -(expr149);
  double expr151 = (((expr12 * expr33) - ((expr26 * expr19) - (expr109 * expr137))) + ((expr51 * expr60) - ((expr57 *
    expr54) - (expr118 * expr141))));
  double expr152 = ((expr70 * expr76) - ((expr74 * expr72) - (expr125 * expr145)));
  double expr153 = ((expr82 * expr85) - ((expr84 * expr83) - (expr129 * expr148)));
  double expr154 = (expr4 * (expr1 - expr1));
  double expr155 = -(expr48);
  double expr156 = -(expr67);
  double expr157 = -(expr81);
  double expr158 = -(expr88);
  double expr159 = (expr3 * ((expr12 * expr137) - ((expr40 * expr102) - (expr109 * expr33))));
  double expr160 = (expr3 * ((expr51 * expr141) - ((expr63 * expr115) - (expr118 * expr60))));
  double expr161 = (expr3 * ((expr70 * expr145) - ((expr78 * expr123) - (expr125 * expr76))));
  double expr162 = (expr3 * ((expr82 * expr148) - ((expr86 * expr128) - (expr129 * expr85))));
  double expr163 = -(((expr12 * expr47) + ((expr40 * expr19) - (expr109 * expr95))));
  double expr164 = -(((expr51 * expr66) + ((expr63 * expr54) - (expr118 * expr112))));
  double expr165 = -(((expr70 * expr80) + ((expr78 * expr72) - (expr125 * expr121))));
  double expr166 = -(((expr82 * expr87) + ((expr86 * expr83) - (expr129 * expr127))));

  volume_integral->dg_volume_integral_Dx_0 = 0.0;
  volume_integral->dg_volume_integral_Dx_1 = 0.0;
  volume_integral->dg_volume_integral_Dx_2 = (((expr155 + expr156) + expr157) + expr158);
  volume_integral->dg_volume_integral_Dx_3 = (expr4 * ((expr156 + expr158) - (expr155 + expr157)));

  volume_integral->dg_volume_integral_Dy_0 = 0.0;
  volume_integral->dg_volume_integral_Dy_1 = 0.0;
  volume_integral->dg_volume_integral_Dy_2 = expr2;
  volume_integral->dg_volume_integral_Dy_3 = expr154;

  volume_integral->dg_volume_integral_Dz_0 = 0.0;
  volume_integral->dg_volume_integral_Dz_1 = 0.0;
  volume_integral->dg_volume_integral_Dz_2 = (((expr159 + expr160) + expr161) + expr162);
  volume_integral->dg_volume_integral_Dz_3 = (expr4 * ((expr160 + expr162) - (expr159 + expr161)));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = (((expr138 + expr142) + expr146) + expr149);
  volume_integral->dg_volume_integral_Bx_3 = (expr4 * ((expr142 + expr149) - (expr138 + expr146)));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = expr2;
  volume_integral->dg_volume_integral_By_3 = expr154;

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = (((expr163 + expr164) + expr165) + expr166);
  volume_integral->dg_volume_integral_Bz_3 = (expr4 * ((expr164 + expr166) - (expr163 + expr165)));

  volume_integral->dg_volume_integral_alpha_0 = 0.0;
  volume_integral->dg_volume_integral_alpha_1 = 0.0;
  volume_integral->dg_volume_integral_alpha_2 = expr2;
  volume_integral->dg_volume_integral_alpha_3 = expr154;

  volume_integral->dg_volume_integral_beta_x_0 = 0.0;
  volume_integral->dg_volume_integral_beta_x_1 = 0.0;
  volume_integral->dg_volume_integral_beta_x_2 = expr2;
  volume_integral->dg_volume_integral_beta_x_3 = expr154;

  volume_integral->dg_volume_integral_beta_y_0 = 0.0;
  volume_integral->dg_volume_integral_beta_y_1 = 0.0;
  volume_integral->dg_volume_integral_beta_y_2 = expr2;
  volume_integral->dg_volume_integral_beta_y_3 = expr154;

  volume_integral->dg_volume_integral_beta_z_0 = 0.0;
  volume_integral->dg_volume_integral_beta_z_1 = 0.0;
  volume_integral->dg_volume_integral_beta_z_2 = expr2;
  volume_integral->dg_volume_integral_beta_z_3 = expr154;
}

static inline gr_maxwell_2d_p1_modal_dg_volume_integrals_2D
create_volume_integrals()
{
  gr_maxwell_2d_p1_modal_dg_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = gr_maxwell_2d_p1_modal_dg_x_volume_integral;
  volume_integrals.y_volume_integral = gr_maxwell_2d_p1_modal_dg_y_volume_integral;

  return volume_integrals;
}

static inline void
gr_maxwell_2d_p1_modal_dg_evaluate_reference(const double xi, const double eta, const gr_maxwell_2d_p1_modal_dg_state *dg_state,
    gr_maxwell_2d_state *U_eval)
{
  gr_maxwell_2d_p1_modal_dg_basis x_basis;
  gr_maxwell_2d_p1_modal_dg_x_basis(xi, &x_basis);
  gr_maxwell_2d_p1_modal_dg_basis y_basis;
  gr_maxwell_2d_p1_modal_dg_y_basis(eta, &y_basis);

  U_eval->Dx = 
    (dg_state->dg_state_Dx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dx_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Dy = 
    (dg_state->dg_state_Dy_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dy_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dy_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dy_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Dz = 
    (dg_state->dg_state_Dz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dz_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Bx = 
    (dg_state->dg_state_Bx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->By = 
    (dg_state->dg_state_By_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Bz = 
    (dg_state->dg_state_Bz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->alpha = 
    (dg_state->dg_state_alpha_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_alpha_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_alpha_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_alpha_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->beta_x = 
    (dg_state->dg_state_beta_x_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_x_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_x_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_x_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->beta_y = 
    (dg_state->dg_state_beta_y_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_y_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_y_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_y_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->beta_z = 
    (dg_state->dg_state_beta_z_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_z_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_z_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_z_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);
}

static inline void
gr_maxwell_2d_p1_modal_dg_evaluate(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_coordinates *C_R, const gr_maxwell_2d_p1_modal_dg_state *dg_state,
  gr_maxwell_2d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);
  double eta = ((2.0 * y) - y_L - y_R) / (y_R - y_L);

  gr_maxwell_2d_p1_modal_dg_evaluate_reference(xi, eta, dg_state, U_eval);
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
} gr_maxwell_2d_ssp_rk3_stage;

typedef struct {
  gr_maxwell_2d_ssp_rk3_stage stage1;
  gr_maxwell_2d_ssp_rk3_stage stage2;
  gr_maxwell_2d_ssp_rk3_stage stage3;
} gr_maxwell_2d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const gr_maxwell_2d_coordinates *C0, const gr_maxwell_2d_coordinates *C1,
    const gr_maxwell_2d_coordinates *C2, const gr_maxwell_2d_state *U0, const gr_maxwell_2d_state *U1,
    const gr_maxwell_2d_state *U2, const gr_maxwell_2d_state *U0_RHS, const gr_maxwell_2d_state *U1_RHS,
    const gr_maxwell_2d_state *U2_RHS, const gr_maxwell_2d_parameters *P, const double dt,
    gr_maxwell_2d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const gr_maxwell_2d_coordinates *C0, const gr_maxwell_2d_coordinates *C1,
    const gr_maxwell_2d_coordinates *C2, const gr_maxwell_2d_state *U0, const gr_maxwell_2d_state *U1,
    const gr_maxwell_2d_state *U2, const gr_maxwell_2d_state *U0_RHS, const gr_maxwell_2d_state *U1_RHS,
    const gr_maxwell_2d_state *U2_RHS, const gr_maxwell_2d_parameters *P, const double dt,
    gr_maxwell_2d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const gr_maxwell_2d_coordinates *C0, const gr_maxwell_2d_coordinates *C1,
    const gr_maxwell_2d_coordinates *C2, const gr_maxwell_2d_state *U0, const gr_maxwell_2d_state *U1,
    const gr_maxwell_2d_state *U2, const gr_maxwell_2d_state *U0_RHS, const gr_maxwell_2d_state *U1_RHS,
    const gr_maxwell_2d_state *U2_RHS, const gr_maxwell_2d_parameters *P, const double dt,
    gr_maxwell_2d_ssp_rk3_stage_family *stage_family);
} gr_maxwell_2d_ssp_rk3_stages_2D;

static inline void
gr_maxwell_2d_ssp_rk3_x_stage_family(const gr_maxwell_2d_coordinates *C0, const gr_maxwell_2d_coordinates *C1,
  const gr_maxwell_2d_coordinates *C2, const gr_maxwell_2d_state *U0, const gr_maxwell_2d_state *U1,
  const gr_maxwell_2d_state *U2, const gr_maxwell_2d_state *U0_RHS, const gr_maxwell_2d_state *U1_RHS,
  const gr_maxwell_2d_state *U2_RHS, const gr_maxwell_2d_parameters *P, const double dt,
  gr_maxwell_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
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
gr_maxwell_2d_ssp_rk3_y_stage_family(const gr_maxwell_2d_coordinates *C0, const gr_maxwell_2d_coordinates *C1,
  const gr_maxwell_2d_coordinates *C2, const gr_maxwell_2d_state *U0, const gr_maxwell_2d_state *U1,
  const gr_maxwell_2d_state *U2, const gr_maxwell_2d_state *U0_RHS, const gr_maxwell_2d_state *U1_RHS,
  const gr_maxwell_2d_state *U2_RHS, const gr_maxwell_2d_parameters *P, const double dt,
  gr_maxwell_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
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
gr_maxwell_2d_ssp_rk3_source_stage_family(const gr_maxwell_2d_coordinates *C0, const gr_maxwell_2d_coordinates *C1,
  const gr_maxwell_2d_coordinates *C2, const gr_maxwell_2d_state *U0, const gr_maxwell_2d_state *U1,
  const gr_maxwell_2d_state *U2, const gr_maxwell_2d_state *U0_RHS, const gr_maxwell_2d_state *U1_RHS,
  const gr_maxwell_2d_state *U2_RHS, const gr_maxwell_2d_parameters *P, const double dt,
  gr_maxwell_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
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

static inline gr_maxwell_2d_ssp_rk3_stages_2D
create_stages()
{
  gr_maxwell_2d_ssp_rk3_stages_2D stages;

  stages.x_stage_family = gr_maxwell_2d_ssp_rk3_x_stage_family;
  stages.y_stage_family = gr_maxwell_2d_ssp_rk3_y_stage_family;
  stages.source_stage_family = gr_maxwell_2d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
gr_maxwell_2d_ssp_rk3_x_stages_consistent(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_state *U,
  const gr_maxwell_2d_state *U_RHS, const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_ssp_rk3_stage_family stage_family;
  gr_maxwell_2d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
gr_maxwell_2d_ssp_rk3_y_stages_consistent(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_state *U,
  const gr_maxwell_2d_state *U_RHS, const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_ssp_rk3_stage_family stage_family;
  gr_maxwell_2d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
gr_maxwell_2d_ssp_rk3_source_stages_consistent(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_state *U,
  const gr_maxwell_2d_state *U_RHS, const gr_maxwell_2d_parameters *P)
{
  gr_maxwell_2d_ssp_rk3_stage_family stage_family;
  gr_maxwell_2d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
                    