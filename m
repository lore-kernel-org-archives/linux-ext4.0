Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009809;
	b=YE2pvT1RNHM5FjczxCVVEc/eXl4hXe2PSXtkzE4/lMYfE6LsiUbJQIu3ZCCWzy6cRJB1
	 NJl4whKL+oAsL+6WwsGrHRvTQ3WvVcQTGpkH47A/UJCsW8+DG70GWdHxo04V8nwPQhARh
	 mYqOR8P5geFvK3brg1mfPf5/s34fjcN9Wc9lbLgzwVPxjxa2+2fhlBmEIXvgCRKH/6nor
	 +njD6XkphOx9OKvsCC1Q2W5ZNMTADKFexknx6SFQ1PUdIZuAksGPH9cvAUWJQDkxOReCb
	 /CndX8zpmCYsxp05g7aLB9fwY2P2FudmKF3KQDiBlZRXYKYfsMMJxihevjfJkQMWipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009809;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Cc:From:Subject:
	 Mime-Version:In-Reply-To:X-Original-From:References:X-Lms-Return-Path:
	 To:Message-Id:Content-Transfer-Encoding:X-Mailer:Date;
	bh=wIU+eaeK22eecBUTqYh5ubhaD70aPv4FPG/rQkV0k9s=;
	b=scs3S8hEsrCv1N2r5nP6nrlPNmAWbtNHlsq1Gl8Q/WhS7ezlYYxZrv5cYDc0qd69ub6h
	 FlpbeKwQvZp8PC8J4c3OrIZxAQthf2W+oLPYbg5mBDLSvPk8JERb6Gio+57cxh3Ft5l4Y
	 hx2mqwgORbY5ezIeM202TcIMPV4sBDsfUvasoXq16HSDdBgLfQanTe9zww3+TrDgefneb
	 8MxVjVZdxAnWGreKZxgvJJRAg9nGgxFPtF/0xoFdlXO3ULvbMh0xSZ0XSqE62QBrV6kF4
	 iwr2F3dL8myJLijnGJJFTQuZVYMFpQC7orVpHdjHHwWbySLd7fG0+bBomGT4WGhCJrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BWd6AfZr;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6AB606A686
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 07:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6AB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BWd6AfZr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798009803; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=wIU+eaeK22eecBUTqYh5ubhaD70aPv4FPG/rQkV0k9s=;
 b=BWd6AfZrpqYzvvHBccqCs2JYzw2fblsnR4q1afeWDvFebJGkoMFsoe/055G1LBv8jKbZFl
 D+lP3978NVDH/dRNASK6xbkZgXOr0KFT4r09I3k+IYKx3TnSOQz5BAcXgKGIFGGvKcfHpl
 U1kxJTh+4to/i8pMh35JjQnMzt+mjX8+MtpfOBf93Y5H4UxFIYdXq40Dl8ot2G78t8XeQk
 9JWrVGiL3V6O/pLjbgt4ZrycFGBYxlJ9ap638dF3stGxsE6aoN4QMbHWcMGn273r5JjASl
 nCQiQTUL2uaBn5rUNHDctPL4k6OrlLYFRdNhf7mrpGIcpvFNPb1c7CSUgayw6Q==
Content-Type: text/plain; charset=UTF-8
Cc: "Jan Kara" <jack@suse.cz>, "Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, "Zheng Liu" <wenqing.lz@taobao.com>, 
	"Qi Zheng" <zhengqi.arch@bytedance.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Subject: [PATCH 4/4] ext4: shard extent status shrinker lists
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261223070857.865961-1-changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
References: <20261223070857.865961-1-changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b2b73c9+65277c+vger.kernel.org+changfengnan@bytedance.com>
To: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>
Message-Id: <20261223070857.865961-5-changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.39.5
Date: Wed, 23 Dec 2026 07:08:57 +0000

Even after isolating inodes during shrinking and separating shrinker
runtime statistics, an ext4 mount still has a single shrinker list and a
single spinlock (s_es_lock).  Every CPU running ext4_es_scan() and every
inode gaining its first (ext4_es_list_add()) or losing its last
(ext4_es_list_del()) reclaimable extent serialize on that lock.

Contention is especially severe with many small (1-extent) files: the
slab shrinker scans in batches of 128 extents, so each ext4_es_scan()
call locks and unlinks up to 128 distinct inodes while foreground lookups
faulting evicted extents back in contend on the same s_es_lock.  On a
384-CPU server under page-cache memory pressure, sampled perf runs still
spend up to 65% of CPU cycles spinning in ext4_es_scan().

Replace the single list with a power-of-two array of cacheline-aligned
shards (struct ext4_es_shard: lock, list, nr_inodes):

- Choose shard count at mount time as
  roundup_pow_of_two(clamp(num_possible_cpus() / 2, 1, 32)): 1 shard on
  small (<= 3 CPU) hosts and at most 32 shards (2 KiB per mount on
  64-byte cachelines) on large systems.
- Map each inode deterministically to a shard via
  hash_ptr(inode, EXT4_ES_MAX_SHARD_BITS) & (s_es_nr_shards - 1), adding
  zero bytes to struct ext4_inode_info.
- Start each __es_shrink() call at a random shard
  (get_random_u32_below(nr_shards)) to spread concurrent reclaimers, and
  skip empty shards with an unlocked list_empty(&shard->list) check
  before taking shard->lock.
- Track shards that skipped precached inodes (EXT4_STATE_EXT_PRECACHED)
  during pass 0 in a u32 bitmask (precached_mask).  If pass 0 reclaims
  nothing across all shards with budget left, pass 1 revisits only the
  shards marked in precached_mask instead of rescanning all 32 shards.
  Inodes skipped solely due to write_trylock() contention no longer
  trigger a second pass, since pass 1 only exists to fall back to
  precached inodes.
- Walk shards locking one at a time in ext4_seq_es_shrinker_info_show().

Why bounded pointer-hash sharding over alternatives:
- list_lru: partitions by NUMA node (and memcg), which still gives only
  two locks in a single cgroup on a 2-node, 384-CPU host (192 CPUs per
  lock), and ext4-es is not a NUMA- or memcg-aware shrinker.
- Per-CPU lists: require storing the owning CPU in ext4_inode_info for
  cross-CPU removal and force scans to walk O(nr_cpus) lists (384+).
- Single-lock batch dequeue: lowers lock acquisitions per scan, but all
  reclaimers and enlist/delist paths still contend on one lock.
- Enlistment threshold (skipping 1-extent inodes): leaves small-file
  extent status entries unreclaimable under memory pressure.

Test setup and results:
Tested on two 2-socket NVMe ext4 servers, booting each kernel twice:
- Host A: 384-CPU AMD EPYC 9Y24 (2 NUMA nodes, 1.5 TiB RAM)
- Host B: 192-CPU Intel Xeon (2 NUMA nodes, 1 TiB RAM)

Workload 1: Page-cache memory pressure (Host A, 20 runs across 2 boots)
  Setup:
  - Open 200,000 4-KiB (1-extent) files and reserve 1-GiB hugepages so
    MemAvailable is ~24-30 GiB, then run a 2-second sparse-read warmup to
    fill the page cache and re-warm all extent status trees.
  - Run 64 reader threads continuously calling lseek(SEEK_DATA) on random
    open files, re-inserting evicted extent status entries via
    ext4_es_list_add().
  - Concurrently run N allocator threads (N = 192 or 320).  Each thread
    sequentially pread()s its own 512-MiB sparse file twice (1 GiB fixed
    work per thread; 192 GiB or 320 GiB total), driving kswapd and direct
    reclaim into shrink_slab() -> ext4_es_scan().
  Metrics:
  - alloc time (s): wall-clock seconds for all N allocators to finish 1
    GiB each, as median [min-max] over 20 runs (lower is better).
  - SEEK_DATA ops/s: aggregate lseek(SEEK_DATA) rate of the 64 reader
    threads during reclaim (median).  With 0 allocators, patches 1-4 run
    at 59.8M/s vs 57.8M/s on v7.4-rc5.  Under reclaim, readers are slower
    with patch 4 (a 3rd 5-run boot measured 57.9M, 57.4M, and 50.4M/s at
    N=192, and 56.8M, 56.3M, and 44.7M/s at N=320) because allocators
    finish ~6x faster and evict extent status entries at a much higher
    rate, increasing cache misses per second for the readers.
  - ext4_es_scan %: % of sampled CPU cycles over the full command
    (including the 2s warmup) from 2 separate 'perf record -a' runs, 1
    per boot (on patches 1-3 one sampled run appears to have avoided a
    lock pile-up while the other hit one).

                        v7.4-rc5         patches 1-3     patches 1-4
  192 allocator threads (192 GiB total work)
    alloc time (s)  15.55 [2.27-29.2]  11.60 [2.66-26.8]  2.40 [2.16-3.61]
    SEEK_DATA ops/s     57.3M/s            57.7M/s           54.3M/s
    ext4_es_scan %    54.8% / 64.6%      0.13% / 50.2%     0.53% / 0.85%

  320 allocator threads (320 GiB total work)
    alloc time (s)  28.72 [17.4-62.2]  15.69 [4.34-45.0]  4.50 [3.88-6.71]
    SEEK_DATA ops/s     52.5M/s            55.2M/s           51.4M/s
    ext4_es_scan %    66.5% / 72.6%      0.11% / 65.2%     0.61% / 1.12%

  On Host B (smaller 45k-file working set), v7.4-rc5 did not hit a
  consistent s_es_lock stall, and completion times varied widely across
  runs (1.85s [0.76-4.89] vs 3.19s [0.76-5.41] at 96 allocators, and
  3.56s [1.98-7.36] vs 3.81s [1.77-5.78] at 128 allocators over 10 runs
  across 2 boots); with only 2 boots and wide overlap, a small regression
  in this uncontended case cannot be ruled out.

Workload 2: Concurrent drop_caches=2 stress (Host A & B, 6 runs / 2 boots)
  Setup:
  - Create 60,000 (Host A) or 45,000 (Host B) 4-KiB (1-extent) files.
  - Run 64 reader threads continuously doing open() + pread(4 KiB) +
    close() on random files to keep re-populating extent status entries.
  - Concurrently run M threads (192 on Host A, 96 on Host B) executing
    open() + write("2\n") + close() on /proc/sys/vm/drop_caches in a loop
    for 3 seconds per run, invoking drop_slab() -> ext4_es_scan().
  Metrics:
  - ops/s: completed drop_caches open+write+close operations per second
    (median, higher is better).
  - p99 latency: 99th-percentile latency per open+write+close operation
    (median, lower is better).

                        v7.4-rc5         patches 1-3     patches 1-4
  Host A: 384-CPU AMD (192 drop threads, 60k files)
    ops/s               21.6k/s            63.8k/s           97.2k/s
    p99 latency         70.5 ms            11.3 ms            4.0 ms

  Host B: 192-CPU Intel (96 drop threads, 45k files)
    ops/s                6.6k/s            30.3k/s          112.5k/s
    p99 latency         52.0 ms             8.6 ms            1.7 ms

Single-scanner overhead:
- With 1 scanner thread (concurrently with 64 reader threads) writing to
  /sys/kernel/debug/shrinker/<sb>/scan (CONFIG_SHRINKER_DEBUG), scan
  call rate is 7.0% lower on Host A and 16.3% lower on Host B because
  __es_shrink() walks up to 32 shard heads instead of 1 list (hosts with
  <= 3 CPUs allocate 1 shard).

Add KUnit tests covering multi-shard reclaim, precached fallback, and
partial-reclaim re-enlistment across shards, and remove obsolete
s_es_lock / s_es_list initialization from unrelated ext4 KUnit suites.

Reported-by: Qi Zheng <zhengqi.arch@bytedance.com>
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 fs/ext4/ext4.h                |   6 +-
 fs/ext4/extents_status-test.c | 157 +++++++++++++++++++++-
 fs/ext4/extents_status.c      | 246 ++++++++++++++++++++++++----------
 fs/ext4/extents_status.h      |  13 ++
 fs/ext4/indirect-test.c       |   2 -
 fs/ext4/ioctl-test.c          |   2 -
 fs/ext4/migrate-test.c        |   2 -
 fs/ext4/resize-test.c         |   2 -
 8 files changed, 344 insertions(+), 86 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a16..504880add8ea2 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -1782,8 +1782,8 @@ struct ext4_sb_info {
 
 	/* Reclaim extents from extent status tree */
 	struct shrinker *s_es_shrinker;
-	struct list_head s_es_list;	/* List of inodes with reclaimable extents */
-	long s_es_nr_inode;
+	struct ext4_es_shard *s_es_shards;
+	unsigned int s_es_nr_shards;
 	struct ext4_es_stats s_es_stats;
 	/* ext4_get_link() reads the sbi in rcu pathwalk */
 	struct rcu_head s_rcu;
@@ -1794,8 +1794,6 @@ struct ext4_sb_info {
 	struct llist_head s_ea_inode_to_free;
 	struct delayed_work s_ea_inode_work;
 
-	spinlock_t s_es_lock ____cacheline_aligned_in_smp;
-
 	/* Journal triggers for checksum computation */
 	struct ext4_journal_trigger s_journal_triggers[EXT4_JOURNAL_TRIGGER_COUNT];
 
diff --git a/fs/ext4/extents_status-test.c b/fs/ext4/extents_status-test.c
index 825d12513e4af..5e0d78013c4c0 100644
--- a/fs/ext4/extents_status-test.c
+++ b/fs/ext4/extents_status-test.c
@@ -1507,7 +1507,7 @@ test_es_shrinker_ages_referenced_and_keeps_delayed(struct kunit *test)
 	/*
 	 * Second scan (nr_to_scan = 5):
 	 * - [10, 2) and [30, 2) are now unreferenced and reclaimed (shrunk = 2)
-	 * - Only [50, 2) DELAYED remains; inode is removed from s_es_list
+	 * - Only [50, 2) DELAYED remains; inode is removed from shrinker list
 	 */
 	sc.nr_to_scan = 5;
 	shrunk = es_shrinker_scan(ctx, &sc);
@@ -1566,8 +1566,8 @@ test_es_shrinker_skips_precached_inode_until_last_resort(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, EXT4_I(inode2)->i_es_shk_nr, 0U);
 
 	/*
-	 * Now only precached inode1 remains on s_es_list; shrinker retries
-	 * and reclaims from inode1 as a last resort.
+	 * Now only precached inode1 remains on the shrinker list; shrinker
+	 * retries and reclaims from inode1 as a last resort.
 	 */
 	sc.nr_to_scan = 1;
 	shrunk = es_shrinker_scan(ctx, &sc);
@@ -1575,6 +1575,154 @@ test_es_shrinker_skips_precached_inode_until_last_resort(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ctx->ei->i_es_shk_nr, 0U);
 }
 
+static void
+test_es_shrinker_multi_shard_reclaim_and_precached_fallback(struct kunit *test)
+{
+	struct es_test_ctx *ctx = test->priv;
+	struct inode *normal[32];
+	struct inode *precached[4];
+	struct shrink_control sc = {};
+	unsigned long total_shrunk = 0;
+	unsigned int populated_shards = 0;
+	int i;
+
+	KUNIT_ASSERT_EQ(test, ext4_es_test_set_nr_shards(ctx->sbi, 4), 0);
+
+	for (i = 0; i < ARRAY_SIZE(precached); i++) {
+		precached[i] = es_alloc_test_inode(test, ctx->sb, 200 + i);
+		es_insert_extent(precached[i], 10, 2, 500 + i * 10,
+				 EXTENT_STATUS_WRITTEN, false);
+		ext4_set_inode_state(precached[i], EXT4_STATE_EXT_PRECACHED);
+	}
+
+	for (i = 0; i < ARRAY_SIZE(normal); i++) {
+		normal[i] = es_alloc_test_inode(test, ctx->sb, 100 + i);
+		es_insert_extent(normal[i], 10, 2, 100 + i * 10,
+				 EXTENT_STATUS_WRITTEN, false);
+		es_insert_extent(normal[i], 20, 2, 300 + i * 10,
+				 EXTENT_STATUS_WRITTEN, false);
+	}
+
+	KUNIT_EXPECT_EQ(test, ext4_es_test_set_nr_shards(ctx->sbi, 2), -EBUSY);
+
+	for (i = 0; i < 4; i++) {
+		if (ctx->sbi->s_es_shards[i].nr_inodes > 0)
+			populated_shards++;
+	}
+	KUNIT_EXPECT_GT(test, populated_shards, 1U);
+
+	/* Reclaim all 64 normal extents in small batches across all 4 shards */
+	for (i = 0; i < 32; i++) {
+		unsigned long shrunk;
+
+		sc.nr_to_scan = 2;
+		shrunk = es_shrinker_scan(ctx, &sc);
+		KUNIT_ASSERT_NE(test, shrunk, SHRINK_STOP);
+		total_shrunk += shrunk;
+	}
+
+	KUNIT_EXPECT_EQ(test, total_shrunk, 64UL);
+	for (i = 0; i < ARRAY_SIZE(normal); i++) {
+		KUNIT_EXPECT_EQ(test, EXT4_I(normal[i])->i_es_shk_nr, 0U);
+		KUNIT_EXPECT_TRUE(test, list_empty(&EXT4_I(normal[i])->i_es_list));
+	}
+	/* Precached inodes must still be untouched while normal extents exist */
+	for (i = 0; i < ARRAY_SIZE(precached); i++)
+		KUNIT_EXPECT_EQ(test, EXT4_I(precached[i])->i_es_shk_nr, 1U);
+
+	/* With normal extents gone, fallback pass reclaims precached inodes */
+	sc.nr_to_scan = 8;
+	KUNIT_EXPECT_EQ(test, es_shrinker_scan(ctx, &sc), 4UL);
+	for (i = 0; i < ARRAY_SIZE(precached); i++)
+		KUNIT_EXPECT_EQ(test, EXT4_I(precached[i])->i_es_shk_nr, 0U);
+	for (i = 0; i < 4; i++)
+		KUNIT_EXPECT_EQ(test, ctx->sbi->s_es_shards[i].nr_inodes, 0L);
+}
+
+static void
+test_es_shrinker_referenced_normal_falls_back_to_precached(struct kunit *test)
+{
+	struct es_test_ctx *ctx = test->priv;
+	struct inode *inode1 = &ctx->ei->vfs_inode;
+	struct inode *inode2;
+	struct extent_status es;
+	struct shrink_control sc = {};
+
+	/* Force 1 shard so normal and precached inodes deterministically share it */
+	KUNIT_ASSERT_EQ(test, ext4_es_test_set_nr_shards(ctx->sbi, 1), 0);
+
+	inode2 = es_alloc_test_inode(test, ctx->sb, 250);
+	es_insert_extent(inode1, 10, 2, 100, EXTENT_STATUS_WRITTEN, false);
+	ext4_set_inode_state(inode1, EXT4_STATE_EXT_PRECACHED);
+	es_insert_extent(inode2, 10, 2, 200, EXTENT_STATUS_WRITTEN, false);
+	KUNIT_ASSERT_EQ(test,
+			ext4_es_lookup_extent(inode2, 10, NULL, &es, NULL), 1);
+
+	/* Exhausting nr_to_scan while aging normal inode2 does not fall back */
+	sc.nr_to_scan = 1;
+	KUNIT_EXPECT_EQ(test, es_shrinker_scan(ctx, &sc), 0UL);
+	KUNIT_EXPECT_EQ(test, sc.nr_scanned, 1UL);
+	KUNIT_EXPECT_EQ(test, ctx->ei->i_es_shk_nr, 1U);
+	KUNIT_EXPECT_EQ(test, EXT4_I(inode2)->i_es_shk_nr, 1U);
+
+	/*
+	 * Re-mark inode2 referenced; when aging normal inodes frees nothing
+	 * (nr_shrunk == 0) with budget left (nr_to_scan > 0), fall back to
+	 * precached inode1.
+	 */
+	KUNIT_ASSERT_EQ(test,
+			ext4_es_lookup_extent(inode2, 10, NULL, &es, NULL), 1);
+	sc.nr_to_scan = 2;
+	KUNIT_EXPECT_EQ(test, es_shrinker_scan(ctx, &sc), 1UL);
+	KUNIT_EXPECT_EQ(test, ctx->ei->i_es_shk_nr, 0U);
+	KUNIT_EXPECT_EQ(test, EXT4_I(inode2)->i_es_shk_nr, 1U);
+}
+
+static void
+test_es_shrinker_multi_shard_partial_reclaim_reenlists(struct kunit *test)
+{
+	struct es_test_ctx *ctx = test->priv;
+	struct inode *inodes[8];
+	struct shrink_control sc = {};
+	unsigned long total_shrunk = 0;
+	long total_on_list;
+	int i, e;
+
+	KUNIT_ASSERT_EQ(test, ext4_es_test_set_nr_shards(ctx->sbi, 4), 0);
+
+	for (i = 0; i < ARRAY_SIZE(inodes); i++) {
+		inodes[i] = es_alloc_test_inode(test, ctx->sb, 300 + i);
+		for (e = 0; e < 4; e++)
+			es_insert_extent(inodes[i], 10 + e * 10, 2,
+					 1000 + i * 100 + e * 10,
+					 EXTENT_STATUS_WRITTEN, false);
+	}
+
+	/*
+	 * Scan 2 extents at a time so each 4-extent inode is partially shrunk,
+	 * re-enlisted onto its shard tail, and completely drained in a later
+	 * scan.
+	 */
+	for (i = 0; i < 16; i++) {
+		unsigned long shrunk;
+
+		sc.nr_to_scan = 2;
+		shrunk = es_shrinker_scan(ctx, &sc);
+		KUNIT_ASSERT_NE(test, shrunk, SHRINK_STOP);
+		total_shrunk += shrunk;
+	}
+
+	KUNIT_EXPECT_EQ(test, total_shrunk, 32UL);
+	total_on_list = 0;
+	for (i = 0; i < 4; i++)
+		total_on_list += ctx->sbi->s_es_shards[i].nr_inodes;
+	KUNIT_EXPECT_EQ(test, total_on_list, 0L);
+	for (i = 0; i < ARRAY_SIZE(inodes); i++) {
+		KUNIT_EXPECT_EQ(test, EXT4_I(inodes[i])->i_es_shk_nr, 0U);
+		KUNIT_EXPECT_TRUE(test, list_empty(&EXT4_I(inodes[i])->i_es_list));
+	}
+}
+
 static void test_es_seq_shrinker_info_show_formats_stats(struct kunit *test)
 {
 	struct es_test_ctx *ctx = test->priv;
@@ -1630,6 +1778,9 @@ static struct kunit_case extents_status_test_cases[] = {
 	KUNIT_CASE(test_es_shrinker_ages_referenced_and_keeps_delayed),
 	KUNIT_CASE(test_es_shrinker_cursor_advances_and_wraps_around),
 	KUNIT_CASE(test_es_shrinker_skips_precached_inode_until_last_resort),
+	KUNIT_CASE(test_es_shrinker_multi_shard_reclaim_and_precached_fallback),
+	KUNIT_CASE(test_es_shrinker_referenced_normal_falls_back_to_precached),
+	KUNIT_CASE(test_es_shrinker_multi_shard_partial_reclaim_reenlists),
 	KUNIT_CASE(test_es_seq_shrinker_info_show_formats_stats),
 	{}
 };
diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index 602ce47fab9ff..398d502d232b8 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -10,8 +10,10 @@
  *
  * Ext4 extents status tree core functions.
  */
+#include <linux/hash.h>
 #include <linux/list_sort.h>
 #include <linux/proc_fs.h>
+#include <linux/random.h>
 #include <linux/seq_file.h>
 #include "ext4.h"
 
@@ -476,34 +478,42 @@ bool ext4_es_scan_clu(struct inode *inode,
 	return ret;
 }
 
+static struct ext4_es_shard *ext4_es_inode_shard(struct inode *inode)
+{
+	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
+
+	return &sbi->s_es_shards[hash_ptr(inode, EXT4_ES_MAX_SHARD_BITS) &
+				 (sbi->s_es_nr_shards - 1)];
+}
+
 static void ext4_es_list_add(struct inode *inode)
 {
 	struct ext4_inode_info *ei = EXT4_I(inode);
-	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
+	struct ext4_es_shard *shard = ext4_es_inode_shard(inode);
 
 	if (!list_empty(&ei->i_es_list))
 		return;
 
-	spin_lock(&sbi->s_es_lock);
+	spin_lock(&shard->lock);
 	if (list_empty(&ei->i_es_list)) {
-		list_add_tail(&ei->i_es_list, &sbi->s_es_list);
-		sbi->s_es_nr_inode++;
+		list_add_tail(&ei->i_es_list, &shard->list);
+		shard->nr_inodes++;
 	}
-	spin_unlock(&sbi->s_es_lock);
+	spin_unlock(&shard->lock);
 }
 
 static void ext4_es_list_del(struct inode *inode)
 {
 	struct ext4_inode_info *ei = EXT4_I(inode);
-	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
+	struct ext4_es_shard *shard = ext4_es_inode_shard(inode);
 
-	spin_lock(&sbi->s_es_lock);
+	spin_lock(&shard->lock);
 	if (!list_empty(&ei->i_es_list)) {
 		list_del_init(&ei->i_es_list);
-		sbi->s_es_nr_inode--;
-		WARN_ON_ONCE(sbi->s_es_nr_inode < 0);
+		shard->nr_inodes--;
+		WARN_ON_ONCE(shard->nr_inodes < 0);
 	}
-	spin_unlock(&sbi->s_es_lock);
+	spin_unlock(&shard->lock);
 }
 
 static inline struct pending_reservation *__alloc_pending(bool nofail)
@@ -1678,29 +1688,19 @@ void ext4_es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
 	ext4_da_release_space(inode, reserved);
 }
 
-static int __es_shrink(struct ext4_sb_info *sbi, int nr_to_scan,
-		       int *nr_scanned)
+/* Walk one shard once, reclaiming until *nr_to_scan is exhausted */
+static int __es_shrink_shard(struct ext4_es_shard *shard, bool retried,
+			     int *nr_to_scan, int *nr_skipped,
+			     bool *saw_precached)
 {
 	struct ext4_inode_info *ei;
-	struct ext4_es_stats *es_stats;
-	ktime_t start_time;
-	u64 scan_time;
 	int nr_to_walk;
 	int nr_shrunk = 0;
-	int retried = 0, nr_skipped = 0;
-	int orig_nr_to_scan = nr_to_scan;
-
-	es_stats = &sbi->s_es_stats;
-	start_time = ktime_get();
-
-retry:
-	if (list_empty(&sbi->s_es_list))
-		goto out;
 
-	spin_lock(&sbi->s_es_lock);
-	nr_to_walk = sbi->s_es_nr_inode;
-	while (nr_to_walk-- > 0 && !list_empty(&sbi->s_es_list)) {
-		ei = list_first_entry(&sbi->s_es_list, struct ext4_inode_info,
+	spin_lock(&shard->lock);
+	nr_to_walk = shard->nr_inodes;
+	while (nr_to_walk-- > 0 && !list_empty(&shard->list)) {
+		ei = list_first_entry(&shard->list, struct ext4_inode_info,
 				      i_es_list);
 
 		/*
@@ -1709,59 +1709,99 @@ static int __es_shrink(struct ext4_sb_info *sbi, int nr_to_scan,
 		 */
 		if (!retried && ext4_test_inode_state(&ei->vfs_inode,
 						EXT4_STATE_EXT_PRECACHED)) {
-			list_move_tail(&ei->i_es_list, &sbi->s_es_list);
-			nr_skipped++;
+			list_move_tail(&ei->i_es_list, &shard->list);
+			(*nr_skipped)++;
+			if (saw_precached)
+				*saw_precached = true;
 			continue;
 		}
 
 		if (!write_trylock(&ei->i_es_lock)) {
-			list_move_tail(&ei->i_es_list, &sbi->s_es_list);
-			nr_skipped++;
+			list_move_tail(&ei->i_es_list, &shard->list);
+			(*nr_skipped)++;
 			continue;
 		}
 		/*
 		 * Now we hold i_es_lock which protects us from inode reclaim
 		 * freeing inode under us. Take the inode off the list so that
 		 * other shrinkers don't run into it and freeing its last
-		 * extent doesn't need s_es_lock again.
+		 * extent doesn't need shard->lock again.
 		 */
 		list_del_init(&ei->i_es_list);
-		sbi->s_es_nr_inode--;
-		spin_unlock(&sbi->s_es_lock);
+		shard->nr_inodes--;
+		spin_unlock(&shard->lock);
 
-		nr_shrunk += es_reclaim_extents(ei, &nr_to_scan);
+		nr_shrunk += es_reclaim_extents(ei, nr_to_scan);
 		if (ei->i_es_shk_nr) {
 			/* Re-enlist under the lock needed for the next inode */
-			spin_lock(&sbi->s_es_lock);
-			list_add_tail(&ei->i_es_list, &sbi->s_es_list);
-			sbi->s_es_nr_inode++;
+			spin_lock(&shard->lock);
+			list_add_tail(&ei->i_es_list, &shard->list);
+			shard->nr_inodes++;
 			write_unlock(&ei->i_es_lock);
-			if (nr_to_scan <= 0) {
-				spin_unlock(&sbi->s_es_lock);
-				goto out;
+			if (*nr_to_scan <= 0) {
+				spin_unlock(&shard->lock);
+				return nr_shrunk;
 			}
 		} else {
 			write_unlock(&ei->i_es_lock);
-			if (nr_to_scan <= 0)
-				goto out;
-			if (nr_to_walk <= 0 || list_empty(&sbi->s_es_list))
-				goto check_retry;
-			spin_lock(&sbi->s_es_lock);
+			if (*nr_to_scan <= 0 || nr_to_walk <= 0 ||
+			    list_empty(&shard->list))
+				return nr_shrunk;
+			spin_lock(&shard->lock);
 		}
 	}
-	spin_unlock(&sbi->s_es_lock);
+	spin_unlock(&shard->lock);
+
+	return nr_shrunk;
+}
+
+static int __es_shrink(struct ext4_sb_info *sbi, int nr_to_scan,
+		       int *nr_scanned)
+{
+	struct ext4_es_stats *es_stats = &sbi->s_es_stats;
+	unsigned int nr_shards = sbi->s_es_nr_shards;
+	unsigned int start = get_random_u32_below(nr_shards);
+	u32 precached_mask = 0;
+	ktime_t start_time;
+	u64 scan_time;
+	int nr_shrunk = 0;
+	int retried = 0, nr_skipped = 0;
+	int orig_nr_to_scan = nr_to_scan;
+	unsigned int i;
+
+	BUILD_BUG_ON(sizeof(precached_mask) * BITS_PER_BYTE <
+		     EXT4_ES_MAX_SHARDS);
+
+	start_time = ktime_get();
+
+retry:
+	for (i = 0; i < nr_shards && nr_to_scan > 0; i++) {
+		unsigned int idx = (start + i) & (nr_shards - 1);
+		struct ext4_es_shard *shard = &sbi->s_es_shards[idx];
+		bool saw_precached = false;
+
+		if (retried && !(precached_mask & BIT(idx)))
+			continue;
+		if (list_empty(&shard->list))
+			continue;
+
+		nr_shrunk += __es_shrink_shard(shard, retried, &nr_to_scan,
+					       &nr_skipped,
+					       retried ? NULL : &saw_precached);
+		if (saw_precached)
+			precached_mask |= BIT(idx);
+	}
 
-check_retry:
 	/*
-	 * If we skipped any inodes, and we weren't able to make any
-	 * forward progress, try again to scan precached inodes.
+	 * If we skipped precached inodes and weren't able to make any
+	 * forward progress, try again to scan only the shards where we
+	 * saw precached inodes.
 	 */
-	if (nr_shrunk == 0 && nr_to_scan > 0 && nr_skipped && !retried) {
+	if (nr_shrunk == 0 && nr_to_scan > 0 && precached_mask && !retried) {
 		retried++;
 		goto retry;
 	}
 
-out:
 	*nr_scanned = orig_nr_to_scan - nr_to_scan;
 
 	scan_time = ktime_to_ns(ktime_sub(ktime_get(), start_time));
@@ -1824,8 +1864,8 @@ static unsigned long ext4_es_scan(struct shrinker *shrink,
 	 * extent still referenced correctly ages them without freeing
 	 * any, and that is real progress nr_shrunk would miss.
 	 *
-	 * nr_scanned can come back 0 for more than a genuinely empty
-	 * sbi->s_es_list: es_stats_shk_cnt is a stale percpu count, an
+	 * nr_scanned can come back 0 for more than genuinely empty
+	 * shard lists: es_stats_shk_cnt is a stale percpu count, an
 	 * inode can be momentarily skipped (precached, lock contended),
 	 * or durably have nothing shrinkable (i_es_shk_nr == 0) without
 	 * es_reclaim_extents() ever touching nr_to_scan. Treat all of
@@ -1845,7 +1885,7 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	struct ext4_sb_info *sbi = EXT4_SB((struct super_block *) seq->private);
 	struct ext4_es_stats *es_stats = &sbi->s_es_stats;
 	struct ext4_inode_info *ei;
-	unsigned int inode_cnt = 0;
+	unsigned int inode_cnt = 0, i;
 	unsigned int max_all_nr = 0, max_shk_nr = 0;
 	unsigned long shrunk;
 	u64 max_ino = 0, scan_time, max_scan_time;
@@ -1854,20 +1894,24 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 		return 0;
 
 	/* here we just find an inode that has the max nr. of objects */
-	spin_lock(&sbi->s_es_lock);
-	list_for_each_entry(ei, &sbi->s_es_list, i_es_list) {
-		/* Diagnostic snapshot without taking i_es_lock */
-		unsigned int all_nr = data_race(ei->i_es_all_nr);
-
-		inode_cnt++;
-		if (inode_cnt == 1 || all_nr > max_all_nr) {
-			max_ino = ei->vfs_inode.i_ino;
-			max_all_nr = all_nr;
+	for (i = 0; i < sbi->s_es_nr_shards; i++) {
+		struct ext4_es_shard *shard = &sbi->s_es_shards[i];
+
+		spin_lock(&shard->lock);
+		list_for_each_entry(ei, &shard->list, i_es_list) {
 			/* Diagnostic snapshot without taking i_es_lock */
-			max_shk_nr = data_race(ei->i_es_shk_nr);
+			unsigned int all_nr = data_race(ei->i_es_all_nr);
+
+			inode_cnt++;
+			if (inode_cnt == 1 || all_nr > max_all_nr) {
+				max_ino = ei->vfs_inode.i_ino;
+				max_all_nr = all_nr;
+				/* Diagnostic snapshot without taking i_es_lock */
+				max_shk_nr = data_race(ei->i_es_shk_nr);
+			}
 		}
+		spin_unlock(&shard->lock);
 	}
-	spin_unlock(&sbi->s_es_lock);
 
 	spin_lock(&es_stats->es_stats_lock);
 	scan_time = es_stats->es_stats_scan_time;
@@ -1897,21 +1941,74 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	return 0;
 }
 
+static struct ext4_es_shard *ext4_es_alloc_shards(unsigned int nr_shards)
+{
+	struct ext4_es_shard *shards;
+	unsigned int i;
+
+	shards = kzalloc_objs(struct ext4_es_shard, nr_shards);
+	if (!shards)
+		return NULL;
+
+	for (i = 0; i < nr_shards; i++) {
+		spin_lock_init(&shards[i].lock);
+		INIT_LIST_HEAD(&shards[i].list);
+	}
+	return shards;
+}
+
+#if IS_ENABLED(CONFIG_EXT4_KUNIT_TESTS)
+/* Only valid while no inode is on any shard */
+int ext4_es_test_set_nr_shards(struct ext4_sb_info *sbi,
+			       unsigned int nr_shards)
+{
+	struct ext4_es_shard *shards;
+	unsigned int i;
+
+	if (!nr_shards || nr_shards > EXT4_ES_MAX_SHARDS ||
+	    !is_power_of_2(nr_shards))
+		return -EINVAL;
+
+	for (i = 0; i < sbi->s_es_nr_shards; i++) {
+		if (!list_empty(&sbi->s_es_shards[i].list))
+			return -EBUSY;
+	}
+
+	shards = ext4_es_alloc_shards(nr_shards);
+	if (!shards)
+		return -ENOMEM;
+
+	kfree(sbi->s_es_shards);
+	sbi->s_es_shards = shards;
+	sbi->s_es_nr_shards = nr_shards;
+	return 0;
+}
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_test_set_nr_shards);
+#endif
+
 int ext4_es_register_shrinker(struct ext4_sb_info *sbi)
 {
+	unsigned int nr_shards;
 	int err;
 
 	/* Make sure we have enough bits for physical block number */
 	BUILD_BUG_ON(ES_SHIFT < 48);
-	INIT_LIST_HEAD(&sbi->s_es_list);
-	sbi->s_es_nr_inode = 0;
-	spin_lock_init(&sbi->s_es_lock);
+	BUILD_BUG_ON(!is_power_of_2(EXT4_ES_MAX_SHARDS));
+
+	nr_shards = roundup_pow_of_two(clamp_t(unsigned int,
+					       num_possible_cpus() / 2,
+					       1, EXT4_ES_MAX_SHARDS));
+	sbi->s_es_shards = ext4_es_alloc_shards(nr_shards);
+	if (!sbi->s_es_shards)
+		return -ENOMEM;
+	sbi->s_es_nr_shards = nr_shards;
+
 	spin_lock_init(&sbi->s_es_stats.es_stats_lock);
 	sbi->s_es_stats.es_stats_shrunk = 0;
 	err = percpu_counter_init(&sbi->s_es_stats.es_stats_cache_hits, 0,
 				  GFP_KERNEL);
 	if (err)
-		return err;
+		goto err0;
 	err = percpu_counter_init(&sbi->s_es_stats.es_stats_cache_misses, 0,
 				  GFP_KERNEL);
 	if (err)
@@ -1946,6 +2043,10 @@ int ext4_es_register_shrinker(struct ext4_sb_info *sbi)
 	percpu_counter_destroy(&sbi->s_es_stats.es_stats_cache_misses);
 err1:
 	percpu_counter_destroy(&sbi->s_es_stats.es_stats_cache_hits);
+err0:
+	kfree(sbi->s_es_shards);
+	sbi->s_es_shards = NULL;
+	sbi->s_es_nr_shards = 0;
 	return err;
 }
 
@@ -1961,6 +2062,9 @@ void ext4_es_destroy_stats(struct ext4_sb_info *sbi)
 	percpu_counter_destroy(&sbi->s_es_stats.es_stats_cache_misses);
 	percpu_counter_destroy(&sbi->s_es_stats.es_stats_all_cnt);
 	percpu_counter_destroy(&sbi->s_es_stats.es_stats_shk_cnt);
+	kfree(sbi->s_es_shards);
+	sbi->s_es_shards = NULL;
+	sbi->s_es_nr_shards = 0;
 }
 
 /*
diff --git a/fs/ext4/extents_status.h b/fs/ext4/extents_status.h
index 0bd009afd0f12..03f9432ac0889 100644
--- a/fs/ext4/extents_status.h
+++ b/fs/ext4/extents_status.h
@@ -74,6 +74,15 @@ struct ext4_es_tree {
 	struct extent_status *cache_es;	/* recently accessed extent */
 };
 
+#define EXT4_ES_MAX_SHARD_BITS	5
+#define EXT4_ES_MAX_SHARDS	BIT(EXT4_ES_MAX_SHARD_BITS)
+
+struct ext4_es_shard {
+	spinlock_t lock;	/* protects the fields below */
+	struct list_head list;	/* inodes with reclaimable extents */
+	long nr_inodes;		/* length of list */
+} ____cacheline_aligned_in_smp;
+
 struct ext4_es_stats {
 	struct percpu_counter es_stats_cache_hits;
 	struct percpu_counter es_stats_cache_misses;
@@ -242,6 +251,10 @@ static inline void ext4_es_store_pblock_status(struct extent_status *es,
 extern int ext4_es_register_shrinker(struct ext4_sb_info *sbi);
 extern void ext4_es_unregister_shrinker(struct ext4_sb_info *sbi);
 extern void ext4_es_destroy_stats(struct ext4_sb_info *sbi);
+#if IS_ENABLED(CONFIG_EXT4_KUNIT_TESTS)
+int ext4_es_test_set_nr_shards(struct ext4_sb_info *sbi,
+			       unsigned int nr_shards);
+#endif
 
 extern int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v);
 
diff --git a/fs/ext4/indirect-test.c b/fs/ext4/indirect-test.c
index 8d4a430ecb272..6a85f22b41f67 100644
--- a/fs/ext4/indirect-test.c
+++ b/fs/ext4/indirect-test.c
@@ -525,8 +525,6 @@ static int ind_test_init(struct kunit *test)
 	spin_lock_init(&sbi->s_error_lock);
 	spin_lock_init(&sbi->s_md_lock);
 	spin_lock_init(&sbi->s_bdev_wb_lock);
-	spin_lock_init(&sbi->s_es_lock);
-	INIT_LIST_HEAD(&sbi->s_es_list);
 	mutex_init(&sbi->s_fc_lock);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_MAIN]);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_STAGING]);
diff --git a/fs/ext4/ioctl-test.c b/fs/ext4/ioctl-test.c
index 8cdb4f7dd639b..87da21d1ec098 100644
--- a/fs/ext4/ioctl-test.c
+++ b/fs/ext4/ioctl-test.c
@@ -353,8 +353,6 @@ static int ioctl_test_init(struct kunit *test)
 	spin_lock_init(&sbi->s_error_lock);
 	spin_lock_init(&sbi->s_md_lock);
 	spin_lock_init(&sbi->s_bdev_wb_lock);
-	spin_lock_init(&sbi->s_es_lock);
-	INIT_LIST_HEAD(&sbi->s_es_list);
 	mutex_init(&sbi->s_fc_lock);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_MAIN]);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_STAGING]);
diff --git a/fs/ext4/migrate-test.c b/fs/ext4/migrate-test.c
index 5a616827e78c8..855a702880808 100644
--- a/fs/ext4/migrate-test.c
+++ b/fs/ext4/migrate-test.c
@@ -608,8 +608,6 @@ static int migrate_test_init(struct kunit *test)
 	spin_lock_init(&sbi->s_error_lock);
 	spin_lock_init(&sbi->s_md_lock);
 	spin_lock_init(&sbi->s_bdev_wb_lock);
-	spin_lock_init(&sbi->s_es_lock);
-	INIT_LIST_HEAD(&sbi->s_es_list);
 	mutex_init(&sbi->s_fc_lock);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_MAIN]);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_STAGING]);
diff --git a/fs/ext4/resize-test.c b/fs/ext4/resize-test.c
index 81c9fd96816c6..88df04cf464f4 100644
--- a/fs/ext4/resize-test.c
+++ b/fs/ext4/resize-test.c
@@ -701,8 +701,6 @@ static int resize_test_init(struct kunit *test)
 	spin_lock_init(&sbi->s_error_lock);
 	spin_lock_init(&sbi->s_md_lock);
 	spin_lock_init(&sbi->s_bdev_wb_lock);
-	spin_lock_init(&sbi->s_es_lock);
-	INIT_LIST_HEAD(&sbi->s_es_list);
 	mutex_init(&sbi->s_fc_lock);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_MAIN]);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_STAGING]);
-- 
2.39.5
