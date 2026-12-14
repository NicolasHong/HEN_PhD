$Ontext
minimum TAC
$Offtext
SETS
     i     expanded source (include freshwater)                                /1*16/
     j     expanded demand (include wastewater)                                /1*16/
     k     number of heat exchangers                                           /1*15/;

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
      object1      object function
      object       object function;

POSITIVE VARIABLE tco,thi,sk,kd,sd,fi,fj,tho,A,Q,AH,t,QH;

*tco.lo(k)=30;
*tco.up(k)=120;
*thi.lo(k)=50;
*thi.up(k)=120;

sk.fx('1','2')=0; sk.fx('1','3')=0; sk.fx('1','4')=0; sk.fx('1','5')=0; sk.fx('1','6')=0; sk.fx('1','7')=0; sk.fx('1','8')=0; sk.fx('1','9')=0; sk.fx('1','10')=0; sk.fx('1','11')=0; sk.fx('1','12')=0; sk.fx('1','13')=0; sk.fx('1','14')=0; sk.fx('1','15')=0;
sk.fx('2','1')=0; sk.fx('2','3')=0; sk.fx('2','4')=0; sk.fx('2','5')=0; sk.fx('2','6')=0; sk.fx('2','7')=0; sk.fx('2','8')=0; sk.fx('2','9')=0; sk.fx('2','10')=0; sk.fx('2','11')=0; sk.fx('2','12')=0; sk.fx('2','13')=0; sk.fx('2','14')=0; sk.fx('2','15')=0;
sk.fx('3','1')=0; sk.fx('3','2')=0; sk.fx('3','4')=0; sk.fx('3','5')=0; sk.fx('3','6')=0; sk.fx('3','7')=0; sk.fx('3','8')=0; sk.fx('3','9')=0; sk.fx('3','10')=0; sk.fx('3','11')=0; sk.fx('3','12')=0; sk.fx('3','13')=0; sk.fx('3','14')=0; sk.fx('3','15')=0;
sk.fx('4','1')=0; sk.fx('4','2')=0; sk.fx('4','3')=0; sk.fx('4','5')=0; sk.fx('4','6')=0; sk.fx('4','7')=0; sk.fx('4','8')=0; sk.fx('4','9')=0; sk.fx('4','10')=0; sk.fx('4','11')=0; sk.fx('4','12')=0; sk.fx('4','13')=0; sk.fx('4','14')=0; sk.fx('4','15')=0;
sk.fx('5','1')=0; sk.fx('5','2')=0; sk.fx('5','3')=0; sk.fx('5','4')=0; sk.fx('5','6')=0; sk.fx('5','7')=0; sk.fx('5','8')=0; sk.fx('5','9')=0; sk.fx('5','10')=0; sk.fx('5','11')=0; sk.fx('5','12')=0; sk.fx('5','13')=0; sk.fx('5','14')=0; sk.fx('5','15')=0;
sk.fx('6','1')=0; sk.fx('6','2')=0; sk.fx('6','3')=0; sk.fx('6','4')=0; sk.fx('6','5')=0; sk.fx('6','7')=0; sk.fx('6','8')=0; sk.fx('6','9')=0; sk.fx('6','10')=0; sk.fx('6','11')=0; sk.fx('6','12')=0; sk.fx('6','13')=0; sk.fx('6','14')=0; sk.fx('6','15')=0;
sk.fx('7','1')=0; sk.fx('7','2')=0; sk.fx('7','3')=0; sk.fx('7','4')=0; sk.fx('7','5')=0; sk.fx('7','6')=0; sk.fx('7','8')=0; sk.fx('7','9')=0; sk.fx('7','10')=0; sk.fx('7','11')=0; sk.fx('7','12')=0; sk.fx('7','13')=0; sk.fx('7','14')=0; sk.fx('7','15')=0;
sk.fx('8','1')=0; sk.fx('8','2')=0; sk.fx('8','3')=0; sk.fx('8','4')=0; sk.fx('8','5')=0; sk.fx('8','6')=0; sk.fx('8','7')=0; sk.fx('8','9')=0; sk.fx('8','10')=0; sk.fx('8','11')=0; sk.fx('8','12')=0; sk.fx('8','13')=0; sk.fx('8','14')=0; sk.fx('8','15')=0;
sk.fx('9','1')=0; sk.fx('9','2')=0; sk.fx('9','3')=0; sk.fx('9','4')=0; sk.fx('9','5')=0; sk.fx('9','6')=0; sk.fx('9','7')=0; sk.fx('9','8')=0; sk.fx('9','10')=0; sk.fx('9','11')=0; sk.fx('9','12')=0; sk.fx('9','13')=0; sk.fx('9','14')=0; sk.fx('9','15')=0;
sk.fx('10','1')=0; sk.fx('10','2')=0; sk.fx('10','3')=0; sk.fx('10','4')=0; sk.fx('10','5')=0; sk.fx('10','6')=0; sk.fx('10','7')=0; sk.fx('10','8')=0; sk.fx('10','9')=0; sk.fx('10','11')=0; sk.fx('10','12')=0; sk.fx('10','13')=0; sk.fx('10','14')=0; sk.fx('10','15')=0;
sk.fx('11','1')=0; sk.fx('11','2')=0; sk.fx('11','3')=0; sk.fx('11','4')=0; sk.fx('11','5')=0; sk.fx('11','6')=0; sk.fx('11','7')=0; sk.fx('11','8')=0; sk.fx('11','9')=0; sk.fx('11','10')=0; sk.fx('11','12')=0; sk.fx('11','13')=0; sk.fx('11','14')=0; sk.fx('11','15')=0;
sk.fx('12','1')=0; sk.fx('12','2')=0; sk.fx('12','3')=0; sk.fx('12','4')=0; sk.fx('12','5')=0; sk.fx('12','6')=0; sk.fx('12','7')=0; sk.fx('12','8')=0; sk.fx('12','9')=0; sk.fx('12','10')=0; sk.fx('12','11')=0; sk.fx('12','13')=0; sk.fx('12','14')=0; sk.fx('12','15')=0;
sk.fx('13','1')=0; sk.fx('13','2')=0; sk.fx('13','3')=0; sk.fx('13','4')=0; sk.fx('13','5')=0; sk.fx('13','6')=0; sk.fx('13','7')=0; sk.fx('13','8')=0; sk.fx('13','9')=0; sk.fx('13','10')=0; sk.fx('13','11')=0; sk.fx('13','12')=0; sk.fx('13','14')=0; sk.fx('13','15')=0;
sk.fx('14','1')=0; sk.fx('14','2')=0; sk.fx('14','3')=0; sk.fx('14','4')=0; sk.fx('14','5')=0; sk.fx('14','6')=0; sk.fx('14','7')=0; sk.fx('14','8')=0; sk.fx('14','9')=0; sk.fx('14','10')=0; sk.fx('14','11')=0; sk.fx('14','12')=0; sk.fx('14','13')=0; sk.fx('14','15')=0;
sk.fx('15','1')=0; sk.fx('15','2')=0; sk.fx('15','3')=0; sk.fx('15','4')=0; sk.fx('15','5')=0; sk.fx('15','6')=0; sk.fx('15','7')=0; sk.fx('15','8')=0; sk.fx('15','9')=0; sk.fx('15','10')=0; sk.fx('15','11')=0; sk.fx('15','12')=0; sk.fx('15','13')=0; sk.fx('15','14')=0;
sk.fx('16','1')=0; sk.fx('16','2')=0; sk.fx('16','3')=0; sk.fx('16','4')=0; sk.fx('16','5')=0; sk.fx('16','6')=0; sk.fx('16','7')=0; sk.fx('16','8')=0; sk.fx('16','9')=0; sk.fx('16','10')=0; sk.fx('16','11')=0; sk.fx('16','12')=0; sk.fx('16','13')=0; sk.fx('16','14')=0; sk.fx('16','15')=0;

thi.fx('1')=50;
thi.fx('2')=80;
thi.fx('3')=110;
thi.fx('4')=90;
thi.fx('5')=100;
thi.fx('6')=70;
thi.fx('7')=100;
thi.fx('8')=120;
thi.fx('9')=80;
thi.fx('10')=95;
thi.fx('11')=110;
thi.fx('12')=95;
thi.fx('13')=100;
thi.fx('14')=100;
thi.fx('15')=60;
tho.fx('1')=40;
tho.fx('2')=40;
tho.fx('3')=40;
tho.fx('4')=40;
tho.fx('5')=40;
tho.fx('6')=40;
tho.fx('7')=40;
tho.fx('8')=40;
tho.fx('9')=40;
tho.fx('10')=40;
tho.fx('11')=40;
tho.fx('12')=40;
tho.fx('13')=40;
tho.fx('14')=40;
tho.fx('15')=40;

tco.l('1')=40;
tco.l('2')=70;
tco.l('3')=100;
tco.l('4')=80;
tco.l('5')=90;
tco.l('6')=60;
tco.l('7')=90;
tco.l('8')=110;
tco.l('9')=70;
tco.l('10')=85;
tco.l('11')=100;
tco.l('12')=85;
tco.l('13')=90;
tco.l('14')=90;
tco.l('15')=50;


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

*MODEL SUPER1 /e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,e23,objectequ1/;
MODEL SUPER /ALL/ ;
option nlp=coinipopt;
*option nlp=snopt;
option mip=cplex;
option minlp=dicopt ;
option iterlim=0;

option limrow=0;
option limcol=0;
option solprint=off;

super.savepoint=1;

SOLVE SUPER USING rminlp minimizing object;
*DISPLAY object.l,sd.l,sk.l,thi.l,tco.l,tho.l,kd.l,a.l,as.l,qs.l,fi.l,AH.l,QH.l,zhu.l,z.l;


option iterlim=1000000;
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
SOLVE SUPER USING minlp minimizing object1;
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
*$offtenxt

execute_loadpoint 'SUPER_p';
d1=d11;d2=d22;
SOLVE SUPER USING minlp minimizing object1;
SOLVE SUPER USING minlp minimizing object;

as.l=sum(k,A.l(k));
qs.l=sum(k,Q.l(k));

DISPLAY object.l,sd.l,sk.l,kd.l,thi.l,tco.l,tho.l,A.l,Q.l,z.l,AH.l,QH.l,zhu.l,as.l,qs.l,fi.l;


*xunhuan jieguo d1=10,d2=9;obj=3939498    8   7  3951246      10  8  3977587

*sige jiaxian xunhuan jieguo d1=10,d2=9;obj=3939498    9   7    3940812

* bujia jiexian          8     7    3934081.850


*jia sige jiexian  shiyong model1  5 kaishi jisuan