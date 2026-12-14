scalars
Uh  maximum heat exchanged between a cold stream and hot utility /5460/
Uc  maximum heat exchanged between a hot stream and cold utility /0/
MFW minimum fresh water usage /126.325/
MHU minimum hot utility consumption  /5460/
MCU minimum cold utility consumption /0/
MQ  maximum residual heat            /40000/
MN  maximum number for heat exchangers/6/
cp  heat capacity of water /4.2/
U   maximum heat exchange between two streams /50000/
;
Sets
l     stream set                /1*18/
n     temperature level         /1*18/
k     temperature intervals     /1*17/
ls    hot stream substream      /1*3/
ms    cold stream substream     /1*3/

alias(l,l1,l2,m,m1,m2);

sets
i(l)  source (include fresh water) /1*9/
j(l)  demand (include wastewater)  /10*18/

l_s(l)     hot source stream set
l_d(l)     hot demand stream set
m_s(m)     cold source stream set
m_d(m)     cold demand stream set;

l_s(l) =yes$(ord(l)<=card(i));
l_d(l) =not l_s(l);
m_s(m) =yes$(ord(m)<=card(i));
m_d(m) =not m_s(m);

set
lls(l,ls)   /1.1,2.1,3.1,4.1,5.1,6.1,7.1,8.1,10.1,12.1,13.1,14.1,15.1,16.1,17.1,18.1,18.2,18.3/
mms(m,ms)   /1.1,3.1,4.1,5.1,6.1,7.1,8.1,9.1,9.2,9.3,10.1,11.1,12.1,13.1,14.1,15.1,16.1,17.1/
lil1j(l,i,l1,j)    hot soucre stream and hot demand stream matches
mim1j(m,i,m1,j)    cold soucre stream and cold demand stream matches
;

lil1j(l,i,l1,j)=yes$(ord(l)=ord(i) and ord(l1)=ord(j)+card(j));
mim1j(m,i,m1,j)=yes$(ord(m)=ord(i) and ord(m1)=ord(j)+card(j));

Parameters
mm(j)        mass load of each operation
/
10 2
11 2.88
12 4
13 3
14 30
15 5
16 2
17 1
18 50
/
tj(j)        operation temperature
/
10 40
11 100
12 80
13 60
14 50
15 90
16 70
17 50
18 30
/
cout(i)      limited outlet concentration of each operation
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
cjin(j)      limited inlet concentration of each operation
/
10 25
11 25
12 25
13 50
14 50
15 400
16 400
17 0
18 1000
/
cjout(j)     limited outlet concentration of each operation
/
10 80
11 90
12 200
13 100
14 800
15 800
16 600
17 100
18 0
/

hot(i,j)    hot or cold stream judge parameter
/
1.10                             0
1.(11,12,13,14,15,16,17)        -1
1.18                             1
2.(10,12,13,14,15,16,17,18)      1
2.11                             0
3.(10,13,14,16,17,18)            1
3.12                             0
3.(11,15)                       -1
4.(10,14,17,18)                  1
4.(13)                           0
4.(11,12,15,16)                 -1
5.(10,18)                        1
5.(14,17)                        0
5.(11,12,13,15,16)              -1
6.(10,12,13,14,16,17,18)         1
6.15                             0
6.11                            -1
7.(10,13,14,17,18)               1
7.16                             0
7.(11,12,15)                    -1
8.(10,18)                        1
8.(14,17)                        0
8.(11,12,13,15,16)              -1
9.(10,11,12,13,14,15,16,17,18)  -1
/
tn(n)       temperature of level n
/
1  100
2  97
3  90
4  87
5  80
6  77
7  70
8  67
9  60
10 57
11 50
12 47
13 40
14 37
15 30
16 27
17 20
18 17
/
the(l)        hot demand stream target temperature
/
10  37
11  97
12  77
13  57
14  47
15  87
16  67
17  47
18  27
/
tce(m)        cold demand stream target temperature
/
10  40
11  100
12  80
13  60
14  50
15  90
16  70
17  50
18  30
/
sqsthi(l)     vitual start temperature sequence of hot stream l
/
 1  14
 2  2
 3  6
 4  10
 5  12
 6  4
 7  8
 8  12
 9  18
10  2
11  2
12  2
13  2
14  2
15  2
16  2
17  2
18  2
/
sqsthi1(l1)     vitual start temperature sequence of hot stream l
/
 1  14
 2  2
 3  6
 4  10
 5  12
 6  4
 7  8
 8  12
 9  18
10  2
11  2
12  2
13  2
14  2
15  2
16  2
17  2
18  2
/
sqsthe(l)     vitual end temperature sequence of hot stream l
/
 1  16
 2  16
 3  16
 4  16
 5  16
 6  16
 7  16
 8  16
 9  18
10  14
11  2
12  6
13  10
14  12
15  4
16  8
17  12
18  16
/
sqsthe1(l1)   vitual end temperature sequence of hot stream l1
/
 1  16
 2  16
 3  16
 4  16
 5  16
 6  16
 7  16
 8  16
 9  18
10  14
11  2
12  6
13  10
14  12
15  4
16  8
17  12
18  16
/
sqstci(m)    vitual start temperature sequence of cold stream m
/
 1  13
 2  1
 3  5
 4  9
 5  11
 6  3
 7  7
 8  11
 9  17
10  17
11  17
12  17
13  17
14  17
15  17
16  17
17  17
18  17
/
sqstci1(m1)    vitual start temperature sequence of cold stream m
/
 1  13
 2  1
 3  5
 4  9
 5  11
 6  3
 7  7
 8  11
 9  17
10  17
11  17
12  17
13  17
14  17
15  17
16  17
17  17
18  17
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
10  13
11  1
12  5
13  9
14  11
15  3
16  7
17  11
18  17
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
10  13
11  1
12  5
13  9
14  11
15  3
16  7
17  11
18  17
/ ;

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
q(l,ls,m,ms,k) enthalpy exchanged in level k
qh(m)          hot utility
a(l,ls,m,ms,k) area for heat exchanger
ah(m)          heater area
;
Variable
number        number for heat exchanger
tac           total annual cost;

binary variables
z(l,ls,m,ms,k),zh(m),zz(l,ls,m,ms,k),zlsk(l,ls,k),zmsk(m,ms,k),mlsk(l,ls,k),mmsk(m,ms,k);

Equations
e1,e2,e3,e4,e5,e6,fle1,fle2,fme1,fme2
trhe1,trce1,trhe2,trce2,trhe3,trce3,trhe4,trce4,trhe5,trce5
flke1,flke2,flke3,fmke1,fmke2,fmke3
transe1,transe2,transe3,transe4,transe5,transe6,transe7,transe8
logicale1,logicale2,logicale3,logicale4,logicale5,logicale6,logicale7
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

transe1(l,ls,k,n)$(lls(l,ls) and ord(n)=ord(k) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))      ..   rqhs(l,ls,n+1)-rqhs(l,ls,n)+sum((m,ms)$(mms(m,ms) and sqstci(m)>ord(k) and sqstce(m)<=ord(k)),q(l,ls,m,ms,k))=e=flsk(l,ls,k)*(tn(n)-tn(n+1))*cp;
transe2(m,ms,k,n)$(mms(m,ms) and ord(n)=ord(k) and sqstci(m)>ord(k) and sqstce(m)<=ord(k))      ..   rqcs(m,ms,n)-rqcs(m,ms,n+1)+sum((l,ls)$(lls(l,ls) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k)),q(l,ls,m,ms,k))=e=fmsk(m,ms,k)*(tn(n)-tn(n+1))*cp;
transe3(l)$(ord(l)>card(i))                          ..   hs(l)=e=sum((ls,n)$(ord(n)=sqsthe(l)),rqhs(l,ls,n))-sum((l2,n)$(ord(n)>sqsthe(l) and ord(l2)<=card(i) and ord(n)<card(n)),trh3(l2,l,n)*cp*(the(l)-tn(n)));
transe4(m)$(ord(m)>card(i))                          ..   cs(m)=e=sum((ms,n)$(ord(n)=sqstce(m)),rqcs(m,ms,n))-qh(m)-sum((m2,n)$(ord(n)<sqstce(m) and ord(m2)<=card(i)),trc3(m2,m,n)*cp*(tn(n)-tce(m)));
transe5(l,m)$(ord(l)>card(i) and ord(l)=ord(m))      ..   hs(l)=e=cs(m);
transe6(m)$(ord(m)<=card(i))                         ..   sum((ms,n)$(ord(n)=sqstce(m)),rqcs(m,ms,n))=e=qh(m);
transe7                                              ..   sum(m,qh(m))=l=MHU;

logicale1(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms))                                               ..   q(l,ls,m,ms,k)-U*z(l,ls,m,ms,k)=l=0;
logicale2(m)                                                                                   ..   qh(m)-Uh*zh(m)=l=0;
logicale3(l,ls,k)$(lls(l,ls) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))                       ..   sum((m,ms)$(mms(m,ms)),z(l,ls,m,ms,k))=l=1;
logicale4(m,ms,k)$(mms(m,ms) and sqstci(m)>ord(k) and sqstce(m)<=ord(k))                       ..   sum((l,ls)$(lls(l,ls)),z(l,ls,m,ms,k))=l=1;
logicale5(l,ls,n,k)$(lls(l,ls) and ord(n)>sqsthi(l) and ord(n)<sqsthe(l) and ord(n)=ord(k))    ..   rqhs(l,ls,n)=l=MQ*(1-mlsk(l,ls,k));
logicale6(m,ms,n,k)$(mms(m,ms) and ord(n)<sqstci(m) and ord(n)>sqstce(m) and ord(n)=ord(k))    ..   rqcs(m,ms,n)=l=MQ*(1-mmsk(m,ms,k));

equations
logicalflske1,logicalflske2,logicalflske3,logicalflske4,logicalflske5,logicalflske6,logicalflske7
logicalfmske1,logicalfmske2,logicalfmske3,logicalfmske4,logicalfmske5,logicalfmske6,logicalfmske7
logicalze1,logicalze2,logicalze3,logicalze4,logicalze5
area1,area2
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

area1(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)>=sqstce(m) and ord(k)<sqstci(m))   .. a(l,ls,m,ms,k)*3*0.5=e=q(l,ls,m,ms,k);
area2(m)                                                                                                                            .. ah(m)*30*0.5=e=qh(m);

numbere        ..   number=e=sum((l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms)),zz(l,ls,m,ms,k))+sum(m,zh(m));
tace           ..   tac=e=377*sum(m,qh(m))+10800*fi('9')+8000*(sum((l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms)),zz(l,ls,m,ms,k))+sum(m,zh(m)))
+sum(m,zh(m)*9649.1+86.312*ah(m))+sum((l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms)),zz(l,ls,m,ms,k)*42745+34.246*a(l,ls,m,ms,k));

fm.fx('2')=0;
fl.fx('11')=0;
fl.fx('9')=0;
fm.fx('18')=0;

sd.fx(i,j)$(ord(i)=ord(j))=0;
sd.fx(i,j)$(ord(i)=card(i) and ord(j)=card(j))=0;

trh.fx(l,l1,n)$(ord(l)<=card(i) and ord(l1)>card(i) and (sqsthi(l)>ord(n) or sqsthe(l)<ord(n) or sqsthi1(l1)>ord(n)))=0;
trc.fx(m,m1,n)$(ord(m)<=card(i) and ord(m1)>card(i) and (sqstci(m)<ord(n) or sqstce(m)>ord(n) or sqstci1(m1)<ord(n)))=0;
trh.fx(l,l1,n)$(ord(l)>card(i) or ord(l1)<=card(i))=0;
trc.fx(m,m1,n)$(ord(m)>card(i) or ord(m1)<=card(i))=0;
trh.fx(l,l1,n)$(ord(l)=9 and ord(l1)>card(i))=0;
trc.fx(m,m1,n)$(ord(m)<=card(i) and ord(m1)=18)=0;
trh.fx(l,l1,n)$(ord(l)<=card(i) and ord(l1)=11)=0;
trc.fx(m,m1,n)$(ord(m)=2 and ord(m1)>card(i))=0;

flk.fx(l,k)$((ord(l)<=card(i) and sqsthi(l)>ord(k)) or (ord(l)<=card(i) and sqsthe(l)<=ord(k)) or (ord(l)>card(i) and sqsthi(l)>ord(k)) or (ord(l)>card(i) and sqsthe(l)<=ord(k)))=0;
fmk.fx(m,k)$((ord(m)<=card(i) and sqstce(m)>ord(k)) or (ord(m)<=card(i) and sqstci(m)<=ord(k)) or (ord(m)>card(i) and sqstci(m)<=ord(k)) or (ord(m)>card(i) and sqstce(m)>ord(k)))=0;

flsk.fx(l,ls,k)$(lls(l,ls) and (sqsthi(l)>ord(k) or sqsthe(l)<=ord(k)))=0;
fmsk.fx(m,ms,k)$(mms(m,ms) and (sqstci(m)<=ord(k) or sqstce(m)>ord(k)))=0;
flsk.fx(l,ls,k)$(not lls(l,ls))=0;
fmsk.fx(m,ms,k)$(not mms(m,ms))=0;

rqhs.fx(l,ls,n)$(not lls(l,ls))=0;
rqhs.fx(l,ls,n)$(lls(l,ls) and (ord(n)<=sqsthi(l) or ord(n)>sqsthe(l) or (ord(l)<=card(i) and ord(n)=sqsthe(l))))=0;
rqcs.fx(m,ms,n)$(not mms(m,ms))=0;
rqcs.fx(m,ms,n)$(mms(m,ms) and (ord(n)>=sqstci(m) or ord(n)<sqstce(m)))=0;

z.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
z.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
zz.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
zz.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
*zh.fx(m,ms)$(not mms(m,ms))=0;

q.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
q.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
*qh.fx(m,ms)$(not mms(m,ms))=0;

a.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
a.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
*ah.fx(m,ms)$(not mms(m,ms))=0;

zlsk.fx(l,ls,k)$(not lls(l,ls))=0;
zlsk.fx(l,ls,k)$(lls(l,ls) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l)))=0;
mlsk.fx(l,ls,k)$(not lls(l,ls))=0;
mlsk.fx(l,ls,k)$(lls(l,ls) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l)))=0;

zmsk.fx(m,ms,k)$(not mms(m,ms))=0;
zmsk.fx(m,ms,k)$(mms(m,ms) and (ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
mmsk.fx(m,ms,k)$(not mms(m,ms))=0;
mmsk.fx(m,ms,k)$(mms(m,ms) and (ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;

option reslim=3600;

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
transe1,transe2,transe3,transe4,transe5,transe6,transe7
logicale1,logicale2,logicale3,logicale4,logicale5,logicale6
logicalflske1,logicalflske2,logicalflske3,logicalflske4,logicalflske5,logicalflske6,logicalflske7,logicalfmske1,logicalfmske2,logicalfmske3,logicalfmske4,logicalfmske5,logicalfmske6,logicalfmske7
logicalze1,logicalze2,logicalze3,logicalze4,logicalze5
area1,area2
numbere,tace
/;
TRANS.optfile=1;
TRANS.optcr=0.001;
solve TRANS using mip minimizing tac;

DISPLAY tac.l,number.l,sd.l,fl.l,fm.l,flk.l,fmk.l,flsk.l,fmsk.l,trh.l,trc.l,q.l,qh.l,rqhs.l,rqcs.l,hs.l,cs.l,
z.l,zh.l,zlsk.l,zmsk.l,mlsk.l,mmsk.l,zz.l,a.l,ah.l;

scalar tcomp, texec, telapsed;
tcomp=TimeComp;
texec=TimeExec;
telapsed=TimeElapsed;
display tcomp, texec, telapsed;
