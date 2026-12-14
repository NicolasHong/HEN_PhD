$Ontext
minimum TAC
$Offtext
SETS
     i     expanded source (include freshwater)                                /1*16/
     j     expanded demand (include wastewater)                                /1*16/
     k     number of heat exchangers                                           /1*3/;

scalars
MQ    minimum utility comsumption
MW    minimum freshwater comsumption
KK    heat transfer coefficient /0.5/
cp    heat capacity of water /4.2/;
parameters

mm(j) mass load of each operation
/
1 1
2 2
3 4
4 4.5
5 0.5
6 2
7 2.25
8 1.5
9 1
10 1.8
11 1
12 1.2
13 6
14 0.3
15 0.8
16 0
/
cout(i) limited outlet concentration of each operation
/
1 100
2 100
3 200
4 300
5 100
6 400
7 300
8 250
9 350
10 380
11 350
12 400
13 200
14 400
15 380
16 0
/
cjin(j) limited inlet concentration of each operation
/
1 0
2 0
3 0
4 0
5 0
6 250
7 150
8 200
9 300
10 350
11 300
12 350
13 0
14 380
15 350
16 1000
/
cjout(j) limited outlet concentration of each operation
/
1 100
2 100
3 200
4 300
5 100
6 400
7 300
8 250
9 350
10 380
11 350
12 400
13 200
14 400
15 380
16 0
/
td(j)   inlet teperature requirement of each operation
/
1 50
2 80
3 110
4 90
5 100
6 70
7 100
8 120
9 80
10 95
11 110
12 95
13 100
14 100
15 60
16 40
/
ts(i)   outlet teperature requirement of each operation
/
1 50
2 80
3 110
4 90
5 100
6 70
7 100
8 120
9 80
10 95
11 110
12 95
13 100
14 100
15 60
16 30
/
;
binary variable
zhu(j)     existence of heater
z(k)       existence of heat exchangers;


VARIAble
      fi(i)        outlet flowrate of each operation
      fj(j)        inlet flowrate of each operation
      sd(i,j)      flowrate from source i to demand j
      sk(i,k)      flowrate from source i to exchanger k
      kd(k,j)      flowrate from exchanger k to demand j
      tco(k)       outlet temperature of cold stream of exchanger k
      thi(k)       inlet temperature of hot stream of exchanger k
      tho(k)       outlet temperature of hot stream of exchanger k
      t(j)         temperature of stream before utility
      A(k)         area of heat exchanger k
      Q(k)         heat load for exchanger k
      AH(j)        area of heater
      as           area summation
      qs           duty summation
      QH(j)        hot utility for operation j
      object1       object function
      object       object function;

POSITIVE VARIABLE tco,thi,sk,kd,sd,fi,fj,tho,A,Q,AH,t,QH;


tco.lo(k)=30;
tco.up(k)=110;
thi.lo(k)=50;
thi.up(k)=120;

scalar
      d1           temperature difference
      d2           temperature difference;

d1=8;
d2=8;

EQUATIONS

      e1(j)     contanminant balance at inlet
      e2(j)     contanminant balance at outlet
      e3(i,j)   fi eq fj
      e4(i)     define fi
      e5(j)     define fj
      e6(j)     calculate t
      e7(j)     heat balance at each demand
      e8(j)     logical constraints
      e9(k)     special specification
      e10(k)    special specification
      e11(j)    mass balance for freshwater mixing
      e12(i)    mass balance for wastewater splitting
      e13(k)    heat balance at the inlet of hot stream of each heat exchanger
      e14(k)    calculate heat load
      e15(k)    logical constraints
      e16(k)    heat balance of each heat exchanger
      e17       additional constraint for tho
      e18(k)    additional constraint for tho
      e19(k)    temperature difference constraint
      e20(k)    temperature difference constraint
      e21(k)    calcualtion of area ak
      e22(j)    calculate area of heater
      e23       calculate hot utility
      objectequ1 define object function
      objectequ define object function;

e1(j)$(ord(j)<>card(j)) ..                  sum(i,sd(i,j)*cout(i))=l=cjin(j)*fj(j);

e2(j)$(ord(j)<>card(j)) ..                  sum(i,sd(i,j)*cout(i))+mm(j)*1000=e=cjout(j)*fj(j);

e3(i,j)$(ord(i)=ord(j))  ..                 fi(i)=e=fj(j);

e4(i) ..                                    fi(i)=e=sum(j,sd(i,j));

e5(j) ..                                    fj(j)=e=sum(i,sd(i,j));

e6(j)$(ord(j)<>card(j)) ..     fj(j)*t(j)=e=sum(i$(ord(i)<>card(i)),sd(i,j)*ts(i))+sum(k,kd(k,j)*tco(k));

e7(j)$(ord(j)<>card(j)) ..     fj(j)*(td(j)-t(j))*cp=e=QH(j);

e8(j)$(ord(j)<>card(j)) ..     QH(j)-6000*zhu(j)=l=0;

e9(k) ..                   kd(k,'16')=e=0;

e10(k) ..                  sk('16',k)=e=0;

e11(j) ..                  sum(k,kd(k,j))=e=sd('16',j);

e12(i) ..                  sum(k,sk(i,k))=e=sd(i,'16');

e13(k) ..                  sum(i,sk(i,k)*ts(i))=e=thi(k)*sum(i,sk(i,k));

e14(k)..                   (thi(k)-tho(k))*sum(i,sk(i,k))*cp=e=Q(k);

e15(k)..                   Q(k)-20000*z(k)=l=0;

e16(k) ..                  sum(j,kd(k,j))*(tco(k)-30)=e=(thi(k)-tho(k))*sum(i,sk(i,k)) ;

e17..                      sum(k,sum(i,sk(i,k))*tho(k))=e=sum((i,k),sk(i,k))*40;

e18(k)..                   thi(k)-tho(k)=g=0;

e19(k)..                   tho(k)-30=g=d1;

e20(k)..                   thi(k)-tco(k)=g=d2;

e21(k) ..                  KK*A(k)*((thi(k)-tco(k))*(tho(k)-30)*0.5*(tho(k)-30+thi(k)-tco(k))+1e-10)**(1/3)=e= Q(k);

e22(j)$(ord(j)<>card(j)).. KK*AH(j)*((150-t(j))*(150-td(j))*0.5*(150-td(j)+150-t(j))+1e-10)**(1/3)=e=QH(j);

e23..                      sum(j$(ord(j)<>card(j)),QH(j))=e=fi('16')*10*4.2;

objectequ1..               object1=e=fi('16');

objectequ ..               object=e=sum(k,z(k)*8000)+sum(k,1200*(A(k)+1e-10)**0.6)+sum(j$(ord(j)<>card(j)),zhu(j)*8000)+sum(j$(ord(j)<>card(j)),1200*(AH(j)+1e-10)**0.6)
                                                    +sum(j$(ord(j)<>16),388*QH(j))+fi('16')*3.6*0.375*8000+37683.34+793800;

MODEL SUPER1 /e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,e23,objectequ1/;
MODEL SUPER /ALL/ ;
option nlp=coinipopt;
*option nlp=snopt;
option mip=cplex;
option minlp=dicopt ;
option iterlim=0;

option limcol=0;
option limrow=0;
option solprint=off;

super.savepoint=1;


SOLVE SUPER USING rminlp minimizing object;
*DISPLAY object.l,sd.l,sk.l,thi.l,tco.l,tho.l,kd.l,a.l,as.l,qs.l,fi.l,AH.l,QH.l,zhu.l,z.l;


option iterlim=2e9;
super.savepoint=0;

scalar globmin/inf/;
scalar d11,d22;

set     m xxxx/1*6/
        n xxxx/1*6/;



parameter obj1(m,n)   record the value of obj
          ms(m,n)     modelstat
          ss(m,n)     solvestat;
d1=5;
loop(m,
d1=d1+1;
d2=5;
loop(n,
d2=d2+1;
execute_loadpoint 'SUPER_p';
SOLVE SUPER1 USING minlp minimizing object1;
SOLVE SUPER USING minlp minimizing object;
DISPLAY object.l,sd.l,sk.l,kd.l,thi.l,tco.l,tho.l,A.l,Q.l,z.l,AH.l,QH.l,zhu.l,fi.l;
obj1(m,n)=object.l;
ms(m,n)=super.modelstat;
ss(m,n)=super.solvestat;
if (object.l lt globmin and super.modelstat eq 8 and super.solvestat eq 1,
globmin = object.l;
d11=d1;
d22=d2;);
);
);


Display obj1,ms,ss,globmin,d11,d22;
execute_unload 'xxx.gdx', obj1,ms,ss;
*$offtenxt

execute_loadpoint 'SUPER_p';
d1=d11;d2=d22;
SOLVE SUPER1 USING minlp minimizing object1;
SOLVE SUPER USING minlp minimizing object;

as.l=sum(k,A.l(k));
qs.l=sum(k,Q.l(k));

DISPLAY object.l,sd.l,sk.l,kd.l,thi.l,tco.l,tho.l,A.l,Q.l,z.l,AH.l,QH.l,zhu.l,as.l,qs.l,fi.l;


*xuan huan jie guo d1=8 d2=7, obj=3857187

*xuan huan jie guo d1=6 d2=6, obj=3857187
