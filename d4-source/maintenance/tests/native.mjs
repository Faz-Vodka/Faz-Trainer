// Exercise the actual helper bodies without loading an Android library on Windows.
// The world, native dispatcher and delayed camManager::Update() rendering state are simulated.
import {readFileSync, writeFileSync, mkdirSync} from 'node:fs';
import {execFileSync} from 'node:child_process';
import {strict as assert} from 'node:assert';
const source = readFileSync('maintenance/native/libd4ext_dual.cpp', 'utf8');
function section(a,b) {
    const i=source.indexOf(a), j=source.indexOf(b,i);
    assert(i>=0 && j>i, a);
    return source.slice(i,j);
}
const helpers=section('static constexpr int kWardProbeLimit','static bool hasAnyPedPropSlot')+
    section('static void stopTopDown() {','static std::string handleCommand(');
// Exercise the same defaults, user selection and three dispatches as the game worker.
const trafficTick=section('    if (g_st.customVehDensity >= 0.0f) {','    if (g_st.customPedDensity >= 0.0f) {');
const trafficSet=section('        g_st.customVehDensity = (std::fabs','        refreshContinuousFlag();');
const trafficInit=section('    float customVehDensity =','    float customPedDensity =');
assert(!/customVehDensity|VEHICLE_DENSITY_MULTIPLIER/.test(section('void LowMemoryEngine::onTrimMemory(', '    // Read-only streaming pressure sampling')));
const nativeIds=[...new Set([...(helpers+trafficTick).matchAll(/d4off::(\w+)/g)].map(m=>m[1]))];
const tests=`
using int64_t = long long;
using uint32_t = unsigned;
namespace std {
enum {memory_order_acquire};
float fabs(float x){return __builtin_fabsf(x);}
int min(int a,int b){return a<b?a:b;}
bool isfinite(float x){return __builtin_isfinite(x);}
}
namespace d4off {enum { ${nativeIds.join(',')} };}
using namespace d4off;
#define LOGE(...) ((void)0)
struct ScrVec3 {float x,y,z;};
struct {
 ${trafficInit}
 int topDownCam=-1, topDownStartFrame=-1;
 bool topDownRendered=false, topDownConfirmed=false;
 float topDownCurHeight=36.0f;
 int cutState=0, freeCamHandle=-1, cinematicCamOn=0;
 unsigned pendingSpawnHash=0;
 int pendingSpawnType=0, pendingSpawnFlags=0, pendingSpawnHeritagePreset=0;
 int pendingSpawnTicks=0,pendingCloneSrc=0, spawnOwnerPed=0;
 unsigned spawnOwnerModel=0,spawnPrevModel=0;
} g_st;
struct { bool load(int) {return true;} } g_gpThreadStarted;
enum {EV_CAMERA_CHANGED=101,EV_SPAWN_FAILED=102};
int failed=0, changed=0;
void gpEnqueueEvent(int id,int arg=0){if(id==102)failed++;else changed++;}
int probes=0, textures=0, goodD=0, goodT=0;
int render=-1, pendingRender=-1, exists=0, created=0, destroyed=0, stops=0, released=0;
bool delayedCamCommit=false;
bool scene=false,dead=false,gameplay=true,inVeh=false;
float vehSpeed=0.0f, lastCamZ=0.0f, lastCamPitch=0.0f;
void refreshContinuousFlag(){}
bool isRespawnInProgress(){return false;}
bool isCutsceneOrSwitchActive(){return scene;}
int f2u(float x){union{float f;int i;} u{x}; return u.i;}
float u2f(int x){union{int i;float f;} u{x}; return u.f;}
int ptrArg(const char*){return 0;}
int callInt(int id,int a=0,int b=0,int c=0) {
 if(id==GET_NUMBER_OF_PED_TEXTURE_VARIATIONS){probes++;return 22;}
 if(id==GET_NUMBER_OF_PED_PROP_TEXTURE_VARIATIONS){probes++;return c==goodD?2:0;}
 if(id==GET_RENDERING_CAM)return render;
 if(id==CREATE_CAM){created++;exists=1;return 13;}
 if(id==GET_VEHICLE_PED_IS_IN)return inVeh?8:0;
 return -1;
}
float callFloat(int id,int a=0){
 if(id==GET_ENTITY_SPEED)return a==8?vehSpeed:0.0f;
 return 0.0f;
}
bool callBool(int id,int a=0,int b=0,int c=0,int d=0){
 if(id==IS_PED_COMPONENT_VARIATION_VALID){textures++;return c==goodD && d==goodT;}
 if(id==DOES_ENTITY_EXIST)return a==7 || a==8;
 if(id==IS_ENTITY_A_VEHICLE)return a==8;
 if(id==IS_ENTITY_DEAD)return dead;
 if(id==IS_PED_IN_ANY_VEHICLE)return inVeh;
 if(id==DOES_CAM_EXIST)return exists && a==13;
 if(id==IS_GAMEPLAY_CAM_RENDERING)return gameplay;
 return false;
}
unsigned callU32(int id,int a){return a==8?123u:0u;}
ScrVec3 callVec3(int,int,int){return {1,2,3};}
int trafficCalls=0, trafficMask=0;
float lastTraffic=-1;
void callVoid(int id,int a=0,int b=0,int c=0,int d=0,int e=0,int f=0){
 if(id==SET_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME || id==SET_RANDOM_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME ||
    id==SET_PARKED_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME){
    trafficCalls++;
    trafficMask|=id==SET_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME?1:id==SET_RANDOM_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME?2:4;
    lastTraffic=u2f(a);
 }
 if(id==RENDER_SCRIPT_CAMS){
  if(!a){stops++; render=-1; pendingRender=-1;}
  else if(delayedCamCommit){pendingRender=13;} // Real GTA V behavior: ms_RenderedCamera updates in camManager::Update() AFTER script tick!
  else {render=13; pendingRender=13;}
 }
 if(id==SET_CAM_COORD){lastCamZ=u2f(d);}
 if(id==SET_CAM_ROT){lastCamPitch=u2f(b);}
 if(id==DESTROY_CAM){if(a!=13)__builtin_trap();destroyed++;exists=0;}
 if(id==SET_MODEL_AS_NO_LONGER_NEEDED)released++;
}
void simulateCamManagerUpdate(){ if(pendingRender!=-1 && exists){ render=pendingRender; pendingRender=-1; } }
${helpers}
#define CHECK(x) if(!(x))return __LINE__
void setTraffic(float v){ ${trafficSet} }
void trafficFrame(){ ${trafficTick} }
extern "C" int test() {
 for(int i=0;i<1200;i++) trafficFrame();
 CHECK(trafficCalls==0);
 for(int i=0;i<=10;i++){
   float value=i*0.2f;
   trafficCalls=trafficMask=0;
   setTraffic(value);
   trafficFrame();
   CHECK(i==5 ? trafficCalls==0 : (trafficMask==7 && trafficCalls==3 && lastTraffic==value));
 }
 setTraffic(1.0f);
 trafficCalls=0;
 for(int i=0;i<1200;i++) trafficFrame();
 CHECK(trafficCalls==0);
 int t;
 CHECK(wardIndex(0,17,-1)==16);
 CHECK(wardIndex(2147483646,2147483647,2)==1);
 CHECK(findNearestValidDrawableWithTex(7,2,0,0,1,t)==-1);
 goodD=98001;goodT=4;
 CHECK(findNearestValidDrawableWithTex(7,2,98001,100000,1,t)==98001 && t==4);
 CHECK(findNearestValidDrawableWithTex(7,2,98003,100000,-1,t)==98001);
 probes=textures=0;
 CHECK(findNearestValidDrawableWithTex(7,2,0,100000,1,t)==-1 && probes==32 && textures==512);
 CHECK(findNearestValidProp(7,2,98001,100000,1)==98001);
 CHECK(findNearestValidProp(7,2,0,100000,1)==-1);
 goodT=4095;
 CHECK(findNearestValidTexture(7,2,goodD,0,4096,-1)==4095);
 CHECK(findNearestValidTexture(7,2,goodD,0,4096,1)==-1);
 CHECK(validSpawnVehicle(8,123) && !validSpawnVehicle(8,124));
 CHECK(!validSpawnVehicle(0,123) && !validSpawnVehicle(7,123) && !validSpawnVehicle(99,123));
 g_st.pendingSpawnType=6;g_st.pendingSpawnHash=123;g_st.spawnOwnerPed=7;
 g_st.pendingSpawnTicks=180;g_st.pendingSpawnFlags=31;g_st.pendingCloneSrc=8;
 finishSpawn("timeout");finishSpawn();
 CHECK(failed==1 && released==1 && !g_st.spawnOwnerPed && !g_st.pendingSpawnHash);
 CHECK(!g_st.pendingSpawnType && !g_st.pendingSpawnTicks && !g_st.pendingSpawnFlags && !g_st.pendingCloneSrc);

 // 1. Realistic delayed camManager::Update() lifecycle (proves the same-frame self-destruction bug is fixed!)
 delayedCamCommit=true;
 int f=1000;
 for(int i=0;i<500;i++){
   CHECK(updateTopDown(7,true,f));
   CHECK(render==-1 && g_st.topDownCam==13);           // Not yet promoted by camManager::Update()
   CHECK(lastCamPitch==-89.0f && lastCamZ==37.0f);     // -89 deg (no gimbal lock) & 3+34m on foot
   CHECK(updateTopDown(7,false,f));                    // Same-frame tickContinuous MUST NOT destroy camera!
   CHECK(g_st.topDownCam==13 && exists==1);
   CHECK(updateTopDown(7,false,f+1));                  // Frame+1 before camManager::Update() still in grace
   simulateCamManagerUpdate();                         // Engine promotes script cam -> ms_RenderedCamera
   CHECK(render==13);
   CHECK(updateTopDown(7,false,f+2) && g_st.topDownConfirmed);
   stopTopDown();stopTopDown();
   CHECK(render==-1 && g_st.topDownCam==-1 && !g_st.topDownConfirmed);
   f+=10;
 }
 CHECK(created==500 && destroyed==500 && stops==500 && changed==500);

 // 2. Immediate same-frame ON -> OFF before camManager::Update() MUST still call RENDER_SCRIPT_CAMS(0)
 CHECK(updateTopDown(7,true,f));
 CHECK(render==-1 && pendingRender==13);
 stopTopDown();
 CHECK(stops==501 && destroyed==501 && pendingRender==-1 && g_st.topDownCam==-1);

 // 3. Grace timeout if engine never promotes camera after >6 frames
 CHECK(updateTopDown(7,true,f));
 CHECK(updateTopDown(7,false,f+6));
 CHECK(!updateTopDown(7,false,f+7));
 stopTopDown();
 CHECK(stops==502 && destroyed==502);

 // 4. Vehicle speed-aware height scaling
 inVeh=true; vehSpeed=30.0f;
 CHECK(updateTopDown(7,true,f));
 CHECK(lastCamZ>=60.9f && lastCamZ<=61.1f); // 3 + 46 + min(14, 30*0.4=12) = 61
 simulateCamManagerUpdate();
 CHECK(updateTopDown(7,false,f+1) && g_st.topDownConfirmed);
 stopTopDown();
 inVeh=false; vehSpeed=0.0f;
 CHECK(stops==503 && destroyed==503);

 // 5. Third-party script camera takeover yields WITHOUT calling RENDER_SCRIPT_CAMS(0)
 CHECK(updateTopDown(7,true,f));
 simulateCamManagerUpdate();
 CHECK(updateTopDown(7,false,f+1));
 render=99;
 CHECK(!updateTopDown(7,false,f+2));
 stopTopDown();
 CHECK(render==99 && stops==503 && destroyed==504);

 // 6. Preconditions & death cleanup
 CHECK(!updateTopDown(7,true,f+3));
 render=-1;gameplay=false;CHECK(!updateTopDown(7,true,f+3));
 gameplay=true;scene=true;CHECK(!updateTopDown(7,true,f+3));
 scene=false;g_st.freeCamHandle=11;CHECK(!updateTopDown(7,true,f+3));
 g_st.freeCamHandle=-1;CHECK(updateTopDown(7,true,f+3));
 simulateCamManagerUpdate();
 dead=true;
 CHECK(!updateTopDown(7,false,f+4));stopTopDown();CHECK(stops==504);
 return 0;
}`;
mkdirSync('build/checks',{recursive:true});
writeFileSync('build/checks/mock.cpp',tests);
execFileSync(process.argv[2],['--target=wasm32-unknown-unknown','-std=c++17','-O0','-nostdlib','-Wl,--no-entry','-Wl,--export=test','build/checks/mock.cpp','-o','build/checks/mock.wasm']);
const {instance}=await WebAssembly.instantiate(readFileSync('build/checks/mock.wasm'));
assert.equal(instance.exports.test(),0,'mock.cpp failed at line');
console.log('PASS traffic defaults, 11 density steps, reset, native helpers with delayed camManager::Update() + 500 camera cycles');
