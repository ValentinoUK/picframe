const fs=require('node:fs');const vm=require('node:vm');const assert=require('node:assert/strict');const path=require('node:path');
const ctx=vm.createContext({});vm.runInContext(fs.readFileSync(path.join(__dirname,'..','Model.js'),'utf8').replace(/^\.pragma library\s*/,''),ctx);
assert.equal(ctx.styles.length,14);assert.equal(new Set(ctx.styles.map(s=>s.id)).size,14);
let d=ctx.normalize({});assert.equal(d.style,'themeGlass');assert.equal(d.autoSize,true);assert.equal(d.frameOpacity,55);
assert.ok(Math.abs(ctx.responsiveWidth(d,1920,1080,ctx.frameStyle(d.style))-345.6)<0.001);assert.ok(Math.abs(ctx.responsiveWidth(d,2560,1440,ctx.frameStyle(d.style))-460.8)<0.001);
assert.equal(ctx.normalize({version:1,width:350,style:'black',x:20}).autoSize,false);assert.equal(ctx.normalize({version:1,x:20}).relativeX,-1);
assert.equal(ctx.normalize({sizePercent:999,frameOpacity:-1}).sizePercent,45);assert.equal(ctx.normalize({frameOpacity:-1}).frameOpacity,0);
assert.equal(ctx.position(20,-1,100),20);assert.equal(ctx.position(20,500,100),50);assert.equal(ctx.relativePosition(60,100),600);
for(const style of ctx.styles)for(const shape of ['portrait','square','landscape'])for(const [w,h] of [[1280,720],[1920,1080],[2560,1440],[3840,2160],[720,1280]]){const s=ctx.normalize({shape,sizePercent:45});const width=ctx.responsiveWidth(s,w,h,style);const height=(width-style.pad*2)/ctx.ratio(shape)+style.pad*2+style.bottom;assert.ok(width<=w-16);assert.ok(height<=h-16+0.001);}
assert.equal(ctx.german('auto','de_DE'),true);assert.equal(ctx.german('en','de_DE'),false);
console.log('PicFrame model tests passed.');

for(let r=0;r<3;r++)for(let c=0;c<3;c++) {const p=ctx.anchorPosition(r,c);assert.equal(p.relativeX,[30,500,970][c]);assert.equal(p.relativeY,[30,500,970][r]);assert.equal(p.shown,true);}
console.log('Nine quick positions passed.');
for(const [locale, expected] of [['de_DE','de'],['en_GB','en'],['fr_FR','fr'],['pt_BR','pt-BR'],['pt-PT','pt-BR'],['es_ES','es'],['nl_NL','en']]) assert.equal(ctx.activeLanguage('auto',locale),expected);
for(const language of ['de','en','fr','pt-BR','es']) {assert.equal(ctx.normalize({language}).language,language);assert.equal(ctx.activeLanguage(language,'de_DE'),language);}
assert.equal(ctx.translate('fr','Einstellungen','Settings'),'Paramètres');
assert.equal(ctx.translate('pt-BR','Einstellungen','Settings'),'Configurações');
assert.equal(ctx.translate('es','Einstellungen','Settings'),'Ajustes');
for(const language of ['fr','pt-BR','es']) {assert.equal(Object.keys(ctx.translations[language]).length,72);assert.ok(ctx.translate(language,'Euer Anjo ❤️','Yours, Anjo ❤️').endsWith('❤️'));}
console.log('Five languages and About signatures passed.');
