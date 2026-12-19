
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
} gr_hyperbolic_maxwell_2d_coordinates;

typedef struct {
  double Dx;
  double Dy;
  double Dz;
  double Bx;
  double By;
  double Bz;
  double phi;
  double psi;
  double alpha;
  double beta_x;
  double beta_y;
  double beta_z;
} gr_hyperbolic_maxwell_2d_state;

static inline bool
gr_hyperbolic_maxwell_2d_state_valid(const gr_hyperbolic_maxwell_2d_state *U)
{
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;
  
  return (alpha > 0.0);
}

typedef struct {
  double c;
  double chi;
  double gamma;
} gr_hyperbolic_maxwell_2d_parameters;

static inline bool
gr_hyperbolic_maxwell_2d_parameters_valid(const gr_hyperbolic_maxwell_2d_parameters *P)
{
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  return (c > 0.0 && chi >= 0.0 && gamma >= 0.0 && chi <= c && gamma <= c);
}

typedef struct {
  double flux_Dx;
  double flux_Dy;
  double flux_Dz;
  double flux_Bx;
  double flux_By;
  double flux_Bz;
  double flux_phi;
  double flux_psi;
  double flux_alpha;
  double flux_beta_x;
  double flux_beta_y;
  double flux_beta_z;
} gr_hyperbolic_maxwell_2d_flux;

typedef struct {
  void (*x_flux)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_flux *flux);
  void (*y_flux)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_flux *flux);
} gr_hyperbolic_maxwell_2d_fluxes_2D;

static inline void
gr_hyperbolic_maxwell_2d_x_flux(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;

  double expr1 = (c * c);
  double expr2 = (expr1 * (chi * phi));
  double expr3 = (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))));
  double expr4 = ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)));
  double expr5 = (gamma * psi);
  double expr6 = ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)));
  double expr7 = ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)));
  double expr8 = ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By)));
  double expr9 = ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)));

  flux->flux_Dx = expr2;
  flux->flux_Dy = expr3;
  flux->flux_Dz = -((expr1 * expr4));
  flux->flux_Bx = expr5;
  flux->flux_By = -(expr6);
  flux->flux_Bz = expr7;
  flux->flux_phi = (chi * expr8);
  flux->flux_psi = (expr1 * (gamma * expr9));
  flux->flux_alpha = 0.0;
  flux->flux_beta_x = 0.0;
  flux->flux_beta_y = 0.0;
  flux->flux_beta_z = 0.0;
}

static inline void
gr_hyperbolic_maxwell_2d_y_flux(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;

  double expr1 = (c * c);
  double expr2 = (expr1 * (chi * phi));
  double expr3 = (expr1 * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))));
  double expr4 = ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)));
  double expr5 = (gamma * psi);
  double expr6 = ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)));
  double expr7 = ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)));
  double expr8 = ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By)));
  double expr9 = ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)));

  flux->flux_Dx = -(expr3);
  flux->flux_Dy = expr2;
  flux->flux_Dz = (expr1 * expr9);
  flux->flux_Bx = expr6;
  flux->flux_By = expr5;
  flux->flux_Bz = -(expr8);
  flux->flux_phi = (chi * expr7);
  flux->flux_psi = (expr1 * (gamma * expr4));
  flux->flux_alpha = 0.0;
  flux->flux_beta_x = 0.0;
  flux->flux_beta_y = 0.0;
  flux->flux_beta_z = 0.0;
}

static inline gr_hyperbolic_maxwell_2d_fluxes_2D
create_fluxes()
{
  gr_hyperbolic_maxwell_2d_fluxes_2D fluxes;

  fluxes.x_flux = gr_hyperbolic_maxwell_2d_x_flux;
  fluxes.y_flux = gr_hyperbolic_maxwell_2d_y_flux;
  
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
  double mu11;
  double mu12;
} gr_hyperbolic_maxwell_2d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_wavespeed *wavespeed);
  void (*y_wavespeed)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_wavespeed *wavespeed);
} gr_hyperbolic_maxwell_2d_wavespeed_estimate_2D;

static inline void
gr_hyperbolic_maxwell_2d_x_wavespeed(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;

  double expr1 = (alpha * c);
  double expr2 = (expr1 - beta_x);
  double expr3 = (expr2 * gamma);
  double expr4 = (expr2 * chi);
  double expr5 = -(expr1);
  double expr6 = (expr5 - beta_x);
  double expr7 = (expr1 - beta_y);
  double expr8 = (expr7 * gamma);
  double expr9 = (expr7 * chi);
  double expr10 = (expr5 - beta_y);

  wavespeed->mu1 = -(expr3);
  wavespeed->mu2 = expr3;
  wavespeed->mu3 = -(expr4);
  wavespeed->mu4 = expr4;
  wavespeed->mu5 = expr6;
  wavespeed->mu6 = expr6;
  wavespeed->mu7 = expr2;
  wavespeed->mu8 = expr2;
  wavespeed->mu9 = 0.0;
  wavespeed->mu10 = 0.0;
  wavespeed->mu11 = 0.0;
  wavespeed->mu12 = 0.0;
}

static inline void
gr_hyperbolic_maxwell_2d_y_wavespeed(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
  double alpha = U->alpha;
  double beta_x = U->beta_x;
  double beta_y = U->beta_y;
  double beta_z = U->beta_z;

  double expr1 = (alpha * c);
  double expr2 = (expr1 - beta_x);
  double expr3 = (expr2 * gamma);
  double expr4 = (expr2 * chi);
  double expr5 = -(expr1);
  double expr6 = (expr5 - beta_x);
  double expr7 = (expr1 - beta_y);
  double expr8 = (expr7 * gamma);
  double expr9 = (expr7 * chi);
  double expr10 = (expr5 - beta_y);

  wavespeed->mu1 = -(expr8);
  wavespeed->mu2 = expr8;
  wavespeed->mu3 = -(expr9);
  wavespeed->mu4 = expr9;
  wavespeed->mu5 = expr10;
  wavespeed->mu6 = expr10;
  wavespeed->mu7 = expr7;
  wavespeed->mu8 = expr7;
  wavespeed->mu9 = 0.0;
  wavespeed->mu10 = 0.0;
  wavespeed->mu11 = 0.0;
  wavespeed->mu12 = 0.0;
}

static inline gr_hyperbolic_maxwell_2d_wavespeed_estimate_2D
create_wavespeeds()
{
  gr_hyperbolic_maxwell_2d_wavespeed_estimate_2D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = gr_hyperbolic_maxwell_2d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = gr_hyperbolic_maxwell_2d_y_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double Dx_x;
  double Dy_x;
  double Dz_x;
  double Bx_x;
  double By_x;
  double Bz_x;
  double phi_x;
  double psi_x;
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
  double phi_y;
  double psi_y;
  double alpha_y;
  double beta_x_y;
  double beta_y_y;
  double beta_z_y;
} gr_hyperbolic_maxwell_2d_gradient;

typedef struct {
  double diffusive_flux_Dx;
  double diffusive_flux_Dy;
  double diffusive_flux_Dz;
  double diffusive_flux_Bx;
  double diffusive_flux_By;
  double diffusive_flux_Bz;
  double diffusive_flux_phi;
  double diffusive_flux_psi;
  double diffusive_flux_alpha;
  double diffusive_flux_beta_x;
  double diffusive_flux_beta_y;
  double diffusive_flux_beta_z;
} gr_hyperbolic_maxwell_2d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_gradient *DU, gr_hyperbolic_maxwell_2d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_gradient *DU, gr_hyperbolic_maxwell_2d_diffusive_flux *flux);
} gr_hyperbolic_maxwell_2d_diffusive_fluxes_2D;

static inline void
gr_hyperbolic_maxwell_2d_x_diffusive_flux(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_gradient *DU, gr_hyperbolic_maxwell_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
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
  double phi_x = DU->phi_x;
  double psi_x = DU->psi_x;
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
  double phi_y = DU->phi_y;
  double psi_y = DU->psi_y;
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
  diffusive_flux->diffusive_flux_phi = 0.0;
  diffusive_flux->diffusive_flux_psi = 0.0;
  diffusive_flux->diffusive_flux_alpha = 0.0;
  diffusive_flux->diffusive_flux_beta_x = 0.0;
  diffusive_flux->diffusive_flux_beta_y = 0.0;
  diffusive_flux->diffusive_flux_beta_z = 0.0;
}

static inline void
gr_hyperbolic_maxwell_2d_y_diffusive_flux(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_gradient *DU, gr_hyperbolic_maxwell_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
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
  double phi_x = DU->phi_x;
  double psi_x = DU->psi_x;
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
  double phi_y = DU->phi_y;
  double psi_y = DU->psi_y;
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
  diffusive_flux->diffusive_flux_phi = 0.0;
  diffusive_flux->diffusive_flux_psi = 0.0;
  diffusive_flux->diffusive_flux_alpha = 0.0;
  diffusive_flux->diffusive_flux_beta_x = 0.0;
  diffusive_flux->diffusive_flux_beta_y = 0.0;
  diffusive_flux->diffusive_flux_beta_z = 0.0;
}

static inline gr_hyperbolic_maxwell_2d_diffusive_fluxes_2D
create_diffusive_fluxes()
{
  gr_hyperbolic_maxwell_2d_diffusive_fluxes_2D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = gr_hyperbolic_maxwell_2d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = gr_hyperbolic_maxwell_2d_y_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_Dx;
  double source_Dy;
  double source_Dz;
  double source_Bx;
  double source_By;
  double source_Bz;
  double source_phi;
  double source_psi;
  double source_alpha;
  double source_beta_x;
  double source_beta_y;
  double source_beta_z;
} gr_hyperbolic_maxwell_2d_source;

static inline void
gr_hyperbolic_maxwell_2d_source_term(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_source *source)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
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
  source->source_phi = 0.0;
  source->source_psi = 0.0;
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
  double mu11;
  double mu12;
} gr_hyperbolic_maxwell_2d_source_speed;

static inline void
gr_hyperbolic_maxwell_2d_source_speed_estimate(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_state *U, gr_hyperbolic_maxwell_2d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Dx = U->Dx;
  double Dy = U->Dy;
  double Dz = U->Dz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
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
  source_speed->mu11 = 0.0;
  source_speed->mu12 = 0.0;
}

typedef struct {
  double wave_Dx;
  double wave_Dy;
  double wave_Dz;
  double wave_Bx;
  double wave_By;
  double wave_Bz;
  double wave_phi;
  double wave_psi;
  double wave_alpha;
  double wave_beta_x;
  double wave_beta_y;
  double wave_beta_z;
} gr_hyperbolic_maxwell_2d_hll_wave;

typedef struct {
  gr_hyperbolic_maxwell_2d_hll_wave wave1;
  gr_hyperbolic_maxwell_2d_hll_wave wave2;
} gr_hyperbolic_maxwell_2d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_wave_family *wave_family);
  void (*y_wave_family)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_wave_family *wave_family);
} gr_hyperbolic_maxwell_2d_hll_waves_2D;

static inline void
gr_hyperbolic_maxwell_2d_hll_x_wave_family(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_wave_family *wave_family)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double alpha_L = U_L->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  double expr1 = (Dx_R - Dx_L);
  double expr2 = (0.5 * expr1);
  double expr3 = (alpha_L * c);
  double expr4 = -(expr3);
  double expr5 = (alpha_R * c);
  double expr6 = -(expr5);
  double expr7 = fmin((expr4 - beta_x_L), (expr6 - beta_x_R));
  double expr8 = fmax((expr3 - beta_x_L), (expr5 - beta_x_R));
  double expr9 = (expr7 + expr8);
  double expr10 = (c * c);
  double expr11 = ((expr10 * (chi * phi_R)) - (expr10 * (chi * phi_L)));
  double expr12 = (expr8 - expr7);
  double expr13 = (((0.5 * (expr9 * expr1)) - expr11) / expr12);
  double expr14 = (Dy_R - Dy_L);
  double expr15 = (0.5 * expr14);
  double expr16 = (expr10 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))));
  double expr17 = (expr10 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))));
  double expr18 = (((0.5 * (expr9 * expr14)) - (expr16 - expr17)) / expr12);
  double expr19 = (Dz_R - Dz_L);
  double expr20 = (0.5 * expr19);
  double expr21 = ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R)));
  double expr22 = ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)));
  double expr23 = (((0.5 * (expr9 * expr19)) - (-((expr10 * expr21)) - -((expr10 * expr22)))) / expr12);
  double expr24 = (Bx_R - Bx_L);
  double expr25 = (0.5 * expr24);
  double expr26 = ((gamma * psi_R) - (gamma * psi_L));
  double expr27 = (((0.5 * (expr9 * expr24)) - expr26) / expr12);
  double expr28 = (By_R - By_L);
  double expr29 = (0.5 * expr28);
  double expr30 = ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)));
  double expr31 = ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)));
  double expr32 = (((0.5 * (expr9 * expr28)) - (-(expr30) - -(expr31))) / expr12);
  double expr33 = (Bz_R - Bz_L);
  double expr34 = (0.5 * expr33);
  double expr35 = ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R)));
  double expr36 = ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)));
  double expr37 = (((0.5 * (expr9 * expr33)) - (expr35 - expr36)) / expr12);
  double expr38 = (phi_R - phi_L);
  double expr39 = (0.5 * expr38);
  double expr40 = ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R)));
  double expr41 = ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)));
  double expr42 = (((0.5 * (expr9 * expr38)) - ((chi * expr40) - (chi * expr41))) / expr12);
  double expr43 = (psi_R - psi_L);
  double expr44 = (0.5 * expr43);
  double expr45 = ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R)));
  double expr46 = ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)));
  double expr47 = (((0.5 * (expr9 * expr43)) - ((expr10 * (gamma * expr45)) - (expr10 * (gamma * expr46)))) / expr12);
  double expr48 = (alpha_R - alpha_L);
  double expr49 = (0.5 * expr48);
  double expr50 = (0.0 - 0.0);
  double expr51 = (((0.5 * (expr9 * expr48)) - expr50) / expr12);
  double expr52 = (beta_x_R - beta_x_L);
  double expr53 = (0.5 * expr52);
  double expr54 = (((0.5 * (expr9 * expr52)) - expr50) / expr12);
  double expr55 = (beta_y_R - beta_y_L);
  double expr56 = (0.5 * expr55);
  double expr57 = (((0.5 * (expr9 * expr55)) - expr50) / expr12);
  double expr58 = (beta_z_R - beta_z_L);
  double expr59 = (0.5 * expr58);
  double expr60 = (((0.5 * (expr9 * expr58)) - expr50) / expr12);
  double expr61 = fmin((expr4 - beta_y_L), (expr6 - beta_y_R));
  double expr62 = fmax((expr3 - beta_y_L), (expr5 - beta_y_R));
  double expr63 = (expr61 + expr62);
  double expr64 = (expr62 - expr61);
  double expr65 = (((0.5 * (expr63 * expr1)) - (-(expr16) - -(expr17))) / expr64);
  double expr66 = (((0.5 * (expr63 * expr14)) - expr11) / expr64);
  double expr67 = (((0.5 * (expr63 * expr19)) - ((expr10 * expr45) - (expr10 * expr46))) / expr64);
  double expr68 = (((0.5 * (expr63 * expr24)) - (expr30 - expr31)) / expr64);
  double expr69 = (((0.5 * (expr63 * expr28)) - expr26) / expr64);
  double expr70 = (((0.5 * (expr63 * expr33)) - (-(expr40) - -(expr41))) / expr64);
  double expr71 = (((0.5 * (expr63 * expr38)) - ((chi * expr35) - (chi * expr36))) / expr64);
  double expr72 = (((0.5 * (expr63 * expr43)) - ((expr10 * (gamma * expr21)) - (expr10 * (gamma * expr22)))) / expr64);
  double expr73 = (((0.5 * (expr63 * expr48)) - expr50) / expr64);
  double expr74 = (((0.5 * (expr63 * expr52)) - expr50) / expr64);
  double expr75 = (((0.5 * (expr63 * expr55)) - expr50) / expr64);
  double expr76 = (((0.5 * (expr63 * expr58)) - expr50) / expr64);

  wave_family->wave1.wave_Dx = (expr2 + expr13);
  wave_family->wave1.wave_Dy = (expr15 + expr18);
  wave_family->wave1.wave_Dz = (expr20 + expr23);
  wave_family->wave1.wave_Bx = (expr25 + expr27);
  wave_family->wave1.wave_By = (expr29 + expr32);
  wave_family->wave1.wave_Bz = (expr34 + expr37);
  wave_family->wave1.wave_phi = (expr39 + expr42);
  wave_family->wave1.wave_psi = (expr44 + expr47);
  wave_family->wave1.wave_alpha = (expr49 + expr51);
  wave_family->wave1.wave_beta_x = (expr53 + expr54);
  wave_family->wave1.wave_beta_y = (expr56 + expr57);
  wave_family->wave1.wave_beta_z = (expr59 + expr60);

  wave_family->wave2.wave_Dx = (expr2 - expr13);
  wave_family->wave2.wave_Dy = (expr15 - expr18);
  wave_family->wave2.wave_Dz = (expr20 - expr23);
  wave_family->wave2.wave_Bx = (expr25 - expr27);
  wave_family->wave2.wave_By = (expr29 - expr32);
  wave_family->wave2.wave_Bz = (expr34 - expr37);
  wave_family->wave2.wave_phi = (expr39 - expr42);
  wave_family->wave2.wave_psi = (expr44 - expr47);
  wave_family->wave2.wave_alpha = (expr49 - expr51);
  wave_family->wave2.wave_beta_x = (expr53 - expr54);
  wave_family->wave2.wave_beta_y = (expr56 - expr57);
  wave_family->wave2.wave_beta_z = (expr59 - expr60);
}

static inline void
gr_hyperbolic_maxwell_2d_hll_y_wave_family(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_wave_family *wave_family)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double alpha_L = U_L->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  double expr1 = (Dx_R - Dx_L);
  double expr2 = (0.5 * expr1);
  double expr3 = (alpha_L * c);
  double expr4 = -(expr3);
  double expr5 = (alpha_R * c);
  double expr6 = -(expr5);
  double expr7 = fmin((expr4 - beta_x_L), (expr6 - beta_x_R));
  double expr8 = fmax((expr3 - beta_x_L), (expr5 - beta_x_R));
  double expr9 = (expr7 + expr8);
  double expr10 = (c * c);
  double expr11 = ((expr10 * (chi * phi_R)) - (expr10 * (chi * phi_L)));
  double expr12 = (expr8 - expr7);
  double expr13 = (((0.5 * (expr9 * expr1)) - expr11) / expr12);
  double expr14 = (Dy_R - Dy_L);
  double expr15 = (0.5 * expr14);
  double expr16 = (expr10 * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R * Dx_R))));
  double expr17 = (expr10 * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))));
  double expr18 = (((0.5 * (expr9 * expr14)) - (expr16 - expr17)) / expr12);
  double expr19 = (Dz_R - Dz_L);
  double expr20 = (0.5 * expr19);
  double expr21 = ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R * Dx_R)));
  double expr22 = ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)));
  double expr23 = (((0.5 * (expr9 * expr19)) - (-((expr10 * expr21)) - -((expr10 * expr22)))) / expr12);
  double expr24 = (Bx_R - Bx_L);
  double expr25 = (0.5 * expr24);
  double expr26 = ((gamma * psi_R) - (gamma * psi_L));
  double expr27 = (((0.5 * (expr9 * expr24)) - expr26) / expr12);
  double expr28 = (By_R - By_L);
  double expr29 = (0.5 * expr28);
  double expr30 = ((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R)));
  double expr31 = ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)));
  double expr32 = (((0.5 * (expr9 * expr28)) - (-(expr30) - -(expr31))) / expr12);
  double expr33 = (Bz_R - Bz_L);
  double expr34 = (0.5 * expr33);
  double expr35 = ((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R)));
  double expr36 = ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)));
  double expr37 = (((0.5 * (expr9 * expr33)) - (expr35 - expr36)) / expr12);
  double expr38 = (phi_R - phi_L);
  double expr39 = (0.5 * expr38);
  double expr40 = ((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R)));
  double expr41 = ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)));
  double expr42 = (((0.5 * (expr9 * expr38)) - ((chi * expr40) - (chi * expr41))) / expr12);
  double expr43 = (psi_R - psi_L);
  double expr44 = (0.5 * expr43);
  double expr45 = ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R * Dy_R)));
  double expr46 = ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)));
  double expr47 = (((0.5 * (expr9 * expr43)) - ((expr10 * (gamma * expr45)) - (expr10 * (gamma * expr46)))) / expr12);
  double expr48 = (alpha_R - alpha_L);
  double expr49 = (0.5 * expr48);
  double expr50 = (0.0 - 0.0);
  double expr51 = (((0.5 * (expr9 * expr48)) - expr50) / expr12);
  double expr52 = (beta_x_R - beta_x_L);
  double expr53 = (0.5 * expr52);
  double expr54 = (((0.5 * (expr9 * expr52)) - expr50) / expr12);
  double expr55 = (beta_y_R - beta_y_L);
  double expr56 = (0.5 * expr55);
  double expr57 = (((0.5 * (expr9 * expr55)) - expr50) / expr12);
  double expr58 = (beta_z_R - beta_z_L);
  double expr59 = (0.5 * expr58);
  double expr60 = (((0.5 * (expr9 * expr58)) - expr50) / expr12);
  double expr61 = fmin((expr4 - beta_y_L), (expr6 - beta_y_R));
  double expr62 = fmax((expr3 - beta_y_L), (expr5 - beta_y_R));
  double expr63 = (expr61 + expr62);
  double expr64 = (expr62 - expr61);
  double expr65 = (((0.5 * (expr63 * expr1)) - (-(expr16) - -(expr17))) / expr64);
  double expr66 = (((0.5 * (expr63 * expr14)) - expr11) / expr64);
  double expr67 = (((0.5 * (expr63 * expr19)) - ((expr10 * expr45) - (expr10 * expr46))) / expr64);
  double expr68 = (((0.5 * (expr63 * expr24)) - (expr30 - expr31)) / expr64);
  double expr69 = (((0.5 * (expr63 * expr28)) - expr26) / expr64);
  double expr70 = (((0.5 * (expr63 * expr33)) - (-(expr40) - -(expr41))) / expr64);
  double expr71 = (((0.5 * (expr63 * expr38)) - ((chi * expr35) - (chi * expr36))) / expr64);
  double expr72 = (((0.5 * (expr63 * expr43)) - ((expr10 * (gamma * expr21)) - (expr10 * (gamma * expr22)))) / expr64);
  double expr73 = (((0.5 * (expr63 * expr48)) - expr50) / expr64);
  double expr74 = (((0.5 * (expr63 * expr52)) - expr50) / expr64);
  double expr75 = (((0.5 * (expr63 * expr55)) - expr50) / expr64);
  double expr76 = (((0.5 * (expr63 * expr58)) - expr50) / expr64);

  wave_family->wave1.wave_Dx = (expr2 + expr65);
  wave_family->wave1.wave_Dy = (expr15 + expr66);
  wave_family->wave1.wave_Dz = (expr20 + expr67);
  wave_family->wave1.wave_Bx = (expr25 + expr68);
  wave_family->wave1.wave_By = (expr29 + expr69);
  wave_family->wave1.wave_Bz = (expr34 + expr70);
  wave_family->wave1.wave_phi = (expr39 + expr71);
  wave_family->wave1.wave_psi = (expr44 + expr72);
  wave_family->wave1.wave_alpha = (expr49 + expr73);
  wave_family->wave1.wave_beta_x = (expr53 + expr74);
  wave_family->wave1.wave_beta_y = (expr56 + expr75);
  wave_family->wave1.wave_beta_z = (expr59 + expr76);

  wave_family->wave2.wave_Dx = (expr2 - expr65);
  wave_family->wave2.wave_Dy = (expr15 - expr66);
  wave_family->wave2.wave_Dz = (expr20 - expr67);
  wave_family->wave2.wave_Bx = (expr25 - expr68);
  wave_family->wave2.wave_By = (expr29 - expr69);
  wave_family->wave2.wave_Bz = (expr34 - expr70);
  wave_family->wave2.wave_phi = (expr39 - expr71);
  wave_family->wave2.wave_psi = (expr44 - expr72);
  wave_family->wave2.wave_alpha = (expr49 - expr73);
  wave_family->wave2.wave_beta_x = (expr53 - expr74);
  wave_family->wave2.wave_beta_y = (expr56 - expr75);
  wave_family->wave2.wave_beta_z = (expr59 - expr76);
}

static inline gr_hyperbolic_maxwell_2d_hll_waves_2D
create_waves()
{
  gr_hyperbolic_maxwell_2d_hll_waves_2D waves;

  waves.x_wave_family = gr_hyperbolic_maxwell_2d_hll_x_wave_family;
  waves.y_wave_family = gr_hyperbolic_maxwell_2d_hll_y_wave_family;
  
  return waves;
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_x_waves_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_x_wave_family(C, C, U, U, P, &wave_family);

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
  double phi_wave1 = wave_family.wave1.wave_phi;
  double phi_wave2 = wave_family.wave2.wave_phi;
  double psi_wave1 = wave_family.wave1.wave_psi;
  double psi_wave2 = wave_family.wave2.wave_psi;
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
    (fabs(phi_wave1) < 1.0e-8) && (fabs(phi_wave2) < 1.0e-8) &&
    (fabs(psi_wave1) < 1.0e-8) && (fabs(psi_wave2) < 1.0e-8) &&
    (fabs(alpha_wave1) < 1.0e-8) && (fabs(alpha_wave2) < 1.0e-8) &&
    (fabs(beta_x_wave1) < 1.0e-8) && (fabs(beta_x_wave2) < 1.0e-8) &&
    (fabs(beta_y_wave1) < 1.0e-8) && (fabs(beta_y_wave2) < 1.0e-8) &&
    (fabs(beta_z_wave1) < 1.0e-8) && (fabs(beta_z_wave2) < 1.0e-8));
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_y_waves_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_y_wave_family(C, C, U, U, P, &wave_family);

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
  double phi_wave1 = wave_family.wave1.wave_phi;
  double phi_wave2 = wave_family.wave2.wave_phi;
  double psi_wave1 = wave_family.wave1.wave_psi;
  double psi_wave2 = wave_family.wave2.wave_psi;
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
    (fabs(phi_wave1) < 1.0e-8) && (fabs(phi_wave2) < 1.0e-8) &&
    (fabs(psi_wave1) < 1.0e-8) && (fabs(psi_wave2) < 1.0e-8) &&
    (fabs(alpha_wave1) < 1.0e-8) && (fabs(alpha_wave2) < 1.0e-8) &&
    (fabs(beta_x_wave1) < 1.0e-8) && (fabs(beta_x_wave2) < 1.0e-8) &&
    (fabs(beta_y_wave1) < 1.0e-8) && (fabs(beta_y_wave2) < 1.0e-8) &&
    (fabs(beta_z_wave1) < 1.0e-8) && (fabs(beta_z_wave2) < 1.0e-8));
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_x_waves_valid(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R, const gr_hyperbolic_maxwell_2d_parameters *P)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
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
  double phi_jump = phi_R - phi_L;
  double psi_jump = psi_R - psi_L;
  double alpha_jump = alpha_R - alpha_L;
  double beta_x_jump = beta_x_R - beta_x_L;
  double beta_y_jump = beta_y_R - beta_y_L;
  double beta_z_jump = beta_z_R - beta_z_L;

  gr_hyperbolic_maxwell_2d_hll_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double Dx_wave_sum = wave_family.wave1.wave_Dx + wave_family.wave2.wave_Dx;
  double Dy_wave_sum = wave_family.wave1.wave_Dy + wave_family.wave2.wave_Dy;
  double Dz_wave_sum = wave_family.wave1.wave_Dz + wave_family.wave2.wave_Dz;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;
  double phi_wave_sum = wave_family.wave1.wave_phi + wave_family.wave2.wave_phi;
  double psi_wave_sum = wave_family.wave1.wave_psi + wave_family.wave2.wave_psi;
  double alpha_wave_sum = wave_family.wave1.wave_alpha + wave_family.wave2.wave_alpha;
  double beta_x_wave_sum = wave_family.wave1.wave_beta_x + wave_family.wave2.wave_beta_x;
  double beta_y_wave_sum = wave_family.wave1.wave_beta_y + wave_family.wave2.wave_beta_y;
  double beta_z_wave_sum = wave_family.wave1.wave_beta_z + wave_family.wave2.wave_beta_z;

  return (fabs(Dx_jump - Dx_wave_sum) < 1.0e-8) && (fabs(Dy_jump - Dy_wave_sum) < 1.0e-8) && (fabs(Dz_jump -
    Dz_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) && (fabs(By_jump - By_wave_sum) < 1.0e-8) &&
    (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8) && (fabs(phi_jump - phi_wave_sum) < 1.0e-8) && (fabs(psi_jump - psi_wave_sum)
    < 1.0e-8) && (fabs(alpha_jump - alpha_wave_sum) < 1.0e-8) && (fabs(beta_x_jump - beta_x_wave_sum) < 1.0e-8) &&
    (fabs(beta_y_jump - beta_y_wave_sum) < 1.0e-8) && (fabs(beta_z_jump - beta_z_wave_sum) < 1.0e-8);
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_y_waves_valid(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R, const gr_hyperbolic_maxwell_2d_parameters *P)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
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
  double phi_jump = phi_R - phi_L;
  double psi_jump = psi_R - psi_L;
  double alpha_jump = alpha_R - alpha_L;
  double beta_x_jump = beta_x_R - beta_x_L;
  double beta_y_jump = beta_y_R - beta_y_L;
  double beta_z_jump = beta_z_R - beta_z_L;

  gr_hyperbolic_maxwell_2d_hll_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double Dx_wave_sum = wave_family.wave1.wave_Dx + wave_family.wave2.wave_Dx;
  double Dy_wave_sum = wave_family.wave1.wave_Dy + wave_family.wave2.wave_Dy;
  double Dz_wave_sum = wave_family.wave1.wave_Dz + wave_family.wave2.wave_Dz;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;
  double phi_wave_sum = wave_family.wave1.wave_phi + wave_family.wave2.wave_phi;
  double psi_wave_sum = wave_family.wave1.wave_psi + wave_family.wave2.wave_psi;
  double alpha_wave_sum = wave_family.wave1.wave_alpha + wave_family.wave2.wave_alpha;
  double beta_x_wave_sum = wave_family.wave1.wave_beta_x + wave_family.wave2.wave_beta_x;
  double beta_y_wave_sum = wave_family.wave1.wave_beta_y + wave_family.wave2.wave_beta_y;
  double beta_z_wave_sum = wave_family.wave1.wave_beta_z + wave_family.wave2.wave_beta_z;

  return (fabs(Dx_jump - Dx_wave_sum) < 1.0e-8) && (fabs(Dy_jump - Dy_wave_sum) < 1.0e-8) && (fabs(Dz_jump -
    Dz_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) && (fabs(By_jump - By_wave_sum) < 1.0e-8) &&
    (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8) && (fabs(phi_jump - phi_wave_sum) < 1.0e-8) && (fabs(psi_jump - psi_wave_sum)
    < 1.0e-8) && (fabs(alpha_jump - alpha_wave_sum) < 1.0e-8) && (fabs(beta_x_jump - beta_x_wave_sum) < 1.0e-8) &&
    (fabs(beta_y_jump - beta_y_wave_sum) < 1.0e-8) && (fabs(beta_z_jump - beta_z_wave_sum) < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} gr_hyperbolic_maxwell_2d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_speed_family *speed_family);
  void (*y_speed_family)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_speed_family *speed_family);
} gr_hyperbolic_maxwell_2d_hll_speeds_2D;

static inline void
gr_hyperbolic_maxwell_2d_hll_x_speed_family(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_speed_family *speed_family)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double alpha_L = U_L->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  double expr1 = (alpha_L * c);
  double expr2 = -(expr1);
  double expr3 = (alpha_R * c);
  double expr4 = -(expr3);

  speed_family->speed1 = fmin((expr2 - beta_x_L), (expr4 - beta_x_R));
  speed_family->speed2 = fmax((expr1 - beta_x_L), (expr3 - beta_x_R));
}

static inline void
gr_hyperbolic_maxwell_2d_hll_y_speed_family(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_speed_family *speed_family)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double alpha_L = U_L->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  double expr1 = (alpha_L * c);
  double expr2 = -(expr1);
  double expr3 = (alpha_R * c);
  double expr4 = -(expr3);

  speed_family->speed1 = fmin((expr2 - beta_y_L), (expr4 - beta_y_R));
  speed_family->speed2 = fmax((expr1 - beta_y_L), (expr3 - beta_y_R));
}

static inline gr_hyperbolic_maxwell_2d_hll_speeds_2D
create_speeds()
{
  gr_hyperbolic_maxwell_2d_hll_speeds_2D speeds;

  speeds.x_speed_family = gr_hyperbolic_maxwell_2d_hll_x_speed_family;
  speeds.y_speed_family = gr_hyperbolic_maxwell_2d_hll_y_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_Dx;
  double fluctuation_Dy;
  double fluctuation_Dz;
  double fluctuation_Bx;
  double fluctuation_By;
  double fluctuation_Bz;
  double fluctuation_phi;
  double fluctuation_psi;
  double fluctuation_alpha;
  double fluctuation_beta_x;
  double fluctuation_beta_y;
  double fluctuation_beta_z;
} gr_hyperbolic_maxwell_2d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_fluctuation *fluctuation);
  void (*y_fluctuation)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_fluctuation *fluctuation);
} gr_hyperbolic_maxwell_2d_hll_fluctuations_2D;

static inline void
gr_hyperbolic_maxwell_2d_hll_x_left_fluctuation(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_fluctuation *left_fluctuation)
{
  gr_hyperbolic_maxwell_2d_hll_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_hyperbolic_maxwell_2d_hll_speed_family speed_family;
  gr_hyperbolic_maxwell_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  left_fluctuation->fluctuation_phi = 
    (wave_family.wave1.wave_phi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_phi * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmin(speed_family.speed2, 0.0));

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
gr_hyperbolic_maxwell_2d_hll_y_left_fluctuation(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_fluctuation *left_fluctuation)
{
  gr_hyperbolic_maxwell_2d_hll_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_hyperbolic_maxwell_2d_hll_speed_family speed_family;
  gr_hyperbolic_maxwell_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  left_fluctuation->fluctuation_phi = 
    (wave_family.wave1.wave_phi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_phi * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmin(speed_family.speed2, 0.0));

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
gr_hyperbolic_maxwell_2d_hll_x_right_fluctuation(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_fluctuation *right_fluctuation)
{
  gr_hyperbolic_maxwell_2d_hll_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_hyperbolic_maxwell_2d_hll_speed_family speed_family;
  gr_hyperbolic_maxwell_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  right_fluctuation->fluctuation_phi = 
    (wave_family.wave1.wave_phi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_phi * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmax(speed_family.speed2, 0.0));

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
gr_hyperbolic_maxwell_2d_hll_y_right_fluctuation(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_fluctuation *right_fluctuation)
{
  gr_hyperbolic_maxwell_2d_hll_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_hyperbolic_maxwell_2d_hll_speed_family speed_family;
  gr_hyperbolic_maxwell_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  right_fluctuation->fluctuation_phi = 
    (wave_family.wave1.wave_phi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_phi * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmax(speed_family.speed2, 0.0));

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

static inline gr_hyperbolic_maxwell_2d_hll_fluctuations_2D
create_left_fluctuations()
{
  gr_hyperbolic_maxwell_2d_hll_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = gr_hyperbolic_maxwell_2d_hll_x_left_fluctuation;
  left_fluctuations.y_fluctuation = gr_hyperbolic_maxwell_2d_hll_y_left_fluctuation;

  return left_fluctuations;
}

static inline gr_hyperbolic_maxwell_2d_hll_fluctuations_2D
create_right_fluctuations()
{
  gr_hyperbolic_maxwell_2d_hll_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = gr_hyperbolic_maxwell_2d_hll_x_right_fluctuation;
  right_fluctuations.y_fluctuation = gr_hyperbolic_maxwell_2d_hll_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_x_left_fluctuations_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_fluctuation left_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double Dx_left_fluctuation = left_fluctuation.fluctuation_Dx;
  double Dy_left_fluctuation = left_fluctuation.fluctuation_Dy;
  double Dz_left_fluctuation = left_fluctuation.fluctuation_Dz;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;
  double phi_left_fluctuation = left_fluctuation.fluctuation_phi;
  double psi_left_fluctuation = left_fluctuation.fluctuation_psi;
  double alpha_left_fluctuation = left_fluctuation.fluctuation_alpha;
  double beta_x_left_fluctuation = left_fluctuation.fluctuation_beta_x;
  double beta_y_left_fluctuation = left_fluctuation.fluctuation_beta_y;
  double beta_z_left_fluctuation = left_fluctuation.fluctuation_beta_z;

  return ((fabs(Dx_left_fluctuation) < 1.0e-8) && (fabs(Dy_left_fluctuation) < 1.0e-8) && (fabs(Dz_left_fluctuation) <
    1.0e-8) && (fabs(Bx_left_fluctuation) < 1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) &&
    (fabs(Bz_left_fluctuation) < 1.0e-8) && (fabs(phi_left_fluctuation) < 1.0e-8) && (fabs(psi_left_fluctuation) <
    1.0e-8) && (fabs(alpha_left_fluctuation) < 1.0e-8) && (fabs(beta_x_left_fluctuation) < 1.0e-8) &&
    (fabs(beta_y_left_fluctuation) < 1.0e-8) && (fabs(beta_z_left_fluctuation) < 1.0e-8));
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_y_left_fluctuations_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_fluctuation left_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double Dx_left_fluctuation = left_fluctuation.fluctuation_Dx;
  double Dy_left_fluctuation = left_fluctuation.fluctuation_Dy;
  double Dz_left_fluctuation = left_fluctuation.fluctuation_Dz;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;
  double phi_left_fluctuation = left_fluctuation.fluctuation_phi;
  double psi_left_fluctuation = left_fluctuation.fluctuation_psi;
  double alpha_left_fluctuation = left_fluctuation.fluctuation_alpha;
  double beta_x_left_fluctuation = left_fluctuation.fluctuation_beta_x;
  double beta_y_left_fluctuation = left_fluctuation.fluctuation_beta_y;
  double beta_z_left_fluctuation = left_fluctuation.fluctuation_beta_z;

  return ((fabs(Dx_left_fluctuation) < 1.0e-8) && (fabs(Dy_left_fluctuation) < 1.0e-8) && (fabs(Dz_left_fluctuation) <
    1.0e-8) && (fabs(Bx_left_fluctuation) < 1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) &&
    (fabs(Bz_left_fluctuation) < 1.0e-8) && (fabs(phi_left_fluctuation) < 1.0e-8) && (fabs(psi_left_fluctuation) <
    1.0e-8) && (fabs(alpha_left_fluctuation) < 1.0e-8) && (fabs(beta_x_left_fluctuation) < 1.0e-8) &&
    (fabs(beta_y_left_fluctuation) < 1.0e-8) && (fabs(beta_z_left_fluctuation) < 1.0e-8));
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_x_right_fluctuations_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_fluctuation right_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double Dx_right_fluctuation = right_fluctuation.fluctuation_Dx;
  double Dy_right_fluctuation = right_fluctuation.fluctuation_Dy;
  double Dz_right_fluctuation = right_fluctuation.fluctuation_Dz;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;
  double phi_right_fluctuation = right_fluctuation.fluctuation_phi;
  double psi_right_fluctuation = right_fluctuation.fluctuation_psi;
  double alpha_right_fluctuation = right_fluctuation.fluctuation_alpha;
  double beta_x_right_fluctuation = right_fluctuation.fluctuation_beta_x;
  double beta_y_right_fluctuation = right_fluctuation.fluctuation_beta_y;
  double beta_z_right_fluctuation = right_fluctuation.fluctuation_beta_z;

  return ((fabs(Dx_right_fluctuation) < 1.0e-8) && (fabs(Dy_right_fluctuation) < 1.0e-8) && (fabs(Dz_right_fluctuation)
    < 1.0e-8) && (fabs(Bx_right_fluctuation) < 1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) &&
    (fabs(Bz_right_fluctuation) < 1.0e-8) && (fabs(phi_right_fluctuation) < 1.0e-8) && (fabs(psi_right_fluctuation) <
    1.0e-8) && (fabs(alpha_right_fluctuation) < 1.0e-8) && (fabs(beta_x_right_fluctuation) < 1.0e-8) &&
    (fabs(beta_y_right_fluctuation) < 1.0e-8) && (fabs(beta_z_right_fluctuation) < 1.0e-8));
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_y_right_fluctuations_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_fluctuation right_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double Dx_right_fluctuation = right_fluctuation.fluctuation_Dx;
  double Dy_right_fluctuation = right_fluctuation.fluctuation_Dy;
  double Dz_right_fluctuation = right_fluctuation.fluctuation_Dz;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;
  double phi_right_fluctuation = right_fluctuation.fluctuation_phi;
  double psi_right_fluctuation = right_fluctuation.fluctuation_psi;
  double alpha_right_fluctuation = right_fluctuation.fluctuation_alpha;
  double beta_x_right_fluctuation = right_fluctuation.fluctuation_beta_x;
  double beta_y_right_fluctuation = right_fluctuation.fluctuation_beta_y;
  double beta_z_right_fluctuation = right_fluctuation.fluctuation_beta_z;

  return ((fabs(Dx_right_fluctuation) < 1.0e-8) && (fabs(Dy_right_fluctuation) < 1.0e-8) && (fabs(Dz_right_fluctuation)
    < 1.0e-8) && (fabs(Bx_right_fluctuation) < 1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) &&
    (fabs(Bz_right_fluctuation) < 1.0e-8) && (fabs(phi_right_fluctuation) < 1.0e-8) && (fabs(psi_right_fluctuation) <
    1.0e-8) && (fabs(alpha_right_fluctuation) < 1.0e-8) && (fabs(beta_x_right_fluctuation) < 1.0e-8) &&
    (fabs(beta_y_right_fluctuation) < 1.0e-8) && (fabs(beta_z_right_fluctuation) < 1.0e-8));
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_x_fluctuations_valid(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R, const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_flux left_flux;
  gr_hyperbolic_maxwell_2d_x_flux(C_L, P, U_L, &left_flux);

  gr_hyperbolic_maxwell_2d_flux right_flux;
  gr_hyperbolic_maxwell_2d_x_flux(C_R, P, U_R, &right_flux);

  double Dx_flux_jump = right_flux.flux_Dx - left_flux.flux_Dx;
  double Dy_flux_jump = right_flux.flux_Dy - left_flux.flux_Dy;
  double Dz_flux_jump = right_flux.flux_Dz - left_flux.flux_Dz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double phi_flux_jump = right_flux.flux_phi - left_flux.flux_phi;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;
  double alpha_flux_jump = right_flux.flux_alpha - left_flux.flux_alpha;
  double beta_x_flux_jump = right_flux.flux_beta_x - left_flux.flux_beta_x;
  double beta_y_flux_jump = right_flux.flux_beta_y - left_flux.flux_beta_y;
  double beta_z_flux_jump = right_flux.flux_beta_z - left_flux.flux_beta_z;

  gr_hyperbolic_maxwell_2d_hll_fluctuation left_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_hyperbolic_maxwell_2d_hll_fluctuation right_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double Dx_fluctuation_sum = left_fluctuation.fluctuation_Dx + right_fluctuation.fluctuation_Dx;
  double Dy_fluctuation_sum = left_fluctuation.fluctuation_Dy + right_fluctuation.fluctuation_Dy;
  double Dz_fluctuation_sum = left_fluctuation.fluctuation_Dz + right_fluctuation.fluctuation_Dz;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;
  double phi_fluctuation_sum = left_fluctuation.fluctuation_phi + right_fluctuation.fluctuation_phi;
  double psi_fluctuation_sum = left_fluctuation.fluctuation_psi + right_fluctuation.fluctuation_psi;
  double alpha_fluctuation_sum = left_fluctuation.fluctuation_alpha + right_fluctuation.fluctuation_alpha;
  double beta_x_fluctuation_sum = left_fluctuation.fluctuation_beta_x + right_fluctuation.fluctuation_beta_x;
  double beta_y_fluctuation_sum = left_fluctuation.fluctuation_beta_y + right_fluctuation.fluctuation_beta_y;
  double beta_z_fluctuation_sum = left_fluctuation.fluctuation_beta_z + right_fluctuation.fluctuation_beta_z;

  return (fabs(Dx_flux_jump - Dx_fluctuation_sum) < 1.0e-8) && (fabs(Dy_flux_jump - Dy_fluctuation_sum) < 1.0e-8) &&
    (fabs(Dz_flux_jump - Dz_fluctuation_sum) < 1.0e-8) && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) &&
    (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) && (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8) &&
    (fabs(phi_flux_jump - phi_fluctuation_sum) < 1.0e-8) && (fabs(psi_flux_jump - psi_fluctuation_sum) < 1.0e-8) &&
    (fabs(alpha_flux_jump - alpha_fluctuation_sum) < 1.0e-8) && (fabs(beta_x_flux_jump - beta_x_fluctuation_sum) <
    1.0e-8) && (fabs(beta_y_flux_jump - beta_y_fluctuation_sum) < 1.0e-8) && (fabs(beta_z_flux_jump -
    beta_z_fluctuation_sum) < 1.0e-8);
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_y_fluctuations_valid(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R, const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_flux left_flux;
  gr_hyperbolic_maxwell_2d_y_flux(C_L, P, U_L, &left_flux);

  gr_hyperbolic_maxwell_2d_flux right_flux;
  gr_hyperbolic_maxwell_2d_y_flux(C_R, P, U_R, &right_flux);

  double Dx_flux_jump = right_flux.flux_Dx - left_flux.flux_Dx;
  double Dy_flux_jump = right_flux.flux_Dy - left_flux.flux_Dy;
  double Dz_flux_jump = right_flux.flux_Dz - left_flux.flux_Dz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double phi_flux_jump = right_flux.flux_phi - left_flux.flux_phi;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;
  double alpha_flux_jump = right_flux.flux_alpha - left_flux.flux_alpha;
  double beta_x_flux_jump = right_flux.flux_beta_x - left_flux.flux_beta_x;
  double beta_y_flux_jump = right_flux.flux_beta_y - left_flux.flux_beta_y;
  double beta_z_flux_jump = right_flux.flux_beta_z - left_flux.flux_beta_z;

  gr_hyperbolic_maxwell_2d_hll_fluctuation left_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_hyperbolic_maxwell_2d_hll_fluctuation right_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double Dx_fluctuation_sum = left_fluctuation.fluctuation_Dx + right_fluctuation.fluctuation_Dx;
  double Dy_fluctuation_sum = left_fluctuation.fluctuation_Dy + right_fluctuation.fluctuation_Dy;
  double Dz_fluctuation_sum = left_fluctuation.fluctuation_Dz + right_fluctuation.fluctuation_Dz;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;
  double phi_fluctuation_sum = left_fluctuation.fluctuation_phi + right_fluctuation.fluctuation_phi;
  double psi_fluctuation_sum = left_fluctuation.fluctuation_psi + right_fluctuation.fluctuation_psi;
  double alpha_fluctuation_sum = left_fluctuation.fluctuation_alpha + right_fluctuation.fluctuation_alpha;
  double beta_x_fluctuation_sum = left_fluctuation.fluctuation_beta_x + right_fluctuation.fluctuation_beta_x;
  double beta_y_fluctuation_sum = left_fluctuation.fluctuation_beta_y + right_fluctuation.fluctuation_beta_y;
  double beta_z_fluctuation_sum = left_fluctuation.fluctuation_beta_z + right_fluctuation.fluctuation_beta_z;

  return (fabs(Dx_flux_jump - Dx_fluctuation_sum) < 1.0e-8) && (fabs(Dy_flux_jump - Dy_fluctuation_sum) < 1.0e-8) &&
    (fabs(Dz_flux_jump - Dz_fluctuation_sum) < 1.0e-8) && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) &&
    (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) && (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8) &&
    (fabs(phi_flux_jump - phi_fluctuation_sum) < 1.0e-8) && (fabs(psi_flux_jump - psi_fluctuation_sum) < 1.0e-8) &&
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
  double dg_state_phi_0;
  double dg_state_phi_1;
  double dg_state_phi_2;
  double dg_state_phi_3;
  double dg_state_phi_4;
  double dg_state_phi_5;
  double dg_state_phi_6;
  double dg_state_phi_7;
  double dg_state_phi_8;
  double dg_state_psi_0;
  double dg_state_psi_1;
  double dg_state_psi_2;
  double dg_state_psi_3;
  double dg_state_psi_4;
  double dg_state_psi_5;
  double dg_state_psi_6;
  double dg_state_psi_7;
  double dg_state_psi_8;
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
} gr_hyperbolic_maxwell_2d_p2_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} gr_hyperbolic_maxwell_2d_p2_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, gr_hyperbolic_maxwell_2d_p2_modal_dg_basis *basis);
  void (*y_basis)(const double eta, gr_hyperbolic_maxwell_2d_p2_modal_dg_basis *basis);
} gr_hyperbolic_maxwell_2d_p2_modal_dg_basis_2D;

static inline void
gr_hyperbolic_maxwell_2d_p2_modal_dg_x_basis(const double xi, gr_hyperbolic_maxwell_2d_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline void
gr_hyperbolic_maxwell_2d_p2_modal_dg_y_basis(const double eta, gr_hyperbolic_maxwell_2d_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
  basis->dg_basis_2 = (0.5 * ((3.0 * eta * eta) - 1.0));
}

static inline gr_hyperbolic_maxwell_2d_p2_modal_dg_basis_2D
create_basis()
{
  gr_hyperbolic_maxwell_2d_p2_modal_dg_basis_2D basis;

  basis.x_basis = gr_hyperbolic_maxwell_2d_p2_modal_dg_x_basis;
  basis.y_basis = gr_hyperbolic_maxwell_2d_p2_modal_dg_y_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_Dx;
  double dg_reconstruction_Dy;
  double dg_reconstruction_Dz;
  double dg_reconstruction_Bx;
  double dg_reconstruction_By;
  double dg_reconstruction_Bz;
  double dg_reconstruction_phi;
  double dg_reconstruction_psi;
  double dg_reconstruction_alpha;
  double dg_reconstruction_beta_x;
  double dg_reconstruction_beta_y;
  double dg_reconstruction_beta_z;
} gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *dg_reconstruction);
} gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D;

static inline void
gr_hyperbolic_maxwell_2d_p2_modal_dg_x_left_reconstruction(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_parameters *P, const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
  gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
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
  left_reconstruction->dg_reconstruction_phi = (phi_0 + (-1.0 * phi_1) + phi_2 + (eta * phi_3) + (-1.0 * eta * phi_4) +
    (eta * phi_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * phi_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * phi_7) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * phi_8));
  left_reconstruction->dg_reconstruction_psi = (psi_0 + (-1.0 * psi_1) + psi_2 + (eta * psi_3) + (-1.0 * eta * psi_4) +
    (eta * psi_5) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * psi_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * psi_7) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * psi_8));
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
gr_hyperbolic_maxwell_2d_p2_modal_dg_y_left_reconstruction(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_parameters *P, const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
  gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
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
  left_reconstruction->dg_reconstruction_phi = (phi_0 + (xi * phi_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * phi_2) + (-1.0
    * phi_3) + (xi * -1.0 * phi_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * phi_5) + phi_6 + (xi * phi_7) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * phi_8));
  left_reconstruction->dg_reconstruction_psi = (psi_0 + (xi * psi_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * psi_2) + (-1.0
    * psi_3) + (xi * -1.0 * psi_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * psi_5) + psi_6 + (xi * psi_7) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * psi_8));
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
gr_hyperbolic_maxwell_2d_p2_modal_dg_x_right_reconstruction(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_parameters *P, const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
  gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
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
  right_reconstruction->dg_reconstruction_phi = (phi_0 + phi_1 + phi_2 + (eta * phi_3) + (eta * phi_4) + (eta * phi_5) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * phi_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * phi_7) + ((0.5 * ((3.0 * eta *
    eta) - 1.0)) * phi_8));
  right_reconstruction->dg_reconstruction_psi = (psi_0 + psi_1 + psi_2 + (eta * psi_3) + (eta * psi_4) + (eta * psi_5) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * psi_6) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * psi_7) + ((0.5 * ((3.0 * eta *
    eta) - 1.0)) * psi_8));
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
gr_hyperbolic_maxwell_2d_p2_modal_dg_y_right_reconstruction(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_parameters *P, const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
  gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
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
  right_reconstruction->dg_reconstruction_phi = (phi_0 + (xi * phi_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * phi_2) +
    phi_3 + (xi * phi_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * phi_5) + phi_6 + (xi * phi_7) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * phi_8));
  right_reconstruction->dg_reconstruction_psi = (psi_0 + (xi * psi_1) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * psi_2) +
    psi_3 + (xi * psi_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * psi_5) + psi_6 + (xi * psi_7) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * psi_8));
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

static inline gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D
create_left_reconstruction()
{
  gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = gr_hyperbolic_maxwell_2d_p2_modal_dg_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = gr_hyperbolic_maxwell_2d_p2_modal_dg_y_left_reconstruction;

  return left_reconstruction;
}

static inline gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D
create_right_reconstruction()
{
  gr_hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = gr_hyperbolic_maxwell_2d_p2_modal_dg_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = gr_hyperbolic_maxwell_2d_p2_modal_dg_y_right_reconstruction;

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
  double dg_volume_integral_phi_0;
  double dg_volume_integral_phi_1;
  double dg_volume_integral_phi_2;
  double dg_volume_integral_phi_3;
  double dg_volume_integral_phi_4;
  double dg_volume_integral_phi_5;
  double dg_volume_integral_phi_6;
  double dg_volume_integral_phi_7;
  double dg_volume_integral_phi_8;
  double dg_volume_integral_psi_0;
  double dg_volume_integral_psi_1;
  double dg_volume_integral_psi_2;
  double dg_volume_integral_psi_3;
  double dg_volume_integral_psi_4;
  double dg_volume_integral_psi_5;
  double dg_volume_integral_psi_6;
  double dg_volume_integral_psi_7;
  double dg_volume_integral_psi_8;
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
} gr_hyperbolic_maxwell_2d_p2_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, gr_hyperbolic_maxwell_2d_p2_modal_dg_volume_integral *volume_integral);
  void (*y_volume_integral)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, gr_hyperbolic_maxwell_2d_p2_modal_dg_volume_integral *volume_integral);
} gr_hyperbolic_maxwell_2d_p2_modal_dg_volume_integrals_2D;

static inline void
gr_hyperbolic_maxwell_2d_p2_modal_dg_x_volume_integral(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, gr_hyperbolic_maxwell_2d_p2_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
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
  double expr5 = (expr4 * phi_1);
  double expr6 = (0.4 * phi_2);
  double expr7 = (expr4 * phi_3);
  double expr8 = (0.4 * expr4 * phi_5);
  double expr9 = (0.4 * phi_6);
  double expr10 = (expr4 * 0.4 * phi_7);
  double expr11 = (0.4 * 0.4 * phi_8);
  double expr12 = (expr2 * (chi * (phi_0 + expr5 + expr6 + expr7 + (expr4 * expr4 * phi_4) + expr8 + expr9 + expr10 +
    expr11)));
  double expr13 = (8.0 / 9.0);
  double expr14 = (-0.5 * phi_2);
  double expr15 = (-0.5 * 0.4 * phi_8);
  double expr16 = (expr2 * (chi * (phi_0 + expr14 + expr7 + (-0.5 * expr4 * phi_5) + expr9 + expr15)));
  double expr17 = (expr3 * phi_1);
  double expr18 = (expr3 * 0.4 * phi_7);
  double expr19 = (expr2 * (chi * (phi_0 + expr17 + expr6 + expr7 + (expr3 * expr4 * phi_4) + expr8 + expr9 + expr18 +
    expr11)));
  double expr20 = (-0.5 * phi_6);
  double expr21 = (0.4 * -0.5 * phi_8);
  double expr22 = (expr2 * (chi * (phi_0 + expr5 + expr6 + expr20 + (expr4 * -0.5 * phi_7) + expr21)));
  double expr23 = (expr2 * (chi * (phi_0 + expr14 + expr20 + (-0.5 * -0.5 * phi_8))));
  double expr24 = (expr2 * (chi * (phi_0 + expr17 + expr6 + expr20 + (expr3 * -0.5 * phi_7) + expr21)));
  double expr25 = (expr3 * phi_3);
  double expr26 = (0.4 * expr3 * phi_5);
  double expr27 = (expr2 * (chi * (phi_0 + expr5 + expr6 + expr25 + (expr4 * expr3 * phi_4) + expr26 + expr9 + expr10 +
    expr11)));
  double expr28 = (expr2 * (chi * (phi_0 + expr14 + expr25 + (-0.5 * expr3 * phi_5) + expr9 + expr15)));
  double expr29 = (expr2 * (chi * (phi_0 + expr17 + expr6 + expr25 + (expr3 * expr3 * phi_4) + expr26 + expr9 + expr18 +
    expr11)));
  double expr30 = ((expr1 * expr1 * expr12) + (expr13 * expr1 * expr16) + (expr1 * expr1 * expr19) + (expr1 * expr13 *
    expr22) + (expr13 * expr13 * expr23) + (expr1 * expr13 * expr24) + (expr1 * expr1 * expr27) + (expr13 * expr1 *
    expr28) + (expr1 * expr1 * expr29));
  double expr31 = (expr4 * alpha_1);
  double expr32 = (0.4 * alpha_2);
  double expr33 = (expr4 * alpha_3);
  double expr34 = (0.4 * expr4 * alpha_5);
  double expr35 = (0.4 * alpha_6);
  double expr36 = (expr4 * 0.4 * alpha_7);
  double expr37 = (0.4 * 0.4 * alpha_8);
  double expr38 = (alpha_0 + expr31 + expr32 + expr33 + (expr4 * expr4 * alpha_4) + expr34 + expr35 + expr36 + expr37);
  double expr39 = (expr4 * Bz_1);
  double expr40 = (0.4 * Bz_2);
  double expr41 = (expr4 * Bz_3);
  double expr42 = (0.4 * expr4 * Bz_5);
  double expr43 = (0.4 * Bz_6);
  double expr44 = (expr4 * 0.4 * Bz_7);
  double expr45 = (0.4 * 0.4 * Bz_8);
  double expr46 = (Bz_0 + expr39 + expr40 + expr41 + (expr4 * expr4 * Bz_4) + expr42 + expr43 + expr44 + expr45);
  double expr47 = (expr4 * beta_x_1);
  double expr48 = (0.4 * beta_x_2);
  double expr49 = (expr4 * beta_x_3);
  double expr50 = (0.4 * expr4 * beta_x_5);
  double expr51 = (0.4 * beta_x_6);
  double expr52 = (expr4 * 0.4 * beta_x_7);
  double expr53 = (0.4 * 0.4 * beta_x_8);
  double expr54 = (beta_x_0 + expr47 + expr48 + expr49 + (expr4 * expr4 * beta_x_4) + expr50 + expr51 + expr52 +
    expr53);
  double expr55 = (expr4 * Dy_1);
  double expr56 = (0.4 * Dy_2);
  double expr57 = (expr4 * Dy_3);
  double expr58 = (0.4 * expr4 * Dy_5);
  double expr59 = (0.4 * Dy_6);
  double expr60 = (expr4 * 0.4 * Dy_7);
  double expr61 = (0.4 * 0.4 * Dy_8);
  double expr62 = (Dy_0 + expr55 + expr56 + expr57 + (expr4 * expr4 * Dy_4) + expr58 + expr59 + expr60 + expr61);
  double expr63 = (expr4 * beta_y_1);
  double expr64 = (0.4 * beta_y_2);
  double expr65 = (expr4 * beta_y_3);
  double expr66 = (0.4 * expr4 * beta_y_5);
  double expr67 = (0.4 * beta_y_6);
  double expr68 = (expr4 * 0.4 * beta_y_7);
  double expr69 = (0.4 * 0.4 * beta_y_8);
  double expr70 = (beta_y_0 + expr63 + expr64 + expr65 + (expr4 * expr4 * beta_y_4) + expr66 + expr67 + expr68 +
    expr69);
  double expr71 = (expr4 * Dx_1);
  double expr72 = (0.4 * Dx_2);
  double expr73 = (expr4 * Dx_3);
  double expr74 = (0.4 * expr4 * Dx_5);
  double expr75 = (0.4 * Dx_6);
  double expr76 = (expr4 * 0.4 * Dx_7);
  double expr77 = (0.4 * 0.4 * Dx_8);
  double expr78 = (Dx_0 + expr71 + expr72 + expr73 + (expr4 * expr4 * Dx_4) + expr74 + expr75 + expr76 + expr77);
  double expr79 = (expr2 * ((expr38 * expr46) - ((expr54 * expr62) - (expr70 * expr78))));
  double expr80 = (-0.5 * alpha_2);
  double expr81 = (-0.5 * 0.4 * alpha_8);
  double expr82 = (alpha_0 + expr80 + expr33 + (-0.5 * expr4 * alpha_5) + expr35 + expr81);
  double expr83 = (-0.5 * Bz_2);
  double expr84 = (-0.5 * 0.4 * Bz_8);
  double expr85 = (Bz_0 + expr83 + expr41 + (-0.5 * expr4 * Bz_5) + expr43 + expr84);
  double expr86 = (-0.5 * beta_x_2);
  double expr87 = (-0.5 * 0.4 * beta_x_8);
  double expr88 = (beta_x_0 + expr86 + expr49 + (-0.5 * expr4 * beta_x_5) + expr51 + expr87);
  double expr89 = (-0.5 * Dy_2);
  double expr90 = (-0.5 * 0.4 * Dy_8);
  double expr91 = (Dy_0 + expr89 + expr57 + (-0.5 * expr4 * Dy_5) + expr59 + expr90);
  double expr92 = (-0.5 * beta_y_2);
  double expr93 = (-0.5 * 0.4 * beta_y_8);
  double expr94 = (beta_y_0 + expr92 + expr65 + (-0.5 * expr4 * beta_y_5) + expr67 + expr93);
  double expr95 = (-0.5 * Dx_2);
  double expr96 = (-0.5 * 0.4 * Dx_8);
  double expr97 = (Dx_0 + expr95 + expr73 + (-0.5 * expr4 * Dx_5) + expr75 + expr96);
  double expr98 = (expr2 * ((expr82 * expr85) - ((expr88 * expr91) - (expr94 * expr97))));
  double expr99 = (expr3 * alpha_1);
  double expr100 = (expr3 * 0.4 * alpha_7);
  double expr101 = (alpha_0 + expr99 + expr32 + expr33 + (expr3 * expr4 * alpha_4) + expr34 + expr35 + expr100 +
    expr37);
  double expr102 = (expr3 * Bz_1);
  double expr103 = (expr3 * 0.4 * Bz_7);
  double expr104 = (Bz_0 + expr102 + expr40 + expr41 + (expr3 * expr4 * Bz_4) + expr42 + expr43 + expr103 + expr45);
  double expr105 = (expr3 * beta_x_1);
  double expr106 = (expr3 * 0.4 * beta_x_7);
  double expr107 = (beta_x_0 + expr105 + expr48 + expr49 + (expr3 * expr4 * beta_x_4) + expr50 + expr51 + expr106 +
    expr53);
  double expr108 = (expr3 * Dy_1);
  double expr109 = (expr3 * 0.4 * Dy_7);
  double expr110 = (Dy_0 + expr108 + expr56 + expr57 + (expr3 * expr4 * Dy_4) + expr58 + expr59 + expr109 + expr61);
  double expr111 = (expr3 * beta_y_1);
  double expr112 = (expr3 * 0.4 * beta_y_7);
  double expr113 = (beta_y_0 + expr111 + expr64 + expr65 + (expr3 * expr4 * beta_y_4) + expr66 + expr67 + expr112 +
    expr69);
  double expr114 = (expr3 * Dx_1);
  double expr115 = (expr3 * 0.4 * Dx_7);
  double expr116 = (Dx_0 + expr114 + expr72 + expr73 + (expr3 * expr4 * Dx_4) + expr74 + expr75 + expr115 + expr77);
  double expr117 = (expr2 * ((expr101 * expr104) - ((expr107 * expr110) - (expr113 * expr116))));
  double expr118 = (-0.5 * alpha_6);
  double expr119 = (0.4 * -0.5 * alpha_8);
  double expr120 = (alpha_0 + expr31 + expr32 + expr118 + (expr4 * -0.5 * alpha_7) + expr119);
  double expr121 = (-0.5 * Bz_6);
  double expr122 = (0.4 * -0.5 * Bz_8);
  double expr123 = (Bz_0 + expr39 + expr40 + expr121 + (expr4 * -0.5 * Bz_7) + expr122);
  double expr124 = (-0.5 * beta_x_6);
  double expr125 = (0.4 * -0.5 * beta_x_8);
  double expr126 = (beta_x_0 + expr47 + expr48 + expr124 + (expr4 * -0.5 * beta_x_7) + expr125);
  double expr127 = (-0.5 * Dy_6);
  double expr128 = (0.4 * -0.5 * Dy_8);
  double expr129 = (Dy_0 + expr55 + expr56 + expr127 + (expr4 * -0.5 * Dy_7) + expr128);
  double expr130 = (-0.5 * beta_y_6);
  double expr131 = (0.4 * -0.5 * beta_y_8);
  double expr132 = (beta_y_0 + expr63 + expr64 + expr130 + (expr4 * -0.5 * beta_y_7) + expr131);
  double expr133 = (-0.5 * Dx_6);
  double expr134 = (0.4 * -0.5 * Dx_8);
  double expr135 = (Dx_0 + expr71 + expr72 + expr133 + (expr4 * -0.5 * Dx_7) + expr134);
  double expr136 = (expr2 * ((expr120 * expr123) - ((expr126 * expr129) - (expr132 * expr135))));
  double expr137 = (alpha_0 + expr80 + expr118 + (-0.5 * -0.5 * alpha_8));
  double expr138 = (Bz_0 + expr83 + expr121 + (-0.5 * -0.5 * Bz_8));
  double expr139 = (beta_x_0 + expr86 + expr124 + (-0.5 * -0.5 * beta_x_8));
  double expr140 = (Dy_0 + expr89 + expr127 + (-0.5 * -0.5 * Dy_8));
  double expr141 = (beta_y_0 + expr92 + expr130 + (-0.5 * -0.5 * beta_y_8));
  double expr142 = (Dx_0 + expr95 + expr133 + (-0.5 * -0.5 * Dx_8));
  double expr143 = (expr2 * ((expr137 * expr138) - ((expr139 * expr140) - (expr141 * expr142))));
  double expr144 = (alpha_0 + expr99 + expr32 + expr118 + (expr3 * -0.5 * alpha_7) + expr119);
  double expr145 = (Bz_0 + expr102 + expr40 + expr121 + (expr3 * -0.5 * Bz_7) + expr122);
  double expr146 = (beta_x_0 + expr105 + expr48 + expr124 + (expr3 * -0.5 * beta_x_7) + expr125);
  double expr147 = (Dy_0 + expr108 + expr56 + expr127 + (expr3 * -0.5 * Dy_7) + expr128);
  double expr148 = (beta_y_0 + expr111 + expr64 + expr130 + (expr3 * -0.5 * beta_y_7) + expr131);
  double expr149 = (Dx_0 + expr114 + expr72 + expr133 + (expr3 * -0.5 * Dx_7) + expr134);
  double expr150 = (expr2 * ((expr144 * expr145) - ((expr146 * expr147) - (expr148 * expr149))));
  double expr151 = (expr3 * alpha_3);
  double expr152 = (0.4 * expr3 * alpha_5);
  double expr153 = (alpha_0 + expr31 + expr32 + expr151 + (expr4 * expr3 * alpha_4) + expr152 + expr35 + expr36 +
    expr37);
  double expr154 = (expr3 * Bz_3);
  double expr155 = (0.4 * expr3 * Bz_5);
  double expr156 = (Bz_0 + expr39 + expr40 + expr154 + (expr4 * expr3 * Bz_4) + expr155 + expr43 + expr44 + expr45);
  double expr157 = (expr3 * beta_x_3);
  double expr158 = (0.4 * expr3 * beta_x_5);
  double expr159 = (beta_x_0 + expr47 + expr48 + expr157 + (expr4 * expr3 * beta_x_4) + expr158 + expr51 + expr52 +
    expr53);
  double expr160 = (expr3 * Dy_3);
  double expr161 = (0.4 * expr3 * Dy_5);
  double expr162 = (Dy_0 + expr55 + expr56 + expr160 + (expr4 * expr3 * Dy_4) + expr161 + expr59 + expr60 + expr61);
  double expr163 = (expr3 * beta_y_3);
  double expr164 = (0.4 * expr3 * beta_y_5);
  double expr165 = (beta_y_0 + expr63 + expr64 + expr163 + (expr4 * expr3 * beta_y_4) + expr164 + expr67 + expr68 +
    expr69);
  double expr166 = (expr3 * Dx_3);
  double expr167 = (0.4 * expr3 * Dx_5);
  double expr168 = (Dx_0 + expr71 + expr72 + expr166 + (expr4 * expr3 * Dx_4) + expr167 + expr75 + expr76 + expr77);
  double expr169 = (expr2 * ((expr153 * expr156) - ((expr159 * expr162) - (expr165 * expr168))));
  double expr170 = (alpha_0 + expr80 + expr151 + (-0.5 * expr3 * alpha_5) + expr35 + expr81);
  double expr171 = (Bz_0 + expr83 + expr154 + (-0.5 * expr3 * Bz_5) + expr43 + expr84);
  double expr172 = (beta_x_0 + expr86 + expr157 + (-0.5 * expr3 * beta_x_5) + expr51 + expr87);
  double expr173 = (Dy_0 + expr89 + expr160 + (-0.5 * expr3 * Dy_5) + expr59 + expr90);
  double expr174 = (beta_y_0 + expr92 + expr163 + (-0.5 * expr3 * beta_y_5) + expr67 + expr93);
  double expr175 = (Dx_0 + expr95 + expr166 + (-0.5 * expr3 * Dx_5) + expr75 + expr96);
  double expr176 = (expr2 * ((expr170 * expr171) - ((expr172 * expr173) - (expr174 * expr175))));
  double expr177 = (alpha_0 + expr99 + expr32 + expr151 + (expr3 * expr3 * alpha_4) + expr152 + expr35 + expr100 +
    expr37);
  double expr178 = (Bz_0 + expr102 + expr40 + expr154 + (expr3 * expr3 * Bz_4) + expr155 + expr43 + expr103 + expr45);
  double expr179 = (beta_x_0 + expr105 + expr48 + expr157 + (expr3 * expr3 * beta_x_4) + expr158 + expr51 + expr106 +
    expr53);
  double expr180 = (Dy_0 + expr108 + expr56 + expr160 + (expr3 * expr3 * Dy_4) + expr161 + expr59 + expr109 + expr61);
  double expr181 = (beta_y_0 + expr111 + expr64 + expr163 + (expr3 * expr3 * beta_y_4) + expr164 + expr67 + expr112 +
    expr69);
  double expr182 = (Dx_0 + expr114 + expr72 + expr166 + (expr3 * expr3 * Dx_4) + expr167 + expr75 + expr115 + expr77);
  double expr183 = (expr2 * ((expr177 * expr178) - ((expr179 * expr180) - (expr181 * expr182))));
  double expr184 = (expr4 * By_1);
  double expr185 = (0.4 * By_2);
  double expr186 = (expr4 * By_3);
  double expr187 = (0.4 * expr4 * By_5);
  double expr188 = (0.4 * By_6);
  double expr189 = (expr4 * 0.4 * By_7);
  double expr190 = (0.4 * 0.4 * By_8);
  double expr191 = (By_0 + expr184 + expr185 + expr186 + (expr4 * expr4 * By_4) + expr187 + expr188 + expr189 +
    expr190);
  double expr192 = (expr4 * Dz_1);
  double expr193 = (0.4 * Dz_2);
  double expr194 = (expr4 * Dz_3);
  double expr195 = (0.4 * expr4 * Dz_5);
  double expr196 = (0.4 * Dz_6);
  double expr197 = (expr4 * 0.4 * Dz_7);
  double expr198 = (0.4 * 0.4 * Dz_8);
  double expr199 = (Dz_0 + expr192 + expr193 + expr194 + (expr4 * expr4 * Dz_4) + expr195 + expr196 + expr197 +
    expr198);
  double expr200 = (expr4 * beta_z_1);
  double expr201 = (0.4 * beta_z_2);
  double expr202 = (expr4 * beta_z_3);
  double expr203 = (0.4 * expr4 * beta_z_5);
  double expr204 = (0.4 * beta_z_6);
  double expr205 = (expr4 * 0.4 * beta_z_7);
  double expr206 = (0.4 * 0.4 * beta_z_8);
  double expr207 = (beta_z_0 + expr200 + expr201 + expr202 + (expr4 * expr4 * beta_z_4) + expr203 + expr204 + expr205 +
    expr206);
  double expr208 = ((expr38 * expr191) + -(((expr54 * expr199) - (expr207 * expr78))));
  double expr209 = -((expr2 * expr208));
  double expr210 = (-0.5 * By_2);
  double expr211 = (-0.5 * 0.4 * By_8);
  double expr212 = (By_0 + expr210 + expr186 + (-0.5 * expr4 * By_5) + expr188 + expr211);
  double expr213 = (-0.5 * Dz_2);
  double expr214 = (-0.5 * 0.4 * Dz_8);
  double expr215 = (Dz_0 + expr213 + expr194 + (-0.5 * expr4 * Dz_5) + expr196 + expr214);
  double expr216 = (-0.5 * beta_z_2);
  double expr217 = (-0.5 * 0.4 * beta_z_8);
  double expr218 = (beta_z_0 + expr216 + expr202 + (-0.5 * expr4 * beta_z_5) + expr204 + expr217);
  double expr219 = ((expr82 * expr212) + -(((expr88 * expr215) - (expr218 * expr97))));
  double expr220 = -((expr2 * expr219));
  double expr221 = (expr3 * By_1);
  double expr222 = (expr3 * 0.4 * By_7);
  double expr223 = (By_0 + expr221 + expr185 + expr186 + (expr3 * expr4 * By_4) + expr187 + expr188 + expr222 +
    expr190);
  double expr224 = (expr3 * Dz_1);
  double expr225 = (expr3 * 0.4 * Dz_7);
  double expr226 = (Dz_0 + expr224 + expr193 + expr194 + (expr3 * expr4 * Dz_4) + expr195 + expr196 + expr225 +
    expr198);
  double expr227 = (expr3 * beta_z_1);
  double expr228 = (expr3 * 0.4 * beta_z_7);
  double expr229 = (beta_z_0 + expr227 + expr201 + expr202 + (expr3 * expr4 * beta_z_4) + expr203 + expr204 + expr228 +
    expr206);
  double expr230 = ((expr101 * expr223) + -(((expr107 * expr226) - (expr229 * expr116))));
  double expr231 = -((expr2 * expr230));
  double expr232 = (-0.5 * By_6);
  double expr233 = (0.4 * -0.5 * By_8);
  double expr234 = (By_0 + expr184 + expr185 + expr232 + (expr4 * -0.5 * By_7) + expr233);
  double expr235 = (-0.5 * Dz_6);
  double expr236 = (0.4 * -0.5 * Dz_8);
  double expr237 = (Dz_0 + expr192 + expr193 + expr235 + (expr4 * -0.5 * Dz_7) + expr236);
  double expr238 = (-0.5 * beta_z_6);
  double expr239 = (0.4 * -0.5 * beta_z_8);
  double expr240 = (beta_z_0 + expr200 + expr201 + expr238 + (expr4 * -0.5 * beta_z_7) + expr239);
  double expr241 = ((expr120 * expr234) + -(((expr126 * expr237) - (expr240 * expr135))));
  double expr242 = -((expr2 * expr241));
  double expr243 = (By_0 + expr210 + expr232 + (-0.5 * -0.5 * By_8));
  double expr244 = (Dz_0 + expr213 + expr235 + (-0.5 * -0.5 * Dz_8));
  double expr245 = (beta_z_0 + expr216 + expr238 + (-0.5 * -0.5 * beta_z_8));
  double expr246 = ((expr137 * expr243) + -(((expr139 * expr244) - (expr245 * expr142))));
  double expr247 = -((expr2 * expr246));
  double expr248 = (By_0 + expr221 + expr185 + expr232 + (expr3 * -0.5 * By_7) + expr233);
  double expr249 = (Dz_0 + expr224 + expr193 + expr235 + (expr3 * -0.5 * Dz_7) + expr236);
  double expr250 = (beta_z_0 + expr227 + expr201 + expr238 + (expr3 * -0.5 * beta_z_7) + expr239);
  double expr251 = ((expr144 * expr248) + -(((expr146 * expr249) - (expr250 * expr149))));
  double expr252 = -((expr2 * expr251));
  double expr253 = (expr3 * By_3);
  double expr254 = (0.4 * expr3 * By_5);
  double expr255 = (By_0 + expr184 + expr185 + expr253 + (expr4 * expr3 * By_4) + expr254 + expr188 + expr189 +
    expr190);
  double expr256 = (expr3 * Dz_3);
  double expr257 = (0.4 * expr3 * Dz_5);
  double expr258 = (Dz_0 + expr192 + expr193 + expr256 + (expr4 * expr3 * Dz_4) + expr257 + expr196 + expr197 +
    expr198);
  double expr259 = (expr3 * beta_z_3);
  double expr260 = (0.4 * expr3 * beta_z_5);
  double expr261 = (beta_z_0 + expr200 + expr201 + expr259 + (expr4 * expr3 * beta_z_4) + expr260 + expr204 + expr205 +
    expr206);
  double expr262 = ((expr153 * expr255) + -(((expr159 * expr258) - (expr261 * expr168))));
  double expr263 = -((expr2 * expr262));
  double expr264 = (By_0 + expr210 + expr253 + (-0.5 * expr3 * By_5) + expr188 + expr211);
  double expr265 = (Dz_0 + expr213 + expr256 + (-0.5 * expr3 * Dz_5) + expr196 + expr214);
  double expr266 = (beta_z_0 + expr216 + expr259 + (-0.5 * expr3 * beta_z_5) + expr204 + expr217);
  double expr267 = ((expr170 * expr264) + -(((expr172 * expr265) - (expr266 * expr175))));
  double expr268 = -((expr2 * expr267));
  double expr269 = (By_0 + expr221 + expr185 + expr253 + (expr3 * expr3 * By_4) + expr254 + expr188 + expr222 +
    expr190);
  double expr270 = (Dz_0 + expr224 + expr193 + expr256 + (expr3 * expr3 * Dz_4) + expr257 + expr196 + expr225 +
    expr198);
  double expr271 = (beta_z_0 + expr227 + expr201 + expr259 + (expr3 * expr3 * beta_z_4) + expr260 + expr204 + expr228 +
    expr206);
  double expr272 = ((expr177 * expr269) + -(((expr179 * expr270) - (expr271 * expr182))));
  double expr273 = -((expr2 * expr272));
  double expr274 = (expr4 * psi_1);
  double expr275 = (0.4 * psi_2);
  double expr276 = (expr4 * psi_3);
  double expr277 = (0.4 * expr4 * psi_5);
  double expr278 = (0.4 * psi_6);
  double expr279 = (expr4 * 0.4 * psi_7);
  double expr280 = (0.4 * 0.4 * psi_8);
  double expr281 = (gamma * (psi_0 + expr274 + expr275 + expr276 + (expr4 * expr4 * psi_4) + expr277 + expr278 + expr279
    + expr280));
  double expr282 = (-0.5 * psi_2);
  double expr283 = (-0.5 * 0.4 * psi_8);
  double expr284 = (gamma * (psi_0 + expr282 + expr276 + (-0.5 * expr4 * psi_5) + expr278 + expr283));
  double expr285 = (expr3 * psi_1);
  double expr286 = (expr3 * 0.4 * psi_7);
  double expr287 = (gamma * (psi_0 + expr285 + expr275 + expr276 + (expr3 * expr4 * psi_4) + expr277 + expr278 + expr286
    + expr280));
  double expr288 = (-0.5 * psi_6);
  double expr289 = (0.4 * -0.5 * psi_8);
  double expr290 = (gamma * (psi_0 + expr274 + expr275 + expr288 + (expr4 * -0.5 * psi_7) + expr289));
  double expr291 = (gamma * (psi_0 + expr282 + expr288 + (-0.5 * -0.5 * psi_8)));
  double expr292 = (gamma * (psi_0 + expr285 + expr275 + expr288 + (expr3 * -0.5 * psi_7) + expr289));
  double expr293 = (expr3 * psi_3);
  double expr294 = (0.4 * expr3 * psi_5);
  double expr295 = (gamma * (psi_0 + expr274 + expr275 + expr293 + (expr4 * expr3 * psi_4) + expr294 + expr278 + expr279
    + expr280));
  double expr296 = (gamma * (psi_0 + expr282 + expr293 + (-0.5 * expr3 * psi_5) + expr278 + expr283));
  double expr297 = (gamma * (psi_0 + expr285 + expr275 + expr293 + (expr3 * expr3 * psi_4) + expr294 + expr278 + expr286
    + expr280));
  double expr298 = ((expr1 * expr1 * expr281) + (expr13 * expr1 * expr284) + (expr1 * expr1 * expr287) + (expr1 * expr13
    * expr290) + (expr13 * expr13 * expr291) + (expr1 * expr13 * expr292) + (expr1 * expr1 * expr295) + (expr13 * expr1
    * expr296) + (expr1 * expr1 * expr297));
  double expr299 = (expr4 * Bx_1);
  double expr300 = (0.4 * Bx_2);
  double expr301 = (expr4 * Bx_3);
  double expr302 = (0.4 * expr4 * Bx_5);
  double expr303 = (0.4 * Bx_6);
  double expr304 = (expr4 * 0.4 * Bx_7);
  double expr305 = (0.4 * 0.4 * Bx_8);
  double expr306 = (Bx_0 + expr299 + expr300 + expr301 + (expr4 * expr4 * Bx_4) + expr302 + expr303 + expr304 +
    expr305);
  double expr307 = ((expr38 * expr199) + -(((expr54 * expr191) - (expr70 * expr306))));
  double expr308 = -(expr307);
  double expr309 = (-0.5 * Bx_2);
  double expr310 = (-0.5 * 0.4 * Bx_8);
  double expr311 = (Bx_0 + expr309 + expr301 + (-0.5 * expr4 * Bx_5) + expr303 + expr310);
  double expr312 = ((expr82 * expr215) + -(((expr88 * expr212) - (expr94 * expr311))));
  double expr313 = -(expr312);
  double expr314 = (expr3 * Bx_1);
  double expr315 = (expr3 * 0.4 * Bx_7);
  double expr316 = (Bx_0 + expr314 + expr300 + expr301 + (expr3 * expr4 * Bx_4) + expr302 + expr303 + expr315 +
    expr305);
  double expr317 = ((expr101 * expr226) + -(((expr107 * expr223) - (expr113 * expr316))));
  double expr318 = -(expr317);
  double expr319 = (-0.5 * Bx_6);
  double expr320 = (0.4 * -0.5 * Bx_8);
  double expr321 = (Bx_0 + expr299 + expr300 + expr319 + (expr4 * -0.5 * Bx_7) + expr320);
  double expr322 = ((expr120 * expr237) + -(((expr126 * expr234) - (expr132 * expr321))));
  double expr323 = -(expr322);
  double expr324 = (Bx_0 + expr309 + expr319 + (-0.5 * -0.5 * Bx_8));
  double expr325 = ((expr137 * expr244) + -(((expr139 * expr243) - (expr141 * expr324))));
  double expr326 = -(expr325);
  double expr327 = (Bx_0 + expr314 + expr300 + expr319 + (expr3 * -0.5 * Bx_7) + expr320);
  double expr328 = ((expr144 * expr249) + -(((expr146 * expr248) - (expr148 * expr327))));
  double expr329 = -(expr328);
  double expr330 = (expr3 * Bx_3);
  double expr331 = (0.4 * expr3 * Bx_5);
  double expr332 = (Bx_0 + expr299 + expr300 + expr330 + (expr4 * expr3 * Bx_4) + expr331 + expr303 + expr304 +
    expr305);
  double expr333 = ((expr153 * expr258) + -(((expr159 * expr255) - (expr165 * expr332))));
  double expr334 = -(expr333);
  double expr335 = (Bx_0 + expr309 + expr330 + (-0.5 * expr3 * Bx_5) + expr303 + expr310);
  double expr336 = ((expr170 * expr265) + -(((expr172 * expr264) - (expr174 * expr335))));
  double expr337 = -(expr336);
  double expr338 = (Bx_0 + expr314 + expr300 + expr330 + (expr3 * expr3 * Bx_4) + expr331 + expr303 + expr315 +
    expr305);
  double expr339 = ((expr177 * expr270) + -(((expr179 * expr269) - (expr181 * expr338))));
  double expr340 = -(expr339);
  double expr341 = ((expr38 * expr62) - ((expr54 * expr46) - (expr207 * expr306)));
  double expr342 = ((expr82 * expr91) - ((expr88 * expr85) - (expr218 * expr311)));
  double expr343 = ((expr101 * expr110) - ((expr107 * expr104) - (expr229 * expr316)));
  double expr344 = ((expr120 * expr129) - ((expr126 * expr123) - (expr240 * expr321)));
  double expr345 = ((expr137 * expr140) - ((expr139 * expr138) - (expr245 * expr324)));
  double expr346 = ((expr144 * expr147) - ((expr146 * expr145) - (expr250 * expr327)));
  double expr347 = ((expr153 * expr162) - ((expr159 * expr156) - (expr261 * expr332)));
  double expr348 = ((expr170 * expr173) - ((expr172 * expr171) - (expr266 * expr335)));
  double expr349 = ((expr177 * expr180) - ((expr179 * expr178) - (expr271 * expr338)));
  double expr350 = ((expr38 * expr78) + -(((expr70 * expr46) - (expr207 * expr191))));
  double expr351 = (chi * expr350);
  double expr352 = ((expr82 * expr97) + -(((expr94 * expr85) - (expr218 * expr212))));
  double expr353 = (chi * expr352);
  double expr354 = ((expr101 * expr116) + -(((expr113 * expr104) - (expr229 * expr223))));
  double expr355 = (chi * expr354);
  double expr356 = ((expr120 * expr135) + -(((expr132 * expr123) - (expr240 * expr234))));
  double expr357 = (chi * expr356);
  double expr358 = ((expr137 * expr142) + -(((expr141 * expr138) - (expr245 * expr243))));
  double expr359 = (chi * expr358);
  double expr360 = ((expr144 * expr149) + -(((expr148 * expr145) - (expr250 * expr248))));
  double expr361 = (chi * expr360);
  double expr362 = ((expr153 * expr168) + -(((expr165 * expr156) - (expr261 * expr255))));
  double expr363 = (chi * expr362);
  double expr364 = ((expr170 * expr175) + -(((expr174 * expr171) - (expr266 * expr264))));
  double expr365 = (chi * expr364);
  double expr366 = ((expr177 * expr182) + -(((expr181 * expr178) - (expr271 * expr269))));
  double expr367 = (chi * expr366);
  double expr368 = ((expr38 * expr306) - ((expr70 * expr199) - (expr207 * expr62)));
  double expr369 = (expr2 * (gamma * expr368));
  double expr370 = ((expr82 * expr311) - ((expr94 * expr215) - (expr218 * expr91)));
  double expr371 = (expr2 * (gamma * expr370));
  double expr372 = ((expr101 * expr316) - ((expr113 * expr226) - (expr229 * expr110)));
  double expr373 = (expr2 * (gamma * expr372));
  double expr374 = ((expr120 * expr321) - ((expr132 * expr237) - (expr240 * expr129)));
  double expr375 = (expr2 * (gamma * expr374));
  double expr376 = ((expr137 * expr324) - ((expr141 * expr244) - (expr245 * expr140)));
  double expr377 = (expr2 * (gamma * expr376));
  double expr378 = ((expr144 * expr327) - ((expr148 * expr249) - (expr250 * expr147)));
  double expr379 = (expr2 * (gamma * expr378));
  double expr380 = ((expr153 * expr332) - ((expr165 * expr258) - (expr261 * expr162)));
  double expr381 = (expr2 * (gamma * expr380));
  double expr382 = ((expr170 * expr335) - ((expr174 * expr265) - (expr266 * expr173)));
  double expr383 = (expr2 * (gamma * expr382));
  double expr384 = ((expr177 * expr338) - ((expr181 * expr270) - (expr271 * expr180)));
  double expr385 = (expr2 * (gamma * expr384));
  double expr386 = (3.0 * expr3);
  double expr387 = -(expr386);
  double expr388 = (expr1 * expr1 * expr387 * expr12);
  double expr389 = (expr1 * expr1 * expr386 * expr29);
  double expr390 = (expr1 * expr1 * expr387 * expr281);
  double expr391 = (expr1 * expr1 * expr386 * expr297);
  double expr392 = (expr1 * expr1 * expr4 * expr12);
  double expr393 = (expr1 * expr1 * expr3 * expr29);
  double expr394 = (expr1 * expr1 * expr4 * expr281);
  double expr395 = (expr1 * expr1 * expr3 * expr297);
  double expr396 = (expr1 * expr1 * 0.4 * expr12);
  double expr397 = (expr1 * expr1 * 0.4 * expr19);
  double expr398 = (expr13 * expr13 * -0.5 * expr23);
  double expr399 = (expr1 * expr1 * 0.4 * expr27);
  double expr400 = (expr1 * expr1 * 0.4 * expr29);
  double expr401 = (expr1 * expr1 * 0.4 * expr281);
  double expr402 = (expr1 * expr1 * 0.4 * expr287);
  double expr403 = (expr13 * expr13 * -0.5 * expr291);
  double expr404 = (expr1 * expr1 * 0.4 * expr295);
  double expr405 = (expr1 * expr1 * 0.4 * expr297);
  double expr406 = -(expr79);
  double expr407 = -(expr98);
  double expr408 = -(expr117);
  double expr409 = -(expr136);
  double expr410 = -(expr143);
  double expr411 = -(expr150);
  double expr412 = -(expr169);
  double expr413 = -(expr176);
  double expr414 = -(expr183);
  double expr415 = (expr2 * expr368);
  double expr416 = (expr2 * expr370);
  double expr417 = (expr2 * expr372);
  double expr418 = (expr2 * expr374);
  double expr419 = (expr2 * expr376);
  double expr420 = (expr2 * expr378);
  double expr421 = (expr2 * expr380);
  double expr422 = (expr2 * expr382);
  double expr423 = (expr2 * expr384);
  double expr424 = -(expr350);
  double expr425 = -(expr352);
  double expr426 = -(expr354);
  double expr427 = -(expr356);
  double expr428 = -(expr358);
  double expr429 = -(expr360);
  double expr430 = -(expr362);
  double expr431 = -(expr364);
  double expr432 = -(expr366);
  double expr433 = (chi * expr341);
  double expr434 = (chi * expr342);
  double expr435 = (chi * expr343);
  double expr436 = (chi * expr344);
  double expr437 = (chi * expr345);
  double expr438 = (chi * expr346);
  double expr439 = (chi * expr347);
  double expr440 = (chi * expr348);
  double expr441 = (chi * expr349);
  double expr442 = (expr2 * (gamma * expr208));
  double expr443 = (expr2 * (gamma * expr219));
  double expr444 = (expr2 * (gamma * expr230));
  double expr445 = (expr2 * (gamma * expr241));
  double expr446 = (expr2 * (gamma * expr246));
  double expr447 = (expr2 * (gamma * expr251));
  double expr448 = (expr2 * (gamma * expr262));
  double expr449 = (expr2 * (gamma * expr267));
  double expr450 = (expr2 * (gamma * expr272));

  volume_integral->dg_volume_integral_Dx_0 = 0.0;
  volume_integral->dg_volume_integral_Dx_1 = expr30;
  volume_integral->dg_volume_integral_Dx_2 = (expr388 + (expr1 * expr1 * expr386 * expr19) + (expr1 * expr13 * expr387 *
    expr22) + (expr1 * expr13 * expr386 * expr24) + (expr1 * expr1 * expr387 * expr27) + expr389);
  volume_integral->dg_volume_integral_Dx_3 = 0.0;
  volume_integral->dg_volume_integral_Dx_4 = (expr392 + (expr13 * expr1 * expr4 * expr16) + (expr1 * expr1 * expr4 *
    expr19) + (expr1 * expr1 * expr3 * expr27) + (expr13 * expr1 * expr3 * expr28) + expr393);
  volume_integral->dg_volume_integral_Dx_5 = ((expr1 * expr1 * expr387 * expr4 * expr12) + (expr1 * expr1 * expr386 *
    expr4 * expr19) + (expr1 * expr1 * expr387 * expr3 * expr27) + (expr1 * expr1 * expr386 * expr3 * expr29));
  volume_integral->dg_volume_integral_Dx_6 = 0.0;
  volume_integral->dg_volume_integral_Dx_7 = (expr396 + (expr13 * expr1 * 0.4 * expr16) + expr397 + (expr1 * expr13 *
    -0.5 * expr22) + expr398 + (expr1 * expr13 * -0.5 * expr24) + expr399 + (expr13 * expr1 * 0.4 * expr28) + expr400);
  volume_integral->dg_volume_integral_Dx_8 = ((expr1 * expr1 * expr387 * 0.4 * expr12) + (expr1 * expr1 * expr386 * 0.4
    * expr19) + (expr1 * expr13 * expr387 * -0.5 * expr22) + (expr1 * expr13 * expr386 * -0.5 * expr24) + (expr1 * expr1
    * expr387 * 0.4 * expr27) + (expr1 * expr1 * expr386 * 0.4 * expr29));

  volume_integral->dg_volume_integral_Dy_0 = 0.0;
  volume_integral->dg_volume_integral_Dy_1 = ((expr1 * expr1 * expr79) + (expr13 * expr1 * expr98) + (expr1 * expr1 *
    expr117) + (expr1 * expr13 * expr136) + (expr13 * expr13 * expr143) + (expr1 * expr13 * expr150) + (expr1 * expr1 *
    expr169) + (expr13 * expr1 * expr176) + (expr1 * expr1 * expr183));
  volume_integral->dg_volume_integral_Dy_2 = ((expr1 * expr1 * expr387 * expr79) + (expr1 * expr1 * expr386 * expr117) +
    (expr1 * expr13 * expr387 * expr136) + (expr1 * expr13 * expr386 * expr150) + (expr1 * expr1 * expr387 * expr169) +
    (expr1 * expr1 * expr386 * expr183));
  volume_integral->dg_volume_integral_Dy_3 = 0.0;
  volume_integral->dg_volume_integral_Dy_4 = ((expr1 * expr1 * expr4 * expr79) + (expr13 * expr1 * expr4 * expr98) +
    (expr1 * expr1 * expr4 * expr117) + (expr1 * expr1 * expr3 * expr169) + (expr13 * expr1 * expr3 * expr176) + (expr1
    * expr1 * expr3 * expr183));
  volume_integral->dg_volume_integral_Dy_5 = ((expr1 * expr1 * expr387 * expr4 * expr79) + (expr1 * expr1 * expr386 *
    expr4 * expr117) + (expr1 * expr1 * expr387 * expr3 * expr169) + (expr1 * expr1 * expr386 * expr3 * expr183));
  volume_integral->dg_volume_integral_Dy_6 = 0.0;
  volume_integral->dg_volume_integral_Dy_7 = ((expr1 * expr1 * 0.4 * expr79) + (expr13 * expr1 * 0.4 * expr98) + (expr1
    * expr1 * 0.4 * expr117) + (expr1 * expr13 * -0.5 * expr136) + (expr13 * expr13 * -0.5 * expr143) + (expr1 * expr13
    * -0.5 * expr150) + (expr1 * expr1 * 0.4 * expr169) + (expr13 * expr1 * 0.4 * expr176) + (expr1 * expr1 * 0.4 *
    expr183));
  volume_integral->dg_volume_integral_Dy_8 = ((expr1 * expr1 * expr387 * 0.4 * expr79) + (expr1 * expr1 * expr386 * 0.4
    * expr117) + (expr1 * expr13 * expr387 * -0.5 * expr136) + (expr1 * expr13 * expr386 * -0.5 * expr150) + (expr1 *
    expr1 * expr387 * 0.4 * expr169) + (expr1 * expr1 * expr386 * 0.4 * expr183));

  volume_integral->dg_volume_integral_Dz_0 = 0.0;
  volume_integral->dg_volume_integral_Dz_1 = ((expr1 * expr1 * expr209) + (expr13 * expr1 * expr220) + (expr1 * expr1 *
    expr231) + (expr1 * expr13 * expr242) + (expr13 * expr13 * expr247) + (expr1 * expr13 * expr252) + (expr1 * expr1 *
    expr263) + (expr13 * expr1 * expr268) + (expr1 * expr1 * expr273));
  volume_integral->dg_volume_integral_Dz_2 = ((expr1 * expr1 * expr387 * expr209) + (expr1 * expr1 * expr386 * expr231)
    + (expr1 * expr13 * expr387 * expr242) + (expr1 * expr13 * expr386 * expr252) + (expr1 * expr1 * expr387 * expr263)
    + (expr1 * expr1 * expr386 * expr273));
  volume_integral->dg_volume_integral_Dz_3 = 0.0;
  volume_integral->dg_volume_integral_Dz_4 = ((expr1 * expr1 * expr4 * expr209) + (expr13 * expr1 * expr4 * expr220) +
    (expr1 * expr1 * expr4 * expr231) + (expr1 * expr1 * expr3 * expr263) + (expr13 * expr1 * expr3 * expr268) + (expr1
    * expr1 * expr3 * expr273));
  volume_integral->dg_volume_integral_Dz_5 = ((expr1 * expr1 * expr387 * expr4 * expr209) + (expr1 * expr1 * expr386 *
    expr4 * expr231) + (expr1 * expr1 * expr387 * expr3 * expr263) + (expr1 * expr1 * expr386 * expr3 * expr273));
  volume_integral->dg_volume_integral_Dz_6 = 0.0;
  volume_integral->dg_volume_integral_Dz_7 = ((expr1 * expr1 * 0.4 * expr209) + (expr13 * expr1 * 0.4 * expr220) +
    (expr1 * expr1 * 0.4 * expr231) + (expr1 * expr13 * -0.5 * expr242) + (expr13 * expr13 * -0.5 * expr247) + (expr1 *
    expr13 * -0.5 * expr252) + (expr1 * expr1 * 0.4 * expr263) + (expr13 * expr1 * 0.4 * expr268) + (expr1 * expr1 * 0.4
    * expr273));
  volume_integral->dg_volume_integral_Dz_8 = ((expr1 * expr1 * expr387 * 0.4 * expr209) + (expr1 * expr1 * expr386 * 0.4
    * expr231) + (expr1 * expr13 * expr387 * -0.5 * expr242) + (expr1 * expr13 * expr386 * -0.5 * expr252) + (expr1 *
    expr1 * expr387 * 0.4 * expr263) + (expr1 * expr1 * expr386 * 0.4 * expr273));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = expr298;
  volume_integral->dg_volume_integral_Bx_2 = (expr390 + (expr1 * expr1 * expr386 * expr287) + (expr1 * expr13 * expr387
    * expr290) + (expr1 * expr13 * expr386 * expr292) + (expr1 * expr1 * expr387 * expr295) + expr391);
  volume_integral->dg_volume_integral_Bx_3 = 0.0;
  volume_integral->dg_volume_integral_Bx_4 = (expr394 + (expr13 * expr1 * expr4 * expr284) + (expr1 * expr1 * expr4 *
    expr287) + (expr1 * expr1 * expr3 * expr295) + (expr13 * expr1 * expr3 * expr296) + expr395);
  volume_integral->dg_volume_integral_Bx_5 = ((expr1 * expr1 * expr387 * expr4 * expr281) + (expr1 * expr1 * expr386 *
    expr4 * expr287) + (expr1 * expr1 * expr387 * expr3 * expr295) + (expr1 * expr1 * expr386 * expr3 * expr297));
  volume_integral->dg_volume_integral_Bx_6 = 0.0;
  volume_integral->dg_volume_integral_Bx_7 = (expr401 + (expr13 * expr1 * 0.4 * expr284) + expr402 + (expr1 * expr13 *
    -0.5 * expr290) + expr403 + (expr1 * expr13 * -0.5 * expr292) + expr404 + (expr13 * expr1 * 0.4 * expr296) +
    expr405);
  volume_integral->dg_volume_integral_Bx_8 = ((expr1 * expr1 * expr387 * 0.4 * expr281) + (expr1 * expr1 * expr386 * 0.4
    * expr287) + (expr1 * expr13 * expr387 * -0.5 * expr290) + (expr1 * expr13 * expr386 * -0.5 * expr292) + (expr1 *
    expr1 * expr387 * 0.4 * expr295) + (expr1 * expr1 * expr386 * 0.4 * expr297));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = ((expr1 * expr1 * expr308) + (expr13 * expr1 * expr313) + (expr1 * expr1 *
    expr318) + (expr1 * expr13 * expr323) + (expr13 * expr13 * expr326) + (expr1 * expr13 * expr329) + (expr1 * expr1 *
    expr334) + (expr13 * expr1 * expr337) + (expr1 * expr1 * expr340));
  volume_integral->dg_volume_integral_By_2 = ((expr1 * expr1 * expr387 * expr308) + (expr1 * expr1 * expr386 * expr318)
    + (expr1 * expr13 * expr387 * expr323) + (expr1 * expr13 * expr386 * expr329) + (expr1 * expr1 * expr387 * expr334)
    + (expr1 * expr1 * expr386 * expr340));
  volume_integral->dg_volume_integral_By_3 = 0.0;
  volume_integral->dg_volume_integral_By_4 = ((expr1 * expr1 * expr4 * expr308) + (expr13 * expr1 * expr4 * expr313) +
    (expr1 * expr1 * expr4 * expr318) + (expr1 * expr1 * expr3 * expr334) + (expr13 * expr1 * expr3 * expr337) + (expr1
    * expr1 * expr3 * expr340));
  volume_integral->dg_volume_integral_By_5 = ((expr1 * expr1 * expr387 * expr4 * expr308) + (expr1 * expr1 * expr386 *
    expr4 * expr318) + (expr1 * expr1 * expr387 * expr3 * expr334) + (expr1 * expr1 * expr386 * expr3 * expr340));
  volume_integral->dg_volume_integral_By_6 = 0.0;
  volume_integral->dg_volume_integral_By_7 = ((expr1 * expr1 * 0.4 * expr308) + (expr13 * expr1 * 0.4 * expr313) +
    (expr1 * expr1 * 0.4 * expr318) + (expr1 * expr13 * -0.5 * expr323) + (expr13 * expr13 * -0.5 * expr326) + (expr1 *
    expr13 * -0.5 * expr329) + (expr1 * expr1 * 0.4 * expr334) + (expr13 * expr1 * 0.4 * expr337) + (expr1 * expr1 * 0.4
    * expr340));
  volume_integral->dg_volume_integral_By_8 = ((expr1 * expr1 * expr387 * 0.4 * expr308) + (expr1 * expr1 * expr386 * 0.4
    * expr318) + (expr1 * expr13 * expr387 * -0.5 * expr323) + (expr1 * expr13 * expr386 * -0.5 * expr329) + (expr1 *
    expr1 * expr387 * 0.4 * expr334) + (expr1 * expr1 * expr386 * 0.4 * expr340));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = ((expr1 * expr1 * expr341) + (expr13 * expr1 * expr342) + (expr1 * expr1 *
    expr343) + (expr1 * expr13 * expr344) + (expr13 * expr13 * expr345) + (expr1 * expr13 * expr346) + (expr1 * expr1 *
    expr347) + (expr13 * expr1 * expr348) + (expr1 * expr1 * expr349));
  volume_integral->dg_volume_integral_Bz_2 = ((expr1 * expr1 * expr387 * expr341) + (expr1 * expr1 * expr386 * expr343)
    + (expr1 * expr13 * expr387 * expr344) + (expr1 * expr13 * expr386 * expr346) + (expr1 * expr1 * expr387 * expr347)
    + (expr1 * expr1 * expr386 * expr349));
  volume_integral->dg_volume_integral_Bz_3 = 0.0;
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * expr4 * expr341) + (expr13 * expr1 * expr4 * expr342) +
    (expr1 * expr1 * expr4 * expr343) + (expr1 * expr1 * expr3 * expr347) + (expr13 * expr1 * expr3 * expr348) + (expr1
    * expr1 * expr3 * expr349));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * expr387 * expr4 * expr341) + (expr1 * expr1 * expr386 *
    expr4 * expr343) + (expr1 * expr1 * expr387 * expr3 * expr347) + (expr1 * expr1 * expr386 * expr3 * expr349));
  volume_integral->dg_volume_integral_Bz_6 = 0.0;
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * 0.4 * expr341) + (expr13 * expr1 * 0.4 * expr342) +
    (expr1 * expr1 * 0.4 * expr343) + (expr1 * expr13 * -0.5 * expr344) + (expr13 * expr13 * -0.5 * expr345) + (expr1 *
    expr13 * -0.5 * expr346) + (expr1 * expr1 * 0.4 * expr347) + (expr13 * expr1 * 0.4 * expr348) + (expr1 * expr1 * 0.4
    * expr349));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * expr387 * 0.4 * expr341) + (expr1 * expr1 * expr386 * 0.4
    * expr343) + (expr1 * expr13 * expr387 * -0.5 * expr344) + (expr1 * expr13 * expr386 * -0.5 * expr346) + (expr1 *
    expr1 * expr387 * 0.4 * expr347) + (expr1 * expr1 * expr386 * 0.4 * expr349));

  volume_integral->dg_volume_integral_phi_0 = 0.0;
  volume_integral->dg_volume_integral_phi_1 = ((expr1 * expr1 * expr351) + (expr13 * expr1 * expr353) + (expr1 * expr1 *
    expr355) + (expr1 * expr13 * expr357) + (expr13 * expr13 * expr359) + (expr1 * expr13 * expr361) + (expr1 * expr1 *
    expr363) + (expr13 * expr1 * expr365) + (expr1 * expr1 * expr367));
  volume_integral->dg_volume_integral_phi_2 = ((expr1 * expr1 * expr387 * expr351) + (expr1 * expr1 * expr386 * expr355)
    + (expr1 * expr13 * expr387 * expr357) + (expr1 * expr13 * expr386 * expr361) + (expr1 * expr1 * expr387 * expr363)
    + (expr1 * expr1 * expr386 * expr367));
  volume_integral->dg_volume_integral_phi_3 = 0.0;
  volume_integral->dg_volume_integral_phi_4 = ((expr1 * expr1 * expr4 * expr351) + (expr13 * expr1 * expr4 * expr353) +
    (expr1 * expr1 * expr4 * expr355) + (expr1 * expr1 * expr3 * expr363) + (expr13 * expr1 * expr3 * expr365) + (expr1
    * expr1 * expr3 * expr367));
  volume_integral->dg_volume_integral_phi_5 = ((expr1 * expr1 * expr387 * expr4 * expr351) + (expr1 * expr1 * expr386 *
    expr4 * expr355) + (expr1 * expr1 * expr387 * expr3 * expr363) + (expr1 * expr1 * expr386 * expr3 * expr367));
  volume_integral->dg_volume_integral_phi_6 = 0.0;
  volume_integral->dg_volume_integral_phi_7 = ((expr1 * expr1 * 0.4 * expr351) + (expr13 * expr1 * 0.4 * expr353) +
    (expr1 * expr1 * 0.4 * expr355) + (expr1 * expr13 * -0.5 * expr357) + (expr13 * expr13 * -0.5 * expr359) + (expr1 *
    expr13 * -0.5 * expr361) + (expr1 * expr1 * 0.4 * expr363) + (expr13 * expr1 * 0.4 * expr365) + (expr1 * expr1 * 0.4
    * expr367));
  volume_integral->dg_volume_integral_phi_8 = ((expr1 * expr1 * expr387 * 0.4 * expr351) + (expr1 * expr1 * expr386 *
    0.4 * expr355) + (expr1 * expr13 * expr387 * -0.5 * expr357) + (expr1 * expr13 * expr386 * -0.5 * expr361) + (expr1
    * expr1 * expr387 * 0.4 * expr363) + (expr1 * expr1 * expr386 * 0.4 * expr367));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = ((expr1 * expr1 * expr369) + (expr13 * expr1 * expr371) + (expr1 * expr1 *
    expr373) + (expr1 * expr13 * expr375) + (expr13 * expr13 * expr377) + (expr1 * expr13 * expr379) + (expr1 * expr1 *
    expr381) + (expr13 * expr1 * expr383) + (expr1 * expr1 * expr385));
  volume_integral->dg_volume_integral_psi_2 = ((expr1 * expr1 * expr387 * expr369) + (expr1 * expr1 * expr386 * expr373)
    + (expr1 * expr13 * expr387 * expr375) + (expr1 * expr13 * expr386 * expr379) + (expr1 * expr1 * expr387 * expr381)
    + (expr1 * expr1 * expr386 * expr385));
  volume_integral->dg_volume_integral_psi_3 = 0.0;
  volume_integral->dg_volume_integral_psi_4 = ((expr1 * expr1 * expr4 * expr369) + (expr13 * expr1 * expr4 * expr371) +
    (expr1 * expr1 * expr4 * expr373) + (expr1 * expr1 * expr3 * expr381) + (expr13 * expr1 * expr3 * expr383) + (expr1
    * expr1 * expr3 * expr385));
  volume_integral->dg_volume_integral_psi_5 = ((expr1 * expr1 * expr387 * expr4 * expr369) + (expr1 * expr1 * expr386 *
    expr4 * expr373) + (expr1 * expr1 * expr387 * expr3 * expr381) + (expr1 * expr1 * expr386 * expr3 * expr385));
  volume_integral->dg_volume_integral_psi_6 = 0.0;
  volume_integral->dg_volume_integral_psi_7 = ((expr1 * expr1 * 0.4 * expr369) + (expr13 * expr1 * 0.4 * expr371) +
    (expr1 * expr1 * 0.4 * expr373) + (expr1 * expr13 * -0.5 * expr375) + (expr13 * expr13 * -0.5 * expr377) + (expr1 *
    expr13 * -0.5 * expr379) + (expr1 * expr1 * 0.4 * expr381) + (expr13 * expr1 * 0.4 * expr383) + (expr1 * expr1 * 0.4
    * expr385));
  volume_integral->dg_volume_integral_psi_8 = ((expr1 * expr1 * expr387 * 0.4 * expr369) + (expr1 * expr1 * expr386 *
    0.4 * expr373) + (expr1 * expr13 * expr387 * -0.5 * expr375) + (expr1 * expr13 * expr386 * -0.5 * expr379) + (expr1
    * expr1 * expr387 * 0.4 * expr381) + (expr1 * expr1 * expr386 * 0.4 * expr385));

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
gr_hyperbolic_maxwell_2d_p2_modal_dg_y_volume_integral(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, gr_hyperbolic_maxwell_2d_p2_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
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
  double expr5 = (expr4 * phi_1);
  double expr6 = (0.4 * phi_2);
  double expr7 = (expr4 * phi_3);
  double expr8 = (0.4 * expr4 * phi_5);
  double expr9 = (0.4 * phi_6);
  double expr10 = (expr4 * 0.4 * phi_7);
  double expr11 = (0.4 * 0.4 * phi_8);
  double expr12 = (expr2 * (chi * (phi_0 + expr5 + expr6 + expr7 + (expr4 * expr4 * phi_4) + expr8 + expr9 + expr10 +
    expr11)));
  double expr13 = (8.0 / 9.0);
  double expr14 = (-0.5 * phi_2);
  double expr15 = (-0.5 * 0.4 * phi_8);
  double expr16 = (expr2 * (chi * (phi_0 + expr14 + expr7 + (-0.5 * expr4 * phi_5) + expr9 + expr15)));
  double expr17 = (expr3 * phi_1);
  double expr18 = (expr3 * 0.4 * phi_7);
  double expr19 = (expr2 * (chi * (phi_0 + expr17 + expr6 + expr7 + (expr3 * expr4 * phi_4) + expr8 + expr9 + expr18 +
    expr11)));
  double expr20 = (-0.5 * phi_6);
  double expr21 = (0.4 * -0.5 * phi_8);
  double expr22 = (expr2 * (chi * (phi_0 + expr5 + expr6 + expr20 + (expr4 * -0.5 * phi_7) + expr21)));
  double expr23 = (expr2 * (chi * (phi_0 + expr14 + expr20 + (-0.5 * -0.5 * phi_8))));
  double expr24 = (expr2 * (chi * (phi_0 + expr17 + expr6 + expr20 + (expr3 * -0.5 * phi_7) + expr21)));
  double expr25 = (expr3 * phi_3);
  double expr26 = (0.4 * expr3 * phi_5);
  double expr27 = (expr2 * (chi * (phi_0 + expr5 + expr6 + expr25 + (expr4 * expr3 * phi_4) + expr26 + expr9 + expr10 +
    expr11)));
  double expr28 = (expr2 * (chi * (phi_0 + expr14 + expr25 + (-0.5 * expr3 * phi_5) + expr9 + expr15)));
  double expr29 = (expr2 * (chi * (phi_0 + expr17 + expr6 + expr25 + (expr3 * expr3 * phi_4) + expr26 + expr9 + expr18 +
    expr11)));
  double expr30 = ((expr1 * expr1 * expr12) + (expr13 * expr1 * expr16) + (expr1 * expr1 * expr19) + (expr1 * expr13 *
    expr22) + (expr13 * expr13 * expr23) + (expr1 * expr13 * expr24) + (expr1 * expr1 * expr27) + (expr13 * expr1 *
    expr28) + (expr1 * expr1 * expr29));
  double expr31 = (expr4 * alpha_1);
  double expr32 = (0.4 * alpha_2);
  double expr33 = (expr4 * alpha_3);
  double expr34 = (0.4 * expr4 * alpha_5);
  double expr35 = (0.4 * alpha_6);
  double expr36 = (expr4 * 0.4 * alpha_7);
  double expr37 = (0.4 * 0.4 * alpha_8);
  double expr38 = (alpha_0 + expr31 + expr32 + expr33 + (expr4 * expr4 * alpha_4) + expr34 + expr35 + expr36 + expr37);
  double expr39 = (expr4 * Bz_1);
  double expr40 = (0.4 * Bz_2);
  double expr41 = (expr4 * Bz_3);
  double expr42 = (0.4 * expr4 * Bz_5);
  double expr43 = (0.4 * Bz_6);
  double expr44 = (expr4 * 0.4 * Bz_7);
  double expr45 = (0.4 * 0.4 * Bz_8);
  double expr46 = (Bz_0 + expr39 + expr40 + expr41 + (expr4 * expr4 * Bz_4) + expr42 + expr43 + expr44 + expr45);
  double expr47 = (expr4 * beta_x_1);
  double expr48 = (0.4 * beta_x_2);
  double expr49 = (expr4 * beta_x_3);
  double expr50 = (0.4 * expr4 * beta_x_5);
  double expr51 = (0.4 * beta_x_6);
  double expr52 = (expr4 * 0.4 * beta_x_7);
  double expr53 = (0.4 * 0.4 * beta_x_8);
  double expr54 = (beta_x_0 + expr47 + expr48 + expr49 + (expr4 * expr4 * beta_x_4) + expr50 + expr51 + expr52 +
    expr53);
  double expr55 = (expr4 * Dy_1);
  double expr56 = (0.4 * Dy_2);
  double expr57 = (expr4 * Dy_3);
  double expr58 = (0.4 * expr4 * Dy_5);
  double expr59 = (0.4 * Dy_6);
  double expr60 = (expr4 * 0.4 * Dy_7);
  double expr61 = (0.4 * 0.4 * Dy_8);
  double expr62 = (Dy_0 + expr55 + expr56 + expr57 + (expr4 * expr4 * Dy_4) + expr58 + expr59 + expr60 + expr61);
  double expr63 = (expr4 * beta_y_1);
  double expr64 = (0.4 * beta_y_2);
  double expr65 = (expr4 * beta_y_3);
  double expr66 = (0.4 * expr4 * beta_y_5);
  double expr67 = (0.4 * beta_y_6);
  double expr68 = (expr4 * 0.4 * beta_y_7);
  double expr69 = (0.4 * 0.4 * beta_y_8);
  double expr70 = (beta_y_0 + expr63 + expr64 + expr65 + (expr4 * expr4 * beta_y_4) + expr66 + expr67 + expr68 +
    expr69);
  double expr71 = (expr4 * Dx_1);
  double expr72 = (0.4 * Dx_2);
  double expr73 = (expr4 * Dx_3);
  double expr74 = (0.4 * expr4 * Dx_5);
  double expr75 = (0.4 * Dx_6);
  double expr76 = (expr4 * 0.4 * Dx_7);
  double expr77 = (0.4 * 0.4 * Dx_8);
  double expr78 = (Dx_0 + expr71 + expr72 + expr73 + (expr4 * expr4 * Dx_4) + expr74 + expr75 + expr76 + expr77);
  double expr79 = (expr2 * ((expr38 * expr46) - ((expr54 * expr62) - (expr70 * expr78))));
  double expr80 = (-0.5 * alpha_2);
  double expr81 = (-0.5 * 0.4 * alpha_8);
  double expr82 = (alpha_0 + expr80 + expr33 + (-0.5 * expr4 * alpha_5) + expr35 + expr81);
  double expr83 = (-0.5 * Bz_2);
  double expr84 = (-0.5 * 0.4 * Bz_8);
  double expr85 = (Bz_0 + expr83 + expr41 + (-0.5 * expr4 * Bz_5) + expr43 + expr84);
  double expr86 = (-0.5 * beta_x_2);
  double expr87 = (-0.5 * 0.4 * beta_x_8);
  double expr88 = (beta_x_0 + expr86 + expr49 + (-0.5 * expr4 * beta_x_5) + expr51 + expr87);
  double expr89 = (-0.5 * Dy_2);
  double expr90 = (-0.5 * 0.4 * Dy_8);
  double expr91 = (Dy_0 + expr89 + expr57 + (-0.5 * expr4 * Dy_5) + expr59 + expr90);
  double expr92 = (-0.5 * beta_y_2);
  double expr93 = (-0.5 * 0.4 * beta_y_8);
  double expr94 = (beta_y_0 + expr92 + expr65 + (-0.5 * expr4 * beta_y_5) + expr67 + expr93);
  double expr95 = (-0.5 * Dx_2);
  double expr96 = (-0.5 * 0.4 * Dx_8);
  double expr97 = (Dx_0 + expr95 + expr73 + (-0.5 * expr4 * Dx_5) + expr75 + expr96);
  double expr98 = (expr2 * ((expr82 * expr85) - ((expr88 * expr91) - (expr94 * expr97))));
  double expr99 = (expr3 * alpha_1);
  double expr100 = (expr3 * 0.4 * alpha_7);
  double expr101 = (alpha_0 + expr99 + expr32 + expr33 + (expr3 * expr4 * alpha_4) + expr34 + expr35 + expr100 +
    expr37);
  double expr102 = (expr3 * Bz_1);
  double expr103 = (expr3 * 0.4 * Bz_7);
  double expr104 = (Bz_0 + expr102 + expr40 + expr41 + (expr3 * expr4 * Bz_4) + expr42 + expr43 + expr103 + expr45);
  double expr105 = (expr3 * beta_x_1);
  double expr106 = (expr3 * 0.4 * beta_x_7);
  double expr107 = (beta_x_0 + expr105 + expr48 + expr49 + (expr3 * expr4 * beta_x_4) + expr50 + expr51 + expr106 +
    expr53);
  double expr108 = (expr3 * Dy_1);
  double expr109 = (expr3 * 0.4 * Dy_7);
  double expr110 = (Dy_0 + expr108 + expr56 + expr57 + (expr3 * expr4 * Dy_4) + expr58 + expr59 + expr109 + expr61);
  double expr111 = (expr3 * beta_y_1);
  double expr112 = (expr3 * 0.4 * beta_y_7);
  double expr113 = (beta_y_0 + expr111 + expr64 + expr65 + (expr3 * expr4 * beta_y_4) + expr66 + expr67 + expr112 +
    expr69);
  double expr114 = (expr3 * Dx_1);
  double expr115 = (expr3 * 0.4 * Dx_7);
  double expr116 = (Dx_0 + expr114 + expr72 + expr73 + (expr3 * expr4 * Dx_4) + expr74 + expr75 + expr115 + expr77);
  double expr117 = (expr2 * ((expr101 * expr104) - ((expr107 * expr110) - (expr113 * expr116))));
  double expr118 = (-0.5 * alpha_6);
  double expr119 = (0.4 * -0.5 * alpha_8);
  double expr120 = (alpha_0 + expr31 + expr32 + expr118 + (expr4 * -0.5 * alpha_7) + expr119);
  double expr121 = (-0.5 * Bz_6);
  double expr122 = (0.4 * -0.5 * Bz_8);
  double expr123 = (Bz_0 + expr39 + expr40 + expr121 + (expr4 * -0.5 * Bz_7) + expr122);
  double expr124 = (-0.5 * beta_x_6);
  double expr125 = (0.4 * -0.5 * beta_x_8);
  double expr126 = (beta_x_0 + expr47 + expr48 + expr124 + (expr4 * -0.5 * beta_x_7) + expr125);
  double expr127 = (-0.5 * Dy_6);
  double expr128 = (0.4 * -0.5 * Dy_8);
  double expr129 = (Dy_0 + expr55 + expr56 + expr127 + (expr4 * -0.5 * Dy_7) + expr128);
  double expr130 = (-0.5 * beta_y_6);
  double expr131 = (0.4 * -0.5 * beta_y_8);
  double expr132 = (beta_y_0 + expr63 + expr64 + expr130 + (expr4 * -0.5 * beta_y_7) + expr131);
  double expr133 = (-0.5 * Dx_6);
  double expr134 = (0.4 * -0.5 * Dx_8);
  double expr135 = (Dx_0 + expr71 + expr72 + expr133 + (expr4 * -0.5 * Dx_7) + expr134);
  double expr136 = (expr2 * ((expr120 * expr123) - ((expr126 * expr129) - (expr132 * expr135))));
  double expr137 = (alpha_0 + expr80 + expr118 + (-0.5 * -0.5 * alpha_8));
  double expr138 = (Bz_0 + expr83 + expr121 + (-0.5 * -0.5 * Bz_8));
  double expr139 = (beta_x_0 + expr86 + expr124 + (-0.5 * -0.5 * beta_x_8));
  double expr140 = (Dy_0 + expr89 + expr127 + (-0.5 * -0.5 * Dy_8));
  double expr141 = (beta_y_0 + expr92 + expr130 + (-0.5 * -0.5 * beta_y_8));
  double expr142 = (Dx_0 + expr95 + expr133 + (-0.5 * -0.5 * Dx_8));
  double expr143 = (expr2 * ((expr137 * expr138) - ((expr139 * expr140) - (expr141 * expr142))));
  double expr144 = (alpha_0 + expr99 + expr32 + expr118 + (expr3 * -0.5 * alpha_7) + expr119);
  double expr145 = (Bz_0 + expr102 + expr40 + expr121 + (expr3 * -0.5 * Bz_7) + expr122);
  double expr146 = (beta_x_0 + expr105 + expr48 + expr124 + (expr3 * -0.5 * beta_x_7) + expr125);
  double expr147 = (Dy_0 + expr108 + expr56 + expr127 + (expr3 * -0.5 * Dy_7) + expr128);
  double expr148 = (beta_y_0 + expr111 + expr64 + expr130 + (expr3 * -0.5 * beta_y_7) + expr131);
  double expr149 = (Dx_0 + expr114 + expr72 + expr133 + (expr3 * -0.5 * Dx_7) + expr134);
  double expr150 = (expr2 * ((expr144 * expr145) - ((expr146 * expr147) - (expr148 * expr149))));
  double expr151 = (expr3 * alpha_3);
  double expr152 = (0.4 * expr3 * alpha_5);
  double expr153 = (alpha_0 + expr31 + expr32 + expr151 + (expr4 * expr3 * alpha_4) + expr152 + expr35 + expr36 +
    expr37);
  double expr154 = (expr3 * Bz_3);
  double expr155 = (0.4 * expr3 * Bz_5);
  double expr156 = (Bz_0 + expr39 + expr40 + expr154 + (expr4 * expr3 * Bz_4) + expr155 + expr43 + expr44 + expr45);
  double expr157 = (expr3 * beta_x_3);
  double expr158 = (0.4 * expr3 * beta_x_5);
  double expr159 = (beta_x_0 + expr47 + expr48 + expr157 + (expr4 * expr3 * beta_x_4) + expr158 + expr51 + expr52 +
    expr53);
  double expr160 = (expr3 * Dy_3);
  double expr161 = (0.4 * expr3 * Dy_5);
  double expr162 = (Dy_0 + expr55 + expr56 + expr160 + (expr4 * expr3 * Dy_4) + expr161 + expr59 + expr60 + expr61);
  double expr163 = (expr3 * beta_y_3);
  double expr164 = (0.4 * expr3 * beta_y_5);
  double expr165 = (beta_y_0 + expr63 + expr64 + expr163 + (expr4 * expr3 * beta_y_4) + expr164 + expr67 + expr68 +
    expr69);
  double expr166 = (expr3 * Dx_3);
  double expr167 = (0.4 * expr3 * Dx_5);
  double expr168 = (Dx_0 + expr71 + expr72 + expr166 + (expr4 * expr3 * Dx_4) + expr167 + expr75 + expr76 + expr77);
  double expr169 = (expr2 * ((expr153 * expr156) - ((expr159 * expr162) - (expr165 * expr168))));
  double expr170 = (alpha_0 + expr80 + expr151 + (-0.5 * expr3 * alpha_5) + expr35 + expr81);
  double expr171 = (Bz_0 + expr83 + expr154 + (-0.5 * expr3 * Bz_5) + expr43 + expr84);
  double expr172 = (beta_x_0 + expr86 + expr157 + (-0.5 * expr3 * beta_x_5) + expr51 + expr87);
  double expr173 = (Dy_0 + expr89 + expr160 + (-0.5 * expr3 * Dy_5) + expr59 + expr90);
  double expr174 = (beta_y_0 + expr92 + expr163 + (-0.5 * expr3 * beta_y_5) + expr67 + expr93);
  double expr175 = (Dx_0 + expr95 + expr166 + (-0.5 * expr3 * Dx_5) + expr75 + expr96);
  double expr176 = (expr2 * ((expr170 * expr171) - ((expr172 * expr173) - (expr174 * expr175))));
  double expr177 = (alpha_0 + expr99 + expr32 + expr151 + (expr3 * expr3 * alpha_4) + expr152 + expr35 + expr100 +
    expr37);
  double expr178 = (Bz_0 + expr102 + expr40 + expr154 + (expr3 * expr3 * Bz_4) + expr155 + expr43 + expr103 + expr45);
  double expr179 = (beta_x_0 + expr105 + expr48 + expr157 + (expr3 * expr3 * beta_x_4) + expr158 + expr51 + expr106 +
    expr53);
  double expr180 = (Dy_0 + expr108 + expr56 + expr160 + (expr3 * expr3 * Dy_4) + expr161 + expr59 + expr109 + expr61);
  double expr181 = (beta_y_0 + expr111 + expr64 + expr163 + (expr3 * expr3 * beta_y_4) + expr164 + expr67 + expr112 +
    expr69);
  double expr182 = (Dx_0 + expr114 + expr72 + expr166 + (expr3 * expr3 * Dx_4) + expr167 + expr75 + expr115 + expr77);
  double expr183 = (expr2 * ((expr177 * expr178) - ((expr179 * expr180) - (expr181 * expr182))));
  double expr184 = (expr4 * By_1);
  double expr185 = (0.4 * By_2);
  double expr186 = (expr4 * By_3);
  double expr187 = (0.4 * expr4 * By_5);
  double expr188 = (0.4 * By_6);
  double expr189 = (expr4 * 0.4 * By_7);
  double expr190 = (0.4 * 0.4 * By_8);
  double expr191 = (By_0 + expr184 + expr185 + expr186 + (expr4 * expr4 * By_4) + expr187 + expr188 + expr189 +
    expr190);
  double expr192 = (expr4 * Dz_1);
  double expr193 = (0.4 * Dz_2);
  double expr194 = (expr4 * Dz_3);
  double expr195 = (0.4 * expr4 * Dz_5);
  double expr196 = (0.4 * Dz_6);
  double expr197 = (expr4 * 0.4 * Dz_7);
  double expr198 = (0.4 * 0.4 * Dz_8);
  double expr199 = (Dz_0 + expr192 + expr193 + expr194 + (expr4 * expr4 * Dz_4) + expr195 + expr196 + expr197 +
    expr198);
  double expr200 = (expr4 * beta_z_1);
  double expr201 = (0.4 * beta_z_2);
  double expr202 = (expr4 * beta_z_3);
  double expr203 = (0.4 * expr4 * beta_z_5);
  double expr204 = (0.4 * beta_z_6);
  double expr205 = (expr4 * 0.4 * beta_z_7);
  double expr206 = (0.4 * 0.4 * beta_z_8);
  double expr207 = (beta_z_0 + expr200 + expr201 + expr202 + (expr4 * expr4 * beta_z_4) + expr203 + expr204 + expr205 +
    expr206);
  double expr208 = ((expr38 * expr191) + -(((expr54 * expr199) - (expr207 * expr78))));
  double expr209 = -((expr2 * expr208));
  double expr210 = (-0.5 * By_2);
  double expr211 = (-0.5 * 0.4 * By_8);
  double expr212 = (By_0 + expr210 + expr186 + (-0.5 * expr4 * By_5) + expr188 + expr211);
  double expr213 = (-0.5 * Dz_2);
  double expr214 = (-0.5 * 0.4 * Dz_8);
  double expr215 = (Dz_0 + expr213 + expr194 + (-0.5 * expr4 * Dz_5) + expr196 + expr214);
  double expr216 = (-0.5 * beta_z_2);
  double expr217 = (-0.5 * 0.4 * beta_z_8);
  double expr218 = (beta_z_0 + expr216 + expr202 + (-0.5 * expr4 * beta_z_5) + expr204 + expr217);
  double expr219 = ((expr82 * expr212) + -(((expr88 * expr215) - (expr218 * expr97))));
  double expr220 = -((expr2 * expr219));
  double expr221 = (expr3 * By_1);
  double expr222 = (expr3 * 0.4 * By_7);
  double expr223 = (By_0 + expr221 + expr185 + expr186 + (expr3 * expr4 * By_4) + expr187 + expr188 + expr222 +
    expr190);
  double expr224 = (expr3 * Dz_1);
  double expr225 = (expr3 * 0.4 * Dz_7);
  double expr226 = (Dz_0 + expr224 + expr193 + expr194 + (expr3 * expr4 * Dz_4) + expr195 + expr196 + expr225 +
    expr198);
  double expr227 = (expr3 * beta_z_1);
  double expr228 = (expr3 * 0.4 * beta_z_7);
  double expr229 = (beta_z_0 + expr227 + expr201 + expr202 + (expr3 * expr4 * beta_z_4) + expr203 + expr204 + expr228 +
    expr206);
  double expr230 = ((expr101 * expr223) + -(((expr107 * expr226) - (expr229 * expr116))));
  double expr231 = -((expr2 * expr230));
  double expr232 = (-0.5 * By_6);
  double expr233 = (0.4 * -0.5 * By_8);
  double expr234 = (By_0 + expr184 + expr185 + expr232 + (expr4 * -0.5 * By_7) + expr233);
  double expr235 = (-0.5 * Dz_6);
  double expr236 = (0.4 * -0.5 * Dz_8);
  double expr237 = (Dz_0 + expr192 + expr193 + expr235 + (expr4 * -0.5 * Dz_7) + expr236);
  double expr238 = (-0.5 * beta_z_6);
  double expr239 = (0.4 * -0.5 * beta_z_8);
  double expr240 = (beta_z_0 + expr200 + expr201 + expr238 + (expr4 * -0.5 * beta_z_7) + expr239);
  double expr241 = ((expr120 * expr234) + -(((expr126 * expr237) - (expr240 * expr135))));
  double expr242 = -((expr2 * expr241));
  double expr243 = (By_0 + expr210 + expr232 + (-0.5 * -0.5 * By_8));
  double expr244 = (Dz_0 + expr213 + expr235 + (-0.5 * -0.5 * Dz_8));
  double expr245 = (beta_z_0 + expr216 + expr238 + (-0.5 * -0.5 * beta_z_8));
  double expr246 = ((expr137 * expr243) + -(((expr139 * expr244) - (expr245 * expr142))));
  double expr247 = -((expr2 * expr246));
  double expr248 = (By_0 + expr221 + expr185 + expr232 + (expr3 * -0.5 * By_7) + expr233);
  double expr249 = (Dz_0 + expr224 + expr193 + expr235 + (expr3 * -0.5 * Dz_7) + expr236);
  double expr250 = (beta_z_0 + expr227 + expr201 + expr238 + (expr3 * -0.5 * beta_z_7) + expr239);
  double expr251 = ((expr144 * expr248) + -(((expr146 * expr249) - (expr250 * expr149))));
  double expr252 = -((expr2 * expr251));
  double expr253 = (expr3 * By_3);
  double expr254 = (0.4 * expr3 * By_5);
  double expr255 = (By_0 + expr184 + expr185 + expr253 + (expr4 * expr3 * By_4) + expr254 + expr188 + expr189 +
    expr190);
  double expr256 = (expr3 * Dz_3);
  double expr257 = (0.4 * expr3 * Dz_5);
  double expr258 = (Dz_0 + expr192 + expr193 + expr256 + (expr4 * expr3 * Dz_4) + expr257 + expr196 + expr197 +
    expr198);
  double expr259 = (expr3 * beta_z_3);
  double expr260 = (0.4 * expr3 * beta_z_5);
  double expr261 = (beta_z_0 + expr200 + expr201 + expr259 + (expr4 * expr3 * beta_z_4) + expr260 + expr204 + expr205 +
    expr206);
  double expr262 = ((expr153 * expr255) + -(((expr159 * expr258) - (expr261 * expr168))));
  double expr263 = -((expr2 * expr262));
  double expr264 = (By_0 + expr210 + expr253 + (-0.5 * expr3 * By_5) + expr188 + expr211);
  double expr265 = (Dz_0 + expr213 + expr256 + (-0.5 * expr3 * Dz_5) + expr196 + expr214);
  double expr266 = (beta_z_0 + expr216 + expr259 + (-0.5 * expr3 * beta_z_5) + expr204 + expr217);
  double expr267 = ((expr170 * expr264) + -(((expr172 * expr265) - (expr266 * expr175))));
  double expr268 = -((expr2 * expr267));
  double expr269 = (By_0 + expr221 + expr185 + expr253 + (expr3 * expr3 * By_4) + expr254 + expr188 + expr222 +
    expr190);
  double expr270 = (Dz_0 + expr224 + expr193 + expr256 + (expr3 * expr3 * Dz_4) + expr257 + expr196 + expr225 +
    expr198);
  double expr271 = (beta_z_0 + expr227 + expr201 + expr259 + (expr3 * expr3 * beta_z_4) + expr260 + expr204 + expr228 +
    expr206);
  double expr272 = ((expr177 * expr269) + -(((expr179 * expr270) - (expr271 * expr182))));
  double expr273 = -((expr2 * expr272));
  double expr274 = (expr4 * psi_1);
  double expr275 = (0.4 * psi_2);
  double expr276 = (expr4 * psi_3);
  double expr277 = (0.4 * expr4 * psi_5);
  double expr278 = (0.4 * psi_6);
  double expr279 = (expr4 * 0.4 * psi_7);
  double expr280 = (0.4 * 0.4 * psi_8);
  double expr281 = (gamma * (psi_0 + expr274 + expr275 + expr276 + (expr4 * expr4 * psi_4) + expr277 + expr278 + expr279
    + expr280));
  double expr282 = (-0.5 * psi_2);
  double expr283 = (-0.5 * 0.4 * psi_8);
  double expr284 = (gamma * (psi_0 + expr282 + expr276 + (-0.5 * expr4 * psi_5) + expr278 + expr283));
  double expr285 = (expr3 * psi_1);
  double expr286 = (expr3 * 0.4 * psi_7);
  double expr287 = (gamma * (psi_0 + expr285 + expr275 + expr276 + (expr3 * expr4 * psi_4) + expr277 + expr278 + expr286
    + expr280));
  double expr288 = (-0.5 * psi_6);
  double expr289 = (0.4 * -0.5 * psi_8);
  double expr290 = (gamma * (psi_0 + expr274 + expr275 + expr288 + (expr4 * -0.5 * psi_7) + expr289));
  double expr291 = (gamma * (psi_0 + expr282 + expr288 + (-0.5 * -0.5 * psi_8)));
  double expr292 = (gamma * (psi_0 + expr285 + expr275 + expr288 + (expr3 * -0.5 * psi_7) + expr289));
  double expr293 = (expr3 * psi_3);
  double expr294 = (0.4 * expr3 * psi_5);
  double expr295 = (gamma * (psi_0 + expr274 + expr275 + expr293 + (expr4 * expr3 * psi_4) + expr294 + expr278 + expr279
    + expr280));
  double expr296 = (gamma * (psi_0 + expr282 + expr293 + (-0.5 * expr3 * psi_5) + expr278 + expr283));
  double expr297 = (gamma * (psi_0 + expr285 + expr275 + expr293 + (expr3 * expr3 * psi_4) + expr294 + expr278 + expr286
    + expr280));
  double expr298 = ((expr1 * expr1 * expr281) + (expr13 * expr1 * expr284) + (expr1 * expr1 * expr287) + (expr1 * expr13
    * expr290) + (expr13 * expr13 * expr291) + (expr1 * expr13 * expr292) + (expr1 * expr1 * expr295) + (expr13 * expr1
    * expr296) + (expr1 * expr1 * expr297));
  double expr299 = (expr4 * Bx_1);
  double expr300 = (0.4 * Bx_2);
  double expr301 = (expr4 * Bx_3);
  double expr302 = (0.4 * expr4 * Bx_5);
  double expr303 = (0.4 * Bx_6);
  double expr304 = (expr4 * 0.4 * Bx_7);
  double expr305 = (0.4 * 0.4 * Bx_8);
  double expr306 = (Bx_0 + expr299 + expr300 + expr301 + (expr4 * expr4 * Bx_4) + expr302 + expr303 + expr304 +
    expr305);
  double expr307 = ((expr38 * expr199) + -(((expr54 * expr191) - (expr70 * expr306))));
  double expr308 = -(expr307);
  double expr309 = (-0.5 * Bx_2);
  double expr310 = (-0.5 * 0.4 * Bx_8);
  double expr311 = (Bx_0 + expr309 + expr301 + (-0.5 * expr4 * Bx_5) + expr303 + expr310);
  double expr312 = ((expr82 * expr215) + -(((expr88 * expr212) - (expr94 * expr311))));
  double expr313 = -(expr312);
  double expr314 = (expr3 * Bx_1);
  double expr315 = (expr3 * 0.4 * Bx_7);
  double expr316 = (Bx_0 + expr314 + expr300 + expr301 + (expr3 * expr4 * Bx_4) + expr302 + expr303 + expr315 +
    expr305);
  double expr317 = ((expr101 * expr226) + -(((expr107 * expr223) - (expr113 * expr316))));
  double expr318 = -(expr317);
  double expr319 = (-0.5 * Bx_6);
  double expr320 = (0.4 * -0.5 * Bx_8);
  double expr321 = (Bx_0 + expr299 + expr300 + expr319 + (expr4 * -0.5 * Bx_7) + expr320);
  double expr322 = ((expr120 * expr237) + -(((expr126 * expr234) - (expr132 * expr321))));
  double expr323 = -(expr322);
  double expr324 = (Bx_0 + expr309 + expr319 + (-0.5 * -0.5 * Bx_8));
  double expr325 = ((expr137 * expr244) + -(((expr139 * expr243) - (expr141 * expr324))));
  double expr326 = -(expr325);
  double expr327 = (Bx_0 + expr314 + expr300 + expr319 + (expr3 * -0.5 * Bx_7) + expr320);
  double expr328 = ((expr144 * expr249) + -(((expr146 * expr248) - (expr148 * expr327))));
  double expr329 = -(expr328);
  double expr330 = (expr3 * Bx_3);
  double expr331 = (0.4 * expr3 * Bx_5);
  double expr332 = (Bx_0 + expr299 + expr300 + expr330 + (expr4 * expr3 * Bx_4) + expr331 + expr303 + expr304 +
    expr305);
  double expr333 = ((expr153 * expr258) + -(((expr159 * expr255) - (expr165 * expr332))));
  double expr334 = -(expr333);
  double expr335 = (Bx_0 + expr309 + expr330 + (-0.5 * expr3 * Bx_5) + expr303 + expr310);
  double expr336 = ((expr170 * expr265) + -(((expr172 * expr264) - (expr174 * expr335))));
  double expr337 = -(expr336);
  double expr338 = (Bx_0 + expr314 + expr300 + expr330 + (expr3 * expr3 * Bx_4) + expr331 + expr303 + expr315 +
    expr305);
  double expr339 = ((expr177 * expr270) + -(((expr179 * expr269) - (expr181 * expr338))));
  double expr340 = -(expr339);
  double expr341 = ((expr38 * expr62) - ((expr54 * expr46) - (expr207 * expr306)));
  double expr342 = ((expr82 * expr91) - ((expr88 * expr85) - (expr218 * expr311)));
  double expr343 = ((expr101 * expr110) - ((expr107 * expr104) - (expr229 * expr316)));
  double expr344 = ((expr120 * expr129) - ((expr126 * expr123) - (expr240 * expr321)));
  double expr345 = ((expr137 * expr140) - ((expr139 * expr138) - (expr245 * expr324)));
  double expr346 = ((expr144 * expr147) - ((expr146 * expr145) - (expr250 * expr327)));
  double expr347 = ((expr153 * expr162) - ((expr159 * expr156) - (expr261 * expr332)));
  double expr348 = ((expr170 * expr173) - ((expr172 * expr171) - (expr266 * expr335)));
  double expr349 = ((expr177 * expr180) - ((expr179 * expr178) - (expr271 * expr338)));
  double expr350 = ((expr38 * expr78) + -(((expr70 * expr46) - (expr207 * expr191))));
  double expr351 = (chi * expr350);
  double expr352 = ((expr82 * expr97) + -(((expr94 * expr85) - (expr218 * expr212))));
  double expr353 = (chi * expr352);
  double expr354 = ((expr101 * expr116) + -(((expr113 * expr104) - (expr229 * expr223))));
  double expr355 = (chi * expr354);
  double expr356 = ((expr120 * expr135) + -(((expr132 * expr123) - (expr240 * expr234))));
  double expr357 = (chi * expr356);
  double expr358 = ((expr137 * expr142) + -(((expr141 * expr138) - (expr245 * expr243))));
  double expr359 = (chi * expr358);
  double expr360 = ((expr144 * expr149) + -(((expr148 * expr145) - (expr250 * expr248))));
  double expr361 = (chi * expr360);
  double expr362 = ((expr153 * expr168) + -(((expr165 * expr156) - (expr261 * expr255))));
  double expr363 = (chi * expr362);
  double expr364 = ((expr170 * expr175) + -(((expr174 * expr171) - (expr266 * expr264))));
  double expr365 = (chi * expr364);
  double expr366 = ((expr177 * expr182) + -(((expr181 * expr178) - (expr271 * expr269))));
  double expr367 = (chi * expr366);
  double expr368 = ((expr38 * expr306) - ((expr70 * expr199) - (expr207 * expr62)));
  double expr369 = (expr2 * (gamma * expr368));
  double expr370 = ((expr82 * expr311) - ((expr94 * expr215) - (expr218 * expr91)));
  double expr371 = (expr2 * (gamma * expr370));
  double expr372 = ((expr101 * expr316) - ((expr113 * expr226) - (expr229 * expr110)));
  double expr373 = (expr2 * (gamma * expr372));
  double expr374 = ((expr120 * expr321) - ((expr132 * expr237) - (expr240 * expr129)));
  double expr375 = (expr2 * (gamma * expr374));
  double expr376 = ((expr137 * expr324) - ((expr141 * expr244) - (expr245 * expr140)));
  double expr377 = (expr2 * (gamma * expr376));
  double expr378 = ((expr144 * expr327) - ((expr148 * expr249) - (expr250 * expr147)));
  double expr379 = (expr2 * (gamma * expr378));
  double expr380 = ((expr153 * expr332) - ((expr165 * expr258) - (expr261 * expr162)));
  double expr381 = (expr2 * (gamma * expr380));
  double expr382 = ((expr170 * expr335) - ((expr174 * expr265) - (expr266 * expr173)));
  double expr383 = (expr2 * (gamma * expr382));
  double expr384 = ((expr177 * expr338) - ((expr181 * expr270) - (expr271 * expr180)));
  double expr385 = (expr2 * (gamma * expr384));
  double expr386 = (3.0 * expr3);
  double expr387 = -(expr386);
  double expr388 = (expr1 * expr1 * expr387 * expr12);
  double expr389 = (expr1 * expr1 * expr386 * expr29);
  double expr390 = (expr1 * expr1 * expr387 * expr281);
  double expr391 = (expr1 * expr1 * expr386 * expr297);
  double expr392 = (expr1 * expr1 * expr4 * expr12);
  double expr393 = (expr1 * expr1 * expr3 * expr29);
  double expr394 = (expr1 * expr1 * expr4 * expr281);
  double expr395 = (expr1 * expr1 * expr3 * expr297);
  double expr396 = (expr1 * expr1 * 0.4 * expr12);
  double expr397 = (expr1 * expr1 * 0.4 * expr19);
  double expr398 = (expr13 * expr13 * -0.5 * expr23);
  double expr399 = (expr1 * expr1 * 0.4 * expr27);
  double expr400 = (expr1 * expr1 * 0.4 * expr29);
  double expr401 = (expr1 * expr1 * 0.4 * expr281);
  double expr402 = (expr1 * expr1 * 0.4 * expr287);
  double expr403 = (expr13 * expr13 * -0.5 * expr291);
  double expr404 = (expr1 * expr1 * 0.4 * expr295);
  double expr405 = (expr1 * expr1 * 0.4 * expr297);
  double expr406 = -(expr79);
  double expr407 = -(expr98);
  double expr408 = -(expr117);
  double expr409 = -(expr136);
  double expr410 = -(expr143);
  double expr411 = -(expr150);
  double expr412 = -(expr169);
  double expr413 = -(expr176);
  double expr414 = -(expr183);
  double expr415 = (expr2 * expr368);
  double expr416 = (expr2 * expr370);
  double expr417 = (expr2 * expr372);
  double expr418 = (expr2 * expr374);
  double expr419 = (expr2 * expr376);
  double expr420 = (expr2 * expr378);
  double expr421 = (expr2 * expr380);
  double expr422 = (expr2 * expr382);
  double expr423 = (expr2 * expr384);
  double expr424 = -(expr350);
  double expr425 = -(expr352);
  double expr426 = -(expr354);
  double expr427 = -(expr356);
  double expr428 = -(expr358);
  double expr429 = -(expr360);
  double expr430 = -(expr362);
  double expr431 = -(expr364);
  double expr432 = -(expr366);
  double expr433 = (chi * expr341);
  double expr434 = (chi * expr342);
  double expr435 = (chi * expr343);
  double expr436 = (chi * expr344);
  double expr437 = (chi * expr345);
  double expr438 = (chi * expr346);
  double expr439 = (chi * expr347);
  double expr440 = (chi * expr348);
  double expr441 = (chi * expr349);
  double expr442 = (expr2 * (gamma * expr208));
  double expr443 = (expr2 * (gamma * expr219));
  double expr444 = (expr2 * (gamma * expr230));
  double expr445 = (expr2 * (gamma * expr241));
  double expr446 = (expr2 * (gamma * expr246));
  double expr447 = (expr2 * (gamma * expr251));
  double expr448 = (expr2 * (gamma * expr262));
  double expr449 = (expr2 * (gamma * expr267));
  double expr450 = (expr2 * (gamma * expr272));

  volume_integral->dg_volume_integral_Dx_0 = 0.0;
  volume_integral->dg_volume_integral_Dx_1 = 0.0;
  volume_integral->dg_volume_integral_Dx_2 = 0.0;
  volume_integral->dg_volume_integral_Dx_3 = ((expr1 * expr1 * expr406) + (expr13 * expr1 * expr407) + (expr1 * expr1 *
    expr408) + (expr1 * expr13 * expr409) + (expr13 * expr13 * expr410) + (expr1 * expr13 * expr411) + (expr1 * expr1 *
    expr412) + (expr13 * expr1 * expr413) + (expr1 * expr1 * expr414));
  volume_integral->dg_volume_integral_Dx_4 = ((expr1 * expr1 * expr4 * expr406) + (expr1 * expr1 * expr3 * expr408) +
    (expr1 * expr13 * expr4 * expr409) + (expr1 * expr13 * expr3 * expr411) + (expr1 * expr1 * expr4 * expr412) + (expr1
    * expr1 * expr3 * expr414));
  volume_integral->dg_volume_integral_Dx_5 = ((expr1 * expr1 * 0.4 * expr406) + (expr13 * expr1 * -0.5 * expr407) +
    (expr1 * expr1 * 0.4 * expr408) + (expr1 * expr13 * 0.4 * expr409) + (expr13 * expr13 * -0.5 * expr410) + (expr1 *
    expr13 * 0.4 * expr411) + (expr1 * expr1 * 0.4 * expr412) + (expr13 * expr1 * -0.5 * expr413) + (expr1 * expr1 * 0.4
    * expr414));
  volume_integral->dg_volume_integral_Dx_6 = ((expr1 * expr1 * expr387 * expr406) + (expr13 * expr1 * expr387 * expr407)
    + (expr1 * expr1 * expr387 * expr408) + (expr1 * expr1 * expr386 * expr412) + (expr13 * expr1 * expr386 * expr413) +
    (expr1 * expr1 * expr386 * expr414));
  volume_integral->dg_volume_integral_Dx_7 = ((expr1 * expr1 * expr4 * expr387 * expr406) + (expr1 * expr1 * expr3 *
    expr387 * expr408) + (expr1 * expr1 * expr4 * expr386 * expr412) + (expr1 * expr1 * expr3 * expr386 * expr414));
  volume_integral->dg_volume_integral_Dx_8 = ((expr1 * expr1 * 0.4 * expr387 * expr406) + (expr13 * expr1 * -0.5 *
    expr387 * expr407) + (expr1 * expr1 * 0.4 * expr387 * expr408) + (expr1 * expr1 * 0.4 * expr386 * expr412) + (expr13
    * expr1 * -0.5 * expr386 * expr413) + (expr1 * expr1 * 0.4 * expr386 * expr414));

  volume_integral->dg_volume_integral_Dy_0 = 0.0;
  volume_integral->dg_volume_integral_Dy_1 = 0.0;
  volume_integral->dg_volume_integral_Dy_2 = 0.0;
  volume_integral->dg_volume_integral_Dy_3 = expr30;
  volume_integral->dg_volume_integral_Dy_4 = (expr392 + (expr1 * expr1 * expr3 * expr19) + (expr1 * expr13 * expr4 *
    expr22) + (expr1 * expr13 * expr3 * expr24) + (expr1 * expr1 * expr4 * expr27) + expr393);
  volume_integral->dg_volume_integral_Dy_5 = (expr396 + (expr13 * expr1 * -0.5 * expr16) + expr397 + (expr1 * expr13 *
    0.4 * expr22) + expr398 + (expr1 * expr13 * 0.4 * expr24) + expr399 + (expr13 * expr1 * -0.5 * expr28) + expr400);
  volume_integral->dg_volume_integral_Dy_6 = (expr388 + (expr13 * expr1 * expr387 * expr16) + (expr1 * expr1 * expr387 *
    expr19) + (expr1 * expr1 * expr386 * expr27) + (expr13 * expr1 * expr386 * expr28) + expr389);
  volume_integral->dg_volume_integral_Dy_7 = ((expr1 * expr1 * expr4 * expr387 * expr12) + (expr1 * expr1 * expr3 *
    expr387 * expr19) + (expr1 * expr1 * expr4 * expr386 * expr27) + (expr1 * expr1 * expr3 * expr386 * expr29));
  volume_integral->dg_volume_integral_Dy_8 = ((expr1 * expr1 * 0.4 * expr387 * expr12) + (expr13 * expr1 * -0.5 *
    expr387 * expr16) + (expr1 * expr1 * 0.4 * expr387 * expr19) + (expr1 * expr1 * 0.4 * expr386 * expr27) + (expr13 *
    expr1 * -0.5 * expr386 * expr28) + (expr1 * expr1 * 0.4 * expr386 * expr29));

  volume_integral->dg_volume_integral_Dz_0 = 0.0;
  volume_integral->dg_volume_integral_Dz_1 = 0.0;
  volume_integral->dg_volume_integral_Dz_2 = 0.0;
  volume_integral->dg_volume_integral_Dz_3 = ((expr1 * expr1 * expr415) + (expr13 * expr1 * expr416) + (expr1 * expr1 *
    expr417) + (expr1 * expr13 * expr418) + (expr13 * expr13 * expr419) + (expr1 * expr13 * expr420) + (expr1 * expr1 *
    expr421) + (expr13 * expr1 * expr422) + (expr1 * expr1 * expr423));
  volume_integral->dg_volume_integral_Dz_4 = ((expr1 * expr1 * expr4 * expr415) + (expr1 * expr1 * expr3 * expr417) +
    (expr1 * expr13 * expr4 * expr418) + (expr1 * expr13 * expr3 * expr420) + (expr1 * expr1 * expr4 * expr421) + (expr1
    * expr1 * expr3 * expr423));
  volume_integral->dg_volume_integral_Dz_5 = ((expr1 * expr1 * 0.4 * expr415) + (expr13 * expr1 * -0.5 * expr416) +
    (expr1 * expr1 * 0.4 * expr417) + (expr1 * expr13 * 0.4 * expr418) + (expr13 * expr13 * -0.5 * expr419) + (expr1 *
    expr13 * 0.4 * expr420) + (expr1 * expr1 * 0.4 * expr421) + (expr13 * expr1 * -0.5 * expr422) + (expr1 * expr1 * 0.4
    * expr423));
  volume_integral->dg_volume_integral_Dz_6 = ((expr1 * expr1 * expr387 * expr415) + (expr13 * expr1 * expr387 * expr416)
    + (expr1 * expr1 * expr387 * expr417) + (expr1 * expr1 * expr386 * expr421) + (expr13 * expr1 * expr386 * expr422) +
    (expr1 * expr1 * expr386 * expr423));
  volume_integral->dg_volume_integral_Dz_7 = ((expr1 * expr1 * expr4 * expr387 * expr415) + (expr1 * expr1 * expr3 *
    expr387 * expr417) + (expr1 * expr1 * expr4 * expr386 * expr421) + (expr1 * expr1 * expr3 * expr386 * expr423));
  volume_integral->dg_volume_integral_Dz_8 = ((expr1 * expr1 * 0.4 * expr387 * expr415) + (expr13 * expr1 * -0.5 *
    expr387 * expr416) + (expr1 * expr1 * 0.4 * expr387 * expr417) + (expr1 * expr1 * 0.4 * expr386 * expr421) + (expr13
    * expr1 * -0.5 * expr386 * expr422) + (expr1 * expr1 * 0.4 * expr386 * expr423));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = ((expr1 * expr1 * expr307) + (expr13 * expr1 * expr312) + (expr1 * expr1 *
    expr317) + (expr1 * expr13 * expr322) + (expr13 * expr13 * expr325) + (expr1 * expr13 * expr328) + (expr1 * expr1 *
    expr333) + (expr13 * expr1 * expr336) + (expr1 * expr1 * expr339));
  volume_integral->dg_volume_integral_Bx_4 = ((expr1 * expr1 * expr4 * expr307) + (expr1 * expr1 * expr3 * expr317) +
    (expr1 * expr13 * expr4 * expr322) + (expr1 * expr13 * expr3 * expr328) + (expr1 * expr1 * expr4 * expr333) + (expr1
    * expr1 * expr3 * expr339));
  volume_integral->dg_volume_integral_Bx_5 = ((expr1 * expr1 * 0.4 * expr307) + (expr13 * expr1 * -0.5 * expr312) +
    (expr1 * expr1 * 0.4 * expr317) + (expr1 * expr13 * 0.4 * expr322) + (expr13 * expr13 * -0.5 * expr325) + (expr1 *
    expr13 * 0.4 * expr328) + (expr1 * expr1 * 0.4 * expr333) + (expr13 * expr1 * -0.5 * expr336) + (expr1 * expr1 * 0.4
    * expr339));
  volume_integral->dg_volume_integral_Bx_6 = ((expr1 * expr1 * expr387 * expr307) + (expr13 * expr1 * expr387 * expr312)
    + (expr1 * expr1 * expr387 * expr317) + (expr1 * expr1 * expr386 * expr333) + (expr13 * expr1 * expr386 * expr336) +
    (expr1 * expr1 * expr386 * expr339));
  volume_integral->dg_volume_integral_Bx_7 = ((expr1 * expr1 * expr4 * expr387 * expr307) + (expr1 * expr1 * expr3 *
    expr387 * expr317) + (expr1 * expr1 * expr4 * expr386 * expr333) + (expr1 * expr1 * expr3 * expr386 * expr339));
  volume_integral->dg_volume_integral_Bx_8 = ((expr1 * expr1 * 0.4 * expr387 * expr307) + (expr13 * expr1 * -0.5 *
    expr387 * expr312) + (expr1 * expr1 * 0.4 * expr387 * expr317) + (expr1 * expr1 * 0.4 * expr386 * expr333) + (expr13
    * expr1 * -0.5 * expr386 * expr336) + (expr1 * expr1 * 0.4 * expr386 * expr339));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = expr298;
  volume_integral->dg_volume_integral_By_4 = (expr394 + (expr1 * expr1 * expr3 * expr287) + (expr1 * expr13 * expr4 *
    expr290) + (expr1 * expr13 * expr3 * expr292) + (expr1 * expr1 * expr4 * expr295) + expr395);
  volume_integral->dg_volume_integral_By_5 = (expr401 + (expr13 * expr1 * -0.5 * expr284) + expr402 + (expr1 * expr13 *
    0.4 * expr290) + expr403 + (expr1 * expr13 * 0.4 * expr292) + expr404 + (expr13 * expr1 * -0.5 * expr296) +
    expr405);
  volume_integral->dg_volume_integral_By_6 = (expr390 + (expr13 * expr1 * expr387 * expr284) + (expr1 * expr1 * expr387
    * expr287) + (expr1 * expr1 * expr386 * expr295) + (expr13 * expr1 * expr386 * expr296) + expr391);
  volume_integral->dg_volume_integral_By_7 = ((expr1 * expr1 * expr4 * expr387 * expr281) + (expr1 * expr1 * expr3 *
    expr387 * expr287) + (expr1 * expr1 * expr4 * expr386 * expr295) + (expr1 * expr1 * expr3 * expr386 * expr297));
  volume_integral->dg_volume_integral_By_8 = ((expr1 * expr1 * 0.4 * expr387 * expr281) + (expr13 * expr1 * -0.5 *
    expr387 * expr284) + (expr1 * expr1 * 0.4 * expr387 * expr287) + (expr1 * expr1 * 0.4 * expr386 * expr295) + (expr13
    * expr1 * -0.5 * expr386 * expr296) + (expr1 * expr1 * 0.4 * expr386 * expr297));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = ((expr1 * expr1 * expr424) + (expr13 * expr1 * expr425) + (expr1 * expr1 *
    expr426) + (expr1 * expr13 * expr427) + (expr13 * expr13 * expr428) + (expr1 * expr13 * expr429) + (expr1 * expr1 *
    expr430) + (expr13 * expr1 * expr431) + (expr1 * expr1 * expr432));
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * expr4 * expr424) + (expr1 * expr1 * expr3 * expr426) +
    (expr1 * expr13 * expr4 * expr427) + (expr1 * expr13 * expr3 * expr429) + (expr1 * expr1 * expr4 * expr430) + (expr1
    * expr1 * expr3 * expr432));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * 0.4 * expr424) + (expr13 * expr1 * -0.5 * expr425) +
    (expr1 * expr1 * 0.4 * expr426) + (expr1 * expr13 * 0.4 * expr427) + (expr13 * expr13 * -0.5 * expr428) + (expr1 *
    expr13 * 0.4 * expr429) + (expr1 * expr1 * 0.4 * expr430) + (expr13 * expr1 * -0.5 * expr431) + (expr1 * expr1 * 0.4
    * expr432));
  volume_integral->dg_volume_integral_Bz_6 = ((expr1 * expr1 * expr387 * expr424) + (expr13 * expr1 * expr387 * expr425)
    + (expr1 * expr1 * expr387 * expr426) + (expr1 * expr1 * expr386 * expr430) + (expr13 * expr1 * expr386 * expr431) +
    (expr1 * expr1 * expr386 * expr432));
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * expr4 * expr387 * expr424) + (expr1 * expr1 * expr3 *
    expr387 * expr426) + (expr1 * expr1 * expr4 * expr386 * expr430) + (expr1 * expr1 * expr3 * expr386 * expr432));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * 0.4 * expr387 * expr424) + (expr13 * expr1 * -0.5 *
    expr387 * expr425) + (expr1 * expr1 * 0.4 * expr387 * expr426) + (expr1 * expr1 * 0.4 * expr386 * expr430) + (expr13
    * expr1 * -0.5 * expr386 * expr431) + (expr1 * expr1 * 0.4 * expr386 * expr432));

  volume_integral->dg_volume_integral_phi_0 = 0.0;
  volume_integral->dg_volume_integral_phi_1 = 0.0;
  volume_integral->dg_volume_integral_phi_2 = 0.0;
  volume_integral->dg_volume_integral_phi_3 = ((expr1 * expr1 * expr433) + (expr13 * expr1 * expr434) + (expr1 * expr1 *
    expr435) + (expr1 * expr13 * expr436) + (expr13 * expr13 * expr437) + (expr1 * expr13 * expr438) + (expr1 * expr1 *
    expr439) + (expr13 * expr1 * expr440) + (expr1 * expr1 * expr441));
  volume_integral->dg_volume_integral_phi_4 = ((expr1 * expr1 * expr4 * expr433) + (expr1 * expr1 * expr3 * expr435) +
    (expr1 * expr13 * expr4 * expr436) + (expr1 * expr13 * expr3 * expr438) + (expr1 * expr1 * expr4 * expr439) + (expr1
    * expr1 * expr3 * expr441));
  volume_integral->dg_volume_integral_phi_5 = ((expr1 * expr1 * 0.4 * expr433) + (expr13 * expr1 * -0.5 * expr434) +
    (expr1 * expr1 * 0.4 * expr435) + (expr1 * expr13 * 0.4 * expr436) + (expr13 * expr13 * -0.5 * expr437) + (expr1 *
    expr13 * 0.4 * expr438) + (expr1 * expr1 * 0.4 * expr439) + (expr13 * expr1 * -0.5 * expr440) + (expr1 * expr1 * 0.4
    * expr441));
  volume_integral->dg_volume_integral_phi_6 = ((expr1 * expr1 * expr387 * expr433) + (expr13 * expr1 * expr387 *
    expr434) + (expr1 * expr1 * expr387 * expr435) + (expr1 * expr1 * expr386 * expr439) + (expr13 * expr1 * expr386 *
    expr440) + (expr1 * expr1 * expr386 * expr441));
  volume_integral->dg_volume_integral_phi_7 = ((expr1 * expr1 * expr4 * expr387 * expr433) + (expr1 * expr1 * expr3 *
    expr387 * expr435) + (expr1 * expr1 * expr4 * expr386 * expr439) + (expr1 * expr1 * expr3 * expr386 * expr441));
  volume_integral->dg_volume_integral_phi_8 = ((expr1 * expr1 * 0.4 * expr387 * expr433) + (expr13 * expr1 * -0.5 *
    expr387 * expr434) + (expr1 * expr1 * 0.4 * expr387 * expr435) + (expr1 * expr1 * 0.4 * expr386 * expr439) + (expr13
    * expr1 * -0.5 * expr386 * expr440) + (expr1 * expr1 * 0.4 * expr386 * expr441));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = 0.0;
  volume_integral->dg_volume_integral_psi_2 = 0.0;
  volume_integral->dg_volume_integral_psi_3 = ((expr1 * expr1 * expr442) + (expr13 * expr1 * expr443) + (expr1 * expr1 *
    expr444) + (expr1 * expr13 * expr445) + (expr13 * expr13 * expr446) + (expr1 * expr13 * expr447) + (expr1 * expr1 *
    expr448) + (expr13 * expr1 * expr449) + (expr1 * expr1 * expr450));
  volume_integral->dg_volume_integral_psi_4 = ((expr1 * expr1 * expr4 * expr442) + (expr1 * expr1 * expr3 * expr444) +
    (expr1 * expr13 * expr4 * expr445) + (expr1 * expr13 * expr3 * expr447) + (expr1 * expr1 * expr4 * expr448) + (expr1
    * expr1 * expr3 * expr450));
  volume_integral->dg_volume_integral_psi_5 = ((expr1 * expr1 * 0.4 * expr442) + (expr13 * expr1 * -0.5 * expr443) +
    (expr1 * expr1 * 0.4 * expr444) + (expr1 * expr13 * 0.4 * expr445) + (expr13 * expr13 * -0.5 * expr446) + (expr1 *
    expr13 * 0.4 * expr447) + (expr1 * expr1 * 0.4 * expr448) + (expr13 * expr1 * -0.5 * expr449) + (expr1 * expr1 * 0.4
    * expr450));
  volume_integral->dg_volume_integral_psi_6 = ((expr1 * expr1 * expr387 * expr442) + (expr13 * expr1 * expr387 *
    expr443) + (expr1 * expr1 * expr387 * expr444) + (expr1 * expr1 * expr386 * expr448) + (expr13 * expr1 * expr386 *
    expr449) + (expr1 * expr1 * expr386 * expr450));
  volume_integral->dg_volume_integral_psi_7 = ((expr1 * expr1 * expr4 * expr387 * expr442) + (expr1 * expr1 * expr3 *
    expr387 * expr444) + (expr1 * expr1 * expr4 * expr386 * expr448) + (expr1 * expr1 * expr3 * expr386 * expr450));
  volume_integral->dg_volume_integral_psi_8 = ((expr1 * expr1 * 0.4 * expr387 * expr442) + (expr13 * expr1 * -0.5 *
    expr387 * expr443) + (expr1 * expr1 * 0.4 * expr387 * expr444) + (expr1 * expr1 * 0.4 * expr386 * expr448) + (expr13
    * expr1 * -0.5 * expr386 * expr449) + (expr1 * expr1 * 0.4 * expr386 * expr450));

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

static inline gr_hyperbolic_maxwell_2d_p2_modal_dg_volume_integrals_2D
create_volume_integrals()
{
  gr_hyperbolic_maxwell_2d_p2_modal_dg_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = gr_hyperbolic_maxwell_2d_p2_modal_dg_x_volume_integral;
  volume_integrals.y_volume_integral = gr_hyperbolic_maxwell_2d_p2_modal_dg_y_volume_integral;

  return volume_integrals;
}

static inline void
gr_hyperbolic_maxwell_2d_p2_modal_dg_evaluate_reference(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
    gr_hyperbolic_maxwell_2d_state *U_eval)
{
  gr_hyperbolic_maxwell_2d_p2_modal_dg_basis x_basis;
  gr_hyperbolic_maxwell_2d_p2_modal_dg_x_basis(xi, &x_basis);
  gr_hyperbolic_maxwell_2d_p2_modal_dg_basis y_basis;
  gr_hyperbolic_maxwell_2d_p2_modal_dg_y_basis(eta, &y_basis);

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

  U_eval->phi = 
    (dg_state->dg_state_phi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_phi_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_phi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_phi_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_phi_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_phi_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->psi = 
    (dg_state->dg_state_psi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_psi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_psi_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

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
gr_hyperbolic_maxwell_2d_p2_modal_dg_evaluate(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_coordinates *C_R, const gr_hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
  gr_hyperbolic_maxwell_2d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);
  double eta = ((2.0 * y) - y_L - y_R) / (y_R - y_L);

  gr_hyperbolic_maxwell_2d_p2_modal_dg_evaluate_reference(xi, eta, dg_state, U_eval);
}

typedef struct {
  double stage_Dx;
  double stage_Dy;
  double stage_Dz;
  double stage_Bx;
  double stage_By;
  double stage_Bz;
  double stage_phi;
  double stage_psi;
  double stage_alpha;
  double stage_beta_x;
  double stage_beta_y;
  double stage_beta_z;
} gr_hyperbolic_maxwell_2d_ssp_rk3_stage;

typedef struct {
  gr_hyperbolic_maxwell_2d_ssp_rk3_stage stage1;
  gr_hyperbolic_maxwell_2d_ssp_rk3_stage stage2;
  gr_hyperbolic_maxwell_2d_ssp_rk3_stage stage3;
} gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const gr_hyperbolic_maxwell_2d_coordinates *C0, const gr_hyperbolic_maxwell_2d_coordinates *C1,
    const gr_hyperbolic_maxwell_2d_coordinates *C2, const gr_hyperbolic_maxwell_2d_state *U0, const gr_hyperbolic_maxwell_2d_state *U1,
    const gr_hyperbolic_maxwell_2d_state *U2, const gr_hyperbolic_maxwell_2d_state *U0_RHS, const gr_hyperbolic_maxwell_2d_state *U1_RHS,
    const gr_hyperbolic_maxwell_2d_state *U2_RHS, const gr_hyperbolic_maxwell_2d_parameters *P, const double dt,
    gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const gr_hyperbolic_maxwell_2d_coordinates *C0, const gr_hyperbolic_maxwell_2d_coordinates *C1,
    const gr_hyperbolic_maxwell_2d_coordinates *C2, const gr_hyperbolic_maxwell_2d_state *U0, const gr_hyperbolic_maxwell_2d_state *U1,
    const gr_hyperbolic_maxwell_2d_state *U2, const gr_hyperbolic_maxwell_2d_state *U0_RHS, const gr_hyperbolic_maxwell_2d_state *U1_RHS,
    const gr_hyperbolic_maxwell_2d_state *U2_RHS, const gr_hyperbolic_maxwell_2d_parameters *P, const double dt,
    gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const gr_hyperbolic_maxwell_2d_coordinates *C0, const gr_hyperbolic_maxwell_2d_coordinates *C1,
    const gr_hyperbolic_maxwell_2d_coordinates *C2, const gr_hyperbolic_maxwell_2d_state *U0, const gr_hyperbolic_maxwell_2d_state *U1,
    const gr_hyperbolic_maxwell_2d_state *U2, const gr_hyperbolic_maxwell_2d_state *U0_RHS, const gr_hyperbolic_maxwell_2d_state *U1_RHS,
    const gr_hyperbolic_maxwell_2d_state *U2_RHS, const gr_hyperbolic_maxwell_2d_parameters *P, const double dt,
    gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family);
} gr_hyperbolic_maxwell_2d_ssp_rk3_stages_2D;

static inline void
gr_hyperbolic_maxwell_2d_ssp_rk3_x_stage_family(const gr_hyperbolic_maxwell_2d_coordinates *C0, const gr_hyperbolic_maxwell_2d_coordinates *C1,
  const gr_hyperbolic_maxwell_2d_coordinates *C2, const gr_hyperbolic_maxwell_2d_state *U0, const gr_hyperbolic_maxwell_2d_state *U1,
  const gr_hyperbolic_maxwell_2d_state *U2, const gr_hyperbolic_maxwell_2d_state *U0_RHS, const gr_hyperbolic_maxwell_2d_state *U1_RHS,
  const gr_hyperbolic_maxwell_2d_state *U2_RHS, const gr_hyperbolic_maxwell_2d_parameters *P, const double dt,
  gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family)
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
  double phi0 = U0->phi;
  double phi1 = U1->phi;
  double phi2 = U2->phi;
  double psi0 = U0->psi;
  double psi1 = U1->psi;
  double psi2 = U2->psi;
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
  double phi0_rhs = U0_RHS->phi;
  double phi1_rhs = U1_RHS->phi;
  double phi2_rhs = U2_RHS->phi;
  double psi0_rhs = U0_RHS->psi;
  double psi1_rhs = U1_RHS->psi;
  double psi2_rhs = U2_RHS->psi;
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
  double chi = P->chi;
  double gamma = P->gamma;

  stage_family->stage1.stage_Dx = (Dx0 + (dt * Dx0_rhs));
  stage_family->stage1.stage_Dy = (Dy0 + (dt * Dy0_rhs));
  stage_family->stage1.stage_Dz = (Dz0 + (dt * Dz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_phi = (phi0 + (dt * phi0_rhs));
  stage_family->stage1.stage_psi = (psi0 + (dt * psi0_rhs));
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
  stage_family->stage2.stage_phi = ((0.75 * phi0) + (0.25 * (phi1 + (dt * phi1_rhs))));
  stage_family->stage2.stage_psi = ((0.75 * psi0) + (0.25 * (psi1 + (dt * psi1_rhs))));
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
  stage_family->stage3.stage_phi = (((1.0 / 3.0) * phi0) + ((2.0 / 3.0) * (phi2 + (dt * phi2_rhs))));
  stage_family->stage3.stage_psi = (((1.0 / 3.0) * psi0) + ((2.0 / 3.0) * (psi2 + (dt * psi2_rhs))));
  stage_family->stage3.stage_alpha = (((1.0 / 3.0) * alpha0) + ((2.0 / 3.0) * (alpha2 + (dt * alpha2_rhs))));
  stage_family->stage3.stage_beta_x = (((1.0 / 3.0) * beta_x0) + ((2.0 / 3.0) * (beta_x2 + (dt * beta_x2_rhs))));
  stage_family->stage3.stage_beta_y = (((1.0 / 3.0) * beta_y0) + ((2.0 / 3.0) * (beta_y2 + (dt * beta_y2_rhs))));
  stage_family->stage3.stage_beta_z = (((1.0 / 3.0) * beta_z0) + ((2.0 / 3.0) * (beta_z2 + (dt * beta_z2_rhs))));
}

static inline void
gr_hyperbolic_maxwell_2d_ssp_rk3_y_stage_family(const gr_hyperbolic_maxwell_2d_coordinates *C0, const gr_hyperbolic_maxwell_2d_coordinates *C1,
  const gr_hyperbolic_maxwell_2d_coordinates *C2, const gr_hyperbolic_maxwell_2d_state *U0, const gr_hyperbolic_maxwell_2d_state *U1,
  const gr_hyperbolic_maxwell_2d_state *U2, const gr_hyperbolic_maxwell_2d_state *U0_RHS, const gr_hyperbolic_maxwell_2d_state *U1_RHS,
  const gr_hyperbolic_maxwell_2d_state *U2_RHS, const gr_hyperbolic_maxwell_2d_parameters *P, const double dt,
  gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family)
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
  double phi0 = U0->phi;
  double phi1 = U1->phi;
  double phi2 = U2->phi;
  double psi0 = U0->psi;
  double psi1 = U1->psi;
  double psi2 = U2->psi;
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
  double phi0_rhs = U0_RHS->phi;
  double phi1_rhs = U1_RHS->phi;
  double phi2_rhs = U2_RHS->phi;
  double psi0_rhs = U0_RHS->psi;
  double psi1_rhs = U1_RHS->psi;
  double psi2_rhs = U2_RHS->psi;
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
  double chi = P->chi;
  double gamma = P->gamma;

  stage_family->stage1.stage_Dx = (Dx0 + (dt * Dx0_rhs));
  stage_family->stage1.stage_Dy = (Dy0 + (dt * Dy0_rhs));
  stage_family->stage1.stage_Dz = (Dz0 + (dt * Dz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_phi = (phi0 + (dt * phi0_rhs));
  stage_family->stage1.stage_psi = (psi0 + (dt * psi0_rhs));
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
  stage_family->stage2.stage_phi = ((0.75 * phi0) + (0.25 * (phi1 + (dt * phi1_rhs))));
  stage_family->stage2.stage_psi = ((0.75 * psi0) + (0.25 * (psi1 + (dt * psi1_rhs))));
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
  stage_family->stage3.stage_phi = (((1.0 / 3.0) * phi0) + ((2.0 / 3.0) * (phi2 + (dt * phi2_rhs))));
  stage_family->stage3.stage_psi = (((1.0 / 3.0) * psi0) + ((2.0 / 3.0) * (psi2 + (dt * psi2_rhs))));
  stage_family->stage3.stage_alpha = (((1.0 / 3.0) * alpha0) + ((2.0 / 3.0) * (alpha2 + (dt * alpha2_rhs))));
  stage_family->stage3.stage_beta_x = (((1.0 / 3.0) * beta_x0) + ((2.0 / 3.0) * (beta_x2 + (dt * beta_x2_rhs))));
  stage_family->stage3.stage_beta_y = (((1.0 / 3.0) * beta_y0) + ((2.0 / 3.0) * (beta_y2 + (dt * beta_y2_rhs))));
  stage_family->stage3.stage_beta_z = (((1.0 / 3.0) * beta_z0) + ((2.0 / 3.0) * (beta_z2 + (dt * beta_z2_rhs))));
}

static inline void
gr_hyperbolic_maxwell_2d_ssp_rk3_source_stage_family(const gr_hyperbolic_maxwell_2d_coordinates *C0, const gr_hyperbolic_maxwell_2d_coordinates *C1,
  const gr_hyperbolic_maxwell_2d_coordinates *C2, const gr_hyperbolic_maxwell_2d_state *U0, const gr_hyperbolic_maxwell_2d_state *U1,
  const gr_hyperbolic_maxwell_2d_state *U2, const gr_hyperbolic_maxwell_2d_state *U0_RHS, const gr_hyperbolic_maxwell_2d_state *U1_RHS,
  const gr_hyperbolic_maxwell_2d_state *U2_RHS, const gr_hyperbolic_maxwell_2d_parameters *P, const double dt,
  gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family)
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
  double phi0 = U0->phi;
  double phi1 = U1->phi;
  double phi2 = U2->phi;
  double psi0 = U0->psi;
  double psi1 = U1->psi;
  double psi2 = U2->psi;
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
  double phi0_rhs = U0_RHS->phi;
  double phi1_rhs = U1_RHS->phi;
  double phi2_rhs = U2_RHS->phi;
  double psi0_rhs = U0_RHS->psi;
  double psi1_rhs = U1_RHS->psi;
  double psi2_rhs = U2_RHS->psi;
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
  double chi = P->chi;
  double gamma = P->gamma;

  stage_family->stage1.stage_Dx = (Dx0 + (dt * Dx0_rhs));
  stage_family->stage1.stage_Dy = (Dy0 + (dt * Dy0_rhs));
  stage_family->stage1.stage_Dz = (Dz0 + (dt * Dz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_phi = (phi0 + (dt * phi0_rhs));
  stage_family->stage1.stage_psi = (psi0 + (dt * psi0_rhs));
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
  stage_family->stage2.stage_phi = ((0.75 * phi0) + (0.25 * (phi1 + (dt * phi1_rhs))));
  stage_family->stage2.stage_psi = ((0.75 * psi0) + (0.25 * (psi1 + (dt * psi1_rhs))));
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
  stage_family->stage3.stage_phi = (((1.0 / 3.0) * phi0) + ((2.0 / 3.0) * (phi2 + (dt * phi2_rhs))));
  stage_family->stage3.stage_psi = (((1.0 / 3.0) * psi0) + ((2.0 / 3.0) * (psi2 + (dt * psi2_rhs))));
  stage_family->stage3.stage_alpha = (((1.0 / 3.0) * alpha0) + ((2.0 / 3.0) * (alpha2 + (dt * alpha2_rhs))));
  stage_family->stage3.stage_beta_x = (((1.0 / 3.0) * beta_x0) + ((2.0 / 3.0) * (beta_x2 + (dt * beta_x2_rhs))));
  stage_family->stage3.stage_beta_y = (((1.0 / 3.0) * beta_y0) + ((2.0 / 3.0) * (beta_y2 + (dt * beta_y2_rhs))));
  stage_family->stage3.stage_beta_z = (((1.0 / 3.0) * beta_z0) + ((2.0 / 3.0) * (beta_z2 + (dt * beta_z2_rhs))));
}

static inline gr_hyperbolic_maxwell_2d_ssp_rk3_stages_2D
create_stages()
{
  gr_hyperbolic_maxwell_2d_ssp_rk3_stages_2D stages;

  stages.x_stage_family = gr_hyperbolic_maxwell_2d_ssp_rk3_x_stage_family;
  stages.y_stage_family = gr_hyperbolic_maxwell_2d_ssp_rk3_y_stage_family;
  stages.source_stage_family = gr_hyperbolic_maxwell_2d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
gr_hyperbolic_maxwell_2d_ssp_rk3_x_stages_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_state *U_RHS, const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family stage_family;
  gr_hyperbolic_maxwell_2d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
  double phi_stage1 = stage_family.stage1.stage_phi;
  double phi_stage2 = stage_family.stage2.stage_phi;
  double phi_stage3 = stage_family.stage3.stage_phi;
  double psi_stage1 = stage_family.stage1.stage_psi;
  double psi_stage2 = stage_family.stage2.stage_psi;
  double psi_stage3 = stage_family.stage3.stage_psi;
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
  double phi = U->phi;
  double psi = U->psi;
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
    (fabs(phi_stage1 - phi) < 1.0e-8) && (fabs(phi_stage2 - phi) < 1.0e-8) && (fabs(phi_stage3 - phi) < 1.0e-8) &&
    (fabs(psi_stage1 - psi) < 1.0e-8) && (fabs(psi_stage2 - psi) < 1.0e-8) && (fabs(psi_stage3 - psi) < 1.0e-8) &&
    (fabs(alpha_stage1 - alpha) < 1.0e-8) && (fabs(alpha_stage2 - alpha) < 1.0e-8) && (fabs(alpha_stage3 - alpha) < 1.0e-8) &&
    (fabs(beta_x_stage1 - beta_x) < 1.0e-8) && (fabs(beta_x_stage2 - beta_x) < 1.0e-8) && (fabs(beta_x_stage3 - beta_x) < 1.0e-8) &&
    (fabs(beta_y_stage1 - beta_y) < 1.0e-8) && (fabs(beta_y_stage2 - beta_y) < 1.0e-8) && (fabs(beta_y_stage3 - beta_y) < 1.0e-8) &&
    (fabs(beta_z_stage1 - beta_z) < 1.0e-8) && (fabs(beta_z_stage2 - beta_z) < 1.0e-8) && (fabs(beta_z_stage3 - beta_z) < 1.0e-8));
}

static inline bool
gr_hyperbolic_maxwell_2d_ssp_rk3_y_stages_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_state *U_RHS, const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family stage_family;
  gr_hyperbolic_maxwell_2d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
  double phi_stage1 = stage_family.stage1.stage_phi;
  double phi_stage2 = stage_family.stage2.stage_phi;
  double phi_stage3 = stage_family.stage3.stage_phi;
  double psi_stage1 = stage_family.stage1.stage_psi;
  double psi_stage2 = stage_family.stage2.stage_psi;
  double psi_stage3 = stage_family.stage3.stage_psi;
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
  double phi = U->phi;
  double psi = U->psi;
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
    (fabs(phi_stage1 - phi) < 1.0e-8) && (fabs(phi_stage2 - phi) < 1.0e-8) && (fabs(phi_stage3 - phi) < 1.0e-8) &&
    (fabs(psi_stage1 - psi) < 1.0e-8) && (fabs(psi_stage2 - psi) < 1.0e-8) && (fabs(psi_stage3 - psi) < 1.0e-8) &&
    (fabs(alpha_stage1 - alpha) < 1.0e-8) && (fabs(alpha_stage2 - alpha) < 1.0e-8) && (fabs(alpha_stage3 - alpha) < 1.0e-8) &&
    (fabs(beta_x_stage1 - beta_x) < 1.0e-8) && (fabs(beta_x_stage2 - beta_x) < 1.0e-8) && (fabs(beta_x_stage3 - beta_x) < 1.0e-8) &&
    (fabs(beta_y_stage1 - beta_y) < 1.0e-8) && (fabs(beta_y_stage2 - beta_y) < 1.0e-8) && (fabs(beta_y_stage3 - beta_y) < 1.0e-8) &&
    (fabs(beta_z_stage1 - beta_z) < 1.0e-8) && (fabs(beta_z_stage2 - beta_z) < 1.0e-8) && (fabs(beta_z_stage3 - beta_z) < 1.0e-8));
}

static inline bool
gr_hyperbolic_maxwell_2d_ssp_rk3_source_stages_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_state *U_RHS, const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_ssp_rk3_stage_family stage_family;
  gr_hyperbolic_maxwell_2d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
  double phi_stage1 = stage_family.stage1.stage_phi;
  double phi_stage2 = stage_family.stage2.stage_phi;
  double phi_stage3 = stage_family.stage3.stage_phi;
  double psi_stage1 = stage_family.stage1.stage_psi;
  double psi_stage2 = stage_family.stage2.stage_psi;
  double psi_stage3 = stage_family.stage3.stage_psi;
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
  double phi = U->phi;
  double psi = U->psi;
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
    (fabs(phi_stage1 - phi) < 1.0e-8) && (fabs(phi_stage2 - phi) < 1.0e-8) && (fabs(phi_stage3 - phi) < 1.0e-8) &&
    (fabs(psi_stage1 - psi) < 1.0e-8) && (fabs(psi_stage2 - psi) < 1.0e-8) && (fabs(psi_stage3 - psi) < 1.0e-8) &&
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
                    