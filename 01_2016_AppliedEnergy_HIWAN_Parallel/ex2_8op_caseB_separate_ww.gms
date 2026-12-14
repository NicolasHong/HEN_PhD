$Ontext
minimum TAC
$Offtext
SETS
     i     expanded source (include freshwater)                                /1*9/
     j     expanded demand (include wastewater)                                /1*9/
     k     number of heat exchangers                                           /1*8/;

scalars
MQ    minimum utility comsumption
MW    minimum freshwater comsumption
KK    heat transfer coefficient /0.5/
cp    heat capacity of water /4.2/;
parameters

mm(j) mass load of each operation
/
1 2
2 2.88
3 4
4 3
5 30
6 5
7 2
8 1
9 50
/
cout(i) limited outlet concentration of each operation
/
1 80
2 90
3 200
4 100
5 800
6 800
7 600
8 100
9 0
/
cjin(j) limited inlet concentration of each operation
/
1 25
2 25
3 25
4 50
5 50
6 400
7 400
8 0
9 1000
/
cjout(j) limited outlet concentration of each operation
/
1 80
2 90
3 200
4 100
5 800
6 800
7 600
8 100
9 0
/
td(j)   inlet teperature requirement of each operation
/
1 40
2 100
3 80
4 60
5 50
6 90
7 70
8 50
9 30
/
ts(i)   outlet teperature requirement of each operation
/
1 40
2 100
3 80
4 60
5 50
6 90
7 70
8 50
9 20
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
      object       object function;

POSITIVE VARIABLE tco,thi,sk,kd,sd,fi,fj,tho,A,Q,AH,t,QH;

tco.lo(k)=20;
tco.up(k)=100;
thi.lo(k)=40;
thi.up(k)=100;

sk.fx('1','2')=0; sk.fx('1','3')=0; sk.fx('1','4')=0; sk.fx('1','5')=0; sk.fx('1','6')=0; sk.fx('1','7')=0; sk.fx('1','8')=0;
sk.fx('2','1')=0; sk.fx('2','3')=0; sk.fx('2','4')=0; sk.fx('2','5')=0; sk.fx('2','6')=0; sk.fx('2','7')=0; sk.fx('2','8')=0;
sk.fx('3','1')=0; sk.fx('3','2')=0; sk.fx('3','4')=0; sk.fx('3','5')=0; sk.fx('3','6')=0; sk.fx('3','7')=0; sk.fx('3','8')=0;
sk.fx('4','1')=0; sk.fx('4','2')=0; sk.fx('4','3')=0; sk.fx('4','5')=0; sk.fx('4','6')=0; sk.fx('4','7')=0; sk.fx('4','8')=0;
sk.fx('5','1')=0; sk.fx('5','2')=0; sk.fx('5','3')=0; sk.fx('5','4')=0; sk.fx('5','6')=0; sk.fx('5','7')=0; sk.fx('5','8')=0;
sk.fx('6','1')=0; sk.fx('6','2')=0; sk.fx('6','3')=0; sk.fx('6','4')=0; sk.fx('6','5')=0; sk.fx('6','7')=0; sk.fx('6','8')=0;
sk.fx('7','1')=0; sk.fx('7','2')=0; sk.fx('7','3')=0; sk.fx('7','4')=0; sk.fx('7','5')=0; sk.fx('7','6')=0; sk.fx('7','8')=0;
sk.fx('8','1')=0; sk.fx('8','2')=0; sk.fx('8','3')=0; sk.fx('8','4')=0; sk.fx('8','5')=0; sk.fx('8','6')=0; sk.fx('8','7')=0;
sk.fx('9','1')=0; sk.fx('9','2')=0; sk.fx('9','3')=0; sk.fx('9','4')=0; sk.fx('9','5')=0; sk.fx('9','6')=0; sk.fx('9','7')=0; sk.fx('9','8')=0;

thi.fx('1')=40;
thi.fx('2')=100;
thi.fx('3')=80;
thi.fx('4')=60;
thi.fx('5')=50;
thi.fx('6')=90;
thi.fx('7')=70;
thi.fx('8')=50;
tho.fx('1')=30;
tho.fx('2')=30;
tho.fx('3')=30;
tho.fx('4')=30;
tho.fx('5')=30;
tho.fx('6')=30;
tho.fx('7')=30;
tho.fx('8')=30;
tco.l('1')=30;
tco.l('2')=90;
tco.l('3')=70;
tco.l('4')=50;
tco.l('5')=40;
tco.l('6')=80;
tco.l('7')=60;
tco.l('8')=40;



scalar
      d1           temperature difference
      d2           temperature difference;

d1=7;
d2=7;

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
      objectequ define object function;

e1(j)$(ord(j)<>card(j)) ..                  sum(i,sd(i,j)*cout(i))=l=cjin(j)*fj(j);

e2(j)$(ord(j)<>card(j)) ..                  sum(i,sd(i,j)*cout(i))+mm(j)*1000=e=cjout(j)*fj(j);

e3(i,j)$(ord(i)=ord(j))  ..                 fi(i)=e=fj(j);

e4(i) ..                                    fi(i)=e=sum(j,sd(i,j));

e5(j) ..                                    fj(j)=e=sum(i,sd(i,j));

e6(j)$(ord(j)<>card(j)) ..     fj(j)*t(j)=e=sum(i$(ord(i)<>card(i)),sd(i,j)*ts(i))+sum(k,kd(k,j)*tco(k));

e7(j)$(ord(j)<>card(j)) ..     fj(j)*(td(j)-t(j))*cp=e=QH(j);

e8(j)$(ord(j)<>card(j)) ..     QH(j)-6000*zhu(j)=l=0;

e9(k) ..                   kd(k,'9')=e=0;

e10(k) ..                  sk('9',k)=e=0;

e11(j) ..                  sum(k,kd(k,j))=e=sd('9',j);

e12(i) ..                  sum(k,sk(i,k))=e=sd(i,'9');

e13(k) ..                  sum(i,sk(i,k)*ts(i))=e=thi(k)*sum(i,sk(i,k));

e14(k)..                   (thi(k)-tho(k))*sum(i,sk(i,k))*cp=e=Q(k);

e15(k)..                   Q(k)-20000*z(k)=l=0;

e16(k) ..                  sum(j,kd(k,j))*(tco(k)-20)=e=(thi(k)-tho(k))*sum(i,sk(i,k)) ;

e17 ..                     sum(k,sum(i,sk(i,k))*tho(k))=e=sum((i,k),sk(i,k))*30;

e18(k)..                   thi(k)-tho(k)=g=0;

e19(k)..                   tho(k)-20=g=d1;

e20(k)..                   thi(k)-tco(k)=g=d2;

e21(k)..                   KK*A(k)*((thi(k)-tco(k))*(tho(k)-20)*0.5*(tho(k)-20+thi(k)-tco(k))+1e-10)**(1/3)=e= Q(k);

e22(j)$(ord(j)<>card(j)).. KK*AH(j)*((120-t(j))*(120-td(j))*0.5*(120-td(j)+120-t(j))+1e-10)**(1/3)=e=QH(j);

e23..                      sum(j$(ord(j)<>card(j)),QH(j))=e=fi('9')*10*4.2;

objectequ ..               object=e=sum(k,z(k)*8000)+sum(k,1200*(A(k)+1e-10)**0.6)+sum(j$(ord(j)<>card(j)),zhu(j)*8000)+sum(j$(ord(j)<>card(j)),1200*(AH(j)+1e-10)**0.6)
                                                    +sum(j$(ord(j)<>9),377*QH(j))+fi('9')*3.6*0.375*8000;


MODEL SUPER /ALL/ ;
*option nlp=coinipopt;
*option nlp=snopt;
*option nlp=minos;
option nlp=conopt;
option mip=cplex;
option minlp=dicopt ;
option iterlim=0;
option reslim=10000;

option solprint=off;
option limrow=0;
option limcol=0;

super.savepoint=1;

SOLVE SUPER USING rminlp minimizing object;
*DISPLAY object.l,sd.l,sk.l,thi.l,tco.l,tho.l,kd.l,a.l,as.l,qs.l,QH.l,fi.l,AH.l,zhu.l,z.l;


option iterlim=2e9;
super.savepoint=0;

scalar globmin/inf/;
scalar d11,d22;

set     m xxxx/1*6/
        n xxxx/1*6/;



parameter obj1(m,n)   record the value of obj
          ms(m,n)     modelstat
          ss(m,n)     solvestat;
d1=6;
loop(m,
d1=d1+1;
d2=6;
loop(n,
d2=d2+1;
execute_loadpoint 'SUPER_p';
SOLVE SUPER USING minlp minimizing object;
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


d1=d11;d2=d22;
SOLVE SUPER USING minlp minimizing object;

as.l=sum(k,A.l(k));
qs.l=sum(k,Q.l(k));

DISPLAY object.l,sd.l,sk.l,kd.l,thi.l,tco.l,tho.l,A.l,Q.l,z.l,AH.l,QH.l,zhu.l,as.l,qs.l,fi.l;

*snopt d1=7,d2=8   obj=3728560


