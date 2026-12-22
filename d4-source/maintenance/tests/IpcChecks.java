package com.d4trainer.plus;

import java.util.*;
import java.util.concurrent.*;
import android.os.*;

public class IpcChecks {
    static class Fake implements IBinder {
        CountDownLatch entered = new CountDownLatch(1), release = new CountDownLatch(1);
        final List<String> seen = new CopyOnWriteArrayList<>();
        public boolean isBinderAlive() { return true; }
        public boolean transact(int code, Parcel data, Parcel reply, int flags) {
            if (data.message == null) return true;
            seen.add(data.message);
            if ("block".equals(data.message)) {
                entered.countDown();
                await(release);
            }
            reply.message = data.message;
            return true;
        }
    }
    static void await(CountDownLatch l) {
        try { if (!l.await(5,TimeUnit.SECONDS)) throw new AssertionError("timeout"); }
        catch (InterruptedException e) { throw new AssertionError(e); }
    }
    static a.d attach(Fake b) {
        a.d d = new a.d();
        d.f = b;
        D4ExtClient.attach(d);
        return d;
    }
    static void drain() {
        CountDownLatch done = new CountDownLatch(1);
        D4ExtClient.execAsync("end", true, r -> done.countDown());
        await(done);
    }
    public static void main(String[] args) {
        Fake first = new Fake();
        attach(first);
        Object slot = new Object(), tex = new Object();
        List<String> replies = new CopyOnWriteArrayList<>();
        D4ExtClient.execAsync("block", true, null);
        await(first.entered);
        for(int i=0;i<10000;i++) D4ExtClient.sendLatest(slot, "pick"+i, replies::add);
        D4ExtClient.sendLatest(tex,"texture",replies::add);
        D4ExtClient.sendLatest(slot,"before",replies::add);
        D4ExtClient.execAsync("barrier",true,null);
        D4ExtClient.sendLatest(slot,"after",replies::add);
        first.release.countDown();
        drain();
        if(!first.seen.equals(List.of("block","pick9999","texture","before","barrier","after","end"))) throw new AssertionError(first.seen);
        if(!replies.equals(List.of("pick9999","texture","before","after"))) throw new AssertionError(replies);
        Fake second = new Fake(), third = new Fake();
        attach(second);
        D4ExtClient.sendLatest(slot,"block",replies::add);
        await(second.entered);
        D4ExtClient.sendLatest(slot,"obsolete",replies::add);
        a.d connected = attach(third);
        second.release.countDown();
        drain();
        if(!third.seen.equals(List.of("end")) || replies.size()!=4 || second.seen.size()!=1) throw new AssertionError("old session");
        connected.h=true;
        if(!D4ExtClient.exec("test",true).startsWith("-3|") || third.seen.size()!=1) throw new AssertionError("online");
        Fake live = new Fake();
        attach(live);
        CountDownLatch initial = new CountDownLatch(1), last = new CountDownLatch(1);
        String edit = "ext_wardrobe_set_comp:3:";
        D4ExtClient.sendLatest(slot,edit+"0:1",r->initial.countDown());
        await(initial);
        for(int i=1;i<=15;i++) {
            D4ExtClient.sendLatest(slot,edit+i+":1",r->{ if (r.equals(edit+"15:1")) last.countDown(); });
        }
        await(last);
        D4ExtClient.sendLatest(slot,edit+"16:1",null);
        D4ExtClient.sendLatest(tex,"ext_wardrobe_set_comp_tex:2:1",null);
        drain();
        if (!live.seen.equals(List.of(edit+"0:1",edit+"15:1",edit+"16:1","ext_wardrobe_set_comp_tex:2:1","end")))
            throw new AssertionError(live.seen);
        System.out.println("PASS live wardrobe burst, first and final selection, texture order");
        System.out.println("PASS simulated IPC burst, ordering, in-flight disconnect, session change and online block");
    }
}
