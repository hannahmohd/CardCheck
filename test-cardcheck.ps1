$ErrorActionPreference='Stop'
$test=@'
function log(s){let p=document.createElement('pre');p.textContent=JSON.stringify(s);document.body.append(p)}
window.onerror=(m,u,n)=>log([m,n]);
function check(name,c,custom=false){let r=analyze(c,demo[0],custom,800);log([name,r.title,r.changed.map(a=>a.name),r.metrics])}
function single(name,c,expected){
 let r=inspect(c,800);log([name,r.title===expected?'PASS':'FAIL',r.title,r.checks.map(row=>row[2])]);
}
single('new number',sample(0,'012345'),'Genuine');
single('new mismatch',sample(0,'987654','681039'),'Fake');
single('one digit',sample(0,'987654','987655'),'Suspicious');
single('unknown',warp(demo[0],full(demo[0]).reverse()),'No visual flags');
single('unreadable',canvas(),'Retake needed');
let uni=canvas(),u=uni.getContext('2d');
u.fillStyle='#fff';u.fillRect(0,0,W,H);u.fillStyle='#572385';u.fillRect(0,0,180,H);
u.font='bold 35px Arial';u.fillText('Westbridge College',230,100);u.fillText('Student ID  A1098',230,200);
single('college without barcode',uni,'No visual flags');
let bx=240;u.fillStyle='black';
for(let mask of [148,265,289,52,100,292,148]){
 for(let bit=8;bit>=0;bit--){
  let size=mask&(1<<bit)?8:3;
  if(bit%2===0)u.fillRect(bx,300,size,70);
  bx+=size;
 }
 bx+=3;
}
for(let [input,expected] of [['','No visual flags'],['A1098','ID numbers match'],['A1234','Suspicious']]){
 let r=inspect(uni,800,input);log(['barcode',r.title===expected&&r.code==='A1098'?'PASS':'FAIL',r.title,r.code]);
}
let v=canvas(H,W),vg=v.getContext('2d');vg.translate(0,W);vg.rotate(-Math.PI/2);vg.drawImage(uni,0,0);
setSource(v,'vertical.png');log(['portrait',current.code==='A1098'&&current.title==='No visual flags'&&$('view').height===800?'PASS':'FAIL',current.title]);
single('generic copy',cloneCampus(uni),'Suspicious');
function cloneCampus(c){
 let a=draw(canvas(),c),g=a.getContext('2d'),t=g.createImageData(60,60);
 for(let i=0;i<t.data.length;i++)t.data[i]=i%4===3?255:Math.floor((Math.sin(i*i)*.5+.5)*255);
 g.putImageData(t,20,40);g.putImageData(t,600,120);return a;
}
let clone=draw(canvas(),demo[0]),cg=clone.getContext('2d'),tex=cg.createImageData(100,100);
for(let i=0;i<tex.data.length;i++)tex.data[i]=i%4===3?255:Math.floor((Math.sin(i*i)*.5+.5)*255);
cg.putImageData(tex,70,160);cg.putImageData(tex,600,140);
single('copied patch',clone,'Suspicious');
check('optional reference',demo[2]);
let raw=Uint8Array.from(atob(demo[2].toDataURL().split(',')[1]),ch=>ch.charCodeAt(0));loadFile(new File([raw],'card.png',{type:'image/png'})).then(()=>log(['upload',filename,current.title]));demo.forEach((c,i)=>{choose(i);log([i,current.title,current.changed.map(a=>a.zone[0])])});
check('custom',demo[2],true);
let pic=canvas(1100,740),ctx=pic.getContext('2d');ctx.fillStyle='#444';ctx.fillRect(0,0,1100,740);ctx.drawImage(demo[0],150,110);
log(detect(pic));check('desk',warp(pic,detect(pic)));
let photo=draw(canvas(),demo[0]);photo.getContext('2d').drawImage(demo[0],330,10,210,260,34,132,218,262);check('swapped',photo);
check('blank',canvas());check('unrelated',warp(demo[0],full(demo[0]).reverse()));
let img=new Image();img.onload=()=>{check('jpeg',draw(canvas(),img));single('compressed',draw(canvas(),img),'Genuine');log('done')};img.src=demo[0].toDataURL('image/jpeg',.65);
'@
$html=Get-Content -Raw -Encoding utf8 CardCheck.html
$html.Replace('</script>',"$test</script>") | Set-Content -Encoding utf8 test.html
$url=([System.Uri](Resolve-Path test.html).Path).AbsoluteUri
$profile=Join-Path $env:TEMP 'CardCheckOfflineTestProfile'
& 'C:\Program Files\Google\Chrome\Application\chrome.exe' --headless --no-first-run --disable-background-networking --disable-gpu "--user-data-dir=$profile" --virtual-time-budget=3000 --window-size=1360,950 --dump-dom $url 2>$null | ForEach-Object { [regex]::Matches($_,'<pre>.*?</pre>') | ForEach-Object Value }
