figure('Name','EV Controller — Final Results',...
    'Color','black','Position',[50 50 1200 700]);

t   = out.tout;
spd = out.speed_out;
ref = interp1([0,1,2,7,8,12,13,18,19,25],...
              [0,0,50,50,30,30,0,0,40,40], t, 'linear');

% Convert to vehicle speed
v_kmh     = spd * 0.3 * 3.6 / 8;
v_ref_kmh = ref * 0.3 * 3.6 / 8;

subplot(2,1,1);
plot(t, v_ref_kmh,'--','Color',[1 0.8 0],'LineWidth',2,...
    'DisplayName','Driver Demand'); hold on;
plot(t, v_kmh,    '-', 'Color',[0 0.8 1],'LineWidth',2,...
    'DisplayName','Actual Vehicle Speed');
set(gca,'Color','k','XColor','w','YColor','w','FontSize',11);
xlabel('Time (s)','Color','w');
ylabel('Vehicle Speed (km/h)','Color','w');
title('eBaja EV — Drive Cycle Speed Tracking','Color','w',...
    'FontSize',13,'FontWeight','bold');
legend('TextColor','w','Color','k','EdgeColor','none','Location','best');
grid on; set(gca,'GridColor',[0.3 0.3 0.3]);

% Shade drive phases
patch([1 2 2 1],   [0 0 12 12],[0 1 0],  'FaceAlpha',0.08,'EdgeColor','none');
patch([2 7 7 2],   [0 0 12 12],[0 0.5 1],'FaceAlpha',0.08,'EdgeColor','none');
patch([7 8 8 7],   [0 0 12 12],[1 0.5 0],'FaceAlpha',0.08,'EdgeColor','none');
patch([8 12 12 8], [0 0 12 12],[0 0.5 1],'FaceAlpha',0.08,'EdgeColor','none');
patch([12 13 13 12],[0 0 12 12],[1 0 0], 'FaceAlpha',0.08,'EdgeColor','none');
patch([18 25 25 18],[0 0 12 12],[0 0.5 1],'FaceAlpha',0.08,'EdgeColor','none');

text(1.5,10.5,'ACCEL','Color',[0 1 0],  'FontSize',9,'FontWeight','bold');
text(4,10.5,  'CRUISE','Color',[0 0.5 1],'FontSize',9,'FontWeight','bold');
text(7.2,10.5,'BRAKE','Color',[1 0.5 0],'FontSize',9,'FontWeight','bold');
text(20,10.5, 'CRUISE','Color',[0 0.5 1],'FontSize',9,'FontWeight','bold');

subplot(2,1,2);
error = abs(ref - spd);
plot(t, error,'-','Color',[1 0.4 0.2],'LineWidth',1.5); hold on;
yline(0,'--','Color','w','LineWidth',0.8);
set(gca,'Color','k','XColor','w','YColor','w','FontSize',11);
xlabel('Time (s)','Color','w');
ylabel('Speed Error (rad/s)','Color','w');
title('Tracking Error Throughout Drive Cycle','Color','w',...
    'FontSize',13,'FontWeight','bold');
grid on; set(gca,'GridColor',[0.3 0.3 0.3]);

sgtitle('ELECTRIC VEHICLE CONTROLLER — PID + VEHICLE DYNAMICS',...
    'Color','w','FontSize',14,'FontWeight','bold');

fprintf('\n======= CONTROLLER REPORT =======\n')
fprintf('Peak vehicle speed:  %.2f km/h\n', max(v_kmh))
fprintf('Avg tracking error:  %.3f rad/s\n', mean(error))
fprintf('Max tracking error:  %.3f rad/s\n', max(error))
fprintf('Controller type:     Cascaded PID\n')
fprintf('Vehicle mass:        300 kg\n')
fprintf('Gear ratio:          8:1\n')
fprintf('Wheel radius:        0.3 m\n')
fprintf('========================================\n')