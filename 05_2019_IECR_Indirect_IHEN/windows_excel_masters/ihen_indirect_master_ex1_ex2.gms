*IHEN based on transshipment model

********************************************************************************
*extract data from excel********************************************************
********************************************************************************
sets
l     hot stream set              /1*10/
m     cold stream set             /1*10/
li    intermediate hot stream set /1*2/
mi    intermediate cold stream set/1*2/
p     plant set                   /1*5/
n     temperature level           /1*50/
k     temperature intervals       /1*49/
ls    hot stream substream        /1*5/
ms    cold stream substream       /1*5/
ex    heat exchanger number       /1*2/
;
alias(li,lii);
alias(mi,mii);
alias(l,ll);
alias(m,mm);
alias(ls,lss);
alias(ms,mss);
alias(n,nn,nnn);
alias(k,kk);
alias(p,pp,ppp);

set indexh/thi,the,fl,chu,hh/
    indexc/tci,tce,fm,ccu,hc/
    indexn/nls,nms/;

Parameters datah(p,l,indexh),datac(p,m,indexc),dd(p,pp);
Parameters thi1(p,l),the1(p,l),tci(p,m),tce(p,m),fl(p,l),fm(p,m),chu(p,l),ccu(p,m),hh(p,l),hc(p,m);
Parameters alphaex,betaex,gammaex,alphah,betah,gammah,alphac,betac,gammac;
Parameters AF,Hy,Pe,hhi,hci,cp,rho,mu,pumpa,pumpb,pumpc,eta,pipeA1,pipeA2,pipeA3,pipeA4;
parameters pns(p,indexn),pnls(p),pnms(p);
Parameters method,EMAT,nif,ifs,tnit,mtn,exs,exs2,mfif,ooif,cpnk,epoif,whip,interation,nex;

$if %system.filesys% == UNIX $abort.noerror 'This model cannot run on a non-Windows platform';
$call msappavail -Excel
$if errorlevel 1 $abort.noerror 'Microsoft Excel is not available!';

$onecho > IHENData.txt
par=datah rng=A3:G43 Cdim=1 Rdim=2 trace=0
par=datac rng=H3:N43 Cdim=1 Rdim=2 trace=0

par=dd rng=O4:Q43 Cdim=0 Rdim=2 trace=0

par=alphaex rng=R4 Cdim=0 Rdim=0 trace=0
par=betaex rng=S4 Cdim=0 Rdim=0 trace=0
par=gammaex rng=T4 Cdim=0 Rdim=0 trace=0
par=alphah rng=U4 Cdim=0 Rdim=0 trace=0
par=betah rng=V4 Cdim=0 Rdim=0 trace=0
par=gammah rng=W4 Cdim=0 Rdim=0 trace=0
par=alphac rng=X4 Cdim=0 Rdim=0 trace=0
par=betac rng=Y4 Cdim=0 Rdim=0 trace=0
par=gammac rng=Z4 Cdim=0 Rdim=0 trace=0

par=AF rng=R10 Cdim=0 Rdim=0 trace=0
par=Hy rng=S10 Cdim=0 Rdim=0 trace=0
par=Pe rng=T10 Cdim=0 Rdim=0 trace=0
par=hhi rng=U10 Cdim=0 Rdim=0 trace=0
par=hci rng=V10 Cdim=0 Rdim=0 trace=0
par=cp rng=W10 Cdim=0 Rdim=0 trace=0
par=rho rng=X10 Cdim=0 Rdim=0 trace=0
par=mu rng=Y10 Cdim=0 Rdim=0 trace=0

par=pumpa rng=R15 Cdim=0 Rdim=0 trace=0
par=pumpb rng=S15 Cdim=0 Rdim=0 trace=0
par=pumpc rng=T15 Cdim=0 Rdim=0 trace=0
par=eta rng=U15 Cdim=0 Rdim=0 trace=0
par=pipeA1 rng=V15 Cdim=0 Rdim=0 trace=0
par=pipeA2 rng=W15 Cdim=0 Rdim=0 trace=0
par=pipeA3 rng=X15 Cdim=0 Rdim=0 trace=0
par=pipeA4 rng=Y15 Cdim=0 Rdim=0 trace=0

par=pns rng=AA3:AC22 Cdim=1 Rdim=1 trace=0

par=method rng=AD4 Cdim=0 Rdim=0 trace=0
par=EMAT rng=AE4 Cdim=0 Rdim=0 trace=0
par=nif rng=AF4 Cdim=0 Rdim=0 trace=0
par=ifs rng=AG4 Cdim=0 Rdim=0 trace=0
par=tnit rng=AH4 Cdim=0 Rdim=0 trace=0
par=mtn rng=AI4 Cdim=0 Rdim=0 trace=0
par=exs rng=AJ4 Cdim=0 Rdim=0 trace=0
par=exs2 rng=AK4 Cdim=0 Rdim=0 trace=0
par=mfif rng=AL4 Cdim=0 Rdim=0 trace=0
par=ooif rng=AM4 Cdim=0 Rdim=0 trace=0
par=cpnk rng=AN4 Cdim=0 Rdim=0 trace=0
par=epoif rng=AO4 Cdim=0 Rdim=0 trace=0
par=whip rng=AP4 Cdim=0 Rdim=0 trace=0
par=interation rng=AQ4 Cdim=0 Rdim=0 trace=0
par=nex rng=AR4 Cdim=0 Rdim=0 trace=0
$offecho

$CALL GDXXRW IHENData.xls @IHENData.txt
$GDXIN IHENData.gdx
$LOAD datah,datac,dd,alphaex,betaex,gammaex,alphah,betah,gammah,alphac,betac,gammac,AF,Hy,Pe,hhi,hci,cp,rho,mu,pumpa,pumpb,pumpc,eta,pipeA1,pipeA2,pipeA3,pipeA4,pns,method,EMAT,nif,ifs,tnit,mtn,exs,exs2,mfif,ooif,cpnk,epoif,whip,interation,nex
$GDXIN

*extract hot stream data
loop((p,l,indexh)$(ord(indexh)=1),
      thi1(p,l)=datah(p,l,indexh);
    );
loop((p,l,indexh)$(ord(indexh)=2),
      the1(p,l)=datah(p,l,indexh);
    );
loop((p,l,indexh)$(ord(indexh)=3),
      fl(p,l)=datah(p,l,indexh);
    );
loop((p,l,indexh)$(ord(indexh)=4),
      chu(p,l)=datah(p,l,indexh);
    );
loop((p,l,indexh)$(ord(indexh)=5),
      hh(p,l)=datah(p,l,indexh);
    );
*extract cold stream data
loop((p,m,indexc)$(ord(indexc)=1),
      tci(p,m)=datac(p,m,indexc);
    );
loop((p,m,indexc)$(ord(indexc)=2),
      tce(p,m)=datac(p,m,indexc);
    );
loop((p,m,indexc)$(ord(indexc)=3),
      fm(p,m)=datac(p,m,indexc);
    );
loop((p,m,indexc)$(ord(indexc)=4),
      ccu(p,m)=datac(p,m,indexc);
    );
loop((p,m,indexc)$(ord(indexc)=5),
      hc(p,m)=datac(p,m,indexc);
    );
*extract pnls,pnms
loop((p,indexn)$(ord(indexn)=1),
      pnls(p)=pns(p,indexn);
    );
loop((p,indexn)$(ord(indexn)=2),
      pnms(p)=pns(p,indexn);
    );
Display dd,thi1,the1,fl,chu,hh,tci,tce,fm,ccu,hc,alphaex,betaex,gammaex,alphah,betah,gammah,alphac,betac,gammac;
Display AF,Hy,Pe,hhi,hci,cp,rho,mu,pumpa,pumpb,pumpc,eta,pipeA1,pipeA2,pipeA3,pipeA4;
Display pnls,pnms;
Display method,EMAT,nif,ifs,tnit,mtn,exs,exs2,mfif,ooif,cpnk,epoif,whip,interation,nex;

********************************************************************************
*define process stream, utility stream, intermediate fluid streams**************
********************************************************************************
sets
hpl(p,l)         hot process streams in plant p
cpm(p,m)         cold process streams in plant p
hul(p,l)         hot utility streams in plant p
cum(p,m)         cold utility streams in plant p
h(p,l)           hot streams including hot process streams and hot utiliy streams in plant p
c(p,m)           cold streams including cold process streams and cold utility streams in plant p
lls(p,l,ls)      hot stream substreams in plant p
mms(p,m,ms)      cold stream substreams in plant p
hif(li,ls)       hot intermediate fluid substream
cif(mi,ms)       cold intermediate fluid substream
ex2(ex)          dynamic set for heat exchanger
;

hpl(p,l)=yes$(fl(p,l)>0);
cpm(p,m)=yes$(fm(p,m)>0);
hul(p,l)=yes$((thi1(p,l)<>0 or the1(p,l)<>0) and fl(p,l)=0);
cum(p,m)=yes$((tci(p,m)<>0 or tce(p,m)<>0) and fm(p,m)=0);
h(p,l)=hpl(p,l)+hul(p,l);
c(p,m)=cpm(p,m)+cum(p,m);
ex2(ex)=yes$(ord(ex)<=exs);

*hot process stream substreams        ls < nls and < cold_stream_number_in_the_same_plant
loop((p,l,ls)$(hpl(p,l) and ord(ls)<=pnls(p)),
     lls(p,l,ls)=yes;
    );
*cold process stream substreams       ms < nms and < hot_stream_number_in_the_same_plant
loop((p,m,ms)$(cpm(p,m) and ord(ms)<=pnms(p)),
     mms(p,m,ms)=yes;
    );
*hot utility stream substreams
loop((p,l,ls)$(hul(p,l) and ord(ls)=1),
     lls(p,l,ls)=yes;
    );
*cold utility stream substreams
loop((p,m,ms)$(cum(p,m) and ord(ms)=1),
     mms(p,m,ms)=yes;
    );

*calculate the number of plants
Parameters nump,numph,numpc,mums;
loop((p,l),
      if(hh(p,l)>0,
         numph=ord(p);
        );
    );
loop((p,m),
      if(hc(p,m)>0,
         numpc=ord(p);
        );
    );
nump=max(numph,numpc);

Display nump;

loop((li,ls)$(ord(li)<=nif and ord(ls)<=ifs),
     hif(li,ls)=yes;
    );
loop((mi,ms)$(ord(mi)<=nif and ord(ms)<=ifs),
     cif(mi,ms)=yes;
    );

Display hpl,cpm,hul,cum,h,c,lls,mms,hif,cif;

Parameter nums /0/;
loop((p,l),
     if(fl(p,l)>0,
        nums=nums+1;
       );
    );
loop((p,m),
     if(fm(p,m)>0,
        nums=nums+1;
       );
    );
Display nums;
********************************************************************************
*construct temperature intervals/levels*****************************************
********************************************************************************
Parameters
thi(p,l)        inital temperature of hot streams minus dt
the(p,l)        target temperature of hot streams minus dt
Tmax            maximum temperature for the entire temperature intervals
Tmin            minimum tempearture for the entire temperature intervals
Tmimax          maximum temperature for the intermediate fluid circles
Tlimin          minimum tempearture for the intermediate fluid circles
Tmimin          minimum tempearture for the cold intermediate fluid circles
Tlimax          maximum temperature for the hot intermediate fluid circles
Tpmin(p)        minimum tempearture for plant p
Tpmax(p)        maximum temperature for plant p
HUpm(p,m)       minimum hot utility consumption for cold stream m
CUpl(p,l)       maximum cold utility consumption for hot stream l
tn(n)           tempeature of temperature levels
tk(k)           tempeature of temperature intervals
NL              actual number of temperature levels
NK              actual number of temperature intervals
sqsthi(p,l)     start temperature sequence of hot stream l
sqsthe(p,l)     end temperature sequence of hot stream l
sqstci(p,m)     start temperature sequence of cold stream m
sqstce(p,m)     end temperature sequence of cold stream m
sqsthii(li)     start temperature sequence of hot intermediate fluid li
sqsthie(li)     end temperature sequence of hot intermediate fluid li
sqstcii(mi)     start temperature sequence of cold intermediate fluid mi
sqstcie(mi)     end temperature sequence of cold intermediate fluid mi
;

*thi,the
loop((p,l)$(h(p,l)),
     thi(p,l)=thi1(p,l)-EMAT;
     the(p,l)=the1(p,l)-EMAT;
    );

*Tmax,Tmin   We assume that the maximum temperature must be inital temperaure of hot utility and the minimum temperature must be inital temperature of cold utility.
Tmax=smax((p,l)$(hul(p,l)),thi(p,l));
Tmin=smin((p,m)$(cum(p,m)),tci(p,m));
Tmimax=smax((p,l)$(hpl(p,l)),thi(p,l));
Tlimin=smin((p,m)$(cpm(p,m)),tci(p,m));
Tpmax(p)=smax((l)$(hpl(p,l)),thi(p,l));
Tpmin(p)=smin((m)$(cpm(p,m)),tci(p,m));

Tmimin=Tlimin+EMAT;
Tlimax=Tmimax-EMAT;

Display Tmax,Tmin,Tmimax,Tlimin,Tmimin,Tlimax,Tpmax,Tpmin;

HUpm(p,m)$cpm(p,m)=max(0,(tce(p,m)-max(Tpmax(p),Tlimax,tci(p,m))))*fm(p,m);
CUpl(p,l)$hpl(p,l)=max(0,(min(Tpmin(p),Tmimin,thi(p,l))-the(p,l)))*fl(p,l);
Display HUpm,CUpl;

*tn
Parameters
temp   a temporary parameter/0/
temp2  a temporary parameter/0/
ind    a indicator          /1/
ind2   a indicator          /0/
ind3   a indicator          /0/;

tn(n)$(ord(n)=1)=Tmax;
temp2=Tmax;

loop(n$(ord(n)>1 and ind=1),
     temp=Tmin;
     ind=0;
*inital temperature of hot process streams
     loop((p,l)$(hpl(p,l) and ord(l)<card(l) and thi(p,l)<Tmax and thi(p,l)>Tmin and thi(p,l)>temp and thi(p,l)<temp2),
          temp=thi(p,l);
          ind=1;
         );
*target temperature of hot process streams
     loop((p,l)$(hpl(p,l) and ord(l)<card(l) and the(p,l)<Tmax and the(p,l)>Tmin and the(p,l)>temp and the(p,l)<temp2 and tnit=1 and the(p,l)>Tlimin),
          temp=the(p,l);
          ind=1;
         );
*inital temperature of cold process streams
     loop((p,m)$(cpm(p,m) and ord(m)<card(m) and tci(p,m)<Tmax and tci(p,m)>Tmin and tci(p,m)>temp and tci(p,m)<temp2),
          temp=tci(p,m);
          ind=1;
         );
*target temperature of cold process streams
     loop((p,m)$(cpm(p,m) and ord(m)<card(m) and tce(p,m)<Tmax and tce(p,m)>Tmin and tce(p,m)>temp and tce(p,m)<temp2 and tnit=1 and tce(p,m)<Tmimax),
          temp=tce(p,m);
          ind=1;
         );
*inital temperature of hot utility streams
     loop((p,l)$(hul(p,l) and ord(l)<card(l) and thi(p,l)<Tmax and thi(p,l)>Tmin and thi(p,l)>temp and thi(p,l)<temp2),
          temp=thi(p,l);
          ind=1;
         );
*inital temperature of cold utility streams
     loop((p,m)$(cum(p,m) and ord(m)<card(m) and tci(p,m)<Tmax and tci(p,m)>Tmin and tci(p,m)>temp and tci(p,m)<temp2),
          temp=tci(p,m);
          ind=1;
         );

*add Tlimax and Tmimin
     if(Tlimax>temp and Tlimax<temp2,
        temp=Tlimax;
        ind=1;
       );
     if(Tmimin>temp and Tmimin<temp2,
        temp=Tmimin;
        ind=1;
       );
*****************************

*Add Tmin to the temperature levels
*    if(ind=1,
       tn(n)=temp;
       temp2=temp;
       NL=ord(n);
*      );
    );

Display tn,NL;

********************************************************************************
*hot process streams
ind=0;
loop((p,l)$(hpl(p,l)),
     loop(n$(ord(n)<=NL and ind=0),
          if(thi(p,l)>=tn(n),
             sqsthi(p,l)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
ind=0;
loop((p,l)$(hpl(p,l)),
     loop(n$(ord(n)<=NL and ind=0),
          if(the(p,l)>=tn(n),
             sqsthe(p,l)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
*cold process streams
ind=0;
loop((p,m)$(cpm(p,m)),
     loop(n$(ord(n)<NL and ind=0),
          if(tci(p,m)<=tn(n) and tci(p,m)>tn(n+1),
             sqstci(p,m)=ord(n);
             ind=1;
            );
         );
     loop(n$(ord(n)=NL and ind=0),
          if(tci(p,m)<=tn(n),
             sqstci(p,m)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
ind=0;
loop((p,m)$(cpm(p,m)),
     loop(n$(ord(n)<NL and ind=0),
          if(tce(p,m)<=tn(n) and tce(p,m)>tn(n+1),
             sqstce(p,m)=ord(n);
             ind=1;
            );
         );
     loop(n$(ord(n)=NL and ind=0),
          if(tce(p,m)<=tn(n),
             sqstce(p,m)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );

loop((k,n)$(ord(k)=ord(n) and ord(k)<NL),
     tk(k)=tn(n);
    );
NK=NL-1;

Display tk;

Parameter Dpk(p,k),Ipk(p,k),Qpk(p,k),MHUp(p),MCUp(p);
Dpk(p,k)=0;
Ipk(p,k)=0;
Qpk(p,k)=0;
MHUp(p)=0;
MCUp(p)=0;

Dpk(p,k)$(ord(k)<NK)=sum(m$(cpm(p,m) and sqstci(p,m)>ord(k) and sqstce(p,m)<=ord(k)),fm(p,m)*(min(tk(k),tce(p,m))-tk(k+1)))-sum(l$(hpl(p,l) and sqsthi(p,l)<=ord(k) and ord(k)<sqsthe(p,l)),fl(p,l)*(tk(k)-max(tk(k+1),the(p,l))));
Dpk(p,k)$(ord(k)=NK)=sum(m$(cpm(p,m) and sqstci(p,m)>ord(k) and sqstce(p,m)<=ord(k)),fm(p,m)*(min(tk(k),tce(p,m))-Tmin))-sum(l$(hpl(p,l) and sqsthi(p,l)<=ord(k) and ord(k)<sqsthe(p,l)),fl(p,l)*(tk(k)-max(Tmin,the(p,l))));

Ipk(p,k)$(ord(k)=1)=0;
Qpk(p,k)$(ord(k)=1)=Ipk(p,k)-Dpk(p,k);

loop((p,k)$(ord(p)<=nump and ord(k)>1 and ord(k)<=NK),
     Ipk(p,k)=Qpk(p,k-1);
     Qpk(p,k)$(ord(k)<=NK)=Ipk(p,k)-Dpk(p,k);
    );
MHUp(p)$(ord(p)<=nump)=-smin(k$(ord(k)<=NK),Ipk(p,k));
MCUp(p)$(ord(p)<=nump)=-smin(k$(ord(k)<=NK),Ipk(p,k))+sum(k$(ord(k)=NK),Qpk(p,k));
Display Dpk,Ipk,Qpk,MHUp,MCUp;

Parameter pinchp(p,n);
pinchp(p,n)=0;

loop((p,k,n)$(ord(p)<=nump and ord(k)<=NK and ord(n)=ord(k)),
     if(Ipk(p,k)=-MHUp(p) and tk(k)>=min(smin((m)$(cpm(p,m)),tci(p,m)),smin((l)$(hpl(p,l)),the(p,l))) and tk(k)<=max(smax((l)$(hpl(p,l)),thi(p,l)),smax((m)$(cpm(p,m)),tce(p,m))),
        pinchp(p,n)=tk(k);
     else
        pinchp(p,n)=0;
       );
    );
Display pinchp;

Parameter Dk(k),Ik(k),Qk(k),MHU,MCU;
Dk(k)$(ord(k)<NK)=sum((p,m)$(cpm(p,m) and sqstci(p,m)>ord(k) and sqstce(p,m)<=ord(k)),fm(p,m)*(min(tk(k),tce(p,m))-tk(k+1)))-sum((p,l)$(hpl(p,l) and sqsthi(p,l)<=ord(k) and ord(k)<sqsthe(p,l)),fl(p,l)*(tk(k)-max(tk(k+1),the(p,l))));
Dk(k)$(ord(k)=NK)=sum((p,m)$(cpm(p,m) and sqstci(p,m)>ord(k) and sqstce(p,m)<=ord(k)),fm(p,m)*(min(tk(k),tce(p,m))-Tmin))-sum((p,l)$(hpl(p,l) and sqsthi(p,l)<=ord(k) and ord(k)<sqsthe(p,l)),fl(p,l)*(tk(k)-max(Tmin,the(p,l))));

Ik(k)$(ord(k)=1)=0;
Qk(k)$(ord(k)=1)=Ik(k)-Dk(k);

loop(k$(ord(k)>1 and ord(k)<=NK),
     Ik(k)=Qk(k-1);
     Qk(k)$(ord(k)<=NK)=Ik(k)-Dk(k);
    );
MHU=-smin(k$(ord(k)<=NK),Ik(k));
MCU=-smin(k$(ord(k)<=NK),Ik(k))+sum(k$(ord(k)=NK),Qk(k));
Display Dk,Ik,Qk,MHU,MCU;
********************************************************************************

*remove some temperature intervals whose temperature difference is smaller than 10
ind=0;
ind2=0;
Parameter count/1/;
ind3=NL;
while(count<ind3,
*When there is no need to remove temperature levels, ind3=count, which will stope "while".
     ind3=count+1;
     loop(n$(ord(n)<NL),
          ind2=0;
*Ensure starting temperature of hot and cold utility would not be removed.
          loop((p,l)$(hul(p,l)),
               if(tn(n+1)=thi(p,l),
                  ind2=1;
                 );
              );
          loop((p,m)$(cum(p,m)),
               if(tn(n+1)=tci(p,m),
                  ind2=1;
                 );
              );
*Ensure Tmimax and Tlimin would not be removed.
          if(tn(n+1)=Tmimax,
             ind2=1;
            );
          if(tn(n+1)=Tlimin,
             ind2=1;
            );
*Ensure Tlimax and Tmimin would not be removed.
          if(tn(n+1)=Tlimax,
             ind2=1;
            );
          if(tn(n+1)=Tmimin,
             ind2=1;
            );
*Ensure pinch would not be removed.
          loop((p,nn)$(ord(p)<=nump and ord(nn)<=NK),
               if(tn(n+1)=pinchp(p,nn),
                  ind2=1;
                 );
              );
********************************
          if(tn(n)-tn(n+1)<mtn and ind2=0,
             loop(nn$(ord(nn)>ord(n) and ord(nn)<NL),
                  tn(nn)=tn(nn+1);
                 );
             NL=NL-1;
             ind3=NL;
            );
        );
     tn(n)$(ord(n)>NL)=0;
     count=count+1;
     );

Display tn,NL;

*add temperature in case that sqsthi=sqsthe, sqstci=sqstce**********************
*hot process streams
ind=0;
loop((p,l)$(hpl(p,l)),
     loop(n$(ord(n)<=NL and ind=0),
          if(thi(p,l)>=tn(n),
             sqsthi(p,l)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
ind=0;
loop((p,l)$(hpl(p,l)),
     loop(n$(ord(n)<=NL and ind=0),
          if(the(p,l)>=tn(n),
             sqsthe(p,l)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
*cold process streams
ind=0;
loop((p,m)$(cpm(p,m)),
     loop(n$(ord(n)<NL and ind=0),
          if(tci(p,m)<=tn(n) and tci(p,m)>tn(n+1),
             sqstci(p,m)=ord(n);
             ind=1;
            );
         );
     loop(n$(ord(n)=NL and ind=0),
          if(tci(p,m)<=tn(n),
             sqstci(p,m)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
ind=0;
loop((p,m)$(cpm(p,m)),
     loop(n$(ord(n)<NL and ind=0),
          if(tce(p,m)<=tn(n) and tce(p,m)>tn(n+1),
             sqstce(p,m)=ord(n);
             ind=1;
            );
         );
     loop(n$(ord(n)=NL and ind=0),
          if(tce(p,m)<=tn(n),
             sqstce(p,m)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );

Display sqsthi,sqsthe,sqstci,sqstce;

ind=0;
ind2=0;
*test
loop((p,l)$(hpl(p,l)),
     if(sqsthe(p,l)-sqsthi(p,l)=0,
        NL=NL+1;
        ind=sum(n$(ord(n)=sqsthi(p,l)),tn(n));
        tn(n)$(ord(n)=sqsthi(p,l))=thi(p,l);
        loop(n$(ord(n)>sqsthi(p,l) and ord(n)<=NL),
             ind2=tn(n);
             tn(n)=ind;
             ind=ind2;
            );
       );
    );

loop((p,m)$(cpm(p,m)),
     if(sqstci(p,m)-sqstce(p,m)=0,
        NL=NL+1;
        ind=sum(n$(ord(n)=sqstci(p,m)+1),tn(n));
        tn(n)$(ord(n)=sqstci(p,m)+1)=tci(p,m);
        loop(n$(ord(n)>sqstci(p,m)+1 and ord(n)<=NL),
             ind2=tn(n);
             tn(n)=ind;
             ind=ind2;
            );
       );
    );

Display tn,NL;
********************************************************************************

*add target temperature of cold utility streams (not the cold utility with the lowest inital temperature), and make sure cold utility is available in only one temperature interval
* and tn(n+1)<>tci(p,m), avoid unnecessary temperature levels
ind3=0;
loop((p,m)$(cum(p,m) and tci(p,m)<>Tmin),
     loop(n$(tce(p,m)<tn(n) and tce(p,m)>=tn(n+1) and tn(n+1)<>tci(p,m)),
          tn(n+1)=tce(p,m);
          tn(n+2)=tci(p,m);
          loop(nn$(tn(nn)<tci(p,m) and tn(nn)>0),
               ind2=ord(nn)-ord(n)-3;
               tn(nnn)$(ord(nnn)=ord(nn)-ind2+ind3)=tn(nn);
               NL=ord(nn)-ind2+ind3;
               ind3=ind3+1;
              );
         );
     tn(n)$(ord(n)>NL)=0;
    );

*add target temperature of cold utility streams (the cold utility with the lowest inital temperature), and make sure cold utility is available in only one temperature interval
* and tn(n+1)<>tci(p,m), avoid unnecessary temperature levels
loop((p,m)$(cum(p,m) and tci(p,m)=Tmin),
     loop(n$(tce(p,m)<tn(n) and tce(p,m)>=tn(n+1) and tn(n+1)<>tci(p,m) and tn(n+1)<>Tlimin and tce(p,m)<tn(n+1)+EMAT),
          tn(n+1)=tce(p,m);
          tn(n+2)=tci(p,m);
          NL=ord(n)+2;
         );
     tn(n)$(ord(n)>NL)=0;
    );

Display tn,NL;

*tk
loop((k,n)$(ord(k)=ord(n) and ord(k)<NL),
     tk(k)=tn(n);
    );
NK=NL-1;
loop((k)$(ord(k)>NK),
     tk(k)=0;
    );
Display tk;

********************************************************************************
*determine sqsthi,sqsthe,sqstci,sqsthe******************************************
********************************************************************************

*hot utitliy streams
loop((p,l)$(hul(p,l)),
     loop(n$(thi(p,l)=tn(n)),
          sqsthi(p,l)=ord(n);
          sqsthe(p,l)=ord(n)+1;
         );
    );
*cold utility streams
loop((p,m)$(cum(p,m)),
     loop(n$(tci(p,m)=tn(n)),
          sqstci(p,m)=ord(n);
          sqstce(p,m)=ord(n)-1;
         );
    );
*hot process streams
ind=0;
loop((p,l)$(hpl(p,l)),
     loop(n$(ord(n)<=NL and ind=0),
          if(thi(p,l)>=tn(n),
             sqsthi(p,l)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
ind=0;
loop((p,l)$(hpl(p,l)),
     loop(n$(ord(n)<=NL and ind=0),
          if(the(p,l)>=tn(n),
             sqsthe(p,l)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
*cold process streams
ind=0;
loop((p,m)$(cpm(p,m)),
     loop(n$(ord(n)<NL and ind=0),
          if(tci(p,m)<=tn(n) and tci(p,m)>tn(n+1),
             sqstci(p,m)=ord(n);
             ind=1;
            );
         );
     loop(n$(ord(n)=NL and ind=0),
          if(tci(p,m)<=tn(n),
             sqstci(p,m)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
ind=0;
loop((p,m)$(cpm(p,m)),
     loop(n$(ord(n)<NL and ind=0),
          if(tce(p,m)<=tn(n) and tce(p,m)>tn(n+1),
             sqstce(p,m)=ord(n);
             ind=1;
            );
         );
     loop(n$(ord(n)=NL and ind=0),
          if(tce(p,m)<=tn(n),
             sqstce(p,m)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );

Display sqsthi,sqsthe,sqstci,sqstce;

*test
loop((p,l,pp,m)$(h(p,l) and c(pp,m)),
     if(sqsthe(p,l)-sqsthi(p,l)<1 or sqstci(pp,m)-sqstce(pp,m)<1,
        abort "wrong";
       );
    );

*hot intermediate fluid circles
ind=0;
loop(li$(ord(li)<=nif),
     loop(n$(ord(n)<=NL and ind=0),
          if(Tlimax>=tn(n),
             sqsthii(li)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
ind=0;
loop(li$(ord(li)<=nif),
     loop(n$(ord(n)<=NL and ind=0),
          if(Tlimin>=tn(n),
             sqsthie(li)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
*cold intermediate fluid circles
ind=0;
loop(mi$(ord(mi)<=nif),
     loop(n$(ord(n)<NL and ind=0),
          if(Tmimin<=tn(n) and Tmimin>tn(n+1),
             sqstcii(mi)=ord(n);
             ind=1;
            );
         );
     loop(n$(ord(n)=NL and ind=0),
          if(Tmimin<=tn(n),
             sqstcii(mi)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );
ind=0;
loop(mi$(ord(mi)<=nif),
     loop(n$(ord(n)<NL and ind=0),
          if(Tmimax<=tn(n) and Tmimax>tn(n+1),
             sqstcie(mi)=ord(n);
             ind=1;
            );
         );
     loop(n$(ord(n)=NL and ind=0),
          if(Tmimax<=tn(n),
             sqstcie(mi)=ord(n);
             ind=1;
            );
         );
     ind=0;
    );

Display sqsthii,sqsthie,sqstcii,sqstcie;

********************************************************************************
*determine heat load upper bounds***********************************************
********************************************************************************
Parameters
HL(p,l)         heat load for hot stream l
CL(p,m)         heat load for cold stream m
Uk(p,l,m,k)     maximum heat load of heat exchanger between hot stream l and cold stream m in temperature interval k
Ulmik(p,l,mi,k) maximum heat load of heat exchanger between hot stream l and cold intermediate fluid mi in temperature interval k
Ulimk(p,li,m,k) maximum heat load of heat exchanger between hot intermediate fludi li and cold stream m in temperature interval k
HLk(p,l,k)      maximum heat load for heat stream l in temperature interval k
CLk(p,m,k)      maximum heat load for cold stream m in temperature interval k
MRLn(p,l,n)     maximum residual heat for heat stream l at temperature level n
MRMn(p,m,n)     maximum residual heat for heat stream m at temperature level n
HILk(li,k)      maximum heat load for heat stream l in temperature interval k
CILk(mi,k)      maximum heat load for cold stream m in temperature interval k
PMRLIn(li,n)    maximum residual heat for heat stream l at temperature level n
PMRMIn(mi,n)    maximum residual heat for heat stream m at temperature level n
NMRLIn(li,n)    maximum residual heat for heat stream l at temperature level n
NMRMIn(mi,n)    maximum residual heat for heat stream m at temperature level n

;

HL(p,l)$(hpl(p,l))=(thi(p,l)-the(p,l))*fl(p,l);
CL(p,m)$(cpm(p,m))=(tce(p,m)-tci(p,m))*fm(p,m);

HLk(p,l,k)$(hpl(p,l) and ord(k)<sqsthi(p,l))=0;
HLk(p,l,k)$(hpl(p,l) and ord(k)>=sqsthi(p,l) and ord(k)<NK)=min((thi(p,l)-tk(k+1))*fl(p,l),HL(p,l));
HLk(p,l,k)$(hpl(p,l) and ord(k)>=sqsthi(p,l) and ord(k)=NK)=min((thi(p,l)-Tmin)*fl(p,l),HL(p,l));
HLk(p,l,k)$(hpl(p,l) and ord(k)>NK)=0;
CLk(p,m,k)$(cpm(p,m) and ord(k)>=sqstci(p,m))=0;
CLk(p,m,k)$(cpm(p,m) and ord(k)<sqstci(p,m))=min((tk(k)-tci(p,m))*fm(p,m),CL(p,m));
CLk(p,m,k)$(cpm(p,m) and ord(k)>NK)=0;

MRLn(p,l,n)$(hpl(p,l) and ord(n)<sqsthi(p,l))=0;
MRLn(p,l,n)$(hpl(p,l) and ord(n)>=sqsthi(p,l) and ord(n)<NL)=(thi(p,l)-tn(n))*fl(p,l);
MRLn(p,l,n)$(hpl(p,l) and ord(n)=NL)=(the(p,l)-tn(n))*fl(p,l);
MRLn(p,l,n)$(hpl(p,l) and ord(n)>NL)=0;
MRMn(p,m,n)$(cpm(p,m) and ord(n)>sqstci(p,m))=0;
MRMn(p,m,n)$(cpm(p,m) and ord(n)<=sqstci(p,m) and ord(n)<>1)=(tn(n)-tci(p,m))*fm(p,m);
MRMn(p,m,n)$(cpm(p,m) and ord(n)=1)=(tn(n)-tce(p,m))*fm(p,m);

Uk(p,l,m,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m))=min(HLk(p,l,k),CLk(p,m,k),HL(p,l),CL(p,m));
Uk(p,l,m,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m))=min(HLk(p,l,k),HL(p,l));
Uk(p,l,m,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m))=min(CLk(p,m,k),CL(p,m));
Uk(p,l,m,k)$(ord(p)<=nump and hul(p,l) and cum(p,m))=0;

HILk(li,k)$(ord(k)<sqsthii(li))=0;
HILk(li,k)$(ord(k)>=sqsthii(li) and ord(k)<sqsthie(li))=(Tlimax-tk(k+1))*mfif;
HILk(li,k)$(ord(k)>=sqsthie(li))=0;
CILk(mi,k)$(ord(k)<sqstcie(mi))=0;
CILk(mi,k)$(ord(k)>=sqstcie(mi) and ord(k)<sqstcii(mi))=(tk(k)-Tmimin)*mfif;
CILk(mi,k)$(ord(k)>=sqstcii(mi))=0;

PMRLIn(li,n)$(ord(n)>=1 and ord(n)<sqsthii(li))=0;
PMRLIn(li,n)$(ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li))=(Tlimax-tn(n))*mfif;
PMRLIn(li,n)$(ord(n)>sqsthie(li))=0;
PMRMIn(mi,n)$(ord(n)<sqstcie(mi))=0;
PMRMIn(mi,n)$(ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi))=(tn(n)-Tmimin)*mfif;
PMRMIn(mi,n)$(ord(n)>sqstcii(mi))=0;

NMRLIn(li,n)$(ord(n)>=1 and ord(n)<sqsthii(li))=0;
NMRLIn(li,n)$(ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li))=(Tlimin-tn(n))*mfif;
NMRLIn(li,n)$(ord(n)>sqsthie(li))=0;
NMRMIn(mi,n)$(ord(n)<sqstcie(mi))=0;
NMRMIn(mi,n)$(ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi))=(tn(n)-Tmimax)*mfif;
NMRMIn(mi,n)$(ord(n)>sqstcii(mi))=0;

Ulmik(p,l,mi,k)$(ord(p)<=nump and hpl(p,l))=max(0,min(HLk(p,l,k),HL(p,l),CILk(mi,k)));
Ulimk(p,li,m,k)$(ord(p)<=nump and cpm(p,m))=max(0,min(HILk(li,k),CLk(p,m,k),CL(p,m)));

Display HL,CL,HLk,CLk,MRLn,MRMn,HILk,CILk,Uk,PMRLIn,PMRMIn,NMRLIn,NMRMIn,Ulmik,Ulimk;

Parameter xpl(p,l),xpm(p,m);
loop((p,l)$(hpl(p,l)),
     if(HL(p,l)>max(smax((m,k)$(cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),Uk(p,l,m,k)),smax((mi,k)$(ord(mi)<=nif and ord(k)>=sqsthi(p,l) and ord(k)>=sqstcie(mi) and ord(k)<sqstcii(mi)),Ulmik(p,l,mi,k))),
        xpl(p,l)=1;
       );
    );
loop((p,m)$(cpm(p,m)),
     if(CL(p,m)>max(smax((l,k)$(hpl(p,l) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),Uk(p,l,m,k)),smax((li,k)$(ord(li)<=nif and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),Ulimk(p,li,m,k))),
        xpm(p,m)=1;
       );
    );
Display xpl,xpm;

********************************************************************************
*parameters for pipe and pump***************************************************
********************************************************************************
Parameter
A1
A2
;
A1=2*0.046*(0.363**(-4.8))*(3.14**(-1.8))*(mu**0.2)*(rho**(-0.464))*(4**1.8)*(1000**(-1))*(eta**(-1));
A2=2*0.046*(0.363**(-4.8))*(3.14**(-1.8))*(mu**0.2)*(rho**(-0.464))*(4**1.8);
Display A1,A2;
Parameter
mdd;
mdd=smax((p,pp),dd(p,pp));
Display mdd;
********************************************************************************
*model**************************************************************************
********************************************************************************
Positive Variables
flsk(p,l,ls,k)            flowrate of hot stream substream
fmsk(p,m,ms,k)            flowrate of cold stream substream
flr(p,l,ls,lss,n)         mass flow from ls to lss in level n
fmr(p,m,ms,mss,n)         mass flow from ms to mss in level n
flisk(li,ls,k)            flowrate of hot intermediate substream
fmisk(mi,ms,k)            flowrate of cold intermediate substream
flir(li,ls,lss,n)         mass flow from ls to lss in level n
fmir(mi,ms,mss,n)         mass flow from ms to mss in level n
rqhs(p,l,ls,n)            residual heat for hot stream l from level n
rqcs(p,m,ms,n)            residual heat for cold stream m from level n
q(p,l,ls,m,ms,k)          enthalpy exchanged in level k
qq(p,l,ls,m,ms,k,ex)      enthalpy exchanged in level k for exchanger ex
qlmi(p,l,ls,mi,ms,k)      enthalpy exchanged in level k
qqlmi(p,l,ls,mi,ms,k,ex)  enthalpy exchanged in level k for exchanger ex
qlim(p,li,ls,m,ms,k)      enthalpy exchanged in level k
qqlim(p,li,ls,m,ms,k,ex)  enthalpy exchanged in level k for exchanger ex
;
Variables
rqhis(li,ls,n)          residual heat for hot stream l from level n
rqcis(mi,ms,n)          residual heat for cold stream m from level n
;
Positive Variables
slrqhis(li,ls,n)
slrqcis(mi,ms,n)
prqhis(li,ls,n)
prqcis(mi,ms,n)
;
Positive Variables
ddli(li,ls,k)
ddmi(mi,ms,k)
ddflir(li,ls,lss,n)
ddfmir(mi,ms,mss,n)
;

;
Variables
flif(li)                total flow for hot intermediate fluid
fmif(mi)                total flow for cold intermediate fluid
hu                      hot utility consumption
cu                      cold utility consumption
huc                     hot utility cost
cuc                     cold utility cost
number                  number of heat exchanger-cooler-heater
lineartac               linear tac
tac                     total annual cost
tacub                   total annual cost upper bound
;

Binary variables
ilsn(p,l,ls,n)
olsn(p,l,ls,n)
imsn(p,m,ms,n)
omsn(p,m,ms,n)

ilisn(li,ls,n)
olisn(li,ls,n)
imisn(mi,ms,n)
omisn(mi,ms,n)

xlisn(li,ls,n)
xmisn(mi,ms,n)

z(p,l,ls,m,ms,k)
zlmi(p,l,ls,mi,ms,k)
zlim(p,li,ls,m,ms,k)

*zz(p,l,ls,m,ms,k)
*zzc(p,l)
*zzh(p,m)
*zzlmi(p,l,ls,mi,ms,k)
*zzlim(p,li,ls,m,ms,k)

pli(li,ls,n,p)
pmi(mi,ms,n,p)
ppli(li,ls,k)
ppmi(mi,ms,k)
ppflir(li,ls,lss,n)
ppfmir(mi,ms,mss,n)

zflisk(li,ls,k)
zfmisk(mi,ms,k)
zflir(li,ls,lss,n)
zfmir(mi,ms,mss,n)
;

Positive Variables
zzz(p,l,ls,m,ms,k)
zzzlmi(p,l,ls,mi,ms,k)
zzzlim(p,li,ls,m,ms,k)
;
Binary variables
x(p,l,ls,m,ms,k,ex)
xlmi(p,l,ls,mi,ms,k,ex)
xlim(p,li,ls,m,ms,k,ex)
;
Integer variable
zz(p,l,ls,m,ms,k)
zzc(p,l)
zzh(p,m)
zzlmi(p,l,ls,mi,ms,k)
zzlim(p,li,ls,m,ms,k);

zz.lo(p,l,ls,m,ms,k)=0;
zzc.lo(p,l)=0;
zzh.lo(p,m)=0;
zzlmi.lo(p,l,ls,mi,ms,k)=0;
zzlim.lo(p,li,ls,m,ms,k)=0;
zz.up(p,l,ls,m,ms,k)=1;
zzc.up(p,l)=1;
zzh.up(p,m)=1;
zzlmi.up(p,l,ls,mi,ms,k)=1;
zzlim.up(p,li,ls,m,ms,k)=1;

Integer variables
zpli(p,li)
zpmi(p,mi)
zplimi(p,li,mi);

zpli.lo(p,li)=0;
zpmi.lo(p,mi)=0;
zpli.up(p,li)=1;
zpmi.up(p,mi)=1;
zplimi.lo(p,li,mi)=0;
zplimi.up(p,li,mi)=1;

Equations
*mass flow pattern**************************************************************
massea1,massea2,massea3,massea4
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7
massec1,massec2,massec3,massec4,massec5,massec6,massec7,massec8
massed1,massed2,massed3,massed4,massed5,massed6,massed7,massed8
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2,energyec3,energyec4,energyec5,energyec6,energyec7,energyec8
energyed1,energyed2,energyed3,energyed4
energyee1,energyee2,energyee3,energyee4,energyee5,energyee6,energyee7,energyee8,energyee9,energyee10
energyee11,energyee12,energyee13,energyee14,energyee15,energyee16,energyee17,energyee18
energyef1,energyef2,energyef3
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3,logicalec4,logicalec5,logicalec6,logicalec7,logicalec8,logicalec9,logicalec10
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8,logicaled9
logicalee1,logicalee2,logicalee3,logicalee4,logicalee5,logicalee6
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
countingeb1,countingeb2,countingeb3,countingeb4,countingeb5,countingeb6,countingeb7
countingec1,countingec2,countingec3,countingec4,countingec5,countingec6,countingec7
*heat load counting*************************************************************
qcountingea1,qcountingea2,qcountingea3,qcountingea4,qcountingea5,qcountingea6,qcountingea7,qcountingea8
qcountingeb1,qcountingeb2,qcountingeb3,qcountingeb4,qcountingeb5,qcountingeb6,qcountingeb7,qcountingeb8
qcountingec1,qcountingec2,qcountingec3,qcountingec4,qcountingec5,qcountingec6,qcountingec7,qcountingec8
*locations intermediate fluid circles*******************************************
locationea1,locationea2,locationea3,locationea4
locationeb1,locationeb2,locationeb3,locationeb4
locationec1,locationec2,locationec3,locationec4,locationec5,locationec6,locationec7,locationec8,locationec9,locationec10
locationec11,locationec12,locationec13,locationec14
locationed1,locationed2,locationed3,locationed4,locationed5,locationed6,locationed7,locationed8,locationed9,locationed10
locationed11,locationed12,locationed13,locationed14,locationed15,locationed16,locationed17,locationed18
locationef1,locationef2,locationef3,locationef4,locationef5,locationef6,locationef7,locationef8,locationef9,locationef10,locationef11
*objece*************************************************************************
hue1,hue2,cue1,cue2,numbere1,numbere2
hue,cue,huce,cuce,numbere
lineartace,tace,tace2,tace3,tace4
;
*
*mass flow pattern**************************************************************
*mass flow pattern for plants***************************************************
massea1(p,l,k,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and sqsthi(p,l)<=ord(k) and ord(k)<=NK)                                     ..   sum(ls$(lls(p,l,ls)),flsk(p,l,ls,k))=e=fl(p,l);
massea2(p,l,ls,k,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<ord(k) and ord(n)=ord(k) and ord(k)<=NK) ..   flsk(p,l,ls,k)=e=flsk(p,l,ls,k-1)+sum((lss)$(lls(p,l,lss) and ord(lss)<>ord(ls)),flr(p,l,lss,ls,n))-sum((lss)$(lls(p,l,lss) and ord(lss)<>ord(ls)),flr(p,l,ls,lss,n));
massea3(p,m,k)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and (sqstci(p,m)-1)>=ord(k))                                                  ..   sum(ms$(mms(p,m,ms)),fmsk(p,m,ms,k))=e=fm(p,m);
massea4(p,m,ms,k,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and (sqstci(p,m)-1)>ord(k) and ord(n)=ord(k)+1)          ..   fmsk(p,m,ms,k)=e=fmsk(p,m,ms,k+1)+sum((mss)$(mms(p,m,mss) and ord(mss)<>ord(ms)),fmr(p,m,mss,ms,n))-sum((mss)$(mms(p,m,mss) and ord(mss)<>ord(ms)),fmr(p,m,ms,mss,n));

*mass flow pattern for intermediate fluids**************************************
masseb1(li,k)$(ord(k)>=sqsthii(li) and ord(k)<sqsthie(li))                                                              ..   sum(ls$(hif(li,ls)),flisk(li,ls,k))=e=flif(li);
masseb2(li,ls,k,n)$(hif(li,ls) and ord(n)=ord(k) and ord(k)>sqsthii(li) and ord(k)<sqsthie(li))                         ..   flisk(li,ls,k)=e=flisk(li,ls,k-1)+sum((lss)$(hif(li,lss) and ord(lss)<>ord(ls)),flir(li,lss,ls,n))-sum((lss)$(hif(li,lss) and ord(lss)<>ord(ls)),flir(li,ls,lss,n));
masseb3(li,ls,k,mi,ms,kk)$(hif(li,ls) and cif(mi,ms) and ord(li)=ord(mi) and ord(ls)=ord(ms) and ord(k)=sqsthii(li) and ord(kk)=sqstcie(mi))
                                                                                                                        ..   flisk(li,ls,k)=e=fmisk(mi,ms,kk)-sum((mss,n)$(cif(mi,mss) and ord(n)=sqstcie(mi) and ord(mss)<>ord(ms)),fmir(mi,ms,mss,n))+sum((mss,n)$(cif(mi,mss) and ord(n)=sqstcie(mi) and ord(mss)<>ord(ms)),fmir(mi,mss,ms,n));
masseb4(mi,k)$(ord(k)>=sqstcie(mi) and ord(k)<sqstcii(mi))                                                              ..   sum(ms$(cif(mi,ms)),fmisk(mi,ms,k))=e=fmif(mi);
masseb5(mi,ms,k,n)$(cif(mi,ms) and ord(n)=ord(k)+1 and ord(k)<sqstcii(mi)-1 and ord(k)>=sqstcie(mi))                    ..   fmisk(mi,ms,k)=e=fmisk(mi,ms,k+1)+sum((mss)$(cif(mi,mss) and ord(mss)<>ord(ms)),fmir(mi,mss,ms,n))-sum((mss)$(cif(mi,mss) and ord(mss)<>ord(ms)),fmir(mi,ms,mss,n));
masseb6(mi,ms,k,li,ls,kk)$(hif(li,ls) and cif(mi,ms) and ord(li)=ord(mi) and ord(ls)=ord(ms) and ord(k)=sqstcii(mi)-1 and ord(kk)=sqsthie(li)-1)
                                                                                                                        ..   fmisk(mi,ms,k)=e=flisk(li,ls,kk)-sum((lss,n)$(hif(li,lss) and ord(n)=sqsthie(li) and ord(lss)<>ord(ls)),flir(li,ls,lss,n))+sum((lss,n)$(hif(li,lss) and ord(n)=sqsthie(li) and ord(lss)<>ord(ls)),flir(li,lss,ls,n));
masseb7(li,mi)$(ord(li)=ord(mi) and ord(li)<=nif and ord(mi)<=nif)                                                      ..   flif(li)=e=fmif(mi);

*mass flow pattern, constraints for mass flows between substreams of plants*****
massec1(p,l,lss,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,lss) and ord(n)>sqsthi(p,l) and ord(n)<NL)      .. sum((ls)$(lls(p,l,ls) and ord(lss)<>ord(ls)),flr(p,l,lss,ls,n))=l=fl(p,l)*olsn(p,l,lss,n);
massec2(p,m,mss,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,mss) and ord(n)<sqstci(p,m) and ord(n)>1)       .. sum((ms)$(mms(p,m,ms) and ord(mss)<>ord(ms)),fmr(p,m,mss,ms,n))=l=fm(p,m)*omsn(p,m,mss,n);
massec3(p,l,ls,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and ord(n)<NL)        .. sum((lss)$(lls(p,l,lss) and ord(lss)<>ord(ls)),flr(p,l,lss,ls,n))=l=fl(p,l)*ilsn(p,l,ls,n);
massec4(p,m,ms,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m) and ord(n)>1)         .. sum((mss)$(mms(p,m,mss) and ord(mss)<>ord(ms)),fmr(p,m,mss,ms,n))=l=fm(p,m)*imsn(p,m,ms,n);
massec5(p,l,lss,n,k)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,lss) and ord(n)>sqsthi(p,l) and ord(k)=ord(n)-1 and ord(n)<NL)    .. sum((ls)$(lls(p,l,ls) and ord(lss)<>ord(ls)),flr(p,l,lss,ls,n))=l=flsk(p,l,lss,k);
massec6(p,m,mss,n,k)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,mss) and ord(n)<sqstci(p,m) and ord(k)=ord(n) and ord(n)>1)       .. sum((ms)$(mms(p,m,ms) and ord(mss)<>ord(ms)),fmr(p,m,mss,ms,n))=l=fmsk(p,m,mss,k);
massec7(p,l,ls,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and ord(n)<NL)        .. olsn(p,l,ls,n)+ilsn(p,l,ls,n)=l=1;
massec8(p,m,ms,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m) and ord(n)>1)         .. omsn(p,m,ms,n)+imsn(p,m,ms,n)=l=1;

*mass flow pattern, constraints for mass flows between intemediate fluids*******
massed1(li,lss,n)$(ifs>1 and hif(li,lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))                            ..  sum((ls)$(hif(li,ls) and ord(lss)<>ord(ls)),flir(li,lss,ls,n))=l=mfif*olisn(li,lss,n);
massed2(mi,mss,n)$(ifs>1 and cif(mi,mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))                            ..  sum((ms)$(cif(mi,ms) and ord(mss)<>ord(ms)),fmir(mi,mss,ms,n))=l=mfif*omisn(mi,mss,n);
massed3(li,ls,n)$(ifs>1 and hif(li,ls) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))                              ..  sum((lss)$(hif(li,lss) and ord(lss)<>ord(ls)),flir(li,lss,ls,n))=l=mfif*ilisn(li,ls,n);
massed4(mi,ms,n)$(ifs>1 and cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))                              ..  sum((mss)$(cif(mi,mss) and ord(mss)<>ord(ms)),fmir(mi,mss,ms,n))=l=mfif*imisn(mi,ms,n);
massed5(li,lss,n,k)$(ifs>1 and hif(li,lss) and ord(k)=ord(n)-1 and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))      ..  sum((ls)$(hif(li,ls) and ord(lss)<>ord(ls)),flir(li,lss,ls,n))=l=flisk(li,lss,k);
massed6(mi,mss,n,k)$(ifs>1 and cif(mi,mss) and ord(k)=ord(n) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))        ..  sum((ms)$(cif(mi,ms) and ord(mss)<>ord(ms)),fmir(mi,mss,ms,n))=l=fmisk(mi,mss,k);
massed7(li,ls,n)$(ifs>1 and hif(li,ls) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))                              ..  olisn(li,ls,n)+ilisn(li,ls,n)=l=1;
massed8(mi,ms,n)$(ifs>1 and cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))                              ..  omisn(mi,ms,n)+imisn(mi,ms,n)=l=1;

*energy flow pattern************************************************************
*energy flow pattern for plants*************************************************
energyea1(p,l,ls,k,n)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)=sqsthi(p,l) and ord(n)=ord(k))                     ..   rqhs(p,l,ls,n)=e=flsk(p,l,ls,k)*(thi(p,l)-tn(n));
energyea2(p,l,n)$(ord(p)<=nump and hpl(p,l) and ord(n)=NL)                                                                     ..   sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))=e=fl(p,l)*(the(p,l)-tn(n));
energyea3(p,l,ls,k,n)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)=ord(k) and sqsthi(p,l)<=ord(k) and ord(k)<=NK)     ..   flsk(p,l,ls,k)*(tn(n)-tn(n+1))+rqhs(p,l,ls,n)-rqhs(p,l,ls,n+1)
                                                                                                                                   -sum((m,ms)$(mms(p,m,ms) and sqstci(p,m)>ord(k)),q(p,l,ls,m,ms,k))
                                                                                                                                   -sum((mi,ms)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),qlmi(p,l,ls,mi,ms,k))=e=0;
energyea4(p,m,ms,n,k)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)=sqstci(p,m) and ord(k)=ord(n)-1)                   ..   rqcs(p,m,ms,n)=e=fmsk(p,m,ms,k)*(tn(n)-tci(p,m));
energyea5(p,m,n)$(ord(p)<=nump and cpm(p,m) and ord(n)=1)                                                                      ..   sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n))=e=fm(p,m)*(tn(n)-tce(p,m));
energyea6(p,m,ms,k,n)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)=ord(k) and sqstci(p,m)>ord(k))                     ..   fmsk(p,m,ms,k)*(tn(n)-tn(n+1))+rqcs(p,m,ms,n+1)-rqcs(p,m,ms,n)
                                                                                                                                   -sum((l,ls)$(lls(p,l,ls) and sqsthi(p,l)<=ord(k)),q(p,l,ls,m,ms,k))
                                                                                                                                   -sum((li,ls)$(hif(li,ls) and ord(k)<sqsthie(li) and ord(k)>=sqsthii(li)),qlim(p,li,ls,m,ms,k))=e=0;
energyea7(p,l,ls,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and ord(n)<=NL)            ..   rqhs(p,l,ls,n)=l=MRLn(p,l,n)*(1-olsn(p,l,ls,n));
energyea8(p,m,ms,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m))                           ..   rqcs(p,m,ms,n)=l=MRMn(p,m,n)*(1-omsn(p,m,ms,n));

*energy flow pattern for intermediate fluids************************************
energyeb1(li,ls,n,mi,ms,nn)$(hif(li,ls) and cif(mi,ms) and ord(li)=ord(mi) and ord(ls)=ord(ms) and ord(n)=sqsthii(li) and ord(nn)=sqstcie(mi))    ..   rqhis(li,ls,n)=e=0-rqcis(mi,ms,nn);
energyeb2(li,ls,n,mi,ms,nn)$(hif(li,ls) and cif(mi,ms) and ord(li)=ord(mi) and ord(ls)=ord(ms) and ord(nn)=sqsthie(li) and ord(n)=sqstcii(mi))    ..   rqcis(mi,ms,n)=e=0-rqhis(li,ls,nn);
energyeb3(li,ls,k,n)$(hif(li,ls) and ord(n)=ord(k) and sqsthii(li)<=ord(k) and ord(k)<sqsthie(li))                            ..   flisk(li,ls,k)*(tn(n)-tn(n+1))+rqhis(li,ls,n)-rqhis(li,ls,n+1)
                                                                                                                                   -sum((p,m,ms)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and sqstci(p,m)>ord(k)),qlim(p,li,ls,m,ms,k))=e=0;
energyeb4(mi,ms,k,n)$(cif(mi,ms) and ord(n)=ord(k) and sqstcie(mi)<=ord(k) and ord(k)<sqstcii(mi))                            ..   fmisk(mi,ms,k)*(tn(n)-tn(n+1))+rqcis(mi,ms,n+1)-rqcis(mi,ms,n)
                                                                                                                                   -sum((p,l,ls)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k)),qlmi(p,l,ls,mi,ms,k))=e=0;
energyeb5(li,ls,n)$(ifs>1 and hif(li,ls) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))                                      ..   rqhis(li,ls,n)=l=PMRLIn(li,n)*(1-olisn(li,ls,n));
energyeb6(mi,ms,n)$(ifs>1 and cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))                                      ..   rqcis(mi,ms,n)=l=PMRMIn(mi,n)*(1-omisn(mi,ms,n));

energyec1(li,ls,n)$(hif(li,ls) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li))                ..   rqhis(li,ls,n)=g=NMRLIn(li,n)*(1-xlisn(li,ls,n));
energyec2(mi,ms,n)$(cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi))                ..   rqcis(mi,ms,n)=g=NMRMIn(mi,n)*(1-xmisn(mi,ms,n));
energyec3(li,ls,n)$(hif(li,ls) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li))                ..   rqhis(li,ls,n)=l=PMRLIn(li,n)*xlisn(li,ls,n);
energyec4(mi,ms,n)$(cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi))                ..   rqcis(mi,ms,n)=l=PMRMIn(mi,n)*xmisn(mi,ms,n);
energyec5(li,ls,n)$(ifs>1 and hif(li,ls) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li))      ..   xlisn(li,ls,n)=g=olisn(li,ls,n);
energyec6(mi,ms,n)$(ifs>1 and cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi))      ..   xmisn(mi,ms,n)=g=omisn(mi,ms,n);
energyec7(li,ls,n)$(hif(li,ls) and ord(n)>=sqsthii(li) and ord(n)<sqsthie(li))                 ..   xlisn(li,ls,n)=l=xlisn(li,ls,n+1);
energyec8(mi,ms,n)$(cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))                 ..   xmisn(mi,ms,n)=g=xmisn(mi,ms,n+1);

energyed1(li,ls,n)$(hif(li,ls) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li))                ..   rqhis(li,ls,n)+slrqhis(li,ls,n)=e=prqhis(li,ls,n);
energyed2(li,ls,n)$(hif(li,ls) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li))                ..   slrqhis(li,ls,n)=l=-NMRLIn(li,n)*(1-xlisn(li,ls,n));
energyed3(mi,ms,n)$(cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi))                ..   rqcis(mi,ms,n)+slrqcis(mi,ms,n)=e=prqcis(mi,ms,n);
energyed4(mi,ms,n)$(cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi))                ..   slrqcis(mi,ms,n)=l=-NMRMIn(mi,n)*(1-xmisn(mi,ms,n));

energyee1(p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)=ord(n))      .. q(p,l,ls,m,ms,k)=l=(thi(p,l)-tn(n+1))*flsk(p,l,ls,k);
energyee2(p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)=ord(n))      .. q(p,l,ls,m,ms,k)=l=(tn(n)-tci(p,m))*fmsk(p,m,ms,k);
energyee3(p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)=ord(n))  .. q(p,l,ls,m,ms,k)=l=(thi(p,l)-tn(n+1))*flsk(p,l,ls,k);
energyee4(p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)=ord(n))   .. q(p,l,ls,m,ms,k)=l=(tn(n)-tci(p,m))*fmsk(p,m,ms,k);
energyee5(p,li,ls,m,ms,k,n)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(n)=ord(k))                .. qlim(p,li,ls,m,ms,k)=l=(tn(n)-tci(p,m))*fmsk(p,m,ms,k);
energyee6(p,li,ls,m,ms,k,n)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(n)=ord(k))                .. qlim(p,li,ls,m,ms,k)=l=(Tlimax-tn(n+1))*flisk(li,ls,k);
energyee7(p,l,ls,mi,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k))               .. qlmi(p,l,ls,mi,ms,k)=l=(thi(p,l)-tn(n+1))*flsk(p,l,ls,k);
energyee8(p,l,ls,mi,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k))               .. qlmi(p,l,ls,mi,ms,k)=l=(tn(n)-Tmimin)*fmisk(mi,ms,k);
energyee9(p,l,ls,k,n)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and (ord(n)-1)=ord(k) and ord(n)<NL)  ..   rqhs(p,l,ls,n)=l=flsk(p,l,ls,k)*(thi(p,l)-tn(n));
energyee10(p,m,ms,n,k)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m) and ord(k)=ord(n) and ord(n)>1)      ..   rqcs(p,m,ms,n)=l=fmsk(p,m,ms,k)*(tn(n)-tci(p,m));
energyee11(li,ls,k,n)$(hif(li,ls) and sqsthii(li)<ord(n) and ord(n)<=sqsthie(li) and (ord(n)-1)=ord(k))                       ..   rqhis(li,ls,n)=l=(Tlimax-tn(n))*flisk(li,ls,k);
energyee12(li,ls,k,n)$(hif(li,ls) and sqsthii(li)<ord(n) and ord(n)<=sqsthie(li) and (ord(n)-1)=ord(k))                       ..   rqhis(li,ls,n)=g=(Tlimin-tn(n))*flisk(li,ls,k);
energyee13(li,ls,k,n)$(hif(li,ls) and sqsthii(li)=ord(n) and ord(n)=ord(k))                                                   ..   rqhis(li,ls,n)=l=(Tlimax-tn(n))*flisk(li,ls,k);
energyee14(li,ls,k,n)$(hif(li,ls) and sqsthii(li)=ord(n) and ord(n)=ord(k))                                                   ..   rqhis(li,ls,n)=g=(Tlimin-tn(n))*flisk(li,ls,k);
energyee15(mi,ms,k,n)$(cif(mi,ms) and sqstcie(mi)<=ord(n) and ord(n)<sqstcii(mi) and ord(n)=ord(k))                           ..   rqcis(mi,ms,n)=l=(tn(n)-Tmimin)*fmisk(mi,ms,k);
energyee16(mi,ms,k,n)$(cif(mi,ms) and sqstcie(mi)<=ord(n) and ord(n)<sqstcii(mi) and ord(n)=ord(k))                           ..   rqcis(mi,ms,n)=g=(tn(n)-Tmimax)*fmisk(mi,ms,k);
energyee17(mi,ms,k,n)$(cif(mi,ms) and ord(n)=sqstcii(mi) and (ord(n)-1)=ord(k))                                               ..   rqcis(mi,ms,n)=l=(tn(n)-Tmimin)*fmisk(mi,ms,k);
energyee18(mi,ms,k,n)$(cif(mi,ms) and ord(n)=sqstcii(mi) and (ord(n)-1)=ord(k))                                               ..   rqcis(mi,ms,n)=g=(tn(n)-Tmimax)*fmisk(mi,ms,k);

energyef1(p,l)$(ord(p)<=nump and hpl(p,l))                                      ..   sum((ls,m,ms,k)$(lls(p,l,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k))
                                                                                    +sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k))
                                                                                    +sum((ls,mi,ms,k)$(lls(p,l,ls) and cif(mi,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),qlmi(p,l,ls,mi,ms,k))=e=HL(p,l);
energyef2(p,m)$(ord(p)<=nump and cpm(p,m))                                      ..   sum((l,ls,ms,k)$(mms(p,m,ms) and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k))
                                                                                    +sum((l,ls,ms,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k))
                                                                                    +sum((li,ls,ms,k)$(mms(p,m,ms) and hif(li,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),qlim(p,li,ls,m,ms,k))=e=CL(p,m);
energyef3(li,mi)$(ord(li)<=nif and ord(mi)<=nif and ord(li)=ord(mi))            ..   sum((p,l,ls,ms,k)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and cif(mi,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),qlmi(p,l,ls,mi,ms,k))
                                                                                  =e=sum((p,ls,m,ms,k)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and hif(li,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),qlim(p,li,ls,m,ms,k));

*logical constrains*************************************************************
logicalea1(p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m))                          .. q(p,l,ls,m,ms,k)-Uk(p,l,m,k)*z(p,l,ls,m,ms,k)=l=0;
logicalea2(p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m))  .. q(p,l,ls,m,ms,k)-Uk(p,l,m,k)*z(p,l,ls,m,ms,k)=l=0;
logicalea3(p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m))   .. q(p,l,ls,m,ms,k)-Uk(p,l,m,k)*z(p,l,ls,m,ms,k)=l=0;
logicalea4(p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li))                .. qlim(p,li,ls,m,ms,k)-Ulimk(p,li,m,k)*zlim(p,li,ls,m,ms,k)=l=0;
logicalea5(p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi))               .. qlmi(p,l,ls,mi,ms,k)-Ulmik(p,l,mi,k)*zlmi(p,l,ls,mi,ms,k)=l=0;

*b1 b3 only one heat transfer in each temperature interval
*b2 b4 at least one heat transfer for each process stream
*b7 at most (exs) heat transfer for each process stream substream pair
*b5-b6 constraints at k=1 and k=NK
logicaleb1(p,l,ls,k)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k) and ord(k)<=NK)                                 .. sum((m,ms)$(cpm(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m)),z(p,l,ls,m,ms,k))+sum((m,ms)$(cum(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),z(p,l,ls,m,ms,k))
                                                                                                                                          +sum((mi,ms)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zlmi(p,l,ls,mi,ms,k))=l=1;
logicaleb2(p,l)$(ord(p)<=nump and hpl(p,l))                                                                                             .. sum((ls,m,ms,k)$(lls(p,l,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),z(p,l,ls,m,ms,k))
                                                                                                                                          +sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),z(p,l,ls,m,ms,k))
                                                                                                                                          +sum((ls,mi,ms,k)$(lls(p,l,ls) and cif(mi,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zlmi(p,l,ls,mi,ms,k))=g=1;
logicaleb3(p,m,ms,k)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and sqstci(p,m)>ord(k))                                                 .. sum((l,ls)$(hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l)),z(p,l,ls,m,ms,k))+sum((l,ls)$(hul(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),z(p,l,ls,m,ms,k))
                                                                                                                                          +sum((li,ls)$(hif(li,ls) and ord(k)<sqsthie(li) and ord(k)>=sqsthii(li)),zlim(p,li,ls,m,ms,k))=l=1;
logicaleb4(p,m)$(ord(p)<=nump and cpm(p,m))                                                                                             .. sum((ms,l,ls,k)$(mms(p,m,ms) and hpl(p,l) and lls(p,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l)),z(p,l,ls,m,ms,k))
                                                                                                                                          +sum((ms,l,ls,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),z(p,l,ls,m,ms,k))
                                                                                                                                          +sum((ms,li,ls,k)$(mms(p,m,ms) and hif(li,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),zlim(p,li,ls,m,ms,k))=g=1;
logicaleb5(p,l,ls,m,ms,k,lss,mm,mss)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and lls(p,l,ls) and lls(p,l,lss) and mms(p,m,ms) and mms(p,mm,mss) and cpm(p,mm) and ord(k)=NK)
                                                                                                                                                                  .. z(p,l,lss,mm,mss,k)=l=1-z(p,l,ls,m,ms,k);
logicaleb6(p,l,ls,m,ms,k,mss,ll,lss)$(ord(p)<=nump and cpm(p,m) and hul(p,l) and thi(p,l)=Tmax and lls(p,l,ls) and mms(p,m,ms) and mms(p,m,mss) and lls(p,ll,lss) and hpl(p,ll) and ord(k)=1)
                                                                                                                                                                  .. z(p,ll,lss,m,mss,k)=l=1-z(p,l,ls,m,ms,k);
logicaleb7(p,l,ls,m,ms)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and exs2>1)                                                       .. sum(k$(ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l)),zz(p,l,ls,m,ms,k))=l=exs;
*logicaleb8(p,l,ls,m,ms,k,mss,li,lss)$(ord(p)<=nump and cpm(p,m) and hul(p,l) and thi(p,l)=Tmax and lls(p,l,ls) and mms(p,m,ms) and mms(p,m,mss) and hif(li,lss) and ord(k)=1)
*                                                                                                                                                                  .. zlim(p,li,lss,m,mss,k)=l=1-z(p,l,ls,m,ms,k);
*logicaleb9(p,l,ls,m,ms,k,lss,mi,mss)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and lls(p,l,ls) and lls(p,l,lss) and mms(p,m,ms) and cif(mi,mss) and ord(k)=NK)
*                                                                                                                                                                  .. zlmi(p,l,lss,mi,mss,k)=l=1-z(p,l,ls,m,ms,k);

*c1 c3 only one heat transfer in each temperature interval
*c2 c4 at least one heat transfer for each intermediate fluid stream
*c5 c6 at most (exs) heat transfer for each substream pair
*c11 at each plant, if hot process stream exchange heat with cold intermediate fluid at kk, there is no heat transfer match for cold process stream with hot intermediate fluid at all k>=kk.
logicalec1(li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li))                                               .. sum((p,m,ms)$(mms(p,m,ms) and cpm(p,m) and sqstci(p,m)>ord(k)),zlim(p,li,ls,m,ms,k))=l=1;
logicalec2(li)$(ord(li)<=nif)                                                                                                 .. sum((p,ls,m,ms,k)$(mms(p,m,ms) and cpm(p,m) and hif(li,ls) and sqstci(p,m)>ord(k) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),zlim(p,li,ls,m,ms,k))=g=1;
logicalec3(mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi))                                               .. sum((p,l,ls)$(lls(p,l,ls) and hpl(p,l) and sqsthi(p,l)<=ord(k)),zlmi(p,l,ls,mi,ms,k))=l=1;
logicalec4(mi)$(ord(mi)<=nif)                                                                                                 .. sum((p,l,ls,ms,k)$(lls(p,l,ls) and hpl(p,l) and cif(mi,ms) and sqsthi(p,l)<=ord(k) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zlmi(p,l,ls,mi,ms,k))=g=1;
logicalec5(p,li,ls,m,ms)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and exs2>1)                                .. sum(k$(sqstci(p,m)>ord(k) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),zzlim(p,li,ls,m,ms,k))=l=exs;
logicalec6(p,l,ls,mi,ms)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and exs2>1)                                .. sum(k$(sqsthi(p,l)<=ord(k) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zzlmi(p,l,ls,mi,ms,k))=l=exs;
logicalec7(p,li,ls,m,ms,k,n)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)=ord(n))       .. zlim(p,li,ls,m,ms,k)=l=xlisn(li,ls,n);
logicalec8(p,li,ls,m,ms,k,n)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and (ord(k)+1)=ord(n))   .. zlim(p,li,ls,m,ms,k)=l=xlisn(li,ls,n);
logicalec9(p,l,ls,mi,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and (ord(k)+1)=ord(n))  .. zlmi(p,l,ls,mi,ms,k)=l=xmisn(mi,ms,n);
logicalec10(p,l,ls,mi,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(k)=ord(n))     .. zlmi(p,l,ls,mi,ms,k)=l=xmisn(mi,ms,n);
*logicalec11(p,l,ls,m,ms,li,lss,mi,mss,k,kk)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and cpm(p,m) and mms(p,m,ms) and hif(li,lss) and cif(mi,mss) and ord(kk)<=ord(k) and ord(kk)>=sqsthi(p,l) and ord(kk)<sqstcii(mi) and ord(kk)>=sqstcie(mi) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li))
*                                                                                                                              .. zlim(p,li,lss,m,ms,k)+zlmi(p,l,ls,mi,mss,kk)=l=1;

*d1-d6 at most one heat transfer for each pair at each temperature interval
*d7 at most (exs2) for each pair at all tempeature intervals
logicaled1(p,l,m,k)$((pnls(p)>1 or pnms(p)>1) and ord(p)<=nump and hpl(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and exs2>1)                             .. sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),z(p,l,ls,m,ms,k))=l=1;
logicaled2(p,l,m,k)$((pnls(p)>1 or pnms(p)>1) and ord(p)<=nump and hpl(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and exs2>1)                             .. sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),zz(p,l,ls,m,ms,k))=l=1;
logicaled3(p,li,m,k)$((ifs>1 or pnms(p)>1) and ord(p)<=nump and ord(li)<=nif and cpm(p,m) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and exs2>1)     .. sum((ls,ms)$(hif(li,ls) and mms(p,m,ms)),zlim(p,li,ls,m,ms,k))=l=1;
logicaled4(p,li,m,k)$((ifs>1 or pnms(p)>1) and ord(p)<=nump and ord(li)<=nif and cpm(p,m) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and exs2>1)     .. sum((ls,ms)$(hif(li,ls) and mms(p,m,ms)),zzlim(p,li,ls,m,ms,k))=l=1;
logicaled5(p,l,mi,k)$((pnls(p)>1 or ifs>1) and ord(p)<=nump and hpl(p,l) and ord(mi)<=nif and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and exs2>1)    .. sum((ls,ms)$(cif(mi,ms) and lls(p,l,ls)),zlmi(p,l,ls,mi,ms,k))=l=1;
logicaled6(p,l,mi,k)$((pnls(p)>1 or ifs>1) and ord(p)<=nump and hpl(p,l) and ord(mi)<=nif and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and exs2>1)    .. sum((ls,ms)$(cif(mi,ms) and lls(p,l,ls)),zzlmi(p,l,ls,mi,ms,k))=l=1;
logicaled7(p,l,m)$((pnls(p)>1 or pnms(p)>1) and ord(p)<=nump and hpl(p,l) and cpm(p,m))                                                                                         .. sum((ls,ms,k)$(lls(p,l,ls) and mms(p,m,ms) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l)),zz(p,l,ls,m,ms,k))=l=exs2;
logicaled8(p,li,m)$((ifs>1 or pnms(p)>1) and ord(p)<=nump and ord(li)<=nif and cpm(p,m))                                                                                        .. sum((ls,ms,k)$(hif(li,ls) and mms(p,m,ms) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),zzlim(p,li,ls,m,ms,k))=l=exs2;
logicaled9(p,l,mi)$((pnls(p)>1 or ifs>1) and ord(p)<=nump and hpl(p,l) and ord(mi)<=nif)                                                                                        .. sum((ls,ms,k)$(lls(p,l,ls) and cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(k)>=sqsthi(p,l)),zzlmi(p,l,ls,mi,ms,k))=l=exs2;

*d8-d10 ensure utility consumption for specific streams
logicalee1(p,m)$(ord(p)<=nump and cpm(p,m) and HUpm(p,m)>0)                     .. sum((ms,l,ls,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),z(p,l,ls,m,ms,k))=g=1;
logicalee2(p,l)$(ord(p)<=nump and hpl(p,l) and CUpl(p,l)>0)                     .. sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)>=sqstce(p,m) and ord(k)<sqstci(p,m)),z(p,l,ls,m,ms,k))=g=1;
logicalee3(p,m)$(ord(p)<=nump and cpm(p,m) and HUpm(p,m)>0)                     .. sum((ms,l,ls,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),q(p,l,ls,m,ms,k))=g=HUpm(p,m);
logicalee4(p,l)$(ord(p)<=nump and hpl(p,l) and CUpl(p,l)>0)                     .. sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqstce(p,m) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k))=g=CUpl(p,l);
logicalee5(p,l)$(ord(p)<=nump and hpl(p,l) and xpl(p,l)=1)                      .. sum((ls,m,ms,k)$(lls(p,l,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),z(p,l,ls,m,ms,k))
                                                                                   +2*sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),z(p,l,ls,m,ms,k))
                                                                                   +sum((ls,mi,ms,k)$(lls(p,l,ls) and cif(mi,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zlmi(p,l,ls,mi,ms,k))=g=2;
logicalee6(p,m)$(ord(p)<=nump and cpm(p,m) and xpm(p,m)=1)                      .. sum((ms,l,ls,k)$(mms(p,m,ms) and hpl(p,l) and lls(p,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l)),z(p,l,ls,m,ms,k))
                                                                                   +2*sum((ms,l,ls,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),z(p,l,ls,m,ms,k))
                                                                                   +sum((ms,li,ls,k)$(mms(p,m,ms) and hif(li,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),zlim(p,li,ls,m,ms,k))=g=2;

*heat exchanger counting********************************************************
countingea1(p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)=sqsthi(p,l) and ord(k)<sqstci(p,m))                                   ..    zz(p,l,ls,m,ms,k)=e=z(p,l,ls,m,ms,k);
countingea2(p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(p,m))                                   ..    zz(p,l,ls,m,ms,k)=l=z(p,l,ls,m,ms,k);
countingea3(p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(n)=ord(k))               ..    zz(p,l,ls,m,ms,k)=g=z(p,l,ls,m,ms,k)-1*z(p,l,ls,m,ms,k-1);
countingea4(p,l,ls,m,ms,k,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(n)=ord(k)) ..    zz(p,l,ls,m,ms,k)=g=ilsn(p,l,ls,n)+z(p,l,ls,m,ms,k)-1;
countingea5(p,l,ls,m,ms,k,n)$(pnms(p)>1 and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(n)=ord(k)) ..    zz(p,l,ls,m,ms,k)=g=imsn(p,m,ms,n)+z(p,l,ls,m,ms,k)-1;
countingea6(p,l,ls,m,ms,k,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(n)=ord(k)) ..    zz(p,l,ls,m,ms,k)=g=olsn(p,l,ls,n)+z(p,l,ls,m,ms,k)-1;
countingea7(p,l,ls,m,ms,k,n)$(pnms(p)>1 and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(n)=ord(k)) ..    zz(p,l,ls,m,ms,k)=g=omsn(p,m,ms,n)+z(p,l,ls,m,ms,k)-1;
countingea8(p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)=NK)                                                                   ..    zzc(p,l)=g=z(p,l,ls,m,ms,k);
countingea9(p,l,ls,m,ms,k)$(ord(p)<=nump and cpm(p,m) and hul(p,l) and lls(p,l,ls) and mms(p,m,ms) and ord(k)=1)                                                                    ..    zzh(p,m)=g=z(p,l,ls,m,ms,k);

countingeb1(p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)=sqsthii(li) and ord(k)<sqstci(p,m))                                                          ..    zzlim(p,li,ls,m,ms,k)=e=zlim(p,li,ls,m,ms,k);
countingeb2(p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m))                                   ..    zzlim(p,li,ls,m,ms,k)=l=zlim(p,li,ls,m,ms,k);
countingeb3(p,li,ls,m,ms,k,n)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m) and ord(n)=ord(k))               ..    zzlim(p,li,ls,m,ms,k)=g=zlim(p,li,ls,m,ms,k)-1*zlim(p,li,ls,m,ms,k-1);
countingeb4(p,li,ls,m,ms,k,n)$(ifs>1 and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m) and ord(n)=ord(k))     ..    zzlim(p,li,ls,m,ms,k)=g=ilisn(li,ls,n)+zlim(p,li,ls,m,ms,k)-1;
countingeb5(p,li,ls,m,ms,k,n)$(pnms(p)>1 and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m) and ord(n)=ord(k)) ..    zzlim(p,li,ls,m,ms,k)=g=imsn(p,m,ms,n)+zlim(p,li,ls,m,ms,k)-1;
countingeb6(p,li,ls,m,ms,k,n)$(ifs>1 and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m) and ord(n)=ord(k))     ..    zzlim(p,li,ls,m,ms,k)=g=olisn(li,ls,n)+zlim(p,li,ls,m,ms,k)-1;
countingeb7(p,li,ls,m,ms,k,n)$(pnms(p)>1 and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m) and ord(n)=ord(k)) ..    zzlim(p,li,ls,m,ms,k)=g=omsn(p,m,ms,n)+zlim(p,li,ls,m,ms,k)-1;

countingec1(p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi))                                   ..    zzlmi(p,l,ls,mi,ms,k)=e=zlmi(p,l,ls,mi,ms,k);
countingec2(p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi))                                   ..    zzlmi(p,l,ls,mi,ms,k)=l=zlmi(p,l,ls,mi,ms,k);
countingec3(p,l,ls,mi,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k))               ..    zzlmi(p,l,ls,mi,ms,k)=g=zlmi(p,l,ls,mi,ms,k)-1*zlmi(p,l,ls,mi,ms,k-1);
countingec4(p,l,ls,mi,ms,k,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k)) ..    zzlmi(p,l,ls,mi,ms,k)=g=ilsn(p,l,ls,n)+zlmi(p,l,ls,mi,ms,k)-1;
countingec5(p,l,ls,mi,ms,k,n)$(ifs>1 and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k))     ..    zzlmi(p,l,ls,mi,ms,k)=g=imisn(mi,ms,n)+zlmi(p,l,ls,mi,ms,k)-1;
countingec6(p,l,ls,mi,ms,k,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k)) ..    zzlmi(p,l,ls,mi,ms,k)=g=olsn(p,l,ls,n)+zlmi(p,l,ls,mi,ms,k)-1;
countingec7(p,l,ls,mi,ms,k,n)$(ifs>1 and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k))     ..    zzlmi(p,l,ls,mi,ms,k)=g=omisn(mi,ms,n)+zlmi(p,l,ls,mi,ms,k)-1;

*heat load counting*************************************************************
qcountingea1(p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m))                ..    zzz(p,l,ls,m,ms,k)=e=sum(kk$(ord(kk)<=ord(k)),zz(p,l,ls,m,ms,kk));
qcountingea2(p,l,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)) ..    zzz(p,l,ls,m,ms,k)-ord(ex)-exs*x(p,l,ls,m,ms,k,ex)=l=0;
qcountingea3(p,l,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)) ..    zzz(p,l,ls,m,ms,k)-ord(ex)+exs*x(p,l,ls,m,ms,k,ex)=g=0;
qcountingea4(p,l,ls,m,ms)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms))                                                                 ..    sum((k,ex)$(ex2(ex) and ord(k)<=NK),x(p,l,ls,m,ms,k,ex))=e=NK*exs-sum(k$(ord(k)<=NK),z(p,l,ls,m,ms,k));
qcountingea5(p,l,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)) ..    1-x(p,l,ls,m,ms,k,ex)=l=z(p,l,ls,m,ms,k);
qcountingea6(p,l,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)<=NK)                                 ..    qq(p,l,ls,m,ms,k,ex)-q(p,l,ls,m,ms,k)-Uk(p,l,m,k)*x(p,l,ls,m,ms,k,ex)=l=0;
qcountingea7(p,l,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)<=NK)                                 ..    qq(p,l,ls,m,ms,k,ex)-q(p,l,ls,m,ms,k)+Uk(p,l,m,k)*x(p,l,ls,m,ms,k,ex)=g=0;
qcountingea8(p,l,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)<=NK)                                 ..    qq(p,l,ls,m,ms,k,ex)-Uk(p,l,m,k)*(1-x(p,l,ls,m,ms,k,ex))=l=0;

qcountingeb1(p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m))                 ..    zzzlim(p,li,ls,m,ms,k)=e=sum(kk$(ord(kk)<=ord(k)),zzlim(p,li,ls,m,ms,kk));
qcountingeb2(p,li,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m))  ..    zzzlim(p,li,ls,m,ms,k)-ord(ex)-exs*xlim(p,li,ls,m,ms,k,ex)=l=0;
qcountingeb3(p,li,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m))  ..    zzzlim(p,li,ls,m,ms,k)-ord(ex)+exs*xlim(p,li,ls,m,ms,k,ex)=g=0;
qcountingeb4(p,li,ls,m,ms)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms))                                                                                         ..    sum((k,ex)$(ex2(ex) and ord(k)<=NK),xlim(p,li,ls,m,ms,k,ex))=e=NK*exs-sum(k$(ord(k)<=NK),zlim(p,li,ls,m,ms,k));
qcountingeb5(p,li,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m))  ..    1-xlim(p,li,ls,m,ms,k,ex)=l=zlim(p,li,ls,m,ms,k);
qcountingeb6(p,li,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m))  ..    qqlim(p,li,ls,m,ms,k,ex)-qlim(p,li,ls,m,ms,k)-Ulimk(p,li,m,k)*xlim(p,li,ls,m,ms,k,ex)=l=0;
qcountingeb7(p,li,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m))  ..    qqlim(p,li,ls,m,ms,k,ex)-qlim(p,li,ls,m,ms,k)+Ulimk(p,li,m,k)*xlim(p,li,ls,m,ms,k,ex)=g=0;
qcountingeb8(p,li,ls,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m))  ..    qqlim(p,li,ls,m,ms,k,ex)-Ulimk(p,li,m,k)*(1-xlim(p,li,ls,m,ms,k,ex))=l=0;

qcountingec1(p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi))                ..    zzzlmi(p,l,ls,mi,ms,k)=e=sum(kk$(ord(kk)<=ord(k)),zzlmi(p,l,ls,mi,ms,kk));
qcountingec2(p,l,ls,mi,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)) ..    zzzlmi(p,l,ls,mi,ms,k)-ord(ex)-exs*xlmi(p,l,ls,mi,ms,k,ex)=l=0;
qcountingec3(p,l,ls,mi,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)) ..    zzzlmi(p,l,ls,mi,ms,k)-ord(ex)+exs*xlmi(p,l,ls,mi,ms,k,ex)=g=0;
qcountingec4(p,l,ls,mi,ms)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls))                                                                                         ..    sum((k,ex)$(ex2(ex) and ord(k)<=NK),xlmi(p,l,ls,mi,ms,k,ex))=e=NK*exs-sum(k$(ord(k)<=NK),zlmi(p,l,ls,mi,ms,k));
qcountingec5(p,l,ls,mi,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)) ..    1-xlmi(p,l,ls,mi,ms,k,ex)=l=zlmi(p,l,ls,mi,ms,k);
qcountingec6(p,l,ls,mi,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)) ..    qqlmi(p,l,ls,mi,ms,k,ex)-qlmi(p,l,ls,mi,ms,k)-Ulmik(p,l,mi,k)*xlmi(p,l,ls,mi,ms,k,ex)=l=0;
qcountingec7(p,l,ls,mi,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)) ..    qqlmi(p,l,ls,mi,ms,k,ex)-qlmi(p,l,ls,mi,ms,k)+Ulmik(p,l,mi,k)*xlmi(p,l,ls,mi,ms,k,ex)=g=0;
qcountingec8(p,l,ls,mi,ms,k,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)) ..    qqlmi(p,l,ls,mi,ms,k,ex)-Ulmik(p,l,mi,k)*(1-xlmi(p,l,ls,mi,ms,k,ex))=l=0;

*locations**********************************************************************
locationea1(li,ls,n,mi,ms,nn,p)$(ord(p)<=nump and hif(li,ls) and cif(mi,ms) and ord(ls)=ord(ms) and ord(n)=sqsthii(li) and ord(nn)=sqstcie(mi))        ..   pli(li,ls,n,p)=e=pmi(mi,ms,nn,p);
locationea2(li,ls,n,p,k)$(ord(p)<=nump and hif(li,ls) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li) and ord(k)=(ord(n)-1))                            ..   pli(li,ls,n,p)=g=sum((m,ms)$(cpm(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m)),zlim(p,li,ls,m,ms,k));
locationea3(li,ls,n)$(hif(li,ls) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))                                                                       ..   sum(p$(ord(p)<=nump),pli(li,ls,n,p))=e=1;
locationea4(li,ls,n,p,k)$(ord(p)<=nump and hif(li,ls) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li) and ord(k)=(ord(n)-1))                            ..   pli(li,ls,n,p)=l=sum((m,ms)$(cpm(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m)),zlim(p,li,ls,m,ms,k))+pli(li,ls,n-1,p)+pli(li,ls,n+1,p);

locationeb1(mi,ms,n,li,ls,nn,p)$(ord(p)<=nump and hif(li,ls) and cif(mi,ms) and ord(ls)=ord(ms) and ord(n)=sqstcii(mi) and ord(nn)=sqsthie(li))        ..   pmi(mi,ms,n,p)=e=pli(li,ls,n,p);
locationeb2(mi,ms,n,p,k)$(ord(p)<=nump and cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi) and ord(k)=ord(n))                                ..   pmi(mi,ms,n,p)=g=sum((l,ls)$(hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l)),zlmi(p,l,ls,mi,ms,k));
locationeb3(mi,ms,n)$(cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))                                                                       ..   sum(p$(ord(p)<=nump),pmi(mi,ms,n,p))=e=1;
locationeb4(mi,ms,n,p,k)$(ord(p)<=nump and cif(mi,ms) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi) and ord(k)=ord(n))                                ..   pmi(mi,ms,n,p)=l=sum((l,ls)$(hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l)),zlmi(p,l,ls,mi,ms,k))+pmi(mi,ms,n+1,p)+pmi(mi,ms,n-1,p);

locationec1(li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li))    ..  flisk(li,ls,k)=l=mfif*zflisk(li,ls,k);
locationec2(mi,ms,k)$(cif(mi,ms) and ord(k)>=sqstcie(mi) and ord(k)<sqstcii(mi))    ..  fmisk(mi,ms,k)=l=mfif*zfmisk(mi,ms,k);
locationec3(li,ls,k,p,pp,n,nn)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(n)=ord(k) and ord(nn)=ord(n)+1 and ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp))  ..  ppli(li,ls,k)=g=pli(li,ls,n,p)+pli(li,ls,nn,pp)+zflisk(li,ls,k)-2;
locationec4(li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li))                                                                                                          ..  ppli(li,ls,k)=l=zflisk(li,ls,k);
locationec5(li,ls,k,p,pp,n,nn)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(n)=ord(k) and ord(nn)=ord(n)+1 and ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp))   ..  ppli(li,ls,k)=l=2-pli(li,ls,n,p)-pli(li,ls,nn,pp);
locationec6(mi,ms,k,p,pp,n,nn)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k) and ord(nn)=ord(n)+1 and ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp))  ..  ppmi(mi,ms,k)=g=pmi(mi,ms,n,p)+pmi(mi,ms,nn,pp)+zfmisk(mi,ms,k)-2;
locationec7(mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi))                                                                                                          ..  ppmi(mi,ms,k)=l=zfmisk(mi,ms,k);
locationec8(mi,ms,k,p,pp,n,nn)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k) and ord(nn)=ord(n)+1 and ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp))   ..  ppmi(mi,ms,k)=l=2-pmi(mi,ms,n,p)-pmi(mi,ms,nn,pp);
locationec9(li,ls,k,p,pp,n,nn)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(n)=ord(k) and ord(nn)=ord(n)+1 and ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp))  ..  ddli(li,ls,k)=g=(pli(li,ls,n,p)+pli(li,ls,nn,pp)+zflisk(li,ls,k)-2)*dd(p,pp);
locationec10(li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li))                                                                                                         ..  ddli(li,ls,k)=l=zflisk(li,ls,k)*mdd;
locationec11(li,ls,k,p,pp,n,nn)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(n)=ord(k) and ord(nn)=ord(n)+1 and ord(p)<=nump and ord(pp)<=nump)                     ..  ddli(li,ls,k)=l=(2-pli(li,ls,n,p)-pli(li,ls,nn,pp))*mdd+dd(p,pp);
locationec12(mi,ms,k,p,pp,n,nn)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k) and ord(nn)=ord(n)+1 and ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp)) ..  ddmi(mi,ms,k)=g=(pmi(mi,ms,n,p)+pmi(mi,ms,nn,pp)+zfmisk(mi,ms,k)-2)*dd(pp,p);
locationec13(mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi))                                                                                                         ..  ddmi(mi,ms,k)=l=zfmisk(mi,ms,k)*mdd;
locationec14(mi,ms,k,p,pp,n,nn)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and ord(n)=ord(k) and ord(nn)=ord(n)+1 and ord(p)<=nump and ord(pp)<=nump)                     ..  ddmi(mi,ms,k)=l=(2-pmi(mi,ms,n,p)-pmi(mi,ms,nn,pp))*mdd+dd(pp,p);

locationed1(li,ls,lss,n)$(ifs>1 and hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))    ..  flir(li,ls,lss,n)=l=mfif*zflir(li,ls,lss,n);
locationed2(mi,ms,mss,n)$(ifs>1 and cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))    ..  fmir(mi,ms,mss,n)=l=mfif*zfmir(mi,ms,mss,n);
locationed3(li,ls,lss,n)$(ifs>1 and hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))    ..  zflir(li,ls,lss,n)=l=olisn(li,ls,n);
locationed4(li,ls,lss,n)$(ifs>1 and hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))    ..  zflir(li,ls,lss,n)=l=ilisn(li,lss,n);
locationed5(mi,ms,mss,n)$(ifs>1 and cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))    ..  zfmir(mi,ms,mss,n)=l=omisn(mi,ms,n);
locationed6(mi,ms,mss,n)$(ifs>1 and cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))    ..  zfmir(mi,ms,mss,n)=l=imisn(mi,mss,n);
locationed7(li,ls,p,lss,pp,n)$(ifs>1 and hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li) and ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp))    ..  ppflir(li,ls,lss,n)=g=pli(li,ls,n,p)+pli(li,lss,n,pp)+zflir(li,ls,lss,n)-2;
locationed8(li,ls,lss,n)$(ifs>1 and hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))                                                                ..  ppflir(li,ls,lss,n)=l=zflir(li,ls,lss,n);
locationed9(li,ls,p,lss,pp,n)$(ifs>1 and hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li) and ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp))     ..  ppflir(li,ls,lss,n)=l=2-pli(li,ls,n,p)-pli(li,lss,n,pp);
locationed10(mi,ms,p,mss,pp,n)$(ifs>1 and cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi) and ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp))   ..  ppfmir(mi,ms,mss,n)=g=pmi(mi,ms,n,p)+pmi(mi,mss,n,pp)+zfmir(mi,ms,mss,n)-2;
locationed11(mi,ms,mss,n)$(ifs>1 and cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))                                                               ..  ppfmir(mi,ms,mss,n)=l=zfmir(mi,ms,mss,n);
locationed12(mi,ms,p,mss,pp,n)$(ifs>1 and cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi) and ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp))    ..  ppfmir(mi,ms,mss,n)=l=2-pmi(mi,ms,n,p)-pmi(mi,mss,n,pp);
locationed13(li,ls,p,lss,pp,n)$(ifs>1 and hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li) and ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp))   ..  ddflir(li,ls,lss,n)=g=(pli(li,ls,n,p)+pli(li,lss,n,pp)+zflir(li,ls,lss,n)-2)*dd(p,pp);
locationed14(li,ls,lss,n)$(ifs>1 and hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li))                                                               ..  ddflir(li,ls,lss,n)=l=zflir(li,ls,lss,n)*mdd;
locationed15(li,ls,p,lss,pp,n)$(ifs>1 and hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li) and ord(p)<=nump and ord(pp)<=nump)                       ..  ddflir(li,ls,lss,n)=l=(2-pli(li,ls,n,p)-pli(li,lss,n,pp))*mdd+dd(p,pp);
locationed16(mi,ms,p,mss,pp,n)$(ifs>1 and cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi) and ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp))   ..  ddfmir(mi,ms,mss,n)=g=(pmi(mi,ms,n,p)+pmi(mi,mss,n,pp)+zfmir(mi,ms,mss,n)-2)*dd(p,pp);
locationed17(mi,ms,mss,n)$(ifs>1 and cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi))                                                               ..  ddfmir(mi,ms,mss,n)=l=zfmir(mi,ms,mss,n)*mdd;
locationed18(mi,ms,p,mss,pp,n)$(ifs>1 and cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi) and ord(p)<=nump and ord(pp)<=nump)                       ..  ddfmir(mi,ms,mss,n)=l=(2-pmi(mi,ms,n,p)-pmi(mi,mss,n,pp))*mdd+dd(p,pp);

*f1 f2 Each substream only change location once.
*f3 f4 Each fluid only change location once.
*f5 f6 All mass flow between substream doesn't change location.
locationef1(li,ls)$(hif(li,ls))            .. sum((k)$(ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),ppli(li,ls,k))=l=min(2,nump-1);
locationef2(mi,ms)$(cif(mi,ms))            .. sum((k)$(ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),ppmi(mi,ms,k))=l=min(2,nump-1);
locationef3(li)$(ifs>1 and ord(li)<=nif)   .. sum((ls,lss,n)$(hif(li,ls) and hif(li,lss) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li)),ppflir(li,ls,lss,n))=l=min(2,nump-1);
locationef4(mi)$(ifs>1 and ord(mi)<=nif)   .. sum((ms,mss,n)$(cif(mi,ms) and cif(mi,mss) and ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi)),ppfmir(mi,ms,mss,n))=l=min(2,nump-1);
locationef5(p,l,ls,mi,ms,k)$(nif>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(mi)<=nif and cif(mi,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi))  ..  zpmi(p,mi)=g=zlmi(p,l,ls,mi,ms,k);
locationef6(p,li,ls,m,ms,k)$(nif>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(li)<=nif and hif(li,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li))   ..  zpli(p,li)=g=zlim(p,li,ls,m,ms,k);
locationef7(p,mi,mii)$(nif>1 and ord(p)<=nump and ord(mi)<=nif and ord(mii)<=nif and ord(mi)<>ord(mii))   ..  zpmi(p,mi)+zpmi(p,mii)=l=1;
locationef8(p,li,lii)$(nif>1 and ord(p)<=nump and ord(li)<=nif and ord(lii)<=nif and ord(li)<>ord(lii))   ..  zpli(p,li)+zpli(p,lii)=l=1;
locationef9(p,li,mi)$(nif>1 and ord(p)<=nump and ord(li)<=nif and ord(mi)<=nif and ord(li)=ord(mi) and nump>3)       ..  zplimi(p,li,mi)=g=zpmi(p,mi);
locationef10(p,li,mi)$(nif>1 and ord(p)<=nump and ord(li)<=nif and ord(mi)<=nif and ord(li)=ord(mi) and nump>3)      ..  zplimi(p,li,mi)=g=zpli(p,li);
locationef11(li,mi)$(nif>1 and ord(li)<=nif and ord(mi)<=nif and ord(li)=ord(mi) and nump>3)                         ..  sum(p$(ord(p)<=nump),zplimi(p,li,mi))=l=min(3,nump);

*object*************************************************************************
hue1     ..   sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k))=l=sum(p$(ord(p)<=nump),MHUp(p));
hue2     ..   sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k))=g=max(MHU,sum((p,m),HUpm(p,m)),(MHU+sum((p,l),CUpl(p,l))-MCU));
hue      ..   hu=e=sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k));

cue1     ..   sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k))=l=sum(p$(ord(p)<=nump),MCUp(p));
cue2     ..   sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k))=g=max(MCU,sum((p,l),CUpl(p,l)),(MCU+sum((p,m),HUpm(p,m))-MHU));
cue      ..   cu=e=sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k));

huce     ..   huc=e=sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k)*chu(p,l));
cuce     ..   cuc=e=sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k)*ccu(p,m));

numbere1  ..  sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),zz(p,l,ls,m,ms,k))
              +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,m,ms,k))+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))
              +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,m,ms,k))+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))
              +sum((p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zzlmi(p,l,ls,mi,ms,k))
              +sum((p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),zzlim(p,li,ls,m,ms,k))=g=nums;

numbere2  ..  sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),zz(p,l,ls,m,ms,k))
              +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,m,ms,k))+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))
              +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,m,ms,k))+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))
              +sum((p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zzlmi(p,l,ls,mi,ms,k))
              +sum((p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),zzlim(p,li,ls,m,ms,k))=l=nums*2;

numbere  ..   number=e=sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),zz(p,l,ls,m,ms,k))
                      +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,m,ms,k))+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))
                      +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,m,ms,k))+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))
                      +sum((p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zzlmi(p,l,ls,mi,ms,k))
                      +sum((p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),zzlim(p,li,ls,m,ms,k));

lineartace ..
lineartac=e=
*fixed cost for heat exchangers, heaters, and coolers
(sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),zz(p,l,ls,m,ms,k))*alphaex
+sum((p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zzlmi(p,l,ls,mi,ms,k))*alphaex
+sum((p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),zzlim(p,li,ls,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))*alphac)*AF
*utility cost
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k)*chu(p,l))
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k)*ccu(p,m))
*piping
+sum((li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),ppli(li,ls,k)*31422+333.27*flisk(li,ls,k))
+sum((mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),ppmi(mi,ms,k)*31422+333.27*fmisk(mi,ms,k))
+sum((li,ls,lss,n)$(hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li)),ppflir(li,ls,lss,n)*31422+333.27*flir(li,ls,lss,n))
+sum((mi,ms,mss,n)$(cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi)),ppfmir(mi,ms,mss,n)*31422+333.27*fmir(mi,ms,mss,n))
*pumping
+sum((li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),ppli(li,ls,k)*9598.8+28.087*flisk(li,ls,k))
+sum((mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),ppmi(mi,ms,k)*9598.8+28.087*fmisk(mi,ms,k))
+sum((li,ls,lss,n)$(hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li)),ppflir(li,ls,lss,n)*9598.8+28.087*flir(li,ls,lss,n))
+sum((mi,ms,mss,n)$(cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)>=sqstcie(mi) and ord(n)<=sqstcii(mi)),ppfmir(mi,ms,mss,n)*9598.8+28.087*fmir(mi,ms,mss,n))
;
$ontext
$offtext

*Chen
**gammaex<>1 and exs>1
tace..
tac=e=
 AF*sum((p,l,ls,m,ms,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms)),betaex*(((sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),qq(p,l,ls,m,ms,k,ex)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3))))+1e-6)**gammaex))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(((sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)))+1e-6)**gammac))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(((q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)))+1e-6)**gammac))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)), betah*(((sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)))+1e-6)**gammah))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(((q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)))+1e-6)**gammah))
+AF*sum((p,l,ls,mi,ms,ex)$(ex2(ex) and ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls)),betaex*(((sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),qqlmi(p,l,ls,mi,ms,k,ex)/(1/(1/hh(p,l)+1/hci))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n)/(fmisk(mi,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n+1)/(fmisk(mi,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n)/(fmisk(mi,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n+1)/(fmisk(mi,ms,k)+1e-6))/2+1e-6)**(1/3))))+1e-6)**gammaex))
+AF*sum((p,li,ls,m,ms,ex)$(ex2(ex) and ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms)),betaex*(((sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),qqlim(p,li,ls,m,ms,k,ex)/(1/(1/hhi+1/hc(p,m)))/(((EMAT+rqhis(li,ls,n)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhis(li,ls,n+1)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhis(li,ls,n)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6) + EMAT+rqhis(li,ls,n+1)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3))))+1e-6)**gammaex))
*fixed cost for heat exchangers, heaters, and coolers
+(sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),zz(p,l,ls,m,ms,k))*alphaex
+sum((p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zzlmi(p,l,ls,mi,ms,k))*alphaex
+sum((p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),zzlim(p,li,ls,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))*alphac)*AF
*utility cost
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k)*chu(p,l))
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k)*ccu(p,m))

;
**gammaex=1 and exs>1
tace2..
tac=e=
 AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),betaex*(q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,mi,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),betaex*(qlmi(p,l,ls,mi,ms,k)/(1/(1/hh(p,l)+1/hci))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n)/(fmisk(mi,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n+1)/(fmisk(mi,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n)/(fmisk(mi,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n+1)/(fmisk(mi,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,li,ls,m,ms,k,n)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),betaex*(qlim(p,li,ls,m,ms,k)/(1/(1/hhi+1/hc(p,m)))/(((EMAT+rqhis(li,ls,n)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhis(li,ls,n+1)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhis(li,ls,n)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6) + EMAT+rqhis(li,ls,n+1)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
*fixed cost for heat exchangers, heaters, and coolers
+(sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),zz(p,l,ls,m,ms,k))*alphaex
+sum((p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zzlmi(p,l,ls,mi,ms,k))*alphaex
+sum((p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),zzlim(p,li,ls,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))*alphac)*AF
*utility cost
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k)*chu(p,l))
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k)*ccu(p,m))

;
**gammaex<>1 and exs=1
tace3..
tac=e=
 AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),betaex*(((q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))+1e-6)**gammaex))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(((sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)))+1e-6)**gammac))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(((q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)))+1e-6)**gammac))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)), betah*(((sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)))+1e-6)**gammah))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(((q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)))+1e-6)**gammah))
+AF*sum((p,l,ls,mi,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),betaex*(((qlmi(p,l,ls,mi,ms,k)/(1/(1/hh(p,l)+1/hci))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n)/(fmisk(mi,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n+1)/(fmisk(mi,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n)/(fmisk(mi,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcis(mi,ms,n+1)/(fmisk(mi,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))+1e-6)**gammaex))
+AF*sum((p,li,ls,m,ms,k,n)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),betaex*(((qlim(p,li,ls,m,ms,k)/(1/(1/hhi+1/hc(p,m)))/(((EMAT+rqhis(li,ls,n)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhis(li,ls,n+1)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhis(li,ls,n)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6) + EMAT+rqhis(li,ls,n+1)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))+1e-6)**gammaex))
*fixed cost for heat exchangers, heaters, and coolers
+(sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),zz(p,l,ls,m,ms,k))*alphaex
+sum((p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zzlmi(p,l,ls,mi,ms,k))*alphaex
+sum((p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),zzlim(p,li,ls,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))*alphac)*AF
*utility cost
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k)*chu(p,l))
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k)*ccu(p,m))

;

**gammaex=1 and exs=1
tace4..
tac=e=
 AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),betaex*(q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(q(p,l,ls,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,mi,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),betaex*(qlmi(p,l,ls,mi,ms,k)/(1/(1/hh(p,l)+1/hci))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+prqcis(mi,ms,n)/(fmisk(mi,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+prqcis(mi,ms,n+1)/(fmisk(mi,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+prqcis(mi,ms,n)/(fmisk(mi,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+prqcis(mi,ms,n+1)/(fmisk(mi,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,li,ls,m,ms,k,n)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),betaex*(qlim(p,li,ls,m,ms,k)/(1/(1/hhi+1/hc(p,m)))/(((EMAT+prqhis(li,ls,n)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+prqhis(li,ls,n+1)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+prqhis(li,ls,n)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6) + EMAT+prqhis(li,ls,n+1)/(flisk(li,ls,k)+1e-6)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
*fixed cost for heat exchangers, heaters, and coolers
+(sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),zz(p,l,ls,m,ms,k))*alphaex
+sum((p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),zzlmi(p,l,ls,mi,ms,k))*alphaex
+sum((p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),zzlim(p,li,ls,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))*alphac)*AF
*utility cost
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,m,ms,k)*chu(p,l))
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,m,ms,k)*ccu(p,m))
*pumping
+sum((li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),Pe*Hy*A1*ddli(li,ls,k)*((flisk(li,ls,k)/cp+1e-12)**0.64)+AF*pumpa*ppli(li,ls,k)+AF*pumpb*ppli(li,ls,k)*((A2*ddli(li,ls,k)*((flisk(li,ls,k)/cp+1e-12)**0.64)+1e-12)**pumpc))
+sum((mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),Pe*Hy*A1*ddmi(mi,ms,k)*((fmisk(mi,ms,k)/cp+1e-12)**0.64)+AF*pumpa*ppmi(mi,ms,k)+AF*pumpb*ppmi(mi,ms,k)*((A2*ddmi(mi,ms,k)*((fmisk(mi,ms,k)/cp+1e-12)**0.64)+1e-12)**pumpc))
+sum((li,ls,lss,n)$(hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li)),
Pe*Hy*A1*ddflir(li,ls,lss,n)*((flir(li,ls,lss,n)/cp+1e-12)**0.64)+AF*pumpa*ppflir(li,ls,lss,n)+AF*pumpb*ppflir(li,ls,lss,n)*((A2*ddflir(li,ls,lss,n)*((flir(li,ls,lss,n)/cp+1e-12)**0.64)+1e-12)**pumpc))
+sum((mi,ms,mss,n)$(cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)<=sqstcii(mi) and ord(n)>=sqstcie(mi)),
Pe*Hy*A1*ddfmir(mi,ms,mss,n)*((fmir(mi,ms,mss,n)/cp+1e-12)**0.64)+AF*pumpa*ppfmir(mi,ms,mss,n)+AF*pumpb*ppfmir(mi,ms,mss,n)*((A2*ddfmir(mi,ms,mss,n)*((fmir(mi,ms,mss,n)/cp+1e-12)**0.64)+1e-12)**pumpc))
*piping
+AF*sum((li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),
ddli(li,ls,k)*(pipeA1*(1330*(((0.363*((flisk(li,ls,k)/cp+1e-12)**0.45)*(rho**(-0.32)))+1e-12)**2)+75.18*(0.363*((flisk(li,ls,k)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((flisk(li,ls,k)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.006349)+1e-12)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((flisk(li,ls,k)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.006349)))
*Din=(0.363*((tflisk(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))
*Dout=(1.101*(0.363*((tflisk(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)
*W=(1330*(((0.363*((tflisk(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((tflisk(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)
*P=(pipeA1*(1330*(((0.363*((tflisk(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((tflisk(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)+pipeA2*(((1.101*(0.363*((tflisk(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)+1e-6)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((tflisk(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349))
+AF*sum((mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),
ddmi(mi,ms,k)*(pipeA1*(1330*(((0.363*((fmisk(mi,ms,k)/cp+1e-12)**0.45)*(rho**(-0.32)))+1e-12)**2)+75.18*(0.363*((fmisk(mi,ms,k)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((fmisk(mi,ms,k)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.006349)+1e-12)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((fmisk(mi,ms,k)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.006349)))
+AF*sum((li,ls,lss,n)$(hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li)),
ddflir(li,ls,lss,n)*(pipeA1*(1330*(((0.363*((flir(li,ls,lss,n)/cp+1e-12)**0.45)*(rho**(-0.32)))+1e-12)**2)+75.18*(0.363*((flir(li,ls,lss,n)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((flir(li,lss,lss,n)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.006349)+1e-12)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((flir(li,ls,lss,n)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.006349)))
+AF*sum((mi,ms,mss,n)$(cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)<=sqstcii(mi) and ord(n)>=sqstcie(mi)),
ddfmir(mi,ms,mss,n)*(pipeA1*(1330*(((0.363*((fmir(mi,ms,mss,n)/cp+1e-12)**0.45)*(rho**(-0.32)))+1e-12)**2)+75.18*(0.363*((fmir(mi,ms,mss,n)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((fmir(mi,ms,mss,n)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.006349)+1e-12)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((fmir(mi,ms,mss,n)/cp+1e-12)**0.45)*(rho**(-0.32)))+0.006349)))
;

*bounds*************************************************************************
*substream bounds for streams of plants*****************************************
flsk.lo(p,l,ls,k)$(ord(p)<=nump)=0;
flsk.up(p,l,ls,k)$(ord(p)<=nump)=fl(p,l);
fmsk.lo(p,m,ms,k)$(ord(p)<=nump)=0;
fmsk.up(p,m,ms,k)$(ord(p)<=nump)=fm(p,m);
flr.lo(p,l,lss,ls,n)$(ord(p)<=nump)=0;
flr.up(p,l,lss,ls,n)$(ord(p)<=nump)=fl(p,l);
fmr.lo(p,m,mss,ms,n)$(ord(p)<=nump)=0;
fmr.up(p,m,mss,ms,n)$(ord(p)<=nump)=fm(p,m);
*substream bounds for intermediate fluids***************************************
flisk.lo(li,ls,k)=0;
flisk.up(li,ls,k)=mfif;
fmisk.lo(mi,ms,k)=0;
fmisk.up(mi,ms,k)=mfif;
flir.lo(li,lss,ls,n)=0;
flir.up(li,lss,ls,n)=mfif;
fmir.lo(mi,mss,ms,n)=0;
fmir.up(mi,mss,ms,n)=mfif;
flif.lo(li)=0;
flif.up(li)=mfif;
fmif.lo(mi)=0;
fmif.up(mi)=mfif;
*residual energy for streams of plants******************************************
rqhs.lo(p,l,ls,n)$(ord(p)<=nump)=0;
rqhs.up(p,l,ls,n)$(ord(p)<=nump)=MRLn(p,l,n);
rqcs.lo(p,m,ms,n)$(ord(p)<=nump)=0;
rqcs.up(p,m,ms,n)$(ord(p)<=nump)=MRMn(p,m,n);
*residual energy for intermediate fluids****************************************
rqhis.lo(li,ls,n)=NMRLIn(li,n);
rqhis.up(li,ls,n)=PMRLIn(li,n);
rqcis.lo(mi,ms,n)=NMRMIn(mi,n);
rqcis.up(mi,ms,n)=PMRMIn(mi,n);
prqhis.up(li,ls,n)=PMRLIn(li,n);
prqcis.up(mi,ms,n)=PMRMIn(mi,n);
slrqhis.up(li,ls,n)=-NMRLIn(li,n);
slrqcis.up(mi,ms,n)=-NMRMIn(mi,n);
*residual energy for intermediate fluids****************************************
q.lo(p,l,ls,m,ms,k)=0;
q.up(p,l,ls,m,ms,k)=Uk(p,l,m,k);
qq.lo(p,l,ls,m,ms,k,ex)=0;
qq.up(p,l,ls,m,ms,k,ex)=Uk(p,l,m,k);
zzz.lo(p,l,ls,m,ms,k)=0;
zzz.up(p,l,ls,m,ms,k)=exs;
qlim.lo(p,li,ls,m,ms,k)=0;
qlim.up(p,li,ls,m,ms,k)=Ulimk(p,li,m,k);
qqlim.lo(p,li,ls,m,ms,k,ex)=0;
qqlim.up(p,li,ls,m,ms,k,ex)=Ulimk(p,li,m,k);
zzzlim.lo(p,li,ls,m,ms,k)=0;
zzzlim.up(p,li,ls,m,ms,k)=exs;
qlmi.lo(p,l,ls,mi,ms,k)=0;
qlmi.up(p,l,ls,mi,ms,k)=Ulmik(p,l,mi,k);
qqlmi.lo(p,l,ls,mi,ms,k,ex)=0;
qqlmi.up(p,l,ls,mi,ms,k,ex)=Ulmik(p,l,mi,k);
zzzlmi.lo(p,l,ls,mi,ms,k)=0;
zzzlmi.up(p,l,ls,mi,ms,k)=exs;
ddli.up(li,ls,k)=mdd;
ddmi.up(mi,ms,k)=mdd;
ddflir.up(li,ls,lss,n)=mdd;
ddfmir.up(mi,ms,mss,n)=mdd;
hu.lo=max(MHU,sum((p,m),HUpm(p,m)),(MHU+sum((p,l),CUpl(p,l))-MCU));
cu.lo=max(MCU,sum((p,l),CUpl(p,l)),(MCU+sum((p,m),HUpm(p,m))-MHU));
hu.up=sum(p$(ord(p)<=nump),MHUp(p));
cu.up=sum(p$(ord(p)<=nump),MCUp(p));
huc.lo=0;
cuc.lo=0;
number.lo=nums;
number.up=nums*2;
tac.lo=0;
lineartac.lo=0;

*bounds*************************************************************************

*initial value******************************************************************
*
*initial value******************************************************************

*fixed variables****************************************************************
*fixed variables for substreams of plants***************************************
flsk.fx(p,l,ls,k)$(sqsthi(p,l)>ord(k) or ord(k)>NK)=0;
flsk.fx(p,l,ls,k)$(not lls(p,l,ls) or hul(p,l))=0;
fmsk.fx(p,m,ms,k)$(sqstci(p,m)<=ord(k))=0;
fmsk.fx(p,m,ms,k)$(not mms(p,m,ms) or cum(p,m))=0;
*fixed variables for mass flow between substreams plants************************
flr.fx(p,l,lss,ls,n)$(sqsthi(p,l)>=ord(n) or ord(n)>=NL)=0;
flr.fx(p,l,lss,ls,n)$(not lls(p,l,ls) or not lls(p,l,lss) or ord(lss)=ord(ls) or hul(p,l))=0;
*fixed variables for mass flow between substreams plants************************
fmr.fx(p,m,mss,ms,n)$(sqstci(p,m)<=ord(n) or ord(n)=1)=0;
fmr.fx(p,m,mss,ms,n)$(not mms(p,m,ms) or not mms(p,m,mss) or ord(mss)=ord(ms) or cum(p,m))=0;
*fixed variables for mass flow of intermediate fluids***************************
flisk.fx(li,ls,k)$(not hif(li,ls) or ord(k)>=sqsthie(li) or ord(k)<sqsthii(li))=0;
fmisk.fx(mi,ms,k)$(not cif(mi,ms) or ord(k)>=sqstcii(mi) or ord(k)<sqstcie(mi))=0;
*fixed variables for mass flow between substreams of intermediate fluids********
flir.fx(li,lss,ls,n)$(not hif(li,ls) or not hif(li,lss) or ord(lss)=ord(ls))=0;
flir.fx(li,lss,ls,n)$(sqsthii(li)>=ord(n) or ord(n)>sqsthie(li))=0;
*fixed variables for mass flow between substreams of intermediate fluids********
fmir.fx(mi,mss,ms,n)$(not cif(mi,ms) or not cif(mi,mss) or ord(mss)=ord(ms))=0;
fmir.fx(mi,mss,ms,n)$(sqstcii(mi)<=ord(n) or ord(n)<sqstcie(mi))=0;

*fixed variables for residual energy of substreams of plants********************
rqhs.fx(p,l,ls,n)$(ord(n)>NL or ord(n)<sqsthi(p,l))=0;
rqhs.fx(p,l,ls,n)$(not lls(p,l,ls) or hul(p,l))=0;
*fixed variables for residual energy of substreams of plants********************
rqcs.fx(p,m,ms,n)$(ord(n)>sqstci(p,m))=0;
rqcs.fx(p,m,ms,n)$(not mms(p,m,ms) or cum(p,m))=0;
*fixed variables for residual energy of substreams of intermediate fluid********
rqhis.fx(li,ls,n)$(not hif(li,ls) or sqsthii(li)>ord(n) or ord(n)>sqsthie(li))=0;
prqhis.fx(li,ls,n)$(not hif(li,ls) or sqsthii(li)>ord(n) or ord(n)>sqsthie(li))=0;
slrqhis.fx(li,ls,n)$(not hif(li,ls) or sqsthii(li)>ord(n) or ord(n)>sqsthie(li))=0;

rqcis.fx(mi,ms,n)$(not cif(mi,ms) or sqstcii(mi)<ord(n) or ord(n)<sqstcie(mi))=0;
prqcis.fx(mi,ms,n)$(not cif(mi,ms) or sqstcii(mi)<ord(n) or ord(n)<sqstcie(mi))=0;
slrqcis.fx(mi,ms,n)$(not cif(mi,ms) or sqstcii(mi)<ord(n) or ord(n)<sqstcie(mi))=0;
*fixed variables for heat load**************************************************
q.fx(p,l,ls,m,ms,k)$(not lls(p,l,ls) or not mms(p,m,ms))=0;
q.fx(p,l,ls,m,ms,k)$(sqsthi(p,l)>ord(k) or sqstci(p,m)<=ord(k))=0;
q.fx(p,l,ls,m,ms,k)$(hul(p,l) and cum(p,m))=0;
q.fx(p,l,ls,m,ms,k)$(hul(p,l) and (sqsthi(p,l)>ord(k) or ord(k)>=sqsthe(p,l)))=0;
q.fx(p,l,ls,m,ms,k)$(cum(p,m) and (sqstci(p,m)<=ord(k) or ord(k)<sqstce(p,m)))=0;

qq.fx(p,l,ls,m,ms,k,ex)$(not lls(p,l,ls) or not mms(p,m,ms))=0;
qq.fx(p,l,ls,m,ms,k,ex)$(sqsthi(p,l)>ord(k) or sqstci(p,m)<=ord(k))=0;
qq.fx(p,l,ls,m,ms,k,ex)$(hul(p,l) or cum(p,m))=0;
qq.fx(p,l,ls,m,ms,k,ex)$(not ex2(ex))=0;

qlmi.fx(p,l,ls,mi,ms,k)$(not lls(p,l,ls) or not cif(mi,ms))=0;
qlmi.fx(p,l,ls,mi,ms,k)$(sqsthi(p,l)>ord(k))=0;
qlmi.fx(p,l,ls,mi,ms,k)$(hul(p,l))=0;
qlmi.fx(p,l,ls,mi,ms,k)$(sqstcii(mi)<=ord(k) or ord(k)<sqstcie(mi))=0;

qlim.fx(p,li,ls,m,ms,k)$(not mms(p,m,ms) or not hif(li,ls))=0;
qlim.fx(p,li,ls,m,ms,k)$(sqstci(p,m)<=ord(k))=0;
qlim.fx(p,li,ls,m,ms,k)$(cum(p,m))=0;
qlim.fx(p,li,ls,m,ms,k)$(sqsthii(li)>ord(k) or ord(k)>=sqsthie(li))=0;

qqlmi.fx(p,l,ls,mi,ms,k,ex)$(not lls(p,l,ls) or not cif(mi,ms))=0;
qqlmi.fx(p,l,ls,mi,ms,k,ex)$(sqsthi(p,l)>ord(k))=0;
qqlmi.fx(p,l,ls,mi,ms,k,ex)$(hul(p,l))=0;
qqlmi.fx(p,l,ls,mi,ms,k,ex)$(sqstcii(mi)<=ord(k) or ord(k)<sqstcie(mi))=0;
qqlmi.fx(p,l,ls,mi,ms,k,ex)$(not ex2(ex))=0;

qqlim.fx(p,li,ls,m,ms,k,ex)$(not mms(p,m,ms) or not hif(li,ls))=0;
qqlim.fx(p,li,ls,m,ms,k,ex)$(sqstci(p,m)<=ord(k))=0;
qqlim.fx(p,li,ls,m,ms,k,ex)$(cum(p,m))=0;
qqlim.fx(p,li,ls,m,ms,k,ex)$(sqsthii(li)>ord(k) or ord(k)>=sqsthie(li))=0;
qqlim.fx(p,li,ls,m,ms,k,ex)$(not ex2(ex))=0;
*fixed variables for binary variables*******************************************
z.fx(p,l,ls,m,ms,k)$(not lls(p,l,ls) or not mms(p,m,ms))=0;
z.fx(p,l,ls,m,ms,k)$(sqsthi(p,l)>ord(k) or sqstci(p,m)<=ord(k))=0;
z.fx(p,l,ls,m,ms,k)$(hul(p,l) and cum(p,m))=0;
z.fx(p,l,ls,m,ms,k)$(hul(p,l) and (sqsthi(p,l)>ord(k) or ord(k)>=sqsthe(p,l)))=0;
z.fx(p,l,ls,m,ms,k)$(cum(p,m) and (sqstci(p,m)<=ord(k) or ord(k)<sqstce(p,m)))=0;

zz.fx(p,l,ls,m,ms,k)$(not lls(p,l,ls) or not mms(p,m,ms))=0;
zz.fx(p,l,ls,m,ms,k)$(sqsthi(p,l)>ord(k) or sqstci(p,m)<=ord(k))=0;
zz.fx(p,l,ls,m,ms,k)$(hul(p,l) or cum(p,m))=0;

x.fx(p,l,ls,m,ms,k,ex)$(not lls(p,l,ls) or not mms(p,m,ms))=1;
x.fx(p,l,ls,m,ms,k,ex)$(sqsthi(p,l)>ord(k) or sqstci(p,m)<=ord(k))=1;
x.fx(p,l,ls,m,ms,k,ex)$(hul(p,l) or cum(p,m))=1;
x.fx(p,l,ls,m,ms,k,ex)$(not ex2(ex))=1;

zzz.fx(p,l,ls,m,ms,k)$(not lls(p,l,ls) or not mms(p,m,ms))=0;
zzz.fx(p,l,ls,m,ms,k)$(sqsthi(p,l)>ord(k) or sqstci(p,m)<=ord(k))=0;
zzz.fx(p,l,ls,m,ms,k)$(hul(p,l) or cum(p,m))=0;

zzc.fx(p,l)$(not hpl(p,l))=0;
zzh.fx(p,m)$(not cpm(p,m))=0;
*fixed variables for binary variables*******************************************
zlmi.fx(p,l,ls,mi,ms,k)$(not lls(p,l,ls) or not cif(mi,ms))=0;
zlmi.fx(p,l,ls,mi,ms,k)$(sqsthi(p,l)>ord(k))=0;
zlmi.fx(p,l,ls,mi,ms,k)$(hul(p,l))=0;
zlmi.fx(p,l,ls,mi,ms,k)$(sqstcii(mi)<=ord(k) or ord(k)<sqstcie(mi))=0;

zlim.fx(p,li,ls,m,ms,k)$(not mms(p,m,ms) or not hif(li,ls))=0;
zlim.fx(p,li,ls,m,ms,k)$(sqstci(p,m)<=ord(k))=0;
zlim.fx(p,li,ls,m,ms,k)$(cum(p,m))=0;
zlim.fx(p,li,ls,m,ms,k)$(sqsthii(li)>ord(k) or ord(k)>=sqsthie(li))=0;

zzlmi.fx(p,l,ls,mi,ms,k)$(not lls(p,l,ls) or not cif(mi,ms))=0;
zzlmi.fx(p,l,ls,mi,ms,k)$(sqsthi(p,l)>ord(k))=0;
zzlmi.fx(p,l,ls,mi,ms,k)$(hul(p,l))=0;
zzlmi.fx(p,l,ls,mi,ms,k)$(sqstcii(mi)<=ord(k) or ord(k)<sqstcie(mi))=0;

zzlim.fx(p,li,ls,m,ms,k)$(not mms(p,m,ms) or not hif(li,ls))=0;
zzlim.fx(p,li,ls,m,ms,k)$(sqstci(p,m)<=ord(k))=0;
zzlim.fx(p,li,ls,m,ms,k)$(cum(p,m))=0;
zzlim.fx(p,li,ls,m,ms,k)$(sqsthii(li)>ord(k) or ord(k)>=sqsthie(li))=0;

xlmi.fx(p,l,ls,mi,ms,k,ex)$(not lls(p,l,ls) or not cif(mi,ms))=1;
xlmi.fx(p,l,ls,mi,ms,k,ex)$(sqsthi(p,l)>ord(k))=1;
xlmi.fx(p,l,ls,mi,ms,k,ex)$(hul(p,l))=1;
xlmi.fx(p,l,ls,mi,ms,k,ex)$(sqstcii(mi)<=ord(k) or ord(k)<sqstcie(mi))=1;
xlmi.fx(p,l,ls,mi,ms,k,ex)$(not ex2(ex))=1;

xlim.fx(p,li,ls,m,ms,k,ex)$(not mms(p,m,ms) or not hif(li,ls))=1;
xlim.fx(p,li,ls,m,ms,k,ex)$(sqstci(p,m)<=ord(k))=1;
xlim.fx(p,li,ls,m,ms,k,ex)$(cum(p,m))=1;
xlim.fx(p,li,ls,m,ms,k,ex)$(sqsthii(li)>ord(k) or ord(k)>=sqsthie(li))=1;
xlim.fx(p,li,ls,m,ms,k,ex)$(not ex2(ex))=1;

zzzlmi.fx(p,l,ls,mi,ms,k)$(not lls(p,l,ls) or not cif(mi,ms))=0;
zzzlmi.fx(p,l,ls,mi,ms,k)$(sqsthi(p,l)>ord(k))=0;
zzzlmi.fx(p,l,ls,mi,ms,k)$(hul(p,l))=0;
zzzlmi.fx(p,l,ls,mi,ms,k)$(sqstcii(mi)<=ord(k) or ord(k)<sqstcie(mi))=0;

zzzlim.fx(p,li,ls,m,ms,k)$(not mms(p,m,ms) or not hif(li,ls))=0;
zzzlim.fx(p,li,ls,m,ms,k)$(sqstci(p,m)<=ord(k))=0;
zzzlim.fx(p,li,ls,m,ms,k)$(cum(p,m))=0;
zzzlim.fx(p,li,ls,m,ms,k)$(sqsthii(li)>ord(k) or ord(k)>=sqsthie(li))=0;

*fixed variables for binary variables*******************************************
ilsn.fx(p,l,ls,n)$(not lls(p,l,ls) or hul(p,l))=0;
ilsn.fx(p,l,ls,n)$(ord(n)<=sqsthi(p,l) or ord(n)>=NL)=0;
olsn.fx(p,l,ls,n)$(not lls(p,l,ls) or hul(p,l))=0;
olsn.fx(p,l,ls,n)$(ord(n)<=sqsthi(p,l) or ord(n)>=NL)=0;

imsn.fx(p,m,ms,n)$(not mms(p,m,ms) or cum(p,m))=0;
imsn.fx(p,m,ms,n)$(ord(n)>=sqstci(p,m) or ord(n)=1)=0;
omsn.fx(p,m,ms,n)$(not mms(p,m,ms) or cum(p,m))=0;
omsn.fx(p,m,ms,n)$(ord(n)>=sqstci(p,m) or ord(n)=1)=0;

*fixed variables for binary variables*******************************************
ilisn.fx(li,ls,n)$(not hif(li,ls) or ord(n)<=sqsthii(li) or ord(n)>sqsthie(li))=0;
olisn.fx(li,ls,n)$(not hif(li,ls) or ord(n)<=sqsthii(li) or ord(n)>sqsthie(li))=0;

imisn.fx(mi,ms,n)$(not cif(mi,ms) or ord(n)<sqstcie(mi) or ord(n)>=sqstcii(mi))=0;
omisn.fx(mi,ms,n)$(not cif(mi,ms) or ord(n)<sqstcie(mi) or ord(n)>=sqstcii(mi))=0;

xlisn.fx(li,ls,n)$(not hif(li,ls) or ord(n)<sqsthii(li) or ord(n)>sqsthie(li))=0;
xmisn.fx(mi,ms,n)$(not cif(mi,ms) or ord(n)<sqstcie(mi) or ord(n)>sqstcii(mi))=0;
*location***********************************************************************
pli.fx(li,ls,n,p)$(not hif(li,ls) or ord(p)>nump or ord(n)<sqsthii(li) or ord(n)>sqsthie(li))=0;
pmi.fx(mi,ms,n,p)$(not cif(mi,ms) or ord(p)>nump or ord(n)<sqstcie(mi) or ord(n)>sqstcii(mi))=0;

ppli.fx(li,ls,k)$(not hif(li,ls) or ord(k)<sqsthii(li) or ord(k)>=sqsthie(li))=0;
ppmi.fx(mi,ms,k)$(not cif(mi,ms) or ord(k)<sqstcie(mi) or ord(k)>=sqstcii(mi))=0;

ppflir.fx(li,ls,lss,n)$(not hif(li,ls) or not hif(li,lss) or ord(ls)=ord(lss) or sqsthii(li)>=ord(n) or ord(n)>sqsthie(li))=0;
ppfmir.fx(mi,ms,mss,n)$(not cif(mi,ms) or not cif(mi,mss) or ord(ms)=ord(mss) or sqstcii(mi)<=ord(n) or ord(n)<sqstcie(mi))=0;

zflir.fx(li,ls,lss,n)$(not hif(li,ls) or not hif(li,lss) or ord(ls)=ord(lss) or sqsthii(li)>=ord(n) or ord(n)>sqsthie(li))=0;
zfmir.fx(mi,ms,mss,n)$(not cif(mi,ms) or not cif(mi,mss) or ord(ms)=ord(mss) or sqstcii(mi)<=ord(n) or ord(n)<sqstcie(mi))=0;

zflisk.fx(li,ls,k)$(not hif(li,ls) or ord(k)>=sqsthie(li) or ord(k)<sqsthii(li))=0;
zfmisk.fx(mi,ms,k)$(not cif(mi,ms) or ord(k)>=sqstcii(mi) or ord(k)<sqstcie(mi))=0;

ddli.fx(li,ls,k)$(not hif(li,ls) or ord(k)<sqsthii(li) or ord(k)>=sqsthie(li))=0;
ddmi.fx(mi,ms,k)$(not cif(mi,ms) or ord(k)<sqstcie(mi) or ord(k)>=sqstcii(mi))=0;

ddflir.fx(li,ls,lss,n)$(not hif(li,ls) or not hif(li,lss) or ord(lss)=ord(ls) or sqsthii(li)>=ord(n) or ord(n)>sqsthie(li))=0;
ddfmir.fx(mi,ms,mss,n)$(not cif(mi,ms) or not cif(mi,mss) or ord(mss)=ord(ms) or sqstcii(mi)<=ord(n) or ord(n)<sqstcie(mi))=0;

zplimi.fx(p,li,mi)$(ord(li)<>ord(mi) or ord(p)>nump or ord(li)>nif or ord(mi)>nif)=0;
********************************************************************************

loop((p,l,ls,k)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and pnls(p)=1 and ord(k)>=sqsthi(p,l) and ord(k)<=NK),
     flsk.fx(p,l,ls,k)=fl(p,l);
     flr.fx(p,l,ls,lss,n)=0;
     ilsn.fx(p,l,ls,n)=0;
     olsn.fx(p,l,ls,n)=0;
    );
loop((p,m,ms,k)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and pnms(p)=1 and ord(k)<sqstci(p,m)),
     fmsk.fx(p,m,ms,k)=fm(p,m);
     fmr.fx(p,m,ms,mss,n)=0;
     imsn.fx(p,m,ms,n)=0;
     omsn.fx(p,m,ms,n)=0;
    );
loop((li,ls,n)$(hif(li,ls) and ifs=1 and ord(n)>sqsthii(li) and ord(n)<=sqsthie(li)),
     flir.fx(li,ls,lss,n)=0;
     ilisn.fx(li,ls,n)=0;
     olisn.fx(li,ls,n)=0;
     ppflir.fx(li,ls,lss,n)=0;
     ddflir.fx(li,ls,lss,n)=0;
    );
loop((mi,ms,n)$(cif(mi,ms) and ifs=1 and ord(n)>=sqstcie(mi) and ord(n)<sqstcii(mi)),
     fmir.fx(mi,ms,mss,n)=0;
     imisn.fx(mi,ms,n)=0;
     omisn.fx(mi,ms,n)=0;
     ppfmir.fx(mi,ms,mss,n)=0;
     ddfmir.fx(mi,ms,mss,n)=0;
    );

********************************************************************************
loop((p,l,m,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),
     if(Uk(p,l,m,k)=0,
        q.fx(p,l,ls,m,ms,k)=0;
        qq.fx(p,l,ls,m,ms,k,ex)=0;
        z.fx(p,l,ls,m,ms,k)=0;
        zz.fx(p,l,ls,m,ms,k)=0;
        zzz.fx(p,l,ls,m,ms,k)=0;
        x.fx(p,l,ls,m,ms,k,ex)=1;
       );
    );
loop((p,l,mi,k)$(ord(p)<=nump and hpl(p,l) and ord(k)<=NK),
     if(Ulmik(p,l,mi,k)=0,
        qlmi.fx(p,l,ls,mi,ms,k)=0;
        qqlmi.fx(p,l,ls,mi,ms,k,ex)=0;
        zlmi.fx(p,l,ls,mi,ms,k)=0;
        zzlmi.fx(p,l,ls,mi,ms,k)=0;
        zzzlmi.fx(p,l,ls,mi,ms,k)=0;
        xlmi.fx(p,l,ls,mi,ms,k,ex)=1;
       );
    );
loop((p,li,m,k)$(ord(p)<=nump and cpm(p,m) and ord(k)<=NK),
     if(Ulimk(p,li,m,k)=0,
        qlim.fx(p,li,ls,m,ms,k)=0;
        qqlim.fx(p,li,ls,m,ms,k,ex)=0;
        zlim.fx(p,li,ls,m,ms,k)=0;
        zzlim.fx(p,li,ls,m,ms,k)=0;
        zzzlim.fx(p,li,ls,m,ms,k)=0;
        xlim.fx(p,li,ls,m,ms,k,ex)=1;
       );
    );
********************************************************************************

********************************************************************************
if(nex>0,
   number.up=nex;
  );
********************************************************************************
*Assume that only one substream of each process stream is allowed to exchange heat with intermediate fluid.
if(ooif=1,
   qlmi.fx(p,l,ls,mi,ms,k)$(ord(ls)<>1)=0;
   qqlmi.fx(p,l,ls,mi,ms,k,ex)$(ord(ls)<>1)=0;
   zlmi.fx(p,l,ls,mi,ms,k)$(ord(ls)<>1)=0;
   zzlmi.fx(p,l,ls,mi,ms,k)$(ord(ls)<>1)=0;
   xlmi.fx(p,l,ls,mi,ms,k,ex)$(ord(ls)<>1)=1;
   zzzlmi.fx(p,l,ls,mi,ms,k)$(ord(ls)<>1)=0;

   qlim.fx(p,li,ls,m,ms,k)$(ord(ms)<>1)=0;
   qqlim.fx(p,li,ls,m,ms,k,ex)$(ord(ms)<>1)=0;
   zlim.fx(p,li,ls,m,ms,k)$(ord(ms)<>1)=0;
   zzlim.fx(p,li,ls,m,ms,k)$(ord(ms)<>1)=0;
   xlim.fx(p,li,ls,m,ms,k,ex)$(ord(ms)<>1)=1;
   zzzlim.fx(p,li,ls,m,ms,k)$(ord(ms)<>1)=0;
  );
********************************************************************************
*Assume that all cold process streams are not allowed to exchange heat with hot process stream at k<sqstce
if(cpnk=1,
   q.fx(p,l,ls,m,ms,k)$(cpm(p,m) and ord(k)<sqstce(p,m) and hpl(p,l))=0;
   qq.fx(p,l,ls,m,ms,k,ex)$(cpm(p,m) and ord(k)<sqstce(p,m) and hpl(p,l))=0;
   z.fx(p,l,ls,m,ms,k)$(cpm(p,m) and ord(k)<sqstce(p,m) and hpl(p,l))=0;
   zz.fx(p,l,ls,m,ms,k)$(cpm(p,m) and ord(k)<sqstce(p,m) and hpl(p,l))=0;
   x.fx(p,l,ls,m,ms,k,ex)$(cpm(p,m) and ord(k)<sqstce(p,m) and hpl(p,l))=1;
   zzz.fx(p,l,ls,m,ms,k)$(cpm(p,m) and ord(k)<sqstce(p,m) and hpl(p,l))=0;
   imsn.fx(p,m,ms,n)$(ord(n)<sqstce(p,m))=0;
   omsn.fx(p,m,ms,n)$(ord(n)<sqstce(p,m))=0;

   qlim.fx(p,li,ls,m,ms,k)$(ord(k)<sqstce(p,m))=0;
   qqlim.fx(p,li,ls,m,ms,k,ex)$(ord(k)<sqstce(p,m))=0;
   zlim.fx(p,li,ls,m,ms,k)$(ord(k)<sqstce(p,m))=0;
   zzlim.fx(p,li,ls,m,ms,k)$(ord(k)<sqstce(p,m))=0;
   xlim.fx(p,li,ls,m,ms,k,ex)$(ord(k)<sqstce(p,m))=1;
   zzzlim.fx(p,li,ls,m,ms,k)$(ord(k)<sqstce(p,m))=0;
  );
********************************************************************************
*Assume each plant only exchange one of intermediate fluids
ind=0;
ind2=0;
ind=smax(p,MHUp(p));
ind2=smax(p,MCUp(p));

if(epoif=1,
   loop((p,l,ls,mi,ms,k)$(MHUp(p)>=5*MCUp(p)),
        qlmi.fx(p,l,ls,mi,ms,k)=0;
        qqlmi.fx(p,l,ls,mi,ms,k,ex)=0;
        zlmi.fx(p,l,ls,mi,ms,k)=0;
        zzlmi.fx(p,l,ls,mi,ms,k)=0;
        xlmi.fx(p,l,ls,mi,ms,k,ex)=1;
        zzzlmi.fx(p,l,ls,mi,ms,k)=0;
        zpmi.fx(p,mi)=0;
       );
   loop((p,li,ls,m,ms,k)$(MCUp(p)>=5*MHUp(p)),
        qlim.fx(p,li,ls,m,ms,k)=0;
        qqlim.fx(p,li,ls,m,ms,k,ex)=0;
        zlim.fx(p,li,ls,m,ms,k)=0;
        zzlim.fx(p,li,ls,m,ms,k)=0;
        xlim.fx(p,li,ls,m,ms,k,ex)=1;
        zzzlim.fx(p,li,ls,m,ms,k)=0;
        zpli.fx(p,li)=0;
       );
  );
********************************************************************************
*Waste heat integration, which means that no heat exchange in each plant.
if(whip=1,
   q.fx(p,l,ls,m,ms,k)$(cpm(p,m) and hpl(p,l))=0;
   qq.fx(p,l,ls,m,ms,k,ex)$(cpm(p,m) and hpl(p,l))=0;
   z.fx(p,l,ls,m,ms,k)$(cpm(p,m) and hpl(p,l))=0;
   zz.fx(p,l,ls,m,ms,k)$(cpm(p,m) and hpl(p,l))=0;
   x.fx(p,l,ls,m,ms,k,ex)$(cpm(p,m) and hpl(p,l))=1;
   zzz.fx(p,l,ls,m,ms,k)$(cpm(p,m) and hpl(p,l))=0;

   imsn.fx(p,m,ms,n)=0;
   omsn.fx(p,m,ms,n)=0;
   ilsn.fx(p,l,ls,n)=0;
   olsn.fx(p,l,ls,n)=0;
   flr.fx(p,l,ls,lss,n)=0;
   fmr.fx(p,m,ms,mss,n)=0;
  );

*options************************************************************************
option reslim=360000000;
option mip=cplex;
*option mip=gurobi;
*option nlp=coinipopt;
option nlp=conopt;
option minlp=DICOPT;
*option rminlp=conopt;

option iterlim=2e9;
option limrow=0;
option limcol=0;
option solprint=off;
option sysout=off;
option decimals=3;
********************************************************************************

*models************************************************************************
model BOUND
/
*mass flow pattern**************************************************************
massea1,massea2,massea3,massea4
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7
massec1,massec2,massec3,massec4,massec5,massec6,massec7,massec8
massed1,massed2,massed3,massed4,massed5,massed6,massed7,massed8
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2,energyec3,energyec4,energyec5,energyec6,energyec7,energyec8
energyed1,energyed2,energyed3,energyed4
energyee1,energyee2,energyee3,energyee4,energyee5,energyee6,energyee7,energyee8,energyee9,energyee10
energyee11,energyee12,energyee13,energyee14,energyee15,energyee16,energyee17,energyee18
energyef1,energyef2,energyef3
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3,logicalec4,logicalec5,logicalec6,logicalec7,logicalec8,logicalec9,logicalec10
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8,logicaled9
logicalee1,logicalee2,logicalee3,logicalee4,logicalee5,logicalee6
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
countingeb1,countingeb2,countingeb3,countingeb4,countingeb5,countingeb6,countingeb7
countingec1,countingec2,countingec3,countingec4,countingec5,countingec6,countingec7
*heat load counting*************************************************************

*locations intermediate fluid circles*******************************************
locationea1,locationea2,locationea3,locationea4
locationeb1,locationeb2,locationeb3,locationeb4
locationec1,locationec2,locationec3,locationec4,locationec5,locationec6,locationec7,locationec8,locationec9,locationec10
locationec11,locationec12,locationec13,locationec14
locationed1,locationed2,locationed3,locationed4,locationed5,locationed6,locationed7,locationed8,locationed9,locationed10
locationed11,locationed12,locationed13,locationed14,locationed15,locationed16,locationed17,locationed18
locationef1,locationef2,locationef3,locationef4,locationef5,locationef6,locationef7,locationef8,locationef9,locationef10,locationef11
*objece*************************************************************************
hue1,hue2,cue1,cue2,numbere1,numbere2
hue,cue,huce,cuce,numbere
/;
BOUND.optfile=1;
BOUND.optcr=0.00;
BOUND.holdfixed=1;
*BOUND.prioropt=1;

*z.prior(p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and Uk(p,l,m,k)<>0)=1/Uk(p,l,m,k);
*zlim.prior(p,li,ls,m,ms,k)$(ord(p)<=nump and hif(li,ls) and cpm(p,m) and mms(p,m,ms) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m) and Ulimk(p,li,m,k)<>0)=1/Ulimk(p,li,m,k);
*zlmi.prior(p,l,ls,mi,ms,k)$(ord(p)<=nump and hpl(p,l) and cif(mi,ms) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi) and Ulmik(p,l,mi,k)<>0)=1/Ulmik(p,l,mi,k);

$ontext



solve BOUND using mip minimizing hu;
Display hu.l,cu.l,number.l,flif.l,fmif.l,q.l,qq.l,qlmi.l,qqlmi.l,qlim.l,qqlim.l,rqhs.l,rqcs.l,rqhis.l,rqcis.l,flsk.l,fmsk.l,flisk.l,fmisk.l,xlisn.l,xmisn.l;

hu.lo=hu.l;
cu.lo=cu.l;
$offtext

$ontext
$offtext
**gamaex<>1 and exs>1
model MINTAC
/
*mass flow pattern**************************************************************
massea1,massea2,massea3,massea4
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7
massec1,massec2,massec3,massec4,massec5,massec6,massec7,massec8
massed1,massed2,massed3,massed4,massed5,massed6,massed7,massed8
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2,energyec3,energyec4,energyec5,energyec6,energyec7,energyec8
energyed1,energyed2,energyed3,energyed4
energyee1,energyee2,energyee3,energyee4,energyee5,energyee6,energyee7,energyee8,energyee9,energyee10
energyee11,energyee12,energyee13,energyee14,energyee15,energyee16,energyee17,energyee18
energyef1,energyef2,energyef3
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3,logicalec4,logicalec5,logicalec6,logicalec7,logicalec8,logicalec9,logicalec10
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8,logicaled9
logicalee1,logicalee2,logicalee3,logicalee4,logicalee5,logicalee6
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
countingeb1,countingeb2,countingeb3,countingeb4,countingeb5,countingeb6,countingeb7
countingec1,countingec2,countingec3,countingec4,countingec5,countingec6,countingec7
*heat load counting*************************************************************
qcountingea1,qcountingea2,qcountingea3,qcountingea4,qcountingea5,qcountingea6,qcountingea7,qcountingea8
qcountingeb1,qcountingeb2,qcountingeb3,qcountingeb4,qcountingeb5,qcountingeb6,qcountingeb7,qcountingeb8
qcountingec1,qcountingec2,qcountingec3,qcountingec4,qcountingec5,qcountingec6,qcountingec7,qcountingec8
*locations intermediate fluid circles*******************************************
locationea1,locationea2,locationea3,locationea4
locationeb1,locationeb2,locationeb3,locationeb4
locationec1,locationec2,locationec3,locationec4,locationec5,locationec6,locationec7,locationec8,locationec9,locationec10
locationec11,locationec12,locationec13,locationec14
locationed1,locationed2,locationed3,locationed4,locationed5,locationed6,locationed7,locationed8,locationed9,locationed10
locationed11,locationed12,locationed13,locationed14,locationed15,locationed16,locationed17,locationed18
locationef1,locationef2,locationef3,locationef4,locationef5,locationef6,locationef7,locationef8,locationef9,locationef10,locationef11
*objece*************************************************************************
hue1,hue2,cue1,cue2,numbere1,numbere2
hue,cue,huce,cuce,numbere
tace
/;
MINTAC.optfile=1;
MINTAC.holdfixed=1;

**gamaex=1 and exs>1
model MINTAC2
/
*mass flow pattern**************************************************************
massea1,massea2,massea3,massea4
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7
massec1,massec2,massec3,massec4,massec5,massec6,massec7,massec8
massed1,massed2,massed3,massed4,massed5,massed6,massed7,massed8
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2,energyec3,energyec4,energyec5,energyec6,energyec7,energyec8
energyed1,energyed2,energyed3,energyed4
energyee1,energyee2,energyee3,energyee4,energyee5,energyee6,energyee7,energyee8,energyee9,energyee10
energyee11,energyee12,energyee13,energyee14,energyee15,energyee16,energyee17,energyee18
energyef1,energyef2,energyef3
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3,logicalec4,logicalec5,logicalec6,logicalec7,logicalec8,logicalec9,logicalec10
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8,logicaled9
logicalee1,logicalee2,logicalee3,logicalee4,logicalee5,logicalee6
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
countingeb1,countingeb2,countingeb3,countingeb4,countingeb5,countingeb6,countingeb7
countingec1,countingec2,countingec3,countingec4,countingec5,countingec6,countingec7
*heat load counting*************************************************************
qcountingea1,qcountingea2,qcountingea3,qcountingea4,qcountingea5,qcountingea6,qcountingea7,qcountingea8
qcountingeb1,qcountingeb2,qcountingeb3,qcountingeb4,qcountingeb5,qcountingeb6,qcountingeb7,qcountingeb8
qcountingec1,qcountingec2,qcountingec3,qcountingec4,qcountingec5,qcountingec6,qcountingec7,qcountingec8
*locations intermediate fluid circles*******************************************
locationea1,locationea2,locationea3,locationea4
locationeb1,locationeb2,locationeb3,locationeb4
locationec1,locationec2,locationec3,locationec4,locationec5,locationec6,locationec7,locationec8,locationec9,locationec10
locationec11,locationec12,locationec13,locationec14
locationed1,locationed2,locationed3,locationed4,locationed5,locationed6,locationed7,locationed8,locationed9,locationed10
locationed11,locationed12,locationed13,locationed14,locationed15,locationed16,locationed17,locationed18
locationef1,locationef2,locationef3,locationef4,locationef5,locationef6,locationef7,locationef8,locationef9,locationef10,locationef11
*objece*************************************************************************
hue1,hue2,cue1,cue2,numbere1,numbere2
hue,cue,huce,cuce,numbere
tace2
/;

MINTAC2.optfile=1;
MINTAC2.holdfixed=1;

**gamaex<>1 and exs=1
model MINTAC3
/
*mass flow pattern**************************************************************
massea1,massea2,massea3,massea4
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7
massec1,massec2,massec3,massec4,massec5,massec6,massec7,massec8
massed1,massed2,massed3,massed4,massed5,massed6,massed7,massed8
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2,energyec3,energyec4,energyec5,energyec6,energyec7,energyec8
energyed1,energyed2,energyed3,energyed4
energyee1,energyee2,energyee3,energyee4,energyee5,energyee6,energyee7,energyee8,energyee9,energyee10
energyee11,energyee12,energyee13,energyee14,energyee15,energyee16,energyee17,energyee18
energyef1,energyef2,energyef3
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3,logicalec4,logicalec5,logicalec6,logicalec7,logicalec8,logicalec9,logicalec10
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8,logicaled9
logicalee1,logicalee2,logicalee3,logicalee4,logicalee5,logicalee6
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
countingeb1,countingeb2,countingeb3,countingeb4,countingeb5,countingeb6,countingeb7
countingec1,countingec2,countingec3,countingec4,countingec5,countingec6,countingec7
*heat load counting*************************************************************

*locations intermediate fluid circles*******************************************
locationea1,locationea2,locationea3,locationea4
locationeb1,locationeb2,locationeb3,locationeb4
locationec1,locationec2,locationec3,locationec4,locationec5,locationec6,locationec7,locationec8,locationec9,locationec10
locationec11,locationec12,locationec13,locationec14
locationed1,locationed2,locationed3,locationed4,locationed5,locationed6,locationed7,locationed8,locationed9,locationed10
locationed11,locationed12,locationed13,locationed14,locationed15,locationed16,locationed17,locationed18
locationef1,locationef2,locationef3,locationef4,locationef5,locationef6,locationef7,locationef8,locationef9,locationef10,locationef11
*objece*************************************************************************
hue1,hue2,cue1,cue2,numbere1,numbere2
hue,cue,huce,cuce,numbere
tace3
/;

MINTAC3.optfile=1;
MINTAC3.holdfixed=1;

**gamaex=1 and exs=1
model MINTAC4
/
*mass flow pattern**************************************************************
massea1,massea2,massea3,massea4
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7
massec1,massec2,massec3,massec4,massec5,massec6,massec7,massec8
massed1,massed2,massed3,massed4,massed5,massed6,massed7,massed8
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2,energyec3,energyec4,energyec5,energyec6,energyec7,energyec8
energyed1,energyed2,energyed3,energyed4
energyee1,energyee2,energyee3,energyee4,energyee5,energyee6,energyee7,energyee8,energyee9,energyee10
energyee11,energyee12,energyee13,energyee14,energyee15,energyee16,energyee17,energyee18
energyef1,energyef2,energyef3
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3,logicalec4,logicalec5,logicalec6,logicalec7,logicalec8,logicalec9,logicalec10
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8,logicaled9
logicalee1,logicalee2,logicalee3,logicalee4,logicalee5,logicalee6
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
countingeb1,countingeb2,countingeb3,countingeb4,countingeb5,countingeb6,countingeb7
countingec1,countingec2,countingec3,countingec4,countingec5,countingec6,countingec7
*heat load counting*************************************************************

*locations intermediate fluid circles*******************************************
locationea1,locationea2,locationea3,locationea4
locationeb1,locationeb2,locationeb3,locationeb4
locationec1,locationec2,locationec3,locationec4,locationec5,locationec6,locationec7,locationec8,locationec9,locationec10
locationec11,locationec12,locationec13,locationec14
locationed1,locationed2,locationed3,locationed4,locationed5,locationed6,locationed7,locationed8,locationed9,locationed10
locationed11,locationed12,locationed13,locationed14,locationed15,locationed16,locationed17,locationed18
locationef1,locationef2,locationef3,locationef4,locationef5,locationef6,locationef7,locationef8,locationef9,locationef10,locationef11
*objece*************************************************************************
hue1,hue2,cue1,cue2,numbere1,numbere2
hue,cue,huce,cuce,numbere
tace4
/;

MINTAC4.optfile=1;
MINTAC4.holdfixed=1;

set t /1*20/;
Parameter
globmin    global minimum tac/inf/
tacset(t)  tac set
mods(t)    modelstat set
sols(t)    solvestat set;
Parameters
qrex(p,l,ls,m,ms,ex)
qrexmi(p,l,ls,mi,ms,ex)
qrexli(p,li,ls,m,ms,ex)
qrhu(p,l,ls,m,ms,k)
qrcu(p,l,ls,m,ms,k)
tflsn(p,l,ls,n)
tfmsn(p,m,ms,n)
tflisn(li,ls,n)
tfmisn(mi,ms,n)
tflsns(p,l,ls,n)
tfmsns(p,m,ms,n)
tflisns(li,ls,n)
tfmisns(mi,ms,n)
pumpingcost
pipingcost
utilitycost

excost
area;

qrex(p,l,ls,m,ms,ex)$((not hpl(p,l)) or (not cpm(p,m)) or (not lls(p,l,ls)) or (not mms(p,m,ms)) or (not ex2(ex)))=0;
qrexmi(p,l,ls,mi,ms,ex)$((not hpl(p,l)) or (not lls(p,l,ls)) or (not cif(mi,ms)) or (not ex2(ex)))=0;
qrexli(p,li,ls,m,ms,ex)$((not cpm(p,m)) or (not hif(li,ls)) or (not mms(p,m,ms)) or (not ex2(ex)))=0;
qrhu(p,l,ls,m,ms,k)$((not cpm(p,m)) or (not mms(p,m,ms)) or sqstci(p,m)<=ord(k) or hpl(p,l) or (not lls(p,l,ls)) or ord(k)<sqsthi(p,l) or ord(k)>=sqsthe(p,l))=0;
qrcu(p,l,ls,m,ms,k)$((not hpl(p,l)) or (not lls(p,l,ls)) or sqsthi(p,l)>ord(k) or cpm(p,m) or (not mms(p,m,ms)) or ord(k)>=sqstci(p,m) or ord(k)<sqstce(p,m))=0;

if(gammaex<>1 and exs>1,
   loop(t$(ord(t)<=interation),
        if(method=2,
           solve MINTAC using minlp minimizing tac;
           DISPLAY flsk.l,fmsk.l,flr.l,fmr.l,flisk.l,fmisk.l,flir.l,fmir.l,flif.l,fmif.l,
                   q.l,qq.l,qlmi.l,qqlmi.l,qlim.l,qqlim.l,rqhs.l,rqhs.l,rqcs.l,rqcs.l,rqhis.l,rqhis.l,rqcis.l,rqcis.l,prqhis.l,prqhis.l,prqcis.l,prqcis.l
                   ilsn.l,olsn.l,imsn.l,omsn.l,ilisn.l,olisn.l,imisn.l,omisn.l,xlisn.l,xmisn.l
                   z.l,zz.l,zzz.l,zzc.l,zzh.l,zlmi.l,zzlmi.l,zlim.l,zzlim.l,zzzlmi.l,zzzlim.l,x.l,xlmi.l,xlim.l
                   zflisk.l,zfmisk.l,zflir.l,zfmir.l
                   pli.l,pmi.l,ppli.l,ppmi.l,ppflir.l,ppfmir.l
                   ddli.l,ddmi.l,ddflir.l,ddfmir.l
                   hu.l,cu.l,huc.l,cuc.l,number.l,tac.l;
           mods(t)=MINTAC.modelstat;
           sols(t)=MINTAC.solvestat;
        elseif(method=1),

           );
        qrex(p,l,ls,m,ms,ex)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),qq.l(p,l,ls,m,ms,k,ex));
        qrexmi(p,l,ls,mi,ms,ex)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and cif(mi,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),qqlmi.l(p,l,ls,mi,ms,k,ex));
        qrexli(p,li,ls,m,ms,ex)$(ord(p)<=nump and cpm(p,m) and hif(li,ls) and mms(p,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),qqlim.l(p,li,ls,m,ms,k,ex)); ;
        qrhu(p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and lls(p,l,ls)and cpm(p,m) and mms(p,m,ms) and sqstci(p,m)>ord(k))=q.l(p,l,ls,m,ms,k);
        qrcu(p,l,ls,m,ms,k)$(ord(p)<=nump and cum(p,m) and mms(p,m,ms)and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k))=q.l(p,l,ls,m,ms,k);


*        Display qrex,qrexmi,qrexli,qrhu,qrcu,pumpingcost,pipingcost,excost;
        if(method=2 and tac.l<globmin and MINTAC.modelstat=8 and MINTAC.solvestat=1,
           globmin = tac.l;
           Execute_Unload "HENSolution";
        elseif(method=1),
           globmin = tac.l;
           Execute_Unload "HENSolution";
           );
        tacset(t)=tac.l;
        );
   Display tacset,globmin,mods,sols;
elseif(gammaex=1 and exs>1),
   loop(t$(ord(t)<=interation),
        if(method=2,
           solve MINTAC2 using minlp minimizing tac;
           DISPLAY flsk.l,fmsk.l,flr.l,fmr.l,flisk.l,fmisk.l,flir.l,fmir.l,flif.l,fmif.l,
                   q.l,qq.l,qlmi.l,qqlmi.l,qlim.l,qqlim.l,rqhs.l,rqhs.l,rqcs.l,rqcs.l,rqhis.l,rqhis.l,rqcis.l,rqcis.l,prqhis.l,prqhis.l,prqcis.l,prqcis.l
                   ilsn.l,olsn.l,imsn.l,omsn.l,ilisn.l,olisn.l,imisn.l,omisn.l,xlisn.l,xmisn.l
                   z.l,zz.l,zzz.l,zzc.l,zzh.l,zlmi.l,zzlmi.l,zlim.l,zzlim.l,zzzlmi.l,zzzlim.l,x.l,xlmi.l,xlim.l
                   zflisk.l,zfmisk.l,zflir.l,zfmir.l
                   pli.l,pmi.l,ppli.l,ppmi.l,ppflir.l,ppfmir.l
                   ddli.l,ddmi.l,ddflir.l,ddfmir.l
                   hu.l,cu.l,huc.l,cuc.l,number.l,tac.l;
           mods(t)=MINTAC2.modelstat;
           sols(t)=MINTAC2.solvestat;
        elseif(method=1),

          );
        qrex(p,l,ls,m,ms,ex)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),qq.l(p,l,ls,m,ms,k,ex));
        qrexmi(p,l,ls,mi,ms,ex)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and cif(mi,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),qqlmi.l(p,l,ls,mi,ms,k,ex));
        qrexli(p,li,ls,m,ms,ex)$(ord(p)<=nump and cpm(p,m) and hif(li,ls) and mms(p,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),qqlim.l(p,li,ls,m,ms,k,ex)); ;
        qrhu(p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and lls(p,l,ls)and cpm(p,m) and mms(p,m,ms) and sqstci(p,m)>ord(k))=q.l(p,l,ls,m,ms,k);
        qrcu(p,l,ls,m,ms,k)$(ord(p)<=nump and cum(p,m) and mms(p,m,ms)and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k))=q.l(p,l,ls,m,ms,k);


*        Display qrex,qrexmi,qrexli,qrhu,qrcu,pumpingcost,pipingcost,excost;
        if(method=2 and tac.l<globmin and MINTAC2.modelstat=8 and MINTAC2.solvestat=1,
           globmin = tac.l;
           Execute_Unload "HENSolution";
        elseif(method=1),
           globmin = tac.l;
           Execute_Unload "HENSolution";
           );
        tacset(t)=tac.l;
        );
   Display tacset,globmin,mods,sols;
elseif(gammaex<>1 and exs=1),
   loop(t$(ord(t)<=interation),
        if(method=2,
          solve MINTAC3 using minlp minimizing tac;
           DISPLAY flsk.l,fmsk.l,flr.l,fmr.l,flisk.l,fmisk.l,flir.l,fmir.l,flif.l,fmif.l,
                   q.l,qlmi.l,qlim.l,rqhs.l,rqhs.l,rqcs.l,rqcs.l,rqhis.l,rqhis.l,rqcis.l,rqcis.l,prqhis.l,prqhis.l,prqcis.l,prqcis.l
                   ilsn.l,olsn.l,imsn.l,omsn.l,ilisn.l,olisn.l,imisn.l,omisn.l,xlisn.l,xmisn.l
                   z.l,zz.l,zzc.l,zzh.l,zlmi.l,zzlmi.l,zlim.l,zzlim.l
                   zflisk.l,zfmisk.l,zflir.l,zfmir.l
                   pli.l,pmi.l,ppli.l,ppmi.l,ppflir.l,ppfmir.l
                   ddli.l,ddmi.l,ddflir.l,ddfmir.l
                   hu.l,cu.l,huc.l,cuc.l,number.l,tac.l;
          mods(t)=MINTAC3.modelstat;
          sols(t)=MINTAC3.solvestat;
        elseif(method=1),

           );



*        Display qrex,qrexmi,qrexli,qrhu,qrcu,pumpingcost,pipingcost,excost,tflsns,tflsn,tfmsns,tfmsn,tflisns,tflisn,tfmisns,tfmisn;
        if(method=2 and tac.l<globmin and MINTAC3.modelstat=8 and MINTAC3.solvestat=1,
           globmin = tac.l;
           Execute_Unload "HENSolution";
        elseif(method=1),
           globmin = tac.l;
           Execute_Unload "HENSolution";
           );
        tacset(t)=tac.l;
        );
   Display tacset,globmin,mods,sols;
else
   loop(t$(ord(t)<=interation),
        if(method=2,
           solve MINTAC4 using minlp minimizing tac;
           DISPLAY flsk.l,fmsk.l,flr.l,fmr.l,flisk.l,fmisk.l,flir.l,fmir.l,flif.l,fmif.l,
                   q.l,qlmi.l,qlim.l,rqhs.l,rqhs.l,rqcs.l,rqcs.l,rqhis.l,rqhis.l,rqcis.l,rqcis.l,prqhis.l,prqhis.l,prqcis.l,prqcis.l
                   ilsn.l,olsn.l,imsn.l,omsn.l,ilisn.l,olisn.l,imisn.l,omisn.l,xlisn.l,xmisn.l
                   z.l,zz.l,zzc.l,zzh.l,zlmi.l,zzlmi.l,zlim.l,zzlim.l
                   zflisk.l,zfmisk.l,zflir.l,zfmir.l
                   pli.l,pmi.l,ppli.l,ppmi.l,ppflir.l,ppfmir.l
                   ddli.l,ddmi.l,ddflir.l,ddfmir.l
                   hu.l,cu.l,huc.l,cuc.l,number.l,tac.l;
           mods(t)=MINTAC4.modelstat;
           sols(t)=MINTAC4.solvestat;
        elseif(method=1),

           );
        qrex(p,l,ls,m,ms,ex)$(ord(p)<=nump and hpl(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),q.l(p,l,ls,m,ms,k));
        qrexmi(p,l,ls,mi,ms,ex)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and cif(mi,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),qlmi.l(p,l,ls,mi,ms,k));
        qrexli(p,li,ls,m,ms,ex)$(ord(p)<=nump and cpm(p,m) and hif(li,ls) and mms(p,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthii(li) and ord(k)<sqsthie(li) and ord(k)<sqstci(p,m)),qlim.l(p,li,ls,m,ms,k)); ;
        qrhu(p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and lls(p,l,ls)and cpm(p,m) and mms(p,m,ms) and sqstci(p,m)>ord(k))=q.l(p,l,ls,m,ms,k);
        qrcu(p,l,ls,m,ms,k)$(ord(p)<=nump and cum(p,m) and mms(p,m,ms)and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k))=q.l(p,l,ls,m,ms,k);
        pumpingcost=sum((li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),
                 Pe*Hy*A1*ddli.l(li,ls,k)*((flisk.l(li,ls,k)/cp+1e-6)**0.64)+AF*pumpa*ppli.l(li,ls,k)+AF*pumpb*ppli.l(li,ls,k)*((A2*ddli.l(li,ls,k)*((flisk.l(li,ls,k)/cp+1e-6)**0.64)+1e-6)**pumpc))
                 +sum((mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),
                 Pe*Hy*A1*ddmi.l(mi,ms,k)*((fmisk.l(mi,ms,k)/cp+1e-6)**0.64)+AF*pumpa*ppmi.l(mi,ms,k)+AF*pumpb*ppmi.l(mi,ms,k)*((A2*ddmi.l(mi,ms,k)*((fmisk.l(mi,ms,k)/cp+1e-6)**0.64)+1e-6)**pumpc))
                 +sum((li,ls,lss,n)$(hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li)),
                 Pe*Hy*A1*ddflir.l(li,ls,lss,n)*((flir.l(li,ls,lss,n)/cp+1e-6)**0.64)+AF*pumpa*ppflir.l(li,ls,lss,n)+AF*pumpb*ppflir.l(li,ls,lss,n)*((A2*ddflir.l(li,ls,lss,n)*((flir.l(li,ls,lss,n)/cp+1e-6)**0.64)+1e-6)**pumpc))
                 +sum((mi,ms,mss,n)$(cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)<=sqstcii(mi) and ord(n)>=sqstcie(mi)),
                 Pe*Hy*A1*ddfmir.l(mi,ms,mss,n)*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.64)+AF*pumpa*ppfmir.l(mi,ms,mss,n)+AF*pumpb*ppfmir.l(mi,ms,mss,n)*((A2*ddfmir.l(mi,ms,mss,n)*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.64)+1e-6)**pumpc))
                 ;
        pipingcost=AF*sum((li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),
                 ddli.l(li,ls,k)*(pipeA1*(1330*(((0.363*((flisk.l(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((flisk.l(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)
                 +pipeA2*(((1.101*(0.363*((flisk.l(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)+1e-6)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((flisk.l(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)))
                 +AF*sum((mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),
                 ddmi.l(mi,ms,k)*(pipeA1*(1330*(((0.363*((fmisk.l(mi,ms,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((fmisk.l(mi,ms,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)
                 +pipeA2*(((1.101*(0.363*((fmisk.l(mi,ms,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)+1e-6)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((fmisk.l(mi,ms,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)))
                 +AF*sum((li,ls,lss,n)$(hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li)),
                 ddflir.l(li,ls,lss,n)*(pipeA1*(1330*(((0.363*((flir.l(li,ls,lss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((flir.l(li,ls,lss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)
                 +pipeA2*(((1.101*(0.363*((flir.l(li,ls,lss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)+1e-6)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((flir.l(li,ls,lss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)))
                 +AF*sum((mi,ms,mss,n)$(cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)<=sqstcii(mi) and ord(n)>=sqstcie(mi)),
                 ddfmir.l(mi,ms,mss,n)*(pipeA1*(1330*(((0.363*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)
                 +pipeA2*(((1.101*(0.363*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)+1e-6)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)))
                 ;
        excost=tac.l-huc.l-cuc.l-pumpingcost-pipingcost;
        loop((p,l,ls,n,k)$(hpl(p,l) and lls(p,l,ls) and ord(n)>=sqsthi(p,l) and ord(n)<NL and ord(n)=ord(k)),
         tflsns(p,l,ls,n)=tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6);
         tflsn(p,l,ls,n)=tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k-1)+1e-6);
        );
        loop((p,m,ms,n,k)$(cpm(p,m) and mms(p,m,ms) and ord(n)<=sqstci(p,m) and ord(n)>1 and ord(n)=ord(k)),
         tfmsns(p,m,ms,n)=tn(n)-rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k-1)+1e-6);
         tfmsn(p,m,ms,n)=tn(n)-rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k)+1e-6);
        );
        loop((li,ls,n,k)$(hif(li,ls) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li) and ord(n)=ord(k)),
         tflisns(li,ls,n)=tn(n)+EMAT+rqhis.l(li,ls,n)/(flisk.l(li,ls,k)+1e-6);
         tflisn(li,ls,n)=tn(n)+EMAT+rqhis.l(li,ls,n)/(flisk.l(li,ls,k-1)+1e-6);
        );
        loop((mi,ms,n,k)$(cif(mi,ms) and ord(n)<=sqstcii(mi) and ord(n)>=sqstcie(mi) and ord(n)=ord(k)),
         tfmisns(mi,ms,n)=tn(n)-rqcis.l(mi,ms,n)/(fmisk.l(mi,ms,k-1)+1e-6);
         tfmisn(mi,ms,n)=tn(n)-rqcis.l(mi,ms,n)/(fmisk.l(mi,ms,k)+1e-6);
        );
        Display qrex,qrexmi,qrexli,qrhu,qrcu,pumpingcost,pipingcost,excost,tflsns,tflsn,tfmsns,tfmsn,tflisns,tflisn,tfmisns,tfmisn;
        if(method=2 and tac.l<globmin and MINTAC4.modelstat=8 and MINTAC4.solvestat=1,
           globmin = tac.l;
           Execute_Unload "HENSolution";
        elseif(method=1),
           globmin = tac.l;
           Execute_Unload "HENSolution";
           );
        tacset(t)=tac.l;
        );
   Display tacset,globmin,mods,sols;
  );

scalar tcomp, texec, telapsed;
tcomp=TimeComp;
texec=TimeExec;
telapsed=TimeElapsed;
Display tcomp, texec, telapsed;

Parameter pc1,pc2,pc3,pc4;
pc1=sum((li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),Pe*Hy*A1*ddli.l(li,ls,k)*((flisk.l(li,ls,k)/cp+1e-6)**0.64)+AF*pumpa*ppli.l(li,ls,k)+AF*pumpb*ppli.l(li,ls,k)*((A2*ddli.l(li,ls,k)*((flisk.l(li,ls,k)/cp+1e-6)**0.64)+1e-6)**pumpc));
pc2=sum((mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),Pe*Hy*A1*ddmi.l(mi,ms,k)*((fmisk.l(mi,ms,k)/cp+1e-6)**0.64)+AF*pumpa*ppmi.l(mi,ms,k)+AF*pumpb*ppmi.l(mi,ms,k)*((A2*ddmi.l(mi,ms,k)*((fmisk.l(mi,ms,k)/cp+1e-6)**0.64)+1e-6)**pumpc));
pc3=sum((li,ls,lss,n)$(hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li)),
Pe*Hy*A1*ddflir.l(li,ls,lss,n)*((flir.l(li,ls,lss,n)/cp+1e-6)**0.64)+AF*pumpa*ppflir.l(li,ls,lss,n)+AF*pumpb*ppflir.l(li,ls,lss,n)*((A2*ddflir.l(li,ls,lss,n)*((flir.l(li,ls,lss,n)/cp+1e-6)**0.64)+1e-6)**pumpc));
pc4=sum((mi,ms,mss,n)$(cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)<=sqstcii(mi) and ord(n)>=sqstcie(mi)),
Pe*Hy*A1*ddfmir.l(mi,ms,mss,n)*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.64)+AF*pumpa*ppfmir.l(mi,ms,mss,n)+AF*pumpb*ppfmir.l(mi,ms,mss,n)*((A2*ddfmir.l(mi,ms,mss,n)*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.64)+1e-6)**pumpc));
Display pc1,pc2,pc3,pc4;

Parameter ppc1,ppc2,ppc3,ppc4;
ppc1=AF*sum((li,ls,k)$(hif(li,ls) and ord(k)>=sqsthii(li) and ord(k)<sqsthie(li)),
ddli.l(li,ls,k)*(pipeA1*(1330*(((0.363*((flisk.l(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((flisk.l(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((flisk.l(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)+1e-6)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((flisk.l(li,ls,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)))
;
ppc2=AF*sum((mi,ms,k)$(cif(mi,ms) and ord(k)<sqstcii(mi) and ord(k)>=sqstcie(mi)),
ddmi.l(mi,ms,k)*(pipeA1*(1330*(((0.363*((fmisk.l(mi,ms,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((fmisk.l(mi,ms,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((fmisk.l(mi,ms,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)+1e-6)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((fmisk.l(mi,ms,k)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)))
;
ppc3=AF*sum((li,ls,lss,n)$(hif(li,ls) and hif(li,lss) and ord(ls)<>ord(lss) and ord(n)>=sqsthii(li) and ord(n)<=sqsthie(li)),
ddflir.l(li,ls,lss,n)*(pipeA1*(1330*(((0.363*((flir.l(li,ls,lss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((flir.l(li,ls,lss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((flir.l(li,ls,lss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)+1e-6)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((flir.l(li,ls,lss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)))
;
ppc4=AF*sum((mi,ms,mss,n)$(cif(mi,ms) and cif(mi,mss) and ord(ms)<>ord(mss) and ord(n)<=sqstcii(mi) and ord(n)>=sqstcie(mi)),
ddfmir.l(mi,ms,mss,n)*(pipeA1*(1330*(((0.363*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+1e-6)**2)+75.18*(0.363*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)+1e-6)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((fmir.l(mi,ms,mss,n)/cp+1e-6)**0.45)*(rho**(-0.32)))+0.006349)))
;
Display ppc1,ppc2,ppc3,ppc4;


$ontext
$onecho > Interface2.txt
Var=flsk.l rng=flsk!C1 Cdim=1 Rdim=3 trace=0
Var=fmsk.l rng=fmsk!C1 Cdim=1 Rdim=3 trace=0
Var=flisk.l rng=flisk!C1 Cdim=1 Rdim=2 trace=0
Var=fmisk.l rng=fmisk!C1 Cdim=1 Rdim=2 trace=0

Par=tn rng=Results!A3 Cdim=0 Rdim=1 trace=0

Var=q.l rng=Results!D3 Cdim=0 Rdim=6 trace=0
Var=qlim.l rng=Results!L3 Cdim=0 Rdim=6 trace=0
Var=qlmi.l rng=Results!T3 Cdim=0 Rdim=6 trace=0
$offecho
Execute 'GDXXRW.EXE IHENSolution.gdx O=IHENResult.xls @Interface2.txt';
$offtext

















