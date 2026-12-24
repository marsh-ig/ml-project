function isValid = validate_csv(filepath)
    expectedCols = {'wind_vx','wind_vy','wind_vz','mass_kg','cg_x','cg_y','cg_z', ...
        'traj_type','rise_time','settling_time','overshoot_pct','rmse_xyz', ...
        'Kp_x','Ki_x','Kd_x','Kp_y','Ki_y','Kd_y','Kp_z','Ki_z','Kd_z'};
    
    T = readtable(filepath);
    assert(isequal(T.Properties.VariableNames, expectedCols), 'Column names/order mismatch!');
    
    dataMat = table2array(T);
    assert(~any(isnan(dataMat(:))) && ~any(isinf(dataMat(:))), 'Contains NaN or Inf values!');
    assert(all(T.mass_kg > 0), 'Invalid mass_kg <= 0 detected.');
    assert(all(T.Kp_x >= 0 & T.Ki_x >= 0 & T.Kd_x >= 0), 'Negative PID gains detected.');
    
    fprintf('PASS: %s (%d valid rows)\n', filepath, height(T));
    isValid = true;
end
