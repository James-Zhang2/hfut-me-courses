function [x,minf] = minNT(f,x0,var,eps)
%目标函数：f;
%初始点：x0;
%自变量向量var;
%精度：eps;
%目标函数取最小时的自变量值：x;
%目标函数最小值：minf;
format long;
if nargin == 3
eps = 1.0e-10;
end
tol = 1;
% x0 = transpose(x0);
gradf = jacobian(f,var); %梯度方向
jacf = jacobian(gradf,var); %雅克比矩阵 

while tol>eps
v = subs(gradf,var,x0);%将符号表达式gradf中的变量var替换为具体的值x0，并将结果赋值给变量v,即求x0点梯度
tol = norm(v);
pv = subs(jacf,var,x0);%即求x0点的雅可比矩阵
p = -inv(pv)*transpose(v); %确定搜索方向：牛顿方向
p = double(p);
x1 = transpose(x0) + p;
x0 = transpose(x1);
end
x = transpose(x1);
minf = subs(f,var,x);
disp(x);
disp(vpa(minf,3));
format short;