# Team Workflow Rules

1. **Work only in your assigned folder** under `sweeps/` and save your output to `data/raw/`:
   - Member 2: `data/raw/dataset_wind.csv`
   - Member 3: `data/raw/dataset_mass.csv`
   - Member 4: `data/raw/dataset_cg_offset.csv`
   - Member 5: `data/raw/dataset_trajectories.csv`
   - Member 6: `data/raw/dataset_combined_lhs.csv`

2. **Use your own branch** before pushing:
   `git checkout -b m2-wind`

3. **Validate before pushing:**
   Run `pipeline/validate_csv('data/raw/your_file.csv')` in MATLAB. It must print `PASS`.
