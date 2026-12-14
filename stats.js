(()=>{'use strict'
const $=k=>document.getElementById(k),mean=v=>v.reduce((a,b)=>a+b,0)/v.length,sum=v=>v.reduce((a,b)=>a+b,0),sq=x=>x*x,fmt=x=>{if(!Number.isFinite(x))throw Error('结果超出可计算范围，请检查数据。');return +x.toPrecision(7)},check=(x,m)=>{if(!x)throw Error(m)},demo="period,Y,X\n01,9.64859,8.94878\n02,11.35794,10.13801\n03,10.83296,11.81163\n04,10.48558,10.24877\n05,11.34569,10.72410\n06,12.46251,13.57378\n07,15.06740,14.18017\n08,17.27537,15.24345\n09,13.38035,13.82313\n10,14.32771,15.44775\n11,13.19648,15.53563\n12,15.11875,15.73780\n13,15.44634,16.81129\n14,15.79575,16.80219\n15,15.88064,18.79805\n16,16.19614,18.20569\n17,15.95403,17.51753\n18,19.04229,19.31908\n19,16.89879,19.93761\n20,16.84456,17.69078\n21,18.52830,20.33206\n22,17.96695,20.48519\n23,17.77545,21.00397\n24,18.97431,20.37884\n25,18.16288,20.74623\n26,21.91394,23.81112\n27,22.89267,24.42855\n28,20.14965,25.04330\n29,20.43793,23.25790\n30,19.99054,23.53859\n31,19.77043,24.76572\n32,21.11071,26.04696\n33,23.45660,26.95310\n34,24.53126,27.02767\n35,23.45268,27.37742\n36,24.50890,27.49254\n37,23.84837,27.51318\n38,25.77648,29.32752\n39,22.46110,27.64049\n40,24.61158,31.19416\n41,25.23757,29.52343\n42,22.57673,28.54759\n43,24.53015,31.42868\n44,25.78236,31.78193\n45,27.87502,33.03814\n46,26.89727,33.35964\n47,27.06462,32.73451\n48,27.40291,34.43619\n",did="id,Y,treated,post\n1,10,0,0\n2,12,0,1\n3,9,1,0\n4,16,1,1\n"
let rows=[],names=[],data=[],report='',file='',token=0
const methods={desc:'样本标准差用 n−1 作分母。相关系数只刻画线性关系。',ols:'Y 对常数和 X 回归。斜率区间使用经典同方差标准误与 t 分布，要求独立正态误差等条件。',hp:'对所选 Y 做双边 HP 滤波。周期＝Y−趋势，以输入单位表示。注意端点偏差。',adf:'含截距、无趋势、固定一阶差分滞后。检验单位根时须查相应 Dickey–Fuller 临界值，不能用普通 t 分布。',var:'两个方程均含截距，按 Y、X 排列。施加 Y 残差一单位、X 残差为零的冲击，展示 0—10 期响应。未进行结构识别。',did:'处理组和政策后取 0 或 1。比较四组均值。因果解释另需平行趋势、无干扰和无差异性同期冲击等条件。'}
function fit(y,x,z){let n=y.length,dot=(a,b)=>sum(a.map((v,i)=>v*b[i]))
function centered(v){let m=mean(v);return v.map(k=>k-m)}
let a=centered(x),b=centered(y),c=z?centered(z):a.map(()=>0),xx=dot(a,a),xz=dot(a,c),zz=z?dot(c,c):1,det=xx*zz-xz*xz
check(det>1e-12*xx*zz,'解释变量恒定或共线，无法估计。')
let k=(dot(a,b)*zz-dot(c,b)*xz)/det,l=(dot(c,b)*xx-dot(a,b)*xz)/det,res=b.map((v,i)=>v-a[i]*k-c[i]*l),se=Math.sqrt(dot(res,res)/(n-(z?3:2))*zz/det)
return {k,l,se,h:mean(y)-mean(x)*k-(z?mean(z)*l:0),res}}
function hp(y,L){let n=y.length,a=y.map(()=>1),b=y.map(()=>0),c=y.map(()=>0),r=y.slice()
for(let i=0;i<n-2;i++){a[i]+=L;a[i+1]+=4*L;a[i+2]+=L;b[i+1]-=2*L;b[i+2]-=2*L;c[i+2]+=L}
for(let i=0;i<n;i++){if(i>=2)c[i]/=a[i-2];if(i)b[i]=(b[i]-c[i]*b[i-1])/a[i-1];a[i]=Math.sqrt(a[i]-sq(b[i])-sq(c[i]));r[i]=(r[i]-b[i]*(r[i-1]||0)-c[i]*(r[i-2]||0))/a[i]}
for(let i=n-1;i>=0;i--)r[i]=(r[i]-(b[i+1]||0)*(r[i+1]||0)-(c[i+2]||0)*(r[i+2]||0))/a[i]
return r}
function plot(){let v=data.slice(1),all=v.flatMap(r=>r.slice(1)),lo=Math.min(...all),hi=Math.max(...all),colors=['#126a64','#bc5527','#425ca7']
check(all.every(Number.isFinite),'模型数值超出范围，请重新缩放数据。');let t=document.createElement('p');t.textContent='横轴 '+v[0][0]+' 至 '+v.at(-1)[0]+'　纵轴 '+fmt(lo)+' 至 '+fmt(hi);$('plot').replaceChildren(t)
let svg='<svg viewBox="0 0 800 220" role="img" aria-label="计算结果折线图"><path d="M10 10V210H790 M10 110H790" fill="none" stroke="#c6d5dd"/>'
data[0].slice(1).forEach((name,i)=>{let tag=document.createElement('strong');tag.textContent=' ━ '+name+'　';tag.style.color=colors[i];$('plot').append(tag)
svg+='<polyline fill="none" stroke="'+colors[i]+'" stroke-width="2.5" points="'+v.map((r,j)=>(10+780*j/(v.length-1))+','+(210-200*(r[i+1]-lo)/(hi-lo||1))).join(' ')+'"/>'})
$('plot').insertAdjacentHTML('beforeend',svg+'</svg>')}
function fail(msg){$('result').textContent=msg;$('result').classList.add('bad');$('plot').replaceChildren();report='';for(let k of ['download','save','series'])$(k).disabled=true}
function run(){let m=$('method').value;$('msg').textContent='';$('hint').textContent=methods[m];$('xl').hidden=!['desc','ols','var'].includes(m);$('gl').hidden=$('pl').hidden=m!=='did';$('ll').hidden=m!=='hp';$('tl').hidden=m==='did'
try{check(rows.length,'请先载入有效数据。')
if(file==='国家统计局 · 全国居民收支（元） · 仅三年观测，限描述性解读')check(m==='desc','三年观测仅供描述，请载入更长的时间序列。');if(['ols','var'].includes(m))check($('x').value!==$('y').value,'请为 X 和 Y 选择不同的数据列。');if(m==='did')check(new Set(['y','g','p'].map(k=>$(k).value)).size===3,'结果、处理组、政策后必须选择三个不同的数据列。');let col=k=>+$(k).value,get=k=>rows.map(r=>{let s=r[col(k)].trim(),v=Number(s);check(/^[+-]?(?:[0-9]+\.?[0-9]*|\.[0-9]+)(?:[eE][+-]?[0-9]+)?$/.test(s)&&Number.isFinite(v)&&Math.abs(v)<=1e15,'第 '+names[col(k)]+' 列有空值、非数值或数值过大。');return v}),y=get('y'),x=$('xl').hidden?[]:get('x'),tr=m==='did'?0:$('trans').selectedIndex,lag=[0,0,1,12,4][tr],out='',n=y.length-lag
check(n>=({adf:8,var:6,hp:4,ols:3}[m]||2),'有效样本不足，请增加观测或更换变换。')
if(tr===1)y=y.map(v=>{check(v>0,'对数要求所有观测大于零。');return Math.log(v)})
if(lag){y=y.slice(lag).map((v,i)=>{check(Math.abs(y[i])>1e-100,'增长率分母不能为零。');return 100*(v/y[i]-1)});x=x.slice(lag)}
let labels=rows.slice(lag).map(r=>r[0]),series=(head,...v)=>data=[['观测',...head],...labels.map((t,i)=>[t,...v.map(a=>a[i])])]
if(m==='desc'){let std=v=>Math.sqrt(sum(v.map((k,i)=>sq(k-(v===y?my:mx))))/(n-1)),my=mean(y),mx=mean(x),a=std(y),b=std(x)
out='Y 均值 '+fmt(my)+'　样本标准差 '+fmt(a)+'　最小值 '+fmt(Math.min(...y))+'　最大值 '+fmt(Math.max(...y))+'\n相关系数 '+(a*b?fmt(sum(y.map((k,i)=>(k-my)*(x[i]-mx)))/((n-1)*a*b)):'常量列无定义');series(['Y','X'],y,x)}
if(m==='ols'){let {k,h,se,res}=fit(y,x),w=se*jStat.studentt.inv(.975,n-2);out='截距 '+fmt(h)+'　斜率 '+fmt(k)+'　标准误 '+fmt(se)+'\n斜率 95% 置信区间 ['+fmt(k-w)+', '+fmt(k+w)+']';series(['Y','拟合值'],y,x.map(t=>t*k+h))}
if(m==='hp'){let a=hp(y,+$('lam').value),b=y.map((v,i)=>v-a[i]);out='λ = '+$('lam').value+'　末期趋势 '+fmt(a.at(-1))+'　末期周期 '+fmt(b.at(-1));series(['Y','趋势','周期'],y,a,b)}
if(m==='adf'){let dy=y.slice(1).map((v,i)=>v-y[i]),r=fit(dy.slice(1),y.slice(1,-1),dy.slice(0,-1));check(r.se>1e-12,'残差过小，无法计算可靠的检验统计量。');out='ADF 统计量 '+fmt(r.k/r.se)+'　滞后水平项系数 '+fmt(r.k)+'　回归样本 '+(n-2);labels=labels.slice(2);series(['一阶差分','残差'],dy.slice(1),r.res)}
if(m==='var'){let f=v=>fit(v.slice(1),y.slice(0,-1),x.slice(0,-1)),a=f(y),b=f(x),u=1,v=0,t=a.k+b.l,d=a.k*b.l-b.k*a.l,q=t*t-4*d,r=q<0?Math.sqrt(d):(Math.abs(t)+Math.sqrt(q))/2
out='截距 ['+[a.h,b.h].map(fmt)+']　滞后矩阵 [['+[a.k,a.l].map(fmt)+'], ['+[b.k,b.l].map(fmt)+']]\n最大特征根模 '+fmt(r)+(r>=1?'　警告：系统不稳定，请勿作长期解释。':'　估计系统稳定。')
data=[['期数','Y 响应','X 响应']];for(let i=0;i<=10;i++){data.push([i,u,v]);[u,v]=[a.k*u+a.l*v,b.k*u+b.l*v]}}
if(m==='did'){let g=get('g'),p=get('p'),cells=[[],[],[],[]];y.forEach((v,i)=>{check([0,1].includes(g[i])&&[0,1].includes(p[i]),'分组与时期必须编码为 0 或 1。');cells[2*g[i]+p[i]].push(v)});check(cells.every(a=>a.length),'需要对照和处理两组在政策前后都有观测。');let [a,b,c,d]=cells.map(mean);out='对照组变化 '+fmt(b-a)+'　处理组变化 '+fmt(d-c)+'　双重差分 '+fmt(d-c-b+a);data=[['阶段','对照组','处理组'],['政策前',a,c],['政策后',b,d]]}
plot();report=file+' · '+$('method').selectedOptions[0].textContent+' · n = '+n+'\nY = '+names[col('y')]+(m==='did'?'　处理组 '+names[col('g')]+'　政策后 '+names[col('p')]:'（'+$('trans').value+'）')+($('xl').hidden?'':'　X = '+names[col('x')])+'\n'+out+'\n'+methods[m]
$('result').classList.remove('bad');$('result').textContent=report;for(let k of ['download','save','series'])$(k).disabled=false
}catch(e){fail(e.message)}}
function load(text,name,group=false){token++;rows=[];try{let r=Papa.parse(text.trim(),{delimiter:',',skipEmptyLines:true});check(!r.errors.length,'CSV 格式有误。');names=r.data.shift().map(s=>s.trim());check(names.length>=2&&names.length<=30&&names.every(Boolean)&&new Set(names).size===names.length,'需要 2—30 个不重复的列名。');check(r.data.length>=2&&r.data.length<=5000&&r.data.every(a=>a.length===names.length&&a[0].trim()),'检查样本行数、标签及各行列数。')
rows=r.data;file=name;$('source').textContent=name+' · '+rows.length+' 行　'+names.join(' / ')
for(let [k,j] of [['y',1],['x',2],['g',2],['p',3]]){let el=$(k);el.replaceChildren();names.slice(1).forEach((v,i)=>el.add(new Option(v,i+1)));el.value=Math.min(j,names.length-1)}
$('method').value=group?'did':'desc';$('trans').selectedIndex=0;run()}catch(e){$('source').textContent='导入失败';fail(e.message)}}
$('observed').onclick=()=>load('年度,人均消费支出,人均可支配收入\n2023,26796,39218\n2024,28227,41314\n2025,29476,43377','国家统计局 · 全国居民收支（元） · 仅三年观测，限描述性解读')
window.addEventListener('hashchange',()=>{if(location.hash==='#official')$('observed').click()})
$('demo').onclick=()=>load(demo,'模拟数据 · 时间序列');$('groups').onclick=()=>load(did,'模拟数据 · 政策分组',true)
$('upload').onchange=async e=>{let f=e.target.files[0];if(!f)return;e.target.value='';let i=++token;rows=[];$('source').textContent='';fail('正在读取文件');try{check(f.size<=2e6,'文件超过 2 MB。');let t=await f.text();if(i===token)load(t,f.name)}catch(err){if(i===token)fail(err.message)}}
document.querySelectorAll('select').forEach(e=>e.onchange=run)
function save(t,n){let a=document.createElement('a');a.href=URL.createObjectURL(new Blob(['\ufeff',t],{type:'text/plain;charset=utf-8'}));a.download=n;a.click();setTimeout(()=>URL.revokeObjectURL(a.href),1500)}
const full=()=>report+'\n研究说明　'+$('comment').value
$('series').onclick=()=>save(Papa.unparse(data,{escapeFormulae:/^[=+@\t\r]|^-(?![0-9])/}),'计算序列.csv')
$('download').onclick=()=>save(full()+'\n\n'+Papa.unparse(data),'实证报告.txt')
$('save').onclick=()=>{try{let key='reports6:'+location.pathname.replace(/stats.html$/,'');localStorage.setItem(key,JSON.stringify([full(),...JSON.parse(localStorage.getItem(key)||'[]')].slice(0,30)));$('msg').textContent='已保存。'}catch{$('msg').textContent='存储受限，请下载报告。'}}
$(location.hash==='#official'?'observed':'demo').click()
})()
