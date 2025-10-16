%%LU
%%Cofficient Matrix
%%B=Right side Vector
A=[1 -1 -1; 2 -3 4; -1 2 -2;];
B=[4;-5;3;];
Aug=[A,B];
%%First elimination
Aug(3,:)=Aug(3,:)+Aug(1,:);
Aug(2,:)=Aug(2,:)-2*Aug(1,:);
%%Second Elimination
Aug(3,:)=Aug(3,:)+Aug(2,:);
U=Aug(:,1:3);
L=[1 0 0; 2 1 0; -1 -1 1;];
l=inv(L);
Y=l*B;
u=inv(U);
X=u*Y;
