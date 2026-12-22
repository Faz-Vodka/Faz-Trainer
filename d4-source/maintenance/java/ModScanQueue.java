package com.d4trainer.plus;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Keep the large pedestrian and animation archive tables out of memory together. */
final class ModScanQueue {
    private ModScanQueue() {}

    static final ExecutorService WORKER = createWorker();

    private static ExecutorService createWorker() {
        ThreadPoolExecutor worker = new ThreadPoolExecutor(
                1, 1, 30L, TimeUnit.SECONDS, new LinkedBlockingQueue<Runnable>(),
                new ThreadFactory() {
                    @Override public Thread newThread(Runnable job) {
                        Thread thread = new Thread(job, "d4-mod-scan");
                        thread.setDaemon(true);
                        thread.setPriority(Thread.NORM_PRIORITY - 1);
                        return thread;
                    }
                });
        worker.allowCoreThreadTimeOut(true);
        return worker;
    }
}
