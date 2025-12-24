clear all
clc
close all


N = 50; % numero di simulazioni
outp = cell(N,1);
T = 4002;

for i = 1:N
    % Esegui la simulazione
    rng('shuffle');
    simOut = sim('MASTER_THESIS_FINAL_corrections.slx','ReturnWorkspaceOutputs','on', "Solver", "ode1");

    % Salva il segnale dallo Scope
    outp{i} = simOut.get('yout');


end

data = outp{1,1}{2}.Values.Data;   
[r, c] = size(data, 1, 2);
% Preallocazione [N x r x c x T]
X_ep = zeros(N, r, c, T);
% Preallocazione [N x r x c x T]
X_ep_est = zeros(N, r, c, T);
X_eds = zeros(N, r, c, T);
[rP, cP] = size(outp{1,1}{3}.Values.Data, 1,2);
X_P = zeros(N, rP, cP, T);

X_coo = zeros(N, 1, T);
X_dock = zeros(N,1, T);
X_grasped = zeros(N,1, T);

t_max = 0;
ind_max = 0;

for i = 1:N
    T_temp = size(outp{i,1}{2}.Values.Data, 3);
    X_ep(i,:,:,1:T_temp) = outp{i,1}{2}.Values.Data;
    X_ep_est(i,:,:,1:T_temp) = outp{i,1}{7}.Values.Data;
    X_eds(i,:,:,1:T_temp) = outp{i,1}{1}.Values.Data;
    X_P(i,:,:,1:T_temp) = outp{i,1}{3}.Values.Data;
    X_coo(i, :, 1:T_temp) = outp{i,1}{5}.Values.Data;
    X_dock(i, :, 1:T_temp) = outp{i,1}{4}.Values.Data;
    X_grasped(i, :, 1:T_temp) = outp{i,1}{6}.Values.Data;
    time = outp{i,1}{2}.Values.Time;
    t = size(time, 1);
    if t> t_max
        ind_max = i;
        t_max = t;
    end

end
% ---- Calcolo medie ----
ep_mean  = squeeze(mean(X_ep,  1));   % [r x c x T]
eds_mean = squeeze(mean(X_eds, 1));

ep_est_mean  = squeeze(mean(X_ep_est,  1));   % [r x c x T]

P_mean   = squeeze(mean(X_P,   1));
coop_mean = squeeze(mean(X_coo,1));
dock_mean = squeeze(mean(X_dock,1));
grasped_mean = squeeze(mean(X_grasped,1));
% ---- Reshape per plotting ----
ep_mean  = reshape(ep_mean,  [r, T]);
ep_est_mean  = reshape(ep_est_mean,  [r, T]);
eds_mean = reshape(eds_mean, [r, T]);
P_mean   = reshape(P_mean,   [rP, cP, T]); % P è una matrice 3x3, quindi lascio così
coop_mean = reshape(coop_mean, [T,1]);
dock_mean = reshape(dock_mean, [T,1]);
grasped_mean = reshape(grasped_mean, [T,1]);

coop = 0;
dock = 0;
grasped = 0;
% ---- Tempo ----
time = outp{ind_max,1}{2}.Values.Time;

for s = 1:size(coop_mean, 1)
    if s>1 
        if coop_mean(s-1) < 0.5 && coop_mean(s) >= 0.5
            coop = time(s);
        end
        if dock_mean(s-1) < 0.5 && dock_mean(s) >= 0.5
            % with 0.5 is better, take the value in the middle
            dock = time(s);
        end
        if grasped_mean(s-1) < 0.5 && grasped_mean(s) >= 0.5
            % with 0.5 is better, take the value in the middle
            grasped = time(s);
        end
    end
end


% ---- Definisci colori per le linee verticali ----
gray1 = [0.6 0.6 0.6];
gray2 = [0.3 0.3 0.3];


% ---- Plot: EP ----
figure; hold on; grid on;
plot(time, ep_mean(1,1:t_max), 'm', 'LineWidth', 1.3);
plot(time, ep_mean(2,1:t_max), 'g', 'LineWidth', 1.3);
plot(time, ep_mean(3,1:t_max), 'b', 'LineWidth', 1.3);
xline(coop, '--', 'Color', gray1, 'LineWidth', 1.2);
xline(dock, '--', 'Color', gray2, 'LineWidth', 1.2);
xline(grasped, '--', 'Color', 'k', 'LineWidth', 1.2);

xlabel('Time [s]');
ylabel('Position error mean (SV - AUV) [m]');
xlim([0 150]);
ylim([-35 15])
legend({'ep_x','ep_y','ep_z'});


% ---- Plot: EP est ----
figure; hold on; grid on;
plot(time, ep_est_mean(1,1:t_max), 'm', 'LineWidth', 1.3);
plot(time, ep_mean(1,1:t_max), 'm--', 'LineWidth', 1.3);
xline(coop, '--', 'Color', gray1, 'LineWidth', 1.2);
xline(dock, '--', 'Color', gray2, 'LineWidth', 1.2);
xline(grasped, '--', 'Color', 'k', 'LineWidth', 1.2);
xlabel('Time [s]');
ylabel('X Position error mean (SV - AUV) [m]');
legend({'estimated value','real value'});
xlim([0 150]);
ylim([-35 15])


figure; hold on; grid on;
plot(time, ep_est_mean(2,1:t_max), 'g', 'LineWidth', 1.3);
plot(time, ep_mean(2,1:t_max), 'g--', 'LineWidth', 1.3);
xline(coop, '--', 'Color', gray1, 'LineWidth', 1.2);
xline(dock, '--', 'Color', gray2, 'LineWidth', 1.2);
xline(grasped, '--', 'Color', 'k', 'LineWidth', 1.2);
xlabel('Time [s]');
ylabel('Y Position error mean (SV - AUV) [m]');
legend({'estimated value','real value'});
xlim([0 150]);
ylim([-35 15])

figure; hold on; grid on;
plot(time, ep_est_mean(3,1:t_max), 'b', 'LineWidth', 1.3);
plot(time, ep_mean(3,1:t_max), 'b--', 'LineWidth', 1.3);
xline(coop, '--', 'Color', gray1, 'LineWidth', 1.2);
xline(dock, '--', 'Color', gray2, 'LineWidth', 1.2);
xline(grasped, '--', 'Color', 'k', 'LineWidth', 1.2);
xlabel('Time [s]');
ylabel('Z Position error mean (SV - AUV) [m]');
legend({'estimated value','real value'});
xlim([0 150]);
ylim([-35 15])

% ---- Plot: EDS ----
figure; hold on; grid on;
plot(time, eds_mean(1,1:t_max), 'm', 'LineWidth', 1.3);
plot(time, eds_mean(2,1:t_max), 'g', 'LineWidth', 1.3);
plot(time, eds_mean(3,1:t_max), 'b', 'LineWidth', 1.3);
% xline(coop, '--', 'Color', gray1, 'LineWidth', 1.2);
% xline(dock, '--', 'Color', gray2, 'LineWidth', 1.2);
% xline(grasped, '--', 'Color', 'k', 'LineWidth', 1.2);
xlabel('Time [s]');
ylabel('Position error mean (DS - AUV) [m]');
legend({'eds_x','eds_y','eds_z'});
xlim([dock (grasped+10)]);
ylim([-20 10])

% ---- Plot: P (covarianza media) ----
P11 = squeeze(P_mean(1,1,1:t_max));
P22 = squeeze(P_mean(2,2,1:t_max));
P33 = squeeze(P_mean(3,3,1:t_max));

figure; hold on; grid on;
plot(time, P11, 'm', 'LineWidth', 0.6);
plot(time, P22, 'g', 'LineWidth', 0.6);
plot(time, P33, 'b', 'LineWidth', 0.6);
xline(coop, '--', 'Color', gray1, 'LineWidth', 1.2);
xline(dock, '--', 'Color', gray2, 'LineWidth', 1.2);
xlabel('Time [s]');
ylabel('KF covariance diagonal (P)');
xlim([0 120]);
legend({'P_{11}','P_{22}','P_{33}'});
