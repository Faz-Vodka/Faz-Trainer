// Reconstruct build 35 and compare it with the optimized HUD without modifying the working tree.
import {mkdirSync, readFileSync, writeFileSync, copyFileSync} from 'node:fs';
import {execFileSync} from 'node:child_process';
import assert from 'node:assert/strict';
const path='maintenance/native/libd4ext_dual.cpp';
const out='build/checks/perfaudit';
mkdirSync(out+'/maintenance/native',{recursive:true});
copyFileSync(path,out+'/'+path);
execFileSync('git',['-c','core.autocrlf=false','apply','--reverse','--directory='+out,'maintenance/tests/hud-idle.patch']);
copyFileSync(path,out+'/candidate.cpp');
const before=readFileSync(out+'/'+path,'utf8'), after=readFileSync(path,'utf8');
function span(a,b,src=before) {
    const i=src.indexOf(a),j=src.indexOf(b,i);
    assert(i>=0 && j>i,a);
    return src.slice(i,j);
}
const tick=src=>span('static void tickNitroAndHud(', 'static int getCurrentDrivenVeh(',src);
assert(before.replace(tick(before),tick(after))===after,'changes outside HUD');
const names=[...new Set([...tick(before).matchAll(/d4off::(\w+)/g)].map(x=>x[1]))];
const stub=`
using uint32_t=unsigned; using int32_t=int; using uintptr_t=unsigned; using size_t=unsigned; using int16_t=short;
namespace d4off {enum { ${names.join(',')} };}
namespace std {
enum {memory_order_acquire,memory_order_relaxed,memory_order_release};
float min(float a,float b){return b<a?b:a;} float max(float a,float b){return a<b?b:a;}
bool isfinite(float f){return __builtin_isfinite(f);} float fabs(float f){return __builtin_fabsf(f);}
}
struct Cell {unsigned v; unsigned load(int){return v;} void store(unsigned x,int){v=x;}};
struct Gamepad {Cell nitroArmed,nitroHeld,nitroMask,nitroToggleSeq;} g_gpCfg;
Cell g_nitroFxInsts[8],g_nitroFxColorRgb,g_nitroPtfxHooked;
struct State {
${span('    bool  speedoHudOn =','    // Non-blocking multi-frame streaming Teleport Engine')}
    float torqueMult=1, powerMult=0;
    bool vehInfRocketOn=false,vehSlidyTyresOn=false,vehReduceGripOn=false;
} g_st;
${span('struct D4NitroHudShm {','static constexpr int MAX_NITRO_FX')}
D4NitroHudShm hud, *g_nitroShm=&hud;
D4NitroHudShm* ensureNitroHudShm(){return &hud;}
int frame,mode,dtReads,lookups,commands,uiChecks,build;
unsigned effects[128];
float delta;
bool isBuild161(){return build==0;}
bool isTeleportInProgress(){return mode==3 && frame%600==330;}
unsigned ptrArg(const char*){return 1;}
unsigned f2u(float f){return __builtin_bit_cast(unsigned,f);}
struct ScrVec3 {float x,y,z;};
ScrVec3 callVec3(int,int,int){return {0,14,0};}
template<class... T> void callVoid(int op,T... args){
    unsigned data[]={unsigned(op),unsigned(args)...};
    for(unsigned v:data) effects[commands++]=v;
}
float callFloat(int op,int=0){
    if(op==d4off::GET_FRAME_TIME){++dtReads;return delta;}
    if(op==d4off::GET_ENTITY_SPEED)return 15;
    return 55;
}
int callInt(int op,int,int=0){
    if(op==d4off::GET_PED_IN_VEHICLE_SEAT) return mode==3 && frame%600>=540 ? 9:1;
    return 2;
}
bool callBool(int op,int=0,int=0){
    if(op==d4off::IS_PAUSE_MENU_ACTIVE){++uiChecks;return mode==3 && frame%600/20==7;}
    if(op==d4off::IS_SCREEN_FADING_IN)return mode==3 && frame%600/20==15;
    if(op==d4off::IS_ENTITY_DEAD)return mode==3 && frame%600==420;
    return op==d4off::DOES_ENTITY_EXIST || op==d4off::HAS_NAMED_PTFX_ASSET_LOADED ||
           op==d4off::DOES_PARTICLE_FX_LOOPED_EXIST || op==d4off::IS_VEHICLE_ON_ALL_WHEELS;
}
alignas(8) unsigned char car[0xa00],dmg[0xa00];
unsigned resolveEntityPtr(unsigned,int){++lookups;return (unsigned)car;}
unsigned resolvePtfxEffectInst(unsigned,int){return 1;}
void refreshContinuousFlag(){}
void restoreNitroVehPerf(int veh){callVoid(100,veh);}
void startNitroExhaustFx(unsigned,int veh,int level,int color){
    callVoid(101,veh,level,color);g_st.nitroFxCount=1;g_st.nitroFxHandles[0]=1;
}
void stopNitroExhaustFx(){callVoid(102);g_st.nitroFxCount=0;}
${span('static void resetNitroSession(bool','static void startNitroExhaustFx(')}
`;
const run=`
extern "C" unsigned step(int f,int m,int b,float dt,int level,int touch){
    frame=f;mode=m;build=b;delta=dt;commands=0;
    const int k=f%600;
    bool mixed=m==3;
    int veh=m==4 || (mixed && k>=470 && k<500)?0:(mixed && k>=250 ? 8:7);
    g_st.speedoHudOn=m==1 || m==2 || (mixed && k>=205 && k<455);
    g_st.nitroOn=m!=2;
    g_st.vehInfRocketOn=mixed && k>=305 && k<370;
    hud.wantTelemetry=(g_st.speedoHudOn || (mixed && k==204)?1:0) | (g_st.nitroOn?2:0);
    hud.nitroConfig=level | ((f/100%9)<<3) | (g_st.nitroOn?128:0) | (touch<<8);
    hud.nitroPressed=mixed && ((k>=5 && k<105) || (k>=270 && k<340));
    if(mixed && (k==5 || k==105 || k==270 || k==340)) ++hud.nitroToggleSeq;
    g_gpCfg.nitroHeld.v=mixed && k==380;
    int trans=b?0x8b0:0x890;
    *reinterpret_cast<short*>(car+trans)=4;
    *reinterpret_cast<float*>(car+trans+64)=0.73f;
    *reinterpret_cast<unsigned*>(car+(b?0x848:0x838))=(unsigned)dmg;
    *reinterpret_cast<float*>(dmg+(b?0x928:0x908))=830.f;
    tickNitroAndHud(1,f,1,veh);
    return (unsigned)&hud;
}
extern "C" int result(int i){
    switch(i){
      case 0:return dtReads;case 1:return lookups;case 2:return uiChecks;
      case 3:return commands;case 4:return (int)effects;case 5:return (int)&g_st;
      case 6:return sizeof(g_st);default:return (int)&g_gpCfg;
    }
}`;
function compile(tag,src) {
   const base=out+'/'+tag;
   writeFileSync(base+'.cpp',stub+tick(src)+run);
   execFileSync(process.argv[2],['--target=wasm32-unknown-unknown','-std=c++17','-O2','-nostdlib',
       '-Wl,--no-entry','-Wl,--global-base=131072','-Wl,--export=step','-Wl,--export=result','-mbulk-memory',base+'.cpp','-o',base+'.wasm']);
   return new WebAssembly.Module(readFileSync(base+'.wasm'));
}
const old=compile('old',before),opt=compile('opt',after);
const scenarios=['NOS only','both','speedometer only','mixed','on foot'];
let frames=0;
function compare(m,b,level,touch,dt){
    const [a,c]=[old,opt].map(mod=>new WebAssembly.Instance(mod).exports);
    const bytes=(x,addr,n)=>Buffer.from(x.memory.buffer,addr,n);
    let boosts=0,refills=0,prev=1;
    for(let i=0;i<1800;i++){
        const ha=bytes(a,a.step(i,m,b,dt,level,touch),96);
        const hc=bytes(c,c.step(i,m,b,dt,level,touch),96);
        assert.equal(hc.readInt32LE(12),ha.readInt32LE(12));
        assert.equal(a.result(3),c.result(3));
        assert(a.result(3)<128);
        for(const [id,len] of [[4,a.result(3)*4],[5,a.result(6)],[7,16]]){
            assert(bytes(a,a.result(id),len).equals(bytes(c,c.result(id),len)), 'state/effects frame '+i);
        }
        // Exclude only the three unpublished gauges when speedometer is disabled.
        if(!(ha.readUInt32LE(32)&1)) {
            assert(ha.subarray(0,64).equals(hc.subarray(0,64)) && ha.subarray(76).equals(hc.subarray(76)));
        } else assert(ha.equals(hc),'telemetry frame '+i);
        if((ha.readUInt32LE(8)&1) && !(ha.readUInt32LE(8)&8) && (ha.readUInt32LE(32)&1)){
            assert.equal(hc.readInt32LE(68),4); assert.equal(hc.readInt32LE(72),83);
        }
        boosts+=!!(hc.readUInt32LE(8)&16);
        const cur=hc.readFloatLE(20); if(cur>prev)refills++;prev=cur;
        frames++;
    }
    assert.equal(a.result(2),c.result(2));
    if(m===0 || m===1){assert.equal(a.result(0),1800);assert.equal(c.result(0),0);}
    if(m===0){assert.equal(a.result(1),1800);assert.equal(c.result(1),0);}
    if(m===1 || m===2)assert.equal(c.result(1),1800);
    if(m===3)assert(boosts && refills && c.result(0)>0);
    return {scenario:scenarios[m],timeBefore:a.result(0),timeAfter:c.result(0),
        gaugesBefore:a.result(1),gaugesAfter:c.result(1),pauseChecks:a.result(2),boosts,refills};
}
const results=scenarios.map((_,m)=>compare(m,0,2,0,1/60));
for(const b of [0,1]) for(const level of [0,1,2,3,4]) for(const toggle of [0,1])
    for(const dt of [1/30,1/60,1/120,0.002,0.08]) compare(3,b,level,toggle,dt);
console.table(results);
console.log('PASS',frames,'compared frames');
writeFileSync(out+'/results.json',JSON.stringify({frames,results},null,2)+'\n');
