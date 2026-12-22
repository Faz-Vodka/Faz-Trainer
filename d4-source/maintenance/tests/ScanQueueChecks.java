package com.d4trainer.plus;

import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Future;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

public final class ScanQueueChecks {
    public static void main(String[] args) throws Exception {
        ThreadPoolExecutor worker = (ThreadPoolExecutor) ModScanQueue.WORKER;
        if (!worker.allowsCoreThreadTimeOut() || worker.getMaximumPoolSize() != 1)
            throw new AssertionError("Expected a single expiring worker");
        CountDownLatch started = new CountDownLatch(1);
        CountDownLatch finish = new CountDownLatch(1);
        Future<Thread> first = worker.submit(() -> {
            started.countDown();
            finish.await();
            return Thread.currentThread();
        });
        if (!started.await(5, TimeUnit.SECONDS)) throw new AssertionError("First scan did not start");
        Future<Thread> next = worker.submit(Thread::currentThread);
        try {
            if (next.isDone() || worker.getQueue().size() != 1)
                throw new AssertionError("Second scan overlapped first");
        } finally {
            finish.countDown();
        }
        Thread t = first.get(5, TimeUnit.SECONDS);
        if (t != next.get(5, TimeUnit.SECONDS) || !t.isDaemon() ||
                t.getPriority() >= Thread.NORM_PRIORITY)
            throw new AssertionError("Scans must share one background worker");
        System.out.println("PASS serialized scan queue, priority and idle timeout");
    }
}
