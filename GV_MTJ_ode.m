clear all;
close all;

h=0;
theta_0=0.01;
h_p=5;
psi=0;
pxi=0;
angle_0=[1e-1,0];
tau=0:0.01:25;
G_0 = 0.05e-3;
G_si = 0.01e-3;
P_1 = 0.9;
P_2 = 0.9;
h_s1 = [0,-0.35,-0.70];
alpha1 = [0.1,0.1,0.1];

for x = 1:3
        h_s = h_s1(x);
        alpha = alpha1(x);
        equation=@(t,angle)[-alpha*sin(angle(1))*cos(angle(1))-h_p*((sin(angle(2))+alpha*cos(angle(1))*cos(angle(2)))*sin(angle(1))*cos(angle(2)))-h*(cos(angle(2))*sin(psi)+alpha*(sin(angle(1))*cos(psi)-cos(angle(1))*sin(angle(2))*sin(psi)))+h_s*(alpha*cos(angle(2))*sin(pxi)+sin(angle(2))*sin(pxi)*cos(angle(1))-cos(pxi)*sin(angle(1))),
-cos(angle(1))-h_p*((cos(angle(2))*cos(angle(1))-alpha*sin(angle(2)))*cos(angle(2)))-h*((sin(angle(1))*cos(psi)-cos(angle(1))*sin(angle(2))*sin(psi)-alpha*cos(angle(2))*sin(psi))/sin(angle(1)))+h_s*((cos(angle(2))*sin(psi)-alpha*sin(angle(2))*sin(psi)*cos(angle(1)))/sin(angle(1))+alpha*cos(angle(2)))];

         [t,angle]=ode45(equation, tau, angle_0);

         theta_c=angle(:,1);
         phi_c=angle(:,2);
         theta=theta_c;
         phi=phi_c;

mz=cos(theta);
mx=sin(theta).*cos(phi);
my=sin(theta).*sin(phi);
ax.ColorOrder = [1 0 0; 0 1 0; 0 0 1; 0 0 0];
        pt(x)=plot(t,mz);
        hold on
%         plot(t,mx);
%         hold on
        
%        pt(x)= plot3(mx,my,mz);
%         hold on
end   
hold off
legend('hs=0,alpha=0.1','hs=-0.35,alpha=0.1','hs=-0.70,alpha=0.1');
set(pt(1),'Color','k','LineStyle','-');
set(pt(2),'Color','b','LineStyle','-.');
set(pt(3),'Color','r','LineStyle','--');
legend boxoff;
xlabel('\bf\tau');
ylabel('\bf M_{x}')
f= (3*(mz +1))/2 + (1*(mz-1))/2;
G = G_0*exp((h_s/f).*(h_s/f)).*(1+mz*P_1*P_2)+G_si;
R = 1./G;
plot(tau,R);