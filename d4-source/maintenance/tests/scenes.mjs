// Compile the production scene/streaming guard helpers with simulated model and entity APIs.
import {readFileSync,writeFileSync} from 'node:fs';
import {execFileSync} from 'node:child_process';
import {strict as assert} from 'node:assert';
const src=readFileSync('maintenance/native/libd4ext_dual.cpp','utf8');
function extract(begin,end){
  const i=src.indexOf(begin),j=src.indexOf(end,i);
  assert(i>=0 && j>i,begin);
  return src.slice(i,j);
}
const scenes=extract('static bool validPlacement(', 'static void stopTopDown() {');
const ids=[...new Set([...scenes.matchAll(/d4off::(\w+)/g)].map(m=>m[1]))];
const code=`
#include <cstdint>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstring>
#include <vector>
#include <string>
#include <atomic>
#define LOGI(...) ((void)0)
bool legacy=true;
bool isBuild161(){return legacy;}
${extract('struct RscSortedChunk {','static bool installShaderSpuGuardLocked(')}
${extract('struct ScenePlacement {','struct EngineState {')}
struct State {
  int tpState=0,sceneTicks=0,sceneResult=0;
  unsigned pendingSpawnHash=0,sceneRequest=0;
  std::vector<ScenePlacement> scene;
  std::vector<int> sceneNew,spoonerSpawned;
} g_st;
struct ScrVec3 { float x,y,z; };
namespace d4off { enum Id {${ids.join(',')}}; }
using namespace d4off;
int spawned=0,released=0,removed=0;
bool loaded=true;
unsigned f2u(float v){return 0;}
void* ptrArg(int* ptr){return ptr;}
void refreshContinuousFlag(){}
bool isGen9StubVehicleHash(unsigned){return false;}
bool isRespawnInProgress(){return false;}
ScrVec3 callVec3(Id,int,int){return {1,2,3};}
unsigned callU32(Id,int){return 42;}
bool callBool(Id id,unsigned arg){
  if(id==HAS_MODEL_LOADED)return loaded;
  if(id==IS_MODEL_A_PED||id==IS_MODEL_A_VEHICLE)return false;
  return arg!=0;
}
template<class... A> int callInt(Id,A...){return ++spawned;}
template<class... A> void callVoid(Id id,A...){
 if(id==SET_MODEL_AS_NO_LONGER_NEEDED)released++;
 if(id==DELETE_ENTITY)removed++;
}
${scenes}
int main(){
  std::string a="1,42,1.000,2.000,3.000,1.000,2.000,3.000";
  for(const char* bad:{"","2,0,1,2,3,0,0,0","1,42,1,2,3,0,0,400","3,12,nan,0,0,0,0,0","1,2,3","1,2,3,4,5,6,7,8;"}) {
      std::vector<ScenePlacement> temp;
      assert(!parseScene(bad,temp));
  }
  assert(parseScene(a+";"+a,g_st.scene));
  tickScene();assert(spawned==0);
  tickScene();assert(spawned==1 && g_st.spoonerSpawned.empty());
  tickScene();tickScene();
  assert(g_st.sceneResult==1 && released==2 && spawned==2);
  assert(captureScene()=="SCENE:"+a+";"+a);
  assert(parseScene(a+";"+a,g_st.scene));tickScene();tickScene();loaded=false;
  for(int i=0;i<260;i++)tickScene();
  assert(g_st.sceneResult==-1 && removed==1 && released==4 && g_st.spoonerSpawned.size()==2);
  alignas(8) uint8_t rsc[0x1040]={},data[512]={};
  rsc[0x1020]=1;
  auto* dc=reinterpret_cast<RscSortedChunk*>(rsc+0x820);
  *dc={reinterpret_cast<uintptr_t>(data),sizeof(data)};
  void* shaders[]={data,data+64};
  for(int i=0;i<2;i++){
     auto* ptr=data+64*i; uintptr_t target=reinterpret_cast<uintptr_t>(data+128+128*i);
     std::memcpy(ptr,&target,8); ptr[0x13]=128; ptr[0x16]=16;
  }
  hookedPlaceShader(nullptr,rsc,shaders,2);
  assert(data[19]==128 && data[83]==128);
  data[256+17]=5; legacy=false;
  hookedPlaceShader(nullptr,rsc,shaders,2);
  assert(data[19]==128 && data[83]==0);
  legacy=true;data[83]=128;
  hookedPlaceShader(nullptr,rsc,shaders,2);
  assert(data[19]==0 && data[83]==0);
  std::puts("PASS native scene capture, staged restore, timeout rollback and mixed shader group");
}`;
const dst=process.argv[3];
writeFileSync(dst+'.cpp',code);
execFileSync(process.argv[2],['--target=x86_64-linux-android30','-std=c++17','-static-libstdc++',dst+'.cpp','-o',dst],{stdio:'inherit'});
