// Single-threaded diagnostic. The engine calls, clock, atomics and allocator are simulated.
import { readFileSync, mkdirSync, writeFileSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
import { resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import assert from 'node:assert/strict';

const src = readFileSync(new URL('../native/libd4ext_dual.cpp', import.meta.url), 'utf8');
const out = fileURLToPath(new URL('../../build/checks/performance/', import.meta.url));
mkdirSync(out, {recursive: true});
const path = resolve(out, 'pressure25-optimized');
const clang = process.argv[2] || resolve(process.env.ANDROID_HOME ||
  process.env.ANDROID_SDK_ROOT || 'Android/Sdk',
  'ndk/android-ndk-r27d/toolchains/llvm/prebuilt/windows-x86_64/bin/clang++.exe');
function section(a, b) {
  const i = src.indexOf(a), j = src.indexOf(b, i);
  assert(i >= 0 && j > i, 'Missing source section ' + a);
  return src.slice(i, j);
}
const tick = section('void LowMemoryEngine::tick(int frame)', 'static void stopGhostRiderVehFx');
const ops = [...new Set(Array.from(tick.matchAll(/d4off::(\w+)/g), m => m[1]))];
const code = `
using int32_t=int; using uint32_t=unsigned; using uint8_t=unsigned char;
using int64_t=long long; using uint64_t=unsigned long long;
using uintptr_t=unsigned; using size_t=unsigned long long;
namespace std {
 enum {memory_order_relaxed,memory_order_acquire,memory_order_release,memory_order_acq_rel};
 template<typename T> struct atomic {
   T v;
   T load(int) const {return v;}
   void store(T x,int){v=x;}
   void fetch_or(T x,int){v|=x;}
   T exchange(T x,int){T old=v;v=x;return old;}
   bool compare_exchange_strong(T& old,T x,int){if(v!=old){old=v;return false;}v=x;return true;}
 };
}
struct ScrVec3 {float x,y,z;};
namespace d4off {enum {${ops.join(',')}};}
struct {int tpState=0,cutState=0;} g_st;
int checks, released, purges, pressure, peak, maxPurges, lastFrameReleased, safeClears, safeAudio, safeVfx;
int64_t ms;
bool legacy;
bool isBuild161(){return legacy;}
std::atomic<uintptr_t> g_gtavBase{1};
std::atomic<bool> g_hooked{true},g_hasContinuous{false};
void refreshContinuousFlag(){}
int callInt(int){return 1;}
bool callBool(int op,int=0){return op==d4off::DOES_ENTITY_EXIST || op==d4off::IS_SCREEN_FADED_IN;}
void callVoid(int op){
  if(op==d4off::CLEAR_HD_AREA) ++safeClears;
  if(op==d4off::RELEASE_AMBIENT_AUDIO_BANK || op==d4off::RELEASE_SCRIPT_AUDIO_BANK) ++safeAudio;
}
ScrVec3 callVec3(int,int,int){return {};}
bool isRespawnInProgress(){return false;}
size_t avail(void*){++checks;return 100;}
size_t used(void*,int){return pressure;}
bool del(void*,unsigned,void*,bool){++released;return true;}
using StrGetMemAvailFn=decltype(&avail);
using StrGetMemUsedFn=decltype(&used);
using StrDeleteLruFn=decltype(&del);
#define OFF_STR_GET_MEM_AVAIL ((uintptr_t)avail-1)
#define OFF_STR_GET_MEM_USED ((uintptr_t)used-1)
#define OFF_STR_DELETE_LRU ((uintptr_t)del-1)
#define OFF_STR_ALLOCATOR 0
#define OFF_STR_INFO 0
#define LOGI(...)
${section('struct LowMemoryEngine {','    static int64_t nowMs()')}
 static int64_t nowMs(){return ms;}
${section('    static int mapTrimSeverity(', '    static void purgeAllocatorHeap()')}
 static void purgeAllocatorHeap(){++purges;}
${section('    bool claimPurge(', 'static LowMemoryEngine g_lowMem;')}
using uint16_t=unsigned short;
// Execute the actual production parameter and pool code against small local buffers.
// tick() below still uses its standalone scheduling mock.
#define OFF_TEX_QUALITY 0
#define OFF_MIRROR_REFLECT_MSAA 4
#define OFF_VK_FREE_KEEP 5
#undef OFF_STR_ALLOCATOR
#define OFF_STR_ALLOCATOR 8
struct Params : public ::LowMemoryEngine {
    void applyEngineParams(uintptr_t,int,int);
};
${section('void LowMemoryEngine::applyEngineParams(', '// Coalesce all clothing edits').replace('LowMemoryEngine::applyEngineParams','Params::applyEngineParams')}
#undef OFF_STR_ALLOCATOR
#define OFF_STR_ALLOCATOR 0
${section('struct FwPoolSizeMapEntry {','using CGameConfigD0Fn')}
std::atomic<int> g_modPoolTier{0};
${section('static bool playerPool(', 'static const char* modPoolTierName(')}
int applyExtraMountsExpansion(uintptr_t,int){return 0;}
${section('static FwPoolSizeMapEntry* findPoolSizeEntry(', '    LOGI("PoolLimitGuard applied:')}
}
extern "C" int checkProfile(int tier,int old) {
    legacy=old;
    // Exercise mode transitions with every manual texture choice, including Ultra.
    Params guard{};
    guard.heavyPlayer.v=true;
    size_t mem[6]={};
    auto bytes=reinterpret_cast<uint8_t*>(mem);
    bytes[0]=2; bytes[4]=4; bytes[5]=1;
    mem[2]=1024ULL<<20; mem[4]=512ULL<<20;
    guard.applyEngineParams((uintptr_t)mem,0,100);
    if(bytes[0]!=2 || bytes[4]!=4 || bytes[5]!=0 || mem[2]!=(1024ULL<<20) ||
       mem[4]!=(512ULL<<20) || !guard.origStreamSaved) return 1;
    for(int step=1;step<=3;++step) {
        int mode=step%3;
        for(int texture=0; texture<=2; ++texture) {
            bytes[0]=texture;
            guard.applyEngineParams((uintptr_t)mem,mode,100);
            if(bytes[0]!=texture || bytes[4]!=4) return 9;
        }
    }
    guard.heavyPlayer.v=false;
    guard.releaseEmptyVkSlabs.v=true;
    bytes[5]=1;
    guard.applyEngineParams((uintptr_t)mem,0,100);
    if(bytes[0]!=2 || bytes[4]!=4 || bytes[5]!=0 || mem[2]!=(1024ULL<<20) ||
       mem[4]!=(512ULL<<20)) return 6;
    guard.heavyPlayer.v=true;
    if (guard.beginTrim(2, 0) != LowMemoryEngine::FLAG_MALLOPT_PURGE) return 7;
    if (guard.beginTrim(1, 0) != 0) return 8;
    if(!guard.claimPurge(1000,12000) || guard.claimPurge(12999,12000) ||
       !guard.claimPurge(13000,12000)) return 2;
    FwPoolSizeMapEntry map{0x9b36d076U,3000,nullptr};
    FwPoolSizeMapEntry tex{0x528acb56U,24000,&map};
    FwPoolSizeMapEntry model{0x68065b7aU,1000,&tex};
    FwPoolSizeMapEntry script{0x80cdd964U,1030,&model};
    FwPoolSizeMapEntry* head=&script;
    int cfg[220]={};
    cfg[0x31c/4]=485; cfg[0x320/4]=500;
    FwConfigManagerLayout mgr{nullptr,&head,1,4,0,(uint8_t*)cfg};
    g_modPoolTier.v=tier;
    applyModPoolLimits(&mgr);
    if(script.value<2048 || tex.value<57344 || model.value<16384) return 3;
    if(tier==-2) {
       if(map.value!=3000 || cfg[0x31c/4]!=485 || cfg[0x320/4]!=500) return 4;
    } else if(map.value<16384 || cfg[0x31c/4]<2048 || cfg[0x320/4]<768) return 5;
    return 0;
}
void LowMemoryEngine::applyEngineParams(uintptr_t,int m,int pct){if(pct!=100)__builtin_trap();appliedMode=m;appliedCeilingPct=pct;}
void LowMemoryEngine::cleanVfxDistant(int,bool wide){ safeVfx += wide ? 2 : 1; }
${section('void LowMemoryEngine::onTrimMemory(', 'void LowMemoryEngine::applyEngineParams(')}
${section('// Coalesce all clothing edits', 'void LowMemoryEngine::cleanVfxDistant(')}
${tick}
extern "C" int run(int mode,int pct,int frames,int trimFrame,int churnCount,int spikeMs,int teleport){
  bool heavy=mode>=20;
  if(heavy)mode-=20;
  legacy=mode>=10;
  if(legacy)mode-=10;
  LowMemoryEngine lm{};
  lm.heavyPlayer.v=heavy;
  lm.origStreamSaved=true; lm.origVirtAvail=100; lm.mode.v=mode;
  ms=1000;
  checks=released=purges=peak=maxPurges=lastFrameReleased=safeClears=safeAudio=safeVfx=0;
  for(int f=1;f<=frames;++f){
    int before=released, prev=purges;
    ms += (f==46 && spikeMs) ? spikeMs : 33;
    pressure = ((trimFrame && f<trimFrame) || (spikeMs && f<46)) ? 40 : pct;
    g_st.tpState = teleport && f==46;
    if(f==trimFrame) lm.onTrimMemory(15);
    if(f==46) for(int i=0;i<churnCount;++i) lm.onAssetChurnEvent();
    if(lm.hasPendingWork()) lm.tick(f);
    lastFrameReleased=released-before;
    if(lastFrameReleased>peak) peak=lastFrameReleased;
    if(purges-prev>maxPurges) maxPurges=purges-prev;
  }
  return lm.pendingEvictQuota.v;
}
extern "C" int metric(int i){
  int values[]={checks,released,purges,peak,maxPurges,lastFrameReleased,safeClears,safeAudio,safeVfx};
  return values[i];
}
`;
const results = [];
async function testProduction() {
  const base = path;
  writeFileSync(base + '.cpp',code);
  execFileSync(clang,['--target=wasm32-unknown-unknown','-std=c++17','-O0','-nostdlib',
    '-Wl,--no-entry','-Wl,--export=run','-Wl,--export=metric','-Wl,--export=checkProfile','-mbulk-memory',base+'.cpp','-o',base+'.wasm']);
  const {instance:{exports:{run,metric,checkProfile}}} = await WebAssembly.instantiate(readFileSync(base+'.wasm'));
  for(const old of [0,1]) for(const tier of [-2,0,1,2]) assert.equal(checkProfile(tier,old),0);
  console.log('PASS full textures, reflection MSAA, streaming budgets, player and mixed pool profiles, purge cooldown');
  function simulate(name, mode, pct, frames=1800, trim=0, churn=0, spike=0, teleport=0) {
    const pending = run(mode,pct,frames,trim,churn,spike,teleport);
    const [checks,released,purges,peak,maxPurges,last,safeClears,safeAudio,safeVfx] = Array.from({length:9},(_,i)=>metric(i));
    assert(maxPurges <= 1, 'Duplicate purge in ' + name);
    results.push({name, mode, pct, frames, checks, released, purges, peak, last, pending, safeClears, safeAudio, safeVfx});
    if (mode>=20) {
      assert.deepEqual([checks,released,pending,purges],[0,0,0,1]);
      assert(safeAudio>=2 && safeVfx>=1,'Safe non-LRU cleanup must run for heavyPlayer on critical trim');
      if (mode===30) assert.equal(safeClears,0,'Keep HD cache intact in Off mode');
      return;
    }
    if (mode>=10) {
      assert.deepEqual([released,pending],[0,0]);
      if (mode>10) assert(checks>0,'Read-only pressure check runs on active 1.61.1 modes');
      else assert.equal(checks,0);
      assert(purges>=1);
      if (trim) {
        assert(safeAudio>=2 && safeVfx>=1,'Safe non-LRU cleanup must run on 1.61.1 critical trim');
        if (mode>10) assert(safeClears>=1 && safeVfx>=2,'Active 1.61.1 modes clear HD and wide VFX on critical trim');
        else assert.equal(safeClears,0,'Keep HD cache intact in 1.61.1 Off mode');
      }
      return;
    }
    assert.deepEqual([released,peak,last,pending],[0,0,0,0], 'Stock drawable lifetime on 1.73.0');
    if (trim && !teleport) {
      assert(safeAudio>=2 && safeVfx>=1,'Critical cleanup must still run');
      assert(purges>=1);
    }
    if (!trim && !churn && !spike && pct===40) assert.deepEqual([checks, released, purges],[40,0,2]);
  }
  for(const mode of [20,30]) simulate('androidv full quality + trim + 15 edits',mode,95,60,46,15);
  for(const mode of [10,11,12]) simulate('1.61.1 trim + 15 edits',mode,95,60,46,15);
  simulate('1.61.1 balanced high pressure adaptive purge',11,90,1800,0,0,0,0);
  {
    const row = results.at(-1);
    assert.equal(row.released,0);
    assert(row.checks>0 && row.purges>=3,'1.61.1 Balanced must adapt purgeInterval to 600 frames at >=75% pressure');
  }
  {
    // Verify OFF mode at sev=2 (TRIM_MEMORY_RUNNING_LOW=10) only runs lossless M_PURGE
    const offLow = run(0,95,60,0,0,0,0);
    assert.equal(offLow,0);
  }
  for (const mode of [1,2]) {
    for (const pct of [40,80,90,95]) simulate('constant',mode,pct);
    simulate('trim',mode,95,46,35);
    simulate('trim + wardrobe',mode,95,46,35,1);
    simulate('follow-up',mode,95,47,35,1);
    simulate('teleport',mode,95,46,35,0,0,1);
    simulate('teleport + wardrobe',mode,95,46,35,1,0,1);
    simulate('after teleport',mode,95,226,35,1,0,1);
    simulate('multiple edits',mode,95,46,0,8);
    simulate('edit during moderate pressure',mode,88,46,0,1,60);
    simulate('edit during critical pressure',mode,95,46,0,1,60);
    simulate('edits under threshold',mode,89,46,0,8);
    simulate('edits in transition',mode,95,46,0,8,0,1);
    simulate('high pressure after stall',mode,95,46,0,0,300);
    for (const delay of [60,300]) simulate('spike '+delay+' ms',mode,88,46,0,0,delay);
  }
  simulate('off + wardrobe',0,95,46,0,1);
  simulate('off + multiple edits',0,95,46,0,8);
  simulate('off + teleport',0,95,46,0,8,0,1);
}
await testProduction();
console.table(results);
writeFileSync(path+'.json', JSON.stringify(results,null,2)+'\n');
