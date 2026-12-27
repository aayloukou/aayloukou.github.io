const {exp,sqrt,log,max,abs}=Math
function N(x){let z=abs(x),t=1/(1+.2316419*z),p=.39894228*exp(-z*z/2)*t*(.31938153+t*(-.356563782+t*(1.781477937+t*(-1.821255978+t*1.330274429))));return x<0?p:1-p}
function opt(S,K,r,v,T){
let d=(log(S/K)+(r+v*v/2)*T)/(v*sqrt(T)),e=d-v*sqrt(T),D=exp(-r*T),c=S*N(d)-K*D*N(e),f=.39894228*exp(-d*d/2)
function tree(n,b){let dt=T/n,u=exp(v*sqrt(dt*b)),q=(exp(r*dt/b)-1/sqrt(u))/(sqrt(u)-1/sqrt(u)),p=b==1?(exp(r*dt)-1/u)/(u-1/u):q,a=Array.from({length:b*n+1},(_,i)=>max(S*u**(2*i/b-n)-K,0))
for(let j=n-1;j>=0;j--)for(let i=0;i<=j*b;i++)a[i]=exp(-r*dt)*(b==1?(1-p)*a[i]+p*a[i+1]:(1-q)**2*a[i]+2*q*(1-q)*a[i+1]+q*q*a[i+2]);return a[0]}
let seed=23,rand=()=> (seed=seed*16807%2147483647)/2147483647,m=0,l=0
for(let i=0;i<20000;i++){let x=D*max(S*exp((r-v*v/2)*T+v*sqrt(T)*sqrt(-2*log(rand()))*Math.cos(6.283185307*rand()))-K,0);m+=x;l+=x*x}
m/=20000;return {c,put:c+K*D-S,delta:N(d),gamma:f/(S*v*sqrt(T)),vega:S*f*sqrt(T)/100,m,ci:1.96*sqrt((l/20000-m*m)/19999),rows:[5,10,25,50,100,200].map(n=>[n,tree(n,1),tree(n,2),c])}}
function solv(r,h,A,rho){let rows=Array.from({length:10},(_,i)=>[i+1,12-i*.6,(12-i*.6)/(1+r)**(i+1),(12-i*.6)/(1+r-h)**(i+1)]),sum=i=>rows.reduce((s,x)=>s+x[i],0),be=sum(2),a=sum(3)-be,b=be*.12,c=A*.09,scr=sqrt(a*a+b*b+c*c+2*rho*(a*b+a*c+b*c));return {rows,be,a,b,c,scr,ratio:(A-be)/scr,gain:a+b+c-scr}}
const zones=['Nord','Sud','Est','Ouest'],network=[],sales=[]
for(let m=1;m<=12;m++)for(let j=0;j<4;j++)for(let k=1;k<=5;k++){
let id=j*5+k,start=m==1?350+id*13:network[network.length-20][9],leads=85+(id*47+m*17)%90,n=Math.round(leads*(.18+.03*j+.007*k+.02*Math.sin(m))),lost=Math.round(start*(.015+.003*j+.001*k)),premium=n*(420+id*7)
network.push([m,id,zones[j],start,leads,n,lost,premium,Math.round(premium*.09),start+n-lost])
let budget=15000+id*350+m*360,actual=Math.round(budget*(.89+j*.05+.1*Math.sin(m+k))),cost=Math.round(actual*(.58+j*.05+.02*Math.cos(k)))
sales.push([m,id,zones[j],budget,actual,cost,actual-cost,actual-budget])}
if(typeof module!='undefined')module.exports={opt,solv,network,sales,zones}
