#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
  double z;
} gr_maxwell_3d_coordinates;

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
} gr_maxwell_3d_state;

static inline bool
gr_maxwell_3d_state_valid(const gr_maxwell_3d_state *U)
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
} gr_maxwell_3d_parameters;

static inline bool
gr_maxwell_3d_parameters_valid(const gr_maxwell_3d_parameters *P)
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
} gr_maxwell_3d_flux;

typedef struct {
  void (*x_flux)(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
    const gr_maxwell_3d_state *U, gr_maxwell_3d_flux *flux);
  void (*y_flux)(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
    const gr_maxwell_3d_state *U, gr_maxwell_3d_flux *flux);
  void (*z_flux)(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
    const gr_maxwell_3d_state *U, gr_maxwell_3d_flux *flux);
} gr_maxwell_3d_fluxes_3D;

static inline void
gr_maxwell_3d_x_flux(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
  const gr_maxwell_3d_state *U, gr_maxwell_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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

  flux->flux_Dx = 0.0;
  flux->flux_Dy = ((c * c) * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx))));
  flux->flux_Dz = -(((c * c) * ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx)))));
  flux->flux_Bx = 0.0;
  flux->flux_By = -(((alpha * Dz) + ((beta_x * By) - (beta_y * Bx))));
  flux->flux_Bz = ((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx)));
  flux->flux_alpha = 0.0;
  flux->flux_beta_x = 0.0;
  flux->flux_beta_y = 0.0;
  flux->flux_beta_z = 0.0;
}

static inline void
gr_maxwell_3d_y_flux(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
  const gr_maxwell_3d_state *U, gr_maxwell_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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

  flux->flux_Dx = -(((c * c) * ((alpha * Bz) - ((beta_x * Dy) - (beta_y * Dx)))));
  flux->flux_Dy = 0.0;
  flux->flux_Dz = ((c * c) * ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy))));
  flux->flux_Bx = ((alpha * Dz) + ((beta_x * By) - (beta_y * Bx)));
  flux->flux_By = 0.0;
  flux->flux_Bz = -(((alpha * Dx) + ((beta_y * Bz) - (beta_z * By))));
  flux->flux_alpha = 0.0;
  flux->flux_beta_x = 0.0;
  flux->flux_beta_y = 0.0;
  flux->flux_beta_z = 0.0;
}

static inline void
gr_maxwell_3d_z_flux(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
  const gr_maxwell_3d_state *U, gr_maxwell_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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

  flux->flux_Dx = ((c * c) * ((alpha * By) + ((beta_x * Dz) - (beta_z * Dx))));
  flux->flux_Dy = -(((c * c) * ((alpha * Bx) - ((beta_y * Dz) - (beta_z * Dy)))));
  flux->flux_Dz = 0.0;
  flux->flux_Bx = -(((alpha * Dy) - ((beta_x * Bz) - (beta_z * Bx))));
  flux->flux_By = ((alpha * Dx) + ((beta_y * Bz) - (beta_z * By)));
  flux->flux_Bz = 0.0;
  flux->flux_alpha = 0.0;
  flux->flux_beta_x = 0.0;
  flux->flux_beta_y = 0.0;
  flux->flux_beta_z = 0.0;
}

static inline gr_maxwell_3d_fluxes_3D
create_fluxes()
{
  gr_maxwell_3d_fluxes_3D fluxes;

  fluxes.x_flux = gr_maxwell_3d_x_flux;
  fluxes.y_flux = gr_maxwell_3d_y_flux;
  fluxes.z_flux = gr_maxwell_3d_z_flux;
  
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
} gr_maxwell_3d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
    const gr_maxwell_3d_state *U, gr_maxwell_3d_wavespeed *wavespeed);
  void (*y_wavespeed)(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
    const gr_maxwell_3d_state *U, gr_maxwell_3d_wavespeed *wavespeed);
  void (*z_wavespeed)(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
    const gr_maxwell_3d_state *U, gr_maxwell_3d_wavespeed *wavespeed);
} gr_maxwell_3d_wavespeed_estimate_3D;

static inline void
gr_maxwell_3d_x_wavespeed(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
  const gr_maxwell_3d_state *U, gr_maxwell_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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

  wavespeed->mu1 = (-((alpha * c)) - beta_x);
  wavespeed->mu2 = (-((alpha * c)) - beta_x);
  wavespeed->mu3 = ((alpha * c) - beta_x);
  wavespeed->mu4 = ((alpha * c) - beta_x);
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
  wavespeed->mu7 = 0.0;
  wavespeed->mu8 = 0.0;
  wavespeed->mu9 = 0.0;
  wavespeed->mu10 = 0.0;
}

static inline void
gr_maxwell_3d_y_wavespeed(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
  const gr_maxwell_3d_state *U, gr_maxwell_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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

  wavespeed->mu1 = (-((alpha * c)) - beta_y);
  wavespeed->mu2 = (-((alpha * c)) - beta_y);
  wavespeed->mu3 = ((alpha * c) - beta_y);
  wavespeed->mu4 = ((alpha * c) - beta_y);
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
  wavespeed->mu7 = 0.0;
  wavespeed->mu8 = 0.0;
  wavespeed->mu9 = 0.0;
  wavespeed->mu10 = 0.0;
}

static inline void
gr_maxwell_3d_z_wavespeed(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
  const gr_maxwell_3d_state *U, gr_maxwell_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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

  wavespeed->mu1 = (-((alpha * c)) - beta_z);
  wavespeed->mu2 = (-((alpha * c)) - beta_z);
  wavespeed->mu3 = ((alpha * c) - beta_z);
  wavespeed->mu4 = ((alpha * c) - beta_z);
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
  wavespeed->mu7 = 0.0;
  wavespeed->mu8 = 0.0;
  wavespeed->mu9 = 0.0;
  wavespeed->mu10 = 0.0;
}

static inline gr_maxwell_3d_wavespeed_estimate_3D
create_wavespeeds()
{
  gr_maxwell_3d_wavespeed_estimate_3D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = gr_maxwell_3d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = gr_maxwell_3d_y_wavespeed;
  wavespeed_estimate.z_wavespeed = gr_maxwell_3d_z_wavespeed;
  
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
  double Dx_z;
  double Dy_z;
  double Dz_z;
  double Bx_z;
  double By_z;
  double Bz_z;
  double alpha_z;
  double beta_x_z;
  double beta_y_z;
  double beta_z_z;
} gr_maxwell_3d_gradient;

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
} gr_maxwell_3d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
    const gr_maxwell_3d_state *U, gr_maxwell_3d_gradient *DU, gr_maxwell_3d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
    const gr_maxwell_3d_state *U, gr_maxwell_3d_gradient *DU, gr_maxwell_3d_diffusive_flux *flux);
  void (*z_diffusive_flux)(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
    const gr_maxwell_3d_state *U, gr_maxwell_3d_gradient *DU, gr_maxwell_3d_diffusive_flux *flux);
} gr_maxwell_3d_diffusive_fluxes_3D;

static inline void
gr_maxwell_3d_x_diffusive_flux(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
  const gr_maxwell_3d_state *U, gr_maxwell_3d_gradient *DU, gr_maxwell_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double Dx_z = DU->Dx_z;
  double Dy_z = DU->Dy_z;
  double Dz_z = DU->Dz_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;
  double alpha_z = DU->alpha_z;
  double beta_x_z = DU->beta_x_z;
  double beta_y_z = DU->beta_y_z;
  double beta_z_z = DU->beta_z_z;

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
gr_maxwell_3d_y_diffusive_flux(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
  const gr_maxwell_3d_state *U, gr_maxwell_3d_gradient *DU, gr_maxwell_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double Dx_z = DU->Dx_z;
  double Dy_z = DU->Dy_z;
  double Dz_z = DU->Dz_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;
  double alpha_z = DU->alpha_z;
  double beta_x_z = DU->beta_x_z;
  double beta_y_z = DU->beta_y_z;
  double beta_z_z = DU->beta_z_z;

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
gr_maxwell_3d_z_diffusive_flux(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_parameters *P,
  const gr_maxwell_3d_state *U, gr_maxwell_3d_gradient *DU, gr_maxwell_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double Dx_z = DU->Dx_z;
  double Dy_z = DU->Dy_z;
  double Dz_z = DU->Dz_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;
  double alpha_z = DU->alpha_z;
  double beta_x_z = DU->beta_x_z;
  double beta_y_z = DU->beta_y_z;
  double beta_z_z = DU->beta_z_z;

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

static inline gr_maxwell_3d_diffusive_fluxes_3D
create_diffusive_fluxes()
{
  gr_maxwell_3d_diffusive_fluxes_3D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = gr_maxwell_3d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = gr_maxwell_3d_y_diffusive_flux;
  diffusive_fluxes.z_diffusive_flux = gr_maxwell_3d_z_diffusive_flux;
  
  return diffusive_fluxes;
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
} gr_maxwell_3d_lax_friedrichs_wave;

typedef struct {
  gr_maxwell_3d_lax_friedrichs_wave wave1;
  gr_maxwell_3d_lax_friedrichs_wave wave2;
} gr_maxwell_3d_lax_friedrichs_wave_family;

typedef struct {
  void (*x_wave_family)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_wave_family *wave_family);
  void (*y_wave_family)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_wave_family *wave_family);
  void (*z_wave_family)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_wave_family *wave_family);
} gr_maxwell_3d_lax_friedrichs_waves_3D;

static inline void
gr_maxwell_3d_lax_friedrichs_x_wave_family(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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

  wave_family->wave1.wave_Dx = (0.5 * ((Dx_R - Dx_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)),
    fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave1.wave_Dy = (0.5 * ((Dy_R - Dy_L) - ((((c * c) * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R *
    Dx_R)))) - ((c * c) * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))))) / fmax(fmax(fabs((-((alpha_L *
    c)) - beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));
  wave_family->wave1.wave_Dz = (0.5 * ((Dz_R - Dz_L) - ((-(((c * c) * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R
    * Dx_R))))) - -(((c * c) * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))))) /
    fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) -
    beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave1.wave_Bx = (0.5 * ((Bx_R - Bx_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)),
    fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave1.wave_By = (0.5 * ((By_R - By_L) - ((-(((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))))
    - -(((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)),
    fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave1.wave_Bz = (0.5 * ((Bz_R - Bz_L) - ((((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) -
    ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)),
    fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave1.wave_alpha = (0.5 * ((alpha_R - alpha_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));
  wave_family->wave1.wave_beta_x = (0.5 * ((beta_x_R - beta_x_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));
  wave_family->wave1.wave_beta_y = (0.5 * ((beta_y_R - beta_y_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));
  wave_family->wave1.wave_beta_z = (0.5 * ((beta_z_R - beta_z_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));

  wave_family->wave2.wave_Dx = (0.5 * ((Dx_R - Dx_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)),
    fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave2.wave_Dy = (0.5 * ((Dy_R - Dy_L) + ((((c * c) * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R *
    Dx_R)))) - ((c * c) * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L))))) / fmax(fmax(fabs((-((alpha_L *
    c)) - beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));
  wave_family->wave2.wave_Dz = (0.5 * ((Dz_R - Dz_L) + ((-(((c * c) * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R
    * Dx_R))))) - -(((c * c) * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L)))))) /
    fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) -
    beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave2.wave_Bx = (0.5 * ((Bx_R - Bx_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)),
    fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave2.wave_By = (0.5 * ((By_R - By_L) + ((-(((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))))
    - -(((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L))))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)),
    fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave2.wave_Bz = (0.5 * ((Bz_R - Bz_L) + ((((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))) -
    ((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L)))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)),
    fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))))));
  wave_family->wave2.wave_alpha = (0.5 * ((alpha_R - alpha_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));
  wave_family->wave2.wave_beta_x = (0.5 * ((beta_x_R - beta_x_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));
  wave_family->wave2.wave_beta_y = (0.5 * ((beta_y_R - beta_y_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));
  wave_family->wave2.wave_beta_z = (0.5 * ((beta_z_R - beta_z_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_x_L)), fabs(((alpha_L * c) - beta_x_L))), fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) -
    beta_x_R)))))));
}

static inline void
gr_maxwell_3d_lax_friedrichs_y_wave_family(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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

  wave_family->wave1.wave_Dx = (0.5 * ((Dx_R - Dx_L) - ((-(((c * c) * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R
    * Dx_R))))) - -(((c * c) * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))))) /
    fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) -
    beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave1.wave_Dy = (0.5 * ((Dy_R - Dy_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)),
    fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave1.wave_Dz = (0.5 * ((Dz_R - Dz_L) - ((((c * c) * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R *
    Dy_R)))) - ((c * c) * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L))))) / fmax(fmax(fabs((-((alpha_L *
    c)) - beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));
  wave_family->wave1.wave_Bx = (0.5 * ((Bx_R - Bx_L) - ((((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))) -
    ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)),
    fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave1.wave_By = (0.5 * ((By_R - By_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)),
    fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave1.wave_Bz = (0.5 * ((Bz_R - Bz_L) - ((-(((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R))))
    - -(((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)),
    fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave1.wave_alpha = (0.5 * ((alpha_R - alpha_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));
  wave_family->wave1.wave_beta_x = (0.5 * ((beta_x_R - beta_x_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));
  wave_family->wave1.wave_beta_y = (0.5 * ((beta_y_R - beta_y_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));
  wave_family->wave1.wave_beta_z = (0.5 * ((beta_z_R - beta_z_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));

  wave_family->wave2.wave_Dx = (0.5 * ((Dx_R - Dx_L) + ((-(((c * c) * ((alpha_R * Bz_R) - ((beta_x_R * Dy_R) - (beta_y_R
    * Dx_R))))) - -(((c * c) * ((alpha_L * Bz_L) - ((beta_x_L * Dy_L) - (beta_y_L * Dx_L)))))) /
    fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) -
    beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave2.wave_Dy = (0.5 * ((Dy_R - Dy_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)),
    fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave2.wave_Dz = (0.5 * ((Dz_R - Dz_L) + ((((c * c) * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R *
    Dy_R)))) - ((c * c) * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L))))) / fmax(fmax(fabs((-((alpha_L *
    c)) - beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));
  wave_family->wave2.wave_Bx = (0.5 * ((Bx_R - Bx_L) + ((((alpha_R * Dz_R) + ((beta_x_R * By_R) - (beta_y_R * Bx_R))) -
    ((alpha_L * Dz_L) + ((beta_x_L * By_L) - (beta_y_L * Bx_L)))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)),
    fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave2.wave_By = (0.5 * ((By_R - By_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)),
    fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave2.wave_Bz = (0.5 * ((Bz_R - Bz_L) + ((-(((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R))))
    - -(((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L))))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)),
    fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))))));
  wave_family->wave2.wave_alpha = (0.5 * ((alpha_R - alpha_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));
  wave_family->wave2.wave_beta_x = (0.5 * ((beta_x_R - beta_x_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));
  wave_family->wave2.wave_beta_y = (0.5 * ((beta_y_R - beta_y_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));
  wave_family->wave2.wave_beta_z = (0.5 * ((beta_z_R - beta_z_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_y_L)), fabs(((alpha_L * c) - beta_y_L))), fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) -
    beta_y_R)))))));
}

static inline void
gr_maxwell_3d_lax_friedrichs_z_wave_family(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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

  wave_family->wave1.wave_Dx = (0.5 * ((Dx_R - Dx_L) - ((((c * c) * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R *
    Dx_R)))) - ((c * c) * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))))) / fmax(fmax(fabs((-((alpha_L *
    c)) - beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));
  wave_family->wave1.wave_Dy = (0.5 * ((Dy_R - Dy_L) - ((-(((c * c) * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R
    * Dy_R))))) - -(((c * c) * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))))) /
    fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) -
    beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave1.wave_Dz = (0.5 * ((Dz_R - Dz_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)),
    fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave1.wave_Bx = (0.5 * ((Bx_R - Bx_L) - ((-(((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))))
    - -(((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)),
    fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave1.wave_By = (0.5 * ((By_R - By_L) - ((((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R))) -
    ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)),
    fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave1.wave_Bz = (0.5 * ((Bz_R - Bz_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)),
    fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave1.wave_alpha = (0.5 * ((alpha_R - alpha_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));
  wave_family->wave1.wave_beta_x = (0.5 * ((beta_x_R - beta_x_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));
  wave_family->wave1.wave_beta_y = (0.5 * ((beta_y_R - beta_y_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));
  wave_family->wave1.wave_beta_z = (0.5 * ((beta_z_R - beta_z_L) - ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));

  wave_family->wave2.wave_Dx = (0.5 * ((Dx_R - Dx_L) + ((((c * c) * ((alpha_R * By_R) + ((beta_x_R * Dz_R) - (beta_z_R *
    Dx_R)))) - ((c * c) * ((alpha_L * By_L) + ((beta_x_L * Dz_L) - (beta_z_L * Dx_L))))) / fmax(fmax(fabs((-((alpha_L *
    c)) - beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));
  wave_family->wave2.wave_Dy = (0.5 * ((Dy_R - Dy_L) + ((-(((c * c) * ((alpha_R * Bx_R) - ((beta_y_R * Dz_R) - (beta_z_R
    * Dy_R))))) - -(((c * c) * ((alpha_L * Bx_L) - ((beta_y_L * Dz_L) - (beta_z_L * Dy_L)))))) /
    fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) -
    beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave2.wave_Dz = (0.5 * ((Dz_R - Dz_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)),
    fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave2.wave_Bx = (0.5 * ((Bx_R - Bx_L) + ((-(((alpha_R * Dy_R) - ((beta_x_R * Bz_R) - (beta_z_R * Bx_R))))
    - -(((alpha_L * Dy_L) - ((beta_x_L * Bz_L) - (beta_z_L * Bx_L))))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)),
    fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave2.wave_By = (0.5 * ((By_R - By_L) + ((((alpha_R * Dx_R) + ((beta_y_R * Bz_R) - (beta_z_R * By_R))) -
    ((alpha_L * Dx_L) + ((beta_y_L * Bz_L) - (beta_z_L * By_L)))) / fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)),
    fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave2.wave_Bz = (0.5 * ((Bz_R - Bz_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)),
    fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))))));
  wave_family->wave2.wave_alpha = (0.5 * ((alpha_R - alpha_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));
  wave_family->wave2.wave_beta_x = (0.5 * ((beta_x_R - beta_x_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));
  wave_family->wave2.wave_beta_y = (0.5 * ((beta_y_R - beta_y_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));
  wave_family->wave2.wave_beta_z = (0.5 * ((beta_z_R - beta_z_L) + ((0.0 - 0.0) / fmax(fmax(fabs((-((alpha_L * c)) -
    beta_z_L)), fabs(((alpha_L * c) - beta_z_L))), fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) -
    beta_z_R)))))));
}

static inline gr_maxwell_3d_lax_friedrichs_waves_3D
create_waves()
{
  gr_maxwell_3d_lax_friedrichs_waves_3D waves;

  waves.x_wave_family = gr_maxwell_3d_lax_friedrichs_x_wave_family;
  waves.y_wave_family = gr_maxwell_3d_lax_friedrichs_y_wave_family;
  waves.z_wave_family = gr_maxwell_3d_lax_friedrichs_z_wave_family;
  
  return waves;
}

static inline bool
gr_maxwell_3d_lax_friedrichs_x_waves_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
  const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_x_wave_family(C, C, U, U, P, &wave_family);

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
gr_maxwell_3d_lax_friedrichs_y_waves_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
  const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_y_wave_family(C, C, U, U, P, &wave_family);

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
gr_maxwell_3d_lax_friedrichs_z_waves_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
  const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_z_wave_family(C, C, U, U, P, &wave_family);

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
gr_maxwell_3d_lax_friedrichs_x_waves_valid(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R, const gr_maxwell_3d_parameters *P)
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

  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
gr_maxwell_3d_lax_friedrichs_y_waves_valid(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R, const gr_maxwell_3d_parameters *P)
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

  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
gr_maxwell_3d_lax_friedrichs_z_waves_valid(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R, const gr_maxwell_3d_parameters *P)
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

  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} gr_maxwell_3d_lax_friedrichs_speed_family;

typedef struct {
  void (*x_speed_family)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_speed_family *speed_family);
  void (*y_speed_family)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_speed_family *speed_family);
  void (*z_speed_family)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_speed_family *speed_family);
} gr_maxwell_3d_lax_friedrichs_speeds_3D;

static inline void
gr_maxwell_3d_lax_friedrichs_x_speed_family(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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

  speed_family->speed1 = -(fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)), fabs(((alpha_L * c) - beta_x_L))),
    fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R)))));
  speed_family->speed2 = fmax(fmax(fabs((-((alpha_L * c)) - beta_x_L)), fabs(((alpha_L * c) - beta_x_L))),
    fmax(fabs((-((alpha_R * c)) - beta_x_R)), fabs(((alpha_R * c) - beta_x_R))));
}

static inline void
gr_maxwell_3d_lax_friedrichs_y_speed_family(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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

  speed_family->speed1 = -(fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)), fabs(((alpha_L * c) - beta_y_L))),
    fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R)))));
  speed_family->speed2 = fmax(fmax(fabs((-((alpha_L * c)) - beta_y_L)), fabs(((alpha_L * c) - beta_y_L))),
    fmax(fabs((-((alpha_R * c)) - beta_y_R)), fabs(((alpha_R * c) - beta_y_R))));
}

static inline void
gr_maxwell_3d_lax_friedrichs_z_speed_family(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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

  speed_family->speed1 = -(fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)), fabs(((alpha_L * c) - beta_z_L))),
    fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R)))));
  speed_family->speed2 = fmax(fmax(fabs((-((alpha_L * c)) - beta_z_L)), fabs(((alpha_L * c) - beta_z_L))),
    fmax(fabs((-((alpha_R * c)) - beta_z_R)), fabs(((alpha_R * c) - beta_z_R))));
}

static inline gr_maxwell_3d_lax_friedrichs_speeds_3D
create_speeds()
{
  gr_maxwell_3d_lax_friedrichs_speeds_3D speeds;

  speeds.x_speed_family = gr_maxwell_3d_lax_friedrichs_x_speed_family;
  speeds.y_speed_family = gr_maxwell_3d_lax_friedrichs_y_speed_family;
  speeds.z_speed_family = gr_maxwell_3d_lax_friedrichs_z_speed_family;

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
} gr_maxwell_3d_lax_friedrichs_fluctuation;

typedef struct {
  void (*x_fluctuation)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*y_fluctuation)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*z_fluctuation)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_fluctuation *fluctuation);
} gr_maxwell_3d_lax_friedrichs_fluctuations_3D;

static inline void
gr_maxwell_3d_lax_friedrichs_x_left_fluctuation(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_3d_lax_friedrichs_speed_family speed_family;
  gr_maxwell_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_maxwell_3d_lax_friedrichs_y_left_fluctuation(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_3d_lax_friedrichs_speed_family speed_family;
  gr_maxwell_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_maxwell_3d_lax_friedrichs_z_left_fluctuation(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_3d_lax_friedrichs_speed_family speed_family;
  gr_maxwell_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_maxwell_3d_lax_friedrichs_x_right_fluctuation(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_3d_lax_friedrichs_speed_family speed_family;
  gr_maxwell_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_maxwell_3d_lax_friedrichs_y_right_fluctuation(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_3d_lax_friedrichs_speed_family speed_family;
  gr_maxwell_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
gr_maxwell_3d_lax_friedrichs_z_right_fluctuation(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  gr_maxwell_3d_lax_friedrichs_wave_family wave_family;
  gr_maxwell_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  gr_maxwell_3d_lax_friedrichs_speed_family speed_family;
  gr_maxwell_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline gr_maxwell_3d_lax_friedrichs_fluctuations_3D
create_left_fluctuations()
{
  gr_maxwell_3d_lax_friedrichs_fluctuations_3D left_fluctuations;

  left_fluctuations.x_fluctuation = gr_maxwell_3d_lax_friedrichs_x_left_fluctuation;
  left_fluctuations.y_fluctuation = gr_maxwell_3d_lax_friedrichs_y_left_fluctuation;
  left_fluctuations.z_fluctuation = gr_maxwell_3d_lax_friedrichs_z_left_fluctuation;

  return left_fluctuations;
}

static inline gr_maxwell_3d_lax_friedrichs_fluctuations_3D
create_right_fluctuations()
{
  gr_maxwell_3d_lax_friedrichs_fluctuations_3D right_fluctuations;

  right_fluctuations.x_fluctuation = gr_maxwell_3d_lax_friedrichs_x_right_fluctuation;
  right_fluctuations.y_fluctuation = gr_maxwell_3d_lax_friedrichs_y_right_fluctuation;
  right_fluctuations.z_fluctuation = gr_maxwell_3d_lax_friedrichs_z_right_fluctuation;

  return right_fluctuations;
}

static inline bool
gr_maxwell_3d_lax_friedrichs_x_left_fluctuations_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
  const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  gr_maxwell_3d_lax_friedrichs_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
gr_maxwell_3d_lax_friedrichs_y_left_fluctuations_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
  const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  gr_maxwell_3d_lax_friedrichs_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
gr_maxwell_3d_lax_friedrichs_z_left_fluctuations_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
  const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  gr_maxwell_3d_lax_friedrichs_z_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
gr_maxwell_3d_lax_friedrichs_x_right_fluctuations_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
  const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  gr_maxwell_3d_lax_friedrichs_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
gr_maxwell_3d_lax_friedrichs_y_right_fluctuations_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
  const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  gr_maxwell_3d_lax_friedrichs_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
gr_maxwell_3d_lax_friedrichs_z_right_fluctuations_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
  const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  gr_maxwell_3d_lax_friedrichs_z_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
gr_maxwell_3d_lax_friedrichs_x_fluctuations_valid(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R, const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_flux left_flux;
  gr_maxwell_3d_x_flux(C_L, P, U_L, &left_flux);

  gr_maxwell_3d_flux right_flux;
  gr_maxwell_3d_x_flux(C_R, P, U_R, &right_flux);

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

  gr_maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  gr_maxwell_3d_lax_friedrichs_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  gr_maxwell_3d_lax_friedrichs_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
gr_maxwell_3d_lax_friedrichs_y_fluctuations_valid(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R, const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_flux left_flux;
  gr_maxwell_3d_y_flux(C_L, P, U_L, &left_flux);

  gr_maxwell_3d_flux right_flux;
  gr_maxwell_3d_y_flux(C_R, P, U_R, &right_flux);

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

  gr_maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  gr_maxwell_3d_lax_friedrichs_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  gr_maxwell_3d_lax_friedrichs_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
gr_maxwell_3d_lax_friedrichs_z_fluctuations_valid(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C_R,
  const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U_R, const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_flux left_flux;
  gr_maxwell_3d_z_flux(C_L, P, U_L, &left_flux);

  gr_maxwell_3d_flux right_flux;
  gr_maxwell_3d_z_flux(C_R, P, U_R, &right_flux);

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

  gr_maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  gr_maxwell_3d_lax_friedrichs_z_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  gr_maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  gr_maxwell_3d_lax_friedrichs_z_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double reconstruction_Dx;
  double reconstruction_Dy;
  double reconstruction_Dz;
  double reconstruction_Bx;
  double reconstruction_By;
  double reconstruction_Bz;
  double reconstruction_alpha;
  double reconstruction_beta_x;
  double reconstruction_beta_y;
  double reconstruction_beta_z;
} gr_maxwell_3d_minmod_reconstruction;

typedef struct {
  void (*x_reconstruction)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_minmod_reconstruction *reconstruction);
  void (*y_reconstruction)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_minmod_reconstruction *reconstruction);
  void (*z_reconstruction)(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_coordinates *C_R,
    const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U, const gr_maxwell_3d_state *U_R,
    const gr_maxwell_3d_parameters *P, gr_maxwell_3d_minmod_reconstruction *reconstruction);
} gr_maxwell_3d_minmod_reconstruction_3D;

static inline void
gr_maxwell_3d_minmod_x_left_reconstruction(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C,
  const gr_maxwell_3d_coordinates *C_R, const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Dx_L = U_L->Dx;
  double Dx = U->Dx;
  double Dx_R = U_R->Dx;
  double Dy_L = U_L->Dy;
  double Dy = U->Dy;
  double Dy_R = U_R->Dy;
  double Dz_L = U_L->Dz;
  double Dz = U->Dz;
  double Dz_R = U_R->Dz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double alpha_L = U_L->alpha;
  double alpha = U->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x = U->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y = U->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z = U->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;

  left_reconstruction->reconstruction_Dx = (Dx - (0.5 * (fmax(0.0, fmin((Dx - Dx_L), (Dx_R - Dx))) + fmin(0.0, fmax((Dx
    - Dx_L), (Dx_R - Dx))))));
  left_reconstruction->reconstruction_Dy = (Dy - (0.5 * (fmax(0.0, fmin((Dy - Dy_L), (Dy_R - Dy))) + fmin(0.0, fmax((Dy
    - Dy_L), (Dy_R - Dy))))));
  left_reconstruction->reconstruction_Dz = (Dz - (0.5 * (fmax(0.0, fmin((Dz - Dz_L), (Dz_R - Dz))) + fmin(0.0, fmax((Dz
    - Dz_L), (Dz_R - Dz))))));
  left_reconstruction->reconstruction_Bx = (Bx - (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  left_reconstruction->reconstruction_By = (By - (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  left_reconstruction->reconstruction_Bz = (Bz - (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  left_reconstruction->reconstruction_alpha = (alpha - (0.5 * (fmax(0.0, fmin((alpha - alpha_L), (alpha_R - alpha))) +
    fmin(0.0, fmax((alpha - alpha_L), (alpha_R - alpha))))));
  left_reconstruction->reconstruction_beta_x = (beta_x - (0.5 * (fmax(0.0, fmin((beta_x - beta_x_L), (beta_x_R -
    beta_x))) + fmin(0.0, fmax((beta_x - beta_x_L), (beta_x_R - beta_x))))));
  left_reconstruction->reconstruction_beta_y = (beta_y - (0.5 * (fmax(0.0, fmin((beta_y - beta_y_L), (beta_y_R -
    beta_y))) + fmin(0.0, fmax((beta_y - beta_y_L), (beta_y_R - beta_y))))));
  left_reconstruction->reconstruction_beta_z = (beta_z - (0.5 * (fmax(0.0, fmin((beta_z - beta_z_L), (beta_z_R -
    beta_z))) + fmin(0.0, fmax((beta_z - beta_z_L), (beta_z_R - beta_z))))));
}

static inline void
gr_maxwell_3d_minmod_y_left_reconstruction(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C,
  const gr_maxwell_3d_coordinates *C_R, const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Dx_L = U_L->Dx;
  double Dx = U->Dx;
  double Dx_R = U_R->Dx;
  double Dy_L = U_L->Dy;
  double Dy = U->Dy;
  double Dy_R = U_R->Dy;
  double Dz_L = U_L->Dz;
  double Dz = U->Dz;
  double Dz_R = U_R->Dz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double alpha_L = U_L->alpha;
  double alpha = U->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x = U->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y = U->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z = U->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;

  left_reconstruction->reconstruction_Dx = (Dx - (0.5 * (fmax(0.0, fmin((Dx - Dx_L), (Dx_R - Dx))) + fmin(0.0, fmax((Dx
    - Dx_L), (Dx_R - Dx))))));
  left_reconstruction->reconstruction_Dy = (Dy - (0.5 * (fmax(0.0, fmin((Dy - Dy_L), (Dy_R - Dy))) + fmin(0.0, fmax((Dy
    - Dy_L), (Dy_R - Dy))))));
  left_reconstruction->reconstruction_Dz = (Dz - (0.5 * (fmax(0.0, fmin((Dz - Dz_L), (Dz_R - Dz))) + fmin(0.0, fmax((Dz
    - Dz_L), (Dz_R - Dz))))));
  left_reconstruction->reconstruction_Bx = (Bx - (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  left_reconstruction->reconstruction_By = (By - (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  left_reconstruction->reconstruction_Bz = (Bz - (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  left_reconstruction->reconstruction_alpha = (alpha - (0.5 * (fmax(0.0, fmin((alpha - alpha_L), (alpha_R - alpha))) +
    fmin(0.0, fmax((alpha - alpha_L), (alpha_R - alpha))))));
  left_reconstruction->reconstruction_beta_x = (beta_x - (0.5 * (fmax(0.0, fmin((beta_x - beta_x_L), (beta_x_R -
    beta_x))) + fmin(0.0, fmax((beta_x - beta_x_L), (beta_x_R - beta_x))))));
  left_reconstruction->reconstruction_beta_y = (beta_y - (0.5 * (fmax(0.0, fmin((beta_y - beta_y_L), (beta_y_R -
    beta_y))) + fmin(0.0, fmax((beta_y - beta_y_L), (beta_y_R - beta_y))))));
  left_reconstruction->reconstruction_beta_z = (beta_z - (0.5 * (fmax(0.0, fmin((beta_z - beta_z_L), (beta_z_R -
    beta_z))) + fmin(0.0, fmax((beta_z - beta_z_L), (beta_z_R - beta_z))))));
}

static inline void
gr_maxwell_3d_minmod_z_left_reconstruction(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C,
  const gr_maxwell_3d_coordinates *C_R, const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Dx_L = U_L->Dx;
  double Dx = U->Dx;
  double Dx_R = U_R->Dx;
  double Dy_L = U_L->Dy;
  double Dy = U->Dy;
  double Dy_R = U_R->Dy;
  double Dz_L = U_L->Dz;
  double Dz = U->Dz;
  double Dz_R = U_R->Dz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double alpha_L = U_L->alpha;
  double alpha = U->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x = U->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y = U->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z = U->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;

  left_reconstruction->reconstruction_Dx = (Dx - (0.5 * (fmax(0.0, fmin((Dx - Dx_L), (Dx_R - Dx))) + fmin(0.0, fmax((Dx
    - Dx_L), (Dx_R - Dx))))));
  left_reconstruction->reconstruction_Dy = (Dy - (0.5 * (fmax(0.0, fmin((Dy - Dy_L), (Dy_R - Dy))) + fmin(0.0, fmax((Dy
    - Dy_L), (Dy_R - Dy))))));
  left_reconstruction->reconstruction_Dz = (Dz - (0.5 * (fmax(0.0, fmin((Dz - Dz_L), (Dz_R - Dz))) + fmin(0.0, fmax((Dz
    - Dz_L), (Dz_R - Dz))))));
  left_reconstruction->reconstruction_Bx = (Bx - (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  left_reconstruction->reconstruction_By = (By - (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  left_reconstruction->reconstruction_Bz = (Bz - (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  left_reconstruction->reconstruction_alpha = (alpha - (0.5 * (fmax(0.0, fmin((alpha - alpha_L), (alpha_R - alpha))) +
    fmin(0.0, fmax((alpha - alpha_L), (alpha_R - alpha))))));
  left_reconstruction->reconstruction_beta_x = (beta_x - (0.5 * (fmax(0.0, fmin((beta_x - beta_x_L), (beta_x_R -
    beta_x))) + fmin(0.0, fmax((beta_x - beta_x_L), (beta_x_R - beta_x))))));
  left_reconstruction->reconstruction_beta_y = (beta_y - (0.5 * (fmax(0.0, fmin((beta_y - beta_y_L), (beta_y_R -
    beta_y))) + fmin(0.0, fmax((beta_y - beta_y_L), (beta_y_R - beta_y))))));
  left_reconstruction->reconstruction_beta_z = (beta_z - (0.5 * (fmax(0.0, fmin((beta_z - beta_z_L), (beta_z_R -
    beta_z))) + fmin(0.0, fmax((beta_z - beta_z_L), (beta_z_R - beta_z))))));
}

static inline void
gr_maxwell_3d_minmod_x_right_reconstruction(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C,
  const gr_maxwell_3d_coordinates *C_R, const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Dx_L = U_L->Dx;
  double Dx = U->Dx;
  double Dx_R = U_R->Dx;
  double Dy_L = U_L->Dy;
  double Dy = U->Dy;
  double Dy_R = U_R->Dy;
  double Dz_L = U_L->Dz;
  double Dz = U->Dz;
  double Dz_R = U_R->Dz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double alpha_L = U_L->alpha;
  double alpha = U->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x = U->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y = U->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z = U->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;

  right_reconstruction->reconstruction_Dx = (Dx + (0.5 * (fmax(0.0, fmin((Dx - Dx_L), (Dx_R - Dx))) + fmin(0.0, fmax((Dx
    - Dx_L), (Dx_R - Dx))))));
  right_reconstruction->reconstruction_Dy = (Dy + (0.5 * (fmax(0.0, fmin((Dy - Dy_L), (Dy_R - Dy))) + fmin(0.0, fmax((Dy
    - Dy_L), (Dy_R - Dy))))));
  right_reconstruction->reconstruction_Dz = (Dz + (0.5 * (fmax(0.0, fmin((Dz - Dz_L), (Dz_R - Dz))) + fmin(0.0, fmax((Dz
    - Dz_L), (Dz_R - Dz))))));
  right_reconstruction->reconstruction_Bx = (Bx + (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  right_reconstruction->reconstruction_By = (By + (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  right_reconstruction->reconstruction_Bz = (Bz + (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  right_reconstruction->reconstruction_alpha = (alpha + (0.5 * (fmax(0.0, fmin((alpha - alpha_L), (alpha_R - alpha))) +
    fmin(0.0, fmax((alpha - alpha_L), (alpha_R - alpha))))));
  right_reconstruction->reconstruction_beta_x = (beta_x + (0.5 * (fmax(0.0, fmin((beta_x - beta_x_L), (beta_x_R -
    beta_x))) + fmin(0.0, fmax((beta_x - beta_x_L), (beta_x_R - beta_x))))));
  right_reconstruction->reconstruction_beta_y = (beta_y + (0.5 * (fmax(0.0, fmin((beta_y - beta_y_L), (beta_y_R -
    beta_y))) + fmin(0.0, fmax((beta_y - beta_y_L), (beta_y_R - beta_y))))));
  right_reconstruction->reconstruction_beta_z = (beta_z + (0.5 * (fmax(0.0, fmin((beta_z - beta_z_L), (beta_z_R -
    beta_z))) + fmin(0.0, fmax((beta_z - beta_z_L), (beta_z_R - beta_z))))));
}

static inline void
gr_maxwell_3d_minmod_y_right_reconstruction(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C,
  const gr_maxwell_3d_coordinates *C_R, const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Dx_L = U_L->Dx;
  double Dx = U->Dx;
  double Dx_R = U_R->Dx;
  double Dy_L = U_L->Dy;
  double Dy = U->Dy;
  double Dy_R = U_R->Dy;
  double Dz_L = U_L->Dz;
  double Dz = U->Dz;
  double Dz_R = U_R->Dz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double alpha_L = U_L->alpha;
  double alpha = U->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x = U->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y = U->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z = U->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;

  right_reconstruction->reconstruction_Dx = (Dx + (0.5 * (fmax(0.0, fmin((Dx - Dx_L), (Dx_R - Dx))) + fmin(0.0, fmax((Dx
    - Dx_L), (Dx_R - Dx))))));
  right_reconstruction->reconstruction_Dy = (Dy + (0.5 * (fmax(0.0, fmin((Dy - Dy_L), (Dy_R - Dy))) + fmin(0.0, fmax((Dy
    - Dy_L), (Dy_R - Dy))))));
  right_reconstruction->reconstruction_Dz = (Dz + (0.5 * (fmax(0.0, fmin((Dz - Dz_L), (Dz_R - Dz))) + fmin(0.0, fmax((Dz
    - Dz_L), (Dz_R - Dz))))));
  right_reconstruction->reconstruction_Bx = (Bx + (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  right_reconstruction->reconstruction_By = (By + (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  right_reconstruction->reconstruction_Bz = (Bz + (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  right_reconstruction->reconstruction_alpha = (alpha + (0.5 * (fmax(0.0, fmin((alpha - alpha_L), (alpha_R - alpha))) +
    fmin(0.0, fmax((alpha - alpha_L), (alpha_R - alpha))))));
  right_reconstruction->reconstruction_beta_x = (beta_x + (0.5 * (fmax(0.0, fmin((beta_x - beta_x_L), (beta_x_R -
    beta_x))) + fmin(0.0, fmax((beta_x - beta_x_L), (beta_x_R - beta_x))))));
  right_reconstruction->reconstruction_beta_y = (beta_y + (0.5 * (fmax(0.0, fmin((beta_y - beta_y_L), (beta_y_R -
    beta_y))) + fmin(0.0, fmax((beta_y - beta_y_L), (beta_y_R - beta_y))))));
  right_reconstruction->reconstruction_beta_z = (beta_z + (0.5 * (fmax(0.0, fmin((beta_z - beta_z_L), (beta_z_R -
    beta_z))) + fmin(0.0, fmax((beta_z - beta_z_L), (beta_z_R - beta_z))))));
}

static inline void
gr_maxwell_3d_minmod_z_right_reconstruction(const gr_maxwell_3d_coordinates *C_L, const gr_maxwell_3d_coordinates *C,
  const gr_maxwell_3d_coordinates *C_R, const gr_maxwell_3d_state *U_L, const gr_maxwell_3d_state *U, const gr_maxwell_3d_state *U_R,
  const gr_maxwell_3d_parameters *P, gr_maxwell_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Dx_L = U_L->Dx;
  double Dx = U->Dx;
  double Dx_R = U_R->Dx;
  double Dy_L = U_L->Dy;
  double Dy = U->Dy;
  double Dy_R = U_R->Dy;
  double Dz_L = U_L->Dz;
  double Dz = U->Dz;
  double Dz_R = U_R->Dz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double alpha_L = U_L->alpha;
  double alpha = U->alpha;
  double alpha_R = U_R->alpha;
  double beta_x_L = U_L->beta_x;
  double beta_x = U->beta_x;
  double beta_x_R = U_R->beta_x;
  double beta_y_L = U_L->beta_y;
  double beta_y = U->beta_y;
  double beta_y_R = U_R->beta_y;
  double beta_z_L = U_L->beta_z;
  double beta_z = U->beta_z;
  double beta_z_R = U_R->beta_z;
  double c = P->c;

  right_reconstruction->reconstruction_Dx = (Dx + (0.5 * (fmax(0.0, fmin((Dx - Dx_L), (Dx_R - Dx))) + fmin(0.0, fmax((Dx
    - Dx_L), (Dx_R - Dx))))));
  right_reconstruction->reconstruction_Dy = (Dy + (0.5 * (fmax(0.0, fmin((Dy - Dy_L), (Dy_R - Dy))) + fmin(0.0, fmax((Dy
    - Dy_L), (Dy_R - Dy))))));
  right_reconstruction->reconstruction_Dz = (Dz + (0.5 * (fmax(0.0, fmin((Dz - Dz_L), (Dz_R - Dz))) + fmin(0.0, fmax((Dz
    - Dz_L), (Dz_R - Dz))))));
  right_reconstruction->reconstruction_Bx = (Bx + (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  right_reconstruction->reconstruction_By = (By + (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  right_reconstruction->reconstruction_Bz = (Bz + (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  right_reconstruction->reconstruction_alpha = (alpha + (0.5 * (fmax(0.0, fmin((alpha - alpha_L), (alpha_R - alpha))) +
    fmin(0.0, fmax((alpha - alpha_L), (alpha_R - alpha))))));
  right_reconstruction->reconstruction_beta_x = (beta_x + (0.5 * (fmax(0.0, fmin((beta_x - beta_x_L), (beta_x_R -
    beta_x))) + fmin(0.0, fmax((beta_x - beta_x_L), (beta_x_R - beta_x))))));
  right_reconstruction->reconstruction_beta_y = (beta_y + (0.5 * (fmax(0.0, fmin((beta_y - beta_y_L), (beta_y_R -
    beta_y))) + fmin(0.0, fmax((beta_y - beta_y_L), (beta_y_R - beta_y))))));
  right_reconstruction->reconstruction_beta_z = (beta_z + (0.5 * (fmax(0.0, fmin((beta_z - beta_z_L), (beta_z_R -
    beta_z))) + fmin(0.0, fmax((beta_z - beta_z_L), (beta_z_R - beta_z))))));
}

static inline gr_maxwell_3d_minmod_reconstruction_3D
create_left_reconstruction()
{
  gr_maxwell_3d_minmod_reconstruction_3D left_reconstruction;

  left_reconstruction.x_reconstruction = gr_maxwell_3d_minmod_x_left_reconstruction;
  left_reconstruction.y_reconstruction = gr_maxwell_3d_minmod_y_left_reconstruction;
  left_reconstruction.z_reconstruction = gr_maxwell_3d_minmod_z_left_reconstruction;

  return left_reconstruction;
}

static inline gr_maxwell_3d_minmod_reconstruction_3D
create_right_reconstruction()
{
  gr_maxwell_3d_minmod_reconstruction_3D right_reconstruction;

  right_reconstruction.x_reconstruction = gr_maxwell_3d_minmod_x_right_reconstruction;
  right_reconstruction.y_reconstruction = gr_maxwell_3d_minmod_y_right_reconstruction;
  right_reconstruction.z_reconstruction = gr_maxwell_3d_minmod_z_right_reconstruction;

  return right_reconstruction;
}

static inline bool
gr_maxwell_3d_minmod_x_left_reconstruction_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_minmod_reconstruction left_reconstruction;
  gr_maxwell_3d_minmod_x_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double Dx_left_reconstruction = left_reconstruction.reconstruction_Dx;
  double Dx = U->Dx;
  double Dy_left_reconstruction = left_reconstruction.reconstruction_Dy;
  double Dy = U->Dy;
  double Dz_left_reconstruction = left_reconstruction.reconstruction_Dz;
  double Dz = U->Dz;
  double Bx_left_reconstruction = left_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_left_reconstruction = left_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_left_reconstruction = left_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double alpha_left_reconstruction = left_reconstruction.reconstruction_alpha;
  double alpha = U->alpha;
  double beta_x_left_reconstruction = left_reconstruction.reconstruction_beta_x;
  double beta_x = U->beta_x;
  double beta_y_left_reconstruction = left_reconstruction.reconstruction_beta_y;
  double beta_y = U->beta_y;
  double beta_z_left_reconstruction = left_reconstruction.reconstruction_beta_z;
  double beta_z = U->beta_z;

  return ((fabs(Dx_left_reconstruction - Dx) < 1.0e-8) && (fabs(Dy_left_reconstruction - Dy) < 1.0e-8) &&
    (fabs(Dz_left_reconstruction - Dz) < 1.0e-8) && (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_left_reconstruction - By) < 1.0e-8) && (fabs(Bz_left_reconstruction - Bz) < 1.0e-8) &&
    (fabs(alpha_left_reconstruction - alpha) < 1.0e-8) && (fabs(beta_x_left_reconstruction - beta_x) < 1.0e-8) &&
    (fabs(beta_y_left_reconstruction - beta_y) < 1.0e-8) && (fabs(beta_z_left_reconstruction - beta_z) < 1.0e-8));
}

static inline bool
gr_maxwell_3d_minmod_y_left_reconstruction_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_minmod_reconstruction left_reconstruction;
  gr_maxwell_3d_minmod_y_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double Dx_left_reconstruction = left_reconstruction.reconstruction_Dx;
  double Dx = U->Dx;
  double Dy_left_reconstruction = left_reconstruction.reconstruction_Dy;
  double Dy = U->Dy;
  double Dz_left_reconstruction = left_reconstruction.reconstruction_Dz;
  double Dz = U->Dz;
  double Bx_left_reconstruction = left_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_left_reconstruction = left_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_left_reconstruction = left_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double alpha_left_reconstruction = left_reconstruction.reconstruction_alpha;
  double alpha = U->alpha;
  double beta_x_left_reconstruction = left_reconstruction.reconstruction_beta_x;
  double beta_x = U->beta_x;
  double beta_y_left_reconstruction = left_reconstruction.reconstruction_beta_y;
  double beta_y = U->beta_y;
  double beta_z_left_reconstruction = left_reconstruction.reconstruction_beta_z;
  double beta_z = U->beta_z;

  return ((fabs(Dx_left_reconstruction - Dx) < 1.0e-8) && (fabs(Dy_left_reconstruction - Dy) < 1.0e-8) &&
    (fabs(Dz_left_reconstruction - Dz) < 1.0e-8) && (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_left_reconstruction - By) < 1.0e-8) && (fabs(Bz_left_reconstruction - Bz) < 1.0e-8) &&
    (fabs(alpha_left_reconstruction - alpha) < 1.0e-8) && (fabs(beta_x_left_reconstruction - beta_x) < 1.0e-8) &&
    (fabs(beta_y_left_reconstruction - beta_y) < 1.0e-8) && (fabs(beta_z_left_reconstruction - beta_z) < 1.0e-8));
}

static inline bool
gr_maxwell_3d_minmod_z_left_reconstruction_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_minmod_reconstruction left_reconstruction;
  gr_maxwell_3d_minmod_z_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double Dx_left_reconstruction = left_reconstruction.reconstruction_Dx;
  double Dx = U->Dx;
  double Dy_left_reconstruction = left_reconstruction.reconstruction_Dy;
  double Dy = U->Dy;
  double Dz_left_reconstruction = left_reconstruction.reconstruction_Dz;
  double Dz = U->Dz;
  double Bx_left_reconstruction = left_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_left_reconstruction = left_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_left_reconstruction = left_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double alpha_left_reconstruction = left_reconstruction.reconstruction_alpha;
  double alpha = U->alpha;
  double beta_x_left_reconstruction = left_reconstruction.reconstruction_beta_x;
  double beta_x = U->beta_x;
  double beta_y_left_reconstruction = left_reconstruction.reconstruction_beta_y;
  double beta_y = U->beta_y;
  double beta_z_left_reconstruction = left_reconstruction.reconstruction_beta_z;
  double beta_z = U->beta_z;

  return ((fabs(Dx_left_reconstruction - Dx) < 1.0e-8) && (fabs(Dy_left_reconstruction - Dy) < 1.0e-8) &&
    (fabs(Dz_left_reconstruction - Dz) < 1.0e-8) && (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_left_reconstruction - By) < 1.0e-8) && (fabs(Bz_left_reconstruction - Bz) < 1.0e-8) &&
    (fabs(alpha_left_reconstruction - alpha) < 1.0e-8) && (fabs(beta_x_left_reconstruction - beta_x) < 1.0e-8) &&
    (fabs(beta_y_left_reconstruction - beta_y) < 1.0e-8) && (fabs(beta_z_left_reconstruction - beta_z) < 1.0e-8));
}

static inline bool
gr_maxwell_3d_minmod_x_right_reconstruction_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_minmod_reconstruction right_reconstruction;
  gr_maxwell_3d_minmod_x_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double Dx_right_reconstruction = right_reconstruction.reconstruction_Dx;
  double Dx = U->Dx;
  double Dy_right_reconstruction = right_reconstruction.reconstruction_Dy;
  double Dy = U->Dy;
  double Dz_right_reconstruction = right_reconstruction.reconstruction_Dz;
  double Dz = U->Dz;
  double Bx_right_reconstruction = right_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_right_reconstruction = right_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_right_reconstruction = right_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double alpha_right_reconstruction = right_reconstruction.reconstruction_alpha;
  double alpha = U->alpha;
  double beta_x_right_reconstruction = right_reconstruction.reconstruction_beta_x;
  double beta_x = U->beta_x;
  double beta_y_right_reconstruction = right_reconstruction.reconstruction_beta_y;
  double beta_y = U->beta_y;
  double beta_z_right_reconstruction = right_reconstruction.reconstruction_beta_z;
  double beta_z = U->beta_z;

  return ((fabs(Dx_right_reconstruction - Dx) < 1.0e-8) && (fabs(Dy_right_reconstruction - Dy) < 1.0e-8) &&
    (fabs(Dz_right_reconstruction - Dz) < 1.0e-8) && (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_right_reconstruction - By) < 1.0e-8) && (fabs(Bz_right_reconstruction - Bz) < 1.0e-8) &&
    (fabs(alpha_right_reconstruction - alpha) < 1.0e-8) && (fabs(beta_x_right_reconstruction - beta_x) < 1.0e-8) &&
    (fabs(beta_y_right_reconstruction - beta_y) < 1.0e-8) && (fabs(beta_z_right_reconstruction - beta_z) < 1.0e-8));
}

static inline bool
gr_maxwell_3d_minmod_y_right_reconstruction_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_minmod_reconstruction right_reconstruction;
  gr_maxwell_3d_minmod_y_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double Dx_right_reconstruction = right_reconstruction.reconstruction_Dx;
  double Dx = U->Dx;
  double Dy_right_reconstruction = right_reconstruction.reconstruction_Dy;
  double Dy = U->Dy;
  double Dz_right_reconstruction = right_reconstruction.reconstruction_Dz;
  double Dz = U->Dz;
  double Bx_right_reconstruction = right_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_right_reconstruction = right_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_right_reconstruction = right_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double alpha_right_reconstruction = right_reconstruction.reconstruction_alpha;
  double alpha = U->alpha;
  double beta_x_right_reconstruction = right_reconstruction.reconstruction_beta_x;
  double beta_x = U->beta_x;
  double beta_y_right_reconstruction = right_reconstruction.reconstruction_beta_y;
  double beta_y = U->beta_y;
  double beta_z_right_reconstruction = right_reconstruction.reconstruction_beta_z;
  double beta_z = U->beta_z;

  return ((fabs(Dx_right_reconstruction - Dx) < 1.0e-8) && (fabs(Dy_right_reconstruction - Dy) < 1.0e-8) &&
    (fabs(Dz_right_reconstruction - Dz) < 1.0e-8) && (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_right_reconstruction - By) < 1.0e-8) && (fabs(Bz_right_reconstruction - Bz) < 1.0e-8) &&
    (fabs(alpha_right_reconstruction - alpha) < 1.0e-8) && (fabs(beta_x_right_reconstruction - beta_x) < 1.0e-8) &&
    (fabs(beta_y_right_reconstruction - beta_y) < 1.0e-8) && (fabs(beta_z_right_reconstruction - beta_z) < 1.0e-8));
}

static inline bool
gr_maxwell_3d_minmod_z_right_reconstruction_consistent(const gr_maxwell_3d_coordinates *C, const gr_maxwell_3d_state *U,
const gr_maxwell_3d_parameters *P)
{
  gr_maxwell_3d_minmod_reconstruction right_reconstruction;
  gr_maxwell_3d_minmod_z_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double Dx_right_reconstruction = right_reconstruction.reconstruction_Dx;
  double Dx = U->Dx;
  double Dy_right_reconstruction = right_reconstruction.reconstruction_Dy;
  double Dy = U->Dy;
  double Dz_right_reconstruction = right_reconstruction.reconstruction_Dz;
  double Dz = U->Dz;
  double Bx_right_reconstruction = right_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_right_reconstruction = right_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_right_reconstruction = right_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double alpha_right_reconstruction = right_reconstruction.reconstruction_alpha;
  double alpha = U->alpha;
  double beta_x_right_reconstruction = right_reconstruction.reconstruction_beta_x;
  double beta_x = U->beta_x;
  double beta_y_right_reconstruction = right_reconstruction.reconstruction_beta_y;
  double beta_y = U->beta_y;
  double beta_z_right_reconstruction = right_reconstruction.reconstruction_beta_z;
  double beta_z = U->beta_z;

  return ((fabs(Dx_right_reconstruction - Dx) < 1.0e-8) && (fabs(Dy_right_reconstruction - Dy) < 1.0e-8) &&
    (fabs(Dz_right_reconstruction - Dz) < 1.0e-8) && (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_right_reconstruction - By) < 1.0e-8) && (fabs(Bz_right_reconstruction - Bz) < 1.0e-8) &&
    (fabs(alpha_right_reconstruction - alpha) < 1.0e-8) && (fabs(beta_x_right_reconstruction - beta_x) < 1.0e-8) &&
    (fabs(beta_y_right_reconstruction - beta_y) < 1.0e-8) && (fabs(beta_z_right_reconstruction - beta_z) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                