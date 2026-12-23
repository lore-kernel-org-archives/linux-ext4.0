Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009795;
	b=G09IiHWureZLfrpMNSxgPJ2i9tfIG3f4CmI1RqlXRwJKSrpNzBtOXaRjLD6vqr1o2Df/
	 ZjZfgL06Y1wg2V34LcqKEeGaHKT24Dsfk7V2G1zPJfX26p8RH5JQsUATtIEKRKwcOqiL7
	 adJwdbZunc+c7cKC6j63U7N5HMQpwHrEnzp3nOKUoVXa1scGlwuKjp4L08/55/QGOV3hu
	 G4o+psmNFhyRBTHY4+jdquxaEfxi6yQVRauEtf0FLRKJOSBJstFD1Hf3QCC3ug24friQ3
	 SJQSmyAYSlPNv7pE8fHahTSj76SqGmgKQpwnV4PazeSaytOKwlFbCHwloeBEchDMVvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009795;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:From:
	 References:Mime-Version:To:Cc:Content-Type:Subject:X-Lms-Return-Path:
	 X-Original-From:X-Mailer:In-Reply-To:Date:Message-Id;
	bh=7KNUXIY3ePwRji1r3ob91swqhk0qOAExMWQKyGFjpgU=;
	b=o5O+F+DbzwCVUFZnnak/PGCofYaxBGNy/t+fwnrCy4lmpx4j2TgkHpNpznwqPX4+aTwl
	 DX5R/FlNe42CUa67Dgd4MvrNIPnOe2iIbRJAY70X8I9yIm6tcUr5P803CIOsiJ9K+MC+m
	 6Idn3CkFCjy/lbHC0VW3MDbrNTnPeKq3Sw9clZfpNeWwVMjFpwDHMynXc6joApmpxYTso
	 ooY7C7jHHLBf6S+H6fbDigx8oRP/7cjzeP8KJuQte81pDCGcV4LxgEPK2ZOvSI0FhFGcI
	 u2RXvh/KqecO0xMjbd1lOR2f+FjO3J/Wc2YG1oMuuRVNK99VkaixWB4EAHa0H1NS+0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="ReV90S9/";
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19058606A31A
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 07:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19058606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ReV90S9/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798009790; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7KNUXIY3ePwRji1r3ob91swqhk0qOAExMWQKyGFjpgU=;
 b=ReV90S9/RtoYjlhCoYiucCLuJIKjrlGs+kzg5J79tOKMps1OCKVHhGyFGUAeqpux34mQSk
 0eEJViqHa/UcWVG/+rOllkKjPcODJFGqK7adBes4KuHfpWPZJ5bafQFkVKR7OnFaOj731Q
 ZFVNQQ2jTBMs45nuQRIMrrr0J4BQu/SA1YkFguRcN3cYlYEGk7HPksmDyis0arHYJ2dCZB
 jnGxs9RqT/+mXiSsBztec6fpYQFfI4AMrYdJ/4FTvZmrNdt/xk5Dio/1o1wVXaEip1ZjZh
 gRx0fdqKj0fbhFCCDtRrnboGD/lte8ecDUpDa2G6HDTMgtMsJvVbZd/HHYk4QQ==
Content-Transfer-Encoding: 7bit
From: "Fengnan Chang" <changfengnan@bytedance.com>
References: <20261223070857.865961-1-changfengnan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>
Cc: "Jan Kara" <jack@suse.cz>, "Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, "Zheng Liu" <wenqing.lz@taobao.com>, 
	"Qi Zheng" <zhengqi.arch@bytedance.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH 3/4] ext4: isolate es shrinker runtime stats into a dedicated cacheline
X-Lms-Return-Path: <lba+26b2b73bc+b3f88a+vger.kernel.org+changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261223070857.865961-1-changfengnan@bytedance.com>
Date: Wed, 23 Dec 2026 07:08:56 +0000
Message-Id: <20261223070857.865961-4-changfengnan@bytedance.com>

struct ext4_es_stats tracks three diagnostic shrinker metrics reported in
/proc/fs/ext4/<dev>/es_shrinker_info: two moving averages
(es_stats_scan_time and es_stats_shrunk) and the peak scan latency
(es_stats_max_scan_time).  Currently these fields sit in the same
cachelines as the percpu_counter structures (es_stats_all_cnt,
es_stats_shk_cnt, and cache hit/miss counters) and are written on every
__es_shrink() call without locking.

Under concurrent reclaim this causes:
- False-sharing cacheline bounces between shrinker stats writes and
  percpu_counter metadata accesses.
- Data races and lost updates when multiple CPUs update the moving
  averages concurrently.
- Possible torn 64-bit u64 reads of scan times in
  ext4_seq_es_shrinker_info_show() on 32-bit architectures.

Place the three runtime stats fields in their own cacheline-aligned group
guarded by a dedicated spinlock (es_stats_lock):

- In __es_shrink(), skip locking unless the scan examined at least one
  extent (*nr_scanned > 0) or scan_time exceeds
  READ_ONCE(es_stats_max_scan_time), and use spin_trylock() so contended
  stats samples are dropped rather than stalling memory reclaim.
- In ext4_seq_es_shrinker_info_show(), read a consistent snapshot under
  es_stats_lock.

As a small accounting improvement, zero-progress calls (*nr_scanned == 0)
no longer dilute the moving averages, while still updating max scan time.
This patch was benchmarked together with patch 2; see patch 4 for full
results.

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 fs/ext4/extents_status.c | 47 ++++++++++++++++++++++++++--------------
 fs/ext4/extents_status.h |  9 +++++---
 2 files changed, 37 insertions(+), 19 deletions(-)

diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index 734e5f8cf59f4..602ce47fab9ff 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1765,18 +1765,25 @@ static int __es_shrink(struct ext4_sb_info *sbi, int nr_to_scan,
 	*nr_scanned = orig_nr_to_scan - nr_to_scan;
 
 	scan_time = ktime_to_ns(ktime_sub(ktime_get(), start_time));
-	if (likely(es_stats->es_stats_scan_time))
-		es_stats->es_stats_scan_time = (scan_time +
-				es_stats->es_stats_scan_time*3) / 4;
-	else
-		es_stats->es_stats_scan_time = scan_time;
-	if (scan_time > es_stats->es_stats_max_scan_time)
-		es_stats->es_stats_max_scan_time = scan_time;
-	if (likely(es_stats->es_stats_shrunk))
-		es_stats->es_stats_shrunk = (nr_shrunk +
-				es_stats->es_stats_shrunk*3) / 4;
-	else
-		es_stats->es_stats_shrunk = nr_shrunk;
+	if ((*nr_scanned > 0 ||
+	     scan_time > READ_ONCE(es_stats->es_stats_max_scan_time)) &&
+	    spin_trylock(&es_stats->es_stats_lock)) {
+		if (*nr_scanned > 0) {
+			if (likely(es_stats->es_stats_scan_time))
+				es_stats->es_stats_scan_time = (scan_time +
+					es_stats->es_stats_scan_time * 3) / 4;
+			else
+				es_stats->es_stats_scan_time = scan_time;
+			if (likely(es_stats->es_stats_shrunk))
+				es_stats->es_stats_shrunk = (nr_shrunk +
+					es_stats->es_stats_shrunk * 3) / 4;
+			else
+				es_stats->es_stats_shrunk = nr_shrunk;
+		}
+		if (scan_time > es_stats->es_stats_max_scan_time)
+			WRITE_ONCE(es_stats->es_stats_max_scan_time, scan_time);
+		spin_unlock(&es_stats->es_stats_lock);
+	}
 
 	trace_ext4_es_shrink(sbi->s_sb, nr_shrunk, scan_time,
 			     nr_skipped, retried);
@@ -1840,7 +1847,8 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	struct ext4_inode_info *ei;
 	unsigned int inode_cnt = 0;
 	unsigned int max_all_nr = 0, max_shk_nr = 0;
-	u64 max_ino = 0;
+	unsigned long shrunk;
+	u64 max_ino = 0, scan_time, max_scan_time;
 
 	if (v != SEQ_START_TOKEN)
 		return 0;
@@ -1861,6 +1869,12 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	}
 	spin_unlock(&sbi->s_es_lock);
 
+	spin_lock(&es_stats->es_stats_lock);
+	scan_time = es_stats->es_stats_scan_time;
+	max_scan_time = es_stats->es_stats_max_scan_time;
+	shrunk = es_stats->es_stats_shrunk;
+	spin_unlock(&es_stats->es_stats_lock);
+
 	seq_printf(seq, "stats:\n  %lld objects\n  %lld reclaimable objects\n",
 		   percpu_counter_sum_positive(&es_stats->es_stats_all_cnt),
 		   percpu_counter_sum_positive(&es_stats->es_stats_shk_cnt));
@@ -1871,14 +1885,14 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 		seq_printf(seq, "  %d inodes on list\n", inode_cnt);
 
 	seq_printf(seq, "average:\n  %llu us scan time\n",
-	    div_u64(es_stats->es_stats_scan_time, 1000));
-	seq_printf(seq, "  %lu shrunk objects\n", es_stats->es_stats_shrunk);
+		   div_u64(scan_time, 1000));
+	seq_printf(seq, "  %lu shrunk objects\n", shrunk);
 	if (inode_cnt)
 		seq_printf(seq,
 		    "maximum:\n  %llu inode (%u objects, %u reclaimable)\n"
 		    "  %llu us max scan time\n",
 		    max_ino, max_all_nr, max_shk_nr,
-		    div_u64(es_stats->es_stats_max_scan_time, 1000));
+		    div_u64(max_scan_time, 1000));
 
 	return 0;
 }
@@ -1892,6 +1906,7 @@ int ext4_es_register_shrinker(struct ext4_sb_info *sbi)
 	INIT_LIST_HEAD(&sbi->s_es_list);
 	sbi->s_es_nr_inode = 0;
 	spin_lock_init(&sbi->s_es_lock);
+	spin_lock_init(&sbi->s_es_stats.es_stats_lock);
 	sbi->s_es_stats.es_stats_shrunk = 0;
 	err = percpu_counter_init(&sbi->s_es_stats.es_stats_cache_hits, 0,
 				  GFP_KERNEL);
diff --git a/fs/ext4/extents_status.h b/fs/ext4/extents_status.h
index 01cddcaaa68ed..0bd009afd0f12 100644
--- a/fs/ext4/extents_status.h
+++ b/fs/ext4/extents_status.h
@@ -75,13 +75,16 @@ struct ext4_es_tree {
 };
 
 struct ext4_es_stats {
-	unsigned long es_stats_shrunk;
 	struct percpu_counter es_stats_cache_hits;
 	struct percpu_counter es_stats_cache_misses;
-	u64 es_stats_scan_time;
-	u64 es_stats_max_scan_time;
 	struct percpu_counter es_stats_all_cnt;
 	struct percpu_counter es_stats_shk_cnt;
+
+	/* Shrinker runtime stats isolated from counter cachelines */
+	spinlock_t es_stats_lock ____cacheline_aligned_in_smp;
+	u64 es_stats_scan_time;
+	u64 es_stats_max_scan_time;
+	unsigned long es_stats_shrunk;
 };
 
 /*
-- 
2.39.5
