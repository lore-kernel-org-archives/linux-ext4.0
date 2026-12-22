Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910271;
	b=BVEf52RsSsDkVTar/bxd8tqqNyp2xJEpwl3uW1aTx2UkqMfHOCZaQRT7dxJuPUmV03nX
	 SQp7OvqNThmONIJ8tG5giDltvKxlcYw53OtuBkJfXGrCWMDaldV8CH0iSyZE0ygazq/MA
	 odkGHutBVHgldbl2rwnKdlnDEXQR36S47tW6dNJsLBEoZxKTIqpCoPJEpJIf5hpdVF8PT
	 T6eoMMnvgSFhoD58IbvZYKAyg35+mfOYqkXvdwZpiFGKNVTFuUGOZ0V/ZtWGfGoHAh/h5
	 mz9VMlKVZABA9QE5YaOezAtoN/prulszjFuDh9lUsVMsN3T73Bz0v7L4v7lEA1Oukog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910271;
	h=DMARC-Filter:DKIM-Signature:Cc:To:Subject:Date:
	 Content-Transfer-Encoding:X-Lms-Return-Path:Mime-Version:From:
	 Message-Id:X-Original-From:Content-Type;
	bh=yBjw4U99zKa8QxOk7OiNN2rurqKhOwXg98j1NkGxqJ8=;
	b=jOUZGkAS4vTrkS8vHB1A2YZ+N7SYb9CmNHEiWN9npAPNdICnvWyfz/xt/SO0sKhAxKU4
	 U5XMjrM3b7UOgI8r5rIBTY2HLaHLAPbUVqHdndvAC6eg5alGwVKJluEguRxHKguZ/Wn2h
	 VtiGCGsNRpYQ+HppbpHQAYzctct/Nk72/uhOUt6UXNNQG8U1RTO7d79fP/1cvFJYgoBgc
	 Cm0E2xZSJ9ohwAfhR/atLdx1CXPHZEzWRuCBthCyOy0hc2O7ECHYN6z4F02YIWv3ByW11
	 40d7hRIUQWQL+GuC7jlZTOKYX0FapokvqLXyz3wdX8Be1nx49w9qK+p5wPy/LQEsjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=B3kWWwEY;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7F7606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=B3kWWwEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797910261; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=yBjw4U99zKa8QxOk7OiNN2rurqKhOwXg98j1NkGxqJ8=;
 b=B3kWWwEYybC+wKkKLHWu3wFWdBvczRF2FIPneN7uFyS1frudbaFbhKLNtYrYXv0wTrLfX7
 trCRixKVsmLh6dXsivNbApwV79/yG5gNJroWZZDn6NtB/v8yolUSN0hGSaDFFiScx9zfu6
 cuRrd5SuHWg6/jZnBJYphsobYr41GWGdArDFGgkMq3/idbgNj1nybg0OHxhO41QeWoHmsM
 r2bNpZpxPHCBfpV6PsJzTENIH4NVLSjc98zVEcoXe7S+02Io57lN6FRaYKAfGJramjxnhO
 6kyc+E7jdlTwQ0bQYXSW817PZRtlDgyDkbAKOkiGIj+z6Bb781xtW1EuvfvcqQ==
Cc: "Jan Kara" <jack@suse.cz>, "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Vlastimil Babka" <vbabka@kernel.org>, 
	"Jonathan Corbet" <corbet@lwn.net>, <linux-ext4@vger.kernel.org>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
To: "Theodore Ts'o" <tytso@mit.edu>, "David Hildenbrand" <david@kernel.org>
Subject: [PATCH] ext4: respect vfs_cache_pressure in extent status shrinker
Date: Tue, 22 Dec 2026 11:30:45 +0800
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b29eef3+e93df1+vger.kernel.org+maxing.lan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: "Xing Ma" <maxing.lan@bytedance.com>
Message-Id: <20261222113045.1416075-1-maxing.lan@bytedance.com>
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8

super_cache_count() and other filesystem metadata shrinkers
(dqcache_shrink_count(), gfs2_qd_shrink_count(),
nfs_access_cache_count(), and nfs4_xattr_*_count()) scale their reported
freeable counts via vfs_pressure_ratio() so vm.vfs_cache_pressure and
vm.vfs_cache_pressure_denom govern metadata reclaim relative to page
cache reclaim.

ext4_es_count() currently returns the raw reclaimable count directly and
ignores vm.vfs_cache_pressure. When an administrator lowers
vm.vfs_cache_pressure to retain filesystem metadata across buffered-read
churn, super_cache_count() retains ext4 inodes while ext4_es_shrinker
keeps evicting their extent status mappings at the default rate. For
fragmented files with external extent-tree blocks (depth >= 1),
subsequent lookups miss in the extent status tree and must re-walk the
extent tree (issuing synchronous 4 KiB leaf reads when the underlying
block-device buffer heads are also cold). Conversely, raising
vm.vfs_cache_pressure above vm.vfs_cache_pressure_denom does not
increase extent status reclaim pressure.

Scale the object count returned by ext4_es_count() with
vfs_pressure_ratio(). At the default vm.vfs_cache_pressure=100 and
vm.vfs_cache_pressure_denom=100, behavior is unchanged.

Behavior and compatibility notes:
- Zero pressure (vm.vfs_cache_pressure = 0): vfs_pressure_ratio()
  returns 0, so MM reclaim and slab dropping (drop_caches=2 or 3) skip
  ext4_es_shrinker (shrinker debugfs "scan" still invokes scan_objects()
  directly). Unlike unused inodes, open files keep their inode pinned
  regardless of vfs_cache_pressure; previously ext4_es_shrinker still
  reclaimed rebuildable written/unwritten/hole ES entries from open
  inodes at pressure=0, whereas with this change open fragmented files
  retain their extent_status slab under MM reclaim and drop_caches=2/3,
  matching super_cache_count() and the OOM warning in
  Documentation/admin-guide/sysctl/vm.rst (updated accordingly).
- Scope and small counts: s_es_shrinker is a global per-superblock
  shrinker (not memcg- or NUMA-aware), matching dqcache_shrink_count().
  When the approximate central count satisfies nr * pressure < denom,
  integer truncation returns 0 and do_shrink_slab() skips that
  superblock before reading nr_deferred, matching per-superblock
  super_cache_count().
- High pressure and observability: ext4_es_scan() already accounts
  sc->nr_scanned and returns SHRINK_STOP when nr_scanned == 0.
  trace_ext4_es_shrink_count() keeps reporting unscaled es_stats_shk_cnt
  for consistency with ext4_es_shrink_scan_enter/exit and
  /proc/fs/ext4/<dev>/es_shrinker_info, while debugfs "count" shows the
  scaled value and mm_shrink_slab_start logs scaled freeable when > 0.
- KUnit: update test_es_shrinker_ages_referenced_and_keeps_delayed() to
  assert both raw percpu_counter_read_positive(shk_cnt) == 4 (keeping
  delayed-extent exclusion verified even if vfs_pressure_ratio(4UL)
  truncates to 0 at pressure < 25) and count == vfs_pressure_ratio(4UL).

Verified in a 1 GiB / 4 vCPU KVM guest (slab_nomerge, 4 KiB ext4 on
/dev/vdb, cold buffered-read churn on separate /dev/vdc):
- 400 open depth-1 fragmented files (400 written extents + 399 holes
  each, 2 external 4 KiB leaves/file = 800 leaves, 319,202 ES entries,
  12.2 MiB extent_status slab), 3.6 GiB churn, then 800 seeded-random
  O_DIRECT 4 KiB probes (1/leaf, 3 repeats each):
  - Unpatched p=10: 867-6,627 ES retained (97.9%-99.7% evicted), ES
    misses 751/790/791 (mean 777); p=100: 867-1,251 retained, misses
    800/791/791; p=200: 867-1,123 retained, misses 791/791/791.
  - Patched p=10: 141,923-229,859 ES retained (5.5-8.8 MiB, 44%-72%),
    ES misses 132/258/216 (mean 202 vs 777, -74%). When leaf buffers
    were evicted from bdev cache, each avoided ES miss avoided a
    synchronous 4 KiB ext4_ext_load_extent read (132 vs 751 reads on
    rep=0); when leaf buffers remained uptodate in bdev cache,
    ext4_ext_load_extent was 0-3 and wall time was within noise.
  - Patched p=100: 355-1,507 retained, misses 796/800/791 (matches
    unpatched).
  - Patched p=200: 0-355 retained (318,847-319,202 shrunk).
- Closed-file check (same 400 files at p=10): 175,971 vs 1,891 ES
  retained (219 vs 789 misses) with inodes preserved.
- Heavy open-file anon pressure (500 open files x 1,000 extents =
  998,502 ES, 38.1 MiB slab):
  - Patched p=10: 500 MiB private anon reclaimed 260,223 ES;
    drop_caches=2 reclaimed 705,408 more (leaving 32,871 from
    drop_slab()'s freed >> shift exit under 10% scaling); 550 MiB
    pressure reclaimed all 998,502 ES.
  - Patched p=0: 0 ES reclaimed under anon pressure or drop_caches=2
    (38.1 MiB pinned).
- KUnit ext4_extents_status_test: 33/33 passed.

Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 Documentation/admin-guide/sysctl/vm.rst | 5 +++++
 fs/ext4/extents_status-test.c           | 4 +++-
 fs/ext4/extents_status.c                | 3 ++-
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c1..cb53d48d932d2 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -1151,6 +1151,11 @@ find freeable directory and inode objects. When vfs_cache_pressure equals
 (10 * vfs_cache_pressure_denom), it will look for ten times more freeable
 objects than there are.
 
+Filesystem metadata shrinkers such as VFS/GFS2 quotas, NFS access and xattr
+caches, and ext4's extent status cache also scale their reported counts with
+this setting and are skipped by memory reclaim and slab cache dropping
+(drop_caches=2 or 3) when vfs_cache_pressure=0.
+
 Note: This setting should always be used together with vfs_cache_pressure_denom.
 
 vfs_cache_pressure_denom
diff --git a/fs/ext4/extents_status-test.c b/fs/ext4/extents_status-test.c
index 825d12513e4af..243245e688524 100644
--- a/fs/ext4/extents_status-test.c
+++ b/fs/ext4/extents_status-test.c
@@ -6,6 +6,7 @@
 #include <kunit/test.h>
 #include <kunit/test-bug.h>
 #include <kunit/static_stub.h>
+#include <linux/dcache.h>
 #include <linux/fs_context.h>
 #include <linux/seq_file.h>
 
@@ -1488,8 +1489,9 @@ test_es_shrinker_ages_referenced_and_keeps_delayed(struct kunit *test)
 	 * (which uses percpu_counter_read_positive) sees all 4 extents on SMP.
 	 */
 	percpu_counter_set(shk_cnt, percpu_counter_sum_positive(shk_cnt));
+	KUNIT_EXPECT_EQ(test, percpu_counter_read_positive(shk_cnt), (s64)4);
 	count = es_shrinker_count(ctx, &sc);
-	KUNIT_EXPECT_EQ(test, count, 4UL);
+	KUNIT_EXPECT_EQ(test, count, vfs_pressure_ratio(4UL));
 
 	/*
 	 * First scan (nr_to_scan = 5):
diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f9d46..fc6c39b12eddf 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -10,6 +10,7 @@
  *
  * Ext4 extents status tree core functions.
  */
+#include <linux/dcache.h>
 #include <linux/list_sort.h>
 #include <linux/proc_fs.h>
 #include <linux/seq_file.h>
@@ -1769,7 +1770,7 @@ static unsigned long ext4_es_count(struct shrinker *shrink,
 	sbi = shrink->private_data;
 	nr = percpu_counter_read_positive(&sbi->s_es_stats.es_stats_shk_cnt);
 	trace_ext4_es_shrink_count(sbi->s_sb, sc->nr_to_scan, nr);
-	return nr;
+	return vfs_pressure_ratio(nr);
 }
 
 static unsigned long ext4_es_scan(struct shrinker *shrink,

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.39.5
