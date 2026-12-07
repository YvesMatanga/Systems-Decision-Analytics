%% List of fixed time optimal control test problems
test_problems = [];
%% CSTR problem
test_problem_n1.sys = @(x,u)(cstr_problem(x,u));
test_problem_n1.hFunc =  @(x,u)(0);
test_problem_n1.gFunc = @(x,u)(x(1)^2 + x(2)^2 + 0.1*u(1)^2);
test_problem_n1.x0 = [0.09;0.09];
test_problem_n1.Tf = 0.78;
test_problem_n1.N = 13;
test_problem_n1.uBounds = [0 5];
test_problem_n1.JOpt = 0.133094;
test_problems{end+1} = test_problem_n1;
%% Low_Thrust_rendez_vs
test_problem_n2.sys = @(x,u)(low_thrust_problem(x,u));
test_problem_n2.hFunc =  @(x,u)(25*x(1)^2 + 15*x(2)^2 + 10*x(3)^2 + 10*x(4)^2);%(0.5*x'*diag([25 15 10 10])*x);
test_problem_n2.gFunc = @(x,u)(u(1)^2+u(2)^2);
test_problem_n2.x0 = [0.2;0.2;0.1;0.1];
test_problem_n2.Tf = 1;
test_problem_n2.N = 20;
test_problem_n2.uBounds = [-1.5 2.5;-2.5 0.5];
test_problem_n2.JOpt = 1.02;
test_problems{end+1} = test_problem_n2;
%% Isothermal Ctsr
test_problem_n3.sys = @(x,u)(icstr_problem(x,u));
test_problem_n3.hFunc =  @(x,u)(-x(8));%(0.5*x'*diag([25 15 10 10])*x);
test_problem_n3.gFunc = @(x,u)(0);
test_problem_n3.x0 = [0.1883 0.2507 0.0467 0.0899 0.1804 0.1394 0.1046 0]';
test_problem_n3.Tf = 0.2;
test_problem_n3.N = 25;%50
test_problem_n3.uBounds = [0 20;0 6;0 4];
test_problem_n3.JOpt = 20.05;
test_problems{end+1} = test_problem_n3;
%% Fed-batch reactor
test_problem_n4.sys = @(x,u)(fed_batch_problem(x,u));
test_problem_n4.hFunc =  @(x,u)(-x(1)*x(5));%(0.5*x'*diag([25 15 10 10])*x);
test_problem_n4.gFunc = @(x,u)(0);
test_problem_n4.x0 = [0 0 1 5 1]';
test_problem_n4.Tf = 15;
test_problem_n4.N = 25;
test_problem_n4.uBounds = [0 10];
test_problem_n4.JOpt = 32.82103;
test_problems{end+1} = test_problem_n4;
%% Bifunctional catalyst blend OCP
test_problem_n5.sys = @(x,u)(bc_problem(x,u));
test_problem_n5.hFunc =  @(x,u)(-x(7)*10^3);%(0.5*x'*diag([25 15 10 10])*x);
test_problem_n5.gFunc = @(x,u)(0);
test_problem_n5.x0 = [1 0 0 0 0 0 0]';
test_problem_n5.Tf = 2000;
test_problem_n5.N = 10;
test_problem_n5.uBounds = [0.6 0.9];
test_problem_n5.JOpt = 10.0941;
test_problems{end+1} = test_problem_n5;
%% Free floating robot problem
test_problem_n6.sys = @(x,u)(frobot_problem(x,u));
test_problem_n6.hFunc =  @(x,u)((x(1)-4)^2 + x(2)^2 + (x(3)-4)^2 + x(4)^2 + x(5)^2 + x(6)^2);
test_problem_n6.gFunc = @(x,u)(0.5*(u(1)^2 + u(2)^2 + u(3)^2 + u(4)^2));
test_problem_n6.x0 = [0 0 0 0 0 0]';
test_problem_n6.Tf = 5;
test_problem_n6.N = 10;
test_problem_n6.uBounds = [-8 8;-8 8;-8 8;-8 8];
test_problem_n6.JOpt = 10.0941;
test_problems{end+1} = test_problem_n6;
%%
% test_problem_n1.sys = @(x,u)(sopt_problem(x,u));
% test_problem_n1.hFunc =  @(x,u)(x(5));
% test_problem_n1.gFunc = @(x,u)(0);
% test_problem_n1.x0 = [0;-1;-sqrt(5);0;0];
% test_problem_n1.Tf = 1;
% test_problem_n1.N = 1;
% test_problem_n1.uBounds = [-4 10];
% test_problems{end+1} = test_problem_n1;
% %%
% test_problem_n2.sys = @(x,u)(oil_shale_problem(x,u));
% test_problem_n2.hFunc =  @(x,u)(-x(2));
% test_problem_n2.gFunc = @(x,u)(0);
% test_problem_n2.x0 = [1;0];
% test_problem_n2.Tf = 10;
% test_problem_n2.N = 15;
% test_problem_n2.uBounds = [698.15/748.15 1];
% test_problems{end+1} = test_problem_n2;
%%
% test_problem_n3.sys = @(x,u)(denbigh_problem(x,u));
% test_problem_n3.hFunc =  @(x,u)(x(2));
% test_problem_n3.gFunc = @(x,u)(0);
% test_problem_n3.x0 = [1;0];
% test_problem_n3.Tf = 10;
% test_problem_n3.N = 15;
% test_problem_n3.uBounds = [298 423];
% test_problems{end+1} = test_problem_n3;

%%
% test_problem_n1.sys = @(x,u)(test_problem(x,u));
% test_problem_n1.hFunc =  @(x,u)(x(2));
% test_problem_n1.gFunc = @(x,u)(0);
% test_problem_n1.x0 = [0;0];
% test_problem_n1.Tf = 1;
% test_problem_n1.N = 1;
% test_problem_n1.uBounds = [-4 10];
% test_problems{end+1} = test_problem_n1;
%%
function dx = cstr_problem(x,u)
  dx = [-(2+u(1))*(x(1)+0.25) + (x(2) +0.5)*exp(25*x(1)/(x(1)+2));...
       0.5-x(2)-(x(2)+0.5)*exp(25*x(1)/(x(1)+2))];      
end

function dx = low_thrust_problem(x,u)
  r = sqrt((x(1)+1)^2+x(2)^2);  
  dx = [x(3);...
        x(4);...
        2*x(4)-(1+x(1))*(1/r^3-1)+u(1);...
        -2*x(3)-x(2)*(1/r^3-1)+u(2)];
end

function dx = icstr_problem(x,u)
  q1 = 6;
  q = q1+u(1) + u(2);
  dx1 = q1-q*x(1)-17.6*x(1)*x(2)-23*x(1)*x(6)*u(3);
  dx2 = u(1)-q*x(2)-17.6*x(1)*x(2)-146*x(2)*x(3);
  dx3 = u(2)-q*x(3)-73*x(2)*x(3);
  dx4 = -q*x(4)+35.2*x(1)*x(2)-51.3*x(4)*x(5);
  dx5 = -q*x(5)+219*x(2)*x(3)-51.3*x(4)*x(5);
  dx6 = -q*x(6)+102.6*x(4)*x(5)-23*x(1)*x(6)*u(3);
  dx7 = -q*x(7)+46*x(1)*x(6)*u(3);
  dx8 = 5.8*(q*x(1)-q1)-3.7*u(1)-4.1*u(2)+q*(23*x(4)+11*x(5)+28*x(6)+35*x(7))-5*u(3)^2-0.099;  
  dx =[dx1;dx2;dx3;dx4;dx5;dx6;dx7;dx8];
end


function dx = fed_batch_problem(x,u)
  g3 = 21.87*x(4)/((x(4)+0.4)*(x(4)+62.5));
  g2 = x(4)*exp(-5*x(4))/(0.1+x(4));
  g1 = 4.75*g3/(0.12+g3);
  
  dx1 = g1*(x(2)-x(1))-u(1)*x(1)/x(5);
  dx2 = g2*x(3)-u(1)*x(2)/x(5);
  dx3 = g3*x(3)-u(1)*x(3)/x(5);
  dx4 = -7.3*g3*x(3) + u(1)*(20-x(4))/x(5);
  dx5 = u(1);
  dx = [dx1;dx2;dx3;dx4;dx5];
end


function dx = goddard_problem(x,u)
  G = 1/(x(1)^2);
  dx1 = u(1)-0.5*(x(2)^2)*Cd*S*exp(-b*x(1)) -x(3)/(x(2)^2)-x(3)*G*x(2);
  dx2 = x(1);
  dx3 = -u(1)/c;  
  dx = [dx1;dx2;dx3];
end

function dx = sopt_problem(x,u)
  dx = [x(2);...
      -x(3)*u(1) + 16*x(4)-8;...
      u(1);...
      1;...
      x(1).^2 + x(2).^2 + 0.0005*(x(2)+16*x(4)-8-0.1*x(3)*u(1).^2).^2];      
end

% function dx = oil_shale_problem(x,u)
%    lna = [8.86;24.25;23.67;18.75;20.7];
%    a = exp(lna);
%    biR = [10215.4;18820.5;17008.9;14190.8;15599.8];
%    k = a.*exp(-u(1)*biR);
%    
%    dx = [-k(1)*x(1)-(k(3)+k(4)+k(5))*x(1)*x(2);...
%         k(1)*x(1)-k(2)*x(2)+k(3)*x(1)*x(2)];
% end
% 
% function dx = denbigh_problem(x,u)
%    k = [4000*exp(-2500/u(1));...
%         4000*exp(-5000/u(1))];    
%    dx = [k(1)*x(1).^2;...
%          k(1)*x(1).^2-k(2)*x(2)];
% end

function dx = bc_problem(x,u)
  c = [0.2918487*10^(-2) -0.8045787*10^(-2) 0.6749947*10^(-2) -0.1416647*10^(-2);...
      0.9509977*10^1 -0.3500994*10^2 0.4283329*10^2 -0.1733333*10^2;...
      0.2682093*10^2 -0.9556079*10^2 0.1130398*10^3 -0.4429997*10^2;...
      0.2087241*10^3 -0.7198052*10^3 0.8277466*10^3 -0.3166655*10^3;...
      0.1350005*10^1 -0.6850027*10^1 0.1216671*10^2 -0.6666689*10^1;...
      0.1921995*10^(-1) -0.7945320*10^(-1) 0.1105666 -0.5033333*10^(-1);...
      0.1323596 -0.4696255 0.5539323 -0.2166664;...
      0.7339981*10^1 -0.2527328*10^2 0.2993329*10^2 -0.1199999*10^2;...
      -0.3950534 0.1679353*10^1 -0.1777829*10^1 0.4974987;...
      -0.2504665*10^-4 0.1005854*10^(-1) -0.1986696*10^(-1) 0.9833470*10^(-2)];
  
  k = zeros(10,1);
  for i=1:10
      k(i) = c(i,1)+c(i,2)*u(1)+c(i,3)*u(1)^2+c(i,4)*u(1)^3;
  end  
  dx1 = -k(1)*x(1);
  dx2 = k(1)*x(1) -(k(2)+k(3))*x(2)+k(4)*x(5);
  dx3 = k(2)*x(2);
  dx4 = -k(6)*x(4)+k(5)*x(5);
  dx5 = k(3)*x(2)+k(6)*x(4)-(k(4)+k(5)+k(8)+k(9))*x(5)+k(7)*x(6)+k(10)*x(7);
  dx6 = k(8)*x(5)-k(7)*x(6);
  dx7 = k(9)*x(5)-k(10)*x(7);  
  dx = [dx1;dx2;dx3;dx4;dx5;dx6;dx7];
end

function dx = frobot_problem(x,u)
 M = 10;
 D = 5;
 I = 12;
 Le = 5;
 dx1 = x(2);
 dx2 = ((u(1)+u(3))*cos(x(5))-(u(2)+u(4))*sin(x(5)))/M;
 dx3 = x(4);
 dx4 = ((u(1)+u(3))*sin(x(5))+(u(2)+u(4))*cos(x(5)))/M;
 dx5 = x(6);
 dx6 = ((u(1)+u(3))*D -(u(2)+u(4))*Le)/I; 
 dx = [dx1;dx2;dx3;dx4;dx5;dx6];
end

function y = satellite_control_problem(x,u)
    I1 = 10^6;I2 = 833333;I3 = 916667;
    T1s = 550;T2s = 50;T3s = 550;
    y = [0.5*(x(5)*x(4) - x(6)*x(3) + x(7)*x(2));...
        0.5*(x(5)*x(3) + x(6)*x(4) - x(7)*x(1));...
        0.5*(-x(5)*x(2) + x(6)*x(1) + x(7)*x(4));...
        -0.5*(x(5)*x(1) + x(6)*x(2) + x(7)*x(3));...
        (I2-I3)*x(6)*x(7)/I1 + T1s*u(1)/I1;...
        (I3-I1)*x(7)*x(5)/I2 + T2s*u(2)/I2;...
        (I1-I2)*x(5)*x(6)/I3 + T3s*u(3)/I3];
end