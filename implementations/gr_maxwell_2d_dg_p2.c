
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
  double dg_state_Dx_4;
  double dg_state_Dx_5;
  double dg_state_Dx_6;
  double dg_state_Dx_7;
  double dg_state_Dx_8;
  double dg_state_Dy_0;
  double dg_state_Dy_1;
  double dg_state_Dy_2;
  double dg_state_Dy_3;
  double dg_state_Dy_4;
  double dg_state_Dy_5;
  double dg_state_Dy_6;
  double dg_state_Dy_7;
  double dg_state_Dy_8;
  double dg_state_Dz_0;
  double dg_state_Dz_1;
  double dg_state_Dz_2;
  double dg_state_Dz_3;
  double dg_state_Dz_4;
  double dg_state_Dz_5;
  double dg_state_Dz_6;
  double dg_state_Dz_7;
  double dg_state_Dz_8;
  double dg_state_Bx_0;
  double dg_state_Bx_1;
  double dg_state_Bx_2;
  double dg_state_Bx_3;
  double dg_state_Bx_4;
  double dg_state_Bx_5;
  double dg_state_Bx_6;
  double dg_state_Bx_7;
  double dg_state_Bx_8;
  double dg_state_By_0;
  double dg_state_By_1;
  double dg_state_By_2;
  double dg_state_By_3;
  double dg_state_By_4;
  double dg_state_By_5;
  double dg_state_By_6;
  double dg_state_By_7;
  double dg_state_By_8;
  double dg_state_Bz_0;
  double dg_state_Bz_1;
  double dg_state_Bz_2;
  double dg_state_Bz_3;
  double dg_state_Bz_4;
  double dg_state_Bz_5;
  double dg_state_Bz_6;
  double dg_state_Bz_7;
  double dg_state_Bz_8;
  double dg_state_alpha_0;
  double dg_state_alpha_1;
  double dg_state_alpha_2;
  double dg_state_alpha_3;
  double dg_state_alpha_4;
  double dg_state_alpha_5;
  double dg_state_alpha_6;
  double dg_state_alpha_7;
  double dg_state_alpha_8;
  double dg_state_beta_x_0;
  double dg_state_beta_x_1;
  double dg_state_beta_x_2;
  double dg_state_beta_x_3;
  double dg_state_beta_x_4;
  double dg_state_beta_x_5;
  double dg_state_beta_x_6;
  double dg_state_beta_x_7;
  double dg_state_beta_x_8;
  double dg_state_beta_y_0;
  double dg_state_beta_y_1;
  double dg_state_beta_y_2;
  double dg_state_beta_y_3;
  double dg_state_beta_y_4;
  double dg_state_beta_y_5;
  double dg_state_beta_y_6;
  double dg_state_beta_y_7;
  double dg_state_beta_y_8;
  double dg_state_beta_z_0;
  double dg_state_beta_z_1;
  double dg_state_beta_z_2;
  double dg_state_beta_z_3;
  double dg_state_beta_z_4;
  double dg_state_beta_z_5;
  double dg_state_beta_z_6;
  double dg_state_beta_z_7;
  double dg_state_beta_z_8;
} gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis;

typedef struct {
  void (*x_basis)(const double xi, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis *basis);
  void (*y_basis)(const double eta, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis *basis);
} gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis_2D;

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_x_basis(const double xi, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_y_basis(const double eta, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
  basis->dg_basis_2 = (0.5 * ((3.0 * eta * eta) - 1.0));
}

static inline gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis_2D
create_basis()
{
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis_2D basis;

  basis.x_basis = gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_x_basis;
  basis.y_basis = gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_y_basis;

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
} gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction *dg_reconstruction);
} gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction_2D;

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_x_left_reconstruction(const double xi, const double eta, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_parameters *P, const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state,
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dx_4 = dg_state->dg_state_Dx_4;
  double Dx_5 = dg_state->dg_state_Dx_5;
  double Dx_6 = dg_state->dg_state_Dx_6;
  double Dx_7 = dg_state->dg_state_Dx_7;
  double Dx_8 = dg_state->dg_state_Dx_8;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dy_4 = dg_state->dg_state_Dy_4;
  double Dy_5 = dg_state->dg_state_Dy_5;
  double Dy_6 = dg_state->dg_state_Dy_6;
  double Dy_7 = dg_state->dg_state_Dy_7;
  double Dy_8 = dg_state->dg_state_Dy_8;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Dz_4 = dg_state->dg_state_Dz_4;
  double Dz_5 = dg_state->dg_state_Dz_5;
  double Dz_6 = dg_state->dg_state_Dz_6;
  double Dz_7 = dg_state->dg_state_Dz_7;
  double Dz_8 = dg_state->dg_state_Dz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double alpha_4 = dg_state->dg_state_alpha_4;
  double alpha_5 = dg_state->dg_state_alpha_5;
  double alpha_6 = dg_state->dg_state_alpha_6;
  double alpha_7 = dg_state->dg_state_alpha_7;
  double alpha_8 = dg_state->dg_state_alpha_8;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_x_4 = dg_state->dg_state_beta_x_4;
  double beta_x_5 = dg_state->dg_state_beta_x_5;
  double beta_x_6 = dg_state->dg_state_beta_x_6;
  double beta_x_7 = dg_state->dg_state_beta_x_7;
  double beta_x_8 = dg_state->dg_state_beta_x_8;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_y_4 = dg_state->dg_state_beta_y_4;
  double beta_y_5 = dg_state->dg_state_beta_y_5;
  double beta_y_6 = dg_state->dg_state_beta_y_6;
  double beta_y_7 = dg_state->dg_state_beta_y_7;
  double beta_y_8 = dg_state->dg_state_beta_y_8;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;
  double beta_z_4 = dg_state->dg_state_beta_z_4;
  double beta_z_5 = dg_state->dg_state_beta_z_5;
  double beta_z_6 = dg_state->dg_state_beta_z_6;
  double beta_z_7 = dg_state->dg_state_beta_z_7;
  double beta_z_8 = dg_state->dg_state_beta_z_8;

  left_reconstruction->dg_reconstruction_Dx = (Dx_0 + (-1.0 * Dx_1) + Dx_2 + (eta * Dx_3) + (-1.0 * eta * Dx_4) + (eta *
    Dx_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Dx_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Dx_7) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * Dx_8));
  left_reconstruction->dg_reconstruction_Dy = (Dy_0 + (-1.0 * Dy_1) + Dy_2 + (eta * Dy_3) + (-1.0 * eta * Dy_4) + (eta *
    Dy_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Dy_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Dy_7) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * Dy_8));
  left_reconstruction->dg_reconstruction_Dz = (Dz_0 + (-1.0 * Dz_1) + Dz_2 + (eta * Dz_3) + (-1.0 * eta * Dz_4) + (eta *
    Dz_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Dz_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Dz_7) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * Dz_8));
  left_reconstruction->dg_reconstruction_Bx = (Bx_0 + (-1.0 * Bx_1) + Bx_2 + (eta * Bx_3) + (-1.0 * eta * Bx_4) + (eta *
    Bx_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Bx_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bx_7) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * Bx_8));
  left_reconstruction->dg_reconstruction_By = (By_0 + (-1.0 * By_1) + By_2 + (eta * By_3) + (-1.0 * eta * By_4) + (eta *
    By_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * By_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * By_7) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * By_8));
  left_reconstruction->dg_reconstruction_Bz = (Bz_0 + (-1.0 * Bz_1) + Bz_2 + (eta * Bz_3) + (-1.0 * eta * Bz_4) + (eta *
    Bz_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Bz_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bz_7) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * Bz_8));
  left_reconstruction->dg_reconstruction_alpha = (alpha_0 + (-1.0 * alpha_1) + alpha_2 + (eta * alpha_3) + (-1.0 * eta *
    alpha_4) + (eta * alpha_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * alpha_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) -
    1.0)) * alpha_7) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * alpha_8));
  left_reconstruction->dg_reconstruction_beta_x = (beta_x_0 + (-1.0 * beta_x_1) + beta_x_2 + (eta * beta_x_3) + (-1.0 *
    eta * beta_x_4) + (eta * beta_x_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_x_6) + (-1.0 * (0.5 * ((3.0 * eta *
    eta) - 1.0)) * beta_x_7) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_x_8));
  left_reconstruction->dg_reconstruction_beta_y = (beta_y_0 + (-1.0 * beta_y_1) + beta_y_2 + (eta * beta_y_3) + (-1.0 *
    eta * beta_y_4) + (eta * beta_y_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_y_6) + (-1.0 * (0.5 * ((3.0 * eta *
    eta) - 1.0)) * beta_y_7) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_y_8));
  left_reconstruction->dg_reconstruction_beta_z = (beta_z_0 + (-1.0 * beta_z_1) + beta_z_2 + (eta * beta_z_3) + (-1.0 *
    eta * beta_z_4) + (eta * beta_z_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_z_6) + (-1.0 * (0.5 * ((3.0 * eta *
    eta) - 1.0)) * beta_z_7) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_z_8));
}

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_y_left_reconstruction(const double xi, const double eta, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_parameters *P, const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state,
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dx_4 = dg_state->dg_state_Dx_4;
  double Dx_5 = dg_state->dg_state_Dx_5;
  double Dx_6 = dg_state->dg_state_Dx_6;
  double Dx_7 = dg_state->dg_state_Dx_7;
  double Dx_8 = dg_state->dg_state_Dx_8;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dy_4 = dg_state->dg_state_Dy_4;
  double Dy_5 = dg_state->dg_state_Dy_5;
  double Dy_6 = dg_state->dg_state_Dy_6;
  double Dy_7 = dg_state->dg_state_Dy_7;
  double Dy_8 = dg_state->dg_state_Dy_8;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Dz_4 = dg_state->dg_state_Dz_4;
  double Dz_5 = dg_state->dg_state_Dz_5;
  double Dz_6 = dg_state->dg_state_Dz_6;
  double Dz_7 = dg_state->dg_state_Dz_7;
  double Dz_8 = dg_state->dg_state_Dz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double alpha_4 = dg_state->dg_state_alpha_4;
  double alpha_5 = dg_state->dg_state_alpha_5;
  double alpha_6 = dg_state->dg_state_alpha_6;
  double alpha_7 = dg_state->dg_state_alpha_7;
  double alpha_8 = dg_state->dg_state_alpha_8;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_x_4 = dg_state->dg_state_beta_x_4;
  double beta_x_5 = dg_state->dg_state_beta_x_5;
  double beta_x_6 = dg_state->dg_state_beta_x_6;
  double beta_x_7 = dg_state->dg_state_beta_x_7;
  double beta_x_8 = dg_state->dg_state_beta_x_8;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_y_4 = dg_state->dg_state_beta_y_4;
  double beta_y_5 = dg_state->dg_state_beta_y_5;
  double beta_y_6 = dg_state->dg_state_beta_y_6;
  double beta_y_7 = dg_state->dg_state_beta_y_7;
  double beta_y_8 = dg_state->dg_state_beta_y_8;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;
  double beta_z_4 = dg_state->dg_state_beta_z_4;
  double beta_z_5 = dg_state->dg_state_beta_z_5;
  double beta_z_6 = dg_state->dg_state_beta_z_6;
  double beta_z_7 = dg_state->dg_state_beta_z_7;
  double beta_z_8 = dg_state->dg_state_beta_z_8;

  left_reconstruction->dg_reconstruction_Dx = (Dx_0 + (xi * Dx_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Dx_2) + (-1.0 *
    Dx_3) + (xi * -1.0 * Dx_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * Dx_5) + Dx_6 + (xi * Dx_7) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * Dx_8));
  left_reconstruction->dg_reconstruction_Dy = (Dy_0 + (xi * Dy_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Dy_2) + (-1.0 *
    Dy_3) + (xi * -1.0 * Dy_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * Dy_5) + Dy_6 + (xi * Dy_7) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * Dy_8));
  left_reconstruction->dg_reconstruction_Dz = (Dz_0 + (xi * Dz_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Dz_2) + (-1.0 *
    Dz_3) + (xi * -1.0 * Dz_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * Dz_5) + Dz_6 + (xi * Dz_7) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * Dz_8));
  left_reconstruction->dg_reconstruction_Bx = (Bx_0 + (xi * Bx_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Bx_2) + (-1.0 *
    Bx_3) + (xi * -1.0 * Bx_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * Bx_5) + Bx_6 + (xi * Bx_7) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * Bx_8));
  left_reconstruction->dg_reconstruction_By = (By_0 + (xi * By_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * By_2) + (-1.0 *
    By_3) + (xi * -1.0 * By_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * By_5) + By_6 + (xi * By_7) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * By_8));
  left_reconstruction->dg_reconstruction_Bz = (Bz_0 + (xi * Bz_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Bz_2) + (-1.0 *
    Bz_3) + (xi * -1.0 * Bz_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * Bz_5) + Bz_6 + (xi * Bz_7) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * Bz_8));
  left_reconstruction->dg_reconstruction_alpha = (alpha_0 + (xi * alpha_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * alpha_2)
    + (-1.0 * alpha_3) + (xi * -1.0 * alpha_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * alpha_5) + alpha_6 + (xi *
    alpha_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * alpha_8));
  left_reconstruction->dg_reconstruction_beta_x = (beta_x_0 + (xi * beta_x_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    beta_x_2) + (-1.0 * beta_x_3) + (xi * -1.0 * beta_x_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * beta_x_5) +
    beta_x_6 + (xi * beta_x_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * beta_x_8));
  left_reconstruction->dg_reconstruction_beta_y = (beta_y_0 + (xi * beta_y_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    beta_y_2) + (-1.0 * beta_y_3) + (xi * -1.0 * beta_y_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * beta_y_5) +
    beta_y_6 + (xi * beta_y_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * beta_y_8));
  left_reconstruction->dg_reconstruction_beta_z = (beta_z_0 + (xi * beta_z_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    beta_z_2) + (-1.0 * beta_z_3) + (xi * -1.0 * beta_z_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * beta_z_5) +
    beta_z_6 + (xi * beta_z_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * beta_z_8));
}

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_x_right_reconstruction(const double xi, const double eta, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_parameters *P, const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state,
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dx_4 = dg_state->dg_state_Dx_4;
  double Dx_5 = dg_state->dg_state_Dx_5;
  double Dx_6 = dg_state->dg_state_Dx_6;
  double Dx_7 = dg_state->dg_state_Dx_7;
  double Dx_8 = dg_state->dg_state_Dx_8;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dy_4 = dg_state->dg_state_Dy_4;
  double Dy_5 = dg_state->dg_state_Dy_5;
  double Dy_6 = dg_state->dg_state_Dy_6;
  double Dy_7 = dg_state->dg_state_Dy_7;
  double Dy_8 = dg_state->dg_state_Dy_8;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Dz_4 = dg_state->dg_state_Dz_4;
  double Dz_5 = dg_state->dg_state_Dz_5;
  double Dz_6 = dg_state->dg_state_Dz_6;
  double Dz_7 = dg_state->dg_state_Dz_7;
  double Dz_8 = dg_state->dg_state_Dz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double alpha_4 = dg_state->dg_state_alpha_4;
  double alpha_5 = dg_state->dg_state_alpha_5;
  double alpha_6 = dg_state->dg_state_alpha_6;
  double alpha_7 = dg_state->dg_state_alpha_7;
  double alpha_8 = dg_state->dg_state_alpha_8;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_x_4 = dg_state->dg_state_beta_x_4;
  double beta_x_5 = dg_state->dg_state_beta_x_5;
  double beta_x_6 = dg_state->dg_state_beta_x_6;
  double beta_x_7 = dg_state->dg_state_beta_x_7;
  double beta_x_8 = dg_state->dg_state_beta_x_8;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_y_4 = dg_state->dg_state_beta_y_4;
  double beta_y_5 = dg_state->dg_state_beta_y_5;
  double beta_y_6 = dg_state->dg_state_beta_y_6;
  double beta_y_7 = dg_state->dg_state_beta_y_7;
  double beta_y_8 = dg_state->dg_state_beta_y_8;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;
  double beta_z_4 = dg_state->dg_state_beta_z_4;
  double beta_z_5 = dg_state->dg_state_beta_z_5;
  double beta_z_6 = dg_state->dg_state_beta_z_6;
  double beta_z_7 = dg_state->dg_state_beta_z_7;
  double beta_z_8 = dg_state->dg_state_beta_z_8;

  right_reconstruction->dg_reconstruction_Dx = (Dx_0 + Dx_1 + Dx_2 + (eta * Dx_3) + (eta * Dx_4) + (eta * Dx_5) + ((0.5
    * ((3.0 * eta * eta) - 1.0)) * Dx_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Dx_7) + ((0.5 * ((3.0 * eta * eta) -
    1.0)) * Dx_8));
  right_reconstruction->dg_reconstruction_Dy = (Dy_0 + Dy_1 + Dy_2 + (eta * Dy_3) + (eta * Dy_4) + (eta * Dy_5) + ((0.5
    * ((3.0 * eta * eta) - 1.0)) * Dy_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Dy_7) + ((0.5 * ((3.0 * eta * eta) -
    1.0)) * Dy_8));
  right_reconstruction->dg_reconstruction_Dz = (Dz_0 + Dz_1 + Dz_2 + (eta * Dz_3) + (eta * Dz_4) + (eta * Dz_5) + ((0.5
    * ((3.0 * eta * eta) - 1.0)) * Dz_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Dz_7) + ((0.5 * ((3.0 * eta * eta) -
    1.0)) * Dz_8));
  right_reconstruction->dg_reconstruction_Bx = (Bx_0 + Bx_1 + Bx_2 + (eta * Bx_3) + (eta * Bx_4) + (eta * Bx_5) + ((0.5
    * ((3.0 * eta * eta) - 1.0)) * Bx_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Bx_7) + ((0.5 * ((3.0 * eta * eta) -
    1.0)) * Bx_8));
  right_reconstruction->dg_reconstruction_By = (By_0 + By_1 + By_2 + (eta * By_3) + (eta * By_4) + (eta * By_5) + ((0.5
    * ((3.0 * eta * eta) - 1.0)) * By_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * By_7) + ((0.5 * ((3.0 * eta * eta) -
    1.0)) * By_8));
  right_reconstruction->dg_reconstruction_Bz = (Bz_0 + Bz_1 + Bz_2 + (eta * Bz_3) + (eta * Bz_4) + (eta * Bz_5) + ((0.5
    * ((3.0 * eta * eta) - 1.0)) * Bz_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * Bz_7) + ((0.5 * ((3.0 * eta * eta) -
    1.0)) * Bz_8));
  right_reconstruction->dg_reconstruction_alpha = (alpha_0 + alpha_1 + alpha_2 + (eta * alpha_3) + (eta * alpha_4) +
    (eta * alpha_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * alpha_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * alpha_7) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * alpha_8));
  right_reconstruction->dg_reconstruction_beta_x = (beta_x_0 + beta_x_1 + beta_x_2 + (eta * beta_x_3) + (eta * beta_x_4)
    + (eta * beta_x_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_x_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_x_7)
    + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_x_8));
  right_reconstruction->dg_reconstruction_beta_y = (beta_y_0 + beta_y_1 + beta_y_2 + (eta * beta_y_3) + (eta * beta_y_4)
    + (eta * beta_y_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_y_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_y_7)
    + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_y_8));
  right_reconstruction->dg_reconstruction_beta_z = (beta_z_0 + beta_z_1 + beta_z_2 + (eta * beta_z_3) + (eta * beta_z_4)
    + (eta * beta_z_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_z_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_z_7)
    + ((0.5 * ((3.0 * eta * eta) - 1.0)) * beta_z_8));
}

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_y_right_reconstruction(const double xi, const double eta, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_parameters *P, const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state,
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dx_4 = dg_state->dg_state_Dx_4;
  double Dx_5 = dg_state->dg_state_Dx_5;
  double Dx_6 = dg_state->dg_state_Dx_6;
  double Dx_7 = dg_state->dg_state_Dx_7;
  double Dx_8 = dg_state->dg_state_Dx_8;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dy_4 = dg_state->dg_state_Dy_4;
  double Dy_5 = dg_state->dg_state_Dy_5;
  double Dy_6 = dg_state->dg_state_Dy_6;
  double Dy_7 = dg_state->dg_state_Dy_7;
  double Dy_8 = dg_state->dg_state_Dy_8;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Dz_4 = dg_state->dg_state_Dz_4;
  double Dz_5 = dg_state->dg_state_Dz_5;
  double Dz_6 = dg_state->dg_state_Dz_6;
  double Dz_7 = dg_state->dg_state_Dz_7;
  double Dz_8 = dg_state->dg_state_Dz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double alpha_4 = dg_state->dg_state_alpha_4;
  double alpha_5 = dg_state->dg_state_alpha_5;
  double alpha_6 = dg_state->dg_state_alpha_6;
  double alpha_7 = dg_state->dg_state_alpha_7;
  double alpha_8 = dg_state->dg_state_alpha_8;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_x_4 = dg_state->dg_state_beta_x_4;
  double beta_x_5 = dg_state->dg_state_beta_x_5;
  double beta_x_6 = dg_state->dg_state_beta_x_6;
  double beta_x_7 = dg_state->dg_state_beta_x_7;
  double beta_x_8 = dg_state->dg_state_beta_x_8;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_y_4 = dg_state->dg_state_beta_y_4;
  double beta_y_5 = dg_state->dg_state_beta_y_5;
  double beta_y_6 = dg_state->dg_state_beta_y_6;
  double beta_y_7 = dg_state->dg_state_beta_y_7;
  double beta_y_8 = dg_state->dg_state_beta_y_8;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;
  double beta_z_4 = dg_state->dg_state_beta_z_4;
  double beta_z_5 = dg_state->dg_state_beta_z_5;
  double beta_z_6 = dg_state->dg_state_beta_z_6;
  double beta_z_7 = dg_state->dg_state_beta_z_7;
  double beta_z_8 = dg_state->dg_state_beta_z_8;

  right_reconstruction->dg_reconstruction_Dx = (Dx_0 + (xi * Dx_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Dx_2) + Dx_3 +
    (xi * Dx_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Dx_5) + Dx_6 + (xi * Dx_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    Dx_8));
  right_reconstruction->dg_reconstruction_Dy = (Dy_0 + (xi * Dy_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Dy_2) + Dy_3 +
    (xi * Dy_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Dy_5) + Dy_6 + (xi * Dy_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    Dy_8));
  right_reconstruction->dg_reconstruction_Dz = (Dz_0 + (xi * Dz_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Dz_2) + Dz_3 +
    (xi * Dz_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Dz_5) + Dz_6 + (xi * Dz_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    Dz_8));
  right_reconstruction->dg_reconstruction_Bx = (Bx_0 + (xi * Bx_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Bx_2) + Bx_3 +
    (xi * Bx_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Bx_5) + Bx_6 + (xi * Bx_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    Bx_8));
  right_reconstruction->dg_reconstruction_By = (By_0 + (xi * By_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * By_2) + By_3 +
    (xi * By_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * By_5) + By_6 + (xi * By_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    By_8));
  right_reconstruction->dg_reconstruction_Bz = (Bz_0 + (xi * Bz_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Bz_2) + Bz_3 +
    (xi * Bz_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * Bz_5) + Bz_6 + (xi * Bz_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    Bz_8));
  right_reconstruction->dg_reconstruction_alpha = (alpha_0 + (xi * alpha_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    alpha_2) + alpha_3 + (xi * alpha_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * alpha_5) + alpha_6 + (xi * alpha_7) + ((0.5
    * ((3.0 * xi * xi) - 1.0)) * alpha_8));
  right_reconstruction->dg_reconstruction_beta_x = (beta_x_0 + (xi * beta_x_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    beta_x_2) + beta_x_3 + (xi * beta_x_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * beta_x_5) + beta_x_6 + (xi * beta_x_7) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * beta_x_8));
  right_reconstruction->dg_reconstruction_beta_y = (beta_y_0 + (xi * beta_y_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    beta_y_2) + beta_y_3 + (xi * beta_y_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * beta_y_5) + beta_y_6 + (xi * beta_y_7) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * beta_y_8));
  right_reconstruction->dg_reconstruction_beta_z = (beta_z_0 + (xi * beta_z_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) *
    beta_z_2) + beta_z_3 + (xi * beta_z_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * beta_z_5) + beta_z_6 + (xi * beta_z_7) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * beta_z_8));
}

static inline gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction_2D
create_left_reconstruction()
{
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_y_left_reconstruction;

  return left_reconstruction;
}

static inline gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction_2D
create_right_reconstruction()
{
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_y_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_Dx_0;
  double dg_volume_integral_Dx_1;
  double dg_volume_integral_Dx_2;
  double dg_volume_integral_Dx_3;
  double dg_volume_integral_Dx_4;
  double dg_volume_integral_Dx_5;
  double dg_volume_integral_Dx_6;
  double dg_volume_integral_Dx_7;
  double dg_volume_integral_Dx_8;
  double dg_volume_integral_Dy_0;
  double dg_volume_integral_Dy_1;
  double dg_volume_integral_Dy_2;
  double dg_volume_integral_Dy_3;
  double dg_volume_integral_Dy_4;
  double dg_volume_integral_Dy_5;
  double dg_volume_integral_Dy_6;
  double dg_volume_integral_Dy_7;
  double dg_volume_integral_Dy_8;
  double dg_volume_integral_Dz_0;
  double dg_volume_integral_Dz_1;
  double dg_volume_integral_Dz_2;
  double dg_volume_integral_Dz_3;
  double dg_volume_integral_Dz_4;
  double dg_volume_integral_Dz_5;
  double dg_volume_integral_Dz_6;
  double dg_volume_integral_Dz_7;
  double dg_volume_integral_Dz_8;
  double dg_volume_integral_Bx_0;
  double dg_volume_integral_Bx_1;
  double dg_volume_integral_Bx_2;
  double dg_volume_integral_Bx_3;
  double dg_volume_integral_Bx_4;
  double dg_volume_integral_Bx_5;
  double dg_volume_integral_Bx_6;
  double dg_volume_integral_Bx_7;
  double dg_volume_integral_Bx_8;
  double dg_volume_integral_By_0;
  double dg_volume_integral_By_1;
  double dg_volume_integral_By_2;
  double dg_volume_integral_By_3;
  double dg_volume_integral_By_4;
  double dg_volume_integral_By_5;
  double dg_volume_integral_By_6;
  double dg_volume_integral_By_7;
  double dg_volume_integral_By_8;
  double dg_volume_integral_Bz_0;
  double dg_volume_integral_Bz_1;
  double dg_volume_integral_Bz_2;
  double dg_volume_integral_Bz_3;
  double dg_volume_integral_Bz_4;
  double dg_volume_integral_Bz_5;
  double dg_volume_integral_Bz_6;
  double dg_volume_integral_Bz_7;
  double dg_volume_integral_Bz_8;
  double dg_volume_integral_alpha_0;
  double dg_volume_integral_alpha_1;
  double dg_volume_integral_alpha_2;
  double dg_volume_integral_alpha_3;
  double dg_volume_integral_alpha_4;
  double dg_volume_integral_alpha_5;
  double dg_volume_integral_alpha_6;
  double dg_volume_integral_alpha_7;
  double dg_volume_integral_alpha_8;
  double dg_volume_integral_beta_x_0;
  double dg_volume_integral_beta_x_1;
  double dg_volume_integral_beta_x_2;
  double dg_volume_integral_beta_x_3;
  double dg_volume_integral_beta_x_4;
  double dg_volume_integral_beta_x_5;
  double dg_volume_integral_beta_x_6;
  double dg_volume_integral_beta_x_7;
  double dg_volume_integral_beta_x_8;
  double dg_volume_integral_beta_y_0;
  double dg_volume_integral_beta_y_1;
  double dg_volume_integral_beta_y_2;
  double dg_volume_integral_beta_y_3;
  double dg_volume_integral_beta_y_4;
  double dg_volume_integral_beta_y_5;
  double dg_volume_integral_beta_y_6;
  double dg_volume_integral_beta_y_7;
  double dg_volume_integral_beta_y_8;
  double dg_volume_integral_beta_z_0;
  double dg_volume_integral_beta_z_1;
  double dg_volume_integral_beta_z_2;
  double dg_volume_integral_beta_z_3;
  double dg_volume_integral_beta_z_4;
  double dg_volume_integral_beta_z_5;
  double dg_volume_integral_beta_z_6;
  double dg_volume_integral_beta_z_7;
  double dg_volume_integral_beta_z_8;
} gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_volume_integral;

typedef struct {
  void (*x_volume_integral)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_volume_integral *volume_integral);
  void (*y_volume_integral)(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
    const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_volume_integral *volume_integral);
} gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_volume_integrals_2D;

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_x_volume_integral(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dx_4 = dg_state->dg_state_Dx_4;
  double Dx_5 = dg_state->dg_state_Dx_5;
  double Dx_6 = dg_state->dg_state_Dx_6;
  double Dx_7 = dg_state->dg_state_Dx_7;
  double Dx_8 = dg_state->dg_state_Dx_8;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dy_4 = dg_state->dg_state_Dy_4;
  double Dy_5 = dg_state->dg_state_Dy_5;
  double Dy_6 = dg_state->dg_state_Dy_6;
  double Dy_7 = dg_state->dg_state_Dy_7;
  double Dy_8 = dg_state->dg_state_Dy_8;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Dz_4 = dg_state->dg_state_Dz_4;
  double Dz_5 = dg_state->dg_state_Dz_5;
  double Dz_6 = dg_state->dg_state_Dz_6;
  double Dz_7 = dg_state->dg_state_Dz_7;
  double Dz_8 = dg_state->dg_state_Dz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double alpha_4 = dg_state->dg_state_alpha_4;
  double alpha_5 = dg_state->dg_state_alpha_5;
  double alpha_6 = dg_state->dg_state_alpha_6;
  double alpha_7 = dg_state->dg_state_alpha_7;
  double alpha_8 = dg_state->dg_state_alpha_8;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_x_4 = dg_state->dg_state_beta_x_4;
  double beta_x_5 = dg_state->dg_state_beta_x_5;
  double beta_x_6 = dg_state->dg_state_beta_x_6;
  double beta_x_7 = dg_state->dg_state_beta_x_7;
  double beta_x_8 = dg_state->dg_state_beta_x_8;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_y_4 = dg_state->dg_state_beta_y_4;
  double beta_y_5 = dg_state->dg_state_beta_y_5;
  double beta_y_6 = dg_state->dg_state_beta_y_6;
  double beta_y_7 = dg_state->dg_state_beta_y_7;
  double beta_y_8 = dg_state->dg_state_beta_y_8;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;
  double beta_z_4 = dg_state->dg_state_beta_z_4;
  double beta_z_5 = dg_state->dg_state_beta_z_5;
  double beta_z_6 = dg_state->dg_state_beta_z_6;
  double beta_z_7 = dg_state->dg_state_beta_z_7;
  double beta_z_8 = dg_state->dg_state_beta_z_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = (c * c);
  double expr3 = sqrt((3.0 / 5.0));
  double expr4 = -(expr3);
  double expr5 = (expr4 * alpha_1);
  double expr6 = (0.4 * alpha_2);
  double expr7 = (expr4 * alpha_3);
  double expr8 = (0.4 * expr4 * alpha_5);
  double expr9 = (0.4 * alpha_6);
  double expr10 = (expr4 * 0.4 * alpha_7);
  double expr11 = (0.4 * 0.4 * alpha_8);
  double expr12 = (alpha_0 + expr5 + expr6 + expr7 + (expr4 * expr4 * alpha_4) + expr8 + expr9 + expr10 + expr11);
  double expr13 = (expr4 * Bz_1);
  double expr14 = (0.4 * Bz_2);
  double expr15 = (expr4 * Bz_3);
  double expr16 = (0.4 * expr4 * Bz_5);
  double expr17 = (0.4 * Bz_6);
  double expr18 = (expr4 * 0.4 * Bz_7);
  double expr19 = (0.4 * 0.4 * Bz_8);
  double expr20 = (Bz_0 + expr13 + expr14 + expr15 + (expr4 * expr4 * Bz_4) + expr16 + expr17 + expr18 + expr19);
  double expr21 = (expr4 * beta_x_1);
  double expr22 = (0.4 * beta_x_2);
  double expr23 = (expr4 * beta_x_3);
  double expr24 = (0.4 * expr4 * beta_x_5);
  double expr25 = (0.4 * beta_x_6);
  double expr26 = (expr4 * 0.4 * beta_x_7);
  double expr27 = (0.4 * 0.4 * beta_x_8);
  double expr28 = (beta_x_0 + expr21 + expr22 + expr23 + (expr4 * expr4 * beta_x_4) + expr24 + expr25 + expr26 +
    expr27);
  double expr29 = (expr4 * Dy_1);
  double expr30 = (0.4 * Dy_2);
  double expr31 = (expr4 * Dy_3);
  double expr32 = (0.4 * expr4 * Dy_5);
  double expr33 = (0.4 * Dy_6);
  double expr34 = (expr4 * 0.4 * Dy_7);
  double expr35 = (0.4 * 0.4 * Dy_8);
  double expr36 = (Dy_0 + expr29 + expr30 + expr31 + (expr4 * expr4 * Dy_4) + expr32 + expr33 + expr34 + expr35);
  double expr37 = (expr4 * beta_y_1);
  double expr38 = (0.4 * beta_y_2);
  double expr39 = (expr4 * beta_y_3);
  double expr40 = (0.4 * expr4 * beta_y_5);
  double expr41 = (0.4 * beta_y_6);
  double expr42 = (expr4 * 0.4 * beta_y_7);
  double expr43 = (0.4 * 0.4 * beta_y_8);
  double expr44 = (beta_y_0 + expr37 + expr38 + expr39 + (expr4 * expr4 * beta_y_4) + expr40 + expr41 + expr42 +
    expr43);
  double expr45 = (expr4 * Dx_1);
  double expr46 = (0.4 * Dx_2);
  double expr47 = (expr4 * Dx_3);
  double expr48 = (0.4 * expr4 * Dx_5);
  double expr49 = (0.4 * Dx_6);
  double expr50 = (expr4 * 0.4 * Dx_7);
  double expr51 = (0.4 * 0.4 * Dx_8);
  double expr52 = (Dx_0 + expr45 + expr46 + expr47 + (expr4 * expr4 * Dx_4) + expr48 + expr49 + expr50 + expr51);
  double expr53 = (expr2 * ((expr12 * expr20) - ((expr28 * expr36) - (expr44 * expr52))));
  double expr54 = (8.0 / 9.0);
  double expr55 = (-0.5 * alpha_2);
  double expr56 = (-0.5 * 0.4 * alpha_8);
  double expr57 = (alpha_0 + expr55 + expr7 + (-0.5 * expr4 * alpha_5) + expr9 + expr56);
  double expr58 = (-0.5 * Bz_2);
  double expr59 = (-0.5 * 0.4 * Bz_8);
  double expr60 = (Bz_0 + expr58 + expr15 + (-0.5 * expr4 * Bz_5) + expr17 + expr59);
  double expr61 = (-0.5 * beta_x_2);
  double expr62 = (-0.5 * 0.4 * beta_x_8);
  double expr63 = (beta_x_0 + expr61 + expr23 + (-0.5 * expr4 * beta_x_5) + expr25 + expr62);
  double expr64 = (-0.5 * Dy_2);
  double expr65 = (-0.5 * 0.4 * Dy_8);
  double expr66 = (Dy_0 + expr64 + expr31 + (-0.5 * expr4 * Dy_5) + expr33 + expr65);
  double expr67 = (-0.5 * beta_y_2);
  double expr68 = (-0.5 * 0.4 * beta_y_8);
  double expr69 = (beta_y_0 + expr67 + expr39 + (-0.5 * expr4 * beta_y_5) + expr41 + expr68);
  double expr70 = (-0.5 * Dx_2);
  double expr71 = (-0.5 * 0.4 * Dx_8);
  double expr72 = (Dx_0 + expr70 + expr47 + (-0.5 * expr4 * Dx_5) + expr49 + expr71);
  double expr73 = (expr2 * ((expr57 * expr60) - ((expr63 * expr66) - (expr69 * expr72))));
  double expr74 = (expr3 * alpha_1);
  double expr75 = (expr3 * 0.4 * alpha_7);
  double expr76 = (alpha_0 + expr74 + expr6 + expr7 + (expr3 * expr4 * alpha_4) + expr8 + expr9 + expr75 + expr11);
  double expr77 = (expr3 * Bz_1);
  double expr78 = (expr3 * 0.4 * Bz_7);
  double expr79 = (Bz_0 + expr77 + expr14 + expr15 + (expr3 * expr4 * Bz_4) + expr16 + expr17 + expr78 + expr19);
  double expr80 = (expr3 * beta_x_1);
  double expr81 = (expr3 * 0.4 * beta_x_7);
  double expr82 = (beta_x_0 + expr80 + expr22 + expr23 + (expr3 * expr4 * beta_x_4) + expr24 + expr25 + expr81 +
    expr27);
  double expr83 = (expr3 * Dy_1);
  double expr84 = (expr3 * 0.4 * Dy_7);
  double expr85 = (Dy_0 + expr83 + expr30 + expr31 + (expr3 * expr4 * Dy_4) + expr32 + expr33 + expr84 + expr35);
  double expr86 = (expr3 * beta_y_1);
  double expr87 = (expr3 * 0.4 * beta_y_7);
  double expr88 = (beta_y_0 + expr86 + expr38 + expr39 + (expr3 * expr4 * beta_y_4) + expr40 + expr41 + expr87 +
    expr43);
  double expr89 = (expr3 * Dx_1);
  double expr90 = (expr3 * 0.4 * Dx_7);
  double expr91 = (Dx_0 + expr89 + expr46 + expr47 + (expr3 * expr4 * Dx_4) + expr48 + expr49 + expr90 + expr51);
  double expr92 = (expr2 * ((expr76 * expr79) - ((expr82 * expr85) - (expr88 * expr91))));
  double expr93 = (-0.5 * alpha_6);
  double expr94 = (0.4 * -0.5 * alpha_8);
  double expr95 = (alpha_0 + expr5 + expr6 + expr93 + (expr4 * -0.5 * alpha_7) + expr94);
  double expr96 = (-0.5 * Bz_6);
  double expr97 = (0.4 * -0.5 * Bz_8);
  double expr98 = (Bz_0 + expr13 + expr14 + expr96 + (expr4 * -0.5 * Bz_7) + expr97);
  double expr99 = (-0.5 * beta_x_6);
  double expr100 = (0.4 * -0.5 * beta_x_8);
  double expr101 = (beta_x_0 + expr21 + expr22 + expr99 + (expr4 * -0.5 * beta_x_7) + expr100);
  double expr102 = (-0.5 * Dy_6);
  double expr103 = (0.4 * -0.5 * Dy_8);
  double expr104 = (Dy_0 + expr29 + expr30 + expr102 + (expr4 * -0.5 * Dy_7) + expr103);
  double expr105 = (-0.5 * beta_y_6);
  double expr106 = (0.4 * -0.5 * beta_y_8);
  double expr107 = (beta_y_0 + expr37 + expr38 + expr105 + (expr4 * -0.5 * beta_y_7) + expr106);
  double expr108 = (-0.5 * Dx_6);
  double expr109 = (0.4 * -0.5 * Dx_8);
  double expr110 = (Dx_0 + expr45 + expr46 + expr108 + (expr4 * -0.5 * Dx_7) + expr109);
  double expr111 = (expr2 * ((expr95 * expr98) - ((expr101 * expr104) - (expr107 * expr110))));
  double expr112 = (alpha_0 + expr55 + expr93 + (-0.5 * -0.5 * alpha_8));
  double expr113 = (Bz_0 + expr58 + expr96 + (-0.5 * -0.5 * Bz_8));
  double expr114 = (beta_x_0 + expr61 + expr99 + (-0.5 * -0.5 * beta_x_8));
  double expr115 = (Dy_0 + expr64 + expr102 + (-0.5 * -0.5 * Dy_8));
  double expr116 = (beta_y_0 + expr67 + expr105 + (-0.5 * -0.5 * beta_y_8));
  double expr117 = (Dx_0 + expr70 + expr108 + (-0.5 * -0.5 * Dx_8));
  double expr118 = (expr2 * ((expr112 * expr113) - ((expr114 * expr115) - (expr116 * expr117))));
  double expr119 = (alpha_0 + expr74 + expr6 + expr93 + (expr3 * -0.5 * alpha_7) + expr94);
  double expr120 = (Bz_0 + expr77 + expr14 + expr96 + (expr3 * -0.5 * Bz_7) + expr97);
  double expr121 = (beta_x_0 + expr80 + expr22 + expr99 + (expr3 * -0.5 * beta_x_7) + expr100);
  double expr122 = (Dy_0 + expr83 + expr30 + expr102 + (expr3 * -0.5 * Dy_7) + expr103);
  double expr123 = (beta_y_0 + expr86 + expr38 + expr105 + (expr3 * -0.5 * beta_y_7) + expr106);
  double expr124 = (Dx_0 + expr89 + expr46 + expr108 + (expr3 * -0.5 * Dx_7) + expr109);
  double expr125 = (expr2 * ((expr119 * expr120) - ((expr121 * expr122) - (expr123 * expr124))));
  double expr126 = (expr3 * alpha_3);
  double expr127 = (0.4 * expr3 * alpha_5);
  double expr128 = (alpha_0 + expr5 + expr6 + expr126 + (expr4 * expr3 * alpha_4) + expr127 + expr9 + expr10 + expr11);
  double expr129 = (expr3 * Bz_3);
  double expr130 = (0.4 * expr3 * Bz_5);
  double expr131 = (Bz_0 + expr13 + expr14 + expr129 + (expr4 * expr3 * Bz_4) + expr130 + expr17 + expr18 + expr19);
  double expr132 = (expr3 * beta_x_3);
  double expr133 = (0.4 * expr3 * beta_x_5);
  double expr134 = (beta_x_0 + expr21 + expr22 + expr132 + (expr4 * expr3 * beta_x_4) + expr133 + expr25 + expr26 +
    expr27);
  double expr135 = (expr3 * Dy_3);
  double expr136 = (0.4 * expr3 * Dy_5);
  double expr137 = (Dy_0 + expr29 + expr30 + expr135 + (expr4 * expr3 * Dy_4) + expr136 + expr33 + expr34 + expr35);
  double expr138 = (expr3 * beta_y_3);
  double expr139 = (0.4 * expr3 * beta_y_5);
  double expr140 = (beta_y_0 + expr37 + expr38 + expr138 + (expr4 * expr3 * beta_y_4) + expr139 + expr41 + expr42 +
    expr43);
  double expr141 = (expr3 * Dx_3);
  double expr142 = (0.4 * expr3 * Dx_5);
  double expr143 = (Dx_0 + expr45 + expr46 + expr141 + (expr4 * expr3 * Dx_4) + expr142 + expr49 + expr50 + expr51);
  double expr144 = (expr2 * ((expr128 * expr131) - ((expr134 * expr137) - (expr140 * expr143))));
  double expr145 = (alpha_0 + expr55 + expr126 + (-0.5 * expr3 * alpha_5) + expr9 + expr56);
  double expr146 = (Bz_0 + expr58 + expr129 + (-0.5 * expr3 * Bz_5) + expr17 + expr59);
  double expr147 = (beta_x_0 + expr61 + expr132 + (-0.5 * expr3 * beta_x_5) + expr25 + expr62);
  double expr148 = (Dy_0 + expr64 + expr135 + (-0.5 * expr3 * Dy_5) + expr33 + expr65);
  double expr149 = (beta_y_0 + expr67 + expr138 + (-0.5 * expr3 * beta_y_5) + expr41 + expr68);
  double expr150 = (Dx_0 + expr70 + expr141 + (-0.5 * expr3 * Dx_5) + expr49 + expr71);
  double expr151 = (expr2 * ((expr145 * expr146) - ((expr147 * expr148) - (expr149 * expr150))));
  double expr152 = (alpha_0 + expr74 + expr6 + expr126 + (expr3 * expr3 * alpha_4) + expr127 + expr9 + expr75 + expr11);
  double expr153 = (Bz_0 + expr77 + expr14 + expr129 + (expr3 * expr3 * Bz_4) + expr130 + expr17 + expr78 + expr19);
  double expr154 = (beta_x_0 + expr80 + expr22 + expr132 + (expr3 * expr3 * beta_x_4) + expr133 + expr25 + expr81 +
    expr27);
  double expr155 = (Dy_0 + expr83 + expr30 + expr135 + (expr3 * expr3 * Dy_4) + expr136 + expr33 + expr84 + expr35);
  double expr156 = (beta_y_0 + expr86 + expr38 + expr138 + (expr3 * expr3 * beta_y_4) + expr139 + expr41 + expr87 +
    expr43);
  double expr157 = (Dx_0 + expr89 + expr46 + expr141 + (expr3 * expr3 * Dx_4) + expr142 + expr49 + expr90 + expr51);
  double expr158 = (expr2 * ((expr152 * expr153) - ((expr154 * expr155) - (expr156 * expr157))));
  double expr159 = (expr4 * By_1);
  double expr160 = (0.4 * By_2);
  double expr161 = (expr4 * By_3);
  double expr162 = (0.4 * expr4 * By_5);
  double expr163 = (0.4 * By_6);
  double expr164 = (expr4 * 0.4 * By_7);
  double expr165 = (0.4 * 0.4 * By_8);
  double expr166 = (By_0 + expr159 + expr160 + expr161 + (expr4 * expr4 * By_4) + expr162 + expr163 + expr164 +
    expr165);
  double expr167 = (expr4 * Dz_1);
  double expr168 = (0.4 * Dz_2);
  double expr169 = (expr4 * Dz_3);
  double expr170 = (0.4 * expr4 * Dz_5);
  double expr171 = (0.4 * Dz_6);
  double expr172 = (expr4 * 0.4 * Dz_7);
  double expr173 = (0.4 * 0.4 * Dz_8);
  double expr174 = (Dz_0 + expr167 + expr168 + expr169 + (expr4 * expr4 * Dz_4) + expr170 + expr171 + expr172 +
    expr173);
  double expr175 = (expr4 * beta_z_1);
  double expr176 = (0.4 * beta_z_2);
  double expr177 = (expr4 * beta_z_3);
  double expr178 = (0.4 * expr4 * beta_z_5);
  double expr179 = (0.4 * beta_z_6);
  double expr180 = (expr4 * 0.4 * beta_z_7);
  double expr181 = (0.4 * 0.4 * beta_z_8);
  double expr182 = (beta_z_0 + expr175 + expr176 + expr177 + (expr4 * expr4 * beta_z_4) + expr178 + expr179 + expr180 +
    expr181);
  double expr183 = -((expr2 * ((expr12 * expr166) + ((expr28 * expr174) - (expr182 * expr52)))));
  double expr184 = (-0.5 * By_2);
  double expr185 = (-0.5 * 0.4 * By_8);
  double expr186 = (By_0 + expr184 + expr161 + (-0.5 * expr4 * By_5) + expr163 + expr185);
  double expr187 = (-0.5 * Dz_2);
  double expr188 = (-0.5 * 0.4 * Dz_8);
  double expr189 = (Dz_0 + expr187 + expr169 + (-0.5 * expr4 * Dz_5) + expr171 + expr188);
  double expr190 = (-0.5 * beta_z_2);
  double expr191 = (-0.5 * 0.4 * beta_z_8);
  double expr192 = (beta_z_0 + expr190 + expr177 + (-0.5 * expr4 * beta_z_5) + expr179 + expr191);
  double expr193 = -((expr2 * ((expr57 * expr186) + ((expr63 * expr189) - (expr192 * expr72)))));
  double expr194 = (expr3 * By_1);
  double expr195 = (expr3 * 0.4 * By_7);
  double expr196 = (By_0 + expr194 + expr160 + expr161 + (expr3 * expr4 * By_4) + expr162 + expr163 + expr195 +
    expr165);
  double expr197 = (expr3 * Dz_1);
  double expr198 = (expr3 * 0.4 * Dz_7);
  double expr199 = (Dz_0 + expr197 + expr168 + expr169 + (expr3 * expr4 * Dz_4) + expr170 + expr171 + expr198 +
    expr173);
  double expr200 = (expr3 * beta_z_1);
  double expr201 = (expr3 * 0.4 * beta_z_7);
  double expr202 = (beta_z_0 + expr200 + expr176 + expr177 + (expr3 * expr4 * beta_z_4) + expr178 + expr179 + expr201 +
    expr181);
  double expr203 = -((expr2 * ((expr76 * expr196) + ((expr82 * expr199) - (expr202 * expr91)))));
  double expr204 = (-0.5 * By_6);
  double expr205 = (0.4 * -0.5 * By_8);
  double expr206 = (By_0 + expr159 + expr160 + expr204 + (expr4 * -0.5 * By_7) + expr205);
  double expr207 = (-0.5 * Dz_6);
  double expr208 = (0.4 * -0.5 * Dz_8);
  double expr209 = (Dz_0 + expr167 + expr168 + expr207 + (expr4 * -0.5 * Dz_7) + expr208);
  double expr210 = (-0.5 * beta_z_6);
  double expr211 = (0.4 * -0.5 * beta_z_8);
  double expr212 = (beta_z_0 + expr175 + expr176 + expr210 + (expr4 * -0.5 * beta_z_7) + expr211);
  double expr213 = -((expr2 * ((expr95 * expr206) + ((expr101 * expr209) - (expr212 * expr110)))));
  double expr214 = (By_0 + expr184 + expr204 + (-0.5 * -0.5 * By_8));
  double expr215 = (Dz_0 + expr187 + expr207 + (-0.5 * -0.5 * Dz_8));
  double expr216 = (beta_z_0 + expr190 + expr210 + (-0.5 * -0.5 * beta_z_8));
  double expr217 = -((expr2 * ((expr112 * expr214) + ((expr114 * expr215) - (expr216 * expr117)))));
  double expr218 = (By_0 + expr194 + expr160 + expr204 + (expr3 * -0.5 * By_7) + expr205);
  double expr219 = (Dz_0 + expr197 + expr168 + expr207 + (expr3 * -0.5 * Dz_7) + expr208);
  double expr220 = (beta_z_0 + expr200 + expr176 + expr210 + (expr3 * -0.5 * beta_z_7) + expr211);
  double expr221 = -((expr2 * ((expr119 * expr218) + ((expr121 * expr219) - (expr220 * expr124)))));
  double expr222 = (expr3 * By_3);
  double expr223 = (0.4 * expr3 * By_5);
  double expr224 = (By_0 + expr159 + expr160 + expr222 + (expr4 * expr3 * By_4) + expr223 + expr163 + expr164 +
    expr165);
  double expr225 = (expr3 * Dz_3);
  double expr226 = (0.4 * expr3 * Dz_5);
  double expr227 = (Dz_0 + expr167 + expr168 + expr225 + (expr4 * expr3 * Dz_4) + expr226 + expr171 + expr172 +
    expr173);
  double expr228 = (expr3 * beta_z_3);
  double expr229 = (0.4 * expr3 * beta_z_5);
  double expr230 = (beta_z_0 + expr175 + expr176 + expr228 + (expr4 * expr3 * beta_z_4) + expr229 + expr179 + expr180 +
    expr181);
  double expr231 = -((expr2 * ((expr128 * expr224) + ((expr134 * expr227) - (expr230 * expr143)))));
  double expr232 = (By_0 + expr184 + expr222 + (-0.5 * expr3 * By_5) + expr163 + expr185);
  double expr233 = (Dz_0 + expr187 + expr225 + (-0.5 * expr3 * Dz_5) + expr171 + expr188);
  double expr234 = (beta_z_0 + expr190 + expr228 + (-0.5 * expr3 * beta_z_5) + expr179 + expr191);
  double expr235 = -((expr2 * ((expr145 * expr232) + ((expr147 * expr233) - (expr234 * expr150)))));
  double expr236 = (By_0 + expr194 + expr160 + expr222 + (expr3 * expr3 * By_4) + expr223 + expr163 + expr195 +
    expr165);
  double expr237 = (Dz_0 + expr197 + expr168 + expr225 + (expr3 * expr3 * Dz_4) + expr226 + expr171 + expr198 +
    expr173);
  double expr238 = (beta_z_0 + expr200 + expr176 + expr228 + (expr3 * expr3 * beta_z_4) + expr229 + expr179 + expr201 +
    expr181);
  double expr239 = -((expr2 * ((expr152 * expr236) + ((expr154 * expr237) - (expr238 * expr157)))));
  double expr240 = (expr4 * Bx_1);
  double expr241 = (0.4 * Bx_2);
  double expr242 = (expr4 * Bx_3);
  double expr243 = (0.4 * expr4 * Bx_5);
  double expr244 = (0.4 * Bx_6);
  double expr245 = (expr4 * 0.4 * Bx_7);
  double expr246 = (0.4 * 0.4 * Bx_8);
  double expr247 = (Bx_0 + expr240 + expr241 + expr242 + (expr4 * expr4 * Bx_4) + expr243 + expr244 + expr245 +
    expr246);
  double expr248 = ((expr12 * expr174) + ((expr28 * expr166) - (expr44 * expr247)));
  double expr249 = -(expr248);
  double expr250 = (-0.5 * Bx_2);
  double expr251 = (-0.5 * 0.4 * Bx_8);
  double expr252 = (Bx_0 + expr250 + expr242 + (-0.5 * expr4 * Bx_5) + expr244 + expr251);
  double expr253 = ((expr57 * expr189) + ((expr63 * expr186) - (expr69 * expr252)));
  double expr254 = -(expr253);
  double expr255 = (expr3 * Bx_1);
  double expr256 = (expr3 * 0.4 * Bx_7);
  double expr257 = (Bx_0 + expr255 + expr241 + expr242 + (expr3 * expr4 * Bx_4) + expr243 + expr244 + expr256 +
    expr246);
  double expr258 = ((expr76 * expr199) + ((expr82 * expr196) - (expr88 * expr257)));
  double expr259 = -(expr258);
  double expr260 = (-0.5 * Bx_6);
  double expr261 = (0.4 * -0.5 * Bx_8);
  double expr262 = (Bx_0 + expr240 + expr241 + expr260 + (expr4 * -0.5 * Bx_7) + expr261);
  double expr263 = ((expr95 * expr209) + ((expr101 * expr206) - (expr107 * expr262)));
  double expr264 = -(expr263);
  double expr265 = (Bx_0 + expr250 + expr260 + (-0.5 * -0.5 * Bx_8));
  double expr266 = ((expr112 * expr215) + ((expr114 * expr214) - (expr116 * expr265)));
  double expr267 = -(expr266);
  double expr268 = (Bx_0 + expr255 + expr241 + expr260 + (expr3 * -0.5 * Bx_7) + expr261);
  double expr269 = ((expr119 * expr219) + ((expr121 * expr218) - (expr123 * expr268)));
  double expr270 = -(expr269);
  double expr271 = (expr3 * Bx_3);
  double expr272 = (0.4 * expr3 * Bx_5);
  double expr273 = (Bx_0 + expr240 + expr241 + expr271 + (expr4 * expr3 * Bx_4) + expr272 + expr244 + expr245 +
    expr246);
  double expr274 = ((expr128 * expr227) + ((expr134 * expr224) - (expr140 * expr273)));
  double expr275 = -(expr274);
  double expr276 = (Bx_0 + expr250 + expr271 + (-0.5 * expr3 * Bx_5) + expr244 + expr251);
  double expr277 = ((expr145 * expr233) + ((expr147 * expr232) - (expr149 * expr276)));
  double expr278 = -(expr277);
  double expr279 = (Bx_0 + expr255 + expr241 + expr271 + (expr3 * expr3 * Bx_4) + expr272 + expr244 + expr256 +
    expr246);
  double expr280 = ((expr152 * expr237) + ((expr154 * expr236) - (expr156 * expr279)));
  double expr281 = -(expr280);
  double expr282 = ((expr12 * expr36) - ((expr28 * expr20) - (expr182 * expr247)));
  double expr283 = ((expr57 * expr66) - ((expr63 * expr60) - (expr192 * expr252)));
  double expr284 = ((expr76 * expr85) - ((expr82 * expr79) - (expr202 * expr257)));
  double expr285 = ((expr95 * expr104) - ((expr101 * expr98) - (expr212 * expr262)));
  double expr286 = ((expr112 * expr115) - ((expr114 * expr113) - (expr216 * expr265)));
  double expr287 = ((expr119 * expr122) - ((expr121 * expr120) - (expr220 * expr268)));
  double expr288 = ((expr128 * expr137) - ((expr134 * expr131) - (expr230 * expr273)));
  double expr289 = ((expr145 * expr148) - ((expr147 * expr146) - (expr234 * expr276)));
  double expr290 = ((expr152 * expr155) - ((expr154 * expr153) - (expr238 * expr279)));
  double expr291 = (3.0 * expr4);
  double expr292 = (3.0 * 0.0);
  double expr293 = (3.0 * expr3);
  double expr294 = -(expr53);
  double expr295 = -(expr73);
  double expr296 = -(expr92);
  double expr297 = -(expr111);
  double expr298 = -(expr118);
  double expr299 = -(expr125);
  double expr300 = -(expr144);
  double expr301 = -(expr151);
  double expr302 = -(expr158);
  double expr303 = (expr2 * ((expr12 * expr247) - ((expr44 * expr174) - (expr182 * expr36))));
  double expr304 = (expr2 * ((expr57 * expr252) - ((expr69 * expr189) - (expr192 * expr66))));
  double expr305 = (expr2 * ((expr76 * expr257) - ((expr88 * expr199) - (expr202 * expr85))));
  double expr306 = (expr2 * ((expr95 * expr262) - ((expr107 * expr209) - (expr212 * expr104))));
  double expr307 = (expr2 * ((expr112 * expr265) - ((expr116 * expr215) - (expr216 * expr115))));
  double expr308 = (expr2 * ((expr119 * expr268) - ((expr123 * expr219) - (expr220 * expr122))));
  double expr309 = (expr2 * ((expr128 * expr273) - ((expr140 * expr227) - (expr230 * expr137))));
  double expr310 = (expr2 * ((expr145 * expr276) - ((expr149 * expr233) - (expr234 * expr148))));
  double expr311 = (expr2 * ((expr152 * expr279) - ((expr156 * expr237) - (expr238 * expr155))));
  double expr312 = -(((expr12 * expr52) + ((expr44 * expr20) - (expr182 * expr166))));
  double expr313 = -(((expr57 * expr72) + ((expr69 * expr60) - (expr192 * expr186))));
  double expr314 = -(((expr76 * expr91) + ((expr88 * expr79) - (expr202 * expr196))));
  double expr315 = -(((expr95 * expr110) + ((expr107 * expr98) - (expr212 * expr206))));
  double expr316 = -(((expr112 * expr117) + ((expr116 * expr113) - (expr216 * expr214))));
  double expr317 = -(((expr119 * expr124) + ((expr123 * expr120) - (expr220 * expr218))));
  double expr318 = -(((expr128 * expr143) + ((expr140 * expr131) - (expr230 * expr224))));
  double expr319 = -(((expr145 * expr150) + ((expr149 * expr146) - (expr234 * expr232))));
  double expr320 = -(((expr152 * expr157) + ((expr156 * expr153) - (expr238 * expr236))));

  volume_integral->dg_volume_integral_Dx_0 = 0.0;
  volume_integral->dg_volume_integral_Dx_1 = 0.0;
  volume_integral->dg_volume_integral_Dx_2 = 0.0;
  volume_integral->dg_volume_integral_Dx_3 = 0.0;
  volume_integral->dg_volume_integral_Dx_4 = 0.0;
  volume_integral->dg_volume_integral_Dx_5 = 0.0;
  volume_integral->dg_volume_integral_Dx_6 = 0.0;
  volume_integral->dg_volume_integral_Dx_7 = 0.0;
  volume_integral->dg_volume_integral_Dx_8 = 0.0;

  volume_integral->dg_volume_integral_Dy_0 = 0.0;
  volume_integral->dg_volume_integral_Dy_1 = ((expr1 * expr1 * expr53) + (expr54 * expr1 * expr73) + (expr1 * expr1 *
    expr92) + (expr1 * expr54 * expr111) + (expr54 * expr54 * expr118) + (expr1 * expr54 * expr125) + (expr1 * expr1 *
    expr144) + (expr54 * expr1 * expr151) + (expr1 * expr1 * expr158));
  volume_integral->dg_volume_integral_Dy_2 = ((expr1 * expr1 * expr291 * expr53) + (expr54 * expr1 * expr292 * expr73) +
    (expr1 * expr1 * expr293 * expr92) + (expr1 * expr54 * expr291 * expr111) + (expr54 * expr54 * expr292 * expr118) +
    (expr1 * expr54 * expr293 * expr125) + (expr1 * expr1 * expr291 * expr144) + (expr54 * expr1 * expr292 * expr151) +
    (expr1 * expr1 * expr293 * expr158));
  volume_integral->dg_volume_integral_Dy_3 = 0.0;
  volume_integral->dg_volume_integral_Dy_4 = ((expr1 * expr1 * expr4 * expr53) + (expr54 * expr1 * expr4 * expr73) +
    (expr1 * expr1 * expr4 * expr92) + (expr1 * expr1 * expr3 * expr144) + (expr54 * expr1 * expr3 * expr151) + (expr1 *
    expr1 * expr3 * expr158));
  volume_integral->dg_volume_integral_Dy_5 = ((expr1 * expr1 * expr291 * expr4 * expr53) + (expr54 * expr1 * expr292 *
    expr4 * expr73) + (expr1 * expr1 * expr293 * expr4 * expr92) + (expr1 * expr1 * expr291 * expr3 * expr144) + (expr54
    * expr1 * expr292 * expr3 * expr151) + (expr1 * expr1 * expr293 * expr3 * expr158));
  volume_integral->dg_volume_integral_Dy_6 = 0.0;
  volume_integral->dg_volume_integral_Dy_7 = ((expr1 * expr1 * 0.4 * expr53) + (expr54 * expr1 * 0.4 * expr73) + (expr1
    * expr1 * 0.4 * expr92) + (expr1 * expr54 * -0.5 * expr111) + (expr54 * expr54 * -0.5 * expr118) + (expr1 * expr54 *
    -0.5 * expr125) + (expr1 * expr1 * 0.4 * expr144) + (expr54 * expr1 * 0.4 * expr151) + (expr1 * expr1 * 0.4 *
    expr158));
  volume_integral->dg_volume_integral_Dy_8 = ((expr1 * expr1 * expr291 * 0.4 * expr53) + (expr54 * expr1 * expr292 * 0.4
    * expr73) + (expr1 * expr1 * expr293 * 0.4 * expr92) + (expr1 * expr54 * expr291 * -0.5 * expr111) + (expr54 *
    expr54 * expr292 * -0.5 * expr118) + (expr1 * expr54 * expr293 * -0.5 * expr125) + (expr1 * expr1 * expr291 * 0.4 *
    expr144) + (expr54 * expr1 * expr292 * 0.4 * expr151) + (expr1 * expr1 * expr293 * 0.4 * expr158));

  volume_integral->dg_volume_integral_Dz_0 = 0.0;
  volume_integral->dg_volume_integral_Dz_1 = ((expr1 * expr1 * expr183) + (expr54 * expr1 * expr193) + (expr1 * expr1 *
    expr203) + (expr1 * expr54 * expr213) + (expr54 * expr54 * expr217) + (expr1 * expr54 * expr221) + (expr1 * expr1 *
    expr231) + (expr54 * expr1 * expr235) + (expr1 * expr1 * expr239));
  volume_integral->dg_volume_integral_Dz_2 = ((expr1 * expr1 * expr291 * expr183) + (expr54 * expr1 * expr292 * expr193)
    + (expr1 * expr1 * expr293 * expr203) + (expr1 * expr54 * expr291 * expr213) + (expr54 * expr54 * expr292 * expr217)
    + (expr1 * expr54 * expr293 * expr221) + (expr1 * expr1 * expr291 * expr231) + (expr54 * expr1 * expr292 * expr235)
    + (expr1 * expr1 * expr293 * expr239));
  volume_integral->dg_volume_integral_Dz_3 = 0.0;
  volume_integral->dg_volume_integral_Dz_4 = ((expr1 * expr1 * expr4 * expr183) + (expr54 * expr1 * expr4 * expr193) +
    (expr1 * expr1 * expr4 * expr203) + (expr1 * expr1 * expr3 * expr231) + (expr54 * expr1 * expr3 * expr235) + (expr1
    * expr1 * expr3 * expr239));
  volume_integral->dg_volume_integral_Dz_5 = ((expr1 * expr1 * expr291 * expr4 * expr183) + (expr54 * expr1 * expr292 *
    expr4 * expr193) + (expr1 * expr1 * expr293 * expr4 * expr203) + (expr1 * expr1 * expr291 * expr3 * expr231) +
    (expr54 * expr1 * expr292 * expr3 * expr235) + (expr1 * expr1 * expr293 * expr3 * expr239));
  volume_integral->dg_volume_integral_Dz_6 = 0.0;
  volume_integral->dg_volume_integral_Dz_7 = ((expr1 * expr1 * 0.4 * expr183) + (expr54 * expr1 * 0.4 * expr193) +
    (expr1 * expr1 * 0.4 * expr203) + (expr1 * expr54 * -0.5 * expr213) + (expr54 * expr54 * -0.5 * expr217) + (expr1 *
    expr54 * -0.5 * expr221) + (expr1 * expr1 * 0.4 * expr231) + (expr54 * expr1 * 0.4 * expr235) + (expr1 * expr1 * 0.4
    * expr239));
  volume_integral->dg_volume_integral_Dz_8 = ((expr1 * expr1 * expr291 * 0.4 * expr183) + (expr54 * expr1 * expr292 *
    0.4 * expr193) + (expr1 * expr1 * expr293 * 0.4 * expr203) + (expr1 * expr54 * expr291 * -0.5 * expr213) + (expr54 *
    expr54 * expr292 * -0.5 * expr217) + (expr1 * expr54 * expr293 * -0.5 * expr221) + (expr1 * expr1 * expr291 * 0.4 *
    expr231) + (expr54 * expr1 * expr292 * 0.4 * expr235) + (expr1 * expr1 * expr293 * 0.4 * expr239));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = 0.0;
  volume_integral->dg_volume_integral_Bx_4 = 0.0;
  volume_integral->dg_volume_integral_Bx_5 = 0.0;
  volume_integral->dg_volume_integral_Bx_6 = 0.0;
  volume_integral->dg_volume_integral_Bx_7 = 0.0;
  volume_integral->dg_volume_integral_Bx_8 = 0.0;

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = ((expr1 * expr1 * expr249) + (expr54 * expr1 * expr254) + (expr1 * expr1 *
    expr259) + (expr1 * expr54 * expr264) + (expr54 * expr54 * expr267) + (expr1 * expr54 * expr270) + (expr1 * expr1 *
    expr275) + (expr54 * expr1 * expr278) + (expr1 * expr1 * expr281));
  volume_integral->dg_volume_integral_By_2 = ((expr1 * expr1 * expr291 * expr249) + (expr54 * expr1 * expr292 * expr254)
    + (expr1 * expr1 * expr293 * expr259) + (expr1 * expr54 * expr291 * expr264) + (expr54 * expr54 * expr292 * expr267)
    + (expr1 * expr54 * expr293 * expr270) + (expr1 * expr1 * expr291 * expr275) + (expr54 * expr1 * expr292 * expr278)
    + (expr1 * expr1 * expr293 * expr281));
  volume_integral->dg_volume_integral_By_3 = 0.0;
  volume_integral->dg_volume_integral_By_4 = ((expr1 * expr1 * expr4 * expr249) + (expr54 * expr1 * expr4 * expr254) +
    (expr1 * expr1 * expr4 * expr259) + (expr1 * expr1 * expr3 * expr275) + (expr54 * expr1 * expr3 * expr278) + (expr1
    * expr1 * expr3 * expr281));
  volume_integral->dg_volume_integral_By_5 = ((expr1 * expr1 * expr291 * expr4 * expr249) + (expr54 * expr1 * expr292 *
    expr4 * expr254) + (expr1 * expr1 * expr293 * expr4 * expr259) + (expr1 * expr1 * expr291 * expr3 * expr275) +
    (expr54 * expr1 * expr292 * expr3 * expr278) + (expr1 * expr1 * expr293 * expr3 * expr281));
  volume_integral->dg_volume_integral_By_6 = 0.0;
  volume_integral->dg_volume_integral_By_7 = ((expr1 * expr1 * 0.4 * expr249) + (expr54 * expr1 * 0.4 * expr254) +
    (expr1 * expr1 * 0.4 * expr259) + (expr1 * expr54 * -0.5 * expr264) + (expr54 * expr54 * -0.5 * expr267) + (expr1 *
    expr54 * -0.5 * expr270) + (expr1 * expr1 * 0.4 * expr275) + (expr54 * expr1 * 0.4 * expr278) + (expr1 * expr1 * 0.4
    * expr281));
  volume_integral->dg_volume_integral_By_8 = ((expr1 * expr1 * expr291 * 0.4 * expr249) + (expr54 * expr1 * expr292 *
    0.4 * expr254) + (expr1 * expr1 * expr293 * 0.4 * expr259) + (expr1 * expr54 * expr291 * -0.5 * expr264) + (expr54 *
    expr54 * expr292 * -0.5 * expr267) + (expr1 * expr54 * expr293 * -0.5 * expr270) + (expr1 * expr1 * expr291 * 0.4 *
    expr275) + (expr54 * expr1 * expr292 * 0.4 * expr278) + (expr1 * expr1 * expr293 * 0.4 * expr281));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = ((expr1 * expr1 * expr282) + (expr54 * expr1 * expr283) + (expr1 * expr1 *
    expr284) + (expr1 * expr54 * expr285) + (expr54 * expr54 * expr286) + (expr1 * expr54 * expr287) + (expr1 * expr1 *
    expr288) + (expr54 * expr1 * expr289) + (expr1 * expr1 * expr290));
  volume_integral->dg_volume_integral_Bz_2 = ((expr1 * expr1 * expr291 * expr282) + (expr54 * expr1 * expr292 * expr283)
    + (expr1 * expr1 * expr293 * expr284) + (expr1 * expr54 * expr291 * expr285) + (expr54 * expr54 * expr292 * expr286)
    + (expr1 * expr54 * expr293 * expr287) + (expr1 * expr1 * expr291 * expr288) + (expr54 * expr1 * expr292 * expr289)
    + (expr1 * expr1 * expr293 * expr290));
  volume_integral->dg_volume_integral_Bz_3 = 0.0;
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * expr4 * expr282) + (expr54 * expr1 * expr4 * expr283) +
    (expr1 * expr1 * expr4 * expr284) + (expr1 * expr1 * expr3 * expr288) + (expr54 * expr1 * expr3 * expr289) + (expr1
    * expr1 * expr3 * expr290));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * expr291 * expr4 * expr282) + (expr54 * expr1 * expr292 *
    expr4 * expr283) + (expr1 * expr1 * expr293 * expr4 * expr284) + (expr1 * expr1 * expr291 * expr3 * expr288) +
    (expr54 * expr1 * expr292 * expr3 * expr289) + (expr1 * expr1 * expr293 * expr3 * expr290));
  volume_integral->dg_volume_integral_Bz_6 = 0.0;
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * 0.4 * expr282) + (expr54 * expr1 * 0.4 * expr283) +
    (expr1 * expr1 * 0.4 * expr284) + (expr1 * expr54 * -0.5 * expr285) + (expr54 * expr54 * -0.5 * expr286) + (expr1 *
    expr54 * -0.5 * expr287) + (expr1 * expr1 * 0.4 * expr288) + (expr54 * expr1 * 0.4 * expr289) + (expr1 * expr1 * 0.4
    * expr290));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * expr291 * 0.4 * expr282) + (expr54 * expr1 * expr292 *
    0.4 * expr283) + (expr1 * expr1 * expr293 * 0.4 * expr284) + (expr1 * expr54 * expr291 * -0.5 * expr285) + (expr54 *
    expr54 * expr292 * -0.5 * expr286) + (expr1 * expr54 * expr293 * -0.5 * expr287) + (expr1 * expr1 * expr291 * 0.4 *
    expr288) + (expr54 * expr1 * expr292 * 0.4 * expr289) + (expr1 * expr1 * expr293 * 0.4 * expr290));

  volume_integral->dg_volume_integral_alpha_0 = 0.0;
  volume_integral->dg_volume_integral_alpha_1 = 0.0;
  volume_integral->dg_volume_integral_alpha_2 = 0.0;
  volume_integral->dg_volume_integral_alpha_3 = 0.0;
  volume_integral->dg_volume_integral_alpha_4 = 0.0;
  volume_integral->dg_volume_integral_alpha_5 = 0.0;
  volume_integral->dg_volume_integral_alpha_6 = 0.0;
  volume_integral->dg_volume_integral_alpha_7 = 0.0;
  volume_integral->dg_volume_integral_alpha_8 = 0.0;

  volume_integral->dg_volume_integral_beta_x_0 = 0.0;
  volume_integral->dg_volume_integral_beta_x_1 = 0.0;
  volume_integral->dg_volume_integral_beta_x_2 = 0.0;
  volume_integral->dg_volume_integral_beta_x_3 = 0.0;
  volume_integral->dg_volume_integral_beta_x_4 = 0.0;
  volume_integral->dg_volume_integral_beta_x_5 = 0.0;
  volume_integral->dg_volume_integral_beta_x_6 = 0.0;
  volume_integral->dg_volume_integral_beta_x_7 = 0.0;
  volume_integral->dg_volume_integral_beta_x_8 = 0.0;

  volume_integral->dg_volume_integral_beta_y_0 = 0.0;
  volume_integral->dg_volume_integral_beta_y_1 = 0.0;
  volume_integral->dg_volume_integral_beta_y_2 = 0.0;
  volume_integral->dg_volume_integral_beta_y_3 = 0.0;
  volume_integral->dg_volume_integral_beta_y_4 = 0.0;
  volume_integral->dg_volume_integral_beta_y_5 = 0.0;
  volume_integral->dg_volume_integral_beta_y_6 = 0.0;
  volume_integral->dg_volume_integral_beta_y_7 = 0.0;
  volume_integral->dg_volume_integral_beta_y_8 = 0.0;

  volume_integral->dg_volume_integral_beta_z_0 = 0.0;
  volume_integral->dg_volume_integral_beta_z_1 = 0.0;
  volume_integral->dg_volume_integral_beta_z_2 = 0.0;
  volume_integral->dg_volume_integral_beta_z_3 = 0.0;
  volume_integral->dg_volume_integral_beta_z_4 = 0.0;
  volume_integral->dg_volume_integral_beta_z_5 = 0.0;
  volume_integral->dg_volume_integral_beta_z_6 = 0.0;
  volume_integral->dg_volume_integral_beta_z_7 = 0.0;
  volume_integral->dg_volume_integral_beta_z_8 = 0.0;
}

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_y_volume_integral(const gr_maxwell_2d_coordinates *C, const gr_maxwell_2d_parameters *P,
  const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state, gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Dx_0 = dg_state->dg_state_Dx_0;
  double Dx_1 = dg_state->dg_state_Dx_1;
  double Dx_2 = dg_state->dg_state_Dx_2;
  double Dx_3 = dg_state->dg_state_Dx_3;
  double Dx_4 = dg_state->dg_state_Dx_4;
  double Dx_5 = dg_state->dg_state_Dx_5;
  double Dx_6 = dg_state->dg_state_Dx_6;
  double Dx_7 = dg_state->dg_state_Dx_7;
  double Dx_8 = dg_state->dg_state_Dx_8;
  double Dy_0 = dg_state->dg_state_Dy_0;
  double Dy_1 = dg_state->dg_state_Dy_1;
  double Dy_2 = dg_state->dg_state_Dy_2;
  double Dy_3 = dg_state->dg_state_Dy_3;
  double Dy_4 = dg_state->dg_state_Dy_4;
  double Dy_5 = dg_state->dg_state_Dy_5;
  double Dy_6 = dg_state->dg_state_Dy_6;
  double Dy_7 = dg_state->dg_state_Dy_7;
  double Dy_8 = dg_state->dg_state_Dy_8;
  double Dz_0 = dg_state->dg_state_Dz_0;
  double Dz_1 = dg_state->dg_state_Dz_1;
  double Dz_2 = dg_state->dg_state_Dz_2;
  double Dz_3 = dg_state->dg_state_Dz_3;
  double Dz_4 = dg_state->dg_state_Dz_4;
  double Dz_5 = dg_state->dg_state_Dz_5;
  double Dz_6 = dg_state->dg_state_Dz_6;
  double Dz_7 = dg_state->dg_state_Dz_7;
  double Dz_8 = dg_state->dg_state_Dz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double alpha_0 = dg_state->dg_state_alpha_0;
  double alpha_1 = dg_state->dg_state_alpha_1;
  double alpha_2 = dg_state->dg_state_alpha_2;
  double alpha_3 = dg_state->dg_state_alpha_3;
  double alpha_4 = dg_state->dg_state_alpha_4;
  double alpha_5 = dg_state->dg_state_alpha_5;
  double alpha_6 = dg_state->dg_state_alpha_6;
  double alpha_7 = dg_state->dg_state_alpha_7;
  double alpha_8 = dg_state->dg_state_alpha_8;
  double beta_x_0 = dg_state->dg_state_beta_x_0;
  double beta_x_1 = dg_state->dg_state_beta_x_1;
  double beta_x_2 = dg_state->dg_state_beta_x_2;
  double beta_x_3 = dg_state->dg_state_beta_x_3;
  double beta_x_4 = dg_state->dg_state_beta_x_4;
  double beta_x_5 = dg_state->dg_state_beta_x_5;
  double beta_x_6 = dg_state->dg_state_beta_x_6;
  double beta_x_7 = dg_state->dg_state_beta_x_7;
  double beta_x_8 = dg_state->dg_state_beta_x_8;
  double beta_y_0 = dg_state->dg_state_beta_y_0;
  double beta_y_1 = dg_state->dg_state_beta_y_1;
  double beta_y_2 = dg_state->dg_state_beta_y_2;
  double beta_y_3 = dg_state->dg_state_beta_y_3;
  double beta_y_4 = dg_state->dg_state_beta_y_4;
  double beta_y_5 = dg_state->dg_state_beta_y_5;
  double beta_y_6 = dg_state->dg_state_beta_y_6;
  double beta_y_7 = dg_state->dg_state_beta_y_7;
  double beta_y_8 = dg_state->dg_state_beta_y_8;
  double beta_z_0 = dg_state->dg_state_beta_z_0;
  double beta_z_1 = dg_state->dg_state_beta_z_1;
  double beta_z_2 = dg_state->dg_state_beta_z_2;
  double beta_z_3 = dg_state->dg_state_beta_z_3;
  double beta_z_4 = dg_state->dg_state_beta_z_4;
  double beta_z_5 = dg_state->dg_state_beta_z_5;
  double beta_z_6 = dg_state->dg_state_beta_z_6;
  double beta_z_7 = dg_state->dg_state_beta_z_7;
  double beta_z_8 = dg_state->dg_state_beta_z_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = (c * c);
  double expr3 = sqrt((3.0 / 5.0));
  double expr4 = -(expr3);
  double expr5 = (expr4 * alpha_1);
  double expr6 = (0.4 * alpha_2);
  double expr7 = (expr4 * alpha_3);
  double expr8 = (0.4 * expr4 * alpha_5);
  double expr9 = (0.4 * alpha_6);
  double expr10 = (expr4 * 0.4 * alpha_7);
  double expr11 = (0.4 * 0.4 * alpha_8);
  double expr12 = (alpha_0 + expr5 + expr6 + expr7 + (expr4 * expr4 * alpha_4) + expr8 + expr9 + expr10 + expr11);
  double expr13 = (expr4 * Bz_1);
  double expr14 = (0.4 * Bz_2);
  double expr15 = (expr4 * Bz_3);
  double expr16 = (0.4 * expr4 * Bz_5);
  double expr17 = (0.4 * Bz_6);
  double expr18 = (expr4 * 0.4 * Bz_7);
  double expr19 = (0.4 * 0.4 * Bz_8);
  double expr20 = (Bz_0 + expr13 + expr14 + expr15 + (expr4 * expr4 * Bz_4) + expr16 + expr17 + expr18 + expr19);
  double expr21 = (expr4 * beta_x_1);
  double expr22 = (0.4 * beta_x_2);
  double expr23 = (expr4 * beta_x_3);
  double expr24 = (0.4 * expr4 * beta_x_5);
  double expr25 = (0.4 * beta_x_6);
  double expr26 = (expr4 * 0.4 * beta_x_7);
  double expr27 = (0.4 * 0.4 * beta_x_8);
  double expr28 = (beta_x_0 + expr21 + expr22 + expr23 + (expr4 * expr4 * beta_x_4) + expr24 + expr25 + expr26 +
    expr27);
  double expr29 = (expr4 * Dy_1);
  double expr30 = (0.4 * Dy_2);
  double expr31 = (expr4 * Dy_3);
  double expr32 = (0.4 * expr4 * Dy_5);
  double expr33 = (0.4 * Dy_6);
  double expr34 = (expr4 * 0.4 * Dy_7);
  double expr35 = (0.4 * 0.4 * Dy_8);
  double expr36 = (Dy_0 + expr29 + expr30 + expr31 + (expr4 * expr4 * Dy_4) + expr32 + expr33 + expr34 + expr35);
  double expr37 = (expr4 * beta_y_1);
  double expr38 = (0.4 * beta_y_2);
  double expr39 = (expr4 * beta_y_3);
  double expr40 = (0.4 * expr4 * beta_y_5);
  double expr41 = (0.4 * beta_y_6);
  double expr42 = (expr4 * 0.4 * beta_y_7);
  double expr43 = (0.4 * 0.4 * beta_y_8);
  double expr44 = (beta_y_0 + expr37 + expr38 + expr39 + (expr4 * expr4 * beta_y_4) + expr40 + expr41 + expr42 +
    expr43);
  double expr45 = (expr4 * Dx_1);
  double expr46 = (0.4 * Dx_2);
  double expr47 = (expr4 * Dx_3);
  double expr48 = (0.4 * expr4 * Dx_5);
  double expr49 = (0.4 * Dx_6);
  double expr50 = (expr4 * 0.4 * Dx_7);
  double expr51 = (0.4 * 0.4 * Dx_8);
  double expr52 = (Dx_0 + expr45 + expr46 + expr47 + (expr4 * expr4 * Dx_4) + expr48 + expr49 + expr50 + expr51);
  double expr53 = (expr2 * ((expr12 * expr20) - ((expr28 * expr36) - (expr44 * expr52))));
  double expr54 = (8.0 / 9.0);
  double expr55 = (-0.5 * alpha_2);
  double expr56 = (-0.5 * 0.4 * alpha_8);
  double expr57 = (alpha_0 + expr55 + expr7 + (-0.5 * expr4 * alpha_5) + expr9 + expr56);
  double expr58 = (-0.5 * Bz_2);
  double expr59 = (-0.5 * 0.4 * Bz_8);
  double expr60 = (Bz_0 + expr58 + expr15 + (-0.5 * expr4 * Bz_5) + expr17 + expr59);
  double expr61 = (-0.5 * beta_x_2);
  double expr62 = (-0.5 * 0.4 * beta_x_8);
  double expr63 = (beta_x_0 + expr61 + expr23 + (-0.5 * expr4 * beta_x_5) + expr25 + expr62);
  double expr64 = (-0.5 * Dy_2);
  double expr65 = (-0.5 * 0.4 * Dy_8);
  double expr66 = (Dy_0 + expr64 + expr31 + (-0.5 * expr4 * Dy_5) + expr33 + expr65);
  double expr67 = (-0.5 * beta_y_2);
  double expr68 = (-0.5 * 0.4 * beta_y_8);
  double expr69 = (beta_y_0 + expr67 + expr39 + (-0.5 * expr4 * beta_y_5) + expr41 + expr68);
  double expr70 = (-0.5 * Dx_2);
  double expr71 = (-0.5 * 0.4 * Dx_8);
  double expr72 = (Dx_0 + expr70 + expr47 + (-0.5 * expr4 * Dx_5) + expr49 + expr71);
  double expr73 = (expr2 * ((expr57 * expr60) - ((expr63 * expr66) - (expr69 * expr72))));
  double expr74 = (expr3 * alpha_1);
  double expr75 = (expr3 * 0.4 * alpha_7);
  double expr76 = (alpha_0 + expr74 + expr6 + expr7 + (expr3 * expr4 * alpha_4) + expr8 + expr9 + expr75 + expr11);
  double expr77 = (expr3 * Bz_1);
  double expr78 = (expr3 * 0.4 * Bz_7);
  double expr79 = (Bz_0 + expr77 + expr14 + expr15 + (expr3 * expr4 * Bz_4) + expr16 + expr17 + expr78 + expr19);
  double expr80 = (expr3 * beta_x_1);
  double expr81 = (expr3 * 0.4 * beta_x_7);
  double expr82 = (beta_x_0 + expr80 + expr22 + expr23 + (expr3 * expr4 * beta_x_4) + expr24 + expr25 + expr81 +
    expr27);
  double expr83 = (expr3 * Dy_1);
  double expr84 = (expr3 * 0.4 * Dy_7);
  double expr85 = (Dy_0 + expr83 + expr30 + expr31 + (expr3 * expr4 * Dy_4) + expr32 + expr33 + expr84 + expr35);
  double expr86 = (expr3 * beta_y_1);
  double expr87 = (expr3 * 0.4 * beta_y_7);
  double expr88 = (beta_y_0 + expr86 + expr38 + expr39 + (expr3 * expr4 * beta_y_4) + expr40 + expr41 + expr87 +
    expr43);
  double expr89 = (expr3 * Dx_1);
  double expr90 = (expr3 * 0.4 * Dx_7);
  double expr91 = (Dx_0 + expr89 + expr46 + expr47 + (expr3 * expr4 * Dx_4) + expr48 + expr49 + expr90 + expr51);
  double expr92 = (expr2 * ((expr76 * expr79) - ((expr82 * expr85) - (expr88 * expr91))));
  double expr93 = (-0.5 * alpha_6);
  double expr94 = (0.4 * -0.5 * alpha_8);
  double expr95 = (alpha_0 + expr5 + expr6 + expr93 + (expr4 * -0.5 * alpha_7) + expr94);
  double expr96 = (-0.5 * Bz_6);
  double expr97 = (0.4 * -0.5 * Bz_8);
  double expr98 = (Bz_0 + expr13 + expr14 + expr96 + (expr4 * -0.5 * Bz_7) + expr97);
  double expr99 = (-0.5 * beta_x_6);
  double expr100 = (0.4 * -0.5 * beta_x_8);
  double expr101 = (beta_x_0 + expr21 + expr22 + expr99 + (expr4 * -0.5 * beta_x_7) + expr100);
  double expr102 = (-0.5 * Dy_6);
  double expr103 = (0.4 * -0.5 * Dy_8);
  double expr104 = (Dy_0 + expr29 + expr30 + expr102 + (expr4 * -0.5 * Dy_7) + expr103);
  double expr105 = (-0.5 * beta_y_6);
  double expr106 = (0.4 * -0.5 * beta_y_8);
  double expr107 = (beta_y_0 + expr37 + expr38 + expr105 + (expr4 * -0.5 * beta_y_7) + expr106);
  double expr108 = (-0.5 * Dx_6);
  double expr109 = (0.4 * -0.5 * Dx_8);
  double expr110 = (Dx_0 + expr45 + expr46 + expr108 + (expr4 * -0.5 * Dx_7) + expr109);
  double expr111 = (expr2 * ((expr95 * expr98) - ((expr101 * expr104) - (expr107 * expr110))));
  double expr112 = (alpha_0 + expr55 + expr93 + (-0.5 * -0.5 * alpha_8));
  double expr113 = (Bz_0 + expr58 + expr96 + (-0.5 * -0.5 * Bz_8));
  double expr114 = (beta_x_0 + expr61 + expr99 + (-0.5 * -0.5 * beta_x_8));
  double expr115 = (Dy_0 + expr64 + expr102 + (-0.5 * -0.5 * Dy_8));
  double expr116 = (beta_y_0 + expr67 + expr105 + (-0.5 * -0.5 * beta_y_8));
  double expr117 = (Dx_0 + expr70 + expr108 + (-0.5 * -0.5 * Dx_8));
  double expr118 = (expr2 * ((expr112 * expr113) - ((expr114 * expr115) - (expr116 * expr117))));
  double expr119 = (alpha_0 + expr74 + expr6 + expr93 + (expr3 * -0.5 * alpha_7) + expr94);
  double expr120 = (Bz_0 + expr77 + expr14 + expr96 + (expr3 * -0.5 * Bz_7) + expr97);
  double expr121 = (beta_x_0 + expr80 + expr22 + expr99 + (expr3 * -0.5 * beta_x_7) + expr100);
  double expr122 = (Dy_0 + expr83 + expr30 + expr102 + (expr3 * -0.5 * Dy_7) + expr103);
  double expr123 = (beta_y_0 + expr86 + expr38 + expr105 + (expr3 * -0.5 * beta_y_7) + expr106);
  double expr124 = (Dx_0 + expr89 + expr46 + expr108 + (expr3 * -0.5 * Dx_7) + expr109);
  double expr125 = (expr2 * ((expr119 * expr120) - ((expr121 * expr122) - (expr123 * expr124))));
  double expr126 = (expr3 * alpha_3);
  double expr127 = (0.4 * expr3 * alpha_5);
  double expr128 = (alpha_0 + expr5 + expr6 + expr126 + (expr4 * expr3 * alpha_4) + expr127 + expr9 + expr10 + expr11);
  double expr129 = (expr3 * Bz_3);
  double expr130 = (0.4 * expr3 * Bz_5);
  double expr131 = (Bz_0 + expr13 + expr14 + expr129 + (expr4 * expr3 * Bz_4) + expr130 + expr17 + expr18 + expr19);
  double expr132 = (expr3 * beta_x_3);
  double expr133 = (0.4 * expr3 * beta_x_5);
  double expr134 = (beta_x_0 + expr21 + expr22 + expr132 + (expr4 * expr3 * beta_x_4) + expr133 + expr25 + expr26 +
    expr27);
  double expr135 = (expr3 * Dy_3);
  double expr136 = (0.4 * expr3 * Dy_5);
  double expr137 = (Dy_0 + expr29 + expr30 + expr135 + (expr4 * expr3 * Dy_4) + expr136 + expr33 + expr34 + expr35);
  double expr138 = (expr3 * beta_y_3);
  double expr139 = (0.4 * expr3 * beta_y_5);
  double expr140 = (beta_y_0 + expr37 + expr38 + expr138 + (expr4 * expr3 * beta_y_4) + expr139 + expr41 + expr42 +
    expr43);
  double expr141 = (expr3 * Dx_3);
  double expr142 = (0.4 * expr3 * Dx_5);
  double expr143 = (Dx_0 + expr45 + expr46 + expr141 + (expr4 * expr3 * Dx_4) + expr142 + expr49 + expr50 + expr51);
  double expr144 = (expr2 * ((expr128 * expr131) - ((expr134 * expr137) - (expr140 * expr143))));
  double expr145 = (alpha_0 + expr55 + expr126 + (-0.5 * expr3 * alpha_5) + expr9 + expr56);
  double expr146 = (Bz_0 + expr58 + expr129 + (-0.5 * expr3 * Bz_5) + expr17 + expr59);
  double expr147 = (beta_x_0 + expr61 + expr132 + (-0.5 * expr3 * beta_x_5) + expr25 + expr62);
  double expr148 = (Dy_0 + expr64 + expr135 + (-0.5 * expr3 * Dy_5) + expr33 + expr65);
  double expr149 = (beta_y_0 + expr67 + expr138 + (-0.5 * expr3 * beta_y_5) + expr41 + expr68);
  double expr150 = (Dx_0 + expr70 + expr141 + (-0.5 * expr3 * Dx_5) + expr49 + expr71);
  double expr151 = (expr2 * ((expr145 * expr146) - ((expr147 * expr148) - (expr149 * expr150))));
  double expr152 = (alpha_0 + expr74 + expr6 + expr126 + (expr3 * expr3 * alpha_4) + expr127 + expr9 + expr75 + expr11);
  double expr153 = (Bz_0 + expr77 + expr14 + expr129 + (expr3 * expr3 * Bz_4) + expr130 + expr17 + expr78 + expr19);
  double expr154 = (beta_x_0 + expr80 + expr22 + expr132 + (expr3 * expr3 * beta_x_4) + expr133 + expr25 + expr81 +
    expr27);
  double expr155 = (Dy_0 + expr83 + expr30 + expr135 + (expr3 * expr3 * Dy_4) + expr136 + expr33 + expr84 + expr35);
  double expr156 = (beta_y_0 + expr86 + expr38 + expr138 + (expr3 * expr3 * beta_y_4) + expr139 + expr41 + expr87 +
    expr43);
  double expr157 = (Dx_0 + expr89 + expr46 + expr141 + (expr3 * expr3 * Dx_4) + expr142 + expr49 + expr90 + expr51);
  double expr158 = (expr2 * ((expr152 * expr153) - ((expr154 * expr155) - (expr156 * expr157))));
  double expr159 = (expr4 * By_1);
  double expr160 = (0.4 * By_2);
  double expr161 = (expr4 * By_3);
  double expr162 = (0.4 * expr4 * By_5);
  double expr163 = (0.4 * By_6);
  double expr164 = (expr4 * 0.4 * By_7);
  double expr165 = (0.4 * 0.4 * By_8);
  double expr166 = (By_0 + expr159 + expr160 + expr161 + (expr4 * expr4 * By_4) + expr162 + expr163 + expr164 +
    expr165);
  double expr167 = (expr4 * Dz_1);
  double expr168 = (0.4 * Dz_2);
  double expr169 = (expr4 * Dz_3);
  double expr170 = (0.4 * expr4 * Dz_5);
  double expr171 = (0.4 * Dz_6);
  double expr172 = (expr4 * 0.4 * Dz_7);
  double expr173 = (0.4 * 0.4 * Dz_8);
  double expr174 = (Dz_0 + expr167 + expr168 + expr169 + (expr4 * expr4 * Dz_4) + expr170 + expr171 + expr172 +
    expr173);
  double expr175 = (expr4 * beta_z_1);
  double expr176 = (0.4 * beta_z_2);
  double expr177 = (expr4 * beta_z_3);
  double expr178 = (0.4 * expr4 * beta_z_5);
  double expr179 = (0.4 * beta_z_6);
  double expr180 = (expr4 * 0.4 * beta_z_7);
  double expr181 = (0.4 * 0.4 * beta_z_8);
  double expr182 = (beta_z_0 + expr175 + expr176 + expr177 + (expr4 * expr4 * beta_z_4) + expr178 + expr179 + expr180 +
    expr181);
  double expr183 = -((expr2 * ((expr12 * expr166) + ((expr28 * expr174) - (expr182 * expr52)))));
  double expr184 = (-0.5 * By_2);
  double expr185 = (-0.5 * 0.4 * By_8);
  double expr186 = (By_0 + expr184 + expr161 + (-0.5 * expr4 * By_5) + expr163 + expr185);
  double expr187 = (-0.5 * Dz_2);
  double expr188 = (-0.5 * 0.4 * Dz_8);
  double expr189 = (Dz_0 + expr187 + expr169 + (-0.5 * expr4 * Dz_5) + expr171 + expr188);
  double expr190 = (-0.5 * beta_z_2);
  double expr191 = (-0.5 * 0.4 * beta_z_8);
  double expr192 = (beta_z_0 + expr190 + expr177 + (-0.5 * expr4 * beta_z_5) + expr179 + expr191);
  double expr193 = -((expr2 * ((expr57 * expr186) + ((expr63 * expr189) - (expr192 * expr72)))));
  double expr194 = (expr3 * By_1);
  double expr195 = (expr3 * 0.4 * By_7);
  double expr196 = (By_0 + expr194 + expr160 + expr161 + (expr3 * expr4 * By_4) + expr162 + expr163 + expr195 +
    expr165);
  double expr197 = (expr3 * Dz_1);
  double expr198 = (expr3 * 0.4 * Dz_7);
  double expr199 = (Dz_0 + expr197 + expr168 + expr169 + (expr3 * expr4 * Dz_4) + expr170 + expr171 + expr198 +
    expr173);
  double expr200 = (expr3 * beta_z_1);
  double expr201 = (expr3 * 0.4 * beta_z_7);
  double expr202 = (beta_z_0 + expr200 + expr176 + expr177 + (expr3 * expr4 * beta_z_4) + expr178 + expr179 + expr201 +
    expr181);
  double expr203 = -((expr2 * ((expr76 * expr196) + ((expr82 * expr199) - (expr202 * expr91)))));
  double expr204 = (-0.5 * By_6);
  double expr205 = (0.4 * -0.5 * By_8);
  double expr206 = (By_0 + expr159 + expr160 + expr204 + (expr4 * -0.5 * By_7) + expr205);
  double expr207 = (-0.5 * Dz_6);
  double expr208 = (0.4 * -0.5 * Dz_8);
  double expr209 = (Dz_0 + expr167 + expr168 + expr207 + (expr4 * -0.5 * Dz_7) + expr208);
  double expr210 = (-0.5 * beta_z_6);
  double expr211 = (0.4 * -0.5 * beta_z_8);
  double expr212 = (beta_z_0 + expr175 + expr176 + expr210 + (expr4 * -0.5 * beta_z_7) + expr211);
  double expr213 = -((expr2 * ((expr95 * expr206) + ((expr101 * expr209) - (expr212 * expr110)))));
  double expr214 = (By_0 + expr184 + expr204 + (-0.5 * -0.5 * By_8));
  double expr215 = (Dz_0 + expr187 + expr207 + (-0.5 * -0.5 * Dz_8));
  double expr216 = (beta_z_0 + expr190 + expr210 + (-0.5 * -0.5 * beta_z_8));
  double expr217 = -((expr2 * ((expr112 * expr214) + ((expr114 * expr215) - (expr216 * expr117)))));
  double expr218 = (By_0 + expr194 + expr160 + expr204 + (expr3 * -0.5 * By_7) + expr205);
  double expr219 = (Dz_0 + expr197 + expr168 + expr207 + (expr3 * -0.5 * Dz_7) + expr208);
  double expr220 = (beta_z_0 + expr200 + expr176 + expr210 + (expr3 * -0.5 * beta_z_7) + expr211);
  double expr221 = -((expr2 * ((expr119 * expr218) + ((expr121 * expr219) - (expr220 * expr124)))));
  double expr222 = (expr3 * By_3);
  double expr223 = (0.4 * expr3 * By_5);
  double expr224 = (By_0 + expr159 + expr160 + expr222 + (expr4 * expr3 * By_4) + expr223 + expr163 + expr164 +
    expr165);
  double expr225 = (expr3 * Dz_3);
  double expr226 = (0.4 * expr3 * Dz_5);
  double expr227 = (Dz_0 + expr167 + expr168 + expr225 + (expr4 * expr3 * Dz_4) + expr226 + expr171 + expr172 +
    expr173);
  double expr228 = (expr3 * beta_z_3);
  double expr229 = (0.4 * expr3 * beta_z_5);
  double expr230 = (beta_z_0 + expr175 + expr176 + expr228 + (expr4 * expr3 * beta_z_4) + expr229 + expr179 + expr180 +
    expr181);
  double expr231 = -((expr2 * ((expr128 * expr224) + ((expr134 * expr227) - (expr230 * expr143)))));
  double expr232 = (By_0 + expr184 + expr222 + (-0.5 * expr3 * By_5) + expr163 + expr185);
  double expr233 = (Dz_0 + expr187 + expr225 + (-0.5 * expr3 * Dz_5) + expr171 + expr188);
  double expr234 = (beta_z_0 + expr190 + expr228 + (-0.5 * expr3 * beta_z_5) + expr179 + expr191);
  double expr235 = -((expr2 * ((expr145 * expr232) + ((expr147 * expr233) - (expr234 * expr150)))));
  double expr236 = (By_0 + expr194 + expr160 + expr222 + (expr3 * expr3 * By_4) + expr223 + expr163 + expr195 +
    expr165);
  double expr237 = (Dz_0 + expr197 + expr168 + expr225 + (expr3 * expr3 * Dz_4) + expr226 + expr171 + expr198 +
    expr173);
  double expr238 = (beta_z_0 + expr200 + expr176 + expr228 + (expr3 * expr3 * beta_z_4) + expr229 + expr179 + expr201 +
    expr181);
  double expr239 = -((expr2 * ((expr152 * expr236) + ((expr154 * expr237) - (expr238 * expr157)))));
  double expr240 = (expr4 * Bx_1);
  double expr241 = (0.4 * Bx_2);
  double expr242 = (expr4 * Bx_3);
  double expr243 = (0.4 * expr4 * Bx_5);
  double expr244 = (0.4 * Bx_6);
  double expr245 = (expr4 * 0.4 * Bx_7);
  double expr246 = (0.4 * 0.4 * Bx_8);
  double expr247 = (Bx_0 + expr240 + expr241 + expr242 + (expr4 * expr4 * Bx_4) + expr243 + expr244 + expr245 +
    expr246);
  double expr248 = ((expr12 * expr174) + ((expr28 * expr166) - (expr44 * expr247)));
  double expr249 = -(expr248);
  double expr250 = (-0.5 * Bx_2);
  double expr251 = (-0.5 * 0.4 * Bx_8);
  double expr252 = (Bx_0 + expr250 + expr242 + (-0.5 * expr4 * Bx_5) + expr244 + expr251);
  double expr253 = ((expr57 * expr189) + ((expr63 * expr186) - (expr69 * expr252)));
  double expr254 = -(expr253);
  double expr255 = (expr3 * Bx_1);
  double expr256 = (expr3 * 0.4 * Bx_7);
  double expr257 = (Bx_0 + expr255 + expr241 + expr242 + (expr3 * expr4 * Bx_4) + expr243 + expr244 + expr256 +
    expr246);
  double expr258 = ((expr76 * expr199) + ((expr82 * expr196) - (expr88 * expr257)));
  double expr259 = -(expr258);
  double expr260 = (-0.5 * Bx_6);
  double expr261 = (0.4 * -0.5 * Bx_8);
  double expr262 = (Bx_0 + expr240 + expr241 + expr260 + (expr4 * -0.5 * Bx_7) + expr261);
  double expr263 = ((expr95 * expr209) + ((expr101 * expr206) - (expr107 * expr262)));
  double expr264 = -(expr263);
  double expr265 = (Bx_0 + expr250 + expr260 + (-0.5 * -0.5 * Bx_8));
  double expr266 = ((expr112 * expr215) + ((expr114 * expr214) - (expr116 * expr265)));
  double expr267 = -(expr266);
  double expr268 = (Bx_0 + expr255 + expr241 + expr260 + (expr3 * -0.5 * Bx_7) + expr261);
  double expr269 = ((expr119 * expr219) + ((expr121 * expr218) - (expr123 * expr268)));
  double expr270 = -(expr269);
  double expr271 = (expr3 * Bx_3);
  double expr272 = (0.4 * expr3 * Bx_5);
  double expr273 = (Bx_0 + expr240 + expr241 + expr271 + (expr4 * expr3 * Bx_4) + expr272 + expr244 + expr245 +
    expr246);
  double expr274 = ((expr128 * expr227) + ((expr134 * expr224) - (expr140 * expr273)));
  double expr275 = -(expr274);
  double expr276 = (Bx_0 + expr250 + expr271 + (-0.5 * expr3 * Bx_5) + expr244 + expr251);
  double expr277 = ((expr145 * expr233) + ((expr147 * expr232) - (expr149 * expr276)));
  double expr278 = -(expr277);
  double expr279 = (Bx_0 + expr255 + expr241 + expr271 + (expr3 * expr3 * Bx_4) + expr272 + expr244 + expr256 +
    expr246);
  double expr280 = ((expr152 * expr237) + ((expr154 * expr236) - (expr156 * expr279)));
  double expr281 = -(expr280);
  double expr282 = ((expr12 * expr36) - ((expr28 * expr20) - (expr182 * expr247)));
  double expr283 = ((expr57 * expr66) - ((expr63 * expr60) - (expr192 * expr252)));
  double expr284 = ((expr76 * expr85) - ((expr82 * expr79) - (expr202 * expr257)));
  double expr285 = ((expr95 * expr104) - ((expr101 * expr98) - (expr212 * expr262)));
  double expr286 = ((expr112 * expr115) - ((expr114 * expr113) - (expr216 * expr265)));
  double expr287 = ((expr119 * expr122) - ((expr121 * expr120) - (expr220 * expr268)));
  double expr288 = ((expr128 * expr137) - ((expr134 * expr131) - (expr230 * expr273)));
  double expr289 = ((expr145 * expr148) - ((expr147 * expr146) - (expr234 * expr276)));
  double expr290 = ((expr152 * expr155) - ((expr154 * expr153) - (expr238 * expr279)));
  double expr291 = (3.0 * expr4);
  double expr292 = (3.0 * 0.0);
  double expr293 = (3.0 * expr3);
  double expr294 = -(expr53);
  double expr295 = -(expr73);
  double expr296 = -(expr92);
  double expr297 = -(expr111);
  double expr298 = -(expr118);
  double expr299 = -(expr125);
  double expr300 = -(expr144);
  double expr301 = -(expr151);
  double expr302 = -(expr158);
  double expr303 = (expr2 * ((expr12 * expr247) - ((expr44 * expr174) - (expr182 * expr36))));
  double expr304 = (expr2 * ((expr57 * expr252) - ((expr69 * expr189) - (expr192 * expr66))));
  double expr305 = (expr2 * ((expr76 * expr257) - ((expr88 * expr199) - (expr202 * expr85))));
  double expr306 = (expr2 * ((expr95 * expr262) - ((expr107 * expr209) - (expr212 * expr104))));
  double expr307 = (expr2 * ((expr112 * expr265) - ((expr116 * expr215) - (expr216 * expr115))));
  double expr308 = (expr2 * ((expr119 * expr268) - ((expr123 * expr219) - (expr220 * expr122))));
  double expr309 = (expr2 * ((expr128 * expr273) - ((expr140 * expr227) - (expr230 * expr137))));
  double expr310 = (expr2 * ((expr145 * expr276) - ((expr149 * expr233) - (expr234 * expr148))));
  double expr311 = (expr2 * ((expr152 * expr279) - ((expr156 * expr237) - (expr238 * expr155))));
  double expr312 = -(((expr12 * expr52) + ((expr44 * expr20) - (expr182 * expr166))));
  double expr313 = -(((expr57 * expr72) + ((expr69 * expr60) - (expr192 * expr186))));
  double expr314 = -(((expr76 * expr91) + ((expr88 * expr79) - (expr202 * expr196))));
  double expr315 = -(((expr95 * expr110) + ((expr107 * expr98) - (expr212 * expr206))));
  double expr316 = -(((expr112 * expr117) + ((expr116 * expr113) - (expr216 * expr214))));
  double expr317 = -(((expr119 * expr124) + ((expr123 * expr120) - (expr220 * expr218))));
  double expr318 = -(((expr128 * expr143) + ((expr140 * expr131) - (expr230 * expr224))));
  double expr319 = -(((expr145 * expr150) + ((expr149 * expr146) - (expr234 * expr232))));
  double expr320 = -(((expr152 * expr157) + ((expr156 * expr153) - (expr238 * expr236))));

  volume_integral->dg_volume_integral_Dx_0 = 0.0;
  volume_integral->dg_volume_integral_Dx_1 = 0.0;
  volume_integral->dg_volume_integral_Dx_2 = 0.0;
  volume_integral->dg_volume_integral_Dx_3 = ((expr1 * expr1 * expr294) + (expr54 * expr1 * expr295) + (expr1 * expr1 *
    expr296) + (expr1 * expr54 * expr297) + (expr54 * expr54 * expr298) + (expr1 * expr54 * expr299) + (expr1 * expr1 *
    expr300) + (expr54 * expr1 * expr301) + (expr1 * expr1 * expr302));
  volume_integral->dg_volume_integral_Dx_4 = ((expr1 * expr1 * expr4 * expr294) + (expr1 * expr1 * expr3 * expr296) +
    (expr1 * expr54 * expr4 * expr297) + (expr1 * expr54 * expr3 * expr299) + (expr1 * expr1 * expr4 * expr300) + (expr1
    * expr1 * expr3 * expr302));
  volume_integral->dg_volume_integral_Dx_5 = ((expr1 * expr1 * 0.4 * expr294) + (expr54 * expr1 * -0.5 * expr295) +
    (expr1 * expr1 * 0.4 * expr296) + (expr1 * expr54 * 0.4 * expr297) + (expr54 * expr54 * -0.5 * expr298) + (expr1 *
    expr54 * 0.4 * expr299) + (expr1 * expr1 * 0.4 * expr300) + (expr54 * expr1 * -0.5 * expr301) + (expr1 * expr1 * 0.4
    * expr302));
  volume_integral->dg_volume_integral_Dx_6 = ((expr1 * expr1 * expr291 * expr294) + (expr54 * expr1 * expr291 * expr295)
    + (expr1 * expr1 * expr291 * expr296) + (expr1 * expr54 * expr292 * expr297) + (expr54 * expr54 * expr292 * expr298)
    + (expr1 * expr54 * expr292 * expr299) + (expr1 * expr1 * expr293 * expr300) + (expr54 * expr1 * expr293 * expr301)
    + (expr1 * expr1 * expr293 * expr302));
  volume_integral->dg_volume_integral_Dx_7 = ((expr1 * expr1 * expr4 * expr291 * expr294) + (expr1 * expr1 * expr3 *
    expr291 * expr296) + (expr1 * expr54 * expr4 * expr292 * expr297) + (expr1 * expr54 * expr3 * expr292 * expr299) +
    (expr1 * expr1 * expr4 * expr293 * expr300) + (expr1 * expr1 * expr3 * expr293 * expr302));
  volume_integral->dg_volume_integral_Dx_8 = ((expr1 * expr1 * 0.4 * expr291 * expr294) + (expr54 * expr1 * -0.5 *
    expr291 * expr295) + (expr1 * expr1 * 0.4 * expr291 * expr296) + (expr1 * expr54 * 0.4 * expr292 * expr297) +
    (expr54 * expr54 * -0.5 * expr292 * expr298) + (expr1 * expr54 * 0.4 * expr292 * expr299) + (expr1 * expr1 * 0.4 *
    expr293 * expr300) + (expr54 * expr1 * -0.5 * expr293 * expr301) + (expr1 * expr1 * 0.4 * expr293 * expr302));

  volume_integral->dg_volume_integral_Dy_0 = 0.0;
  volume_integral->dg_volume_integral_Dy_1 = 0.0;
  volume_integral->dg_volume_integral_Dy_2 = 0.0;
  volume_integral->dg_volume_integral_Dy_3 = 0.0;
  volume_integral->dg_volume_integral_Dy_4 = 0.0;
  volume_integral->dg_volume_integral_Dy_5 = 0.0;
  volume_integral->dg_volume_integral_Dy_6 = 0.0;
  volume_integral->dg_volume_integral_Dy_7 = 0.0;
  volume_integral->dg_volume_integral_Dy_8 = 0.0;

  volume_integral->dg_volume_integral_Dz_0 = 0.0;
  volume_integral->dg_volume_integral_Dz_1 = 0.0;
  volume_integral->dg_volume_integral_Dz_2 = 0.0;
  volume_integral->dg_volume_integral_Dz_3 = ((expr1 * expr1 * expr303) + (expr54 * expr1 * expr304) + (expr1 * expr1 *
    expr305) + (expr1 * expr54 * expr306) + (expr54 * expr54 * expr307) + (expr1 * expr54 * expr308) + (expr1 * expr1 *
    expr309) + (expr54 * expr1 * expr310) + (expr1 * expr1 * expr311));
  volume_integral->dg_volume_integral_Dz_4 = ((expr1 * expr1 * expr4 * expr303) + (expr1 * expr1 * expr3 * expr305) +
    (expr1 * expr54 * expr4 * expr306) + (expr1 * expr54 * expr3 * expr308) + (expr1 * expr1 * expr4 * expr309) + (expr1
    * expr1 * expr3 * expr311));
  volume_integral->dg_volume_integral_Dz_5 = ((expr1 * expr1 * 0.4 * expr303) + (expr54 * expr1 * -0.5 * expr304) +
    (expr1 * expr1 * 0.4 * expr305) + (expr1 * expr54 * 0.4 * expr306) + (expr54 * expr54 * -0.5 * expr307) + (expr1 *
    expr54 * 0.4 * expr308) + (expr1 * expr1 * 0.4 * expr309) + (expr54 * expr1 * -0.5 * expr310) + (expr1 * expr1 * 0.4
    * expr311));
  volume_integral->dg_volume_integral_Dz_6 = ((expr1 * expr1 * expr291 * expr303) + (expr54 * expr1 * expr291 * expr304)
    + (expr1 * expr1 * expr291 * expr305) + (expr1 * expr54 * expr292 * expr306) + (expr54 * expr54 * expr292 * expr307)
    + (expr1 * expr54 * expr292 * expr308) + (expr1 * expr1 * expr293 * expr309) + (expr54 * expr1 * expr293 * expr310)
    + (expr1 * expr1 * expr293 * expr311));
  volume_integral->dg_volume_integral_Dz_7 = ((expr1 * expr1 * expr4 * expr291 * expr303) + (expr1 * expr1 * expr3 *
    expr291 * expr305) + (expr1 * expr54 * expr4 * expr292 * expr306) + (expr1 * expr54 * expr3 * expr292 * expr308) +
    (expr1 * expr1 * expr4 * expr293 * expr309) + (expr1 * expr1 * expr3 * expr293 * expr311));
  volume_integral->dg_volume_integral_Dz_8 = ((expr1 * expr1 * 0.4 * expr291 * expr303) + (expr54 * expr1 * -0.5 *
    expr291 * expr304) + (expr1 * expr1 * 0.4 * expr291 * expr305) + (expr1 * expr54 * 0.4 * expr292 * expr306) +
    (expr54 * expr54 * -0.5 * expr292 * expr307) + (expr1 * expr54 * 0.4 * expr292 * expr308) + (expr1 * expr1 * 0.4 *
    expr293 * expr309) + (expr54 * expr1 * -0.5 * expr293 * expr310) + (expr1 * expr1 * 0.4 * expr293 * expr311));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = ((expr1 * expr1 * expr248) + (expr54 * expr1 * expr253) + (expr1 * expr1 *
    expr258) + (expr1 * expr54 * expr263) + (expr54 * expr54 * expr266) + (expr1 * expr54 * expr269) + (expr1 * expr1 *
    expr274) + (expr54 * expr1 * expr277) + (expr1 * expr1 * expr280));
  volume_integral->dg_volume_integral_Bx_4 = ((expr1 * expr1 * expr4 * expr248) + (expr1 * expr1 * expr3 * expr258) +
    (expr1 * expr54 * expr4 * expr263) + (expr1 * expr54 * expr3 * expr269) + (expr1 * expr1 * expr4 * expr274) + (expr1
    * expr1 * expr3 * expr280));
  volume_integral->dg_volume_integral_Bx_5 = ((expr1 * expr1 * 0.4 * expr248) + (expr54 * expr1 * -0.5 * expr253) +
    (expr1 * expr1 * 0.4 * expr258) + (expr1 * expr54 * 0.4 * expr263) + (expr54 * expr54 * -0.5 * expr266) + (expr1 *
    expr54 * 0.4 * expr269) + (expr1 * expr1 * 0.4 * expr274) + (expr54 * expr1 * -0.5 * expr277) + (expr1 * expr1 * 0.4
    * expr280));
  volume_integral->dg_volume_integral_Bx_6 = ((expr1 * expr1 * expr291 * expr248) + (expr54 * expr1 * expr291 * expr253)
    + (expr1 * expr1 * expr291 * expr258) + (expr1 * expr54 * expr292 * expr263) + (expr54 * expr54 * expr292 * expr266)
    + (expr1 * expr54 * expr292 * expr269) + (expr1 * expr1 * expr293 * expr274) + (expr54 * expr1 * expr293 * expr277)
    + (expr1 * expr1 * expr293 * expr280));
  volume_integral->dg_volume_integral_Bx_7 = ((expr1 * expr1 * expr4 * expr291 * expr248) + (expr1 * expr1 * expr3 *
    expr291 * expr258) + (expr1 * expr54 * expr4 * expr292 * expr263) + (expr1 * expr54 * expr3 * expr292 * expr269) +
    (expr1 * expr1 * expr4 * expr293 * expr274) + (expr1 * expr1 * expr3 * expr293 * expr280));
  volume_integral->dg_volume_integral_Bx_8 = ((expr1 * expr1 * 0.4 * expr291 * expr248) + (expr54 * expr1 * -0.5 *
    expr291 * expr253) + (expr1 * expr1 * 0.4 * expr291 * expr258) + (expr1 * expr54 * 0.4 * expr292 * expr263) +
    (expr54 * expr54 * -0.5 * expr292 * expr266) + (expr1 * expr54 * 0.4 * expr292 * expr269) + (expr1 * expr1 * 0.4 *
    expr293 * expr274) + (expr54 * expr1 * -0.5 * expr293 * expr277) + (expr1 * expr1 * 0.4 * expr293 * expr280));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = 0.0;
  volume_integral->dg_volume_integral_By_4 = 0.0;
  volume_integral->dg_volume_integral_By_5 = 0.0;
  volume_integral->dg_volume_integral_By_6 = 0.0;
  volume_integral->dg_volume_integral_By_7 = 0.0;
  volume_integral->dg_volume_integral_By_8 = 0.0;

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = ((expr1 * expr1 * expr312) + (expr54 * expr1 * expr313) + (expr1 * expr1 *
    expr314) + (expr1 * expr54 * expr315) + (expr54 * expr54 * expr316) + (expr1 * expr54 * expr317) + (expr1 * expr1 *
    expr318) + (expr54 * expr1 * expr319) + (expr1 * expr1 * expr320));
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * expr4 * expr312) + (expr1 * expr1 * expr3 * expr314) +
    (expr1 * expr54 * expr4 * expr315) + (expr1 * expr54 * expr3 * expr317) + (expr1 * expr1 * expr4 * expr318) + (expr1
    * expr1 * expr3 * expr320));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * 0.4 * expr312) + (expr54 * expr1 * -0.5 * expr313) +
    (expr1 * expr1 * 0.4 * expr314) + (expr1 * expr54 * 0.4 * expr315) + (expr54 * expr54 * -0.5 * expr316) + (expr1 *
    expr54 * 0.4 * expr317) + (expr1 * expr1 * 0.4 * expr318) + (expr54 * expr1 * -0.5 * expr319) + (expr1 * expr1 * 0.4
    * expr320));
  volume_integral->dg_volume_integral_Bz_6 = ((expr1 * expr1 * expr291 * expr312) + (expr54 * expr1 * expr291 * expr313)
    + (expr1 * expr1 * expr291 * expr314) + (expr1 * expr54 * expr292 * expr315) + (expr54 * expr54 * expr292 * expr316)
    + (expr1 * expr54 * expr292 * expr317) + (expr1 * expr1 * expr293 * expr318) + (expr54 * expr1 * expr293 * expr319)
    + (expr1 * expr1 * expr293 * expr320));
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * expr4 * expr291 * expr312) + (expr1 * expr1 * expr3 *
    expr291 * expr314) + (expr1 * expr54 * expr4 * expr292 * expr315) + (expr1 * expr54 * expr3 * expr292 * expr317) +
    (expr1 * expr1 * expr4 * expr293 * expr318) + (expr1 * expr1 * expr3 * expr293 * expr320));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * 0.4 * expr291 * expr312) + (expr54 * expr1 * -0.5 *
    expr291 * expr313) + (expr1 * expr1 * 0.4 * expr291 * expr314) + (expr1 * expr54 * 0.4 * expr292 * expr315) +
    (expr54 * expr54 * -0.5 * expr292 * expr316) + (expr1 * expr54 * 0.4 * expr292 * expr317) + (expr1 * expr1 * 0.4 *
    expr293 * expr318) + (expr54 * expr1 * -0.5 * expr293 * expr319) + (expr1 * expr1 * 0.4 * expr293 * expr320));

  volume_integral->dg_volume_integral_alpha_0 = 0.0;
  volume_integral->dg_volume_integral_alpha_1 = 0.0;
  volume_integral->dg_volume_integral_alpha_2 = 0.0;
  volume_integral->dg_volume_integral_alpha_3 = 0.0;
  volume_integral->dg_volume_integral_alpha_4 = 0.0;
  volume_integral->dg_volume_integral_alpha_5 = 0.0;
  volume_integral->dg_volume_integral_alpha_6 = 0.0;
  volume_integral->dg_volume_integral_alpha_7 = 0.0;
  volume_integral->dg_volume_integral_alpha_8 = 0.0;

  volume_integral->dg_volume_integral_beta_x_0 = 0.0;
  volume_integral->dg_volume_integral_beta_x_1 = 0.0;
  volume_integral->dg_volume_integral_beta_x_2 = 0.0;
  volume_integral->dg_volume_integral_beta_x_3 = 0.0;
  volume_integral->dg_volume_integral_beta_x_4 = 0.0;
  volume_integral->dg_volume_integral_beta_x_5 = 0.0;
  volume_integral->dg_volume_integral_beta_x_6 = 0.0;
  volume_integral->dg_volume_integral_beta_x_7 = 0.0;
  volume_integral->dg_volume_integral_beta_x_8 = 0.0;

  volume_integral->dg_volume_integral_beta_y_0 = 0.0;
  volume_integral->dg_volume_integral_beta_y_1 = 0.0;
  volume_integral->dg_volume_integral_beta_y_2 = 0.0;
  volume_integral->dg_volume_integral_beta_y_3 = 0.0;
  volume_integral->dg_volume_integral_beta_y_4 = 0.0;
  volume_integral->dg_volume_integral_beta_y_5 = 0.0;
  volume_integral->dg_volume_integral_beta_y_6 = 0.0;
  volume_integral->dg_volume_integral_beta_y_7 = 0.0;
  volume_integral->dg_volume_integral_beta_y_8 = 0.0;

  volume_integral->dg_volume_integral_beta_z_0 = 0.0;
  volume_integral->dg_volume_integral_beta_z_1 = 0.0;
  volume_integral->dg_volume_integral_beta_z_2 = 0.0;
  volume_integral->dg_volume_integral_beta_z_3 = 0.0;
  volume_integral->dg_volume_integral_beta_z_4 = 0.0;
  volume_integral->dg_volume_integral_beta_z_5 = 0.0;
  volume_integral->dg_volume_integral_beta_z_6 = 0.0;
  volume_integral->dg_volume_integral_beta_z_7 = 0.0;
  volume_integral->dg_volume_integral_beta_z_8 = 0.0;
}

static inline gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_volume_integrals_2D
create_volume_integrals()
{
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_x_volume_integral;
  volume_integrals.y_volume_integral = gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_y_volume_integral;

  return volume_integrals;
}

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_evaluate_reference(const double xi, const double eta, const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state,
    gr_maxwell_2d_state *U_eval)
{
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis x_basis;
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_x_basis(xi, &x_basis);
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_basis y_basis;
  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_y_basis(eta, &y_basis);

  U_eval->Dx = 
    (dg_state->dg_state_Dx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dx_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Dx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dx_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dx_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Dx_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dx_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dx_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Dy = 
    (dg_state->dg_state_Dy_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dy_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dy_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Dy_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dy_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dy_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Dy_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dy_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dy_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Dz = 
    (dg_state->dg_state_Dz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dz_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Dz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dz_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dz_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Dz_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Dz_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Dz_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Bx = 
    (dg_state->dg_state_Bx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bx_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->By = 
    (dg_state->dg_state_By_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_By_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_By_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Bz = 
    (dg_state->dg_state_Bz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bz_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->alpha = 
    (dg_state->dg_state_alpha_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_alpha_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_alpha_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_alpha_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_alpha_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_alpha_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_alpha_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_alpha_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_alpha_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->beta_x = 
    (dg_state->dg_state_beta_x_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_x_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_x_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_beta_x_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_x_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_x_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_beta_x_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_x_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_x_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->beta_y = 
    (dg_state->dg_state_beta_y_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_y_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_y_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_beta_y_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_y_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_y_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_beta_y_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_y_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_y_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->beta_z = 
    (dg_state->dg_state_beta_z_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_z_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_z_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_beta_z_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_z_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_z_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_beta_z_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_beta_z_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_beta_z_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);
}

static inline void
gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_evaluate(const gr_maxwell_2d_coordinates *C_L, const gr_maxwell_2d_coordinates *C,
  const gr_maxwell_2d_coordinates *C_R, const gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_state *dg_state,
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

  gr_maxwell_2d_p2_modal_dg_gr_maxwell_2d_evaluate_reference(xi, eta, dg_state, U_eval);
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
                    