%This script list the solve  rs that will be used 
%the optimisation test problems in view
%it will comprise:
%    - the solver name
%    - options
solver_list = [];
%% GA SOLVER
solver = [];
ga_options.crossover = 'crossoversinglepoint';
ga_options.MaxGenerations = 200;
ga_options.MaxStallGenerations = Inf;
ga_options.mutation = 'mutationadaptfeasible';
ga_options.PopulationSize = 30;
ga_options.selection = 'selectionstochunif';
ga_options.HybridFcn = 'fmincon';%enable post-optimisation
solver.name = 'GA-SQP';
solver.solver = @ga_solver;
solver.options.optim_opts = ga_options;
solver_list{end+1} = solver;
%% DE SOLVER
solver = [];
cde_options.maxIter = 200;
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
solver.name = 'DE-SQP';
solver.solver = @DE_SOLVE;
solver.options = cde_options;
solver_list{end+1} = solver;
%%
solver = [];
pso_options.maxIter = 200;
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
pso_options.x0 = [];
pso_options.Nstep = 2;
pso_options.grad_en = 0;
pso_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
pso_options.displayOn = 0;
solver.name = 'PSO-SQP';
solver.solver = @PSO_SOLVE;
solver.options = pso_options;
solver_list{end+1} = solver;
%%
solver = [];
sn_de_options.maxIter = 200;
sn_de_options.popSize = 30;
sn_de_options.maxStallIter = Inf;
sn_de_options.EnStopHeurestic = 0;
sn_de_options.F = 0.9;
sn_de_options.maxClusters = 8;%number of clusters
sn_de_options.reMaxStallIter = 3;%maximum number of restart stall iteration
sn_de_options.cr = 0.4;%set cross over rate
sn_de_options.cross_over_option = 'default';
sn_de_options.EnPostOptimisation = 1;
sn_de_options.displayOn = 0;
sn_de_options.geps = 10^(-3);
sn_de_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
solver.name = 'SN-DE-SQP';
solver.solver = @SN_DE_SOLVEv2;
solver.options = sn_de_options;
solver_list{end+1} = solver;
%% SQP Solver
solver = [];
solver.name = 'SQP';
solver.solver = @sqp_solver;
solver.options.optim_opts = optimoptions(@fmincon,'Algorithm','sqp','Display','off');
solver_list{end+1} = solver;