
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
} gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave;

typedef struct {
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave wave1;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave wave2;
} gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family;

typedef struct {
  void (*x_wave_family)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family *wave_family);
  void (*y_wave_family)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family *wave_family);
} gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_waves_2D;

static inline void
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_wave_family(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family *wave_family)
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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_wave_family(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family *wave_family)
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

static inline gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_waves_2D
create_waves()
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_waves_2D waves;

  waves.x_wave_family = gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_wave_family;
  waves.y_wave_family = gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_wave_family;
  
  return waves;
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_waves_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_wave_family(C, C, U, U, P, &wave_family);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_waves_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_wave_family(C, C, U, U, P, &wave_family);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_waves_valid(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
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

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_waves_valid(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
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

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speed_family;

typedef struct {
  void (*x_speed_family)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speed_family *speed_family);
  void (*y_speed_family)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speed_family *speed_family);
} gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speeds_2D;

static inline void
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_speed_family(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speed_family *speed_family)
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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_speed_family(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speed_family *speed_family)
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

static inline gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speeds_2D
create_speeds()
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speeds_2D speeds;

  speeds.x_speed_family = gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_speed_family;
  speeds.y_speed_family = gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_speed_family;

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
} gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation;

typedef struct {
  void (*x_fluctuation)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation *fluctuation);
  void (*y_fluctuation)(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
    const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
    const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation *fluctuation);
} gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuations_2D;

static inline void
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_left_fluctuation(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation *left_fluctuation)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speed_family speed_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_left_fluctuation(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation *left_fluctuation)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speed_family speed_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_right_fluctuation(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation *right_fluctuation)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speed_family speed_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_right_fluctuation(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
  const gr_hyperbolic_maxwell_2d_state *U_L, const gr_hyperbolic_maxwell_2d_state *U_R,
  const gr_hyperbolic_maxwell_2d_parameters *P, gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation *right_fluctuation)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_wave_family wave_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_speed_family speed_family;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuations_2D
create_left_fluctuations()
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_left_fluctuation;
  left_fluctuations.y_fluctuation = gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_left_fluctuation;

  return left_fluctuations;
}

static inline gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuations_2D
create_right_fluctuations()
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_right_fluctuation;
  right_fluctuations.y_fluctuation = gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_left_fluctuations_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation left_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_left_fluctuations_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation left_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_right_fluctuations_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation right_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_right_fluctuations_consistent(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_state *U,
  const gr_hyperbolic_maxwell_2d_parameters *P)
{
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation right_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_fluctuations_valid(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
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

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation left_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation right_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_fluctuations_valid(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C_R,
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

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation left_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_fluctuation right_fluctuation;
  gr_hyperbolic_maxwell_2d_hll_p1_modal_dg_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double dg_state_phi_0;
  double dg_state_phi_1;
  double dg_state_phi_2;
  double dg_state_phi_3;
  double dg_state_psi_0;
  double dg_state_psi_1;
  double dg_state_psi_2;
  double dg_state_psi_3;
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
} gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
} gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis;

typedef struct {
  void (*x_basis)(const double xi, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis *basis);
  void (*y_basis)(const double eta, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis *basis);
} gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis_2D;

static inline void
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_x_basis(const double xi, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
}

static inline void
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_y_basis(const double eta, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
}

static inline gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis_2D
create_basis()
{
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis_2D basis;

  basis.x_basis = gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_x_basis;
  basis.y_basis = gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_y_basis;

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
} gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction *dg_reconstruction);
} gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction_2D;

static inline void
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_x_left_reconstruction(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_parameters *P, const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state,
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction *left_reconstruction)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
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
  left_reconstruction->dg_reconstruction_phi = ((phi_0 - phi_1) + (eta * (phi_2 - phi_3)));
  left_reconstruction->dg_reconstruction_psi = ((psi_0 - psi_1) + (eta * (psi_2 - psi_3)));
  left_reconstruction->dg_reconstruction_alpha = ((alpha_0 - alpha_1) + (eta * (alpha_2 - alpha_3)));
  left_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 - beta_x_1) + (eta * (beta_x_2 - beta_x_3)));
  left_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 - beta_y_1) + (eta * (beta_y_2 - beta_y_3)));
  left_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 - beta_z_1) + (eta * (beta_z_2 - beta_z_3)));
}

static inline void
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_y_left_reconstruction(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_parameters *P, const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state,
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction *left_reconstruction)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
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
  left_reconstruction->dg_reconstruction_phi = ((phi_0 - phi_2) + (xi * (phi_1 - phi_3)));
  left_reconstruction->dg_reconstruction_psi = ((psi_0 - psi_2) + (xi * (psi_1 - psi_3)));
  left_reconstruction->dg_reconstruction_alpha = ((alpha_0 - alpha_2) + (xi * (alpha_1 - alpha_3)));
  left_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 - beta_x_2) + (xi * (beta_x_1 - beta_x_3)));
  left_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 - beta_y_2) + (xi * (beta_y_1 - beta_y_3)));
  left_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 - beta_z_2) + (xi * (beta_z_1 - beta_z_3)));
}

static inline void
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_x_right_reconstruction(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_parameters *P, const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state,
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction *right_reconstruction)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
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
  right_reconstruction->dg_reconstruction_phi = ((phi_0 + phi_1) + (eta * (phi_2 + phi_3)));
  right_reconstruction->dg_reconstruction_psi = ((psi_0 + psi_1) + (eta * (psi_2 + psi_3)));
  right_reconstruction->dg_reconstruction_alpha = ((alpha_0 + alpha_1) + (eta * (alpha_2 + alpha_3)));
  right_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 + beta_x_1) + (eta * (beta_x_2 + beta_x_3)));
  right_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 + beta_y_1) + (eta * (beta_y_2 + beta_y_3)));
  right_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 + beta_z_1) + (eta * (beta_z_2 + beta_z_3)));
}

static inline void
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_y_right_reconstruction(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_parameters *P, const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state,
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction *right_reconstruction)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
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
  right_reconstruction->dg_reconstruction_phi = ((phi_0 + phi_2) + (xi * (phi_1 + phi_3)));
  right_reconstruction->dg_reconstruction_psi = ((psi_0 + psi_2) + (xi * (psi_1 + psi_3)));
  right_reconstruction->dg_reconstruction_alpha = ((alpha_0 + alpha_2) + (xi * (alpha_1 + alpha_3)));
  right_reconstruction->dg_reconstruction_beta_x = ((beta_x_0 + beta_x_2) + (xi * (beta_x_1 + beta_x_3)));
  right_reconstruction->dg_reconstruction_beta_y = ((beta_y_0 + beta_y_2) + (xi * (beta_y_1 + beta_y_3)));
  right_reconstruction->dg_reconstruction_beta_z = ((beta_z_0 + beta_z_2) + (xi * (beta_z_1 + beta_z_3)));
}

static inline gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction_2D
create_left_reconstruction()
{
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_y_left_reconstruction;

  return left_reconstruction;
}

static inline gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction_2D
create_right_reconstruction()
{
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_y_right_reconstruction;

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
  double dg_volume_integral_phi_0;
  double dg_volume_integral_phi_1;
  double dg_volume_integral_phi_2;
  double dg_volume_integral_phi_3;
  double dg_volume_integral_psi_0;
  double dg_volume_integral_psi_1;
  double dg_volume_integral_psi_2;
  double dg_volume_integral_psi_3;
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
} gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_volume_integral;

typedef struct {
  void (*x_volume_integral)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_volume_integral *volume_integral);
  void (*y_volume_integral)(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
    const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_volume_integral *volume_integral);
} gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_volume_integrals_2D;

static inline void
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_x_volume_integral(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_volume_integral *volume_integral)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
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
  double expr1 = (c * c);
  double expr2 = (1.0 / sqrt(3.0));
  double expr3 = (expr2 * phi_1);
  double expr4 = (phi_0 - expr3);
  double expr5 = (expr2 * phi_2);
  double expr6 = (1.0 / 3.0);
  double expr7 = (expr6 * phi_3);
  double expr8 = ((expr4 - expr5) + expr7);
  double expr9 = (((phi_0 - expr5) + expr3) - expr7);
  double expr10 = (expr8 + expr9);
  double expr11 = ((expr4 + expr5) - expr7);
  double expr12 = (((phi_0 + expr3) + expr5) + expr7);
  double expr13 = (expr1 * (chi * ((expr10 + expr11) + expr12)));
  double expr14 = (expr2 * alpha_1);
  double expr15 = (alpha_0 - expr14);
  double expr16 = (expr2 * alpha_2);
  double expr17 = (expr6 * alpha_3);
  double expr18 = ((expr15 - expr16) + expr17);
  double expr19 = (expr2 * Bz_1);
  double expr20 = (Bz_0 - expr19);
  double expr21 = (expr2 * Bz_2);
  double expr22 = (expr6 * Bz_3);
  double expr23 = ((expr20 - expr21) + expr22);
  double expr24 = (expr2 * beta_x_1);
  double expr25 = (beta_x_0 - expr24);
  double expr26 = (expr2 * beta_x_2);
  double expr27 = (expr6 * beta_x_3);
  double expr28 = ((expr25 - expr26) + expr27);
  double expr29 = (expr2 * Dy_1);
  double expr30 = (Dy_0 - expr29);
  double expr31 = (expr2 * Dy_2);
  double expr32 = (expr6 * Dy_3);
  double expr33 = ((expr30 - expr31) + expr32);
  double expr34 = (expr2 * beta_y_1);
  double expr35 = (beta_y_0 - expr34);
  double expr36 = (expr2 * beta_y_2);
  double expr37 = (expr6 * beta_y_3);
  double expr38 = ((expr35 - expr36) + expr37);
  double expr39 = (expr2 * Dx_1);
  double expr40 = (Dx_0 - expr39);
  double expr41 = (expr2 * Dx_2);
  double expr42 = (expr6 * Dx_3);
  double expr43 = ((expr40 - expr41) + expr42);
  double expr44 = ((expr18 * expr23) - ((expr28 * expr33) - (expr38 * expr43)));
  double expr45 = (((alpha_0 - expr16) + expr14) - expr17);
  double expr46 = (((Bz_0 - expr21) + expr19) - expr22);
  double expr47 = (((beta_x_0 - expr26) + expr24) - expr27);
  double expr48 = (((Dy_0 - expr31) + expr29) - expr32);
  double expr49 = (((beta_y_0 - expr36) + expr34) - expr37);
  double expr50 = (((Dx_0 - expr41) + expr39) - expr42);
  double expr51 = ((expr45 * expr46) - ((expr47 * expr48) - (expr49 * expr50)));
  double expr52 = (expr44 + expr51);
  double expr53 = ((expr15 + expr16) - expr17);
  double expr54 = ((expr20 + expr21) - expr22);
  double expr55 = ((expr25 + expr26) - expr27);
  double expr56 = ((expr30 + expr31) - expr32);
  double expr57 = ((expr35 + expr36) - expr37);
  double expr58 = ((expr40 + expr41) - expr42);
  double expr59 = ((expr53 * expr54) - ((expr55 * expr56) - (expr57 * expr58)));
  double expr60 = (((alpha_0 + expr14) + expr16) + expr17);
  double expr61 = (((Bz_0 + expr19) + expr21) + expr22);
  double expr62 = (((beta_x_0 + expr24) + expr26) + expr27);
  double expr63 = (((Dy_0 + expr29) + expr31) + expr32);
  double expr64 = (((beta_y_0 + expr34) + expr36) + expr37);
  double expr65 = (((Dx_0 + expr39) + expr41) + expr42);
  double expr66 = ((expr60 * expr61) - ((expr62 * expr63) - (expr64 * expr65)));
  double expr67 = (expr1 * ((expr52 + expr59) + expr66));
  double expr68 = (expr2 * By_1);
  double expr69 = (By_0 - expr68);
  double expr70 = (expr2 * By_2);
  double expr71 = (expr6 * By_3);
  double expr72 = ((expr69 - expr70) + expr71);
  double expr73 = (expr2 * Dz_1);
  double expr74 = (Dz_0 - expr73);
  double expr75 = (expr2 * Dz_2);
  double expr76 = (expr6 * Dz_3);
  double expr77 = ((expr74 - expr75) + expr76);
  double expr78 = (expr2 * beta_z_1);
  double expr79 = (beta_z_0 - expr78);
  double expr80 = (expr2 * beta_z_2);
  double expr81 = (expr6 * beta_z_3);
  double expr82 = ((expr79 - expr80) + expr81);
  double expr83 = ((expr18 * expr72) + ((expr28 * expr77) - (expr82 * expr43)));
  double expr84 = (((By_0 - expr70) + expr68) - expr71);
  double expr85 = (((Dz_0 - expr75) + expr73) - expr76);
  double expr86 = (((beta_z_0 - expr80) + expr78) - expr81);
  double expr87 = ((expr45 * expr84) + ((expr47 * expr85) - (expr86 * expr50)));
  double expr88 = (expr83 + expr87);
  double expr89 = ((expr69 + expr70) - expr71);
  double expr90 = ((expr74 + expr75) - expr76);
  double expr91 = ((expr79 + expr80) - expr81);
  double expr92 = ((expr53 * expr89) + ((expr55 * expr90) - (expr91 * expr58)));
  double expr93 = (((By_0 + expr68) + expr70) + expr71);
  double expr94 = (((Dz_0 + expr73) + expr75) + expr76);
  double expr95 = (((beta_z_0 + expr78) + expr80) + expr81);
  double expr96 = ((expr60 * expr93) + ((expr62 * expr94) - (expr95 * expr65)));
  double expr97 = ((expr88 + expr92) + expr96);
  double expr98 = (expr2 * psi_1);
  double expr99 = (psi_0 - expr98);
  double expr100 = (expr2 * psi_2);
  double expr101 = (expr6 * psi_3);
  double expr102 = ((expr99 - expr100) + expr101);
  double expr103 = (((psi_0 - expr100) + expr98) - expr101);
  double expr104 = (expr102 + expr103);
  double expr105 = ((expr99 + expr100) - expr101);
  double expr106 = (((psi_0 + expr98) + expr100) + expr101);
  double expr107 = (gamma * ((expr104 + expr105) + expr106));
  double expr108 = (expr2 * Bx_1);
  double expr109 = (Bx_0 - expr108);
  double expr110 = (expr2 * Bx_2);
  double expr111 = (expr6 * Bx_3);
  double expr112 = ((expr109 - expr110) + expr111);
  double expr113 = ((expr18 * expr77) + ((expr28 * expr72) - (expr38 * expr112)));
  double expr114 = (((Bx_0 - expr110) + expr108) - expr111);
  double expr115 = ((expr45 * expr85) + ((expr47 * expr84) - (expr49 * expr114)));
  double expr116 = (expr113 + expr115);
  double expr117 = ((expr109 + expr110) - expr111);
  double expr118 = ((expr53 * expr90) + ((expr55 * expr89) - (expr57 * expr117)));
  double expr119 = (((Bx_0 + expr108) + expr110) + expr111);
  double expr120 = ((expr60 * expr94) + ((expr62 * expr93) - (expr64 * expr119)));
  double expr121 = ((expr116 + expr118) + expr120);
  double expr122 = ((expr18 * expr33) - ((expr28 * expr23) - (expr82 * expr112)));
  double expr123 = ((expr45 * expr48) - ((expr47 * expr46) - (expr86 * expr114)));
  double expr124 = (expr122 + expr123);
  double expr125 = ((expr53 * expr56) - ((expr55 * expr54) - (expr91 * expr117)));
  double expr126 = ((expr60 * expr63) - ((expr62 * expr61) - (expr95 * expr119)));
  double expr127 = ((expr124 + expr125) + expr126);
  double expr128 = ((expr18 * expr43) + ((expr38 * expr23) - (expr82 * expr72)));
  double expr129 = ((expr45 * expr50) + ((expr49 * expr46) - (expr86 * expr84)));
  double expr130 = (expr128 + expr129);
  double expr131 = ((expr53 * expr58) + ((expr57 * expr54) - (expr91 * expr89)));
  double expr132 = ((expr60 * expr65) + ((expr64 * expr61) - (expr95 * expr93)));
  double expr133 = ((expr130 + expr131) + expr132);
  double expr134 = ((expr18 * expr112) - ((expr38 * expr77) - (expr82 * expr33)));
  double expr135 = ((expr45 * expr114) - ((expr49 * expr85) - (expr86 * expr48)));
  double expr136 = (expr134 + expr135);
  double expr137 = ((expr53 * expr117) - ((expr57 * expr90) - (expr91 * expr56)));
  double expr138 = ((expr60 * expr119) - ((expr64 * expr94) - (expr95 * expr63)));
  double expr139 = ((expr136 + expr137) + expr138);

  volume_integral->dg_volume_integral_Dx_0 = 0.0;
  volume_integral->dg_volume_integral_Dx_1 = expr13;
  volume_integral->dg_volume_integral_Dx_2 = 0.0;
  volume_integral->dg_volume_integral_Dx_3 = (expr2 * (expr1 * (chi * ((expr11 + expr12) - expr10))));

  volume_integral->dg_volume_integral_Dy_0 = 0.0;
  volume_integral->dg_volume_integral_Dy_1 = expr67;
  volume_integral->dg_volume_integral_Dy_2 = 0.0;
  volume_integral->dg_volume_integral_Dy_3 = (expr2 * (expr1 * ((expr59 + expr66) - expr52)));

  volume_integral->dg_volume_integral_Dz_0 = 0.0;
  volume_integral->dg_volume_integral_Dz_1 = -((expr1 * expr97));
  volume_integral->dg_volume_integral_Dz_2 = 0.0;
  volume_integral->dg_volume_integral_Dz_3 = -((expr2 * (expr1 * ((expr92 + expr96) - expr88))));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = expr107;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = (expr2 * (gamma * ((expr105 + expr106) - expr104)));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = -(expr121);
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = -((expr2 * ((expr118 + expr120) - expr116)));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = expr127;
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = (expr2 * ((expr125 + expr126) - expr124));

  volume_integral->dg_volume_integral_phi_0 = 0.0;
  volume_integral->dg_volume_integral_phi_1 = (chi * expr133);
  volume_integral->dg_volume_integral_phi_2 = 0.0;
  volume_integral->dg_volume_integral_phi_3 = (expr2 * (chi * ((expr131 + expr132) - expr130)));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = (expr1 * (gamma * expr139));
  volume_integral->dg_volume_integral_psi_2 = 0.0;
  volume_integral->dg_volume_integral_psi_3 = (expr2 * (expr1 * (gamma * ((expr137 + expr138) - expr136))));

  volume_integral->dg_volume_integral_alpha_0 = 0.0;
  volume_integral->dg_volume_integral_alpha_1 = 0.0;
  volume_integral->dg_volume_integral_alpha_2 = 0.0;
  volume_integral->dg_volume_integral_alpha_3 = 0.0;

  volume_integral->dg_volume_integral_beta_x_0 = 0.0;
  volume_integral->dg_volume_integral_beta_x_1 = 0.0;
  volume_integral->dg_volume_integral_beta_x_2 = 0.0;
  volume_integral->dg_volume_integral_beta_x_3 = 0.0;

  volume_integral->dg_volume_integral_beta_y_0 = 0.0;
  volume_integral->dg_volume_integral_beta_y_1 = 0.0;
  volume_integral->dg_volume_integral_beta_y_2 = 0.0;
  volume_integral->dg_volume_integral_beta_y_3 = 0.0;

  volume_integral->dg_volume_integral_beta_z_0 = 0.0;
  volume_integral->dg_volume_integral_beta_z_1 = 0.0;
  volume_integral->dg_volume_integral_beta_z_2 = 0.0;
  volume_integral->dg_volume_integral_beta_z_3 = 0.0;
}

static inline void
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_y_volume_integral(const gr_hyperbolic_maxwell_2d_coordinates *C, const gr_hyperbolic_maxwell_2d_parameters *P,
  const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state, gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_volume_integral *volume_integral)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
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
  double expr1 = (c * c);
  double expr2 = (1.0 / sqrt(3.0));
  double expr3 = (expr2 * phi_1);
  double expr4 = (phi_0 - expr3);
  double expr5 = (expr2 * phi_2);
  double expr6 = (1.0 / 3.0);
  double expr7 = (expr6 * phi_3);
  double expr8 = ((expr4 - expr5) + expr7);
  double expr9 = (((phi_0 - expr5) + expr3) - expr7);
  double expr10 = (expr8 + expr9);
  double expr11 = ((expr4 + expr5) - expr7);
  double expr12 = (((phi_0 + expr3) + expr5) + expr7);
  double expr13 = (expr1 * (chi * ((expr10 + expr11) + expr12)));
  double expr14 = (expr2 * alpha_1);
  double expr15 = (alpha_0 - expr14);
  double expr16 = (expr2 * alpha_2);
  double expr17 = (expr6 * alpha_3);
  double expr18 = ((expr15 - expr16) + expr17);
  double expr19 = (expr2 * Bz_1);
  double expr20 = (Bz_0 - expr19);
  double expr21 = (expr2 * Bz_2);
  double expr22 = (expr6 * Bz_3);
  double expr23 = ((expr20 - expr21) + expr22);
  double expr24 = (expr2 * beta_x_1);
  double expr25 = (beta_x_0 - expr24);
  double expr26 = (expr2 * beta_x_2);
  double expr27 = (expr6 * beta_x_3);
  double expr28 = ((expr25 - expr26) + expr27);
  double expr29 = (expr2 * Dy_1);
  double expr30 = (Dy_0 - expr29);
  double expr31 = (expr2 * Dy_2);
  double expr32 = (expr6 * Dy_3);
  double expr33 = ((expr30 - expr31) + expr32);
  double expr34 = (expr2 * beta_y_1);
  double expr35 = (beta_y_0 - expr34);
  double expr36 = (expr2 * beta_y_2);
  double expr37 = (expr6 * beta_y_3);
  double expr38 = ((expr35 - expr36) + expr37);
  double expr39 = (expr2 * Dx_1);
  double expr40 = (Dx_0 - expr39);
  double expr41 = (expr2 * Dx_2);
  double expr42 = (expr6 * Dx_3);
  double expr43 = ((expr40 - expr41) + expr42);
  double expr44 = ((expr18 * expr23) - ((expr28 * expr33) - (expr38 * expr43)));
  double expr45 = (((alpha_0 - expr16) + expr14) - expr17);
  double expr46 = (((Bz_0 - expr21) + expr19) - expr22);
  double expr47 = (((beta_x_0 - expr26) + expr24) - expr27);
  double expr48 = (((Dy_0 - expr31) + expr29) - expr32);
  double expr49 = (((beta_y_0 - expr36) + expr34) - expr37);
  double expr50 = (((Dx_0 - expr41) + expr39) - expr42);
  double expr51 = ((expr45 * expr46) - ((expr47 * expr48) - (expr49 * expr50)));
  double expr52 = (expr44 + expr51);
  double expr53 = ((expr15 + expr16) - expr17);
  double expr54 = ((expr20 + expr21) - expr22);
  double expr55 = ((expr25 + expr26) - expr27);
  double expr56 = ((expr30 + expr31) - expr32);
  double expr57 = ((expr35 + expr36) - expr37);
  double expr58 = ((expr40 + expr41) - expr42);
  double expr59 = ((expr53 * expr54) - ((expr55 * expr56) - (expr57 * expr58)));
  double expr60 = (((alpha_0 + expr14) + expr16) + expr17);
  double expr61 = (((Bz_0 + expr19) + expr21) + expr22);
  double expr62 = (((beta_x_0 + expr24) + expr26) + expr27);
  double expr63 = (((Dy_0 + expr29) + expr31) + expr32);
  double expr64 = (((beta_y_0 + expr34) + expr36) + expr37);
  double expr65 = (((Dx_0 + expr39) + expr41) + expr42);
  double expr66 = ((expr60 * expr61) - ((expr62 * expr63) - (expr64 * expr65)));
  double expr67 = (expr1 * ((expr52 + expr59) + expr66));
  double expr68 = (expr2 * By_1);
  double expr69 = (By_0 - expr68);
  double expr70 = (expr2 * By_2);
  double expr71 = (expr6 * By_3);
  double expr72 = ((expr69 - expr70) + expr71);
  double expr73 = (expr2 * Dz_1);
  double expr74 = (Dz_0 - expr73);
  double expr75 = (expr2 * Dz_2);
  double expr76 = (expr6 * Dz_3);
  double expr77 = ((expr74 - expr75) + expr76);
  double expr78 = (expr2 * beta_z_1);
  double expr79 = (beta_z_0 - expr78);
  double expr80 = (expr2 * beta_z_2);
  double expr81 = (expr6 * beta_z_3);
  double expr82 = ((expr79 - expr80) + expr81);
  double expr83 = ((expr18 * expr72) + ((expr28 * expr77) - (expr82 * expr43)));
  double expr84 = (((By_0 - expr70) + expr68) - expr71);
  double expr85 = (((Dz_0 - expr75) + expr73) - expr76);
  double expr86 = (((beta_z_0 - expr80) + expr78) - expr81);
  double expr87 = ((expr45 * expr84) + ((expr47 * expr85) - (expr86 * expr50)));
  double expr88 = (expr83 + expr87);
  double expr89 = ((expr69 + expr70) - expr71);
  double expr90 = ((expr74 + expr75) - expr76);
  double expr91 = ((expr79 + expr80) - expr81);
  double expr92 = ((expr53 * expr89) + ((expr55 * expr90) - (expr91 * expr58)));
  double expr93 = (((By_0 + expr68) + expr70) + expr71);
  double expr94 = (((Dz_0 + expr73) + expr75) + expr76);
  double expr95 = (((beta_z_0 + expr78) + expr80) + expr81);
  double expr96 = ((expr60 * expr93) + ((expr62 * expr94) - (expr95 * expr65)));
  double expr97 = ((expr88 + expr92) + expr96);
  double expr98 = (expr2 * psi_1);
  double expr99 = (psi_0 - expr98);
  double expr100 = (expr2 * psi_2);
  double expr101 = (expr6 * psi_3);
  double expr102 = ((expr99 - expr100) + expr101);
  double expr103 = (((psi_0 - expr100) + expr98) - expr101);
  double expr104 = (expr102 + expr103);
  double expr105 = ((expr99 + expr100) - expr101);
  double expr106 = (((psi_0 + expr98) + expr100) + expr101);
  double expr107 = (gamma * ((expr104 + expr105) + expr106));
  double expr108 = (expr2 * Bx_1);
  double expr109 = (Bx_0 - expr108);
  double expr110 = (expr2 * Bx_2);
  double expr111 = (expr6 * Bx_3);
  double expr112 = ((expr109 - expr110) + expr111);
  double expr113 = ((expr18 * expr77) + ((expr28 * expr72) - (expr38 * expr112)));
  double expr114 = (((Bx_0 - expr110) + expr108) - expr111);
  double expr115 = ((expr45 * expr85) + ((expr47 * expr84) - (expr49 * expr114)));
  double expr116 = (expr113 + expr115);
  double expr117 = ((expr109 + expr110) - expr111);
  double expr118 = ((expr53 * expr90) + ((expr55 * expr89) - (expr57 * expr117)));
  double expr119 = (((Bx_0 + expr108) + expr110) + expr111);
  double expr120 = ((expr60 * expr94) + ((expr62 * expr93) - (expr64 * expr119)));
  double expr121 = ((expr116 + expr118) + expr120);
  double expr122 = ((expr18 * expr33) - ((expr28 * expr23) - (expr82 * expr112)));
  double expr123 = ((expr45 * expr48) - ((expr47 * expr46) - (expr86 * expr114)));
  double expr124 = (expr122 + expr123);
  double expr125 = ((expr53 * expr56) - ((expr55 * expr54) - (expr91 * expr117)));
  double expr126 = ((expr60 * expr63) - ((expr62 * expr61) - (expr95 * expr119)));
  double expr127 = ((expr124 + expr125) + expr126);
  double expr128 = ((expr18 * expr43) + ((expr38 * expr23) - (expr82 * expr72)));
  double expr129 = ((expr45 * expr50) + ((expr49 * expr46) - (expr86 * expr84)));
  double expr130 = (expr128 + expr129);
  double expr131 = ((expr53 * expr58) + ((expr57 * expr54) - (expr91 * expr89)));
  double expr132 = ((expr60 * expr65) + ((expr64 * expr61) - (expr95 * expr93)));
  double expr133 = ((expr130 + expr131) + expr132);
  double expr134 = ((expr18 * expr112) - ((expr38 * expr77) - (expr82 * expr33)));
  double expr135 = ((expr45 * expr114) - ((expr49 * expr85) - (expr86 * expr48)));
  double expr136 = (expr134 + expr135);
  double expr137 = ((expr53 * expr117) - ((expr57 * expr90) - (expr91 * expr56)));
  double expr138 = ((expr60 * expr119) - ((expr64 * expr94) - (expr95 * expr63)));
  double expr139 = ((expr136 + expr137) + expr138);

  volume_integral->dg_volume_integral_Dx_0 = 0.0;
  volume_integral->dg_volume_integral_Dx_1 = 0.0;
  volume_integral->dg_volume_integral_Dx_2 = -(expr67);
  volume_integral->dg_volume_integral_Dx_3 = -((expr2 * (expr1 * ((expr51 + expr66) - (expr44 + expr59)))));

  volume_integral->dg_volume_integral_Dy_0 = 0.0;
  volume_integral->dg_volume_integral_Dy_1 = 0.0;
  volume_integral->dg_volume_integral_Dy_2 = expr13;
  volume_integral->dg_volume_integral_Dy_3 = (expr2 * (expr1 * (chi * ((expr9 + expr12) - (expr8 + expr11)))));

  volume_integral->dg_volume_integral_Dz_0 = 0.0;
  volume_integral->dg_volume_integral_Dz_1 = 0.0;
  volume_integral->dg_volume_integral_Dz_2 = (expr1 * expr139);
  volume_integral->dg_volume_integral_Dz_3 = (expr2 * (expr1 * ((expr135 + expr138) - (expr134 + expr137))));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = expr121;
  volume_integral->dg_volume_integral_Bx_3 = (expr2 * ((expr115 + expr120) - (expr113 + expr118)));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = expr107;
  volume_integral->dg_volume_integral_By_3 = (expr2 * (gamma * ((expr103 + expr106) - (expr102 + expr105))));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = -(expr133);
  volume_integral->dg_volume_integral_Bz_3 = -((expr2 * ((expr129 + expr132) - (expr128 + expr131))));

  volume_integral->dg_volume_integral_phi_0 = 0.0;
  volume_integral->dg_volume_integral_phi_1 = 0.0;
  volume_integral->dg_volume_integral_phi_2 = (chi * expr127);
  volume_integral->dg_volume_integral_phi_3 = (expr2 * (chi * ((expr123 + expr126) - (expr122 + expr125))));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = 0.0;
  volume_integral->dg_volume_integral_psi_2 = (expr1 * (gamma * expr97));
  volume_integral->dg_volume_integral_psi_3 = (expr2 * (expr1 * (gamma * ((expr87 + expr96) - (expr83 + expr92)))));

  volume_integral->dg_volume_integral_alpha_0 = 0.0;
  volume_integral->dg_volume_integral_alpha_1 = 0.0;
  volume_integral->dg_volume_integral_alpha_2 = 0.0;
  volume_integral->dg_volume_integral_alpha_3 = 0.0;

  volume_integral->dg_volume_integral_beta_x_0 = 0.0;
  volume_integral->dg_volume_integral_beta_x_1 = 0.0;
  volume_integral->dg_volume_integral_beta_x_2 = 0.0;
  volume_integral->dg_volume_integral_beta_x_3 = 0.0;

  volume_integral->dg_volume_integral_beta_y_0 = 0.0;
  volume_integral->dg_volume_integral_beta_y_1 = 0.0;
  volume_integral->dg_volume_integral_beta_y_2 = 0.0;
  volume_integral->dg_volume_integral_beta_y_3 = 0.0;

  volume_integral->dg_volume_integral_beta_z_0 = 0.0;
  volume_integral->dg_volume_integral_beta_z_1 = 0.0;
  volume_integral->dg_volume_integral_beta_z_2 = 0.0;
  volume_integral->dg_volume_integral_beta_z_3 = 0.0;
}

static inline gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_volume_integrals_2D
create_volume_integrals()
{
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_x_volume_integral;
  volume_integrals.y_volume_integral = gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_y_volume_integral;

  return volume_integrals;
}

static inline void
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_evaluate_reference(const double xi, const double eta, const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state,
    gr_hyperbolic_maxwell_2d_state *U_eval)
{
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis x_basis;
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_x_basis(xi, &x_basis);
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_basis y_basis;
  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_y_basis(eta, &y_basis);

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

  U_eval->phi = 
    (dg_state->dg_state_phi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_phi_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->psi = 
    (dg_state->dg_state_psi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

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
gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_evaluate(const gr_hyperbolic_maxwell_2d_coordinates *C_L, const gr_hyperbolic_maxwell_2d_coordinates *C,
  const gr_hyperbolic_maxwell_2d_coordinates *C_R, const gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_state *dg_state,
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

  gr_hyperbolic_maxwell_2d_p1_modal_dg_gr_hyperbolic_maxwell_2d_evaluate_reference(xi, eta, dg_state, U_eval);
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
                    