Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275091;
	b=F9thbw22nertBb0GWBAK/M2cc7igFL6Rmk2XOfIGbuRuyv3cUvr5/Pl8DSA3gu+ib+++
	 BFfNXC6ouXqDMGq6Vc8XfQM67Gr75kvqdl4dbjuAdH51SJYfi5LzVYSU+/DL1pGu203/q
	 yFOSpXNdgLRJpjWlmP/Kj4Wkyf3vA2OPI8eLom5d2ttabB6zwhEnOty3XmbOGpSIMgr80
	 UGNRgPIxXqo44t1hb6qe6/S57LtL4vk9GpRV4UJeHev7lmOToU6Swk3OfpH3KCnAIYZ5d
	 WYPi7YNAmUwG68wL9MUrBGnCnBxP5bWvZRW+HfQvi7oee2cuwPOYWkbBkYI1TCa0Oqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275091;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XyNoy0QBGC+vu+KD59k3dlF0+qHbxeP8ez29utA35bI=;
	b=PwoZLDzxde1/8FzGu76WMc71DGvjvo00i4dZ55DBQkSnKtAQpHgtmqxbBSKby4vVkSRm
	 go5TT/DHV0A6lw2e8q2lhd+wE9354yzluuC9NPPtAXDBe6L3WUjUVuIVhwD9e0hgPwLC/
	 PG4ocFs/rxakm7nGrKD0815xwhSA/pOOqs82bwU54gRehuKGhcwridw8MiyTw1BWlASNd
	 HWNOL1rO65SHrbClSXm7Dc/rCLlg9/aHogHxBGCl75YepUEg0aFY9zjMezv4a78Yg9k0i
	 AiAo1wGfchKXVM+DSsgj3iLqcJuJmB9PQLauDGsCWLqrO0NQK+VaGBaH/M2V7LwgAIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EB6606A322
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 08:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75EB6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so1553256eec.0
        for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 00:51:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275089; x=1798879889;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XyNoy0QBGC+vu+KD59k3dlF0+qHbxeP8ez29utA35bI=;
        b=kuxl4pVhyaYCmoPCSuK/FEZmhztU/iv3SKqb8SfURagA7AFrtaTtjYIf5ZChftFFCb
         5kU+Q2xldkeZD3MBv6q8A8qcRWwaicKOZwkBmMwS1T1wj7ratu/8Ueoi92y25jNVM/f0
         rc3YLQ71+EQSu46+D2yXoy4FnsmdBHSWlWWjWmXvKOmNWubbcL7+x/yaGqMt3bGlqEC4
         PmShzUyOHYJit23n3d96hJUBsrnzyU8vEl6uY1UBL5wXX07G6EsIQpNkQ4KodJRol4m2
         5wjoMsyA++zOgkSE2gJ5Pr1jw62vGt6xuEfJ8M4XEm9D2oRIOLUYClA7h+UImeYMPwc8
         nCSA==
X-Gm-Message-State: AB4q+uHUrbug5vXqf5uLUiUxDkN369qA+GbuCGU95GI3wbt/xJ1ofd8B
	TeL94Pd0XJJ4LxozwmVcCSFM5/tGlIh30Y+Y+hR882ICXSkmfcHy3s9n
X-Gm-Gg: AZFdTZe0Wm1G/G0AhhsMcP/BoalUPrcJpiO2whOeLNPT+bPrGdHMHtvb1Cdzn87IuHq
	qfG2KA+p8X18KxGr14kz+FEg9S/qL9tctWud5k4Y+a0PDFtx/6Lw86Bt9UBm/ZSaDUyr5Qv6b24
	F9lE2tV4obPqv00zU7v0Cf8950YjZuvh5yc3UtIj7XWCAQEofEEZAeY6z6wNaeDBUu1zKBL54n4
	DjH1WD6n/rDXOQZL+vMq8cFcz7HQJiAUPkjbdSaN+jznEHrNds69UDkDMBnkQ7xARtvaV3o8fxu
	z/4s+JAE39h9uEbr/W2x2azvV+5XQWiyQAgFnvU8k8QA1/X8ySgRKvqcP7+aoXqjBjs78ewj6pS
	VHsdjERaZncXI0NVpn32Fhm/ypqn/BPXzqpc2reEfNMz1PF8eOVRoxJaG3wzIoV7N1vI0RFhkYO
	B4Y5g5yCzWGtxN+SgtfvJW6RhpRM70ubecIW6EUu4U+mIkVP/3zvF8fziDyfSmX3Rk+Z/nqAQFR
	/ajMtue9nmq3oagNKRVaQ1gJRhTAayYICO5tXvl39MjcUwX3EFFJ2etE7MU3EZPOusbj5TqW7gE
	mCioB85nOgdPgmxGKPpbBUujcGiVjFjZ/bv43DJeoTVM5MAsOEY=
X-Received: by 2002:a05:7300:7312:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38b278b98b8mr20132849eec.20.1798275089466;
        Sat, 26 Dec 2026 00:51:29 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm22794775eec.27.2026.12.26.00.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:51:29 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, wenqing.lz@taobao.com
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: fix use-after-free in ES shrinker info
Date: Sat, 26 Dec 2026 16:51:23 +0800
Message-ID: <20261226085123.2926933-1-yifeichu24@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The world-readable es_shrinker_info proc file walks s_es_list under
s_es_lock to find the inode with the largest extent status tree.  It saves
a pointer to that inode, drops s_es_lock, and dereferences the pointer only
after printing several other statistics.

s_es_lock protects list membership, but does not keep the inode alive once
it is dropped.  Concurrent eviction can drain the inode's extent status
tree, remove it from the list, and eventually free its ext4_inode_info
while the proc reader is formatting output.  Reading i_ino and the extent
counters through the stale pointer is a slab use-after-free and can expose
freed or reused kernel memory to an unprivileged reader.

The per-inode counters are protected by i_es_lock, which also synchronizes
with ext4_clear_inode() while it drains the extent status tree.  Snapshot
the inode number and counters under i_es_lock while s_es_lock still keeps
the list entry stable, and retain only those scalar values after unlocking.
Use read_trylock() because extent updates can hold i_es_lock while they
acquire s_es_lock; blocking here would invert that lock order.  If the
trylock fails, skip that inode for the maximum calculation.  The list count
and other statistics are still reported, and the maximum section is omitted
if no inode could be sampled.  This only makes diagnostic output
occasionally incomplete; it does not affect extent tracking or reclaim.

Fixes: eb68d0e2fc5a ("ext4: track extent status tree shrinker delay statictics")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/ext4/extents_status.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f9d4..bb5b1a5f1342 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1814,8 +1814,11 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 {
 	struct ext4_sb_info *sbi = EXT4_SB((struct super_block *) seq->private);
 	struct ext4_es_stats *es_stats = &sbi->s_es_stats;
-	struct ext4_inode_info *ei, *max = NULL;
+	struct ext4_inode_info *ei;
+	unsigned long long max_ino = 0;
 	unsigned int inode_cnt = 0;
+	unsigned int max_all_nr = 0, max_shk_nr = 0;
+	bool max_found = false;
 
 	if (v != SEQ_START_TOKEN)
 		return 0;
@@ -1824,10 +1827,15 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	spin_lock(&sbi->s_es_lock);
 	list_for_each_entry(ei, &sbi->s_es_list, i_es_list) {
 		inode_cnt++;
-		if (max && max->i_es_all_nr < ei->i_es_all_nr)
-			max = ei;
-		else if (!max)
-			max = ei;
+		if (!read_trylock(&ei->i_es_lock))
+			continue;
+		if (!max_found || max_all_nr < ei->i_es_all_nr) {
+			max_ino = ei->vfs_inode.i_ino;
+			max_all_nr = ei->i_es_all_nr;
+			max_shk_nr = ei->i_es_shk_nr;
+			max_found = true;
+		}
+		read_unlock(&ei->i_es_lock);
 	}
 	spin_unlock(&sbi->s_es_lock);
 
@@ -1843,11 +1851,11 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	seq_printf(seq, "average:\n  %llu us scan time\n",
 	    div_u64(es_stats->es_stats_scan_time, 1000));
 	seq_printf(seq, "  %lu shrunk objects\n", es_stats->es_stats_shrunk);
-	if (inode_cnt)
+	if (max_found)
 		seq_printf(seq,
 		    "maximum:\n  %llu inode (%u objects, %u reclaimable)\n"
 		    "  %llu us max scan time\n",
-		    max->vfs_inode.i_ino, max->i_es_all_nr, max->i_es_shk_nr,
+		    max_ino, max_all_nr, max_shk_nr,
 		    div_u64(es_stats->es_stats_max_scan_time, 1000));
 
 	return 0;
-- 
2.45.2
