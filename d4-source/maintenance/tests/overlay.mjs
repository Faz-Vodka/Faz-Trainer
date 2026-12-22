// Compile the real indexed path selection for a local x86_64 Android emulator.
// The hook, file discovery, slow path and log sink are outside this test.
import { readFileSync, writeFileSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
import { strict as assert } from 'node:assert';
const src=readFileSync('maintenance/native/libd4ext_dual.cpp','utf8');
function part(start,end){
  const a=src.indexOf(start), b=src.indexOf(end,a);
  assert(a>=0 && b>a,start);
  return src.slice(a,b);
}
const out=process.argv[3];
const code=`
#include <algorithm>
#include <atomic>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <ctime>
#include <fcntl.h>
#include <mutex>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <unistd.h>
#include <sys/syscall.h>
static void appendModsLog(const char*,const char*){}
${part('static constexpr size_t MAX_MODS_DIRS','static inline bool rawDirExists')}
${part('struct ModBuildVal {','static bool endsWithIgnoreCase')}
${part('struct ArenaSpan {','// Bounded 256-entry')}
${part('static inline bool hasPathComponentLower','// 3. Direct-probe fallback')}
    return false;
}
${part('static inline bool isRedirectableOpenFlags','\n}')}
}
int main(){
    static_assert(MAX_MODS_DIRS==36);
    std::strcpy(g_gameDir,"/storage/emulated/0/game");
    g_gameDirLen=std::strlen(g_gameDir);
    char out[512];
    auto hit=[&](const char* in){return resolveModPath(in,false,false,out,sizeof(out));};
    const char* player="/data/user/0/example/files/D4Trainer/Mods/id/first/files/androidv.rpf";
    const char* vehicle="/data/user/0/example/files/D4Trainer/Mods/id/second/files/android/car.yft";
    assert(!hit("androidv.rpf"));
    assert(isRedirectableOpenFlags(O_RDONLY));
    assert(!isRedirectableOpenFlags(O_WRONLY) && !isRedirectableOpenFlags(O_RDWR) && !isRedirectableOpenFlags(O_CREAT));
    for (int enabled=1;enabled>=0;--enabled){
        std::unordered_map<std::string,ModBuildVal> files;
        std::unordered_map<std::string,ArenaSpan> pool;
        g_modsDirCount=1+enabled;
        g_modArena.clear();
        if(enabled) registerModPathAndAliases(files,"androidv.rpf",player,0,4);
        registerModPathAndAliases(files,"android/car.yft",vehicle,0,35);
        finalizeModIndexVec(files,g_modFiles,pool);
        assert(hit("/storage/emulated/0/game/ANDROIDV.RPF")==bool(enabled));
        if(enabled) assert(std::strcmp(player,out)==0);
        assert(hit("x64v.rpf")==bool(enabled));
        assert(hit("x64/CAR.yft") && std::strcmp(vehicle,out)==0);
        assert(!hit(player) && !hit("mods/androidv.rpf") && !hit("profiles/test"));
    }
    std::puts("PASS indexed Android overlay lookup, aliases, disable and read-only flags");
}`;
writeFileSync(out+'.cpp',code);
execFileSync(process.argv[2],['--target=x86_64-linux-android30','-std=c++17','-static-libstdc++',out+'.cpp','-o',out],{stdio:'inherit'});
