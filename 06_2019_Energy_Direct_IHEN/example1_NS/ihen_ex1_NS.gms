*IHEN based on transshipment model

********************************************************************************
*extract data from excel********************************************************
********************************************************************************
sets
l     hot stream set              /1*10/
m     cold stream set             /1*10/
p     plant set                   /1*5/
n     temperature level           /1*50/
k     temperature intervals       /1*49/
ls    hot stream substream        /1*5/
ms    cold stream substream       /1*5/
ex    heat exchanger number       /1*2/
;
alias(l,ll);
alias(m,mm);
alias(ls,lss);
alias(ms,mss);
alias(n,nn,nnn);
alias(k,kk);
alias(p,pp,ppp);

set indexh/thi,the,fl,chu,hh,cph,rhoh,muh,kh/
    indexc/tci,tce,fm,ccu,hc,cpc,rhoc,muc,kc/
    indexn/nls,nms/;

Parameters datah(p,l,indexh),datac(p,m,indexc),dd(p,pp);
Parameters thi1(p,l),the1(p,l),tci(p,m),tce(p,m),fl(p,l),fm(p,m),chu(p,l),ccu(p,m),hh(p,l),hc(p,m),cph(p,l),cpc(p,m),rhoh(p,l),rhoc(p,m),muh(p,l),muc(p,m),kh(p,l),kc(p,m);
Parameters alphaex,betaex,gammaex,alphah,betah,gammah,alphac,betac,gammac;
Parameters AF,Hy,Pe,pumpa,pumpb,pumpc,eta,pipeA1,pipeA2,pipeA3,pipeA4;
parameters pns(p,indexn),pnls(p),pnms(p);
Parameters method,EMAT,nif,ifs,tnit,mtn,exs,exs2,mfif,ooif,cpnk,epoif,whip,interation,nex;

$GDXIN IHENData.gdx
$LOAD datah,datac,dd,alphaex,betaex,gammaex,alphah,betah,gammah,alphac,betac,gammac,AF,Hy,Pe,pumpa,pumpb,pumpc,eta,pipeA1,pipeA2,pipeA3,pipeA4,pns,method,EMAT,tnit,mtn,exs,exs2,ooif,cpnk,epoif,whip,interation,nex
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
loop((p,l,indexh)$(ord(indexh)=6),
      cph(p,l)=datah(p,l,indexh);
    );
loop((p,l,indexh)$(ord(indexh)=7),
      rhoh(p,l)=datah(p,l,indexh);
    );
loop((p,l,indexh)$(ord(indexh)=8),
      muh(p,l)=datah(p,l,indexh);
    );
loop((p,l,indexh)$(ord(indexh)=9),
      kh(p,l)=datah(p,l,indexh);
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
loop((p,m,indexc)$(ord(indexc)=6),
      cpc(p,m)=datac(p,m,indexc);
    );
loop((p,m,indexc)$(ord(indexc)=7),
      rhoc(p,m)=datac(p,m,indexc);
    );
loop((p,m,indexc)$(ord(indexc)=8),
      muc(p,m)=datac(p,m,indexc);
    );
loop((p,m,indexc)$(ord(indexc)=9),
      kc(p,m)=datac(p,m,indexc);
    );

*extract pnls,pnms
loop((p,indexn)$(ord(indexn)=1),
      pnls(p)=pns(p,indexn);
    );
loop((p,indexn)$(ord(indexn)=2),
      pnms(p)=pns(p,indexn);
    );
Display dd,thi1,the1,fl,chu,hh,cph,rhoh,muh,kh,tci,tce,fm,ccu,hc,cpc,rhoc,muc,kc,alphaex,betaex,gammaex,alphah,betah,gammah,alphac,betac,gammac;
Display AF,Hy,Pe,pumpa,pumpb,pumpc,eta,pipeA1,pipeA2,pipeA3,pipeA4;
Display pnls,pnms;
Display method,EMAT,tnit,mtn,exs,exs2,ooif,cpnk,epoif,whip,interation,nex;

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

Display hpl,cpm,hul,cum,h,c,lls,mms;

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
;

*thi,the
loop((p,l)$(h(p,l)),
     thi(p,l)=thi1(p,l)-EMAT;
     the(p,l)=the1(p,l)-EMAT;
    );

*Tmax,Tmin   We assume that the maximum temperature must be inital temperaure of hot utility and the minimum temperature must be inital temperature of cold utility.
Tmax=smax((p,l)$(hul(p,l)),thi(p,l));
Tmin=smin((p,m)$(cum(p,m)),tci(p,m));
Tpmax(p)=smax((l)$(hpl(p,l)),thi(p,l));
Tpmin(p)=smin((m)$(cpm(p,m)),tci(p,m));

Display Tmax,Tmin,Tpmax,Tpmin;

HUpm(p,m)$cpm(p,m)=max(0,(tce(p,m)-max(smax(pp,Tpmax(pp)),tci(p,m))))*fm(p,m);
CUpl(p,l)$hpl(p,l)=max(0,(min(smin(pp,Tpmin(pp)),thi(p,l))-the(p,l)))*fl(p,l);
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
     loop((p,l)$(hpl(p,l) and ord(l)<card(l) and the(p,l)<Tmax and the(p,l)>Tmin and the(p,l)>temp and the(p,l)<temp2 and tnit=1),
          temp=the(p,l);
          ind=1;
         );
*inital temperature of cold process streams
     loop((p,m)$(cpm(p,m) and ord(m)<card(m) and tci(p,m)<Tmax and tci(p,m)>Tmin and tci(p,m)>temp and tci(p,m)<temp2),
          temp=tci(p,m);
          ind=1;
         );
*target temperature of cold process streams
     loop((p,m)$(cpm(p,m) and ord(m)<card(m) and tce(p,m)<Tmax and tce(p,m)>Tmin and tce(p,m)>temp and tce(p,m)<temp2 and tnit=1),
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

Display sqsthi,sqsthe,sqstci,sqstce;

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
     loop(n$(tce(p,m)<tn(n) and tce(p,m)>=tn(n+1) and tn(n+1)<>tci(p,m) and tce(p,m)<tn(n+1)+EMAT),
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

********************************************************************************
*determine heat load upper bounds***********************************************
********************************************************************************
Parameters
HL(p,l)         heat load for hot stream l
CL(p,m)         heat load for cold stream m
Uk(p,l,pp,m,k)  maximum heat load of heat exchanger between hot stream l and cold stream m in temperature interval k
HLk(p,l,k)      maximum heat load for heat stream l in temperature interval k
CLk(p,m,k)      maximum heat load for cold stream m in temperature interval k
MRLn(p,l,n)     maximum residual heat for heat stream l at temperature level n
MRMn(p,m,n)     maximum residual heat for heat stream m at temperature level n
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

Uk(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m))=min(HLk(p,l,k),CLk(pp,m,k),HL(p,l),CL(pp,m));
Uk(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hpl(p,l) and cum(pp,m))=min(HLk(p,l,k),HL(p,l));
Uk(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m))=min(CLk(pp,m,k),CL(pp,m));
Uk(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and (hul(p,l) or cum(pp,m)))=0;
Uk(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and hul(p,l) and cum(pp,m))=0;

Display HL,CL,HLk,CLk,MRLn,MRMn,Uk;

Parameter xpl(p,l),xpm(p,m);
loop((p,l)$(hpl(p,l)),
     if(HL(p,l)>smax((pp,m,k)$(cpm(pp,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),Uk(p,l,pp,m,k)),
        xpl(p,l)=1;
       );
    );
loop((pp,m)$(cpm(pp,m)),
     if(CL(pp,m)>smax((p,l,k)$(hpl(p,l) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),Uk(p,l,pp,m,k)),
        xpm(pp,m)=1;
       );
    );
Display xpl,xpm;

********************************************************************************
*parameters for pipe and pump***************************************************
********************************************************************************

Parameter
Ah(p,l)
Ac(p,m)
;

Ah(p,l)$(ord(p)<=nump and hpl(p,l))=2*0.046*(0.363**(-4.8))*(3.14**(-1.8))*(muh(p,l)**0.2)*(rhoh(p,l)**(0.536))*(4**1.8)*(cph(p,l)**0.36);
Ac(p,m)$(ord(p)<=nump and cpm(p,m))=2*0.046*(0.363**(-4.8))*(3.14**(-1.8))*(muc(p,m)**0.2)*(rhoc(p,m)**(0.536))*(4**1.8)*(cpc(p,m)**0.36);

Display Ah,Ac;

Parameter
KS(p,l)
KT(p,m)
;
KS(p,l)$(ord(p)<=nump and hpl(p,l))=67*0.0254*(0.0254-0.0191)*(0.02391**1.1)*(muh(p,l)**1.3)*((muh(p,l)/0.0008949)**(-0.868))/0.0191/rhoh(p,l)/(kh(p,l)**3.4)/(cph(p,l)**0.7)*(hh(p,l)**5.1);
KT(p,m)$(ord(p)<=nump and cpm(p,m))=(0.023**(-2.5))*(0.0154**(1/2))*0.0154*(muc(p,m)**(11/6))/0.0191/rhoc(p,m)/(kc(p,m)**(7/3))/(cpc(p,m)**(1/6))*((muc(p,m)/0.0008949)**(-0.63))*(hc(p,m)**3.5);

Display KS,KT;

Parameter
dpl(p,l,pp)
dpm(pp,m,p)
;
dpl(p,l,pp)$(not hpl(p,l) or ord(pp)>nump or ord(p)=ord(pp))=0;
dpm(pp,m,p)$(not cpm(pp,m) or ord(p)>nump)=0;

dpl(p,l,pp)$(hpl(p,l) and ord(pp)<>ord(p) and ord(pp)<=nump)=Ah(p,l)*dd(p,pp)*(fl(p,l)**(-0.36));
dpm(pp,m,p)$(cpm(pp,m) and ord(p)<>ord(pp) and ord(p)<=nump)=Ac(pp,m)*dd(pp,p)*(fm(pp,m)**(-0.36));

Display dpl,dpm;

Parameter
pipingcostl(p,l,pp)
pipingcostm(pp,m,p)
;

pipingcostl(p,l,pp)$(not hpl(p,l) or ord(pp)>nump or ord(p)=ord(pp))=0;
pipingcostm(pp,m,p)$(not cpm(pp,m) or ord(p)>nump)=0;

pipingcostl(p,l,pp)$(hpl(p,l) and ord(pp)<>ord(p) and ord(pp)<=nump)=
AF*dd(p,pp)*(pipeA1*(1330*(((0.363*((fl(p,l)/cph(p,l))**0.45)*(rhoh(p,l)**(-0.32)))+1e-12)**2)+75.18*(0.363*((fl(p,l)/cph(p,l))**0.45)*(rhoh(p,l)**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((fl(p,l)/cph(p,l))**0.45)*(rhoh(p,l)**(-0.32)))+0.006349)+1e-12)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((fl(p,l)/cph(p,l))**0.45)*(rhoh(p,l)**(-0.32)))+0.006349))
;
pipingcostm(pp,m,p)$(cpm(pp,m) and ord(p)<>ord(pp) and ord(p)<=nump)=
AF*dd(pp,p)*(pipeA1*(1330*(((0.363*((fm(pp,m)/cpc(pp,m))**0.45)*(rhoc(pp,m)**(-0.32)))+1e-12)**2)+75.18*(0.363*((fm(pp,m)/cpc(pp,m))**0.45)*(rhoc(pp,m)**(-0.32)))+0.9268)
+pipeA2*(((1.101*(0.363*((fm(pp,m)/cpc(pp,m))**0.45)*(rhoc(pp,m)**(-0.32)))+0.006349)+1e-12)**0.48)+pipeA3+pipeA4*(1.101*(0.363*((fm(pp,m)/cpc(pp,m))**0.45)*(rhoc(pp,m)**(-0.32)))+0.006349))
;

Display pipingcostl,pipingcostm;

********************************************************************************
*model**************************************************************************
********************************************************************************
Positive Variables
flsk(p,l,ls,k)            flowrate of hot stream substream
fmsk(p,m,ms,k)            flowrate of cold stream substream
flr(p,l,ls,lss,n)         mass flow from ls to lss in level n
fmr(p,m,ms,mss,n)         mass flow from ms to mss in level n
rqhs(p,l,ls,n)            residual heat for hot stream l from level n
rqcs(p,m,ms,n)            residual heat for cold stream m from level n
q(p,l,ls,pp,m,ms,k)       enthalpy exchanged in level k
qq(p,l,ls,pp,m,ms,k,ex)   enthalpy exchanged in level k for exchanger ex
;

Variables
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

zflsk(p,l,ls,k)
zfmsk(p,m,ms,k)
xzflsk(p,l,k)
xzfmsk(p,m,k)

z(p,l,ls,pp,m,ms,k)
*zz(p,l,ls,pp,m,ms,k)
*zzc(p,l)
*zzh(p,m)
;

Positive Variables
zzz(p,l,ls,pp,m,ms,k)
;
Binary variables
x(p,l,ls,pp,m,ms,k,ex)
;
Integer variable
zz(p,l,ls,pp,m,ms,k)
zzc(p,l)
zzh(p,m)
;
zz.lo(p,l,ls,pp,m,ms,k)=0;
zzc.lo(p,l)=0;
zzh.lo(p,m)=0;
zz.up(p,l,ls,pp,m,ms,k)=1;
zzc.up(p,l)=1;
zzh.up(p,m)=1;

Equations
*mass flow pattern**************************************************************
massea1,massea2,massea3,massea4,massea5,massea6
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7,masseb8,masseb9,masseb10,masseb11,masseb12
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
*heat load counting*************************************************************
qcountingea1,qcountingea2,qcountingea3,qcountingea4,qcountingea5,qcountingea6,qcountingea7,qcountingea8
*transporting*******************************************************************
transportinga1,transportinga2,transportinga3,transportinga4,transportinga5,transportinga6
transportingb1,transportingb2,transportingb3,transportingb4,transportingb5,transportingb6
transportingc1,transportingc2,transportingc3,transportingc4,transportingc5,transportingc6
transportingd1,transportingd2,transportingd3,transportingd4,transportingd5,transportingd6
transportinge1,transportinge2
*objece*************************************************************************
hue1,hue2,cue1,cue2,numbere1,numbere2
hue,cue,huce,cuce,numbere
tace,tace2,tace3,tace4
;
*
*mass flow pattern of plants***************************************************
massea1(p,l,k)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and sqsthi(p,l)<=ord(k) and ord(k)<=NK)                                       ..   sum(ls$(lls(p,l,ls)),flsk(p,l,ls,k))=e=fl(p,l);
massea2(p,l,ls,k,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<ord(k) and ord(n)=ord(k) and ord(k)<=NK) ..   flsk(p,l,ls,k)=e=flsk(p,l,ls,k-1)+sum((lss)$(lls(p,l,lss) and ord(lss)<>ord(ls)),flr(p,l,lss,ls,n))-sum((lss)$(lls(p,l,lss) and ord(lss)<>ord(ls)),flr(p,l,ls,lss,n));
massea3(p,l,ls,k)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k) and ord(k)<=NK)                    ..   flsk(p,l,ls,k)=l=fl(p,l)*zflsk(p,l,ls,k);
massea4(p,m,k)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and (sqstci(p,m)-1)>=ord(k))                                                  ..   sum(ms$(mms(p,m,ms)),fmsk(p,m,ms,k))=e=fm(p,m);
massea5(p,m,ms,k,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and (sqstci(p,m)-1)>ord(k) and ord(n)=ord(k)+1)          ..   fmsk(p,m,ms,k)=e=fmsk(p,m,ms,k+1)+sum((mss)$(mms(p,m,mss) and ord(mss)<>ord(ms)),fmr(p,m,mss,ms,n))-sum((mss)$(mms(p,m,mss) and ord(mss)<>ord(ms)),fmr(p,m,ms,mss,n));
massea6(p,m,ms,k)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and sqstci(p,m)>ord(k))                                    ..   fmsk(p,m,ms,k)=l=fm(p,m)*zfmsk(p,m,ms,k);

*mass flow pattern, constraints for mass flows between substreams of plants*****
masseb1(p,l,lss,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,lss) and ord(n)>sqsthi(p,l) and ord(n)<NL)      .. sum((ls)$(lls(p,l,ls) and ord(lss)<>ord(ls)),flr(p,l,lss,ls,n))=l=fl(p,l)*olsn(p,l,lss,n);
masseb2(p,m,mss,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,mss) and ord(n)<sqstci(p,m) and ord(n)>1)       .. sum((ms)$(mms(p,m,ms) and ord(mss)<>ord(ms)),fmr(p,m,mss,ms,n))=l=fm(p,m)*omsn(p,m,mss,n);
masseb3(p,l,ls,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and ord(n)<NL)        .. sum((lss)$(lls(p,l,lss) and ord(lss)<>ord(ls)),flr(p,l,lss,ls,n))=l=fl(p,l)*ilsn(p,l,ls,n);
masseb4(p,m,ms,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m) and ord(n)>1)         .. sum((mss)$(mms(p,m,mss) and ord(mss)<>ord(ms)),fmr(p,m,mss,ms,n))=l=fm(p,m)*imsn(p,m,ms,n);
masseb5(p,l,lss,n,k)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,lss) and ord(n)>sqsthi(p,l) and ord(k)=ord(n)-1 and ord(n)<NL)    .. sum((ls)$(lls(p,l,ls) and ord(lss)<>ord(ls)),flr(p,l,lss,ls,n))=l=flsk(p,l,lss,k);
masseb6(p,m,mss,n,k)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,mss) and ord(n)<sqstci(p,m) and ord(k)=ord(n) and ord(n)>1)       .. sum((ms)$(mms(p,m,ms) and ord(mss)<>ord(ms)),fmr(p,m,mss,ms,n))=l=fmsk(p,m,mss,k);
masseb7(p,l,ls,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and ord(n)<NL)        .. olsn(p,l,ls,n)+ilsn(p,l,ls,n)=l=1;
masseb8(p,m,ms,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m) and ord(n)>1)         .. omsn(p,m,ms,n)+imsn(p,m,ms,n)=l=1;
masseb9(p,l,ls,n,k)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and ord(n)<NL and ord(k)=ord(n)-1)       .. olsn(p,l,ls,n)=l=zflsk(p,l,ls,k);
masseb10(p,m,ms,n,k)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m) and ord(n)>1 and ord(k)=ord(n))         .. omsn(p,m,ms,n)=l=zfmsk(p,m,ms,k);
masseb11(p,l,ls,n,k)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and ord(n)<NL and ord(k)=ord(n))        .. ilsn(p,l,ls,n)=l=zflsk(p,l,ls,k);
masseb12(p,m,ms,n,k)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m) and ord(n)>1 and ord(k)=ord(n)-1)       .. imsn(p,m,ms,n)=l=zfmsk(p,m,ms,k);

*energy flow pattern of plants*************************************************
energyea1(p,l,ls,k,n)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)=sqsthi(p,l) and ord(n)=ord(k))                     ..   rqhs(p,l,ls,n)=e=flsk(p,l,ls,k)*(thi(p,l)-tn(n));
energyea2(p,l,n)$(ord(p)<=nump and hpl(p,l) and ord(n)=NL)                                                                     ..   sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))=e=fl(p,l)*(the(p,l)-tn(n));
energyea3(p,l,ls,k,n)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)=ord(k) and sqsthi(p,l)<=ord(k) and ord(k)<=NK)     ..   flsk(p,l,ls,k)*(tn(n)-tn(n+1))+rqhs(p,l,ls,n)-rqhs(p,l,ls,n+1)
                                                                                                                                   -sum((pp,m,ms)$(ord(pp)<=nump and mms(pp,m,ms) and sqstci(pp,m)>ord(k)),q(p,l,ls,pp,m,ms,k))=e=0;
energyea4(p,m,ms,n,k)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)=sqstci(p,m) and ord(k)=ord(n)-1)                   ..   rqcs(p,m,ms,n)=e=fmsk(p,m,ms,k)*(tn(n)-tci(p,m));
energyea5(p,m,n)$(ord(p)<=nump and cpm(p,m) and ord(n)=1)                                                                      ..   sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n))=e=fm(p,m)*(tn(n)-tce(p,m));
energyea6(p,m,ms,k,n)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)=ord(k) and sqstci(p,m)>ord(k))                     ..   fmsk(p,m,ms,k)*(tn(n)-tn(n+1))+rqcs(p,m,ms,n+1)-rqcs(p,m,ms,n)
                                                                                                                                   -sum((pp,l,ls)$(ord(pp)<=nump and lls(pp,l,ls) and sqsthi(pp,l)<=ord(k)),q(pp,l,ls,p,m,ms,k))=e=0;
energyea7(p,l,ls,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and ord(n)<=NL)            ..   rqhs(p,l,ls,n)=l=MRLn(p,l,n)*(1-olsn(p,l,ls,n));
energyea8(p,m,ms,n)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m))                           ..   rqcs(p,m,ms,n)=l=MRMn(p,m,n)*(1-omsn(p,m,ms,n));

energyeb1(p,l,ls,pp,m,ms,k,n)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)=ord(n))      .. q(p,l,ls,pp,m,ms,k)=l=(thi(p,l)-tn(n+1))*flsk(p,l,ls,k);
energyeb2(p,l,ls,pp,m,ms,k,n)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)=ord(n))      .. q(p,l,ls,pp,m,ms,k)=l=(tn(n)-tci(pp,m))*fmsk(pp,m,ms,k);
energyeb3(p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)=ord(n))      .. q(p,l,ls,p,m,ms,k)=l=(thi(p,l)-tn(n+1))*flsk(p,l,ls,k);
energyeb4(p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)=ord(n))       .. q(p,l,ls,p,m,ms,k)=l=(tn(n)-tci(p,m))*fmsk(p,m,ms,k);
energyeb5(p,l,ls,k,n)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(n)>sqsthi(p,l) and (ord(n)-1)=ord(k) and ord(n)<NL)  ..   rqhs(p,l,ls,n)=l=flsk(p,l,ls,k)*(thi(p,l)-tn(n));
energyeb6(p,m,ms,n,k)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and ord(n)<sqstci(p,m) and ord(k)=ord(n) and ord(n)>1)       ..   rqcs(p,m,ms,n)=l=fmsk(p,m,ms,k)*(tn(n)-tci(p,m));

energyec1(p,l)$(ord(p)<=nump and hpl(p,l))                                      ..   sum((ls,pp,m,ms,k)$(ord(pp)<=nump and lls(p,l,ls) and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),q(p,l,ls,pp,m,ms,k))
                                                                                    +sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,p,m,ms,k))=e=HL(p,l);
energyec2(p,m)$(ord(p)<=nump and cpm(p,m))                                      ..   sum((pp,l,ls,ms,k)$(ord(pp)<=nump and mms(p,m,ms) and hpl(pp,l) and lls(pp,l,ls) and ord(k)>=sqsthi(pp,l) and ord(k)<sqstci(p,m)),q(pp,l,ls,p,m,ms,k))
                                                                                    +sum((l,ls,ms,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k))=e=CL(p,m);

*logical constrains*************************************************************
logicalea1(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))    .. q(p,l,ls,pp,m,ms,k)-Uk(p,l,pp,m,k)*z(p,l,ls,pp,m,ms,k)=l=0;
logicalea2(p,l,ls,p,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m))  .. q(p,l,ls,p,m,ms,k)-Uk(p,l,p,m,k)*z(p,l,ls,p,m,ms,k)=l=0;
logicalea3(p,l,ls,p,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m))   .. q(p,l,ls,p,m,ms,k)-Uk(p,l,p,m,k)*z(p,l,ls,p,m,ms,k)=l=0;
logicalea4(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))    .. z(p,l,ls,pp,m,ms,k)=l=zflsk(p,l,ls,k);
logicalea5(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))    .. z(p,l,ls,pp,m,ms,k)=l=zfmsk(pp,m,ms,k);

*b1 b3 only one heat transfer in each temperature interval
*b2 b4 at least one heat transfer for each process stream
*b7 at most (exs) heat transfer for each process stream substream pair
*b5-b6 constraints at k=1 and k=NK
logicaleb1(p,l,ls,k)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k) and ord(k)<=NK)                                 .. sum((pp,m,ms)$(ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)<sqstci(pp,m)),z(p,l,ls,pp,m,ms,k))+sum((m,ms)$(cum(p,m) and mms(p,m,ms) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),z(p,l,ls,p,m,ms,k))=l=1;
logicaleb2(p,l)$(ord(p)<=nump and hpl(p,l))                                                                                             .. sum((ls,pp,m,ms,k)$(ord(pp)<=nump and lls(p,l,ls) and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),z(p,l,ls,pp,m,ms,k))
                                                                                                                                          +sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),z(p,l,ls,p,m,ms,k))=g=1;
logicaleb3(p,m,ms,k)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and sqstci(p,m)>ord(k))                                                 .. sum((pp,l,ls)$(ord(pp)<=nump and hpl(pp,l) and lls(pp,l,ls) and ord(k)>=sqsthi(pp,l)),z(pp,l,ls,p,m,ms,k))+sum((l,ls)$(hul(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),z(p,l,ls,p,m,ms,k))=l=1;
logicaleb4(p,m)$(ord(p)<=nump and cpm(p,m))                                                                                             .. sum((ms,pp,l,ls,k)$(ord(pp)<=nump and mms(p,m,ms) and hpl(pp,l) and lls(pp,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(pp,l)),z(pp,l,ls,p,m,ms,k))
                                                                                                                                          +sum((ms,l,ls,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),z(p,l,ls,p,m,ms,k))=g=1;
logicaleb5(p,l,ls,p,m,ms,k,lss,pp,mm,mss)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and lls(p,l,ls) and mms(p,m,ms) and lls(p,l,lss) and mms(pp,mm,mss) and cpm(pp,mm) and ord(k)=NK)
                                                                                                                                        .. z(p,l,lss,pp,mm,mss,k)=l=1-z(p,l,ls,p,m,ms,k);
logicaleb6(p,l,ls,p,m,ms,k,mss,pp,ll,lss)$(ord(p)<=nump and ord(pp)<=nump and cpm(p,m) and hul(p,l) and thi(p,l)=Tmax and lls(p,l,ls) and mms(p,m,ms) and mms(p,m,mss) and lls(pp,ll,lss) and hpl(pp,ll) and ord(k)=1)
                                                                                                                                        .. z(pp,ll,lss,p,m,mss,k)=l=1-z(p,l,ls,p,m,ms,k);
logicaleb7(p,l,ls,pp,m,ms)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms))                 .. sum(k$(ord(k)<sqstci(pp,m) and ord(k)>=sqsthi(p,l)),zz(p,l,ls,pp,m,ms,k))=l=exs;

*c1-c2 at most one heat transfer for each pair at each temperature interval
*c3 at most (exs2) for each pair at all tempeature intervals
logicalec1(p,l,pp,m,k)$((pnls(p)>1 or pnms(p)>1) and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))        .. sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),z(p,l,ls,pp,m,ms,k))=l=1;
logicalec2(p,l,pp,m,k)$((pnls(p)>1 or pnms(p)>1) and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))        .. sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),zz(p,l,ls,pp,m,ms,k))=l=1;
logicalec3(p,l,pp,m)$((pnls(p)>1 or pnms(p)>1) and ord(p)<=nump and hpl(p,l) and cpm(pp,m))                                                                            .. sum((ls,ms,k)$(lls(p,l,ls) and mms(pp,m,ms) and ord(k)<sqstci(pp,m) and ord(k)>=sqsthi(p,l)),zz(p,l,ls,pp,m,ms,k))=l=exs2;

*ensure utility consumption for specific streams
logicaled1(p,m)$(ord(p)<=nump and cpm(p,m) and HUpm(p,m)>0)                     .. sum((ms,l,ls,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),z(p,l,ls,p,m,ms,k))=g=1;
logicaled2(p,l)$(ord(p)<=nump and hpl(p,l) and CUpl(p,l)>0)                     .. sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)>=sqstce(p,m) and ord(k)<sqstci(p,m)),z(p,l,ls,p,m,ms,k))=g=1;
logicaled3(p,m)$(ord(p)<=nump and cpm(p,m) and HUpm(p,m)>0)                     .. sum((ms,l,ls,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),q(p,l,ls,p,m,ms,k))=g=HUpm(p,m);
logicaled4(p,l)$(ord(p)<=nump and hpl(p,l) and CUpl(p,l)>0)                     .. sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqstce(p,m) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k))=g=CUpl(p,l);
logicaled5(p,l)$(ord(p)<=nump and hpl(p,l) and xpl(p,l)=1)                      .. sum((ls,pp,m,ms,k)$(ord(pp)<=nump and lls(p,l,ls) and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),z(p,l,ls,pp,m,ms,k))
                                                                                   +2*sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),z(p,l,ls,p,m,ms,k))=g=2;
logicaled6(p,m)$(ord(p)<=nump and cpm(p,m) and xpm(p,m)=1)                      .. sum((ms,pp,l,ls,k)$(ord(pp)<=nump and mms(p,m,ms) and hpl(pp,l) and lls(pp,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(pp,l)),z(pp,l,ls,p,m,ms,k))
                                                                                   +2*sum((ms,l,ls,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),z(p,l,ls,p,m,ms,k))=g=2;
logicaled7(p,l)$(ord(p)<=nump and hpl(p,l) and xpl(p,l)=1)                      .. sum((ls,pp,m,ms,k)$(ord(pp)<=nump and lls(p,l,ls) and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz(p,l,ls,pp,m,ms,k))
                                                                                   +2*sum((ls,m,ms,k)$(lls(p,l,ls) and cum(p,m) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),z(p,l,ls,p,m,ms,k))=g=2;
logicaled8(p,m)$(ord(p)<=nump and cpm(p,m) and xpm(p,m)=1)                      .. sum((ms,pp,l,ls,k)$(ord(pp)<=nump and mms(p,m,ms) and hpl(pp,l) and lls(pp,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(pp,l)),zz(pp,l,ls,p,m,ms,k))
                                                                                   +2*sum((ms,l,ls,k)$(mms(p,m,ms) and hul(p,l) and lls(p,l,ls) and ord(k)<sqstci(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l)),z(p,l,ls,p,m,ms,k))=g=2;

*heat exchanger counting********************************************************
countingea1(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)=sqsthi(p,l) and ord(k)<sqstci(pp,m))                                    ..    zz(p,l,ls,pp,m,ms,k)=e=z(p,l,ls,pp,m,ms,k);
countingea2(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(pp,m))                                    ..    zz(p,l,ls,pp,m,ms,k)=l=z(p,l,ls,pp,m,ms,k);
countingea3(p,l,ls,pp,m,ms,k,n)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k))                ..    zz(p,l,ls,pp,m,ms,k)=g=z(p,l,ls,pp,m,ms,k)-1*z(p,l,ls,pp,m,ms,k-1);
countingea4(p,l,ls,pp,m,ms,k,n)$(pnls(p)>1 and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k))  ..    zz(p,l,ls,pp,m,ms,k)=g=ilsn(p,l,ls,n)+z(p,l,ls,pp,m,ms,k)-1;
countingea5(p,l,ls,pp,m,ms,k,n)$(pnms(pp)>1 and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)) ..    zz(p,l,ls,pp,m,ms,k)=g=imsn(pp,m,ms,n)+z(p,l,ls,pp,m,ms,k)-1;
countingea6(p,l,ls,pp,m,ms,k,n)$(pnls(p)>1 and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k))  ..    zz(p,l,ls,pp,m,ms,k)=g=olsn(p,l,ls,n)+z(p,l,ls,pp,m,ms,k)-1;
countingea7(p,l,ls,pp,m,ms,k,n)$(pnms(pp)>1 and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)) ..    zz(p,l,ls,pp,m,ms,k)=g=omsn(pp,m,ms,n)+z(p,l,ls,pp,m,ms,k)-1;
countingea8(p,l,ls,p,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)=NK)                                                                   ..    zzc(p,l)=g=z(p,l,ls,p,m,ms,k);
countingea9(p,l,ls,p,m,ms,k)$(ord(p)<=nump and cpm(p,m) and hul(p,l) and lls(p,l,ls) and mms(p,m,ms) and ord(k)=1)                                                                    ..    zzh(p,m)=g=z(p,l,ls,p,m,ms,k);

*heat load counting*************************************************************
qcountingea1(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))                ..    zzz(p,l,ls,pp,m,ms,k)=e=sum(kk$(ord(kk)<=ord(k)),zz(p,l,ls,pp,m,ms,kk));
qcountingea2(p,l,ls,pp,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)) ..    zzz(p,l,ls,pp,m,ms,k)-ord(ex)-exs*x(p,l,ls,pp,m,ms,k,ex)=l=0;
qcountingea3(p,l,ls,pp,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)) ..    zzz(p,l,ls,pp,m,ms,k)-ord(ex)+exs*x(p,l,ls,pp,m,ms,k,ex)=g=0;
qcountingea4(p,l,ls,pp,m,ms)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms))                                                                  ..    sum((k,ex)$(ex2(ex) and ord(k)<=NK),x(p,l,ls,pp,m,ms,k,ex))=e=NK*exs-sum(k$(ord(k)<=NK),z(p,l,ls,pp,m,ms,k));
qcountingea5(p,l,ls,pp,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)) ..    1-x(p,l,ls,pp,m,ms,k,ex)=l=z(p,l,ls,pp,m,ms,k);
qcountingea6(p,l,ls,pp,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)<=NK)                                  ..    qq(p,l,ls,pp,m,ms,k,ex)-q(p,l,ls,pp,m,ms,k)-Uk(p,l,pp,m,k)*x(p,l,ls,pp,m,ms,k,ex)=l=0;
qcountingea7(p,l,ls,pp,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)<=NK)                                  ..    qq(p,l,ls,pp,m,ms,k,ex)-q(p,l,ls,pp,m,ms,k)+Uk(p,l,pp,m,k)*x(p,l,ls,pp,m,ms,k,ex)=g=0;
qcountingea8(p,l,ls,pp,m,ms,k,ex)$(ex2(ex) and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)<=NK)                                  ..    qq(p,l,ls,pp,m,ms,k,ex)-Uk(p,l,pp,m,k)*(1-x(p,l,ls,pp,m,ms,k,ex))=l=0;

*process streams transporting***************************************************
Binary variables
pl(p,l,pp)
pm(pp,m,p)

plsk(p,l,ls,k,pp)
pmsk(pp,m,ms,k,p)
xplk(p,l,ls,k,pp)
xpmk(pp,m,ms,k,p)
xlmk(p,l,ls,pp,m,ms,k)

;

transportinga1(p,l,ls,k,pp)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(pp)<=nump and ord(p)<>ord(pp) and ord(k)>=sqsthi(p,l) and ord(k)<=NK)
                                                                                                                .. pl(p,l,pp)=g=plsk(p,l,ls,k,pp);
transportinga2(p,l,ls,k)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<=NK)     .. sum(pp$(ord(pp)<=nump and ord(p)<>ord(pp)),plsk(p,l,ls,k,pp))=l=1;
transportinga3(p,l)$(ord(p)<=nump and hpl(p,l))                                                                 .. sum(pp$(ord(pp)<=nump and ord(p)<>ord(pp)),pl(p,l,pp))=l=1;
transportinga4(p,l,ls,k,pp)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(pp)<=nump and ord(p)<>ord(pp) and ord(k)>=sqsthi(p,l) and ord(k)<=NK)
                                                                                                                .. plsk(p,l,ls,k,pp)-plsk(p,l,ls,k-1,pp)-xplk(p,l,ls,k,pp)=l=0;
transportinga5(p,l,ls,k,pp)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(pp)<=nump and ord(p)<>ord(pp) and ord(k)>=sqsthi(p,l) and ord(k)<=NK)
                                                                                                                .. plsk(p,l,ls,k,pp)-plsk(p,l,ls,k-1,pp)+xplk(p,l,ls,k,pp)=g=0;
transportinga6(p,l,ls,pp)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(pp)<=nump and ord(p)<>ord(pp))     .. sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<=NK),xplk(p,l,ls,k,pp))=l=2;

transportingb1(pp,m,ms,k,p)$(ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(p)<=nump and ord(p)<>ord(pp) and ord(k)<sqstci(pp,m))
                                                                                                                .. pm(pp,m,p)=g=pmsk(pp,m,ms,k,p);
transportingb2(pp,m,ms,k)$(ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)<sqstci(pp,m))                .. sum(p$(ord(p)<=nump and ord(p)<>ord(pp)),pmsk(pp,m,ms,k,p))=l=1;
transportingb3(pp,m)$(ord(pp)<=nump and cpm(pp,m))                                                              .. sum(p$(ord(p)<=nump and ord(p)<>ord(pp)),pm(pp,m,p))=l=1;
transportingb4(pp,m,ms,k,p)$(ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(p)<=nump and ord(p)<>ord(pp) and ord(k)<sqstci(pp,m))
                                                                                                                .. pmsk(pp,m,ms,k,p)-pmsk(pp,m,ms,k+1,p)-xpmk(pp,m,ms,k,p)=l=0;
transportingb5(pp,m,ms,k,p)$(ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(p)<=nump and ord(p)<>ord(pp) and ord(k)<sqstci(pp,m))
                                                                                                                .. pmsk(pp,m,ms,k,p)-pmsk(pp,m,ms,k+1,p)+xpmk(pp,m,ms,k,p)=g=0;
transportingb6(pp,m,ms,p)$(ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(p)<=nump and ord(p)<>ord(pp))   .. sum(k$(ord(k)<sqstci(pp,m)),xpmk(pp,m,ms,k,p))=l=2;


transportingc1(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))
                                                                                                                .. z(p,l,ls,pp,m,ms,k)=l=plsk(p,l,ls,k,pp)+pmsk(pp,m,ms,k,p)+xlmk(p,l,ls,pp,m,ms,k);
transportingc2(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))
                                                                                                                .. z(p,l,ls,pp,m,ms,k)=l=plsk(p,l,ls,k,pp)+pmsk(pp,m,ms,k,p)+sum(ppp$(ord(ppp)<=nump and ord(ppp)<>ord(p) and ord(ppp)<>ord(pp)),plsk(p,l,ls,k,ppp));
transportingc3(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))
                                                                                                                .. z(p,l,ls,pp,m,ms,k)=l=plsk(p,l,ls,k,pp)+pmsk(pp,m,ms,k,p)+sum(ppp$(ord(ppp)<=nump and ord(ppp)<>ord(p) and ord(ppp)<>ord(pp)),pmsk(pp,m,ms,k,ppp));
transportingc4(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))
                                                                                                                .. xlmk(p,l,ls,pp,m,ms,k)=l=z(p,l,ls,pp,m,ms,k);
transportingc5(p,l,ls,pp,m,ms,k,ppp)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(ppp)<=nump and ord(ppp)<>ord(p) and ord(ppp)<>ord(pp))
                                                                                                                .. plsk(p,l,ls,k,ppp)-pmsk(pp,m,ms,k,ppp)=g=xlmk(p,l,ls,pp,m,ms,k)-1;
transportingc6(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m))
                                                                                                                .. plsk(p,l,ls,k,pp)+pmsk(pp,m,ms,k,p)=l=2-z(p,l,ls,pp,m,ms,k)-xlmk(p,l,ls,pp,m,ms,k);

transportingd1(p,l,ls,k,lss,pp)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and lls(p,l,lss) and ord(pp)<=nump and ord(p)<>ord(pp) and ord(k)>=sqsthi(p,l) and ord(k)<=NK and ord(ls)<>ord(lss))
                                                                                                                .. plsk(p,l,ls,k,pp)=e=plsk(p,l,lss,k,pp);
*transportingd1(p,l,ls,k,pp)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(pp)<=nump and ord(p)<>ord(pp) and ord(k)>=sqsthi(p,l) and ord(k)<=NK)
*                                                                                                                .. sum(lss$lls(p,l,lss),plsk(p,l,lss,k,pp))=g=pnls(p)*plsk(p,l,ls,k,pp);
transportingd2(p,l,k)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and sqsthi(p,l)<=ord(k) and ord(k)<=NK)          ..   sum(ls$lls(p,l,ls),zflsk(p,l,ls,k))-(pnls(p)-1)*xzflsk(p,l,k)=l=1;

transportingd3(p,l,ls,k,pp,n)$(pnls(p)>1 and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(pp)<=nump and ord(p)<>ord(pp) and ord(n)>sqsthi(p,l) and ord(n)<NL and ord(n)=ord(k))
                                                                                                                .. rqhs(p,l,ls,n)=l=MRLn(p,l,n)*(2-xplk(p,l,ls,k,pp)-xzflsk(p,l,k));
transportingd4(pp,m,ms,k,mss,p)$(ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and mms(pp,m,mss) and ord(p)<=nump and ord(p)<>ord(pp) and ord(k)<sqstci(pp,m) and ord(ms)<>ord(mss))
                                                                                                                .. pmsk(pp,m,ms,k,p)=e=pmsk(pp,m,mss,k,p);
*transportingd4(pp,m,ms,k,p)$(ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(p)<=nump and ord(p)<>ord(pp) and ord(k)<sqstci(pp,m))
*                                                                                                                .. sum(mss$mms(pp,m,mss),pmsk(pp,m,mss,k,p))=g=pnms(pp)*pmsk(pp,m,ms,k,p);
transportingd5(p,m,k)$(pnms(p)>1 and ord(p)<=nump and cpm(p,m) and sqstci(p,m)>ord(k))                          .. sum(ms$mms(p,m,ms),zfmsk(p,m,ms,k))-(pnms(p)-1)*xzfmsk(p,m,k)=l=1;
transportingd6(pp,m,ms,k,p,n)$(pnms(p)>1 and ord(pp)<=nump and cpm(pp,m) and mms(p,m,ms) and ord(p)<=nump and ord(p)<>ord(pp) and ord(n)<sqstci(pp,m) and ord(n)>1 and ord(n)=(ord(k)+1))
                                                                                                                .. rqcs(pp,m,ms,n)=l=MRMn(pp,m,n)*(2-xpmk(pp,m,ms,k,p)-xzfmsk(pp,m,k));

transportinge1(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l) and (cpm(p,m) or cum(p,m)) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m))
                                                                                                                .. z(p,l,ls,p,m,ms,k)=l=1-plsk(p,l,ls,k,pp);
transportinge2(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and (hpl(pp,l) or hul(pp,l)) and cpm(pp,m) and lls(pp,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(pp,l) and ord(k)<sqstci(pp,m))
                                                                                                                .. z(pp,l,ls,pp,m,ms,k)=l=1-pmsk(pp,m,ms,k,p);

*object*************************************************************************
hue1     ..   sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k))=l=sum(p$(ord(p)<=nump),MHUp(p));
hue2     ..   sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k))=g=max(MHU,sum((p,m),HUpm(p,m)),(MHU+sum((p,l),CUpl(p,l))-MCU));
hue      ..   hu=e=sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k));

cue1     ..   sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,p,m,ms,k))=l=sum(p$(ord(p)<=nump),MCUp(p));
cue2     ..   sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,p,m,ms,k))=g=max(MCU,sum((p,l),CUpl(p,l)),(MCU+sum((p,m),HUpm(p,m))-MHU));
cue      ..   cu=e=sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,p,m,ms,k));

huce     ..   huc=e=sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k)*chu(p,l));
cuce     ..   cuc=e=sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,p,m,ms,k)*ccu(p,m));

numbere1  ..  sum((p,l,ls,pp,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz(p,l,ls,pp,m,ms,k))
                      +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,p,m,ms,k))+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))
                      +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,p,m,ms,k))+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))=g=nums;

numbere2  ..  sum((p,l,ls,pp,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz(p,l,ls,pp,m,ms,k))
                      +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,p,m,ms,k))+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))
                      +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,p,m,ms,k))+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))=l=nums*2;

numbere  ..   number=e=sum((p,l,ls,pp,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz(p,l,ls,pp,m,ms,k))
                      +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,p,m,ms,k))+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))
                      +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,p,m,ms,k))+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l));


*Chen
**gammaex<>1 and exs>1
tace..
tac=e=
 AF*sum((p,l,ls,pp,m,ms,ex)$(ex2(ex) and ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms)),betaex*(((sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),qq(p,l,ls,pp,m,ms,k,ex)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3))))+1e-6)**gammaex))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(((sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)))+1e-6)**gammac))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(((q(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)))+1e-6)**gammac))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)), betah*(((sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)))+1e-6)**gammah))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(((q(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)))+1e-6)**gammah))
*fixed cost for heat exchangers, heaters, and coolers
+(sum((p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz(p,l,ls,pp,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,p,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,p,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))*alphac)*AF
*utility cost
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k)*chu(p,l))
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,p,m,ms,k)*ccu(p,m))

;
**gammaex=1 and exs>1
tace2..
tac=e=
 AF*sum((p,l,ls,pp,m,ms,k,n)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),betaex*(q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(q(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(q(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
*fixed cost for heat exchangers, heaters, and coolers
+(sum((p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz(p,l,ls,pp,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,p,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,p,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))*alphac)*AF
*utility cost
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k)*chu(p,l))
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,p,m,ms,k)*ccu(p,m))

;
**gammaex<>1 and exs=1
tace3..
tac=e=
 AF*sum((p,l,ls,pp,m,ms,k,n)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),betaex*(((q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))+1e-6)**gammaex))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(((sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)))+1e-6)**gammac))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(((q(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)))+1e-6)**gammac))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)), betah*(((sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)))+1e-6)**gammah))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(((q(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)))+1e-6)**gammah))
*fixed cost for heat exchangers, heaters, and coolers
+(sum((p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz(p,l,ls,pp,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,p,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,p,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))*alphac)*AF
*utility cost
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k)*chu(p,l))
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,p,m,ms,k)*ccu(p,m))

;

**gammaex=1 and exs=1
tace4..
tac=e=
1e-6*(
 AF*sum((p,l,ls,pp,m,ms,k,n)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),betaex*(q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(q(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(q(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(p,m,ms,n)/(fmsk(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(p,m,ms,n+1)/(fmsk(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
*fixed cost for heat exchangers, heaters, and coolers
+(sum((p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz(p,l,ls,pp,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z(p,l,ls,p,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z(p,l,ls,p,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc(p,l))*alphac)*AF
*utility cost
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),q(p,l,ls,p,m,ms,k)*chu(p,l))
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and lls(p,l,ls) and mms(p,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),q(p,l,ls,p,m,ms,k)*ccu(p,m))

*piping
+sum((p,l,pp)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l)),
2*pl(p,l,pp)*pipingcostl(p,l,pp))
+sum((pp,m,p)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and cpm(pp,m)),
2*pm(pp,m,p)*pipingcostm(pp,m,p))

*pumping
+AF*pumpa*nums
*******hot streams**************************************************************
+sum((p,l)$(ord(p)<=nump and hpl(p,l)),
*******operation cost
Pe*Hy*0.001*fl(p,l)/cph(p,l)/rhoh(p,l)/eta*(
*******pressure drop by heat exchangers
sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),z(p,l,ls,pp,m,ms,k)*KS(p,l)/(flsk(p,l,ls,k)+1e-12)*
(q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
*******pressure drop by cooler (final stage)
+sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
*******pressure drop by cooler (not final stage)
+sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),z(p,l,ls,pp,m,ms,k)*KS(p,l)/(flsk(p,l,ls,k)+1e-12)*
q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
*******pressure drop by transportation between plants
+sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
2*pl(p,l,pp)*dpl(p,l,pp)))
*******capital cost
+AF*pumpb*((fl(p,l)/cph(p,l)/rhoh(p,l)*(
*******pressure drop by heat exchangers
sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),z(p,l,ls,pp,m,ms,k)*KS(p,l)/(flsk(p,l,ls,k)+1e-12)*
(q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
*******pressure drop by cooler (final stage)
+sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
*******pressure drop by cooler (not final stage)
+sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),z(p,l,ls,pp,m,ms,k)*KS(p,l)/(flsk(p,l,ls,k)+1e-12)*
q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
*******pressure drop by transportation between plants
+sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
2*pl(p,l,pp)*dpl(p,l,pp))
)+1e-12)**pumpc))

*******cold streams*************************************************************
+sum((pp,m)$(ord(pp)<=nump and cpm(pp,m)),
*******operation cost
Pe*Hy*0.001*fm(pp,m)/cpc(pp,m)/rhoc(pp,m)/eta*(
*******pressure drop by heat exchangers
sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),z(p,l,ls,pp,m,ms,k)*KT(pp,m)/(fmsk(pp,m,ms,k)+1e-12)*
(q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
*******pressure drop by cooler (final stage)
+sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
*******pressure drop by cooler (not final stage)
+sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),z(p,l,ls,pp,m,ms,k)*KT(pp,m)/(fmsk(pp,m,ms,k)+1e-12)*
q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
*******pressure drop by transportation between plants
+sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
2*pm(pp,m,p)*dpm(pp,m,p)))
*******capital cost
+AF*pumpb*((fm(pp,m)/cpc(pp,m)/rhoc(pp,m)*(
*******pressure drop by heat exchangers
sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),z(p,l,ls,pp,m,ms,k)*KT(pp,m)/(fmsk(pp,m,ms,k)+1e-12)*
(q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+rqhs(p,l,ls,n)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6) + EMAT+rqhs(p,l,ls,n+1)/(flsk(p,l,ls,k)+1e-6)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
*******pressure drop by cooler (final stage)
+sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
*******pressure drop by cooler (not final stage)
+sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),z(p,l,ls,pp,m,ms,k)*KT(pp,m)/(fmsk(pp,m,ms,k)+1e-12)*
q(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs(pp,m,ms,n)/(fmsk(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs(pp,m,ms,n+1)/(fmsk(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
*******pressure drop by transportation between plants
+sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
2*pm(pp,m,p)*dpm(pp,m,p))
)+1e-12)**pumpc))
)
$ontext
$offtext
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
*residual energy for streams of plants******************************************
rqhs.lo(p,l,ls,n)$(ord(p)<=nump)=0;
rqhs.up(p,l,ls,n)$(ord(p)<=nump)=MRLn(p,l,n);
rqcs.lo(p,m,ms,n)$(ord(p)<=nump)=0;
rqcs.up(p,m,ms,n)$(ord(p)<=nump)=MRMn(p,m,n);
*residual energy for intermediate fluids****************************************
q.lo(p,l,ls,pp,m,ms,k)=0;
q.up(p,l,ls,pp,m,ms,k)=Uk(p,l,pp,m,k);
qq.lo(p,l,ls,pp,m,ms,k,ex)=0;
qq.up(p,l,ls,pp,m,ms,k,ex)=Uk(p,l,pp,m,k);
zzz.lo(p,l,ls,pp,m,ms,k)=0;
zzz.up(p,l,ls,pp,m,ms,k)=exs;
hu.lo=max(MHU,sum((p,m),HUpm(p,m)),(MHU+sum((p,l),CUpl(p,l))-MCU));
cu.lo=max(MCU,sum((p,l),CUpl(p,l)),(MCU+sum((p,m),HUpm(p,m))-MHU));
hu.up=sum(p$(ord(p)<=nump),MHUp(p));
cu.up=sum(p$(ord(p)<=nump),MCUp(p));
huc.lo=0;
cuc.lo=0;
number.lo=nums;
number.up=nums*2;
tac.lo=0;
*bounds*************************************************************************

*initial value******************************************************************
*flsk.l(p,l,ls,k)$(hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k) or ord(k)<=NK and ord(ls)=1)=fl(p,l);
*fmsk.l(p,m,ms,k)$(cpm(p,m) and mms(p,m,ms) and sqstci(p,m)>ord(k) and ord(ms)=1)=fm(p,m);
*initial value******************************************************************
$ontext
$offtext

*fixed variables****************************************************************
*fixed variables for substreams of plants***************************************
flsk.fx(p,l,ls,k)$(sqsthi(p,l)>ord(k) or ord(k)>NK)=0;
flsk.fx(p,l,ls,k)$(not lls(p,l,ls) or hul(p,l))=0;
fmsk.fx(p,m,ms,k)$(sqstci(p,m)<=ord(k))=0;
fmsk.fx(p,m,ms,k)$(not mms(p,m,ms) or cum(p,m))=0;

zflsk.fx(p,l,ls,k)$(sqsthi(p,l)>ord(k) or ord(k)>NK)=0;
zflsk.fx(p,l,ls,k)$(not lls(p,l,ls) or hul(p,l))=0;
zfmsk.fx(p,m,ms,k)$(sqstci(p,m)<=ord(k))=0;
zfmsk.fx(p,m,ms,k)$(not mms(p,m,ms) or cum(p,m))=0;

zflsk.fx(p,l,ls,k)$(hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k) or ord(k)<=NK and ord(ls)=1)=1;
zfmsk.fx(p,m,ms,k)$(cpm(p,m) and mms(p,m,ms) and sqstci(p,m)>ord(k) and ord(ms)=1)=1;

xzflsk.fx(p,l,k)$(sqsthi(p,l)>ord(k) or ord(k)>NK)=0;
xzflsk.fx(p,l,k)$(hul(p,l))=0;
xzfmsk.fx(p,m,k)$(sqstci(p,m)<=ord(k))=0;
xzfmsk.fx(p,m,k)$(cum(p,m))=0;
*fixed variables for mass flow between substreams plants************************
flr.fx(p,l,lss,ls,n)$(sqsthi(p,l)>=ord(n) or ord(n)>=NL)=0;
flr.fx(p,l,lss,ls,n)$(not lls(p,l,ls) or not lls(p,l,lss) or ord(lss)=ord(ls) or hul(p,l))=0;
*fixed variables for mass flow between substreams plants************************
fmr.fx(p,m,mss,ms,n)$(sqstci(p,m)<=ord(n) or ord(n)=1)=0;
fmr.fx(p,m,mss,ms,n)$(not mms(p,m,ms) or not mms(p,m,mss) or ord(mss)=ord(ms) or cum(p,m))=0;
*fixed variables for binary variables*******************************************
ilsn.fx(p,l,ls,n)$(not lls(p,l,ls) or hul(p,l))=0;
ilsn.fx(p,l,ls,n)$(ord(n)<=sqsthi(p,l) or ord(n)>=NL)=0;
olsn.fx(p,l,ls,n)$(not lls(p,l,ls) or hul(p,l))=0;
olsn.fx(p,l,ls,n)$(ord(n)<=sqsthi(p,l) or ord(n)>=NL)=0;

imsn.fx(p,m,ms,n)$(not mms(p,m,ms) or cum(p,m))=0;
imsn.fx(p,m,ms,n)$(ord(n)>=sqstci(p,m) or ord(n)=1)=0;
omsn.fx(p,m,ms,n)$(not mms(p,m,ms) or cum(p,m))=0;
omsn.fx(p,m,ms,n)$(ord(n)>=sqstci(p,m) or ord(n)=1)=0;
*fixed variables for residual energy of substreams of plants********************
rqhs.fx(p,l,ls,n)$(ord(n)>NL or ord(n)<sqsthi(p,l))=0;
rqhs.fx(p,l,ls,n)$(not lls(p,l,ls) or hul(p,l))=0;
*fixed variables for residual energy of substreams of plants********************
rqcs.fx(p,m,ms,n)$(ord(n)>sqstci(p,m))=0;
rqcs.fx(p,m,ms,n)$(not mms(p,m,ms) or cum(p,m))=0;
*fixed variables for heat load**************************************************
q.fx(p,l,ls,pp,m,ms,k)$(not lls(p,l,ls) or not mms(pp,m,ms))=0;
q.fx(p,l,ls,pp,m,ms,k)$(sqsthi(p,l)>ord(k) or sqstci(pp,m)<=ord(k))=0;
q.fx(p,l,ls,pp,m,ms,k)$(hul(p,l) and cum(pp,m))=0;
q.fx(p,l,ls,pp,m,ms,k)$(hul(p,l) and (sqsthi(p,l)>ord(k) or ord(k)>=sqsthe(p,l)))=0;
q.fx(p,l,ls,pp,m,ms,k)$(cum(pp,m) and (sqstci(pp,m)<=ord(k) or ord(k)<sqstce(pp,m)))=0;
q.fx(p,l,ls,pp,m,ms,k)$(ord(p)<>ord(pp) and hul(p,l) and cpm(pp,m))=0;
q.fx(p,l,ls,pp,m,ms,k)$(ord(p)<>ord(pp) and hpl(p,l) and cum(pp,m))=0;

qq.fx(p,l,ls,pp,m,ms,k,ex)$(not lls(p,l,ls) or not mms(pp,m,ms))=0;
qq.fx(p,l,ls,pp,m,ms,k,ex)$(sqsthi(p,l)>ord(k) or sqstci(pp,m)<=ord(k))=0;
qq.fx(p,l,ls,pp,m,ms,k,ex)$(hul(p,l) or cum(pp,m))=0;
qq.fx(p,l,ls,pp,m,ms,k,ex)$(not ex2(ex))=0;
*fixed variables for binary variables*******************************************
z.fx(p,l,ls,pp,m,ms,k)$(not lls(p,l,ls) or not mms(pp,m,ms))=0;
z.fx(p,l,ls,pp,m,ms,k)$(sqsthi(p,l)>ord(k) or sqstci(pp,m)<=ord(k))=0;
z.fx(p,l,ls,pp,m,ms,k)$(hul(p,l) and cum(pp,m))=0;
z.fx(p,l,ls,pp,m,ms,k)$(hul(p,l) and (sqsthi(p,l)>ord(k) or ord(k)>=sqsthe(p,l)))=0;
z.fx(p,l,ls,pp,m,ms,k)$(cum(pp,m) and (sqstci(pp,m)<=ord(k) or ord(k)<sqstce(pp,m)))=0;
z.fx(p,l,ls,pp,m,ms,k)$(ord(p)<>ord(pp) and hul(p,l) and cpm(pp,m))=0;
z.fx(p,l,ls,pp,m,ms,k)$(ord(p)<>ord(pp) and hpl(p,l) and cum(pp,m))=0;

zz.fx(p,l,ls,pp,m,ms,k)$(not lls(p,l,ls) or not mms(pp,m,ms))=0;
zz.fx(p,l,ls,pp,m,ms,k)$(sqsthi(p,l)>ord(k) or sqstci(pp,m)<=ord(k))=0;
zz.fx(p,l,ls,pp,m,ms,k)$(hul(p,l) or cum(pp,m))=0;

x.fx(p,l,ls,pp,m,ms,k,ex)$(not lls(p,l,ls) or not mms(pp,m,ms))=1;
x.fx(p,l,ls,pp,m,ms,k,ex)$(sqsthi(p,l)>ord(k) or sqstci(pp,m)<=ord(k))=1;
x.fx(p,l,ls,pp,m,ms,k,ex)$(hul(p,l) or cum(pp,m))=1;
x.fx(p,l,ls,pp,m,ms,k,ex)$(not ex2(ex))=1;

zzz.fx(p,l,ls,pp,m,ms,k)$(not lls(p,l,ls) or not mms(pp,m,ms))=0;
zzz.fx(p,l,ls,pp,m,ms,k)$(sqsthi(p,l)>ord(k) or sqstci(pp,m)<=ord(k))=0;
zzz.fx(p,l,ls,pp,m,ms,k)$(hul(p,l) or cum(pp,m))=0;

zzc.fx(p,l)$(not hpl(p,l))=0;
zzh.fx(p,m)$(not cpm(p,m))=0;

pl.fx(p,l,pp)$(ord(p)=ord(pp) or hul(p,l) or ord(p)>nump or ord(pp)>nump)=0;
pm.fx(pp,m,p)$(ord(pp)=ord(p) or cum(pp,m) or ord(p)>nump or ord(pp)>nump)=0;
plsk.fx(p,l,ls,k,pp)$(not lls(p,l,ls) or ord(p)=ord(pp) or hul(p,l) or ord(p)>nump or ord(pp)>nump or ord(k)<sqsthi(p,l) or ord(k)>NK)=0;
pmsk.fx(pp,m,ms,k,p)$(not mms(pp,m,ms) or ord(pp)=ord(p) or cum(pp,m) or ord(p)>nump or ord(pp)>nump or ord(k)>=sqstci(pp,m))=0;
xplk.fx(p,l,ls,k,pp)$(not lls(p,l,ls) or ord(p)=ord(pp) or hul(p,l) or ord(p)>nump or ord(pp)>nump or ord(k)<sqsthi(p,l) or ord(k)>NK)=0;
xpmk.fx(pp,m,ms,k,p)$(not mms(pp,m,ms) or ord(pp)=ord(p) or cum(pp,m) or ord(p)>nump or ord(pp)>nump or ord(k)>=sqstci(pp,m))=0;
xlmk.fx(p,l,ls,pp,m,ms,k)$(ord(p)=ord(pp))=0;
xlmk.fx(p,l,ls,pp,m,ms,k)$(not lls(p,l,ls) or not mms(pp,m,ms))=0;
xlmk.fx(p,l,ls,pp,m,ms,k)$(sqsthi(p,l)>ord(k) or sqstci(pp,m)<=ord(k))=0;
xlmk.fx(p,l,ls,pp,m,ms,k)$(hul(p,l) and cum(pp,m))=0;
xlmk.fx(p,l,ls,pp,m,ms,k)$(hul(p,l) and (sqsthi(p,l)>ord(k) or ord(k)>=sqsthe(p,l)))=0;
xlmk.fx(p,l,ls,pp,m,ms,k)$(cum(pp,m) and (sqstci(pp,m)<=ord(k) or ord(k)<sqstce(pp,m)))=0;
xlmk.fx(p,l,ls,pp,m,ms,k)$(ord(p)<>ord(pp) and hul(p,l) and cpm(pp,m))=0;
xlmk.fx(p,l,ls,pp,m,ms,k)$(ord(p)<>ord(pp) and hpl(p,l) and cum(pp,m))=0;

$ontext
$offtext
********************************************************************************
loop((p,l,ls,k)$(ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and pnls(p)=1 and ord(k)>=sqsthi(p,l) and ord(k)<=NK),
     flsk.fx(p,l,ls,k)=fl(p,l);
     zflsk.fx(p,l,ls,k)=1;
     xzflsk.fx(p,l,k)=0;
     flr.fx(p,l,ls,lss,n)=0;
     ilsn.fx(p,l,ls,n)=0;
     olsn.fx(p,l,ls,n)=0;
    );

loop((p,m,ms,k)$(ord(p)<=nump and cpm(p,m) and mms(p,m,ms) and pnms(p)=1 and ord(k)<sqstci(p,m)),
     fmsk.fx(p,m,ms,k)=fm(p,m);
     zfmsk.fx(p,m,ms,k)=1;
     xzfmsk.fx(p,m,k)=0;
     fmr.fx(p,m,ms,mss,n)=0;
     imsn.fx(p,m,ms,n)=0;
     omsn.fx(p,m,ms,n)=0;
    );
********************************************************************************
loop((p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),
     if(Uk(p,l,pp,m,k)=0,
        q.fx(p,l,ls,pp,m,ms,k)=0;
        qq.fx(p,l,ls,pp,m,ms,k,ex)=0;
        z.fx(p,l,ls,pp,m,ms,k)=0;
        zz.fx(p,l,ls,pp,m,ms,k)=0;
        zzz.fx(p,l,ls,pp,m,ms,k)=0;
        x.fx(p,l,ls,pp,m,ms,k,ex)=1;
       );
    );
********************************************************************************

********************************************************************************
if(nex>0,
   number.up=nex;
  );
********************************************************************************
*Assume that all cold process streams are not allowed to exchange heat with hot process stream at k<sqstce
if(cpnk=1,
   q.fx(p,l,ls,pp,m,ms,k)$(cpm(pp,m) and ord(k)<sqstce(pp,m) and hpl(p,l))=0;
   qq.fx(p,l,ls,pp,m,ms,k,ex)$(cpm(pp,m) and ord(k)<sqstce(pp,m) and hpl(p,l))=0;
   z.fx(p,l,ls,pp,m,ms,k)$(cpm(pp,m) and ord(k)<sqstce(pp,m) and hpl(p,l))=0;
   zz.fx(p,l,ls,pp,m,ms,k)$(cpm(pp,m) and ord(k)<sqstce(pp,m) and hpl(p,l))=0;
   x.fx(p,l,ls,pp,m,ms,k,ex)$(cpm(pp,m) and ord(k)<sqstce(pp,m) and hpl(p,l))=1;
   zzz.fx(p,l,ls,pp,m,ms,k)$(cpm(pp,m) and ord(k)<sqstce(pp,m) and hpl(p,l))=0;
   imsn.fx(pp,m,ms,n)$(ord(n)<sqstce(pp,m))=0;
   omsn.fx(pp,m,ms,n)$(ord(n)<sqstce(pp,m))=0;
  );
********************************************************************************

*Assume each plant only exchange one of intermediate fluids
ind=0;
ind2=0;
ind=smax(p,MHUp(p));
ind2=smax(p,MCUp(p));

if(epoif=1,
   loop((p,l,ls,pp,m,ms,k)$(MHUp(p)>=5*MCUp(p) and ord(p)<>ord(pp)),
        q.fx(p,l,ls,pp,m,ms,k)=0;
        qq.fx(p,l,ls,pp,m,ms,k,ex)=0;
        z.fx(p,l,ls,pp,m,ms,k)=0;
        zz.fx(p,l,ls,pp,m,ms,k)=0;
        x.fx(p,l,ls,pp,m,ms,k,ex)=1;
        zzz.fx(p,l,ls,pp,m,ms,k)=0;
       );
   loop((p,l,ls,pp,m,ms,k)$(MCUp(pp)>=5*MHUp(pp) and ord(p)<>ord(pp)),
        q.fx(p,l,ls,pp,m,ms,k)=0;
        qq.fx(p,l,ls,pp,m,ms,k,ex)=0;
        z.fx(p,l,ls,pp,m,ms,k)=0;
        zz.fx(p,l,ls,pp,m,ms,k)=0;
        x.fx(p,l,ls,pp,m,ms,k,ex)=1;
        zzz.fx(p,l,ls,pp,m,ms,k)=0;
       );
  );
********************************************************************************
*Waste heat integration, which means that no heat exchange in each plant.
if(whip=1,
   q.fx(p,l,ls,pp,m,ms,k)$(cpm(pp,m) and hpl(p,l))=0;
   qq.fx(p,l,ls,pp,m,ms,k,ex)$(cpm(pp,m) and hpl(p,l))=0;
   z.fx(p,l,ls,pp,m,ms,k)$(cpm(pp,m) and hpl(p,l))=0;
   zz.fx(p,l,ls,pp,m,ms,k)$(cpm(pp,m) and hpl(p,l))=0;
   x.fx(p,l,ls,pp,m,ms,k,ex)$(cpm(pp,m) and hpl(p,l))=1;
   zzz.fx(p,l,ls,pp,m,ms,k)$(cpm(pp,m) and hpl(p,l))=0;

   imsn.fx(p,m,ms,n)=0;
   omsn.fx(p,m,ms,n)=0;
   ilsn.fx(p,l,ls,n)=0;
   olsn.fx(p,l,ls,n)=0;
   flr.fx(p,l,ls,lss,n)=0;
   fmr.fx(p,m,ms,mss,n)=0;
  );

Parameters
qrex(p,l,ls,pp,m,ms,ex)
qrhu(p,l,ls,pp,m,ms,k)
qrhu1(p,l,pp,m,k)
qrcu(p,l,ls,pp,m,ms,k)
qrcu1(p,l,pp,m,k)
aex(p,l,ls,pp,m,ms,ex)
ahu(p,l,ls,pp,m,ms,k)
ahu1(p,l,pp,m,k)
acu(p,l,ls,pp,m,ms,k)
acu1(p,l,pp,m,k)
dpexh(p,l,ls,pp,m,ms,ex)
dpexc(p,l,ls,pp,m,ms,ex)
dphu(p,l,ls,pp,m,ms,k)
dphu1(p,l,pp,m,k)
dpcu(p,l,ls,pp,m,ms,k)
dpcu1(p,l,pp,m,k)

pumpcapitalh(p,l)
pumpoperationh(p,l)
pumpcapitalc(pp,m)
pumpoperationc(pp,m)

tflsn(p,l,ls,n)
tfmsn(p,m,ms,n)
tflsns(p,l,ls,n)
tfmsns(p,m,ms,n)
pumpingcost
pipingcost
utilitycost
excost
area;

qrex(p,l,ls,pp,m,ms,ex)$((not hpl(p,l)) or (not cpm(pp,m)) or (not lls(p,l,ls)) or (not mms(pp,m,ms)) or (not ex2(ex)))=0;
qrhu(p,l,ls,pp,m,ms,k)$((ord(p)<>ord(pp)) or (not cpm(pp,m)) or (not mms(pp,m,ms)) or sqstci(pp,m)<=ord(k) or hpl(p,l) or (not lls(p,l,ls)) or ord(k)<sqsthi(p,l) or ord(k)>=sqsthe(p,l) or thi(p,l)=Tmax)=0;
qrhu1(p,l,pp,m,k)$((ord(p)<>ord(pp)) or (not cpm(pp,m)) or sqstci(pp,m)<=ord(k) or hpl(p,l) or ord(k)<sqsthi(p,l) or ord(k)>=sqsthe(p,l) or thi(p,l)<>Tmax)=0;
qrcu(p,l,ls,pp,m,ms,k)$((ord(p)<>ord(pp)) or (not hpl(p,l)) or (not lls(p,l,ls)) or sqsthi(p,l)>ord(k) or cpm(pp,m) or (not mms(pp,m,ms)) or ord(k)>=sqstci(pp,m) or ord(k)<sqstce(pp,m) or tci(p,m)=Tmin)=0;
qrcu1(p,l,pp,m,k)$((ord(p)<>ord(pp)) or (not hpl(p,l)) or sqsthi(p,l)>ord(k) or cpm(pp,m) or ord(k)>=sqstci(pp,m) or ord(k)<sqstce(pp,m) or tci(p,m)<>Tmin)=0;

aex(p,l,ls,pp,m,ms,ex)$((not hpl(p,l)) or (not cpm(pp,m)) or (not lls(p,l,ls)) or (not mms(pp,m,ms)) or (not ex2(ex)))=0;
ahu(p,l,ls,pp,m,ms,k)$((ord(p)<>ord(pp)) or (not cpm(pp,m)) or (not mms(pp,m,ms)) or sqstci(pp,m)<=ord(k) or hpl(p,l) or (not lls(p,l,ls)) or ord(k)<sqsthi(p,l) or ord(k)>=sqsthe(p,l) or thi(p,l)=Tmax)=0;
ahu1(p,l,pp,m,k)$((ord(p)<>ord(pp)) or (not cpm(pp,m)) or sqstci(pp,m)<=ord(k) or hpl(p,l) or ord(k)<sqsthi(p,l) or ord(k)>=sqsthe(p,l) or thi(p,l)<>Tmax)=0;
acu(p,l,ls,pp,m,ms,k)$((ord(p)<>ord(pp)) or (not hpl(p,l)) or (not lls(p,l,ls)) or sqsthi(p,l)>ord(k) or cpm(pp,m) or (not mms(pp,m,ms)) or ord(k)>=sqstci(pp,m) or ord(k)<sqstce(pp,m) or tci(p,m)=Tmin)=0;
acu1(p,l,pp,m,k)$((ord(p)<>ord(pp)) or (not hpl(p,l)) or sqsthi(p,l)>ord(k) or cpm(pp,m) or ord(k)>=sqstci(pp,m) or ord(k)<sqstce(pp,m) or tci(p,m)<>Tmin)=0;

dpexh(p,l,ls,pp,m,ms,ex)$((not hpl(p,l)) or (not cpm(pp,m)) or (not lls(p,l,ls)) or (not mms(pp,m,ms)) or (not ex2(ex)))=0;
dpexc(p,l,ls,pp,m,ms,ex)$((not hpl(p,l)) or (not cpm(pp,m)) or (not lls(p,l,ls)) or (not mms(pp,m,ms)) or (not ex2(ex)))=0;
dphu(p,l,ls,pp,m,ms,k)$((ord(p)<>ord(pp)) or (not cpm(pp,m)) or (not mms(pp,m,ms)) or sqstci(pp,m)<=ord(k) or hpl(p,l) or (not lls(p,l,ls)) or ord(k)<sqsthi(p,l) or ord(k)>=sqsthe(p,l) or thi(p,l)=Tmax)=0;
dphu1(p,l,pp,m,k)$((ord(p)<>ord(pp)) or (not cpm(pp,m)) or sqstci(pp,m)<=ord(k) or hpl(p,l) or ord(k)<sqsthi(p,l) or ord(k)>=sqsthe(p,l) or thi(p,l)<>Tmax)=0;
dpcu(p,l,ls,pp,m,ms,k)$((ord(p)<>ord(pp)) or (not hpl(p,l)) or (not lls(p,l,ls)) or sqsthi(p,l)>ord(k) or cpm(pp,m) or (not mms(pp,m,ms)) or ord(k)>=sqstci(pp,m) or ord(k)<sqstce(pp,m) or tci(p,m)=Tmin)=0;
dpcu1(p,l,pp,m,k)$((ord(p)<>ord(pp)) or (not hpl(p,l)) or sqsthi(p,l)>ord(k) or cpm(pp,m) or ord(k)>=sqstci(pp,m) or ord(k)<sqstce(pp,m) or tci(p,m)<>Tmin)=0;

pumpcapitalh(p,l)$(not hpl(p,l))=0;
pumpoperationh(p,l)$(not hpl(p,l))=0;
pumpcapitalc(pp,m)$(not cpm(pp,m))=0;
pumpoperationc(pp,m)$(not cpm(pp,m))=0;
*options************************************************************************
option reslim=360000000;
option mip=CPLEX;
*option mip=GUROBI;
*option nlp=coinipopt;
option nlp=CONOPT;
option minlp=DICOPT;
*option rminlp=CONOPT;
*option minlp=BARON;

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
massea1,massea2,massea3,massea4,massea5,massea6
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7,masseb8,masseb9,masseb10,masseb11,masseb12
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
*heat load counting*************************************************************
qcountingea1,qcountingea2,qcountingea3,qcountingea4,qcountingea5,qcountingea6,qcountingea7,qcountingea8
*transporting*******************************************************************
transportinga1,transportinga2,transportinga3,transportinga4,transportinga5,transportinga6
transportingb1,transportingb2,transportingb3,transportingb4,transportingb5,transportingb6
transportingc1,transportingc2,transportingc3,transportingc4,transportingc5,transportingc6
transportingd1,transportingd2,transportingd3,transportingd4,transportingd5,transportingd6
transportinge1,transportinge2
*objece*************************************************************************
hue1,hue2,cue1,cue2,numbere1,numbere2
hue,cue,huce,cuce,numbere
/;

BOUND.optfile=1;
BOUND.optcr=0.00;
BOUND.holdfixed=1;

*BOUND.prioropt=1;
*z.prior(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and Uk(p,l,pp,m,k)<>0)=1/Uk(p,l,pp,m,k);

$ontext
solve BOUND using mip minimizing hu;
Display hu.l,cu.l,number.l,q.l,qq.l,rqhs.l,rqcs.l,flsk.l,fmsk.l;

hu.lo=hu.l;
cu.lo=cu.l;

$offtext

qrex(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ex2(ex)),q.l(p,l,ls,pp,m,ms,k));
qrhu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and lls(p,l,ls)and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m) and thi(p,l)<>Tmax)=q.l(p,l,ls,pp,m,ms,k);
qrhu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m) and thi(p,l)=Tmax)=sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k));
qrcu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and cum(pp,m) and mms(pp,m,ms)and hpl(p,l) and lls(p,l,ls) and tci(pp,m)<>Tmin and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=q.l(p,l,ls,pp,m,ms,k);
qrcu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and cum(pp,m) and hpl(p,l) and tci(pp,m)=Tmin and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=sum((ls,ms)$(mms(pp,m,ms) and lls(p,l,ls)),q.l(p,l,ls,pp,m,ms,k));

aex(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms))=sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ex2(ex)),
q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6));
ahu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m))=
sum((n)$(ord(n)=ord(k)),q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6));
ahu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and thi(p,l)=Tmax and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m))=
sum((n)$(ord(n)=ord(k)),sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6));
acu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hpl(p,l) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=
sum((n)$(ord(n)=ord(k)),q.l(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6));
acu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hpl(p,l) and cum(pp,m) and tci(pp,m)=Tmin and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=
sum((n)$(ord(n)=ord(k)),sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q.l(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6));

dpexh(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms))=sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ex2(ex)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)));
dpexc(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms))=sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ex2(ex)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)));
dphu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and thi(p,l)=Tmax and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m))=KT(pp,m)/fm(pp,m)*
sum((n)$(ord(n)=ord(k)),sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6));
dphu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m))=KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
sum((n)$(ord(n)=ord(k)),q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6));
dpcu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hpl(p,l) and cum(pp,m) and tci(pp,m)=Tmin and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=KS(p,l)/fl(p,l)*
sum((n)$(ord(n)=ord(k)),sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q.l(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6));
dpcu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hpl(p,l) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
sum((n)$(ord(n)=ord(k)),q.l(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6));

excost=AF*sum((p,l,ls,pp,m,ms,k,n)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),betaex*(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q.l(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(q.l(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q.l(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)+1e-6)))
+AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(q.l(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(p,m,ms,n+1)/(fmsk.l(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(p,m,ms,n+1)/(fmsk.l(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+(sum((p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz.l(p,l,ls,pp,m,ms,k))*alphaex
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z.l(p,l,ls,p,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh.l(p,m))*alphah
+sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z.l(p,l,ls,p,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc.l(p,l))*alphac)*AF;
pumpingcost=AF*pumpa*nums
+sum((p,l)$(ord(p)<=nump and hpl(p,l)),
Pe*Hy*0.001*fl(p,l)/cph(p,l)/rhoh(p,l)/eta*(
sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
2*pl.l(p,l,pp)*dpl(p,l,pp)))
+AF*pumpb*((fl(p,l)/cph(p,l)/rhoh(p,l)*(
sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
2*pl.l(p,l,pp)*dpl(p,l,pp))
)+1e-12)**pumpc))
+sum((pp,m)$(ord(pp)<=nump and cpm(pp,m)),
Pe*Hy*0.001*fm(pp,m)/cpc(pp,m)/rhoc(pp,m)/eta*(
sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
+sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
2*pm.l(pp,m,p)*dpm(pp,m,p)))
+AF*pumpb*((fm(pp,m)/cpc(pp,m)/rhoc(pp,m)*(
sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
+sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
2*pm.l(pp,m,p)*dpm(pp,m,p))
)+1e-12)**pumpc));

pumpcapitalh(p,l)$(ord(p)<=nump and hpl(p,l))
=AF*pumpb*((fl(p,l)/cph(p,l)/rhoh(p,l)*(
sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
2*pl.l(p,l,pp)*dpl(p,l,pp))
)+1e-12)**pumpc)
;
pumpoperationh(p,l)$(ord(p)<=nump and hpl(p,l))
=Pe*Hy*0.001*fl(p,l)/cph(p,l)/rhoh(p,l)/eta*(
sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
2*pl.l(p,l,pp)*dpl(p,l,pp)))
;
pumpcapitalc(pp,m)$(ord(pp)<=nump and cpm(pp,m))
=AF*pumpb*((fm(pp,m)/cpc(pp,m)/rhoc(pp,m)*(
sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
+sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
2*pm.l(pp,m,p)*dpm(pp,m,p))
)+1e-12)**pumpc)
;
pumpoperationc(pp,m)$(ord(pp)<=nump and cpm(pp,m))
=Pe*Hy*0.001*fm(pp,m)/cpc(pp,m)/rhoc(pp,m)/eta*(
sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
+sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
+sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
+sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
2*pm.l(pp,m,p)*dpm(pp,m,p)))
;

pipingcost=sum((p,l,pp)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l)),2*pl.l(p,l,pp)*pipingcostl(p,l,pp))
+sum((pp,m,p)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and cpm(pp,m)),2*pm.l(pp,m,p)*pipingcostm(pp,m,p));

loop((p,l,ls,n,k)$(hpl(p,l) and lls(p,l,ls) and ord(n)>=sqsthi(p,l) and ord(n)<NL and ord(n)=ord(k)),
tflsns(p,l,ls,n)=tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6);
tflsn(p,l,ls,n)=tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k-1)+1e-6);
);
loop((p,m,ms,n,k)$(cpm(p,m) and mms(p,m,ms) and ord(n)<=sqstci(p,m) and ord(n)>1 and ord(n)=ord(k)),
tfmsns(p,m,ms,n)=tn(n)-rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k-1)+1e-6);
tfmsn(p,m,ms,n)=tn(n)-rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k)+1e-6);
);

Display qrex,qrhu,qrhu1,qrcu,qrcu1,aex,ahu1,ahu,acu1,acu,dpexh,dpexc,dphu1,dphu,dpcu1,dpcu,pumpcapitalh,pumpoperationh,pumpcapitalc,pumpoperationc,pumpingcost,pipingcost,excost,tflsns,tflsn,tfmsns,tfmsn;

Parameter ttac;
ttac=pumpingcost+pipingcost+excost+huc.l+cuc.l;

Display ttac;


**gamaex<>1 and exs>1
model MINTAC
/
*mass flow pattern**************************************************************
massea1,massea2,massea3,massea4,massea5,massea6
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7,masseb8,masseb9,masseb10,masseb11,masseb12
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
*heat load counting*************************************************************
qcountingea1,qcountingea2,qcountingea3,qcountingea4,qcountingea5,qcountingea6,qcountingea7,qcountingea8
*transporting*******************************************************************
transportinga1,transportinga2,transportinga3,transportinga4,transportinga5,transportinga6
transportingb1,transportingb2,transportingb3,transportingb4,transportingb5,transportingb6
transportingc1,transportingc2,transportingc3,transportingc4,transportingc5,transportingc6
transportingd1,transportingd2,transportingd3,transportingd4,transportingd5,transportingd6
transportinge1,transportinge2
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
massea1,massea2,massea3,massea4,massea5,massea6
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7,masseb8,masseb9,masseb10,masseb11,masseb12
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
*heat load counting*************************************************************
qcountingea1,qcountingea2,qcountingea3,qcountingea4,qcountingea5,qcountingea6,qcountingea7,qcountingea8
*transporting*******************************************************************
transportinga1,transportinga2,transportinga3,transportinga4,transportinga5,transportinga6
transportingb1,transportingb2,transportingb3,transportingb4,transportingb5,transportingb6
transportingc1,transportingc2,transportingc3,transportingc4,transportingc5,transportingc6
transportingd1,transportingd2,transportingd3,transportingd4,transportingd5,transportingd6
transportinge1,transportinge2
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
massea1,massea2,massea3,massea4,massea5,massea6
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7,masseb8,masseb9,masseb10,masseb11,masseb12
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
*heat load counting*************************************************************

*transporting*******************************************************************
transportinga1,transportinga2,transportinga3,transportinga4,transportinga5,transportinga6
transportingb1,transportingb2,transportingb3,transportingb4,transportingb5,transportingb6
transportingc1,transportingc2,transportingc3,transportingc4,transportingc5,transportingc6
transportingd1,transportingd2,transportingd3,transportingd4,transportingd5,transportingd6
transportinge1,transportinge2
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
massea1,massea2,massea3,massea4,massea5,massea6
masseb1,masseb2,masseb3,masseb4,masseb5,masseb6,masseb7,masseb8,masseb9,masseb10,masseb11,masseb12
*energy flow pattern************************************************************
energyea1,energyea2,energyea3,energyea4,energyea5,energyea6,energyea7,energyea8
energyeb1,energyeb2,energyeb3,energyeb4,energyeb5,energyeb6
energyec1,energyec2
*logical constrains*************************************************************
logicalea1,logicalea2,logicalea3,logicalea4,logicalea5
logicaleb1,logicaleb2,logicaleb3,logicaleb4,logicaleb5,logicaleb6,logicaleb7
logicalec1,logicalec2,logicalec3
logicaled1,logicaled2,logicaled3,logicaled4,logicaled5,logicaled6,logicaled7,logicaled8
*heat exchanger counting********************************************************
countingea1,countingea2,countingea3,countingea4,countingea5,countingea6,countingea7,countingea8,countingea9
*heat load counting*************************************************************

*transporting*******************************************************************
transportinga1,transportinga2,transportinga3,transportinga4,transportinga5,transportinga6
transportingb1,transportingb2,transportingb3,transportingb4,transportingb5,transportingb6
transportingc1,transportingc2,transportingc3,transportingc4,transportingc5,transportingc6
transportingd1,transportingd2,transportingd3,transportingd4,transportingd5,transportingd6
*
transportinge1,transportinge2
*objece*************************************************************************
hue1,hue2,cue1,cue2,numbere1,numbere2
hue,cue,huce,cuce,numbere
tace4
/;

MINTAC4.optfile=1;
MINTAC4.holdfixed=1;

$ontext

flsk.fx('1','1','1','8')=167.647;
flsk.fx('1','1','1','9')=167.647;
flsk.fx('1','1','1','10')=167.647;
flsk.fx('1','1','1','11')=167.647;
flsk.fx('1','1','1','12')=167.647;
flsk.fx('1','1','1','13')=167.647;

flsk.fx('1','1','2','4')=300.000;
flsk.fx('1','1','2','5')=300.000;
flsk.fx('1','1','2','6')=300.000;
flsk.fx('1','1','2','7')=300.000;
flsk.fx('1','1','2','8')=132.353;
flsk.fx('1','1','2','9')=132.353;
flsk.fx('1','1','2','10')=132.353;
flsk.fx('1','1','2','11')=132.353;
flsk.fx('1','1','2','12')=132.353;
flsk.fx('1','1','2','13')=132.353;

flsk.fx('2','1','1','2')=96.346;
flsk.fx('2','1','1','3')=96.346;
flsk.fx('2','1','1','4')=96.346;
flsk.fx('2','1','1','5')=96.346;
flsk.fx('2','1','1','6')=96.346;
flsk.fx('2','1','1','7')=96.346;
flsk.fx('2','1','1','8')=96.346;
flsk.fx('2','1','1','9')=96.346;
flsk.fx('2','1','1','10')=96.346;
flsk.fx('2','1','1','11')=96.346;
flsk.fx('2','1','1','12')=96.346;
flsk.fx('2','1','1','13')=96.346;

flsk.fx('2','1','2','2')=153.654;
flsk.fx('2','1','2','3')=153.654;
flsk.fx('2','1','2','4')=153.654;
flsk.fx('2','1','2','5')=153.654;
flsk.fx('2','1','2','6')=153.654;
flsk.fx('2','1','2','7')=153.654;
flsk.fx('2','1','2','8')=153.654;
flsk.fx('2','1','2','9')=153.654;
flsk.fx('2','1','2','10')=153.654;
flsk.fx('2','1','2','11')=153.654;
flsk.fx('2','1','2','12')=153.654;
flsk.fx('2','1','2','13')=153.654;

flsk.fx('3','1','2','11')=2500.000;
flsk.fx('3','1','2','12')=2500.000;
flsk.fx('3','1','2','13')=2500.000;


flsk.fx('3','2','1','7')=200.000;
flsk.fx('3','2','2','8')=200.000;
flsk.fx('3','2','2','9')=200.000;
flsk.fx('3','2','2','10')=200.000;
flsk.fx('3','2','2','11')=200.000;
flsk.fx('3','2','2','12')=200.000;
flsk.fx('3','2','2','13')=200.000;


fmsk.fx('1','1','1','1')=300.00;
fmsk.fx('1','1','1','2')=300.00;
fmsk.fx('1','1','1','3')=300.00;
fmsk.fx('1','1','1','4')=300.00;
fmsk.fx('1','1','1','5')=300.00;
fmsk.fx('1','1','1','6')=300.00;
fmsk.fx('1','1','1','7')=300.00;

fmsk.fx('1','1','2','1')=200.00;
fmsk.fx('1','1','2','2')=200.00;
fmsk.fx('1','1','2','3')=200.00;
fmsk.fx('1','1','2','4')=200.00;
fmsk.fx('1','1','2','5')=200.00;
fmsk.fx('1','1','2','6')=200.00;
fmsk.fx('1','1','2','7')=200.00;




fmsk.fx('2','1','1','1')=150.00;
fmsk.fx('2','1','2','2')=150.00;
fmsk.fx('2','1','2','3')=150.00;
fmsk.fx('2','1','2','4')=150.00;
fmsk.fx('2','1','2','5')=150.00;
fmsk.fx('2','1','2','6')=150.00;
fmsk.fx('2','1','2','7')=150.00;
fmsk.fx('2','1','2','8')=150.00;
fmsk.fx('2','1','2','9')=150.00;

fmsk.fx('2','2','1','1')=100.00;
fmsk.fx('2','2','1','2')=100.00;
fmsk.fx('2','2','1','3')=15.385;
fmsk.fx('2','2','1','4')=15.385;
fmsk.fx('2','2','1','5')=15.385;
fmsk.fx('2','2','1','6')=15.385;
fmsk.fx('2','2','1','7')=15.385;
fmsk.fx('2','2','1','8')=15.385;
fmsk.fx('2','2','1','9')=15.385;
fmsk.fx('2','2','1','10')=15.385;
fmsk.fx('2','2','1','11')=15.385;
fmsk.fx('2','2','1','12')=15.385;

fmsk.fx('2','2','2','3')=84.615;
fmsk.fx('2','2','2','4')=84.615;
fmsk.fx('2','2','2','5')=84.615;
fmsk.fx('2','2','2','6')=84.615;
fmsk.fx('2','2','2','7')=84.615;
fmsk.fx('2','2','2','8')=84.615;
fmsk.fx('2','2','2','9')=84.615;
fmsk.fx('2','2','2','10')=84.615;
fmsk.fx('2','2','2','11')=84.615;
fmsk.fx('2','2','2','12')=84.615;

fmsk.fx('3','1','2','1')=250.00;
fmsk.fx('3','1','2','2')=250.00;
fmsk.fx('3','1','2','3')=250.00;
fmsk.fx('3','1','2','4')=250.00;
fmsk.fx('3','1','2','5')=250.00;
fmsk.fx('3','1','2','6')=250.00;
fmsk.fx('3','1','2','7')=250.00;
fmsk.fx('3','1','2','8')=250.00;
fmsk.fx('3','1','2','9')=250.00;
fmsk.fx('3','1','2','10')=250.00;
fmsk.fx('3','1','2','11')=250.00;

fmsk.fx('3','2','1','1')=2500.00;
fmsk.fx('3','2','1','2')=2500.00;
fmsk.fx('3','2','1','3')=2500.00;
fmsk.fx('3','2','1','4')=2500.00;
fmsk.fx('3','2','1','5')=2500.00;

q.fx('1','1','2','1','1','1','4')=9000.000;
q.fx('1','1','2','1','1','1','5')=4500.000;
q.fx('1','1','2','1','1','1','6')=1500.000;
q.fx('1','1','2','1','1','1','7')=1500.000;

q.fx('1','1','2','1','2','1','13')=22500.000;


*q.fx('2','1','1','2','2','2','3')=2538.462;
*q.fx('2','1','1','2','2','2','4')=2538.462;
*q.fx('2','1','1','2','2','2','5')=1269.231;
*q.fx('2','1','1','2','2','2','6')=891.399;
*q.fx('2','1','1','2','2','2','7')=951.870;
*q.fx('2','1','1','2','2','2','8')=2810.577;
*q.fx('2','1','1','2','2','2','9')=1364.154;
*q.fx('2','1','1','2','2','2','10')=1469.011;
*q.fx('2','1','1','2','2','2','11')=1582.220;
*q.fx('2','1','1','2','2','2','12')=5738.462;

*q.fx('2','1','1','3','2','1','2')=21196.154;


q.fx('2','1','2','2','1','2','2')=33000.000;
q.fx('2','1','2','2','1','2','3')=4500.000;
q.fx('2','1','2','2','1','2','4')=4500.000;
q.fx('2','1','2','2','1','2','5')=2250.000;
q.fx('2','1','2','2','1','2','6')=750.000;
q.fx('2','1','2','2','1','2','7')=1864.423;
q.fx('2','1','2','2','1','2','8')=5785.577;

q.fx('2','2','1','2','2','1','9')=1846.154;

q.fx('2','5','1','2','1','1','1')=1500.000;


q.fx('3','1','2','3','3','1','13')=15000.000;

q.fx('3','2','1','1','1','2','7')=1000.000;



q.fx('3','2','2','3','1','2','8')=5000.000;
q.fx('3','2','2','3','1','2','9')=3307.459;
q.fx('3','2','2','3','1','2','10')=2942.541;
q.fx('3','2','2','3','1','2','11')=1250.000;

q.fx('3','2','2','3','3','1','13')=20500.000;

q.fx('3','4','1','3','2','1','5')=3803.846;

plsk.fx(p,l,ls,k,pp)=0;
pmsk.fx(pp,m,ms,k,p)=0;

plsk.fx('3','2','1','7','1')=1;
plsk.fx('3','2','2','7','1')=1;
pmsk.fx('3','2','1','2','2')=1;
pmsk.fx('3','2','2','2','2')=1;

zflsk.fx(p,l,ls,k)=0;
zfmsk.fx(p,m,ms,k)=0;


zflsk.fx('1','1','1','8')=1;
zflsk.fx('1','1','1','9')=1;
zflsk.fx('1','1','1','10')=1;
zflsk.fx('1','1','1','11')=1;
zflsk.fx('1','1','1','12')=1;
zflsk.fx('1','1','1','13')=1;

zflsk.fx('1','1','2','4')=1;
zflsk.fx('1','1','2','5')=1;
zflsk.fx('1','1','2','6')=1;
zflsk.fx('1','1','2','7')=1;
zflsk.fx('1','1','2','8')=1;
zflsk.fx('1','1','2','9')=1;
zflsk.fx('1','1','2','10')=1;
zflsk.fx('1','1','2','11')=1;
zflsk.fx('1','1','2','12')=1;
zflsk.fx('1','1','2','13')=1;


zflsk.fx('2','1','1','2')=1;
zflsk.fx('2','1','1','3')=1;
zflsk.fx('2','1','1','4')=1;
zflsk.fx('2','1','1','5')=1;
zflsk.fx('2','1','1','6')=1;
zflsk.fx('2','1','1','7')=1;
zflsk.fx('2','1','1','8')=1;
zflsk.fx('2','1','1','9')=1;
zflsk.fx('2','1','1','10')=1;
zflsk.fx('2','1','1','11')=1;
zflsk.fx('2','1','1','12')=1;
zflsk.fx('2','1','1','13')=1;

zflsk.fx('2','1','2','2')=1;
zflsk.fx('2','1','2','3')=1;
zflsk.fx('2','1','2','4')=1;
zflsk.fx('2','1','2','5')=1;
zflsk.fx('2','1','2','6')=1;
zflsk.fx('2','1','2','7')=1;
zflsk.fx('2','1','2','8')=1;
zflsk.fx('2','1','2','9')=1;
zflsk.fx('2','1','2','10')=1;
zflsk.fx('2','1','2','11')=1;
zflsk.fx('2','1','2','12')=1;
zflsk.fx('2','1','2','13')=1;


zflsk.fx('3','1','2','11')=1;
zflsk.fx('3','1','2','12')=1;
zflsk.fx('3','1','2','13')=1;


zflsk.fx('3','2','1','7')=1;
zflsk.fx('3','2','2','8')=1;
zflsk.fx('3','2','2','9')=1;
zflsk.fx('3','2','2','10')=1;
zflsk.fx('3','2','2','11')=1;
zflsk.fx('3','2','2','12')=1;
zflsk.fx('3','2','2','13')=1;


zfmsk.fx('1','1','1','1')=1;
zfmsk.fx('1','1','1','2')=1;
zfmsk.fx('1','1','1','3')=1;
zfmsk.fx('1','1','1','4')=1;
zfmsk.fx('1','1','1','5')=1;
zfmsk.fx('1','1','1','6')=1;
zfmsk.fx('1','1','1','7')=1;

zfmsk.fx('1','1','2','1')=1;
zfmsk.fx('1','1','2','2')=1;
zfmsk.fx('1','1','2','3')=1;
zfmsk.fx('1','1','2','4')=1;
zfmsk.fx('1','1','2','5')=1;
zfmsk.fx('1','1','2','6')=1;
zfmsk.fx('1','1','2','7')=1;




zfmsk.fx('2','1','1','1')=1;
zfmsk.fx('2','1','2','2')=1;
zfmsk.fx('2','1','2','3')=1;
zfmsk.fx('2','1','2','4')=1;
zfmsk.fx('2','1','2','5')=1;
zfmsk.fx('2','1','2','6')=1;
zfmsk.fx('2','1','2','7')=1;
zfmsk.fx('2','1','2','8')=1;
zfmsk.fx('2','1','2','9')=1;

zfmsk.fx('2','2','1','1')=1;
zfmsk.fx('2','2','1','2')=1;
zfmsk.fx('2','2','1','3')=1;
zfmsk.fx('2','2','1','4')=1;
zfmsk.fx('2','2','1','5')=1;
zfmsk.fx('2','2','1','6')=1;
zfmsk.fx('2','2','1','7')=1;
zfmsk.fx('2','2','1','8')=1;
zfmsk.fx('2','2','1','9')=1;
zfmsk.fx('2','2','1','10')=1;
zfmsk.fx('2','2','1','11')=1;
zfmsk.fx('2','2','1','12')=1;

zfmsk.fx('2','2','2','3')=1;
zfmsk.fx('2','2','2','4')=1;
zfmsk.fx('2','2','2','5')=1;
zfmsk.fx('2','2','2','6')=1;
zfmsk.fx('2','2','2','7')=1;
zfmsk.fx('2','2','2','8')=1;
zfmsk.fx('2','2','2','9')=1;
zfmsk.fx('2','2','2','10')=1;
zfmsk.fx('2','2','2','11')=1;
zfmsk.fx('2','2','2','12')=1;

zfmsk.fx('3','1','2','1')=1;
zfmsk.fx('3','1','2','2')=1;
zfmsk.fx('3','1','2','3')=1;
zfmsk.fx('3','1','2','4')=1;
zfmsk.fx('3','1','2','5')=1;
zfmsk.fx('3','1','2','6')=1;
zfmsk.fx('3','1','2','7')=1;
zfmsk.fx('3','1','2','8')=1;
zfmsk.fx('3','1','2','9')=1;
zfmsk.fx('3','1','2','10')=1;
zfmsk.fx('3','1','2','11')=1;

zfmsk.fx('3','2','1','1')=1;
zfmsk.fx('3','2','1','2')=1;
zfmsk.fx('3','2','1','3')=1;
zfmsk.fx('3','2','1','4')=1;
zfmsk.fx('3','2','1','5')=1;


$offtext


set t /1*20/;
Parameter
globmin    global minimum tac/inf/
tacset(t)  tac set
mods(t)    modelstat set
sols(t)    solvestat set;

if(gammaex<>1 and exs>1,
   loop(t$(ord(t)<=interation),
        if(method=2,
           solve MINTAC using minlp minimizing tac;
           DISPLAY flsk.l,fmsk.l,flr.l,fmr.l,ilsn.l,olsn.l,imsn.l,omsn.l
                   q.l,qq.l,rqhs.l,rqcs.l,
                   z.l,zz.l,zzz.l,zzc.l,zzh.l
                   hu.l,cu.l,huc.l,cuc.l,number.l,tac.l;
           mods(t)=MINTAC.modelstat;
           sols(t)=MINTAC.solvestat;
        elseif(method=1),

           );
        qrex(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m)),qq.l(p,l,ls,pp,m,ms,k,ex));
        qrhu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and lls(p,l,ls)and cpm(pp,m) and mms(pp,m,ms) and sqstci(pp,m)>ord(k))=q.l(p,l,ls,pp,m,ms,k);
        qrcu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and cum(pp,m) and mms(pp,m,ms)and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k))=q.l(p,l,ls,pp,m,ms,k);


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
           DISPLAY flsk.l,fmsk.l,flr.l,fmr.l,ilsn.l,olsn.l,imsn.l,omsn.l
                   q.l,qq.l,rqhs.l,rqhs.l,rqcs.l,rqcs.l
                   z.l,zz.l,zzz.l,zzc.l,zzh.l
                   hu.l,cu.l,huc.l,cuc.l,number.l,tac.l;
           mods(t)=MINTAC2.modelstat;
           sols(t)=MINTAC2.solvestat;
        elseif(method=1),

          );
        qrex(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),qq.l(p,l,ls,pp,m,ms,k,ex));
        qrhu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and lls(p,l,ls)and cpm(pp,m) and mms(pp,m,ms) and sqstci(pp,m)>ord(k))=q.l(p,l,ls,pp,m,ms,k);
        qrcu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and cum(pp,m) and mms(pp,m,ms)and hpl(p,l) and lls(p,l,ls) and sqsthi(p,l)<=ord(k))=q.l(p,l,ls,pp,m,ms,k);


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
           DISPLAY flsk.l,fmsk.l,flr.l,fmr.l,ilsn.l,olsn.l,imsn.l,omsn.l
                   q.l,rqhs.l,rqcs.l
                   z.l,zz.l,zzc.l,zzh.l
                   hu.l,cu.l,huc.l,cuc.l,number.l,tac.l;
          mods(t)=MINTAC3.modelstat;
          sols(t)=MINTAC3.solvestat;
        elseif(method=1),

           );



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
           DISPLAY flsk.l,fmsk.l,flr.l,fmr.l,ilsn.l,olsn.l,imsn.l,omsn.l,zflsk.l,zfmsk.l,xzflsk.l,xzfmsk.l
                   q.l,rqhs.l,rqcs.l
                   z.l,zz.l,zzc.l,zzh.l
                   hu.l,cu.l,huc.l,cuc.l,number.l,tac.l
                   pl.l,pm.l,plsk.l,pmsk.l,xplk.l,xpmk.l,xlmk.l;
           mods(t)=MINTAC4.modelstat;
           sols(t)=MINTAC4.solvestat;
        elseif(method=1),

           );


        qrex(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ex2(ex))=sum(k$(ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ex2(ex)),q.l(p,l,ls,pp,m,ms,k));
        qrhu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and lls(p,l,ls)and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m) and thi(p,l)<>Tmax)=q.l(p,l,ls,pp,m,ms,k);
        qrhu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m) and thi(p,l)=Tmax)=sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k));
        qrcu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and cum(pp,m) and mms(pp,m,ms)and hpl(p,l) and lls(p,l,ls) and tci(pp,m)<>Tmin and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=q.l(p,l,ls,pp,m,ms,k);
        qrcu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and cum(pp,m) and hpl(p,l) and tci(pp,m)=Tmin and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=sum((ls,ms)$(mms(pp,m,ms) and lls(p,l,ls)),q.l(p,l,ls,pp,m,ms,k));

        aex(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ex2(ex))=sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),
        q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6));
        ahu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m))=
        sum((n)$(ord(n)=ord(k)),q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6));
        ahu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and thi(p,l)=Tmax and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m))=
        sum((n)$(ord(n)=ord(k)),sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6));
        acu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hpl(p,l) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=
        sum((n)$(ord(n)=ord(k)),q.l(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6));
        acu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hpl(p,l) and cum(pp,m) and tci(pp,m)=Tmin and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=
        sum((n)$(ord(n)=ord(k)),sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q.l(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6));

        dpexh(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ex2(ex))=sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)));
        dpexc(p,l,ls,pp,m,ms,ex)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ex2(ex))=sum((k,n)$(ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)));
        dphu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and thi(p,l)=Tmax and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m))=KT(pp,m)/fm(pp,m)*
        sum((n)$(ord(n)=ord(k)),sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6));
        dphu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hul(p,l) and cpm(pp,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m))=KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        sum((n)$(ord(n)=ord(k)),q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6));
        dpcu1(p,l,pp,m,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hpl(p,l) and cum(pp,m) and tci(pp,m)=Tmin and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=KS(p,l)/fl(p,l)*
        sum((n)$(ord(n)=ord(k)),sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q.l(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6));
        dpcu(p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and ord(p)=ord(pp) and hpl(p,l) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m))=KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        sum((n)$(ord(n)=ord(k)),q.l(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6));

        excost=AF*sum((p,l,ls,pp,m,ms,k,n)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),betaex*(q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +AF*sum((p,l,m,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q.l(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(p,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m)+the(p,l)+EMAT-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
        +AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and tci(p,m)<>Tmin and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m)),betac*(q.l(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(p,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(p,m))/2+1e-6)**(1/3)+1e-6)))
        +AF*sum((p,l,m,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(sum((ls,ms)$(lls(p,l,ls) and mms(p,m,ms)),q.l(p,l,ls,p,m,ms,k))/(1/(1/hh(p,l)+1/hc(p,m)))/(((thi(p,l)+EMAT-tce(p,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(p,m,ms,n+1))/fm(p,m))*(thi(p,l)+EMAT-tce(p,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(p,m,ms,n+1))/fm(p,m))/2+1e-6)**(1/3)+1e-6)))
        +AF*sum((p,l,ls,m,ms,k,n)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(p,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),betah*(q.l(p,l,ls,p,m,ms,k)/(1/(1/hh(p,l)+1/hc(p,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(p,m,ms,n+1)/(fmsk.l(p,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(p,m,ms,n+1)/(fmsk.l(p,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +(sum((p,l,ls,pp,m,ms,k)$(ord(p)<=nump and ord(pp)<=nump and hpl(p,l) and cpm(pp,m) and lls(p,l,ls) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m)),zz.l(p,l,ls,pp,m,ms,k))*alphaex
        +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hul(p,l) and cpm(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m) and ord(k)<>1),z.l(p,l,ls,p,m,ms,k))*alphah+sum((p,m)$(ord(p)<=nump and cpm(p,m)),zzh.l(p,m))*alphah
        +sum((p,l,ls,m,ms,k)$(ord(p)<=nump and hpl(p,l) and cum(p,m) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(p,m) and ord(k)>=sqstce(p,m) and ord(k)<>NK),z.l(p,l,ls,p,m,ms,k))*alphac+sum((p,l)$(ord(p)<=nump and hpl(p,l)),zzc.l(p,l))*alphac)*AF;

        pumpcapitalh(p,l)$(ord(p)<=nump and hpl(p,l))
        =AF*pumpb*((fl(p,l)/cph(p,l)/rhoh(p,l)*(
        sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
        sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
        2*pl.l(p,l,pp)*dpl(p,l,pp))
        )+1e-12)**pumpc)
        ;
        pumpoperationh(p,l)$(ord(p)<=nump and hpl(p,l))
        =Pe*Hy*0.001*fl(p,l)/cph(p,l)/rhoh(p,l)/eta*(
        sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
        sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
        2*pl.l(p,l,pp)*dpl(p,l,pp)))
        ;
        pumpcapitalc(pp,m)$(ord(pp)<=nump and cpm(pp,m))
        =AF*pumpb*((fm(pp,m)/cpc(pp,m)/rhoc(pp,m)*(
        sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
        sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
        +sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
        2*pm.l(pp,m,p)*dpm(pp,m,p))
        )+1e-12)**pumpc)
        ;
        pumpoperationc(pp,m)$(ord(pp)<=nump and cpm(pp,m))
        =Pe*Hy*0.001*fm(pp,m)/cpc(pp,m)/rhoc(pp,m)/eta*(
        sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
        sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
        +sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
        2*pm.l(pp,m,p)*dpm(pp,m,p)))
        ;

        pumpingcost=AF*pumpa*nums
        +sum((p,l)$(ord(p)<=nump and hpl(p,l)),
        Pe*Hy*0.001*fl(p,l)/cph(p,l)/rhoh(p,l)/eta*(
        sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
        sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
        2*pl.l(p,l,pp)*dpl(p,l,pp)))
        +AF*pumpb*((fl(p,l)/cph(p,l)/rhoh(p,l)*(
        sum((ls,pp,m,ms,k,n)$(lls(p,l,ls) and ord(pp)<=nump and cpm(pp,m) and mms(pp,m,ms) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +sum((pp,m,k,n)$(ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)=Tmin and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/fl(p,l)*
        sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(p,m))*(the(p,l)+EMAT-tci(pp,m))*(tn(n)+EMAT+sum(ls$(lls(p,l,ls)),rqhs.l(p,l,ls,n))/fl(p,l)-tce(pp,m)+the(p,l)+EMAT-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((ls,pp,m,ms,k,n)$(ord(pp)<=nump and ord(pp)<=nump and ord(pp)=ord(p) and cum(pp,m) and tci(pp,m)<>Tmin and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(k)>=sqstce(pp,m)),KS(p,l)/(flsk.l(p,l,ls,k)+1e-12)*
        q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m))*(tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))*(tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)-tce(pp,m)+tn(n+1)+EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)-tci(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((pp)$(ord(pp)<=nump and ord(p)<>ord(pp)),
        2*pl.l(p,l,pp)*dpl(p,l,pp))
        )+1e-12)**pumpc))
        +sum((pp,m)$(ord(pp)<=nump and cpm(pp,m)),
        Pe*Hy*0.001*fm(pp,m)/cpc(pp,m)/rhoc(pp,m)/eta*(
        sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
        sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
        +sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
        2*pm.l(pp,m,p)*dpm(pp,m,p)))
        +AF*pumpb*((fm(pp,m)/cpc(pp,m)/rhoc(pp,m)*(
        sum((ms,p,l,ls,k,n)$(mms(pp,m,ms) and ord(p)<=nump and hpl(p,l) and lls(p,l,ls) and ord(k)>=sqsthi(p,l) and ord(k)<sqstci(pp,m) and ord(n)=ord(k)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        (q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6) + EMAT+rqhs.l(p,l,ls,n+1)/(flsk.l(p,l,ls,k)+1e-6)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6)))
        +sum((p,l,k,n)$(ord(p)<=nump and ord(pp)=ord(p) and hul(p,l) and thi(p,l)=Tmax and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(pp,m)),KT(pp,m)/fm(pp,m)*
        sum((ls,ms)$(lls(p,l,ls) and mms(pp,m,ms)),q.l(p,l,ls,pp,m,ms,k))/(1/(1/hh(p,l)+1/hc(pp,m)))/(((thi(p,l)+EMAT-tce(pp,m))*(the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(pp,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))*(thi(p,l)+EMAT-tce(pp,m)+the(p,l)+EMAT-tn(n+1)+sum(ms$(mms(p,m,ms)),rqcs.l(pp,m,ms,n+1))/fm(pp,m))/2+1e-6)**(1/3)+1e-6))
        +sum((ms,p,l,ls,k,n)$(ord(p)<=nump and hul(p,l) and thi(p,l)<>Tmax and lls(p,l,ls) and mms(pp,m,ms) and ord(n)=ord(k) and ord(k)>=sqsthi(p,l) and ord(k)<sqsthe(p,l) and ord(k)<sqstci(p,m)),KT(pp,m)/(fmsk.l(pp,m,ms,k)+1e-12)*
        q.l(p,l,ls,pp,m,ms,k)/(1/(1/hh(p,l)+1/hc(pp,m)))/(((EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))*(EMAT+thi(p,l)-tn(n)+rqcs.l(pp,m,ms,n)/(fmsk.l(pp,m,ms,k)+1e-6)+EMAT+the(p,l)-tn(n+1)+rqcs.l(pp,m,ms,n+1)/(fmsk.l(pp,m,ms,k)+1e-6))/2+1e-6)**(1/3)+1e-6))
        +sum((p)$(ord(p)<=nump and ord(p)<>ord(pp)),
        2*pm.l(pp,m,p)*dpm(pp,m,p))
        )+1e-12)**pumpc));

        pipingcost=
        sum((p,l,pp)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and hpl(p,l)),2*pl.l(p,l,pp)*pipingcostl(p,l,pp))
        +sum((pp,m,p)$(ord(p)<=nump and ord(pp)<=nump and ord(p)<>ord(pp) and cpm(pp,m)),2*pm.l(pp,m,p)*pipingcostm(pp,m,p));

        loop((p,l,ls,n,k)$(hpl(p,l) and lls(p,l,ls) and ord(n)>=sqsthi(p,l) and ord(n)<NL and ord(n)=ord(k)),
         tflsns(p,l,ls,n)=tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k)+1e-6);
         tflsn(p,l,ls,n)=tn(n)+EMAT+rqhs.l(p,l,ls,n)/(flsk.l(p,l,ls,k-1)+1e-6);
        );
        loop((p,m,ms,n,k)$(cpm(p,m) and mms(p,m,ms) and ord(n)<=sqstci(p,m) and ord(n)>1 and ord(n)=ord(k)),
         tfmsns(p,m,ms,n)=tn(n)-rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k-1)+1e-6);
         tfmsn(p,m,ms,n)=tn(n)-rqcs.l(p,m,ms,n)/(fmsk.l(p,m,ms,k)+1e-6);
        );
        Display qrex,qrhu,qrhu1,qrcu,qrcu1,aex,ahu1,ahu,acu1,acu,dpexh,dpexc,dphu1,dphu,dpcu1,dpcu,pumpcapitalh,pumpoperationh,pumpcapitalc,pumpoperationc,pumpingcost,pipingcost,excost,tflsns,tflsn,tfmsns,tfmsn;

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

Parameters

truetac1,truetac2;

truetac1=tac.l*1e6;
truetac2=pipingcost+pumpingcost+excost+huc.l+cuc.l;

Display truetac1,truetac2;

scalar tcomp, texec, telapsed;
tcomp=TimeComp;
texec=TimeExec;
telapsed=TimeElapsed;
Display tcomp, texec, telapsed;

















