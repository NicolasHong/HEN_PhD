*HEN based on transshipment model

scalars
cp    heat capacity of process stream  /1/
EMAT  minimum temperature approach     /5/
;
Sets
l     hot stream set            /1*2,3*5/
m     cold stream set           /1*3,4*5/
n     temperature level         /1*9/
k     temperature intervals     /1*8/
ls    hot stream substream      /1*2/
ms    cold stream substream     /1*2/
h     heat exchanger number     /1*1/;

alias(l,ll);
alias(m,mm);
alias(ls,lss);
alias(ms,mss);
alias(n,nn);
alias(k,kk);

set
lls(l,ls)   /1.1,1.2,2.1,3.1,4.1,4.2,5.1/
mms(m,ms)   /1.1,2.1,3.1,4.1,5.1,5.2/;

Parameters

tn(n)       temperature of level n
/
1 250
2 225
3 200
4 150
5 145
6 115
7 65
8 40
9 30
/
tk(k)       temperature of level n
/
1 250
2 225
3 200
4 150
5 145
6 115
7 65
8 40
/
the(l)        hot stream target temperature
/
1  80
2  35
3  144
4  199
5  249
/

thi(l)        hot stream start temperature
/
1  150
2  225
3  145
4  200
5  250
/
tce(m)        cold stream target temperature
/
1  210
2  180
3  175
4  65
5  40
/

tci(m)        cold stream start temperature
/
1  115
2  50
3  60
4  40
5  30
/
fl(l)         flowrate of hot  stream l
/
1 150
2 85
/
fm(m)         flowrate of cold stream m
/
1 140
2 55
3 60
/
sqsthi(l)     vitual start temperature sequence of hot stream l
/
1  4
2  2
3  5
4  3
5  1
/
sqsthe(l)     vitual end temperature sequence of hot stream l
/
3  6
4  4
5  2
/

sqstci(m)    vitual start temperature sequence of cold stream m
/
1  6
2  7
3  7
4  8
5  9
/
sqstce(m)    vitual end temperature sequence of cold stream m
/
4  7
5  8
/

HUcost(l)
/
3 20
4 50
5 70
/
CUcost(m)
/
4 5
5 10
/


HL(l)         heat stream load
CL(m)         cold stream load
Uk(l,m,k)     maximum heat load of heat exchanger
HLk(l,k)      heat stream load
CLk(m,k)      cold stream load
MRLn(l,n)     maximum residual heat
MRMn(m,n)     maximum residual heat
;
HL(l)=(thi(l)-the(l))*cp*fl(l);
CL(m)=(tce(m)-tci(m))*cp*fm(m);

HLk(l,k)$(ord(k)<sqsthi(l))=0;
HLk(l,k)$(ord(k)>=sqsthi(l) and ord(k)<>card(k))=(thi(l)-tk(k+1))*cp*fl(l);
HLk(l,k)$(ord(k)>=sqsthi(l) and ord(k)=card(k))=(thi(l)-tn('9'))*cp*fl(l);
CLk(m,k)$(ord(k)>=sqstci(m))=0;
CLk(m,k)$(ord(k)<sqstci(m))=(tk(k)-tci(m))*cp*fm(m);

MRLn(l,n)$(ord(n)<sqsthi(l))=0;
MRLn(l,n)$(ord(n)>=sqsthi(l) and ord(n)<>card(n))=(thi(l)-tn(n))*cp*fl(l);
MRLn(l,n)$(ord(n)=card(n))=(the(l)-tn(n))*cp*fl(l);
MRMn(m,n)$(ord(n)>sqstci(m))=0;
MRMn(m,n)$(ord(n)<=sqstci(m) and ord(n)<>1)=(tn(n)-tci(m))*cp*fm(m);
MRMn(m,n)$(ord(n)=1)=(tn(n)-tce(m))*cp*fm(m);

Uk(l,m,k)$(fl(l)>0 and fm(m)>0)=min(HLk(l,k),CLk(m,k),HL(l),CL(m));
Uk(l,m,k)$(fl(l)>0 and (not fm(m)>0))=min(HLk(l,k),HL(l));
Uk(l,m,k)$((not fl(l)>0) and fm(m)>0)=min(CLk(m,k),CL(m));
Uk(l,m,k)$((not fl(l)>0) and (not fm(m)>0))=0;

Positive Variables
flsk(l,ls,k)          flowrate of hot stream substream
fmsk(m,ms,k)          flowrate of cold stream substream
flr(l,lss,nn,ls,n)    mass flow from lss nn to ls n
fmr(m,mss,nn,ms,n)    mass flow from mss nn to ms n
rqhs(l,ls,n)          residual heat for hot stream l from level n
rqhss(l,ls,n)         residual heat for hot stream l from level n
rqcs(m,ms,n)          residual heat for cold stream m from level n
rqcss(m,ms,n)         residual heat for cold stream m from level n
q(l,ls,m,ms,k)        enthalpy exchanged in level k
qq(l,ls,m,ms,k,h)     enthalpy exchanged in level k for exchanger h
;

Variable
firstobject           object function
object                object function;

binary variables
z(l,ls,m,ms,k)
zlsk(l,ls,n)
mlsk(l,ls,n)
zmsk(m,ms,n)
mmsk(m,ms,n)
zzc(l)
zzh(m);
binary Variable   zz(l,ls,m,ms,k);
Positive Variable zzz(l,ls,m,ms,k);
Binary variable   x(l,ls,m,ms,k,h);

Equations
*mass flow pattern
masse1,masse2,masse3,masse4,masse5,masse6,masse7,masse8,masse9,masse10,masse11,masse12
*energy flow pattern
energye1,energye2,energye3,energye4,energye5,energye6,energye7,energye8,energye9,energye10
*logical constrains
logicale1,logicale2,logicale3,logicale4,logicale5,logicale6,logicale7,logicale8,logicale9,logicale10,logicale11
*heat exchanger counting
countinge1,countinge2,countinge3,countinge4,countinge5,countinge6,countinge7,countinge8,countinge9
*heat load counting
qcountinge1,qcountinge2,qcountinge3,qcountinge4,qcountinge5,qcountinge6,qcountinge7,qcountinge8,qcountinge9
*additional constraints
constrainte1,constrainte2,constrainte3,constrainte4,constrainte5
*object
firstobjecte
objecte
;
*mass flow pattern
masse1(l,k)$(fl(l)>0 and sqsthi(l)=ord(k))                                     ..   sum(ls,flsk(l,ls,k))=e=fl(l);
masse2(l,k,n)$(fl(l)>0 and sqsthi(l)<ord(k) and ord(n)=ord(k))                 ..   sum(ls,flsk(l,ls,k))=e=fl(l)+sum((lss,nn,ls)$(ord(nn)>ord(n) and ord(lss)<>ord(ls)),flr(l,lss,nn,ls,n));
masse3(l,ls,k,n)$(fl(l)>0 and sqsthi(l)<ord(k) and ord(n)=ord(k))              ..   flsk(l,ls,k)=e=flsk(l,ls,k-1)+sum((lss,nn)$(ord(nn)>=ord(n)),flr(l,lss,nn,ls,n))-sum((lss,nn)$(ord(nn)<=ord(n) and ord(lss)<>ord(ls)),flr(l,ls,n,lss,nn));
masse4(m,k)$(fm(m)>0 and (sqstci(m)-1)=ord(k))                                 ..   sum(ms,fmsk(m,ms,k))=e=fm(m);
masse5(m,k,n)$(fm(m)>0 and (sqstci(m)-1)>ord(k) and ord(n)=ord(k)+1)           ..   sum(ms,fmsk(m,ms,k))=e=fm(m)+sum((mss,nn,ms)$(ord(nn)<ord(n) and ord(mss)<>ord(ms)),fmr(m,mss,nn,ms,n));
masse6(m,ms,k,n)$(fm(m)>0 and (sqstci(m)-1)>ord(k) and ord(n)=ord(k)+1)        ..   fmsk(m,ms,k)=e=fmsk(m,ms,k+1)+sum((mss,nn)$(ord(nn)<=ord(n)),fmr(m,mss,nn,ms,n))-sum((mss,nn)$(ord(nn)>=ord(n) and ord(mss)<>ord(ms)),fmr(m,ms,n,mss,nn));

masse7(l,lss,nn)$(fl(l)>0 and lls(l,lss) and ord(nn)>sqsthi(l))                            .. sum((ls,n)$(ord(n)<=ord(nn) and ord(n)>sqsthi(l)),flr(l,lss,nn,ls,n))=l=fl(l)*mlsk(l,lss,nn);
masse8(m,mss,nn)$(fm(m)>0 and mms(m,mss) and ord(nn)<sqstci(m))                            .. sum((ms,n)$(ord(n)>=ord(nn) and ord(n)<sqstci(m)),fmr(m,mss,nn,ms,n))=l=fm(m)*mmsk(m,mss,nn);
masse9(l,ls,n)$(fl(l)>0 and lls(l,ls) and ord(n)>sqsthi(l))                                .. sum((lss,nn)$(ord(n)<=ord(nn) and ord(nn)>sqsthi(l)),flr(l,lss,nn,ls,n))=l=fl(l)*zlsk(l,ls,n);
masse10(m,ms,n)$(fm(m)>0 and mms(m,ms) and ord(n)<sqstci(m))                               .. sum((mss,nn)$(ord(n)>=ord(nn) and ord(nn)<sqstci(m)),fmr(m,mss,nn,ms,n))=l=fm(m)*zmsk(m,ms,n);
masse11(l,lss,nn,k)$(fl(l)>0 and lls(l,lss) and ord(nn)>sqsthi(l) and ord(k)=ord(nn)-1)    .. sum((ls,n)$(ord(n)<=ord(nn) and ord(n)>sqsthi(l)),flr(l,lss,nn,ls,n))=l=flsk(l,lss,k)+sum((ls,n)$(ord(n)>=ord(nn)),flr(l,ls,n,lss,nn));
masse12(m,mss,nn,k)$(fm(m)>0 and mms(m,mss) and ord(nn)<sqstci(m) and ord(k)=ord(nn))      .. sum((ms,n)$(ord(n)>=ord(nn) and ord(n)<sqstci(m)),fmr(m,mss,nn,ms,n))=l=fmsk(m,mss,k)+sum((ms,n)$(ord(n)<=ord(nn)),fmr(m,ms,n,mss,nn));

*energy flow pattern
energye1(l,ls,k,n)$(fl(l)>0 and lls(l,ls) and ord(n)=sqsthi(l) and ord(n)=ord(k))          ..   rqhs(l,ls,n)=e=flsk(l,ls,k)*cp*(thi(l)-tn(n));
energye2(l,n)$(fl(l)>0 and ord(n)=card(n))                                                 ..   sum(ls,rqhs(l,ls,n))=e=fl(l)*cp*(the(l)-tn(n));
energye3(l,ls,k,n)$(fl(l)>0 and lls(l,ls) and ord(n)=ord(k) and sqsthi(l)<=ord(k))         ..   flsk(l,ls,k)*(tn(n)-tn(n+1))*cp+rqhss(l,ls,n)
                                                                                                -rqhs(l,ls,n+1)-sum((m,ms)$(sqstci(m)>ord(k)),q(l,ls,m,ms,k))=e=0;
energye4(l,ls,n)$(fl(l)>0 and lls(l,ls) and sqsthi(l)<=ord(n))                             ..   rqhss(l,ls,n)=e=rqhs(l,ls,n)-sum((lss,nn)$(ord(nn)>ord(n) and ord(lss)<>ord(ls)),flr(l,lss,nn,ls,n)*cp*(tn(n)-tn(nn)));

energye5(m,ms,n,k)$(fm(m)>0 and mms(m,ms) and ord(n)=sqstci(m) and ord(k)=ord(n)-1)        ..   rqcs(m,ms,n)=e=fmsk(m,ms,k)*cp*(tn(n)-tci(m));
energye6(m,n)$(fm(m)>0 and ord(n)=1)                                                       ..   sum(ms,rqcs(m,ms,n))=e=fm(m)*cp*(tn(n)-tce(m));
energye7(m,ms,k,n)$(fm(m)>0 and mms(m,ms) and ord(n)=ord(k) and sqstci(m)>ord(k))          ..   fmsk(m,ms,k)*(tn(n)-tn(n+1))*cp+rqcss(m,ms,n+1)
                                                                                                -rqcs(m,ms,n)-sum((l,ls)$(sqsthi(l)<=ord(k)),q(l,ls,m,ms,k))=e=0;
energye8(m,ms,n)$(fm(m)>0 and mms(m,ms) and sqstci(m)>=ord(n))                             ..   rqcss(m,ms,n)=e=rqcs(m,ms,n)-sum((mss,nn)$(ord(nn)<ord(n) and ord(mss)<>ord(ms)),fmr(m,mss,nn,ms,n)*cp*(tn(nn)-tn(n)));

energye9(l,ls,n)$(fl(l)>0 and lls(l,ls) and ord(n)>sqsthi(l))                              ..   rqhss(l,ls,n)=l=MRLn(l,n)*(1-mlsk(l,ls,n));
energye10(m,ms,n)$(fm(m)>0 and mms(m,ms) and ord(n)<sqstci(m))                             ..   rqcss(m,ms,n)=l=MRMn(m,n)*(1-mmsk(m,ms,n));

*logical constrains
logicale1(l,ls,m,ms,k)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m))                                  .. q(l,ls,m,ms,k)-Uk(l,m,k)*z(l,ls,m,ms,k)=l=0;
logicale2(l,ls,m,ms,k)$(fl(l)>0 and (not fm(m)>0) and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m) and ord(k)>=sqstce(m))      .. q(l,ls,m,ms,k)-Uk(l,m,k)*z(l,ls,m,ms,k)=l=0;
logicale3(l,ls,m,ms,k)$((not fl(l)>0) and fm(m)>0 and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)<sqstci(m))       .. q(l,ls,m,ms,k)-Uk(l,m,k)*z(l,ls,m,ms,k)=l=0;
logicale4(l,ls,k)$(fl(l)>0 and lls(l,ls) and sqsthi(l)<=ord(k))                                .. sum((m,ms),z(l,ls,m,ms,k))=l=1;
logicale5(l,ls,k)$((not fl(l)>0) and lls(l,ls) and sqsthi(l)<=ord(k) and ord(k)<sqsthe(l))     .. sum((m,ms),z(l,ls,m,ms,k))=l=1;
logicale6(l)$(fl(l)>0)                                                                         .. sum((ls,m,ms,k),z(l,ls,m,ms,k))=g=1;
logicale7(m,ms,k)$(fm(m)>0 and mms(m,ms) and sqstci(m)>ord(k))                                 .. sum((l,ls),z(l,ls,m,ms,k))=l=1;
logicale8(m,ms,k)$((not fm(m)>0) and mms(m,ms) and sqstci(m)>ord(k) and ord(k)>=sqstce(m))     .. sum((l,ls),z(l,ls,m,ms,k))=l=1;
logicale9(m)$(fm(m)>0)                                                                         .. sum((ms,l,ls,k),z(l,ls,m,ms,k))=g=1;
*logicale10(l,ls,m,ms,mm,mss,k)$(lls(l,ls) and mms(m,ms) and mms(mm,mss) and fl(l)>0 and ord(mm)=card(mm) and fm(m)>0 and ord(k)=card(k))  ..    z(l,ls,mm,mss,k)=l=1-z(l,ls,m,ms,k);
*logicale11(l,ls,m,ms,ll,lss,k)$(lls(l,ls) and mms(m,ms) and lls(ll,lss) and fm(m)>0 and ord(ll)=card(ll) and fl(l)>0 and ord(k)=1)        ..    z(ll,lss,m,ms,k)=l=1-z(l,ls,m,ms,k);
*heat exchanger counting
countinge1(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and ord(k)=sqsthi(l))                                                   ..    zz(l,ls,m,ms,k)=e=z(l,ls,m,ms,k);
countinge2(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqstci(m))                              ..    zz(l,ls,m,ms,k)=l=z(l,ls,m,ms,k);
countinge3(l,ls,m,ms,k,n)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqstci(m) and ord(n)=ord(k))          ..    zz(l,ls,m,ms,k)=g=z(l,ls,m,ms,k)-1*z(l,ls,m,ms,k-1);
countinge4(l,ls,m,ms,k,n)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqstci(m) and ord(n)=ord(k))          ..    zz(l,ls,m,ms,k)=g=zlsk(l,ls,n)+z(l,ls,m,ms,k)-1;
countinge5(l,ls,m,ms,k,n)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqstci(m) and ord(n)=ord(k))          ..    zz(l,ls,m,ms,k)=g=zmsk(m,ms,n)+z(l,ls,m,ms,k)-1;
countinge6(l,ls,m,ms,k,n)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqstci(m) and ord(n)=ord(k))          ..    zz(l,ls,m,ms,k)=g=mlsk(l,ls,n)+z(l,ls,m,ms,k)-1;
countinge7(l,ls,m,ms,k,n)$(lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqstci(m) and ord(n)=ord(k))          ..    zz(l,ls,m,ms,k)=g=mmsk(m,ms,n)+z(l,ls,m,ms,k)-1;
countinge8(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and fl(l)>0 and ord(m)=card(m) and ord(k)=card(k))                      ..    zzc(l)=g=zz(l,ls,m,ms,k);
countinge9(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and fm(m)>0 and ord(l)=card(l) and ord(k)=1)                            ..    zzh(m)=g=zz(l,ls,m,ms,k);
*heat load counting
qcountinge1(l,ls,m,ms,k)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m))       ..    zzz(l,ls,m,ms,k)=e=sum(kk$(ord(kk)<=ord(k)),zz(l,ls,m,ms,kk));
qcountinge2(l,ls,m,ms)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms))                                                    ..    sum(k,zz(l,ls,m,ms,k))=l=card(h);
qcountinge3(l,ls,m,ms,k,h)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m))     ..    zzz(l,ls,m,ms,k)-ord(h)-card(h)*x(l,ls,m,ms,k,h)=l=0;
qcountinge4(l,ls,m,ms,k,h)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m))     ..    zzz(l,ls,m,ms,k)-ord(h)+card(h)*x(l,ls,m,ms,k,h)=g=0;
qcountinge5(l,ls,m,ms)$(fl(l)>0 and fm(m)>0)                                                                                ..    sum((k,h),x(l,ls,m,ms,k,h))=e=card(k)*card(h)-sum(k,z(l,ls,m,ms,k));
qcountinge6(l,ls,m,ms,k,h)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m))     ..    1-x(l,ls,m,ms,k,h)=l=z(l,ls,m,ms,k);
qcountinge7(l,ls,m,ms,k,h)$(fl(l)>0 and fm(m)>0)                                                                            ..    qq(l,ls,m,ms,k,h)-q(l,ls,m,ms,k)-Uk(l,m,k)*x(l,ls,m,ms,k,h)=l=0;
qcountinge8(l,ls,m,ms,k,h)$(fl(l)>0 and fm(m)>0)                                                                            ..    qq(l,ls,m,ms,k,h)-q(l,ls,m,ms,k)+Uk(l,m,k)*x(l,ls,m,ms,k,h)=g=0;
qcountinge9(l,ls,m,ms,k,h)$(fl(l)>0 and fm(m)>0)                                                                            ..    qq(l,ls,m,ms,k,h)-Uk(l,m,k)*(1-x(l,ls,m,ms,k,h))=l=0;

*additional constraints
constrainte1           ..   sum((l,ls,m,ms,k)$((not fm(m)>0) and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m) and ord(k)>=sqstce(m)),q(l,ls,m,ms,k))=l=7700;
constrainte2           ..   sum((l,ls,m,ms,k)$((not fl(l)>0) and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)<sqstci(m)),q(l,ls,m,ms,k))=l=8400;
constrainte3           ..   sum((l,ls,m,ms,k)$(fl(l)>0 and fm(m)>0),zz(l,ls,m,ms,k))+sum((l,ls,m,ms,k)$((not fl(l)>0) and fm(m)>0 and ord(k)<>1),zz(l,ls,m,ms,k))
                            +sum((l,ls,m,ms,k)$(fl(l)>0 and (not fm(m)>0) and ord(k)<>card(k)),zz(l,ls,m,ms,k))+sum((l,m)$(fl(l)>0 and ord(m)=card(m)),zzc(l))+sum((l,m)$(fm(m)>0 and ord(l)=card(l)),zzh(m))=l=8;
constrainte4           ..   sum((l,ls,m,ms,k)$(ord(m)=5 and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m) and ord(k)>=sqstce(m)),q(l,ls,m,ms,k))=l=7100;
constrainte5           ..   sum((l,ls,m,ms,k)$(ord(l)=5 and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)<sqstci(m)),q(l,ls,m,ms,k))=l=4200;

*object

*firstobjecte..   firstobject=e=sum((l,ls,m,ms,k)$(ord(k)=(sqstci(m)-1)),zz(l,ls,m,ms,k));
firstobjecte..   firstobject=e=sum((l,ls,m,ms,k)$((not fm(m)>0) and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m) and ord(k)>=sqstce(m)),q(l,ls,m,ms,k)*CUcost(m))
                              +sum((l,ls,m,ms,k)$((not fl(l)>0) and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)<sqstci(m)),q(l,ls,m,ms,k)*HUcost(l));

objecte..   object=e=
sum((l,ls,m,ms,h)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms)),322*((sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m)),qq(l,ls,m,ms,k,h)/0.25/(((EMAT+rqhss(l,ls,n)/(flsk(l,ls,k)+1e-6)/cp+rqcs(m,ms,n)/(fmsk(m,ms,k)+1e-6)/cp)*(EMAT+rqhs(l,ls,n+1)/(flsk(l,ls,k)+1e-6)/cp+rqcss(m,ms,n+1)/(fmsk(m,ms,k)+1e-6)/cp)*(EMAT+rqhss(l,ls,n)/(flsk(l,ls,k)+1e-6)/cp+rqcs(m,ms,n)/(fmsk(m,ms,k)+1e-6)/cp + EMAT+rqhs(l,ls,n+1)/(flsk(l,ls,k)+1e-6)/cp+rqcss(m,ms,n+1)/(fmsk(m,ms,k)+1e-6)/cp)/2+1e-6)**(1/3)+1e-6)))+1e-6)**0.83)
+sum((l,ls,m,ms,k,n)$(fl(l)>0 and ord(m)=4 and lls(l,ls) and mms(m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m) and ord(k)>=sqstce(m)),322*((q(l,ls,m,ms,k)/0.25/((((tn(n)+EMAT+rqhss(l,ls,n)/(flsk(l,ls,k)+1e-6)/cp-tce(m))*(tn(n+1)+EMAT+rqhs(l,ls,n+1)/(flsk(l,ls,k)+1e-6)/cp-tci(m))*(tn(n)+EMAT+rqhss(l,ls,n)/(flsk(l,ls,k)+1e-6)/cp-tce(m)+tn(n+1)+EMAT+rqhs(l,ls,n+1)/(flsk(l,ls,k)+1e-6)/cp-tci(m))/2+1e-6)**(1/3))+1e-6))+1e-6)**0.83)
+sum((l,m,k,n)$(fl(l)>0 and ord(m)=5 and ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m) and ord(k)>=sqstce(m)),322*((sum((ls,ms)$(lls(l,ls) and mms(m,ms)),q(l,ls,m,ms,k))/0.25/((((tn(n)+EMAT+sum(ls$lls(l,ls),rqhss(l,ls,n))/fl(l)/cp-tce(m))*(the(l)+EMAT-tci(m))*(tn(n)+EMAT+sum(ls$lls(l,ls),rqhss(l,ls,n))/fl(l)/cp-tce(m)+the(l)+EMAT-tci(m))/2+1e-6)**(1/3))+1e-6))+1e-6)**0.83)
+sum((l,ls,m,ms,k,n)$(ord(l)=3 and fm(m)>0 and lls(l,ls) and mms(m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)<sqstci(m)), 322*((q(l,ls,m,ms,k)/0.25/((((EMAT+thi(l)-tn(n)+rqcs(m,ms,n)/(fmsk(m,ms,k)+1e-6)/cp)*(EMAT+the(l)-tn(n+1)+rqcss(m,ms,n+1)/(fmsk(m,ms,k)+1e-6)/cp)*(EMAT+thi(l)-tn(n)+rqcs(m,ms,n)/(fmsk(m,ms,k)+1e-6)/cp+EMAT+the(l)-tn(n+1)+rqcss(m,ms,n+1)/(fmsk(m,ms,k)+1e-6)/cp)/2+1e-6)**(1/3))+1e-6))+1e-6)**0.83)
+sum((l,ls,m,ms,k,n)$(ord(l)=4 and fm(m)>0 and lls(l,ls) and mms(m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)<sqstci(m)), 322*((q(l,ls,m,ms,k)/0.25/((((EMAT+thi(l)-tn(n)+rqcs(m,ms,n)/(fmsk(m,ms,k)+1e-6)/cp)*(EMAT+the(l)-tn(n+1)+rqcss(m,ms,n+1)/(fmsk(m,ms,k)+1e-6)/cp)*(EMAT+thi(l)-tn(n)+rqcs(m,ms,n)/(fmsk(m,ms,k)+1e-6)/cp+EMAT+the(l)-tn(n+1)+rqcss(m,ms,n+1)/(fmsk(m,ms,k)+1e-6)/cp)/2+1e-6)**(1/3))+1e-6))+1e-6)**0.83)
+sum((l,m,k,n)$(ord(l)=5 and fm(m)>0 and ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)<sqstci(m)), 322*((sum((ls,ms)$(lls(l,ls) and mms(m,ms)),q(l,ls,m,ms,k))/0.25/((((thi(l)+EMAT-tce(m))*(the(l)+EMAT-tn(n+1)+sum(ms$mms(m,ms),rqcss(m,ms,n+1))/fm(m)/cp)*(thi(l)+EMAT-tce(m)+the(l)+EMAT-tn(n+1)+sum(ms$mms(m,ms),rqcss(m,ms,n+1))/fm(m)/cp)/2+1e-6)**(1/3))+1e-6))+1e-6)**0.83)
+(sum((l,ls,m,ms,k)$(fl(l)>0 and fm(m)>0),zz(l,ls,m,ms,k))+sum((l,ls,m,ms,k)$((not fl(l)>0) and fm(m)>0 and ord(k)<>1),zz(l,ls,m,ms,k))+sum((l,ls,m,ms,k)$(fl(l)>0 and (not fm(m)>0) and ord(k)<>card(k)),zz(l,ls,m,ms,k))
+sum((l,m)$(fl(l)>0 and ord(m)=card(m)),zzc(l))+sum((l,m)$(fm(m)>0 and ord(l)=card(l)),zzh(m)))*4186
+sum((l,ls,m,ms,k)$((not fm(m)>0) and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqstci(m) and ord(k)>=sqstce(m)),q(l,ls,m,ms,k)*CUcost(m))
+sum((l,ls,m,ms,k)$((not fl(l)>0) and lls(l,ls) and mms(m,ms) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)<sqstci(m)),q(l,ls,m,ms,k)*HUcost(l))
;

*bounds
flsk.lo(l,ls,k)=0;
flsk.up(l,ls,k)=fl(l);
fmsk.lo(m,ms,k)=0;
fmsk.up(m,ms,k)=fm(m);
flr.lo(l,lss,nn,ls,n)=0;
flr.up(l,lss,nn,ls,n)=fl(l);
fmr.lo(m,mss,nn,ms,n)=0;
fmr.up(m,mss,nn,ms,n)=fm(m);
rqhs.lo(l,ls,n)=0;
rqhs.up(l,ls,n)=MRLn(l,n);
rqcs.lo(m,ms,n)=0;
rqcs.up(m,ms,n)=MRMn(m,n);
rqhss.lo(l,ls,n)=0;
rqhss.up(l,ls,n)=MRLn(l,n);
rqcss.lo(m,ms,n)=0;
rqcss.up(m,ms,n)=MRMn(m,n);
q.lo(l,ls,m,ms,k)=0;
q.up(l,ls,m,ms,k)=Uk(l,m,k);
qq.lo(l,ls,m,ms,k,h)=0;
qq.up(l,ls,m,ms,k,h)=Uk(l,m,k);
zzz.lo(l,ls,m,ms,k)=0;
zzz.up(l,ls,m,ms,k)=card(h);
*bounds

*fixed variables
flsk.fx(l,ls,k)$(lls(l,ls) and sqsthi(l)>ord(k))=0;
fmsk.fx(m,ms,k)$(mms(m,ms) and sqstci(m)<=ord(k))=0;
flsk.fx(l,ls,k)$(not lls(l,ls))=0;
fmsk.fx(m,ms,k)$(not mms(m,ms))=0;
flsk.fx(l,ls,k)$(not fl(l)>0)=0;
fmsk.fx(m,ms,k)$(not fm(m)>0)=0;

flr.fx(l,lss,nn,ls,n)$(sqsthi(l)>=ord(n))=0;
flr.fx(l,lss,nn,ls,n)$(sqsthi(l)>=ord(nn))=0;
flr.fx(l,lss,nn,ls,n)$(ord(n)>ord(nn))=0;
flr.fx(l,lss,nn,ls,n)$(not lls(l,ls) or (not lls(l,lss)))=0;
flr.fx(l,lss,nn,ls,n)$(ord(n)=card(n))=0;
flr.fx(l,lss,nn,ls,n)$(ord(nn)=card(n))=0;
flr.fx(l,lss,nn,ls,n)$(ord(lss)=ord(ls))=0;
flr.fx(l,lss,nn,ls,n)$(not fl(l)>0)=0;

fmr.fx(m,mss,nn,ms,n)$(sqstci(m)<=ord(n))=0;
fmr.fx(m,mss,nn,ms,n)$(sqstci(m)<=ord(nn))=0;
fmr.fx(m,mss,nn,ms,n)$(ord(n)<ord(nn))=0;
fmr.fx(m,mss,nn,ms,n)$(not mms(m,ms) or (not mms(m,mss)))=0;
fmr.fx(m,mss,nn,ms,n)$(ord(n)=1)=0;
fmr.fx(m,mss,nn,ms,n)$(ord(nn)=1)=0;
fmr.fx(m,mss,nn,ms,n)$(ord(mss)=ord(ms))=0;
fmr.fx(m,mss,nn,ms,n)$(not fm(m)>0)=0;

rqhs.fx(l,ls,n)$(fl(l)>0 and lls(l,ls) and ord(n)<sqsthi(l))=0;
rqhss.fx(l,ls,n)$(fl(l)>0 and lls(l,ls) and ord(n)<sqsthi(l))=0;
rqhs.fx(l,ls,n)$(not lls(l,ls))=0;
rqhss.fx(l,ls,n)$(not lls(l,ls))=0;
rqhs.fx(l,ls,n)$(not fl(l)>0)=0;
rqhss.fx(l,ls,n)$(not fl(l)>0)=0;
rqcs.fx(m,ms,n)$(fm(m)>0 and mms(m,ms) and ord(n)>sqstci(m))=0;
rqcss.fx(m,ms,n)$(fm(m)>0 and mms(m,ms) and ord(n)>sqstci(m))=0;
rqcs.fx(m,ms,n)$(not mms(m,ms))=0;
rqcss.fx(m,ms,n)$(not mms(m,ms))=0;
rqcs.fx(m,ms,n)$(not fm(m)>0)=0;
rqcss.fx(m,ms,n)$(not fm(m)>0)=0;

q.fx(l,ls,m,ms,k)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and (sqsthi(l)>ord(k) or sqstci(m)<=ord(k)))=0;
q.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
q.fx(l,ls,m,ms,k)$((not fl(l)>0) and (not fm(m)>0))=0;
q.fx(l,ls,m,ms,k)$((not fl(l)>0) and (sqsthi(l)>ord(k) or ord(k)>=sqsthe(l)))=0;
q.fx(l,ls,m,ms,k)$((not fm(m)>0) and (sqstci(m)<=ord(k) or ord(k)<sqstce(m)))=0;

qq.fx(l,ls,m,ms,k,h)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and (sqsthi(l)>ord(k) or sqstci(m)<=ord(k)))=0;
qq.fx(l,ls,m,ms,k,h)$((not lls(l,ls)) or (not mms(m,ms)))=0;
qq.fx(l,ls,m,ms,k,h)$((not fl(l)>0) or (not fm(m)>0))=0;

z.fx(l,ls,m,ms,k)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and (sqsthi(l)>ord(k) or sqstci(m)<=ord(k)))=0;
z.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
z.fx(l,ls,m,ms,k)$((not fl(l)>0) and (not fm(m)>0))=0;
z.fx(l,ls,m,ms,k)$((not fl(l)>0) and (sqsthi(l)>ord(k) or ord(k)>=sqsthe(l)))=0;
z.fx(l,ls,m,ms,k)$((not fm(m)>0) and (sqstci(m)<=ord(k) or ord(k)<sqstce(m)))=0;

zz.fx(l,ls,m,ms,k)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and (sqsthi(l)>ord(k) or sqstci(m)<=ord(k)))=0;
zz.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
zz.fx(l,ls,m,ms,k)$((not fl(l)>0) and (not fm(m)>0))=0;
zz.fx(l,ls,m,ms,k)$((not fl(l)>0) and (sqsthi(l)>ord(k) or ord(k)>=sqsthe(l)))=0;
zz.fx(l,ls,m,ms,k)$((not fm(m)>0) and (sqstci(m)<=ord(k) or ord(k)<sqstce(m)))=0;

x.fx(l,ls,m,ms,k,h)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and (sqsthi(l)>ord(k) or sqstci(m)<=ord(k)))=1;
x.fx(l,ls,m,ms,k,h)$((not lls(l,ls)) or (not mms(m,ms)))=1;
x.fx(l,ls,m,ms,k,h)$((not fl(l)>0) or (not fm(m)>0))=1;

zzz.fx(l,ls,m,ms,k)$(fl(l)>0 and fm(m)>0 and lls(l,ls) and mms(m,ms) and (sqsthi(l)>ord(k) or sqstci(m)<=ord(k)))=0;
zzz.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
zzz.fx(l,ls,m,ms,k)$((not fl(l)>0) or (not fm(m)>0))=0;

zlsk.fx(l,ls,n)$(not lls(l,ls))=0;
zlsk.fx(l,ls,n)$(not fl(l)>0)=0;
zlsk.fx(l,ls,n)$(fl(l)>0 and lls(l,ls) and (ord(n)<=sqsthi(l) or ord(n)=card(n)))=0;
mlsk.fx(l,ls,n)$(not lls(l,ls))=0;
mlsk.fx(l,ls,n)$(not fl(l)>0)=0;
mlsk.fx(l,ls,n)$(fl(l)>0 and lls(l,ls) and (ord(n)<=sqsthi(l) or ord(n)=card(n)))=0;

zmsk.fx(m,ms,n)$(not mms(m,ms))=0;
zmsk.fx(m,ms,n)$(not fm(m)>0)=0;
zmsk.fx(m,ms,n)$(fm(m)>0 and mms(m,ms) and (ord(n)>=sqstci(m) or ord(n)=1))=0;
mmsk.fx(m,ms,n)$(not mms(m,ms))=0;
mmsk.fx(m,ms,n)$(not fm(m)>0)=0;
mmsk.fx(m,ms,n)$(fm(m)>0 and mms(m,ms) and (ord(n)>=sqstci(m) or ord(n)=1))=0;

zzc.fx(l)$(not fl(l)>0)=0;
zzh.fx(m)$(not fm(m)>0)=0;
*fixed variables
*q.fx('1','2','4','1','7')=529.7;
*q.fx('2','1','5','1','8')=7036.4;

*q.fx('3','1','1','1','1')=4186.4;
*q.fx('4','1','2','1','3')=2098.3;
*q.fx('4','2','3','1','3')=1981.4;
$ontext
zz.fx('1','2','4','1','7')=1;
zz.fx('2','1','5','1','8')=1;

zz.fx('3','1','1','1','1')=1;
zz.fx('4','1','2','1','3')=1;
zz.fx('4','2','3','1','3')=1;


z.fx('1','1','2','1','4')=1;
z.fx('1','1','2','1','5')=1;
z.fx('1','1','2','1','6')=1;
z.fx('1','2','3','1','4')=1;
z.fx('1','2','3','1','5')=1;
z.fx('1','2','3','1','6')=1;

z.fx('2','1','1','1','2')=1;
z.fx('2','1','1','1','3')=1;
z.fx('2','1','1','1','4')=1;
z.fx('2','1','1','1','5')=1;
$offtext



option reslim=120;
option mip=cplex;
option nlp=coinipopt;
*option nlp=conopt;
option minlp=dicopt;
option rminlp=conopt;

option iterlim=2e9;
option limrow=0;
option limcol=0;
option solprint=off;
option sysout=off;

model FirstObj
/
masse1,masse2,masse3,masse4,masse5,masse6,masse7,masse8,masse9,masse10,masse11,masse12

energye1,energye2,energye3,energye4,energye5,energye6,energye7,energye8,energye9,energye10

logicale1,logicale2,logicale3,logicale4,logicale5,logicale6,logicale7,logicale8,logicale9
*,logicale10,logicale11

countinge1,countinge2,countinge3,countinge4,countinge5,countinge6,countinge7,countinge8,countinge9

qcountinge1,qcountinge2,qcountinge3,qcountinge4,qcountinge5,qcountinge6,qcountinge7,qcountinge8,qcountinge9

*constrainte1,constrainte2,
*constrainte3

firstobjecte
/;
model Obj
/
masse1,masse2,masse3,masse4,masse5,masse6,masse7,masse8,masse9,masse10,masse11,masse12

energye1,energye2,energye3,energye4,energye5,energye6,energye7,energye8,energye9,energye10

logicale1,logicale2,logicale3,logicale4,logicale5,logicale6,logicale7,logicale8,logicale9
*,logicale10,logicale11

countinge1,countinge2,countinge3,countinge4,countinge5,countinge6,countinge7,countinge8,countinge9

qcountinge1,qcountinge2,qcountinge3,qcountinge4,qcountinge5,qcountinge6,qcountinge7,qcountinge8,qcountinge9

constrainte1,constrainte2,constrainte3,constrainte4,constrainte5
*
objecte
/;
*FirstObj.optfile=1;
*FirstObj.optcr=0.001;
Obj.optfile=1;
*Obj.optcr=0.001;
*Firstobj.holdfixed=1;
Obj.holdfixed=1;



*solve FirstObj using minlp minimizing firstobject;
*DISPLAY firstobject.l,flsk.l,fmsk.l,flr.l,fmr.l,rqhs.l,rqcs.l,rqhss.l,rqcss.l,q.l,z.l,zz.l,zlsk.l,zmsk.l,mlsk.l,mmsk.l,qq.l,x.l;

solve Obj using minlp minimizing object;
DISPLAY object.l,flsk.l,fmsk.l,flr.l,fmr.l,rqhs.l,rqcs.l,rqhss.l,rqcss.l,q.l,z.l,zz.l,zlsk.l,zmsk.l,mlsk.l,mmsk.l,qq.l,x.l,zzc.l,zzh.l;

$ontext
set t /1*5/;
scalar globmin/inf/;
parameter tacset(t) xx
          mods(t)     xx
          sols(t)     xx;
loop(t,
solve Obj using minlp minimizing object;
DISPLAY object.l,flsk.l,fmsk.l,rqhs.l,rqcs.l,rqhss.l,rqcss.l,q.l,z.l,zz.l,zlsk.l,zmsk.l,mlsk.l,mmsk.l,qq.l,flr.l,fmr.l,x.l,zzc.l,zzh.l;
mods(t)=Obj.modelstat;
sols(t)=Obj.solvestat;
if (object.l lt globmin and Obj.modelstat eq 8 and Obj.solvestat eq 1,
globmin = object.l;);
tacset(t)=object.l;
);
Display tacset,globmin,mods,sols;
$offtext
$ontext
set t /1*200/;
scalar globmin/inf/;
globmin=object.l;
parameter tacset(t) xx
          mods(t)     xx
          sols(t)     xx;
loop(t,
solve Obj using minlp minimizing object;
mods(t)=Obj.modelstat;
sols(t)=Obj.solvestat;
if (object.l lt globmin and Obj.modelstat eq 8 and Obj.solvestat eq 1,
globmin = object.l;
DISPLAY object.l,flsk.l,fmsk.l,rqhs.l,rqcs.l,rqhss.l,rqcss.l,q.l,z.l,zz.l,zlsk.l,zmsk.l,mlsk.l,mmsk.l,qq.l,flr.l,fmr.l,x.l,zzc.l,zzh.l;
);
tacset(t)=object.l;
abort$(object.l<1120000) "Best";
);
Display tacset,globmin,mods,sols;
$offtext