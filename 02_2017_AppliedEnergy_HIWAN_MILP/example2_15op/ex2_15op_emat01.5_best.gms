scalars
Uh  maximum heat exchanged between a cold stream and hot utility /4000/
Uc  maximum heat exchanged between a hot stream and cold utility /4000/
MFW minimum fresh water usage /100/
MHU minimum hot utility consumption  /4000/
MCU minimum cold utility consumption /4000/
MQ  maximum residual heat            /40000/
MN  maximum number for heat exchangers/8/
cp  heat capacity of water /4.2/
U   maximum heat exchange between two streams /50000/
;
Sets
l     stream set                /1*32/
n     temperature level         /1*22/
k     temperature intervals     /1*21/
ls    hot stream substream      /1*3/
ms    cold stream substream     /1*3/

alias(l,l1,l2,m,m1,m2);

sets
i(l)  source (include fresh water) /1*16/
j(l)  demand (include wastewater)  /17*32/

l_s(l)     hot source stream set
l_d(l)     hot demand stream set
m_s(m)     cold source stream set
m_d(m)     cold demand stream set;

l_s(l) =yes$(ord(l)<=card(i));
l_d(l) =not l_s(l);
m_s(m) =yes$(ord(m)<=card(i));
m_d(m) =not m_s(m);

set
lls(l,ls)   /1.1,2.1,3.1,4.1,5.1,6.1,7.1,8.1,9.1,10.1,11.1,12.1,13.1,14.1,15.1,17.1,18.1,19.1,20.1,21.1,22.1,23.1,25.1,26.1,27.1,28.1,29.1,30.1,31.1,32.1,32.2,32.3/
mms(m,ms)   /1.1,2.1,3.1,4.1,5.1,6.1,7.1,9.1,10.1,11.1,12.1,13.1,14.1,15.1,16.1,16.2,16.3,17.1,18.1,19.1,20.1,21.1,22.1,23.1,24.1,25.1,26.1,27.1,28.1,29.1,30.1,31.1/
lil1j(l,i,l1,j)    hot soucre stream and hot demand stream matches
mim1j(m,i,m1,j)    cold soucre stream and cold demand stream matches
;

lil1j(l,i,l1,j)=yes$(ord(l)=ord(i) and ord(l1)=ord(j)+card(j));
mim1j(m,i,m1,j)=yes$(ord(m)=ord(i) and ord(m1)=ord(j)+card(j));

Parameters
mm(j)        mass load of each operation
/
17 1
18 2
19 4
20 4.5
21 0.5
22 2
23 2.25
24 1.5
25 1
26 1.8
27 1
28 1.2
29 6
30 0.3
31 0.8
32 0
/
tj(j)        operation temperature
/
17 50
18 80
19 110
20 90
21 100
22 70
23 100
24 120
25 80
26 95
27 110
28 95
29 100
30 100
31 60
32 40
/
cout(i)      limited outlet concentration of each operation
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
cjin(j)      limited inlet concentration of each operation
/
17 0
18 0
19 0
20 0
21 0
22 250
23 150
24 200
25 300
26 350
27 300
28 350
29 0
30 380
31 350
32 1000
/
cjout(j)     limited outlet concentration of each operation
/
17 100
18 100
19 200
20 300
21 100
22 400
23 300
24 250
25 350
26 380
27 350
28 400
29 200
30 400
31 380
32 0
/
hot(i,j)    hot or cold stream judge parameter
/1.17                                                    0
 1.32                                                    1
 1.(18,19,20,21,22,23,24,25,26,27,28,29,30,31)          -1
 2.(17,22,31,32)                                         1
 2.(18,25)                                               0
 2.(19,20,21,23,24,26,27,28,29,30)                      -1
 3.(19,27)                                               0
 3.24                                                   -1
 3.(17,18,20,21,22,23,25,26,28,29,30,31,32)              1
 4.20                                                    0
 4.(17,18,22,25,31,32)                                   1
 4.(19,21,23,24,26,27,28,29,30)                         -1
 5.(21,23,29,30)                                         0
 5.(19,24,27)                                           -1
 5.(17,18,20,22,25,26,28,31,32)                          1
 6.22                                                    0
 6.(17,30,31)                                            1
 6.(18,19,20,21,23,24,25,26,27,28,29,32)                -1
 7.(21,23,29,30)                                         0
 7.(19,24,27)                                           -1
 7.(17,18,20,22,25,26,28,31,32)                          1
 8.24                                                    0
 8.(17,18,19,20,21,22,23,25,26,27,28,29,30,31,32)        1
 9.(17,22,31,32)                                         1
 9.(18,25)                                               0
 9.(19,20,21,23,24,26,27,28,29,30)                      -1
10.(26,28)                                               0
10.(19,21,23,24,27,29,30)                               -1
10.(17,18,20,22,25,31,32)                                1
11.(19,27)                                               0
11.24                                                   -1
11.(17,18,20,21,22,23,25,26,28,29,30,31,32)              1
12.(26,28)                                               0
12.(19,21,23,24,27,29,30)                               -1
12.(17,18,20,22,25,31,32)                                1
13.(21,23,29,30)                                         0
13.(19,24,27)                                           -1
13.(17,18,20,22,25,26,28,31,32)                          1
14.(21,23,29,30)                                         0
14.(19,24,27)                                           -1
14.(17,18,20,22,25,26,28,31,32)                          1
15.31                                                    0
15.(17,32)                                               1
15.(18,19,20,21,22,23,24,25,26,27,28,29,30)             -1
16.32                                                    0
16.(17,18,19,20,21,22,23,24,25,26,27,28,29,30,31)       -1
/
tn(n)       temperature of level n
/
1  120
2  118.5
3  110
4  108.5
5  100
6  98.5
7  95
8  93.5
9  90
10 88.5
11 80
12 78.5
13 70
14 68.5
15 60
16 58.5
17 50
18 48.5
19 40
20 38.5
21 30
22 28.5
/
the(l)        hot demand stream target temperature
/
17  48.5
18  78.5
19  108.5
20  88.5
21  98.5
22  68.5
23  98.5
24  118.5
25  78.5
26  93.5
27  108.5
28  93.5
29  98.5
30  98.5
31  58.5
32  28.5
/
tce(m)        cold demand stream target temperature
/
17  50
18  80
19  110
20  90
21  100
22  70
23  100
24  120
25  80
26  95
27  110
28  95
29  100
30  100
31  60
32  30
/
sqsthi(l)     vitual start temperature sequence of hot stream l
/
 1  18
 2  12
 3  4
 4  10
 5  6
 6  14
 7  6
 8  2
 9  12
10  8
11  4
12  8
13  6
14  6
15  16
16  22
17  2
18  2
19  2
20  2
21  2
22  2
23  2
24  2
25  2
26  2
27  2
28  2
29  2
30  2
31  2
32  2
/
sqsthi1(l1)     vitual start temperature sequence of hot stream l
/
 1  18
 2  12
 3  4
 4  10
 5  6
 6  14
 7  6
 8  2
 9  12
10  8
11  4
12  8
13  6
14  6
15  16
16  22
17  2
18  2
19  2
20  2
21  2
22  2
23  2
24  2
25  2
26  2
27  2
28  2
29  2
30  2
31  2
32  2
/
sqsthe(l)     vitual end temperature sequence of hot stream l
/
 1  22
 2  22
 3  22
 4  22
 5  22
 6  22
 7  22
 8  22
 9  22
10  22
11  22
12  22
13  22
14  22
15  22
16  22
17  18
18  12
19  4
20  10
21  6
22  14
23  6
24  2
25  12
26  8
27  4
28  8
29  6
30  6
31  16
32  22
/
sqsthe1(l1)   vitual end temperature sequence of hot stream l1
/
 1  22
 2  22
 3  22
 4  22
 5  22
 6  22
 7  22
 8  22
 9  22
10  22
11  22
12  22
13  22
14  22
15  22
16  22
17  18
18  12
19  4
20  10
21  6
22  14
23  6
24  2
25  12
26  8
27  4
28  8
29  6
30  6
31  16
32  22
/
sqstci(m)    vitual start temperature sequence of cold stream m
/
 1  17
 2  11
 3  3
 4  9
 5  5
 6  13
 7  5
 8  1
 9  11
10  7
11  3
12  7
13  5
14  5
15  15
16  21
17  21
18  21
19  21
20  21
21  21
22  21
23  21
24  21
25  21
26  21
27  21
28  21
29  21
30  21
31  21
32  21
/
sqstci1(m1)    vitual start temperature sequence of cold stream m
/
 1  17
 2  11
 3  3
 4  9
 5  5
 6  13
 7  5
 8  1
 9  11
10  7
11  3
12  7
13  5
14  5
15  15
16  21
17  21
18  21
19  21
20  21
21  21
22  21
23  21
24  21
25  21
26  21
27  21
28  21
29  21
30  21
31  21
32  21
/
sqstce(m)    vitual end temperature sequence of cold stream m
/
 1  1
 2  1
 3  1
 4  1
 5  1
 6  1
 7  1
 8  1
 9  1
10  1
11  1
12  1
13  1
14  1
15  1
16  1
17  17
18  11
19  3
20  9
21  5
22  13
23  5
24  1
25  11
26  7
27  3
28  7
29  5
30  5
31  15
32  21
/
sqstce1(m1)  vitual end temperature sequence of cold stream m1
/
 1  1
 2  1
 3  1
 4  1
 5  1
 6  1
 7  1
 8  1
 9  1
10  1
11  1
12  1
13  1
14  1
15  1
16  1
17  17
18  11
19  3
20  9
21  5
22  13
23  5
24  1
25  11
26  7
27  3
28  7
29  5
30  5
31  15
32  21
/;

Positive Variables
fi(i)         outlet flowrate of each operation
fj(j)         inlet flowrate of each operation
sd(i,j)       flowrate from source i to demand j
fl(l)         flowrate of hot  stream l
fm(m)         flowrate of cold stream m
flk(l,k)      flowrate of hot stream l in interval k
fmk(m,k)      flowrate of cold stream m in interval k
flsk(l,ls,k)  flowrate of hot stream substream
fmsk(m,ms,k)  flowrate of cold stream substream
trh(l,l1,n)   transfer flowrate from hot source stream to hot demand stream in temperature level n
trc(m,m1,n)   transfer flowrate from cold source stream to cold demand stream in temperature level n
trh2(l2,l1,n) transfer flowrate from hot source stream to hot demand stream in temperature level n
trc2(m2,m1,n) transfer flowrate from cold source stream to cold demand stream in temperature level n
trh3(l2,l,n)  transfer flowrate from hot source stream to hot demand stream in temperature level n
trc3(m2,m,n)  transfer flowrate from cold source stream to cold demand stream in temperature level n
hs(l)         energy from hot stream to demand j
cs(m)         energy needed by cold stream that flow to demand j
rqhs(l,ls,n)  residual heat for hot stream l from level n
rqcs(m,ms,n)  residual heat for cold stream m from level n
q(l,ls,m,ms,k)   enthalpy exchanged in level k
qh(m,ms)         hot utility
qc(l,ls)         cold utility
a(l,ls,m,ms,k)   area for heat exchanger
ah(m,ms)         heater area
ac(l,ls)         cooler area;
Variable
number        number for heat exchanger
tac           total annual cost;

binary variables
z(l,ls,m,ms,k),zh(m,ms),zc(l,ls),zz(l,ls,m,ms,k),zlsk(l,ls,k),zmsk(m,ms,k),mlsk(l,ls,k),mmsk(m,ms,k);

Equations
e1,e2,e3,e4,e5,e6,fle1,fle2,fme1,fme2
trhe1,trce1,trhe2,trce2,trhe3,trce3,trhe4,trce4,trhe5,trce5
flke1,flke2,flke3,fmke1,fmke2,fmke3
transe1,transe2,transe3,transe4,transe5,transe6,transe7,transe8,transe9,transe10
logicale1,logicale2,logicale3,logicale4,logicale5,logicale6,logicale7,logicale8
;

e1(j)$(ord(j)<>card(j))                          ..  sum(i,sd(i,j)*(cout(i)-cjin(j)))=l=0;
e2(j)$(ord(j)<>card(j))                          ..  sum(i,sd(i,j)*(cout(i)-cjout(j)))+mm(j)*1000=e=0;
e3(i,j)$(ord(j)=ord(i))                          ..  fi(i)=e=fj(j);
e4(i)                                            ..  fi(i)=e=sum(j,sd(i,j));
e5(j)                                            ..  fj(j)=e=sum(i,sd(i,j));
e6(i)$(ord(i)=card(i))                           ..  fi(i)=l=MFW;

fle1(l,i)$(l_s(l) and ord(l)=ord(i))             ..fl(l)=e=sum(j,hot(i,j)*(1+hot(i,j))*sd(i,j)/2);
fle2(l,j)$(l_d(l) and ord(l)=ord(j)+card(j))     ..fl(l)=e=sum(i,hot(i,j)*(1+hot(i,j))*sd(i,j)/2);
fme1(m,i)$(m_s(m) and ord(m)=ord(i))             ..fm(m)=e=-sum(j,hot(i,j)*(1-hot(i,j))*sd(i,j)/2);
fme2(m,j)$(m_d(m) and ord(m)=ord(j)+card(j))     ..fm(m)=e=-sum(i,hot(i,j)*(1-hot(i,j))*sd(i,j)/2);

trhe1(l,i,l1,j,n)$(lil1j(l,i,l1,j))              .. trh(l,l1,n)=l=sd(i,j);
trce1(m,i,m1,j,n)$(mim1j(m,i,m1,j))              .. trc(m,m1,n)=l=sd(i,j);
trhe2(l,i,l1,j,n)$(lil1j(l,i,l1,j))              .. (1-hot(i,j))*trh(l,l1,n)=e=0;
trce2(m,i,m1,j,n)$(mim1j(m,i,m1,j))              .. (1+hot(i,j))*trc(m,m1,n)=e=0;
trhe3(l,i,l1,j)$(lil1j(l,i,l1,j))                .. sum(n$(ord(n)>=sqsthi(l)),trh(l,l1,n))=e= sd(i,j)*hot(i,j)*(1+hot(i,j))/2;
trce3(m,i,m1,j)$(mim1j(m,i,m1,j))                .. sum(n$(ord(n)<=sqstci(m)),trc(m,m1,n))=e=-sd(i,j)*hot(i,j)*(1-hot(i,j))/2;
trhe4(l,l1,l2,n)$(ord(l)=ord(l2))                .. trh2(l2,l1,n)=e=trh(l,l1,n);
trce4(m,m1,m2,n)$(ord(m)=ord(m2))                .. trc2(m2,m1,n)=e=trc(m,m1,n);
trhe5(l,l1,l2,n)$(ord(l)=ord(l1))                .. trh3(l2,l,n)=e=trh2(l2,l1,n);
trce5(m,m1,m2,n)$(ord(m)=ord(m1))                .. trc3(m2,m,n)=e=trc2(m2,m1,n);


flke1(l,k)$(ord(l)<=card(i) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))         ..  flk(l,k)=e=fl(l)-sum((n,l1)$(ord(n)<=ord(k) and ord(n)>=sqsthi(l) and ord(l1)>card(i)),trh(l,l1,n));
flke2(l,k)$(ord(l)>card(i)  and sqsthe(l)>ord(k) and sqsthi(l)<=ord(k))         ..  flk(l,k)=e=fl(l)-sum((n,l2)$(ord(n)>ord(k)  and ord(l2)<=card(i)),trh3(l2,l,n));
fmke1(m,k)$(ord(m)<=card(i) and sqstci(m)>ord(k) and sqstce(m)<=ord(k))         ..  fmk(m,k)=e=fm(m)-sum((n,m1)$(ord(n)>ord(k) and ord(n)<=sqstci(m) and ord(m1)>card(i)),trc(m,m1,n));
fmke2(m,k)$(ord(m)>card(i)  and sqstce(m)<=ord(k) and sqstci(m)>ord(k))         ..  fmk(m,k)=e=fm(m)-sum((n,m2)$(ord(n)<=ord(k) and ord(m2)<=card(i)),trc3(m2,m,n));
flke3(l,k)$(sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))                             ..  sum(ls,flsk(l,ls,k))=e=flk(l,k);
fmke3(m,k)$(sqstci(m)>ord(k) and sqstce(m)<=ord(k))                             ..  sum(ms,fmsk(m,ms,k))=e=fmk(m,k);

transe1(l,ls,k,n)$(lls(l,ls) and ord(n)=ord(k) and sqsthi(l)<=ord(k) and (sqsthe(l)-1)>ord(k))  ..   rqhs(l,ls,n+1)-rqhs(l,ls,n)+sum((m,ms)$(mms(m,ms) and sqstci(m)>ord(k) and sqstce(m)<=ord(k)),q(l,ls,m,ms,k))=e=flsk(l,ls,k)*(tn(n)-tn(n+1))*cp;
transe2(l,ls,k,n)$(lls(l,ls) and ord(n)=ord(k) and (sqsthe(l)-1)=ord(k))                        ..   rqhs(l,ls,n+1)-rqhs(l,ls,n)+qc(l,ls)+sum((m,ms)$(mms(m,ms) and sqstci(m)>ord(k) and sqstce(m)<=ord(k)),q(l,ls,m,ms,k))=e=flsk(l,ls,k)*(tn(n)-tn(n+1))*cp;
transe3(m,ms,k,n)$(mms(m,ms) and ord(n)=ord(k) and sqstci(m)>ord(k) and sqstce(m)<ord(k))       ..   rqcs(m,ms,n)-rqcs(m,ms,n+1)+sum((l,ls)$(lls(l,ls) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k)),q(l,ls,m,ms,k))=e=fmsk(m,ms,k)*(tn(n)-tn(n+1))*cp;
transe4(m,ms,k,n)$(mms(m,ms) and ord(n)=ord(k) and sqstce(m)=ord(k))                            ..   rqcs(m,ms,n)-rqcs(m,ms,n+1)+qh(m,ms)+sum((l,ls)$(lls(l,ls) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k)),q(l,ls,m,ms,k))=e=fmsk(m,ms,k)*(tn(n)-tn(n+1))*cp;
transe5(l)$(ord(l)>card(i))                          ..   hs(l)=e=sum((ls,n)$(ord(n)=sqsthe(l)),rqhs(l,ls,n))-sum((l2,n)$(ord(n)>sqsthe(l) and ord(l2)<=card(i) and ord(n)<card(n)),trh3(l2,l,n)*cp*(the(l)-tn(n)));
transe6(m)$(ord(m)>card(i))                          ..   cs(m)=e=sum((ms,n)$(ord(n)=sqstce(m)),rqcs(m,ms,n))-sum((m2,n)$(ord(n)<sqstce(m) and ord(m2)<=card(i)),trc3(m2,m,n)*cp*(tn(n)-tce(m)));
transe7(l,m)$(ord(l)>card(i) and ord(l)=ord(m))      ..   hs(l)=e=cs(m);
*transe8(l,n)$(ord(n)=sqsthe(l) and ord(l)=card(l))   ..   sum(ls,rqhs(l,ls,n))=e=0;
transe9                                              ..   sum((l,ls)$(lls(l,ls)),qc(l,ls))=l=MCU;
transe10                                             ..   sum((m,ms)$(mms(m,ms)),qh(m,ms))=l=MHU;

logicale1(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms))                                               ..   q(l,ls,m,ms,k)-U*z(l,ls,m,ms,k)=l=0;
logicale2(m,ms)$(mms(m,ms))                                                                    ..   qh(m,ms)-Uh*zh(m,ms)=l=0;
logicale3(l,ls)$(lls(l,ls))                                                                    ..   qc(l,ls)-Uc*zc(l,ls)=l=0;
logicale4(l,ls,k)$(lls(l,ls) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))                       ..   sum((m,ms)$(mms(m,ms)),z(l,ls,m,ms,k))=l=1;
logicale5(m,ms,k)$(mms(m,ms) and sqstci(m)>ord(k) and sqstce(m)<=ord(k))                       ..   sum((l,ls)$(lls(l,ls)),z(l,ls,m,ms,k))=l=1;
logicale6(l,ls,n,k)$(lls(l,ls) and ord(n)>sqsthi(l) and ord(n)<sqsthe(l) and ord(n)=ord(k))    ..   rqhs(l,ls,n)=l=MQ*(1-mlsk(l,ls,k));
logicale7(m,ms,n,k)$(mms(m,ms) and ord(n)<sqstci(m) and ord(n)>sqstce(m) and ord(n)=ord(k))    ..   rqcs(m,ms,n)=l=MQ*(1-mmsk(m,ms,k));
*logicale8              ..   sum((l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms)),zz(l,ls,m,ms,k))+sum((m,ms)$(mms(m,ms)),zh(m,ms))+sum((l,ls)$(lls(l,ls)),zc(l,ls))=l=MN;

equations
logicalflske1,logicalflske2,logicalflske3,logicalflske4,logicalflske5,logicalflske6,logicalflske7
logicalfmske1,logicalfmske2,logicalfmske3,logicalfmske4,logicalfmske5,logicalfmske6,logicalfmske7
logicalze1,logicalze2,logicalze3,logicalze4,logicalze5
area1,area2,area3
numbere,tace
;
logicalflske1(l,ls,k)$(lls(l,ls) and ord(k)=sqsthi(l))                          ..  zlsk(l,ls,k)=e=0;
logicalflske2(l,ls,k)$(lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))     ..  flsk(l,ls,k-1)-flsk(l,ls,k)-MFW*zlsk(l,ls,k)=l=0;
logicalflske3(l,ls,k)$(lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))     ..  flsk(l,ls,k-1)-flsk(l,ls,k)+MFW*zlsk(l,ls,k)=g=0;
logicalflske4(l,ls,k)$(lls(l,ls) and ord(k)=sqsthi(l))                          ..  mlsk(l,ls,k)=e=0;
logicalflske5(l,ls,k)$(lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))     ..  flsk(l,ls,k-1)-flsk(l,ls,k)-MFW*mlsk(l,ls,k)=l=0;
logicalflske6(l,ls,k)$(lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))     ..  flsk(l,ls,k-1)-flsk(l,ls,k)-MFW*(mlsk(l,ls,k)-1)=g=0;
logicalflske7(l,ls,k)$(lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))     ..  mlsk(l,ls,k)=l=zlsk(l,ls,k);

logicalfmske1(m,ms,k)$(mms(m,ms) and ord(k)=sqstce(m))                          ..  zmsk(m,ms,k)=e=0;
logicalfmske2(m,ms,k)$(mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))     ..  fmsk(m,ms,k-1)-fmsk(m,ms,k)-MFW*zmsk(m,ms,k)=l=0;
logicalfmske3(m,ms,k)$(mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))     ..  fmsk(m,ms,k-1)-fmsk(m,ms,k)+MFW*zmsk(m,ms,k)=g=0;
logicalfmske4(m,ms,k)$(mms(m,ms) and ord(k)=sqstce(m))                          ..  mmsk(m,ms,k)=e=0;
logicalfmske5(m,ms,k)$(mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))     ..  fmsk(m,ms,k-1)-fmsk(m,ms,k)+MFW*(mmsk(m,ms,k)-1)=l=0;
logicalfmske6(m,ms,k)$(mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))     ..  fmsk(m,ms,k-1)-fmsk(m,ms,k)+MFW*mmsk(m,ms,k)=g=0;
logicalfmske7(m,ms,k)$(mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))     ..  mmsk(m,ms,k)=l=zmsk(m,ms,k);

logicalze1(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and ord(k)=sqsthi(l))                       ..    zz(l,ls,m,ms,k)=e=z(l,ls,m,ms,k);
logicalze2(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))  ..    zz(l,ls,m,ms,k)=g=z(l,ls,m,ms,k)-1*z(l,ls,m,ms,k-1);
logicalze3(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))  ..    zz(l,ls,m,ms,k)=g=zlsk(l,ls,k)+z(l,ls,m,ms,k)-1;
logicalze4(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))  ..    zz(l,ls,m,ms,k)=g=zmsk(m,ms,k)+z(l,ls,m,ms,k)-1;
logicalze5(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))  ..    zz(l,ls,m,ms,k)=l=z(l,ls,m,ms,k);

area1(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)>=sqstce(m) and ord(k)<sqstci(m))   .. a(l,ls,m,ms,k)*1.5*0.5=e=q(l,ls,m,ms,k);
area2(m,ms)$(mms(m,ms))                                                                                                              .. ah(m,ms)*40*0.5=e=qh(m,ms);
area3(l,ls)$(lls(l,ls))                                                                                                              .. ac(l,ls)*20*0.5=e=qc(l,ls);

numbere        ..   number=e=sum((l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms)),zz(l,ls,m,ms,k))+sum((m,ms)$(mms(m,ms)),zh(m,ms))+sum((l,ls)$(lls(l,ls)),zc(l,ls));
tace           ..   tac=e=388*sum((m,ms)$(mms(m,ms)),qh(m,ms))+189*sum((l,ls)$lls(l,ls),qc(l,ls))+10800*fi('16')+8000*(sum((l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms)),zz(l,ls,m,ms,k))+sum((m,ms)$(mms(m,ms)),zh(m,ms))+1)
+sum((m,ms)$(mms(m,ms)),zh(m,ms)*9649.1+86.312*ah(m,ms))+sum((l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms)),zz(l,ls,m,ms,k)*42745+34.246*a(l,ls,m,ms,k))+sum((l,ls)$(lls(l,ls)),zc(l,ls)*9649.1+86.312*ac(l,ls));

fm.fx('8')=0;
fl.fx('24')=0;
fl.fx('16')=0;
fm.fx('32')=0;

sd.fx(i,j)$(ord(i)=ord(j))=0;
sd.fx(i,j)$(ord(i)=card(i) and ord(j)=card(j))=0;

trh.fx(l,l1,n)$(ord(l)<=card(i) and ord(l1)>card(i) and (sqsthi(l)>ord(n) or sqsthe(l)<ord(n) or sqsthi1(l1)>ord(n)))=0;
trc.fx(m,m1,n)$(ord(m)<=card(i) and ord(m1)>card(i) and (sqstci(m)<ord(n) or sqstce(m)>ord(n) or sqstci1(m1)<ord(n)))=0;
trh.fx(l,l1,n)$(ord(l)>card(i) or ord(l1)<=card(i))=0;
trc.fx(m,m1,n)$(ord(m)>card(i) or ord(m1)<=card(i))=0;
trh.fx(l,l1,n)$(ord(l)=16 and ord(l1)>card(i))=0;
trc.fx(m,m1,n)$(ord(m)<=card(i) and ord(m1)=32)=0;
trh.fx(l,l1,n)$(ord(l)<=card(i) and ord(l1)=24)=0;
trc.fx(m,m1,n)$(ord(m)=8 and ord(m1)>card(i))=0;

flk.fx(l,k)$((ord(l)<=card(i) and sqsthi(l)>ord(k)) or (ord(l)<=card(i) and sqsthe(l)<=ord(k)) or (ord(l)>card(i) and sqsthi(l)>ord(k)) or (ord(l)>card(i) and sqsthe(l)<=ord(k)))=0;
fmk.fx(m,k)$((ord(m)<=card(i) and sqstce(m)>ord(k)) or (ord(m)<=card(i) and sqstci(m)<=ord(k)) or (ord(m)>card(i) and sqstci(m)<=ord(k)) or (ord(m)>card(i) and sqstce(m)>ord(k)))=0;

flsk.fx(l,ls,k)$(lls(l,ls) and (sqsthi(l)>ord(k) or sqsthe(l)<=ord(k)))=0;
fmsk.fx(m,ms,k)$(mms(m,ms) and (sqstci(m)<=ord(k) or sqstce(m)>ord(k)))=0;
flsk.fx(l,ls,k)$(not lls(l,ls))=0;
fmsk.fx(m,ms,k)$(not mms(m,ms))=0;

rqhs.fx(l,ls,n)$(not lls(l,ls))=0;
rqhs.fx(l,ls,n)$(lls(l,ls) and (ord(n)<=sqsthi(l) or ord(n)>sqsthe(l) or (ord(l)<=card(i) and ord(n)=sqsthe(l))))=0;
rqcs.fx(m,ms,n)$(not mms(m,ms))=0;
rqcs.fx(m,ms,n)$(mms(m,ms) and (ord(n)>=sqstci(m) or ord(n)<sqstce(m) or (ord(m)<=card(i) and ord(n)=sqstce(m))))=0;

z.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
z.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
zz.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
zz.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
zh.fx(m,ms)$(not mms(m,ms))=0;
zc.fx(l,ls)$(not lls(l,ls))=0;
zc.fx(l,ls)$(lls(l,ls) and ord(l)<>card(l))=0;

q.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
q.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
qh.fx(m,ms)$(not mms(m,ms))=0;
qc.fx(l,ls)$(not lls(l,ls))=0;
qc.fx(l,ls)$(lls(l,ls) and ord(l)<>card(l))=0;

a.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
a.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
ah.fx(m,ms)$(not mms(m,ms))=0;
ac.fx(l,ls)$(not lls(l,ls))=0;
ac.fx(l,ls)$(lls(l,ls) and ord(l)<>card(l))=0;

zlsk.fx(l,ls,k)$(not lls(l,ls))=0;
zlsk.fx(l,ls,k)$(lls(l,ls) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l)))=0;
mlsk.fx(l,ls,k)$(not lls(l,ls))=0;
mlsk.fx(l,ls,k)$(lls(l,ls) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l)))=0;

zmsk.fx(m,ms,k)$(not mms(m,ms))=0;
zmsk.fx(m,ms,k)$(mms(m,ms) and (ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
mmsk.fx(m,ms,k)$(not mms(m,ms))=0;
mmsk.fx(m,ms,k)$(mms(m,ms) and (ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;

option reslim=72000;

option mip=cplex;
option minlp=dicopt;
option mpec=nlpec;

option iterlim=2e9;
option limrow=0;
option limcol=0;
option solprint=off;

model TRANS/
e1,e2,e3,e4,e5,e6,fle1,fle2,fme1,fme2
trhe1,trce1,trhe2,trce2,trhe3,trce3,trhe4,trce4,trhe5,trce5
flke1,flke2,flke3,fmke1,fmke2,fmke3
transe1,transe2,transe3,transe4,transe5,transe6,transe7,transe9,transe10
*,transe8
logicale1,logicale2,logicale3,logicale4,logicale5,logicale6,logicale7
*,logicale8
logicalflske1,logicalflske2,logicalflske3,logicalflske4,logicalflske5,logicalflske6,logicalflske7,logicalfmske1,logicalfmske2,logicalfmske3,logicalfmske4,logicalfmske5,logicalfmske6,logicalfmske7
logicalze1,logicalze2,logicalze3,logicalze4,logicalze5
area1,area2,area3
numbere,tace
/;
TRANS.optfile=1;
TRANS.optcr=0.001;
solve TRANS using mip minimizing tac;

DISPLAY tac.l,number.l,sd.l,fl.l,fm.l,flk.l,fmk.l,flsk.l,fmsk.l,trh.l,trc.l,q.l,qh.l,qc.l,rqhs.l,rqcs.l,hs.l,cs.l,
z.l,zh.l,zc.l,zlsk.l,zmsk.l,mlsk.l,mmsk.l,zz.l,a.l,ah.l,ac.l;

scalar tcomp, texec, telapsed;
tcomp=TimeComp;
texec=TimeExec;
telapsed=TimeElapsed;
display tcomp, texec, telapsed;
