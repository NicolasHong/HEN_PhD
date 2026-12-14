
********************************************************************************
scalars
cp    heat capacity of water                                                    /4.2/
dT    temperature approach                                                      /10/
HOP   hour of operation                                                         /8000/
AF    rate                                                                      /1/
*heat transfer coefficient
hcu   Heat transfer coefficient for hot utility                                 /1/
hhu   Heat transfer coefficient for cold utility                                /1/
hws   Heat transfer coefficient for water stream                                /1/
*heat exchanger cost
fch   fixed cost for a heat exchanger  heater cooler                            /8000/
ach   area cost coefficient for a heat exchanger  heater cooler                 /1200/
exh   exponential                                                               /0.6/
*hot utility and cold utility
chu   cost for hot utility                                                      /120/
ccu   cost for cold utility                                                     /30/
tihu  inlet temperature for hot utility                                         /120/
tohu  outlet temperature for hot utility                                        /120/
ticu  inlet temperature for cold utility                                        /10/
tocu  outlet temperature for cold utility                                       /20/
*lca parameter
efw   environmental impact for freshwater                                       /0/
etu   environmental impact for wastewater treatment                             /0/
ehu   annualized environmental impact for hoy utility                           /0/
ecu   annualized environmental impact for cold utility                          /0/
ess   environmental for stainless steel                                         /0/
;
********************************************************************************
Sets
l     hot stream set(l=s+d)                                                     /1*24/
m     cold stream set(m=s+d)                                                    /1*24/
c     containmants                                                              /1*4/
i     source (include fresh resource)                                           /1*10,11,12/
j     sink (include waste sink)                                                 /1*10,11,12/
n     temperature levels                                                        /1*30/
k     temperature intervals                                                     /1*29/
ls    hot stream substream                                                      /1*4/
ms    cold stream substream                                                     /1*3/

alias(l,l1);
alias(m,m1);
alias(i,i1);
alias(j,j1);
alias(n,n1);

sets
fr(i)  fresh resource
ws(j)  waste sink
wts(i) wastewater treatment source
wtd(j) wastewater treatment demand;
fr(i)=no $(ord(i)<>11 and ord(i)<>12);
fr(i)=yes$(ord(i)=11 or ord(i)=12);
ws(j)=no $(ord(j)<>11 and ord(j)<>12);
ws(j)=yes$(ord(j)=11 or ord(j)=12);
wts(i)=no;
wtd(j)=no;
sets
lls(l,ls)   /1.1,2.1,3.1,4.1,5.1,6.1,7.1,8.1,9.1,10.1,11.1,12.1,13.1,14.1,15.1,16.1,17.1,18.1,19.1,20.1,21.1,22.1,24.1,24.2,24.3,24.4/
mms(m,ms)   /1.1,2.1,3.1,4.1,5.1,6.1,7.1,8.1,9.1,10.1,11.1,11.2,12.1,12.2,13.1,14.1,15.1,16.1,17.1,18.1,19.1,20.1,21.1,22.1,23.1,24.1/
lil1j(l,i,l1,j)    hot soucre stream and hot demand stream matches
mim1j(m,i,m1,j)    cold soucre stream and cold demand stream matches
hsl(l)             hot stream l exist
csm(m)             cold stream m exist
;
********************************************************************************
Parameters
cf(i)         fresh resource cost
/
11 0.1
12 0.5
/

ti(i)         temperature of source
/
1  70
2  60
3  90
4  80
5  70
6  100
7  40
8  80
9  50
10 60
11 30
12 20
/
tj(j)         temperature of sink
/
1  70
2  60
3  90
4  80
5  70
6  100
7  40
8  80
9  50
10 60
11 30
12 30
/
cwt(i)   per unit wastewater treatment cost

ct(i)    cost coefficient for wastewater treatment unit

alpha(i) cost exponent for wastewater treatment unit


ti1(i)        temperature of source minus dt
tj1(j)        temperature of sink minus dt
Tmax          maximum temperature
Tmin          minimum tempearture
tn(n)         tempeature of temperature levels
tk(k)         tempeature of temperature intervals
NN            actual number of temperature levels
NK            actual number of temperature intervals
thi(l)        hot stream start temperature
the(l)        hot stream target temperature
tci(m)        cold stream start temperature
tce(m)        cold stream end temperature
sqsthi(l)     start temperature sequence of hot stream l
sqsthe(l)     end temperature sequence of hot stream l
sqstci(m)     start temperature sequence of cold stream m
sqstce(m)     end temperature sequence of cold stream m
hot(i,j)      hot or cold stream judge parameter
MFL(l)        maximum flowrate for hot streams
MFM(m)        maximum flowrate for cold streams
HL(l)         heat stream load
CL(m)         cold stream load
Uk(l,m,k)     maximum heat load of heat exchanger
HLk(l,k)      heat stream load
CLk(m,k)      cold stream load
MRLn(l,n)     maximum residual heat
MRMn(m,n)     maximum residual heat
;
cwt(i)=0;

ct(i)=0;

alpha(i)=0;

Table
cioutm(i,c)      outlet concentration of each source
     1      2      3      4
 1   25000  20000  28500  230000
 2   8000   9000   24080  3000
 3   3500   2500   1500   1500
 4   15000  5000   700    1500
 5   2000   7000   9000   10000
 6   12000  10000  8000   200
 7   2000   3000   1000   12000
 8   3450   4000   700    7000
 9   1000   1000   4000   100
10   100    100    100    100
11   10     10     10     10
12   0      0      0      0
 ;
Table
cjinm(j,c)       limited inlet concentration of each sink
     1      2      3      4
 1   200    500    100    1500
 2   350    3000   500    400
 3   350    450    150    500
 4   800    650    450    300
 5   1300   2000   2000   4000
 6   3000   2000   100    0
 7   450    0      250    650
 8   100    250    200    500
 9   150    450    3000   100
10   0      0      0      0
11   25000  20000  28500  230000
12   25000  20000  28500  230000
 ;
Table
load1(i,c)       limited inlet concentration of each sink
     1        2        3        4
 1   616.776  484.965  706.308  5682.795
 2   313.497  245.880  966.3084 106.548
 3   123.480  80.360   52.920   39.200
 4   56.800   17.400   1.000    4.800
 5   2.744    19.600   27.440   23.520
 6   1237.500 1100.000 1086.250 27.500
 7   450.988  872.880  218.220  3302.396
 8   79.7635  89.2875  11.905   153.5745
 9   55.624   35.992   65.440   0
10   0.400    0.400    0.400    0.400
;
Parameter
rr(i,c)          removeal rate
;
rr(i,c)=0;
parameter load(i,c);
load(i,c)=load1(i,c)*1000/3600;
*ti1,tj1
loop(i,
     ti1(i)=ti(i)-dT;
    );
loop(j,
     tj1(j)=tj(j)-dT;
    );

*Tmax,Tmin
Tmax=max(smax(i,ti(i)),smax(j,tj(j)));
Tmin=min(smin(i,ti1(i)),smin(j,tj1(j)));

*tn
Scalar temp   a temporary parameter/0/ ;
Scalar temp2  a temporary parameter/0/ ;
scalar ind    a indicator  /1/;

tn(n)$(ord(n)=1)=Tmax;
temp2=Tmax;

loop(n$(ord(n)>1 and ind=1),
     temp=Tmin;
     ind=0;
     loop(i$(ti(i)<Tmax and ti(i)>Tmin and ti(i)>temp and ti(i)<temp2),
          temp=ti(i);
          ind=1;
         );
     loop(j$(tj(j)<Tmax and tj(j)>Tmin and tj(j)>temp and tj(j)<temp2),
          temp=tj(j);
          ind=1;
         );

     loop(i1$(ti1(i1)<Tmax and ti1(i1)>Tmin and ti1(i1)>temp and ti1(i1)<temp2),
          temp=ti1(i1);
          ind=1;
         );
     loop(j1$(tj1(j1)<Tmax and tj1(j1)>Tmin and tj1(j1)>temp and tj1(j1)<temp2),
          temp=tj1(j1);
          ind=1;
         );
     tn(n)=temp;
     temp2=temp;
     NN=ord(n);
    );
$ontext
*tk
loop((k,n)$(ord(k)=ord(n) and ord(k)<=NN),
     tk(k)=tn(n);
    );
NK=NN-1;

ind=0;
loop(k,
     if((tk(k)-tk(k+1))>10,
        ind=ind+1;
        NN=NN+1
        loop(n$(ord(n)=ord(k)+ind),
             tn(n)=(tk(k)+tk(k+1))/2;
            )
        loop((n,k1)$(ord(n)>=(ord(k)+ind+1) and ord(n)=(ord(k1)+ind) and ord(n)<=NN),
             tn(n)=tk(k1);
            );
       );
    );
$offtext
*tk
loop((k,n)$(ord(k)=ord(n) and ord(k)<NN),
     tk(k)=tn(n);
    );
NK=NN-1;

*thi,the
loop((l,i)$(ord(l)=ord(i) and ord(l)<=card(i)),
     thi(l)=ti1(i);
     the(l)=min(ti1(i),smin(j,tj1(j)));
    );
loop((l,j)$(ord(l)=ord(j)+card(i) and ord(l)>card(i)),
     thi(l)=max(tj1(j),smax(i,ti1(i)));
     the(l)=tj1(j);
    );

*tci,tce
loop((m,i)$(ord(m)=ord(i) and ord(m)<=card(i)),
     tci(m)=ti(i);
     tce(m)=max(ti(i),smax(j,tj(j)));
    );
loop((m,j)$(ord(m)=ord(j)+card(i) and ord(m)>card(i)),
     tci(m)=min(tj(j),smin(i,ti(i)));
     tce(m)=tj(j);
    );

*sqsthi,sqsthe,sqstci,sqstce
loop(l,
     loop(n$(ord(n)<=NN and thi(l)=tn(n)),
          sqsthi(l)=ord(n);
         );
    );
loop(l,
     loop(n$(ord(n)<=NN and the(l)=tn(n)),
          sqsthe(l)=ord(n);
         );
    );
loop(m,
     loop(n$(ord(n)<=NN and tci(m)=tn(n)),
          sqstci(m)=ord(n);
         );
    );
loop(m,
     loop(n$(ord(n)<=NN and tce(m)=tn(n)),
          sqstce(m)=ord(n);
         );
    );

*hot(i,j)
loop((i,j),
     if (ti(i)>tj(j),
         hot(i,j)=1;
     else if (ti(i)<tj(j),
         hot(i,j)=-1;
     else
         hot(i,j)=0;
             );
         );
    );

*hsl,csm
loop(l,
     if(thi(l)=the(l),
        hsl(l)=no;
     else
        hsl(l)=yes;
       );
    );
loop(m,
     if(tci(m)=tce(m),
        csm(m)=no;
     else
        csm(m)=yes;
       );
    );

*lil1j,mim1j
lil1j(l,i,l1,j)=yes$(hsl(l) and hsl(l1) and ord(l)=ord(i) and ord(l1)=ord(j)+card(i));
mim1j(m,i,m1,j)=yes$(csm(m) and csm(m1) and ord(m)=ord(i) and ord(m1)=ord(j)+card(i));

Display tn,thi,the,tci,tce,sqsthi,sqsthe,sqstci,sqstce,hot,hsl,csm;

*lower bound and upper bound
Parameter fijlp(i,j),fijup(i,j),filp(i),fiup(i),fjlp(j),fjup(j);
fijlp(i,j)=0;
fijup(i,j)=0;
fijlp(i,j)$(not fr(i) and not ws(j) and not wts(i) and not wtd(j) and ord(i)=ord(j))=smax(c,load(i,c)*1000/cioutm(i,c));
fijup(i,j)$(not fr(i) and not ws(j) and not wts(i) and not wtd(j) and ord(i)=ord(j))=smax(c$(cioutm(i,c)<>cjinm(j,c)),load(i,c)*1000/(cioutm(i,c)-cjinm(j,c)));
*water-using operation lower bound
filp(i)$(not fr(i) and not wts(i))=sum(j,fijlp(i,j));
fjlp(j)$(not ws(j) and not wtd(j))=sum(i,fijlp(i,j));
*freshwater lower bound with wastewater treatement
filp(i)$(fr(i))=sum(j$(not ws(j) and not wtd(j) and smin(c,cjinm(j,c))=0),fjlp(j));
fjlp(j)$(ws(j))=sum(j1$(not ws(j1) and not wtd(j1) and smin(c,cjinm(j1,c))=0),fjlp(j1));
*water-using operation upper bound
fiup(i)$(not fr(i) and not wts(i))=sum(j,fijup(i,j));
fjup(j)$(not ws(j) and not wtd(j))=sum(i,fijup(i,j));
*wastewater treatment upper bound
fiup(i)$(wts(i))=sum(i1$(not wts(i1)),fiup(i1));
fjup(j)$(wtd(j))=sum(i1$(not wts(i1)),fiup(i1));
*freshwater upper bound
fiup(i)$(fr(i))=sum(j$(not ws(j) and not wtd(j)),fjlp(j));
fjup(j)$(ws(j))=sum(j1$(not ws(j1) and not wtd(j1)),fjlp(j1));

********************************************************************************
Positive Variables
fi(i)          outlet flowrate of each source
fj(j)          inlet flowrate of each sink
ciout(i,c)     outlet concentration of source
sd(i,j)        flowrate from source i to demand j
;
Variable
fresh         fresh consumption
waste         waste flowrate
;
Parameter
cjin(j,c)      inlet concentration of demand
;

Equations
*water-using network, wastewater treatment network
e1,e2,e3,e4,e5,e6,e7
freshe
wastee
;

e1(i)                                                                           ..  fi(i)=e=sum(j,sd(i,j));
e2(j)                                                                           ..  fj(j)=e=sum(i,sd(i,j));
e3(i,j)$(not fr(i) and not ws(j) and ord(i)=ord(j))                             ..  fi(i)=e=fj(j);
e4(i,j,c)$(not fr(i) and not wts(i) and ord(i)=ord(j))                          ..  sum(i1$(ord(i1)<>ord(i)),sd(i1,j))*ciout(i,c)=e=sum(i1$(not fr(i1) and ord(i1)<>ord(i)),sd(i1,j)*ciout(i1,c))+sum(i1$(fr(i1)),sd(i1,j)*cioutm(i1,c))+load(i,c)*1000;
e5(i,j,c)$(wts(i) and ord(i)=ord(j))                                            ..  sum(i1$(ord(i1)<>ord(i)),sd(i1,j))*ciout(i,c)=e=sum(i1$(not fr(i1) and ord(i1)<>ord(i)),sd(i1,j)*ciout(i1,c)*(1-rr(i,c)));
e6(j,c)$(not wtd(j))                                                            ..  sum(i$(not fr(i) and ord(i)<>ord(j)),sd(i,j)*ciout(i,c))=l=sum(i$(ord(i)<>ord(j)),sd(i,j))*cjinm(j,c);
e7                                                                              ..  fresh=e=waste;
freshe                                                                          ..  fresh=e=sum(i$fr(i),fi(i));
wastee                                                                          ..  waste=e=sum(j$ws(j),fj(j));

*model 1 to determine the minimum freshwater

*water-using operation bounds
fi.lo(i)$(not fr(i) and not wts(i))=filp(i);
fi.up(i)$(not fr(i) and not wts(i))=fiup(i);
fj.lo(j)$(not ws(j) and not wtd(j))=fjlp(j);
fj.up(j)$(not ws(j) and not wtd(j))=fjup(j);
*wastewater treamment bounds
fi.lo(i)$(wts(i))=0;
fi.up(i)$(wts(i))=fiup(i);
fj.lo(j)$(wtd(j))=0;
fj.up(j)$(wtd(j))=fjup(j);
*freshwater bounds
fi.lo(i)$(ord(i)=card(i))=filp(i);
fj.lo(j)$(ord(j)=card(i))=fjlp(j);
fi.up(i)$(ord(i)=card(i))=fiup(i);
fj.up(j)$(ord(j)=card(j))=fjup(j);
*fresh.lo=sum(i$(fr(i)),filp(i));
*waste.lo=sum(i$(fr(i)),filp(i));
*fresh.up=sum(i$(fr(i)),fiup(i));
*waste.up=sum(i$(fr(i)),fiup(i));

Display filp,fjlp,fiup,fjup;
*stream from source to demand
sd.lo(i,j)=0;
sd.up(i,j)=min(fiup(i),fjup(j));
*fixed variable
*forbid water-using operations recycling
sd.fx(i,j)$(not fr(i) and not wts(i) and ord(i)=ord(j))=0;
*forbid wastewater treatment recycling
sd.fx(i,j)$(wts(i) and ord(i)=ord(j))=0;
*forbid freshwater to wastewater
sd.fx(i,j)$(fr(i) and ws(j))=0;
*forbid freshwater to wastewater treatment
sd.fx(i,j)$(fr(i) and wtd(j))=0;
*forbid using wastewater treatment
*sd.fx(i,j)$(wts(i))=0;
*sd.fx(i,j)$(wtd(j))=0;
*fi.fx(i)$(wts(i))=0;
*fj.fx(j)$(wtd(j))=0;

loop((i,j)$(not ws(j) and not wtd(j) and ord(i)=ord(j)),
     if(smin(c,cjinm(j,c))=0,
     fj.fx(j)=fjlp(j);
     fi.fx(i)=filp(i);
       );
    );
loop(j$(not ws(j) and not wtd(j)),
     if(smin(c,cjinm(j,c))=0,
        loop(i$(ord(i)=card(i)),
             sd.fx(i,j)=fjlp(j);
            );
        loop(i$(ord(i)<>card(i)),
             sd.fx(i,j)=0;
            );
       );
    );

parameter ccc(i,c);
ccc(i,c)$(not fr(i) and not wts(i))=load(i,c)*1000/fiup(i);
Display ccc;
ciout.lo(i,c)$(not fr(i) and not wts(i))=load(i,c)*1000/fiup(i);
ciout.lo(i,c)$(wts(i))=0;
*smin(i1$(not fr(i1) and not wts(i1)),ccc(i1,c))*(1-rr(i,c));
ciout.up(i,c)$(not fr(i) and not wts(i))=cioutm(i,c);
ciout.up(i,c)$(wts(i))=smax(i1,cioutm(i1,c))*(1-rr(i,c));

option reslim=72000;
option mip=cplex;
option minlp=dicopt;
option mpec=nlpec;
option nlp=coinipopt;
*option nlp=conopt;
option decimals=3;
option iterlim=2e9;
option limrow=0;
option limcol=0;
option solprint=off;
$ontext
Model MINF
/
e1,e2,e3,e4,e5,e6,e7
freshe
wastee
/;

MINF.holdfixed=1;
solve MINF using nlp minimizing fresh;

cjin(j,c)=sum(i$(not fr(i) and ord(i)<>ord(j)),sd.l(i,j)*ciout.l(i,c))/(fj.l(j)+1e-6);

DISPLAY fresh.l,waste.l,sd.l,ciout.l,cjin;
fi.lo(i)$(fr(i))=fi.l(i);
fj.lo(j)$(ws(j))=fj.l(j);
fresh.lo=fresh.l;
waste.lo=waste.l;
$offtext

********************************************************************************
Positive Variables
fl(l)          flowrate of hot  stream l
fm(m)          flowrate of cold stream m
flk(l,k)       flowrate of hot stream l in interval k
fmk(m,k)       flowrate of cold stream m in interval k
flsk(l,ls,k)   flowrate of hot stream substream
fmsk(m,ms,k)   flowrate of cold stream substream
trh(l,l1,n)    transfer flowrate from hot source stream to hot demand stream in temperature level n
trc(m,m1,n)    transfer flowrate from cold source stream to cold demand stream in temperature level n
hhd(l)          residual heat of hot stream flowing to demand j
hcd(m)          residual heat of cold stream flowing to demand j
rqhs(l,ls,n)    residual heat for hot stream l from level n
rqcs(m,ms,n)    residual heat for cold stream m from level n
q(l,ls,m,ms,k)  heat exchanged in level k
qh(m)           hot utility
qc(l)           hot utility
;
Parameter
maxa(l,ls,m,ms),slope(l,ls,m,ms),wtslope(i),qhslope(m),qcslope(l),a(l,ls,m,ms),ah(m),ac(l),huc,cuc,freshc,wopc,wfc,exc;

Binary variables
z(l,ls,m,ms,k),zh(m),zc(l),zz(l,ls,m,ms,k),zlsk(l,ls,k),zmsk(m,ms,k),mlsk(l,ls,k),mmsk(m,ms,k);

Equations
*mass flow pattern
fle1,fle2,fme1,fme2
flke1,flke2,flke3,fmke1,fmke2,fmke3
trhe1,trce1,trhe2,trce2
*heat flow pattern
transe1,transe2,transe3,transe4,transe5,transe6,transe7
logicale1,logicale2,logicale3,logicale4,logicale5,logicale6,logicale7,logicale8
*identification of heat exchagners
logicalflske1,logicalflske2,logicalflske3,logicalflske4,logicalflske5,logicalflske6,logicalflske7
logicalfmske1,logicalfmske2,logicalfmske3,logicalfmske4,logicalfmske5,logicalfmske6,logicalfmske7
logicalze1,logicalze2,logicalze3,logicalze4,logicalze5,logicalze6
;

fle1(l,i)$(hsl(l) and ord(l)<=card(i) and ord(l)=ord(i))                                   ..  fl(l)=e=sum(j,hot(i,j)*(1+hot(i,j))*sd(i,j)/2);
fle2(l,j)$(hsl(l) and ord(l)>card(i) and ord(l)=ord(j)+card(i))                            ..  fl(l)=e=sum(i,hot(i,j)*(1+hot(i,j))*sd(i,j)/2);
fme1(m,i)$(csm(m) and ord(m)<=card(i) and ord(m)=ord(i))                                   ..  fm(m)=e=-sum(j,hot(i,j)*(1-hot(i,j))*sd(i,j)/2);
fme2(m,j)$(csm(m) and ord(m)>card(i) and ord(m)=ord(j)+card(i))                            ..  fm(m)=e=-sum(i,hot(i,j)*(1-hot(i,j))*sd(i,j)/2);

flke1(l,k)$(hsl(l) and ord(l)<=card(i) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))         ..  flk(l,k)=e=fl(l)-sum((n,l1)$(ord(n)<=ord(k) and ord(n)>=sqsthi(l) and ord(l1)>card(i)),trh(l,l1,n));
flke2(l,k)$(hsl(l) and ord(l)>card(i)  and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))         ..  flk(l,k)=e=fl(l)-sum((n,l1)$(ord(n)>ord(k)  and ord(l1)<=card(i)),trh(l1,l,n));
flke3(l,k)$(hsl(l) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))                             ..  sum(ls,flsk(l,ls,k))=e=flk(l,k);
fmke1(m,k)$(csm(m) and ord(m)<=card(i) and sqstci(m)>ord(k) and sqstce(m)<=ord(k))         ..  fmk(m,k)=e=fm(m)-sum((n,m1)$(ord(n)>ord(k) and ord(n)<=sqstci(m) and ord(m1)>card(i)),trc(m,m1,n));
fmke2(m,k)$(csm(m) and ord(m)>card(i)  and sqstci(m)>ord(k) and sqstce(m)<=ord(k))         ..  fmk(m,k)=e=fm(m)-sum((n,m1)$(ord(n)<=ord(k) and ord(m1)<=card(i)),trc(m1,m,n));
fmke3(m,k)$(csm(m) and sqstci(m)>ord(k) and sqstce(m)<=ord(k))                             ..  sum(ms,fmsk(m,ms,k))=e=fmk(m,k);

trhe1(l,i,l1,j,n)$(lil1j(l,i,l1,j) and ord(n)<=NN)                                         ..  trh(l,l1,n)=l=sd(i,j);
trce1(m,i,m1,j,n)$(mim1j(m,i,m1,j) and ord(n)<=NN)                                         ..  trc(m,m1,n)=l=sd(i,j);
trhe2(l,i,l1,j)$(lil1j(l,i,l1,j))                                                          ..  sum(n$(ord(n)>=sqsthi(l) and ord(n)<=NN),trh(l,l1,n))=e= sd(i,j)*hot(i,j)*(1+hot(i,j))/2;
trce2(m,i,m1,j)$(mim1j(m,i,m1,j))                                                          ..  sum(n$(ord(n)<=sqstci(m)),trc(m,m1,n))=e=-sd(i,j)*hot(i,j)*(1-hot(i,j))/2;

transe1(l,ls,k,n)$(hsl(l) and lls(l,ls) and ord(n)=ord(k) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))     ..  rqhs(l,ls,n+1)-rqhs(l,ls,n)+sum((m,ms)$(mms(m,ms) and sqstci(m)>ord(k) and sqstce(m)<=ord(k)),q(l,ls,m,ms,k))=e=flsk(l,ls,k)*(tn(n)-tn(n+1))*cp;
transe2(m,ms,k,n)$(csm(m) and mms(m,ms) and ord(n)=ord(k) and sqstci(m)>ord(k) and sqstce(m)<=ord(k))     ..  rqcs(m,ms,n)-rqcs(m,ms,n+1)+sum((l,ls)$(lls(l,ls) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k)),q(l,ls,m,ms,k))=e=fmsk(m,ms,k)*(tn(n)-tn(n+1))*cp;
transe3(l)$(hsl(l) and ord(l)>card(i))                                                                    ..  hhd(l)=e=sum((ls,n)$(ord(n)=sqsthe(l)),rqhs(l,ls,n))-qc(l)-sum((l1,n)$(ord(n)>sqsthe(l) and ord(l1)<=card(i) and ord(n)<card(n)),trh(l1,l,n)*cp*(the(l)-tn(n)));
transe4(m)$(csm(m) and ord(m)>card(i))                                                                    ..  hcd(m)=e=sum((ms,n)$(ord(n)=sqstce(m)),rqcs(m,ms,n))-qh(m)-sum((m1,n)$(ord(n)<sqstce(m) and ord(m1)<=card(i)),trc(m1,m,n)*cp*(tn(n)-tce(m)));
transe5(l,m)$((hsl(l) or csm(m)) and ord(l)>card(i) and ord(l)=ord(m))                                    ..  hhd(l)-hcd(m)=e=0;
transe6(m)$(csm(m) and ord(m)<=card(i))                                                                   ..  sum((ms,n)$(ord(n)=sqstce(m)),rqcs(m,ms,n))=e=qh(m);
transe7(l)$(hsl(l) and ord(l)<=card(i))                                                                   ..  sum((ls,n)$(ord(n)=sqsthe(l)),rqhs(l,ls,n))=e=qc(l);

logicale1(l,ls,m,ms,k)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms) and ord(k)<=NK)                     ..  q(l,ls,m,ms,k)-Uk(l,m,k)*z(l,ls,m,ms,k)=l=0;
logicale2(m)$(csm(m))                                                                                     ..  qh(m)-CL(m)*zh(m)=l=0;
logicale3(l)$(hsl(l))                                                                                     ..  qc(l)-HL(l)*zc(l)=l=0;
logicale4(l,m)$((hsl(l) or csm(m)) and ord(l)>card(i) and ord(l)=ord(m))                                  ..  zc(l)+zh(m)=l=1;
logicale5(l,ls,k)$(hsl(l) and lls(l,ls) and sqsthi(l)<=ord(k) and sqsthe(l)>ord(k))                       ..  sum((m,ms)$(mms(m,ms)),z(l,ls,m,ms,k))=l=1;
logicale6(m,ms,k)$(csm(m) and mms(m,ms) and sqstci(m)>ord(k) and sqstce(m)<=ord(k))                       ..  sum((l,ls)$(lls(l,ls)),z(l,ls,m,ms,k))=l=1;
logicale7(l,ls,n,k)$(hsl(l) and lls(l,ls) and ord(n)>sqsthi(l) and ord(n)<sqsthe(l) and ord(n)=ord(k))    ..  rqhs(l,ls,n)=l=MRLn(l,n)*(1-mlsk(l,ls,k));
logicale8(m,ms,n,k)$(csm(m) and mms(m,ms) and ord(n)<sqstci(m) and ord(n)>sqstce(m) and ord(n)=ord(k))    ..  rqcs(m,ms,n)=l=MRMn(m,n)*(1-mmsk(m,ms,k));

logicalflske1(l,ls,k)$(hsl(l) and lls(l,ls) and ord(k)=sqsthi(l))                                         ..  zlsk(l,ls,k)=e=0;
logicalflske2(l,ls,k)$(hsl(l) and lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))                    ..  flsk(l,ls,k-1)-flsk(l,ls,k)-MFL(l)*zlsk(l,ls,k)=l=0;
logicalflske3(l,ls,k)$(hsl(l) and lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))                    ..  flsk(l,ls,k-1)-flsk(l,ls,k)+MFL(l)*zlsk(l,ls,k)=g=0;
logicalflske4(l,ls,k)$(hsl(l) and lls(l,ls) and ord(k)=sqsthi(l))                                         ..  mlsk(l,ls,k)=e=0;
logicalflske5(l,ls,k)$(hsl(l) and lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))                    ..  flsk(l,ls,k-1)-flsk(l,ls,k)-MFL(l)*mlsk(l,ls,k)=l=0;
logicalflske6(l,ls,k)$(hsl(l) and lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))                    ..  flsk(l,ls,k-1)-flsk(l,ls,k)-MFL(l)*(mlsk(l,ls,k)-1)=g=0;
logicalflske7(l,ls,k)$(hsl(l) and lls(l,ls) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))                    ..  mlsk(l,ls,k)=l=zlsk(l,ls,k);

logicalfmske1(m,ms,k)$(csm(m) and mms(m,ms) and ord(k)=sqstce(m))                                         ..  zmsk(m,ms,k)=e=0;
logicalfmske2(m,ms,k)$(csm(m) and mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))                    ..  fmsk(m,ms,k-1)-fmsk(m,ms,k)-MFM(m)*zmsk(m,ms,k)=l=0;
logicalfmske3(m,ms,k)$(csm(m) and mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))                    ..  fmsk(m,ms,k-1)-fmsk(m,ms,k)+MFM(m)*zmsk(m,ms,k)=g=0;
logicalfmske4(m,ms,k)$(csm(m) and mms(m,ms) and ord(k)=sqstce(m))                                         ..  mmsk(m,ms,k)=e=0;
logicalfmske5(m,ms,k)$(csm(m) and mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))                    ..  fmsk(m,ms,k-1)-fmsk(m,ms,k)+MFM(m)*(mmsk(m,ms,k)-1)=l=0;
logicalfmske6(m,ms,k)$(csm(m) and mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))                    ..  fmsk(m,ms,k-1)-fmsk(m,ms,k)+MFM(m)*mmsk(m,ms,k)=g=0;
logicalfmske7(m,ms,k)$(csm(m) and mms(m,ms) and ord(k)>sqstce(m) and ord(k)<sqstci(m))                    ..  mmsk(m,ms,k)=l=zmsk(m,ms,k);

logicalze1(l,ls,m,ms,k)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms) and ord(k)=sqsthi(l))                         ..  zz(l,ls,m,ms,k)=e=z(l,ls,m,ms,k);
logicalze2(l,ls,m,ms,k)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))    ..  zz(l,ls,m,ms,k)=g=z(l,ls,m,ms,k)-1*z(l,ls,m,ms,k-1);
logicalze3(l,ls,m,ms,k)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))    ..  zz(l,ls,m,ms,k)=g=zlsk(l,ls,k)+z(l,ls,m,ms,k)-1;
logicalze4(l,ls,m,ms,k)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))    ..  zz(l,ls,m,ms,k)=g=zmsk(m,ms,k)+z(l,ls,m,ms,k)-1;
logicalze5(l,ls,m,ms,k)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms) and ord(k)>sqsthi(l) and ord(k)<sqsthe(l))    ..  zz(l,ls,m,ms,k)=l=z(l,ls,m,ms,k);
logicalze6(l,ls,m,ms)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms))                                                ..  sum(k$(ord(k)<=NK),zz(l,ls,m,ms,k))=l=1;
********************************************************************************
Variable
number        number for heat exchanger
hotutility    hot utitliy consumption
coldutility   cold utitliy consumption
utility       utility consumption
oc            operating cost
stac          simplified total annual cost
tac           total annual cost;

Equations
numbere
hotutilitye
coldutilitye
utilitye
oce
stace
tace
;
numbere          ..   number=e=sum((l,ls,m,ms,k)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms) and ord(k)<=NK),zz(l,ls,m,ms,k))+sum(m$(csm(m)),zh(m))+sum(l$(hsl(l)),zc(l));
hotutilitye      ..   hotutility=e=sum(m$(csm(m)),qh(m));
coldutilitye     ..   coldutility=e=sum(l$(hsl(l)),qc(l));
utilitye         ..   utility=e=sum(m$(csm(m)),qh(m))+sum(l$(hsl(l)),qc(l));
oce              ..   oc=e=sum(i$(fr(i)),fi(i)*3600/1000*HOP*cf(i))+sum(i$(wts(i)),fi(i)*3600/1000*HOP*cwt(i))+sum(m$(csm(m)),qh(m))*chu+sum(l$(hsl(l)),qc(l))*ccu;
stace            ..   stac=e=sum(i$(fr(i)),fi(i)*3600/1000*HOP*cf(i))+sum(i$(wts(i)),fi(i)*3600/1000*HOP*cwt(i))+sum(m$(csm(m)),qh(m))*chu+sum(l$(hsl(l)),qc(l))*ccu
                            +AF*sum(i$(wts(i)),wtslope(i)*fi(i)*3600/1000)+fch*number
                            +sum((l,ls,m,ms,k,n)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)>=sqstce(m) and ord(k)<sqstci(m)),slope(l,ls,m,ms)*q(l,ls,m,ms,k)/(1/(1/hws+1/hws))/(dt+thi(l)-tci(m)))
                            +sum((m,k,n)$(csm(m) and ord(k)=sqstce(m) and ord(n)=sqstce(m) and sqstci(m)>sqstce(m)),qhslope(m)*qh(m)/(1/(1/hws+1/hhu))/(((tihu-tci(m))*(tohu-tci(m))*(tihu-tci(m)+tohu-tci(m))/2+1e-6)**(1/3)))
                            +sum((l,k,n)$(hsl(l) and ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l) and sqsthi(l)<sqsthe(l)),qcslope(l)*qc(l)/(1/(1/hws+1/hcu))/(((dt+thi(l)-ticu)*(dt+thi(l)-tocu)*(dt+thi(l)-ticu+dt+thi(l)-tocu)/2+1e-6)**(1/3)))
                            ;
tace             ..   tac=e=sum(i$(fr(i)),fi(i)*3600/1000*HOP*cf(i))+sum(i$(wts(i)),fi(i)*3600/1000*HOP*cwt(i))+AF*sum(i$(wts(i)),ct(i)*((fi(i)*3600/1000+1e-6)**alpha(i)))
                           +sum(m$(csm(m)),qh(m))*chu+sum(l$(hsl(l)),qc(l))*ccu+fch*number
                           +ach*(sum((l,ls,m,ms)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms)),(sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)>=sqstce(m) and ord(k)<sqstci(m)),q(l,ls,m,ms,k)/(1/(1/hws+1/hws))/(((dt+rqhs(l,ls,n)/(flsk(l,ls,k)+1e-6)/cp+rqcs(m,ms,n)/(fmsk(m,ms,k)+1e-6)/cp)*(dt+rqhs(l,ls,n+1)/(flsk(l,ls,k)+1e-6)/cp+rqcs(m,ms,n+1)/(fmsk(m,ms,k)+1e-6)/cp)*(dt+rqhs(l,ls,n)/(flsk(l,ls,k)+1e-6)/cp+rqcs(m,ms,n)/(fmsk(m,ms,k)+1e-6)/cp+dt+rqhs(l,ls,n+1)/(flsk(l,ls,k)+1e-6)/cp+rqcs(m,ms,n+1)/(fmsk(m,ms,k)+1e-6)/cp)/2+1e-6)**(1/3)))+1e-6)**exh))
                           +ach*(sum(m$(csm(m) and ord(m)<=card(i)),(sum((k,n)$(ord(k)=sqstce(m) and ord(n)=sqstce(m) and sqstci(m)>sqstce(m)),qh(m)/(1/(1/hws+1/hhu))/(((tihu-tce(m))*(tohu-tce(m)+sum(ms,rqcs(m,ms,n))/(fmk(m,k)+1e-6)/cp)*(tihu-tce(m)+tohu-tce(m)+sum(ms,rqcs(m,ms,n))/(fmk(m,k)+1e-6)/cp)/2+1e-6)**(1/3)))+1e-6)**exh))
                           +ach*(sum(l$(hsl(l) and ord(l)<=card(i)),(sum((k,n)$(ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l) and sqsthi(l)<sqsthe(l)),qc(l)/(1/(1/hws+1/hcu))/(((dt+the(l)-ticu)*(dt+the(l)+sum(ls,rqhs(l,ls,n))/(flk(l,k)+1e-6)/cp-tocu)*(dt+the(l)-ticu+dt+the(l)+sum(ls,rqhs(l,ls,n))/(flk(l,k)+1e-6)/cp-tocu)/2+1e-6)**(1/3)))+1e-6)**exh))
                           +ach*(sum(m$(csm(m) and ord(m)>card(i)),(sum((k,n)$(ord(k)=sqstce(m) and ord(n)=sqstce(m) and sqstci(m)>sqstce(m)),qh(m)/(1/(1/hws+1/hhu))/(((tihu-tce(m)+(hcd(m)+sum((m1,n1)$(ord(n1)<sqstce(m) and ord(m1)<=card(i)),trc(m1,m,n1)*cp*(tn(n1)-tce(m))))/(fmk(m,k)+1e-6)/cp)*(tohu-tce(m)+sum(ms,rqcs(m,ms,n))/(fmk(m,k)+1e-6)/cp)*(tihu-tce(m)+(hcd(m)+sum((m1,n1)$(ord(n1)<sqstce(m) and ord(m1)<=card(i)),trc(m1,m,n1)*cp*(tn(n1)-tce(m))))/(fmk(m,k)+1e-6)/cp+tohu-tce(m)+sum(ms,rqcs(m,ms,n))/(fmk(m,k)+1e-6)/cp)/2+1e-6)**(1/3)))+1e-6)**exh))
                           +ach*(sum(l$(hsl(l) and ord(l)>card(i)),(sum((k,n)$(ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l) and sqsthi(l)<sqsthe(l)),qc(l)/(1/(1/hws+1/hcu))/(((dt+the(l)+(hhd(l)+sum((l1,n1)$(ord(n1)>sqsthe(l) and ord(l1)<=card(i) and ord(n1)<card(n)),trh(l1,l,n1)*cp*(the(l)-tn(n1))))/(flk(l,k)+1e-6)/cp-ticu)*(dt+the(l)+sum(ls,rqhs(l,ls,n))/(flk(l,k)+1e-6)/cp-tocu)*(dt+the(l)+(hhd(l)+sum((l1,n1)$(ord(n1)>sqsthe(l) and ord(l1)<=card(i) and ord(n1)<card(n)),trh(l1,l,n1)*cp*(the(l)-tn(n1))))/(flk(l,k)+1e-6)/cp-ticu+dt+the(l)+sum(ls,rqhs(l,ls,n))/(flk(l,k)+1e-6)/cp-tocu)/2+1e-6)**(1/3)))+1e-6)**exh))
                           ;
*                           +ach*(sum(m$(csm(m)),(sum((k,n)$(ord(k)=sqstce(m) and ord(n)=sqstce(m) and sqstci(m)>sqstce(m)),qh(m)/(1/(1/hws+1/hhu))/(((tihu-tce(m)+sum(ms,rqcs(m,ms,n))/(fmk(m,k)+1e-6)/cp-qh(m)/(fmk(m,k)+1e-6)/cp)*(tohu-tce(m)+sum(ms,rqcs(m,ms,n))/(fmk(m,k)+1e-6)/cp)*(tihu-tce(m)+sum(ms,rqcs(m,ms,n))/(fmk(m,k)+1e-6)/cp-qh(m)/(fmk(m,k)+1e-6)/cp+tohu-tce(m)+sum(ms,rqcs(m,ms,n))/(fmk(m,k)+1e-6)/cp)/2+1e-6)**(1/3)))+1e-6)**exh))
*                           +ach*(sum(l$(hsl(l)),(sum((k,n)$(ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l) and sqsthi(l)<sqsthe(l)),qc(l)/(1/(1/hws+1/hcu))/(((dt+the(l)+sum(ls,rqhs(l,ls,n))/(flk(l,k)+1e-6)/cp-qc(l)/(flk(l,k)+1e-6)/cp-ticu)*(dt+the(l)+sum(ls,rqhs(l,ls,n))/(flk(l,k)+1e-6)/cp-tocu)*(dt+the(l)+sum(ls,rqhs(l,ls,n))/(flk(l,k)+1e-6)/cp-qc(l)/(flk(l,k)+1e-6)/cp-ticu+dt+the(l)+sum(ls,rqhs(l,ls,n))/(flk(l,k)+1e-6)/cp-tocu)/2+1e-6)**(1/3)))+1e-6)**exh))

*model2 OC
*mass flow pattern
*MFL(l)
loop((l,i)$(ord(l)<=card(i) and ord(l)=ord(i)),
    if (smax(j,hot(i,j))=1,
        MFL(l)=min(fiup(i),sum(j,hot(i,j)*(1+hot(i,j))/2*fjup(j)));
    else MFL(l)=0;
       );
    );
loop((l,j)$(ord(l)>card(i) and ord(l)=ord(j)+card(i)),
    if (smax(i,hot(i,j))=1,
        MFL(l)=min(fjup(j),sum(i,hot(i,j)*(1+hot(i,j))/2*fiup(i)));
    else MFL(l)=0;
       );
    );

*MFM(m)
loop((m,i)$(ord(m)<=card(i) and ord(m)=ord(i)),
    if (smin(j,hot(i,j))=-1,
        MFM(m)=min(fiup(i),sum(j,-hot(i,j)*(1-hot(i,j))/2*fjup(j)));
    else MFM(m)=0;
       );
    );
loop((m,j)$(ord(m)>card(i) and ord(m)=ord(j)+card(i)),
    if (smin(i,hot(i,j))=-1,
        MFM(m)=min(fjup(j),sum(i,-hot(i,j)*(1-hot(i,j))/2*fiup(i)));
    else MFM(m)=0;
       );
    );

fl.up(l)=MFL(l);
fm.up(m)=MFM(m);
flk.up(l,k)=MFL(l);
fmk.up(m,k)=MFM(m);
flsk.up(l,ls,k)=MFL(l);
fmsk.up(m,ms,k)=MFM(m);
trh.up(l,l1,n)=min(MFL(l),MFL(l1));
trc.up(m,m1,n)=min(MFM(m),MFM(m1));

*forbid water-using operations recycling
*sd.fx(i,j)$(not fr(i) and not wts(i) and ord(i)=ord(j))=0;
*forbid wastewater treatment recycling
*sd.fx(i,j)$(wts(i) and ord(i)=ord(j))=0;
*forbid freshwater to wastewater
*sd.fx(i,j)$(fr(i) and ws(j))=0;
*forbid freshwater to wastewater treatment
*sd.fx(i,j)$(fr(i) and wtd(j))=0;
loop((l,i,l1,j,n)$(lil1j(l,i,l1,j) and ord(n)<=NN and not fr(i) and not wts(i) and ord(i)=ord(j)),
     trh.fx(l,l1,n)=0;
    );
loop((m,i,m1,j,n)$(mim1j(m,i,m1,j) and ord(n)<=NN and not fr(i) and not wts(i) and ord(i)=ord(j)),
     trc.fx(m,m1,n)=0;
    );
loop((l,i,l1,j,n)$(lil1j(l,i,l1,j) and ord(n)<=NN and wts(i) and ord(i)=ord(j)),
     trh.fx(l,l1,n)=0;
    );
loop((m,i,m1,j,n)$(mim1j(m,i,m1,j) and ord(n)<=NN and wts(i) and ord(i)=ord(j)),
     trc.fx(m,m1,n)=0;
    );
loop((l,i,l1,j,n)$(lil1j(l,i,l1,j) and ord(n)<=NN and fr(i) and ws(j)),
     trh.fx(l,l1,n)=0;
    );
loop((m,i,m1,j,n)$(mim1j(m,i,m1,j) and ord(n)<=NN and fr(i) and ws(j)),
     trc.fx(m,m1,n)=0;
    );
loop((l,i,l1,j,n)$(lil1j(l,i,l1,j) and ord(n)<=NN and fr(i) and wtd(j)),
     trh.fx(l,l1,n)=0;
    );
loop((m,i,m1,j,n)$(mim1j(m,i,m1,j) and ord(n)<=NN and fr(i) and wtd(j)),
     trc.fx(m,m1,n)=0;
    );

fl.fx(l)$(not hsl(l))=0;
flk.fx(l,k)$(not hsl(l)or ord(k)>NK)=0;
flsk.fx(l,ls,k)$(not hsl(l)or ord(k)>NK)=0;
trh.fx(l,l1,n)$(not hsl(l)or ord(n)>NN)=0;
fm.fx(m)$(not csm(m))=0;
fmk.fx(m,k)$(not csm(m) or ord(k)>NK)=0;
fmsk.fx(m,ms,k)$(not csm(m) or ord(k)>NK)=0;
trc.fx(m,m1,n)$(not csm(m) or ord(n)>NN)=0;

loop((l,i,l1,j,n)$(lil1j(l,i,l1,j) and ord(n)<=NN),
     if(hot(i,j)<>1,
        trh.fx(l,l1,n)=0;
       );
    );
loop((m,i,m1,j,n)$(mim1j(m,i,m1,j) and ord(n)<=NN),
     if(hot(i,j)<>-1,
        trc.fx(m,m1,n)=0;
       );
    );

trh.fx(l,l1,n)$(ord(l)<=card(i) and ord(l1)>card(i) and (sqsthi(l)>ord(n) or sqsthe(l)<ord(n) or sqsthi(l1)>ord(n)))=0;
trc.fx(m,m1,n)$(ord(m)<=card(i) and ord(m1)>card(i) and (sqstci(m)<ord(n) or sqstce(m)>ord(n) or sqstci(m1)<ord(n)))=0;
trh.fx(l,l1,n)$(ord(l)>card(i) or ord(l1)<=card(i))=0;
trc.fx(m,m1,n)$(ord(m)>card(i) or ord(m1)<=card(i))=0;

flk.fx(l,k)$(ord(l)<=card(i) and (sqsthi(l)>ord(k) or sqsthe(l)<=ord(k)))=0;
flk.fx(l,k)$(ord(l)>card(i) and (sqsthi(l)>ord(k) or sqsthe(l)<=ord(k)))=0;
fmk.fx(m,k)$(ord(m)<=card(i) and (sqstce(m)>ord(k) or sqstci(m)<=ord(k)))=0;
fmk.fx(m,k)$(ord(m)>card(i) and (sqstce(m)>ord(k) or sqstci(m)<=ord(k)))=0;

flsk.fx(l,ls,k)$(lls(l,ls) and (sqsthi(l)>ord(k) or sqsthe(l)<=ord(k)))=0;
fmsk.fx(m,ms,k)$(mms(m,ms) and (sqstce(m)>ord(k) or sqstci(m)<=ord(k)))=0;

flsk.fx(l,ls,k)$(not lls(l,ls))=0;
fmsk.fx(m,ms,k)$(not mms(m,ms))=0;

*heat flow pattern
HL(l)=(thi(l)-the(l))*cp*MFL(l);
CL(m)=(tce(m)-tci(m))*cp*MFM(m);

HLk(l,k)$(ord(k)<sqsthi(l))=0;
HLk(l,k)$(ord(k)>=sqsthi(l) and ord(k)<sqsthe(l))=(thi(l)-tk(k+1))*cp*MFL(l);
HLk(l,k)$(ord(k)>=sqsthe(l))=0;
CLk(m,k)$(ord(k)>=sqstci(m))=0;
CLk(m,k)$(ord(k)<sqstci(m) and ord(k)>=sqstce(m))=(tk(k)-tci(m))*cp*MFM(m);
CLk(m,k)$(ord(k)<sqstce(m))=0;

MRLn(l,n)$(ord(n)<=sqsthi(l))=0;
MRLn(l,n)$(ord(n)>sqsthi(l) and ord(n)<=sqsthe(l))=(thi(l)-tn(n))*cp*MFL(l);
MRLn(l,n)$(ord(n)>sqsthe(l))=0;
MRMn(m,n)$(ord(n)>=sqstci(m))=0;
MRMn(m,n)$(ord(n)<sqstci(m) and ord(n)>=sqstce(m))=(tn(n)-tci(m))*cp*MFM(m);
MRMn(m,n)$(ord(n)<sqstce(m))=0;

Uk(l,m,k)=min(HLk(l,k),CLk(m,k));

maxa(l,ls,m,ms)=0;
slope(l,ls,m,ms)=0;
wtslope(i)=0;
qhslope(m)=0;
qcslope(l)=0;

maxa(l,ls,m,ms)$(lls(l,ls) and mms(m,ms) and sqsthi(l)<sqstci(m) and sqstce(m)<sqsthe(l) and sqsthi(l)<sqsthe(l) and sqstce(m)<sqstci(m))=min(Hl(l),CL(m))/(1/(1/hws+1/hws))/(dt+thi(l)-tci(m));
slope(l,ls,m,ms)$(lls(l,ls) and mms(m,ms) and sqsthi(l)<sqstci(m) and sqstce(m)<sqsthe(l) and sqsthi(l)<sqsthe(l) and sqstce(m)<sqstci(m))=ach*(maxa(l,ls,m,ms)**exh)/maxa(l,ls,m,ms);
wtslope(i)$(wts(i))=ct(i)*((fiup(i)*3600/1000)**alpha(i))/(fiup(i)*3600/1000);
qhslope(m)$(sqstce(m)<sqstci(m))=ach*((CL(m)/(1/(1/hws+1/hhu))/(((tihu-tci(m))*(tohu-tci(m))*(tihu-tci(m)+tohu-tci(m))/2+1e-6)**(1/3)))**exh)/(CL(m)/(1/(1/hws+1/hhu))/(((tihu-tci(m))*(tohu-tci(m))*(tihu-tci(m)+tohu-tci(m))/2+1e-6)**(1/3)));
qcslope(l)$(sqsthi(l)<sqsthe(l))=ach*((HL(l)/(1/(1/hws+1/hcu))/(((dt+thi(l)-ticu)*(dt+thi(l)-tocu)*(dt+thi(l)-ticu+dt+thi(l)-tocu)/2+1e-6)**(1/3)))**exh)/(HL(l)/(1/(1/hws+1/hcu))/(((dt+thi(l)-ticu)*(dt+thi(l)-tocu)*(dt+thi(l)-ticu+dt+thi(l)-tocu)/2+1e-6)**(1/3)));

Display maxa,slope,wtslope,qhslope,qcslope;

*lower bound and upper bound
hhd.up(l)=HL(l);
hcd.up(m)=CL(m);
rqhs.up(l,ls,n)=MRLn(l,n);
rqcs.up(m,ms,n)=MRMn(m,n);
q.up(l,ls,m,ms,k)=Uk(l,m,k);
qh.up(m)=CL(m);
qc.up(l)=HL(l);

*fixed variable
hhd.fx(l)$(not hsl(l))=0;
hcd.fx(m)$(not csm(m))=0;
qc.fx(l)$(not hsl(l))=0;
qh.fx(m)$(not csm(m))=0;
q.fx(l,ls,m,ms,k)$(not hsl(l) or not csm(m) or ord(k)>NK)=0;
rqhs.fx(l,ls,n)$(not hsl(l)or ord(n)>NN)=0;
rqcs.fx(m,ms,n)$(not csm(m)or ord(n)>NN)=0;

z.fx(l,ls,m,ms,k)$(not hsl(l) or not csm(m) or ord(k)>NK)=0;
zh.fx(m)$(not csm(m))=0;
zc.fx(l)$(not hsl(l))=0;
zz.fx(l,ls,m,ms,k)$(not hsl(l) or not csm(m) or ord(k)>NK)=0;
zlsk.fx(l,ls,k)$(not hsl(l) or ord(k)>NK)=0;
zmsk.fx(m,ms,k)$(not csm(m) or ord(k)>NK)=0;
mlsk.fx(l,ls,k)$(not hsl(l) or ord(k)>NK)=0;
mmsk.fx(m,ms,k)$(not csm(m) or ord(k)>NK)=0;

hhd.fx(l)$(ord(l)<=card(i))=0;
hcd.fx(m)$(ord(m)<=card(i))=0;

rqhs.fx(l,ls,n)$(not lls(l,ls))=0;
rqhs.fx(l,ls,n)$(lls(l,ls) and (ord(n)<=sqsthi(l) or ord(n)>sqsthe(l)))=0;
rqcs.fx(m,ms,n)$(not mms(m,ms))=0;
rqcs.fx(m,ms,n)$(mms(m,ms) and (ord(n)>=sqstci(m) or ord(n)<sqstce(m)))=0;

q.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
q.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;

z.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
z.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
zz.fx(l,ls,m,ms,k)$((not lls(l,ls)) or (not mms(m,ms)))=0;
zz.fx(l,ls,m,ms,k)$(lls(l,ls) and mms(m,ms) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l) or ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;

zlsk.fx(l,ls,k)$(not lls(l,ls))=0;
zlsk.fx(l,ls,k)$(lls(l,ls) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l)))=0;
mlsk.fx(l,ls,k)$(not lls(l,ls))=0;
mlsk.fx(l,ls,k)$(lls(l,ls) and (ord(k)<sqsthi(l) or ord(k)>=sqsthe(l)))=0;

zmsk.fx(m,ms,k)$(not mms(m,ms))=0;
zmsk.fx(m,ms,k)$(mms(m,ms) and (ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;
mmsk.fx(m,ms,k)$(not mms(m,ms))=0;
mmsk.fx(m,ms,k)$(mms(m,ms) and (ord(k)<sqstce(m) or ord(k)>=sqstci(m)))=0;

q.fx(l,ls,m,ms,k)$((ord(l)<>23 and ord(l)<>24) or (ord(m)<>11 and ord(m)<>12))=0;
z.fx(l,ls,m,ms,k)$((ord(l)<>23 and ord(l)<>24) or (ord(m)<>11 and ord(m)<>12))=0;
zz.fx(l,ls,m,ms,k)$((ord(l)<>23 and ord(l)<>24) or (ord(m)<>11 and ord(m)<>12))=0;

numbere.lo=0;
hotutilitye.lo=0;
coldutilitye.lo=0;
utilitye.lo=0;

$onecho  > conopt.opt
RTMAXV=1E15
$offecho

$onecho  > cplex.opt
parallelmode=1
threads=0
$offecho

$onecho  > dicopt.opt
relaxed=0
infeasder=0
maxcycles=2147483647
mipoptfile=1
nlpoptfile=1
$offecho

option reslim=72000;
option mip=cplex;
option minlp=dicopt;
option mpec=nlpec;
*option nlp=coinipopt;
option nlp=conopt;
option decimals=3;
option iterlim=2e9;
option limrow=0;
option limcol=0;
option solprint=off;
$ontext
model MINTAC1
/
e1,e2,e3,e4,e5,e6,e7
freshe
wastee

fle1,fle2,fme1,fme2
flke1,flke2,flke3,fmke1,fmke2,fmke3
trhe1,trce1,trhe2,trce2

transe1,transe2,transe3,transe4,transe5,transe6,transe7
logicale1,logicale2,logicale3,logicale4,logicale5,logicale6,logicale7,logicale8
logicalflske1,logicalflske2,logicalflske3,logicalflske4,logicalflske5,logicalflske6,logicalflske7
logicalfmske1,logicalfmske2,logicalfmske3,logicalfmske4,logicalfmske5,logicalfmske6,logicalfmske7
logicalze1,logicalze2,logicalze3,logicalze4,logicalze5,logicalze6
numbere
hotutilitye
coldutilitye
utilitye
stace
/;
MINTAC1.holdfixed=1;
MINTAC1.optfile=1;

solve MINTAC1 using minlp minimizing stac;

cjin(j,c)=sum(i$(not fr(i) and ord(i)<>ord(j)),sd.l(i,j)*ciout.l(i,c))/(fj.l(j)+1e-6);

DISPLAY stac.l,utility.l,hotutility.l,coldutility.l,number.l,fresh.l,waste.l,fi.l,fj.l,sd.l,ciout.l,cjin,fl.l,fm.l,flk.l,fmk.l,flsk.l,fmsk.l,trh.l,trc.l,q.l,qh.l,qc.l,rqhs.l,rqcs.l,hhd.l,hcd.l;

parameter
rtac  real tac;

rtac=sum(i$(fr(i)),fi.l(i)*3600/1000*HOP*cf(i))+sum(i$(wts(i)),fi.l(i)*3600/1000*HOP*cwt(i))+AF*sum(i$(wts(i)),ct(i)*((fi.l(i)*3600/1000+1e-6)**alpha(i)))
+sum(m$(csm(m)),qh.l(m))*chu+sum(l$(hsl(l)),qc.l(l))*ccu+fch*number.l
+ach*(sum((l,ls,m,ms)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms)),(sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)>=sqstce(m) and ord(k)<sqstci(m)),q.l(l,ls,m,ms,k)/(1/(1/hws+1/hws))/(((dt+rqhs.l(l,ls,n)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n)/(fmsk.l(m,ms,k)+1e-6)/cp)*(dt+rqhs.l(l,ls,n+1)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n+1)/(fmsk.l(m,ms,k)+1e-6)/cp)*(dt+rqhs.l(l,ls,n)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n)/(fmsk.l(m,ms,k)+1e-6)/cp+dt+rqhs.l(l,ls,n+1)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n+1)/(fmsk.l(m,ms,k)+1e-6)/cp)/2+1e-6)**(1/3)))+1e-6)**exh))
+ach*(sum(m$(csm(m)),(sum((k,n)$(ord(k)=sqstce(m) and ord(n)=sqstce(m)),qh.l(m)/(1/(1/hws+1/hhu))/(((tihu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp-qh.l(m)/(fmk.l(m,k)+1e-6)/cp)*(tohu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp)*(tihu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp-qh.l(m)/(fmk.l(m,k)+1e-6)/cp+tohu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp)/2+1e-6)**(1/3)))+1e-6)**exh))
+ach*(sum(l$(hsl(l)),(sum((k,n)$(ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l)),qc.l(l)/(1/(1/hws+1/hcu))/(((dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-qc.l(l)/(flk.l(l,k)+1e-6)/cp-ticu)*(dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-tocu)*(dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-qc.l(l)/(flk.l(l,k)+1e-6)/cp-ticu+dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-tocu)/2+1e-6)**(1/3)))+1e-6)**exh))
;

huc=sum(m,qh.l(m))*chu;
cuc=sum(l,qc.l(l))*ccu;
freshc=sum(i$(fr(i)),fi.l(i)*3600/1000*HOP*cf(i));
wopc=sum(i$(wts(i)),fi.l(i)*3600/1000*HOP*cwt(i));
wfc=AF*sum(i$(wts(i)),ct(i)*((fi.l(i)*3600/1000+1e-6)**alpha(i)));
exc=rtac-huc-cuc-freshc-wopc-wfc;

a(l,ls,m,ms)=sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)>=sqstce(m) and ord(k)<sqstci(m)),q.l(l,ls,m,ms,k)/(1/(1/hws+1/hws))/(((dt+rqhs.l(l,ls,n)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n)/(fmsk.l(m,ms,k)+1e-6)/cp)*(dt+rqhs.l(l,ls,n+1)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n+1)/(fmsk.l(m,ms,k)+1e-6)/cp)*(dt+rqhs.l(l,ls,n)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n)/(fmsk.l(m,ms,k)+1e-6)/cp+dt+rqhs.l(l,ls,n+1)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n+1)/(fmsk.l(m,ms,k)+1e-6)/cp)/2+1e-6)**(1/3)));
ah(m)=sum((k,n)$(ord(k)=sqstce(m) and ord(n)=sqstce(m)),qh.l(m)/(1/(1/hws+1/hhu))/(((tihu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp-qh.l(m)/(fmk.l(m,k)+1e-6)/cp)*(tohu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp)*(tihu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp-qh.l(m)/(fmk.l(m,k)+1e-6)/cp+tohu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp)/2+1e-6)**(1/3)));
ac(l)=sum((k,n)$(ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l)),qc.l(l)/(1/(1/hws+1/hcu))/(((dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-qc.l(l)/(flk.l(l,k)+1e-6)/cp-ticu)*(dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-tocu)*(dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-qc.l(l)/(flk.l(l,k)+1e-6)/cp-ticu+dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-tocu)/2+1e-6)**(1/3)));

Display huc,cuc,freshc,wopc,wfc,exc,a,ah,ac;

huc=sum(m,qh.l(m))*chu;
cuc=sum(l,qc.l(l))*ccu;
freshc=sum(i$(fr(i)),fi.l(i)*3600/1000*HOP*cf(i));
wopc=sum(i$(wts(i)),fi.l(i)*3600/1000*HOP*cwt(i));
wfc=AF*sum(i$(wts(i)),wtslope(i)*fi.l(i)*3600/1000);
exc=fch*number.l
+sum((l,ls,m,ms,k,n)$(hsl(l) and csm(m) and lls(l,ls) and mms(m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)>=sqstce(m) and ord(k)<sqstci(m)),slope(l,ls,m,ms)*q.l(l,ls,m,ms,k)/(1/(1/hws+1/hws))/(dt+thi(l)-tci(m)))
+sum((m,k,n)$(csm(m) and ord(k)=sqstce(m) and ord(n)=sqstce(m) and sqstci(m)>sqstce(m)),qhslope(m)*qh.l(m)/(1/(1/hws+1/hhu))/(((tihu-tci(m))*(tohu-tci(m))*(tihu-tci(m)+tohu-tci(m))/2+1e-6)**(1/3)))
+sum((l,k,n)$(hsl(l) and ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l) and sqsthi(l)<sqsthe(l)),qcslope(l)*qc.l(l)/(1/(1/hws+1/hcu))/(((dt+thi(l)-ticu)*(dt+thi(l)-tocu)*(dt+thi(l)-ticu+dt+thi(l)-tocu)/2+1e-6)**(1/3)));
a(l,ls,m,ms)=sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)>=sqstce(m) and ord(k)<sqstci(m)),q.l(l,ls,m,ms,k)/(1/(1/hws+1/hws))/(dt+thi(l)-tci(m)));
ah(m)=sum((k,n)$(ord(k)=sqstce(m) and ord(n)=sqstce(m)),qh.l(m)/(1/(1/hws+1/hhu))/(((tihu-tci(m))*(tohu-tci(m))*(tihu-tci(m)+tohu-tci(m))/2+1e-6)**(1/3)));
ac(l)=sum((k,n)$(ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l)),qc.l(l)/(1/(1/hws+1/hcu))/(((dt+thi(l)-ticu)*(dt+thi(l)-tocu)*(dt+thi(l)-ticu+dt+thi(l)-tocu)/2+1e-6)**(1/3)));

Display huc,cuc,freshc,wopc,wfc,exc,a,ah,ac;

*tac.lo=stac.l;
tac.up=rtac;
tac.l=rtac;


Display rtac;
$offtext

Execute_load "ex1_oc_step2_init"
fi
fj
ciout
sd
fresh
waste
fl
fm
flk
fmk
flsk
fmsk
trh
trc
hhd
hcd
rqhs
rqcs
q
qh
qc
z
zh
zc
zz
zlsk
zmsk
mlsk
mmsk
number
hotutility
coldutility
utility
tac
;

*model 3 TAC
model MINTAC2
/
e1,e2,e3,e4,e5,e6,e7
freshe
wastee

fle1,fle2,fme1,fme2
flke1,flke2,flke3,fmke1,fmke2,fmke3
trhe1,trce1,trhe2,trce2

transe1,transe2,transe3,transe4,transe5,transe6,transe7
logicale1,logicale2,logicale3,logicale4,logicale5,logicale6,logicale7,logicale8
logicalflske1,logicalflske2,logicalflske3,logicalflske4,logicalflske5,logicalflske6,logicalflske7
logicalfmske1,logicalfmske2,logicalfmske3,logicalfmske4,logicalfmske5,logicalfmske6,logicalfmske7
logicalze1,logicalze2,logicalze3,logicalze4,logicalze5,logicalze6
numbere
hotutilitye
coldutilitye
utilitye
tace
/;
MINTAC2.holdfixed=1;
MINTAC2.optfile=1;

solve MINTAC2 using minlp minimizing tac;

cjin(j,c)=sum(i$(not fr(i) and ord(i)<>ord(j)),sd.l(i,j)*ciout.l(i,c))/(fj.l(j)+1e-6);

DISPLAY tac.l,utility.l,hotutility.l,coldutility.l,number.l,fresh.l,waste.l,fi.l,fj.l,sd.l,ciout.l,cjin,fl.l,fm.l,flk.l,fmk.l,flsk.l,fmsk.l,trh.l,trc.l,q.l,qh.l,qc.l,rqhs.l,rqcs.l,hhd.l,hcd.l,
z.l,zh.l,zc.l,zlsk.l,zmsk.l,mlsk.l,mmsk.l,zz.l;

parameter
huc,cuc,freshc,wopc,wfc,exc;

huc=sum(m,qh.l(m))*chu;
cuc=sum(l,qc.l(l))*ccu;
freshc=sum(i$(fr(i)),fi.l(i)*3600/1000*HOP*cf(i));
wopc=sum(i$(wts(i)),fi.l(i)*3600/1000*HOP*cwt(i));
wfc=AF*sum(i$(wts(i)),ct(i)*((fi.l(i)*3600/1000+1e-6)**alpha(i)));
exc=tac.l-huc-cuc-freshc-wopc-wfc;

a(l,ls,m,ms)=sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(l) and ord(k)<sqsthe(l) and ord(k)>=sqstce(m) and ord(k)<sqstci(m)),q.l(l,ls,m,ms,k)/(1/(1/hws+1/hws))/(((dt+rqhs.l(l,ls,n)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n)/(fmsk.l(m,ms,k)+1e-6)/cp)*(dt+rqhs.l(l,ls,n+1)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n+1)/(fmsk.l(m,ms,k)+1e-6)/cp)*(dt+rqhs.l(l,ls,n)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n)/(fmsk.l(m,ms,k)+1e-6)/cp+dt+rqhs.l(l,ls,n+1)/(flsk.l(l,ls,k)+1e-6)/cp+rqcs.l(m,ms,n+1)/(fmsk.l(m,ms,k)+1e-6)/cp)/2+1e-6)**(1/3)));
ah(m)$(ord(m)<=card(i))=sum((k,n)$(ord(k)=sqstce(m) and ord(n)=sqstce(m)),qh.l(m)/(1/(1/hws+1/hhu))/(((tihu-tce(m))*(tohu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp)*(tihu-tce(m)+tohu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp)/2+1e-6)**(1/3)));
ac(l)$(ord(l)<=card(i))=sum((k,n)$(ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l)),qc.l(l)/(1/(1/hws+1/hcu))/(((dt+the(l)-ticu)*(dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-tocu)*(dt+the(l)-ticu+dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-tocu)/2+1e-6)**(1/3)));
ah(m)$(ord(m)>card(i))=sum((k,n)$(ord(k)=sqstce(m) and ord(n)=sqstce(m)),qh.l(m)/(1/(1/hws+1/hhu))/(((tihu-tce(m)+(hcd.l(m)+sum((m1,n1)$(ord(n1)<sqstce(m) and ord(m1)<=card(i)),trc.l(m1,m,n1)*cp*(tn(n1)-tce(m))))/(fmk.l(m,k)+1e-6)/cp)*(tohu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp)*(tihu-tce(m)+(hcd.l(m)+sum((m1,n1)$(ord(n1)<sqstce(m) and ord(m1)<=card(i)),trc.l(m1,m,n1)*cp*(tn(n1)-tce(m))))/(fmk.l(m,k)+1e-6)/cp+tohu-tce(m)+sum(ms,rqcs.l(m,ms,n))/(fmk.l(m,k)+1e-6)/cp)/2+1e-6)**(1/3)));
ac(l)$(ord(l)>card(i))=sum((k,n)$(ord(k)=(sqsthe(l)-1) and ord(n)=sqsthe(l)),qc.l(l)/(1/(1/hws+1/hcu))/(((dt+the(l)+(hhd.l(l)+sum((l1,n1)$(ord(n1)>sqsthe(l) and ord(l1)<=card(i) and ord(n1)<card(n)),trh.l(l1,l,n1)*cp*(the(l)-tn(n1))))/(flk.l(l,k)+1e-6)/cp-ticu)*(dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-tocu)*(dt+the(l)+(hhd.l(l)+sum((l1,n1)$(ord(n1)>sqsthe(l) and ord(l1)<=card(i) and ord(n1)<card(n)),trh.l(l1,l,n1)*cp*(the(l)-tn(n1))))/(flk.l(l,k)+1e-6)/cp-ticu+dt+the(l)+sum(ls,rqhs.l(l,ls,n))/(flk.l(l,k)+1e-6)/cp-tocu)/2+1e-6)**(1/3)));

Display huc,cuc,freshc,wopc,wfc,exc,a,ah,ac;

scalar tcomp, texec, telapsed;
tcomp=TimeComp;
texec=TimeExec;
telapsed=TimeElapsed;
display tcomp, texec, telapsed;
$ontext
$offtext


