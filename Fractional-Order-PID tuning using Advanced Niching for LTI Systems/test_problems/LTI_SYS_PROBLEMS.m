%% List of fixed time optimal control test problems
test_problems = [];
%% 
test_problem_n1.Gp = zpk([],[-1 -2.5 -10],250);
test_problem_n1.Hs = zpk([],[-100],100);
test_problem_n1.Kl = [0;0;0;0;0];
test_problem_n1.Ku = [3;1;1;2;2];
test_problem_n1.wb = 0.001;
test_problem_n1.wh = 1000;
test_problem_n1.N = 2;
test_problem_n1.Nm = 100;
test_problem_n1.Tf = 10;
test_problems{end+1} = test_problem_n1;
%%