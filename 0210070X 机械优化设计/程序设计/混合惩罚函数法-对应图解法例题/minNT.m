 function [x,minf] = minNT(f,x0,var,eps)
%目标函数：f;
%初始点：x0;
%自变量向量var;
%精度：eps;
%目标函数取最小时的自变量值：x;
%目标函数最小值：minf;
format long;
if nargin == 3
    eps = 1.0e-6;
end
tol = 1;
% x0 = transpose(x0);
gradf = jacobian(f,var);          %梯度方向
jacf = jacobian(gradf,var);       %雅克比矩阵       

while tol>eps
    v  = subs(gradf,var,x0);
    tol = norm(v);
    pv = subs(jacf,var,x0);
    p = -inv(pv)*transpose(v);   %搜索方向
    p = double(p);
    x1 = transpose(x0) + p;
    x0 = transpose(x1);
end
x = transpose(x1);
minf = subs(f,var,x);
disp(x);
disp(vpa(minf,3));

format short;