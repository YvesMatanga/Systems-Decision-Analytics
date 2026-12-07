%%
solver_list = [];
%% INTBB-SOLVER
% solver = [];
% solver.name = 'PSO-IA-BB';
% solver.options.maxIter = Inf;
% solver.options.ub_solver = @pso_solver;
% solver.options.search = 'bfs';
% solver.options.branching = 'nearSq';
% solver.options.eps = 10^(-3);
% solver.solver = @DSYS_INTBB_GLOBAL_SOLVE;
% %--------------------------------
% bb_pso_options.maxIter = 30;
% bb_pso_options.popSize = 30;
% bb_pso_options.wmax = 0.9;
% bb_pso_options.wmin = 0.4;
% bb_pso_options.cr = 2;
% bb_pso_options.sr = 2;
% bb_pso_options.maxStallIter = 20;
% bb_pso_options.maxScoutIter = 20;
% bb_pso_options.geps = 10^(-3);
% bb_pso_options.EnStopHeurestic = 0;
% bb_pso_options.EnPostOptimisation = 1;
% bb_pso_options.EnElitism = 0;
% bb_pso_options.eliteQ = 0.3;
% bb_pso_options.x0 = [];
% bb_pso_options.Nstep = 2;
% bb_pso_options.pop = [];
% bb_pso_options.grad_en = 0;
% bb_pso_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
% %-----------------------------------
% solver.options.ub_solver_options = bb_pso_options;
% %---------------------------------------
% %interval analysis options
% reach_options.alg = 'lin';
% reach_options.tensorOrder = 2;%default:2
% reach_options.zonotopeOrder = 10;
% reach_options.taylorTerms = 5;
% %-----------------------------
% solver.options.reach_options = reach_options;
% solver_list{end+1} = solver;
%% SN_DE_SOLVER
solver = [];
sn_de_options.maxIter = 300;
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
solver.solver = @sys_sn_de_solver;
solver.options = sn_de_options;
solver_list{end+1} = solver;
 %% PSO SOLVER
solver = [];
pso_options.maxIter = 300;
pso_options.popSize = 30;
pso_options.wmax = 0.9;
pso_options.wmin = 0.4;
pso_options.cr = 2;
pso_options.sr = 2;
pso_options.maxStallIter = 20;
pso_options.maxScoutIter = 20;
pso_options.geps = 10^(-3);
pso_options.EnStopHeurestic = 0;
pso_options.EnPostOptimisation = 1;
pso_options.EnElitism = 0;
pso_options.eliteQ = 0.3;
pso_options.x0 = [];
pso_options.Nstep = 2;
pso_options.pop = [];
pso_options.grad_en = 0;
pso_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');

solver.name = 'PSO-SQP';
solver.solver = @sys_pso_solver;
solver.options = pso_options;
solver_list{end+1} = solver;
%% GA SOLVER
solver = [];
ga_options.crossover = 'crossoversinglepoint';
ga_options.MaxGenerations = 300;
ga_options.MaxStallGenerations = Inf;
ga_options.mutation = 'mutationadaptfeasible';
ga_options.PopulationSize = 30;
ga_options.selection = 'selectionstochunif';
ga_options.HybridFcn = 'fmincon';%enable post-optimisation

solver.name = 'GA-SQP';
solver.solver = @sys_ga_solver;
solver.options = ga_options;
solver_list{end+1} = solver;
%% DE SOLVER
solver = [];
de_options.maxIter = 300;
de_options.popSize = 30;
de_options.maxStallIter = Inf;
de_options.EnStopHeurestic = 0;
de_options.F = 0.9;
de_options.cr = 0.4;%set cross over rate
de_options.cross_over_option = 'default';
de_options.EnPostOptimisation = 1;
de_options.geps = 10^(-3);
de_options.post_opts =  optimoptions(@fmincon,'Algorithm','sqp','Display','off');
solver.name = 'DE-SQP';
solver.solver = @sys_de_solver;
solver.options = de_options;
solver_list{end+1} = solver;
%% SQP Solver
% solver = [];
% solver.name = 'SQP';
% solver.solver = @sys_sqp_solver;
% solver.options = optimoptions(@fmincon,'Algorithm','sqp','Display','off');
% solver_list{end+1} = solver;

 %% SQP Solver
solver = [];
solver.name = 'SQP';
solver.solver = @sys_sqp_solver;
solver.options = optimoptions(@fmincon,'Algorithm','sqp','Display','off');
solver_list{end+1} = solver;
%% Auxiliaries
function [u_opt,j_opt,alg_cost] = sys_pso_solver(sys,hFunc,gFunc,x0,Tf,N,uBounds,options)
    disp('PSO Solver start...')
    tStart = clock();
    Nu = size(uBounds,1);
    ul = reshape(uBounds(:,1)*ones(1,N),[Nu*N,1]);
    uu = reshape(uBounds(:,2)*ones(1,N),[Nu*N,1]);
    ub_cost_func = @(u)(ode_compute_Ju(sys,hFunc,gFunc,x0,reshape(u,[Nu,N]),Tf,N));
    [uopt,Jopt] = pso_solver(ub_cost_func,ul,uu,options);
    u_opt = reshape(uopt,[Nu N]);
    j_opt = Jopt;
    tStop = clock();
    teps = etime(tStop,tStart);
    alg_cost.teps = teps;
    disp('PSO Solver completed...')
end

function [u_opt,j_opt,alg_cost] = sys_de_solver(sys,hFunc,gFunc,x0,Tf,N,uBounds,options)
    disp('DE Solver start...')
    tStart = clock();
    Nu = size(uBounds,1);
    ul = reshape(uBounds(:,1)*ones(1,N),[Nu*N,1]);
    uu = reshape(uBounds(:,2)*ones(1,N),[Nu*N,1]);
    ub_cost_func = @(u)(ode_compute_Ju(sys,hFunc,gFunc,x0,reshape(u,[Nu,N]),Tf,N));
    [uopt,Jopt] = de_solver(ub_cost_func,ul,uu,options);
    u_opt = reshape(uopt,[Nu N]);
    j_opt = Jopt;
    tStop = clock();
    teps = etime(tStop,tStart);
    alg_cost.teps = teps;
    disp('DE Solver completed...')
end

function [u_opt,j_opt,alg_cost] = sys_sn_de_solver(sys,hFunc,gFunc,x0,Tf,N,uBounds,options)
    disp('DE Solver start...')
    tStart = clock();
    Nu = size(uBounds,1);
    ul = reshape(uBounds(:,1)*ones(1,N),[Nu*N,1]);
    uu = reshape(uBounds(:,2)*ones(1,N),[Nu*N,1]);
    ub_cost_func = @(u)(ode_compute_Ju(sys,hFunc,gFunc,x0,reshape(u,[Nu,N]),Tf,N));
    [uopt,Jopt] = SN_DE_SOLVEv2(ub_cost_func,ul,uu,options);
    u_opt = reshape(uopt,[Nu N]);
    j_opt = Jopt;
    tStop = clock();
    teps = etime(tStop,tStart);
    alg_cost.teps = teps;
    disp('DE Solver completed...')
end


function [u_opt,j_opt,alg_cost] = sys_ga_solver(sys,hFunc,gFunc,x0,Tf,N,uBounds,options)
    disp('GA Solver start...')
    tStart = clock();
    Nu = size(uBounds,1);
    ul = reshape(uBounds(:,1)*ones(1,N),[Nu*N,1]);
    uu = reshape(uBounds(:,2)*ones(1,N),[Nu*N,1]);
    ub_cost_func = @(u)(ode_compute_Ju(sys,hFunc,gFunc,x0,reshape(u,[Nu,N]),Tf,N));
    
    ga_opt = optimoptions('ga','Display','off','CrossoverFcn',options.crossover,...
        'HybridFcn',options.HybridFcn,'MaxGenerations',options.MaxGenerations,...
        'MaxStallGenerations',options.MaxStallGenerations,'MutationFcn',options.mutation...
        ,'PopulationSize',options.PopulationSize,'SelectionFcn',options.selection);
    
    [uopt,Jopt] = ga(ub_cost_func,Nu*N,[],[],[],[],ul,uu,[],ga_opt);
    u_opt = reshape(uopt,[Nu N]);
    j_opt = Jopt;
    tStop = clock();
    teps = etime(tStop,tStart);
    alg_cost.teps = teps;
    disp('GA Solver completed...')
end

function [u_opt,j_opt,alg_cost] = sys_sqp_solver(sys,hFunc,gFunc,x0,Tf,N,uBounds,options)
    disp('SQP Solver start...')
    tStart = clock();
    Nu = size(uBounds,1);
    ul = reshape(uBounds(:,1)*ones(1,N),[Nu*N,1]);
    uu = reshape(uBounds(:,2)*ones(1,N),[Nu*N,1]);
    ub_cost_func = @(u)(ode_compute_Ju(sys,hFunc,gFunc,x0,reshape(u,[Nu,N]),Tf,N));
    u0 = (uu-ul).*rand(Nu*N,1) + ul;    
    [uopt,Jopt] = fmincon(ub_cost_func,u0,[],[],[],[],ul,uu,[],options);    
    u_opt = reshape(uopt,[Nu N]);
    j_opt = Jopt;
    tStop = clock();
    teps = etime(tStop,tStart);
    alg_cost.teps = teps;
    disp('SQP Solver completed...')
end