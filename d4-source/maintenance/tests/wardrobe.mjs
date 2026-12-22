// Run production wardrobe logic against observed slots, with no game or Android runtime.
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs';
import {strict as assert} from 'node:assert';
import {execFileSync} from 'node:child_process';
const src=readFileSync('maintenance/native/libd4ext_dual.cpp','utf8');
function slice(a,b){
  const i=src.indexOf(a), j=src.indexOf(b,i);
  assert(i>=0 && j>i,a);
  return src.slice(i,j);
}
const guard=slice('static bool isValidWardPropAnchor(', '// Wardrobe Body-Integrity');
const query=slice('    if (op == "ext_wardrobe_info")','    if (op == "ext_wardrobe_set_comp")');
assert(!query.includes('callVoid(d4off::SET_PED_'),'Wardrobe info must not change appearance');
const tint=slice('            int ht = idx;','            return "OK:" + std::to_string(ht)');
const clothing=slice('        int liveD = callInt(d4off::GET_PED_DRAWABLE_VARIATION, ped, comp);','        if (curD < 0 || curD >= maxD)');
const ids=[...new Set([...guard.matchAll(/d4off::(\w+)/g)].map(x=>x[1]))];
const code=`
using uint32_t=unsigned;
using uint8_t=unsigned char;
namespace d4off {enum {${ids.join(',')}};}
static uint32_t ms=0, model=7;
struct LowMemoryEngine {static uint32_t nowMs(){return ms;}};
${slice('struct WardWatch {','struct EngineState {')}
static_assert(sizeof(WardWatch)*17 <= 512, "excessive fixed state");
struct State {
  int wardFreemodeHairTint=3, pendingPedAppearFrames=0, tpState=0,cutState=0,pendingSpawnType=0,pendingSpawnHash=0;
${slice('    uint32_t wardPinModelHash =','    // Non-story ped Wasted')}
} g_st;
static int d=0,t=0,p=-1,pt=-1,sets=0,props=0,tints=0,reads=0,config409=0,hat=0;
static bool cut=false,ready=true,respawn=false,loading=false,fade=false;
static bool isRespawnInProgress(){return respawn;}
static void refreshContinuousFlag(){}
static bool isWardrobePedReady(int){return ready;}
static bool isFreemodePedModel(int,bool& female){female=false;return true;}
static unsigned callU32(int,int){return model;}
static bool callBool(int op,int=0,int=0,int=0,int=0){
 using namespace d4off;
 if(op==IS_CUTSCENE_ACTIVE)return cut;
 if(op==GET_IS_LOADING_SCREEN_ACTIVE)return loading;
 if(op==IS_SCREEN_FADED_IN)return !fade;
 return op==IS_PED_HUMAN || op==IS_PED_COMPONENT_VARIATION_VALID || op==DOES_ENTITY_EXIST;
}
static int callInt(int op,int,int,int=0){
 using namespace d4off;
 ++reads;
 switch(op){
 case GET_PED_DRAWABLE_VARIATION:return d;
 case GET_PED_TEXTURE_VARIATION:return t;
 case GET_PED_PROP_INDEX:return p;
 case GET_PED_PROP_TEXTURE_INDEX:return pt;
 default:return 128;
 }
}
static void callVoid(int op,int,int slot,int v=0,int=0,int=0){
 using namespace d4off;
 if(op==SET_PED_COMPONENT_VARIATION)++sets;
 if(op==SET_PED_PROP_INDEX)++props;
 if(op==SET_PED_HAIR_TINT)++tints;
 if(op==SET_PED_CONFIG_FLAG && slot==409)config409=v;
 if(op==SET_PED_CONFIG_FLAG && slot==380)hat=v;
}
${guard}
void setTint(int ped,int idx){${tint}}
int textureDrawable(int ped,int comp){${clothing} return curD;}
#define CHECK(x) if(!(x))return __LINE__
void probe(int dt=500){ms+=dt;tickWardrobeGuard(15,1);}
extern "C" int test(){
 for(int i=1;i<=1500;i++)tickWardrobeGuard(i,1);
 CHECK(reads==0 && sets==0);
 pinWardrobeComp(1,2,5,0);
 for(int i=1;i<15;i++)tickWardrobeGuard(i,1);
 CHECK(reads==0);
 // A burst of changes and a tint while the old hair is still reported.
 for(int i=1;i<=15;i++){ms+=96;pinWardrobeComp(1,2,i,0);tickWardrobeGuard(15,1);}
 setTint(1,17);
 CHECK(g_st.wardPinCompD[2]==15 && g_st.wardFreemodeHairTint==17 && sets==0 && tints==1);
 CHECK(textureDrawable(1,2)==15 && textureDrawable(2,2)==0);
 for(int i=0;i<5;i++)probe(250);
 CHECK(sets==0);
 d=15;probe();
 for(int i=0;i<100;i++){d=0;probe();d=15;probe();}
 CHECK(sets==0 && tints==1);
 d=-1;for(int i=0;i<16;i++)probe();
 d=0;probe();probe(2000);
 CHECK(sets==0);
 probe();CHECK(sets==1 && tints==2);
 // A brief match followed by a script revert cannot reset retries.
 for(int i=0;i<10;i++){d=15;probe();d=0;for(int j=0;j<6;j++)probe();}
 CHECK(sets==2 && tints==3 && !g_st.wardPinActive && !config409);
 // Explicit re-selection and stable recovery must re-arm the guard.
 pinWardrobeComp(1,11,8,1);
 CHECK(textureDrawable(1,11)==8);
 d=8;t=1;probe();t=0;probe();probe(399);CHECK(sets==2);
 probe(1);CHECK(sets==3 && tints==3);
 t=1;for(int i=0;i<=20;i++)probe();
 CHECK(g_st.wardCompWatch[11].attempts==0);
 t=0;cut=true;for(int i=0;i<10;i++)probe();cut=false;
 ready=false;probe();ready=true;fade=true;probe();fade=false;
 respawn=true;probe();respawn=false;g_st.tpState=1;probe();g_st.tpState=0;
 CHECK(sets==3);probe();probe();CHECK(sets==4);
 model=11;probe();CHECK(!g_st.wardPinActive);
 pinWardrobeProp(1,0,7,1);p=7;pt=1;probe();p=-1;pt=-1;probe();p=7;pt=1;probe();
 CHECK(props==0);p=-1;pt=0;probe();pt=-1;probe();CHECK(props==1);
 for(int i=0;i<16;i++)probe();
 CHECK(props==2 && !hat && !g_st.wardPinActive);
 ms=0xfffffff0u;pinWardrobeComp(1,2,5,0);probe(300);probe(500);CHECK(sets==4);
 loading=true;probe();CHECK(!g_st.wardPinActive);
 return 0;
}
`;
mkdirSync('build/checks',{recursive:true});
const out='build/checks/wardrobe';
writeFileSync(out+'.cpp',code);
execFileSync(process.argv[2],['--target=wasm32-unknown-unknown','-std=c++17','-O0','-nostdlib',
 '-Wl,--no-entry','-Wl,--export=test','-mbulk-memory',out+'.cpp','-o',out+'.wasm']);
const {instance}=await WebAssembly.instantiate(readFileSync(out+'.wasm'));
assert.equal(instance.exports.test(),0,'wardrobe.cpp line');
console.log('PASS Wardrobe transient slots, 15 rapid picks, tint, texture, sustained resets, transitions, stale models, hat, clock wrap');
