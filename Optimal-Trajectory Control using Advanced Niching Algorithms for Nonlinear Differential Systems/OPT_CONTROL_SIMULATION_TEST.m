clc
close all
clear all
%% CONFIGURATION
META_HEURISTIC_OPT_CONTROL_TEST_PROBLEMS
OPT_CONTROL_SOLVERS
nTestFunc = [3:6];
NTestFunc = length(nTestFunc);
NSolver = length(solver_list);
Nr = 11;
%% Computing
for r=1:Nr
    for i=1:NSolver
       solver = solver_list{i};
       solver_perf = cell(NTestFunc,1);
       for n=1:NTestFunc
            test_problem = test_problems{nTestFunc(n)};
            sys = test_problem.sys;
            hFunc = test_problem.hFunc;
            gFunc = test_problem.gFunc;
            x0 = test_problem.x0;
            Tf = test_problem.Tf;
            N = test_problem.N;
            uBounds = test_problem.uBounds;
            Nu = size(uBounds,1);
            
            [u_opt,j_opt,alg_cost] = solver.solver(sys,hFunc,gFunc,x0,Tf,N,uBounds,solver.options);
            [JOpt2,x_opt] = ode_compute_Ju(sys,hFunc,gFunc,x0,reshape(u_opt,[Nu,N]),Tf,N)

            func_data = [];
            func_data.teps = alg_cost.teps;
            func_data.u_opt = u_opt;
            func_data.x_opt = x_opt;
            func_data.j_opt = j_opt;
            func_data.alg_cost = alg_cost;
            solver_perf{n} = func_data;
       end    
       solver_perfs{i,r} = solver_perf;
    end
end
 %% Save
str_ = ['db/sys_hybrid_intbb_compare_result_',datestr(datetime('now')),'.mat'];
str_ = strrep(str_,' ','_');
str_ = strrep(str_,':','_')
save(str_)

fileID = fopen("hybrid_temp.txt","w");
fprintf(fileID,"%s",str_(4:end));
fclose(fileID);
%%
clc
clear all
close all
% fileID = fopen("hybrid_temp.txt","r")
% str_ = fscanf(fileID,"%s")
% fclose(fileID);
str_='sys_hybrid_intbb_compare_result_24-Jul-2022_08_48_48.mat';
load(str_)
DATA_OPT_CONTROL_SIMULATION_RESULTS