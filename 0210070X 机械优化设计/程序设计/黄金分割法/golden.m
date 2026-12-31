f=@(x)(x-2).*(x-2)+3;
a=0;
b=10;
lambda=(sqrt(5)-1)/2;         %给r赋值为0.618
Theta_error=0.0001;      %收敛精度
a1=b-lambda*(b-a);
a2=a+lambda*(b-a);
y1=feval(f,a1);
y2=feval(f,a2);
stepNum=0;      %迭代次数初始化
x=a:0.001:b;
y=(x-2).*(x-2)+3;
plot(x,y);      %绘制函数图像
hold on
while abs((b-a)/b)>=Theta_error || abs((y2-y1)/y2)>=Theta_error
    stepNum=stepNum+1;
    if y1>=y2
        a=a1;
        a1=a2;
        y1=y2;
        a2=a+lambda*(b-a);
        y2=feval(f,a2);
    else
        b=a2;
        a2=a1;
        y2=y1;
        a1=b-lambda*(b-a);
        y1=feval(f,a1);
    end
end
x_opt=(a+b)/2;
y_opt=feval(f,x_opt);
plot(x_opt,y_opt,'r*');      %在函数图像上标出极小值点
fprintf('经过%d次迭代得到极小值点%d,极小值为%d',stepNum,x_opt,y_opt);

