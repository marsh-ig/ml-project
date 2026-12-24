# ML-Based PID Gain Optimization for a Quadcopter

## Folder Structure
- `baseline/` — Member 1: `init_params.m`, `baseline_quad.slx`, `stability_bounds.mat`
- `analysis/figures/` — Member 1: Root Locus, Bode, Pole-Zero plots
- `sweeps/` — Isolated workspaces for Members 2–6 (zero merge conflicts)
- `pipeline/` — Member 6: `validate_csv.m`, `generate_lhs.m`, `merge_datasets.m`
- `data/raw/` — Individual CSV outputs from Members 2–6
- `data/processed/` — Final `master_training_data.csv`
- `docs/` — Phase 1 report figures and notes

## Required CSV Schema (21 Columns)
`wind_vx,wind_vy,wind_vz,mass_kg,cg_x,cg_y,cg_z,traj_type,rise_time,settling_time,overshoot_pct,rmse_xyz,Kp_x,Ki_x,Kd_x,Kp_y,Ki_y,Kd_y,Kp_z,Ki_z,Kd_z`

Run `pipeline/validate_csv('data/raw/your_file.csv')` in MATLAB before pushing.
