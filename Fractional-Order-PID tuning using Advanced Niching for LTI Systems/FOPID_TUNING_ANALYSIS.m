
clc
clear all
close all
%% Fractional PID tuning
Gp = zpk([],[-1 -2.5 -10],250)
Hs = zpk([],[-100],100)

% Gp = zpk([],[-0.1 -0.4 -1],10);
% Hs = zpk([],[-0.001],1);
Gc_o = 1;
Ts_o  = Gc_o*Gp/(1+ Hs*Gp*Hs);

wb = 0.001;
wh = 1000;
N = 2;
Nm = 100;
Tf = 20;
K = [1.2623 0.5531 0.2382 1.1827 1.2555];
%K = [1 0 0 0 0];
% Gc = FOPID(K,wb,wh,N,Nm);
% Ts  = Gc*Gp/(1+ Hs*Gp*Hs)
Kl = [0.001;0.001;0.001;0.001;0.001];
% Ku = [3;1;1;2;2];  
Ku = [2;2;2;2;2]; 
%Ku = 
%%
pso_options.maxIter = 50;
pso_options.displayOn = 0;
pso_options.popSize = 30;
pso_options.wmax = 0.9;
pso_options.wmin = 0.4;
pso_options.w = 0.729;
pso_options.cr = 2;
pso_options.sr = 2;
pso_options.maxStallIter = Inf;
pso_options.reMaxStallIter = 3;%after 20 iterations restart swarm
pso_options.maxScoutIter = 20;
pso_options.geps = 10^(-3);
pso_options.EnStopHeurestic = 0;
pso_options.EnPostOptimisation = 1;
pso_options.EnElitism = 0;
pso_options.eliteQ = 0.3;
pso_options.pScout = 0.3;
pso_options.mSize = 1;%size of particles neighbourHood
pso_options.x0 = [];
pso_options.Nstep = 2;
pso_options.pop = halton_sequence_gen(Kl,Ku,pso_options.popSize);
pso_options.grad_en = 0;
pso_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
pso_options.displayOn = 1;

%%
sn_de_options.maxIter = 50;
sn_de_options.popSize = 30;
sn_de_options.maxStallIter = Inf;
sn_de_options.EnStopHeurestic = 0;
sn_de_options.F = 0.9;
sn_de_options.maxClusters = 3;%number of clusters
sn_de_options.reMaxStallIter = 3;%maximum number of restart stall iteration
sn_de_options.cr = 0.4;%set cross over rate
sn_de_options.cross_over_option = 'default';
sn_de_options.EnPostOptimisation = 1;
sn_de_options.displayOn = 0;
sn_de_options.geps = 10^(-3);
sn_de_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
solver.name = 'SN-DE-SQP';
%solver.solver = @SN_DE_SOLVEv2;
%solver.options = sn_de_options;
%%
ga_options.crossover = 'crossoversinglepoint';
ga_options.MaxGenerations = 50;
ga_options.MaxStallGenerations = Inf;
ga_options.mutation = 'mutationadaptfeasible';
ga_options.PopulationSize = 30;
ga_options.selection = 'selectionstochunif';
ga_options.HybridFcn = 'fmincon';%enable post-optimisation
GA_options.optim_opts = ga_options;
%%
cde_options.maxIter = 50;
cde_options.popSize = 30;
cde_options.maxStallIter = Inf;
cde_options.EnStopHeurestic = 0;
cde_options.F = 0.9;
cde_options.cr = 0.4;%set cross over rate
cde_options.cross_over_option = 'default';
cde_options.EnPostOptimisation = 1;
cde_options.geps = 10^(-3);
cde_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
cde_options.displayOn = 0;
%%
sqp_options.optim_opts = optimoptions(@fmincon,'Algorithm','sqp','Display','off');
%% Objective Function
fpid_objFunc = @(x)u_sfopid_obj_func(Gp,Hs,x,wb,wh,N,Nm,Tf);
pid_objFunc = @(x)u_spid_obj_func(Gp,Hs,x,Tf); 
%%
[K_fpid_pso,f_fpid_pso] = PSO_SOLVE(fpid_objFunc,Kl,Ku,pso_options)
%[K_pid_pso,f_pid_pso] = PSO_SOLVE(pid_objFunc,Kl,Ku,pso_options)

%[K_fpid_sqp,f_fpid_sqp] = sqp_solver(fpid_objFunc,Kl,Ku,sqp_options)
%[K_pid,f_pid_sqp] = sqp_solver(pid_objFunc,Kl,Ku,sqp_options)

[K_fpid_snde,f_fpid_snde] = SN_DE_SOLVEv2(fpid_objFunc,Kl,Ku,sn_de_options)
%[K_pid_snde,f_pid_snde] = SN_DE_SOLVEv2(pid_objFunc,Kl,Ku,sn_de_options)

[K_fpid_de,f_fpid_de] = DE_SOLVE(fpid_objFunc,Kl,Ku,cde_options)
%[K_pid_de,f_pid_de] = DE_SOLVE(pid_objFunc,Kl,Ku,cde_options)

[K_fpid_ga,f_fpid_ga] = ga_solver(fpid_objFunc,Kl,Ku,GA_options)
%[K_pid_ga,f_pid_ga] = ga_solver(pid_objFunc,Kl,Ku,GA_options)

% K = [1.2623 0.5531 0.2382 1.1827 1.2555];
% fpid_objFunc(K)
%K_opt;
%%
Gc_fpid_pso = FOPID(K_fpid_pso,wb,wh,N,Nm);
Ts_fpid_pso  = Gc_fpid_pso*Gp/(1+ Gc_fpid_pso*Gp*Hs);
% Gc_fpid_sqp = FOPID(K_fpid_sqp,wb,wh,N,Nm);
% Ts_fpid_sqp  = Gc_fpid_sqp*Gp/(1+ Gc_fpid_sqp*Gp*Hs);

Gc_fpid_snde = FOPID(K_fpid_snde,wb,wh,N,Nm);
Ts_fpid_snde  = Gc_fpid_snde*Gp/(1+ Gc_fpid_snde*Gp*Hs);

Gc_fpid_de = FOPID(K_fpid_de,wb,wh,N,Nm);
Ts_fpid_de  = Gc_fpid_de*Gp/(1+ Gc_fpid_de*Gp*Hs);

Gc_fpid_ga = FOPID(K_fpid_ga,wb,wh,N,Nm);
Ts_fpid_ga  = Gc_fpid_ga*Gp/(1+ Gc_fpid_ga*Gp*Hs);
%%
Gc_pid_de = PID(K_pid_de);
Ts_pid_de  = Gc_pid_de*Gp/(1+ Gc_pid_de*Gp*Hs);
Gc_pid_snde = PID(K_pid_snde);
Ts_pid_snde  = Gc_pid_snde*Gp/(1+ Gc_pid_snde*Gp*Hs);
Gc_pid_pso = PID(K_pid_pso);
Ts_pid_pso  = Gc_pid_pso*Gp/(1+ Gc_pid_pso*Gp*Hs);
Gc_pid_ga = PID(K_pid_ga);
Ts_pid_ga  = Gc_pid_ga*Gp/(1+ Gc_pid_ga*Gp*Hs);
% Gc_pid_sqp = PID(K_pid_sqp);
% Ts_pid_sqp  = Gc_pid_sqp*Gp/(1+ Gc_pid_sqp*Gp*Hs);
%%
% figure
% step(Gp)
% title('Open loop system step response')
dt = Tf/1000;

figure
[y_0,t_0]=step(Ts_o,0:dt:Tf);
[y_fpid_pso,t_fpid_pso]=step(Ts_fpid_pso,0:dt:Tf);
[y_fpid_snde,t_fpid_snde]=step(Ts_fpid_snde,0:dt:Tf);
[y_fpid_ga,t_fpid_ga]=step(Ts_fpid_ga,0:dt:Tf);
% [y_fpid_sqp,t_fpid_sqp]=step(Ts_fpid_sqp,0:dt:Tf);
[y_fpid_de,t_fpid_de]=step(Ts_fpid_de,0:dt:Tf);


% [y_pid_pso,t_pid_pso]=step(Ts_pid,0:dt:Tf);
% [y_pid_snde,t_pid_snde]=step(Ts_pid_snde,0:dt:Tf);
%subplot(2,1,1)
%plot(t_0,y_0,'r','DisplayName','No Controller')
hold on
plot(t_fpid_pso,y_fpid_pso,'r','DisplayName','PSO-FO-PID')
plot(t_fpid_snde,y_fpid_snde,'g','DisplayName','SNDE-FO-PID')
plot(t_fpid_ga,y_fpid_ga,'b','DisplayName','GA-FO-PID')
% plot(t_fpid_sqp,y_fpid_sqp,'m','DisplayName','SQP-FO-PID')
plot(t_fpid_de,y_fpid_de,'m','DisplayName','DE-FO-PID')
% plot(t_pid_snde,y_pid_snde,'c','DisplayName','SNDE-PID')
% plot(t_pid_pso,y_pid_pso,'b','DisplayName','PSO-PID')
title('Closed loop Performance: Model Regulation')
legend('show')
% subplot(2,1,2)
% plot(t_0,y_0,'r','DisplayName','No Controller')
% hold on
% plot(t_t,y_fpid,'g','DisplayName','FO-PID')
% title('Closed loop transfer function: No Controller')
% legend('show')

% title('Closed loop transfer function: PID Controller')
% subplot(3,1,3)
% step(Ts)
% title('Closed loop transfer function: FOPID Controller')


% p = 1.5;
%Ms = Oust_sPower(0.01,100,3,0.5,1)


%%
function fev = u_sfopid_obj_func(Gp,Hs,K,wb,wh,N,Nm,Tf)
  dt=Tf/100;
  tn = 0:dt:Tf;
  tn = tn';
  beta = 1;
  Gc = FOPID(K,wb,wh,N,Nm);
  Ts  = Gc*Gp/(1+ Gc*Gp*Hs);
  [y] = step(Ts,0:dt:Tf);
  
  itse = sum((tn.*((1-y).^2)));
  si = stepinfo(Ts);
  T_s = si.SettlingTime;
  T_r = si.RiseTime;
  M_p = si.Overshoot;
  
  if(isnan(T_s))
      T_s = Inf;
  end
  
  if(isnan(T_r))
      T_r = Inf;
  end
  
  if(isnan(M_p))
      M_p = 100;
  end    
      
  fev= exp(-beta)*(T_s+T_r) + (1-exp(-beta))*(itse+M_p);
end

%%
function fev = u_spid_obj_func(Gp,Hs,K,Tf)
  dt=Tf/100;
  Gc = PID(K);
  tn = 0:dt:Tf;
  tn = tn';
  Ts  = Gc*Gp/(1+ Gc*Gp*Hs);
  [y] = step(Ts,0:dt:Tf);
  beta = 1;
  
  itse = sum((tn.*((1-y).^2)));
  si = stepinfo(Ts);
  T_s = si.SettlingTime;
  T_r = si.RiseTime;
  M_p = si.Overshoot;
  
  if(isnan(T_s))
      T_s = Inf;
  end
  
  if(isnan(T_r))
      T_r = Inf;
  end
  
  if(isnan(M_p))
      M_p = 100;
  end    
      
  fev= exp(-beta)*(T_s+T_r) + (1-exp(-beta))*(itse+M_p);
end