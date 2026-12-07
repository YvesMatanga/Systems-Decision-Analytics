clc
clear all
close all
format long

%addpath('/Applications/MATLAB_R2019b.app/toolbox/matlab/general')
%% Data Collection Paper
% @article{ebrahimi2019parameters,
%   title={Parameters identification of PV solar cells and modules using flexible particle swarm optimization algorithm},
%   author={Ebrahimi, S Mohammadreza and Salahshour, Esmaeil and Malekzadeh, Milad and Gordillo, Francisco},
%   journal={Energy},
%   volume={179},
%   pages={358--372},
%   year={2019},
%   publisher={Elsevier}
% }
%%
xl = [0;0;00;0;1];
xu = [1;1;0.5;100;2];
Vm = [-0.2057;-0.1291;-0.0588;0.0057;0.0646;0.1185;0.1678;0.2132;0.2545;0.2924;0.3269;0.3585;0.3873;0.4137;0.4373;0.4590;0.4784;0.4960;0.5119;0.5265;0.5398;0.5521;0.5633;0.5736;0.5833;0.59];
Im = [0.764;0.762;0.7605;0.7605;0.76;0.759;0.757;0.757;0.7555;0.754;0.7505;0.7465;0.7385;0.728;0.7065;0.6755;0.632;0.573;0.499;0.413;0.3165;0.212;0.1035;-0.01;-0.123;-0.21];
T = 33;
%%
obj_func = @(x)p_obj_func(x,T,Vm,Im);
%% Algorithm Settings
pso_options.maxIter = 500;
pso_options.popSize = 30;
pso_options.wmax = 0.9;
pso_options.wmin = 0.4;
pso_options.cr = 2;
pso_options.sr = 2;
pso_options.displayOn = 0;
pso_options.maxStallIter = 20;
pso_options.maxScoutIter = 20;
pso_options.geps = 10^(-3);
pso_options.EnStopHeurestic = 0;
pso_options.EnPostOptimisation = 1;
pso_options.Nstep = 2;
pso_options.pop = halton_sequence_gen(xu,xl,pso_options.popSize);
pso_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
%%
ga_options.crossover = 'crossoversinglepoint';
ga_options.MaxGenerations = pso_options.maxIter;
ga_options.MaxStallGenerations = Inf;
ga_options.mutation = 'mutationadaptfeasible';
ga_options.PopulationSize = pso_options.popSize;
ga_options.selection = 'selectionstochunif';
ga_options.EnPostOptimisation = 1;
ga_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
GA_options.optim_opts = ga_options;
%%
cde_options.maxIter = pso_options.maxIter;
cde_options.popSize = pso_options.popSize;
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
sn_pso_options.maxIter = pso_options.maxIter;
sn_pso_options.popSize = pso_options.popSize;
sn_pso_options.wmax = 0.9;
sn_pso_options.wmin = 0.4;
sn_pso_options.w = 0.729;
sn_pso_options.cr = 2;
sn_pso_options.sr = 2;
sn_pso_options.maxStallIter = Inf;
sn_pso_options.reMaxStallIter = 10;%after 20 iterations restart swarm
sn_pso_options.maxScoutIter = 20;
sn_pso_options.geps = 10^(-3);
sn_pso_options.EnStopHeurestic = 0;
sn_pso_options.maxSwarmHeads = 8;
sn_pso_options.EnPostOptimisation = 1;
sn_pso_options.EnElitism = 0;
sn_pso_options.eliteQ = 0.3;
sn_pso_options.pScout = 0.3;
sn_pso_options.mSize = 3;%size of particles neighbourHood
sn_pso_options.x0 = [];
sn_pso_options.Nstep = 2;
sn_pso_options.pop = halton_sequence_gen(xl,xu,sn_pso_options.popSize);
sn_pso_options.grad_en = 0;
sn_pso_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
sn_pso_options.displayOn = 0;
%%
sqp_options.optim_opts = optimoptions(@fmincon,'Algorithm','sqp','Display','off');

xopt_sqp_bag = {};
xopt_pso_c_bag = {};
xopt_ga_c_bag = {};
xopt_de_c_bag = {};
xopt_snpso_c_bag = {};

fopt_sqp_av = [];
fopt_pso_c_av = [];
fopt_ga_c_av = [];
fopt_de_c_av = [];
fopt_snpso_c_av = [];

Nr = 50;
for i=1:Nr
tic
[xopt_sqp,fopt_sqp] = sqp_solver(obj_func,xl,xu,sqp_options)
toc
xopt_sqp_bag{end+1} = {xopt_sqp,fopt_sqp};
fopt_sqp_av(end+1) = fopt_sqp;
%%
tic
[xopt_pso_c,fopt_pso_c]  = PSO_SOLVE(obj_func,xl,xu,pso_options)
teps_pso_c = toc;
xopt_pso_c_bag{end+1} = {xopt_pso_c,fopt_pso_c};
fopt_pso_c_av(end+1) = fopt_pso_c;
%% Sequential Niching PSO
[xopt_snpso_c,fopt_snpso_c] = SN_PSO_SOLVE(obj_func,xl,xu,sn_pso_options)
xopt_snpso_c_bag{end+1} = {xopt_snpso_c,fopt_snpso_c};
fopt_snpso_c_av(end+1) = fopt_snpso_c;
%% GA
[xopt_ga_c,fopt_ga_c] = ga_solver(obj_func,xl,xu,GA_options)
xopt_ga_c_bag{end+1} = {xopt_ga_c,fopt_ga_c};
fopt_ga_c_av(end+1) = fopt_ga_c;
%%DE
[xopt_de_c,fopt_de_c] = DE_SOLVE(obj_func,xl,xu,cde_options)
xopt_de_c_bag{end+1} = {xopt_de_c,fopt_de_c};
fopt_de_c_av(end+1) = fopt_de_c;
end


%%
% clc
% xopt_sqp
% fopt_sqp
% xopt_pso_c
% fopt_pso_c
% xopt_snpso_c
% xopt_snpso_c
clc

fopt_sqp_av_c = mean(fopt_sqp_av)
std_sqp_c = std(fopt_sqp_av)

fopt_pso_c_av_c = mean(fopt_pso_c_av)
std_pso_c = std(fopt_pso_c_av)

fopt_ga_c_av_c = mean(fopt_ga_c_av)
std_ga_c = std(fopt_ga_c_av)

fopt_de_c_av_c = mean(fopt_de_c_av)
std_de_c = std(fopt_de_c_av)

fopt_snpso_c_av_c = mean(fopt_snpso_c_av)
std_snpso_c = std(fopt_snpso_c_av)

save('research_results_pv_system_identification_13_oct_2023.mat')
%%
% ticIn = clock;
% [xopt_pso_abb,fopt_pso_abb,algCost_pso_abb] = ABB_PSO_SOLVE(obj_func,xl,xu,options)
% ticOut = clock;
%%
%If = obj_func(infsup(xl,xu))
%%
function Ic = PV_model1_func(Iph,Io,Rs,Rsh,n,Il,Vl,T)
  k = 1.381*10^(-23);
  q = 1.6*10^(-19);
  Tk = T+273;
  Ic = Iph - Io*(exp(q*(Vl+Il*Rs)/(n*k*Tk))-1)- (Vl+Il*Rs)/Rsh;
end


function J = p_obj_func(x,T,Vm,Im)
  N = length(Im);
  J = 0;
  for i=1:N
      J = J + (Im(i) - PV_model1_func(x(1),x(2),x(3),x(4),x(5),Im(i),Vm(i),T)).^2;
  end
  %J = sqrt(J);
end