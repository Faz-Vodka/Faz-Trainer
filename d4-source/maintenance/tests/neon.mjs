// Exercise the actual controller with a deterministic native dispatcher.
import {readFileSync, writeFileSync} from 'node:fs';
import {execFileSync} from 'node:child_process';
import assert from 'node:assert/strict';
const src=readFileSync('maintenance/native/libd4ext_dual.cpp','utf8');
function span(a,b) {
 const i=src.indexOf(a), j=src.indexOf(b,i);
 assert(i>=0 && j>i,a);
 return src.slice(i,j);
}
const neon=span('static int readNeonMask','static bool capturePersonalVehicle');
const manual=span('    if (op == "ext_lsc_neon")','    if (op == "ext_lsc_plate_text")')
 .replace('if (op == "ext_lsc_neon")','')
 .replaceAll('return "OK"','return 1').replaceAll('return "NONE"','return 0').replaceAll('return "NO_VEH"','return -1');
const ops=[...new Set([...(neon+manual).matchAll(/d4off::(\w+)/g)].map(m=>m[1]))];
assert(src.includes('if (g_st.rainbowNeonOn) tickRainbowNeon(veh,frame);'));
const code=`
using uint32_t=unsigned;
using int32_t=int;
namespace d4off {enum {${ops.join(',')}};}
namespace std {int clamp(int x,int a,int b){return x<a?a:x>b?b:x;}}
struct State {
${span('    bool rainbowNeonOn =','    // World / Time / HUD')}
} g_st;
struct Car {unsigned model;int mask,r,g,b;bool kit;};
Car cars[5]={{},{1,5,10,20,30,true},{2,0,0,0,0,false},{3,0,0,0,0,false},{4,2,1,2,3,true}};
int writes=0,kits=0,colours=0;
void refreshContinuousFlag(){}
int toInt(int* p,int i,int){return p[i];}
int ptrArg(int* p){return (int)p;}
unsigned callU32(int,int v){return cars[v].model;}
bool callBool(int op,int v,int i=0){
 return op==d4off::GET_VEHICLE_NEON_ENABLED ? ((cars[v].mask>>i)&1)!=0 : cars[v].model!=0;
}
void callVoid(int op,int v,int a,int b=0,int c=0){
 using namespace d4off;
 Car& car=cars[v];
 if(op==GET_VEHICLE_NEON_COLOUR){*(int*)a=car.r;*(int*)b=car.g;*(int*)c=car.b;}
 if(op==SET_VEHICLE_NEON_ENABLED){++writes;if(car.kit)car.mask=(car.mask&~(1<<a))|(b<<a);}
 if(op==SET_VEHICLE_NEON_COLOUR){++colours;car.r=a;car.g=b;car.b=c;}
 if(op==SET_VEHICLE_MOD_KIT){++kits;if(v!=3)car.kit=true;}
}
${neon}
int manual(int veh,int* p){${manual}}
#define CHECK(x) if(!(x))return __LINE__
extern "C" int test(){
 g_st.rainbowNeonOn=true;
 tickRainbowNeon(0,0);
 CHECK(!writes && !colours);
 for(int i=1;i<=300;i++)tickRainbowNeon(1,i);
 CHECK(writes==4 && kits==0 && colours==101 && cars[1].mask==15);
 tickRainbowNeon(2,301);
 CHECK(cars[1].mask==5 && cars[1].r==10 && cars[1].g==20 && cars[1].b==30);
 CHECK(cars[2].mask==15 && kits==1);
 tickRainbowNeon(0,302);
 CHECK(cars[2].mask==0);
 tickRainbowNeon(3,303);
 int prev=writes;
 for(int i=304;i<601;i++)tickRainbowNeon(3,i);
 CHECK(!g_st.neonSupported && writes==prev && cars[3].mask==0);
 tickRainbowNeon(4,601);
 cars[4].model=9;
 prev=writes;restoreNeon();CHECK(writes==prev);
 tickRainbowNeon(1,602);
 int fixed[]={0,300,-2,35,1},off[]={0,0,0,0,0};
 CHECK(manual(1,fixed)==1 && !g_st.rainbowNeonOn);
 CHECK(cars[1].r==255 && cars[1].g==0 && cars[1].b==35 && cars[1].mask==15);
 CHECK(manual(1,off)==1 && cars[1].mask==0);
 CHECK(manual(3,fixed)==0 && manual(0,fixed)==-1);
 return 0;
}`;
const out='build/checks/neon';
writeFileSync(out+'.cpp',code);
execFileSync(process.argv[2],['--target=wasm32-unknown-unknown','-std=c++17','-O0','-nostdlib',
 '-Wl,--no-entry','-Wl,--export=test','-mbulk-memory',out+'.cpp','-o',out+'.wasm']);
const {instance}=await WebAssembly.instantiate(readFileSync(out+'.wasm'));
assert.equal(instance.exports.test(),0,'neon.cpp line');
console.log('PASS Neon vehicle switching, partial restore, no repeated kit writes, fixed colour, off, unsupported and stale handles');
