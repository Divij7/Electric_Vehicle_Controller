% Define throttle drive cycle
t_cycle = [0, 1, 2,  7,  8,  12, 13, 18, 19, 25];
v_cycle = [0, 0, 100, 100, 60, 60,  0,  0,  80, 80];

% Save to workspace
drive_cycle = [t_cycle', v_cycle'];
assignin('base', 'drive_cycle', drive_cycle);
fprintf('Drive cycle defined:\n')
fprintf('0-2s:   Standing start\n')
fprintf('2-7s:   Full throttle to 100\n')
fprintf('7-8s:   Partial brake to 60\n')
fprintf('8-12s:  Cruise at 60\n')
fprintf('12-13s: Full brake to 0\n')
fprintf('13-18s: Stop\n')
fprintf('18-19s: Accelerate to 80\n')
fprintf('19-25s: Cruise at 80\n')