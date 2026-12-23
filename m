Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009763;
	b=QY6VqSCQcgGUyEg1r9JSCG/vByHO+eLnUErMmmdbOjn8C79WQiyFOarIvrefHsKlGB88
	 NL7GVvYdZuCwu6SoAY0Yn+DYnfTynWfcXrKrgFosPKtulibz21fw8OUQx3fJiJBUwyN7y
	 XfXNactk+2QA44iDM93Yl4hE/AiM1mRz5jqkjApF4h/d4s1l5qOAquvD3w1LjsoS1/rw/
	 Nc+buj4ZJ68+l6MQLr+sJiG2WabngIw60MnwqrD9wgQRD9NIPod5bMtxmrVEW7TM8mhiD
	 DCv1rOoVAHXXFf2MT2E8z+jiof1Zs2O0krGYJHr6235oTSMe5XdOZWFPmvruOInwQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009763;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:To:Mime-Version:Date:
	 X-Lms-Return-Path:X-Original-From:Cc:Subject:Message-Id:
	 Content-Transfer-Encoding:Content-Type:From;
	bh=xE4JVgXWZ9IB9PDIEQsY11IwV0ejZd7iQtvRqLWX/sc=;
	b=psiIWk0UqP0kv3U+v8GiVpiccxxSkzm3oVRJpD2NrYdThStzNa0ozJhQSnzpKW6eJibU
	 WLx08RK39kNqmhEqEhH4ynraxpW/dyDjGv5gNyCJRBvqBj1JyGKa+7TPvazCIgjbcp6GL
	 7DP0L9QBDMMCnzZl/G39ifG8jLbYMweriiHTkWfqxNTXwHaJacaWKH8pGdEozybopxtUW
	 Q2mHrfXmd46FFoUJEW3dJJX5Lir22ipWlLxugyPJxVxLp1AOtmAm1Kv6M+0d5djTTXGm9
	 NpfWcEGHpOY2/C512hKUn0Yf2kqInHVv3l9zPJSyW2uC8QQnyuW9UnwxsvYtuYvoujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=cTNKlDIQ;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66715606A31A
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 07:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66715606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=cTNKlDIQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798009755; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=xE4JVgXWZ9IB9PDIEQsY11IwV0ejZd7iQtvRqLWX/sc=;
 b=cTNKlDIQgQMx3IDeXyhVJ6M+X/5Y4FWYUYKoQUGhlL9NzGD/iLPBYP6P1eGRo0fROPcJnq
 96Og/ogZSFb9dGHwD0MqmXhtCyKHY7ZD8n3bGaOZwWkaJf3gDUZH+PsdFzF2eF4Yw/0E3c
 /O5Xj2/3up3ChwjV3qvzKLEyhUmkt9+WkrYpUGzL1n+knj3B3r3cN9E20F2zjVdYci27PX
 qhComsgbHUbSzu/3NBWwzPnVooMam0+9T1pm1DCYuq3isohSt1Wvqja0HirMCxZnYpOYKM
 uS/CzwOyg7pY6q2hBu8jjmeEjGCMFWQm3qFBdR5kZ1hUiYN//HKNC6Hk9dsL9A==
X-Mailer: git-send-email 2.39.5
To: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Date: Wed, 23 Dec 2026 07:08:53 +0000
X-Lms-Return-Path: <lba+26b2b7399+584b80+vger.kernel.org+changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
Cc: "Jan Kara" <jack@suse.cz>, "Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, "Zheng Liu" <wenqing.lz@taobao.com>, 
	"Qi Zheng" <zhengqi.arch@bytedance.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
Subject: [PATCH 0/4] ext4: reduce extent status shrinker lock contention
Message-Id: <20261223070857.865961-1-changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
From: "Fengnan Chang" <changfengnan@bytedance.com>

Under heavy concurrent memory reclaim on multi-socket servers, ext4's
extent status (es) shrinker serializes all reclaimers and every inode
gaining its first or losing its last reclaimable extent on one per-sb
spinlock (s_es_lock).  In addition, __es_shrink() leaves inodes on
s_es_list while reclaiming their extents (causing concurrent shrinkers to
collide on i_es_lock, and forcing the reclaiming shrinker to re-acquire
s_es_lock when freeing the last extent), and updates diagnostic runtime
statistics without locking on cachelines shared with percpu counters.

Contention is sharpest with many small (1-extent) files, where each
128-extent shrinker batch touches up to 128 distinct inodes while
foreground lookups re-inserting evicted extents contend on the same lock.
On a 384-CPU AMD EPYC server under page-cache memory pressure, sampled
perf runs spend 55-73% of CPU cycles spinning in ext4_es_scan(),
stretching a 2.4-4.5 s page-cache workload out to 15.6-28.7 s (up to
62.2 s worst case).

This 4-patch series removes these bottlenecks step by step:

  1/4 fixes a pre-existing use-after-free in
      ext4_seq_es_shrinker_info_show() where the max-extent inode pointer
      is dereferenced after dropping s_es_lock (tagged for stable).
  2/4 unlinks each inode from s_es_list while holding i_es_lock so
      concurrent shrinkers do not collide on it and freeing its last
      extent avoids a second s_es_lock acquisition; if extents remain,
      re-enlistment reuses the next iteration's lock hold.
  3/4 moves the three diagnostic shrinker runtime stats onto a dedicated
      cacheline guarded by spin_trylock() to eliminate false sharing with
      the percpu counters and torn 64-bit reads in es_shrinker_info.
  4/4 splits the shrinker list into up to 32 cacheline-aligned shards
      indexed by hash_ptr(inode, 5) (zero ext4_inode_info growth, at most
      2 KiB per mount), starts each scan at a random shard, and tracks
      skipped precached shards with a u32 bitmask so fallback scans only
      revisit shards containing precached inodes.

Test setup and results (2 independent boots per kernel):
- Host A: 384-CPU AMD EPYC 9Y24 (2 sockets, 1.5 TiB RAM, NVMe ext4)
- Host B: 192-CPU Intel Xeon (2 sockets, 1 TiB RAM, NVMe ext4)

1. Page-cache memory pressure (Host A, 20 runs across 2 boots):
   200,000 open 4-KiB (1-extent) files with 1-GiB hugepages leaving
   ~24-30 GiB MemAvailable, followed by a 2s page-cache warmup.  64
   reader threads continuously run lseek(SEEK_DATA) on random open files
   (faulting evicted es entries back in) while N allocator threads (192
   or 320) each pread() 1 GiB from a 512-MiB sparse file (2 passes),
   driving kswapd and direct reclaim into ext4_es_scan().  alloc time (s)
   is wall-clock seconds for all N allocators to finish (median
   [min-max], lower is better); ext4_es_scan % is % of sampled CPU cycles
   over the full command (including warmup) from 2 'perf record -a' runs:

                        v7.4-rc5         patches 1-3     patches 1-4
   192 allocator threads (192 GiB total work)
     alloc time (s)  15.55 [2.27-29.2]  11.60 [2.66-26.8]  2.40 [2.16-3.61]
     SEEK_DATA ops/s     57.3M/s            57.7M/s           54.3M/s
     ext4_es_scan %    54.8% / 64.6%      0.13% / 50.2%     0.53% / 0.85%
   320 allocator threads (320 GiB total work)
     alloc time (s)  28.72 [17.4-62.2]  15.69 [4.34-45.0]  4.50 [3.88-6.71]
     SEEK_DATA ops/s     52.5M/s            55.2M/s           51.4M/s
     ext4_es_scan %    66.5% / 72.6%      0.11% / 65.2%     0.61% / 1.12%

   (With 0 allocators, SEEK_DATA runs at 59.8M/s on patches 1-4 vs
   57.8M/s on v7.4-rc5.  Under reclaim, readers are slower with patch 4
   -- a 3rd 5-run boot measured 57.9M, 57.4M, and 50.4M/s at N=192 and
   56.8M, 56.3M, and 44.7M/s at N=320 -- because faster reclaim evicts
   extent status entries at a much higher rate, increasing reader cache
   misses per second.  On Host B with 45k files, v7.4-rc5 did not hit a
   consistent s_es_lock stall and completion times varied widely across
   runs: 1.85s [0.76-4.89] vs 3.19s [0.76-5.41] at 96 allocators, and
   3.56s [1.98-7.36] vs 3.81s [1.77-5.78] at 128; with only 2 boots and
   wide overlap, a small regression in that uncontended case cannot be
   ruled out.)

2. Concurrent drop_caches=2 stress (6 x 3-second runs across 2 boots):
   64 reader threads continuously open/pread/close random 4-KiB files
   (60k files on Host A, 45k on Host B) to keep populating es entries
   while M threads loop on open+write("2\n")+close of
   /proc/sys/vm/drop_caches:

                        v7.4-rc5         patches 1-3     patches 1-4
   Host A (192 drop threads, 384-CPU AMD)
     ops/s (p99)      21.6k/s (70.5ms)   63.8k/s (11.3ms)  97.2k/s (4.0ms)
   Host B (96 drop threads, 192-CPU Intel)
     ops/s (p99)       6.6k/s (52.0ms)   30.3k/s  (8.6ms) 112.5k/s (1.7ms)

Single-scanner overhead: with 1 scanner thread and 64 reader threads on
/sys/kernel/debug/shrinker/<sb>/scan, scan rate is 7.0% lower on Host A
and 16.3% lower on Host B (walking up to 32 shard heads vs 1 list; <= 3
CPUs allocate 1 shard).

Verification:
- Per-commit x86_64 and i386 (!SMP) W=1 builds (0 warnings) and ext4
  KUnit tests (562 -> 562 -> 562 -> 565 passed).
- xfstests on 6-vCPU SMP KVM with PROVE_LOCKING + DEBUG_SPINLOCK +
  DEBUG_LIST: 4k (-g auto, 442 run), 1k (-g quick, 343 run), and 16k
  bigalloc (-g quick, 322 run) -- 0 regressions vs v7.4-rc5 and 0
  lockdep or list warnings.
- UML 12-kthread concurrency stress (scanners, es_shrinker_info reader,
  extent mutators, and RCU inode eviction): single-CPU UML with KASAN +
  PROVE_LOCKING + DEBUG_LIST + PREEMPT, and 3-CPU SMP UML with
  DEBUG_LIST + SLUB_DEBUG_ON (0 warnings; SMP KASAN not run).
- Multi-boot physical runs on Host A and Host B (0 warnings, 0 OOMs);
  also re-verified on v7.4 + mm-7.5-rc1 (b19b4bb118f0) on Host A that
  baseline still reproduces both s_es_lock stalls (up to 41.6 s with
  ext4_es_scan at 66.1% CPU under R320, and 18.4k/s / 68.2 ms p99 under
  D192).

Fengnan Chang (4):
  ext4: fix possible UAF in ext4_seq_es_shrinker_info_show()
  ext4: isolate inodes during extent status shrinking
  ext4: isolate es shrinker runtime stats into a dedicated cacheline
  ext4: shard extent status shrinker lists

 fs/ext4/ext4.h                |   6 +-
 fs/ext4/extents_status-test.c | 157 ++++++++++++++++-
 fs/ext4/extents_status.c      | 309 +++++++++++++++++++++++++---------
 fs/ext4/extents_status.h      |  22 ++-
 fs/ext4/indirect-test.c       |   2 -
 fs/ext4/ioctl-test.c          |   2 -
 fs/ext4/migrate-test.c        |   2 -
 fs/ext4/resize-test.c         |   2 -
 8 files changed, 404 insertions(+), 98 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.5
