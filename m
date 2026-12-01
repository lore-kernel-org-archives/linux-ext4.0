Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162790;
	b=175qCpeYrMqal+RzVnawMU3yT/dvmpdlEbJO6XCJBBhk/QsOG2rSW1qu0zSSZ2Aqa1mv
	 mOilfOaBBqCTJ0hefY7T8io0BKltr4/2mqGz9ikZtN+5Ud7ztlJQoO5iObyS6X0JZtlue
	 jJ8wsiBPBclq0+WOgij565qATojFk6JsM1sl9/ycfaI5oWYAwjET24iUBno6FK+7IQhjp
	 0MkLVoD0woAXfN9+2140XYRSW4caPad3OHk95Or0SVENWgPPjmbDMX+teIKlkC4ifMmOA
	 WBSPUmCtMSIbGKGysxGywOJiMIXlSMe6FKCh6t3C2T7VinJY2aEZhIPXomm5c2K7qyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L4Aa2dYnVrcytDNX6Vmgq9HLqCrEveSYwbApzC2x56A=;
	b=sFHzc4JZeJyVQHO4zRmZObPMdGTfyp0DkAEnWRNUjRMRDHDoJby3NGMljNYlBMkr/+Yd
	 JFuRF7KoV64cgoE319F3iS24pL9cQOs7Veki/oxis79BFKXoTamghBgNF0/UmKCk2orFG
	 xFyrveOxn3J9LRu073zgLQV7fX6JAR3FfOnCDO8gdO5ImTgvJnCckBSLRiGDnukRfPCra
	 7vBYGxjpG+lK2s48f8QLHaYYqPbzdhnSgYox87vcX3hwedTOnvs1IURMztY3GLp0tyUtH
	 qKzb0Rm6rexHBobiHh+CRdDdvfjg4t0G+tJu9jHsoyHK5wgeHlkMoWDPMvJyD692sWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQa08FFE;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDE8606A333
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 22:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDE8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQa08FFE
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-703be215729so5482042eaf.1
        for <linux-ext4@vger.kernel.org>; Tue, 01 Dec 2026 14:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162789; x=1796767589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4Aa2dYnVrcytDNX6Vmgq9HLqCrEveSYwbApzC2x56A=;
        b=BQa08FFEgk4Js7dA8hPMDAeEO0LjTAZKJ9R8ui5hwPWDs7i6uOG+je6qhKzfKmVBYC
         4hi+crPvMKLeqsW5xA3NZ0ic/WHmMncVq/KNDx3XintGHYoG3D+1PkzHQvOvvT7ZmXtf
         omO+WjAOG1iRds7nvQGw3hd09xMzVp4UsFtyN4R6Yo0T+K10WHcKtxLwhdvGxX9a7G3s
         WaokaImynwDQNevgOdiz05x/ysxkaf1Q2Li3n0qdyFVFmPgSiGgUl6dPEDIFljw20Sab
         AFIMyoXpg/CB2rUvf9DeIGC7c7XbcAFwDRSak/PQrTCroD8An1SoXgtx17CIiMC5290H
         z5bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162789; x=1796767589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4Aa2dYnVrcytDNX6Vmgq9HLqCrEveSYwbApzC2x56A=;
        b=vUxEquY5BYPq1SNsq76/7Qz5re1FME8Nqr3kGJCISdY/BLUIfS2/tA8NTwQL1Sfk/k
         aIXfGt5aR/XGliBJAB/qVs4+8DnadA6QKGdvQeumYYj49CdUfmdJws0P8oDY8Zc208TZ
         osxq9VVZesr6GBneF159qCca8pcrK/8maxzMyI2jDglzCLDblv8+HKR3kpDtgQVHxtBY
         pwTym+sDNdnyTcJs9QZvnWThNsH6XYU2U5TLeTqY+pi3VRPvy4oNuxoFlOjM1qmNetQP
         K9PFJDAcjBw9PEqGRLegeEvSheiWIAXcm4cEs27jFR5Sj9Cxtj9w8mF2V1l3caxXAxwV
         C2Mw==
X-Forwarded-Encrypted: i=1; AL+hErG9zbx6XPdkCO1YU+hpK0+KgL3hcs51jhMVPnLuCwwpnxz+upZDuUcVegptx5PZulY6Ow2DVZtyBXQN@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hxn96aFJOUFdh8mc1K5ARoQwYEXzW50MPQ2Zogv4wB6JFzyQ0
	UKEouWPlBFrm4QG0/2Ba3BydhOWXxfx/W7yKKbUOLlaS+kB68hVG9YbE
X-Gm-Gg: AZFdTZdNpWDU6JXk/JjW7mZ6oZ69wGO3wPd+vHIEbjG7lBNXLRk/ECjkgmU3NPwzcB3
	1IFWa5ZvlZYetJs82C1pMqQVXEj2ebbCCvTI3W4J/rYk6TkgrgKFV6ech0SmmjBtF+ThJ1Weq3H
	L17VkQ8Ft3cUdg9e6zLM7PjkYKbCTz4sOZs0MPqCTgQAqfDzbVAhWT/clyTBr+mC+WHAzTHCiNW
	HOFlsiXJZtOWX47U8lnXZkzUqhA9Q5tOTw62m1GKgn5VmGR9Rig8WAlVhNcCRgAA1+B5eXeOmS6
	PpijFBB8ENK2B2CorJ6K8JNWfgTYMrKNLvfDUHXh8jQwKceHo9PBPglNTiRvc8H0FmaGe+JDyLz
	+0SvaFVrj0qtgifqIFvk9iXRh/6HtRYjS5QFLN3Y7QDbsVYJ+BuViKrxDcMcWLNM9uQaanUKSoi
	E/O1Yccc/UMzI0PSi9bgrFFzK+lOehX+O7InDmM5lcO9nMe5N5q0/hQr5GqstHVZfAZHL9QmYm8
	7lrIFzfv83ptl1koHMRY+sGNgQU5xv1pVWNXugCLb9gdzK8Q4Z9LvBK6elWaY0DulUI1j384gyB
	RdkmW39NB5VwPeq1+H6AaS+TSQOFJwf5YQmoSefwLqRIA3SIYDrl5PjrVoMG2naLnOzLLEHcfxP
	bep7OIUbZ7XJTnV3Ei6ROxRv9v785Y/tiK43P11Q/66VleOg=
X-Received: by 2002:a05:6820:f026:b0:71a:ecfc:4438 with SMTP id 006d021491bc7-71b39438e27mr29191137eaf.24.1796162789079;
        Tue, 01 Dec 2026 14:06:29 -0800 (PST)
Received: from Wes-PC.localdomain (108-212-132-20.lightspeed.irvnca.sbcglobal.net. [108.212.132.20])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bbfc14667sm4560280eaf.5.2026.12.01.14.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:06:28 -0800 (PST)
From: Wesley Atwell <atwellwea@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Wesley Atwell <atwellwea@gmail.com>
Subject: [PATCH] ext4: keep internal quota inode growth out of fast commits
Date: Tue,  1 Dec 2026 15:06:23 -0700
Message-ID: <20261201.da276679711b4a31aaa4af05bfcbc1be@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Fast-commit replay loads INODE records as ordinary inodes and rejects
internal quota inode 3. On the unmodified ext4 dev tree, growing that
inode's quota file followed by a crash made recovery fail to mount.

Mark internal quota-inode mapping and logical-size growth ineligible
before mutation, including growth within an already mapped block.
Recheck ineligibility after active journal handles drain. If another
commit was ongoing, complete the ineligible transaction through JBD2
instead of treating that commit as proof of durability.

In QEMU, quota-inode mapping and logical-size growth recovered after
the full-commit fallback. Ordinary updates to existing quota records
remained fast-commit eligible.

This does not fix lost quota charges. Xing Ma's separate series addresses
the remaining generic fast-commit tracking and waiter races.

This contribution was developed with AI assistance.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Link: https://lore.kernel.org/all/20261201013742.1562967-1-maxing.lan@bytedance.com/
Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
---
 fs/ext4/fast_commit.c       | 17 ++++++++++++++++-
 fs/ext4/fast_commit.h       |  1 +
 fs/ext4/inode.c             |  5 +++++
 fs/ext4/super.c             |  4 ++++
 include/trace/events/ext4.h |  4 +++-
 5 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f8..0c072cf800a4e 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1414,13 +1414,20 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
 	 * doing logical-to-physical mapping.
 	 */
 	alloc_ctx = ext4_fc_lock(sb);
+	/* A drained handle may have made this transaction ineligible. */
+	if (ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE)) {
+		ret = -EAGAIN;
+		goto out_unlock_fc;
+	}
 	list_for_each_entry(iter, &sbi->s_fc_q[FC_Q_MAIN], i_fc_list) {
 		ext4_set_inode_state(&iter->vfs_inode,
 				     EXT4_STATE_FC_COMMITTING);
 	}
+out_unlock_fc:
 	ext4_fc_unlock(sb, alloc_ctx);
 
-	ret = ext4_fc_snapshot_inodes(journal, inodes, inodes_size,
+	if (!ret)
+		ret = ext4_fc_snapshot_inodes(journal, inodes, inodes_size,
 				      &snap_inodes, &snap_ranges, &snap_err);
 	jbd2_journal_unlock_updates(journal);
 	locked_ns = ktime_to_ns(ktime_sub(ktime_get(), lock_start));
@@ -1604,6 +1611,13 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 restart_fc:
 	ret = jbd2_fc_begin_commit(journal, commit_tid);
 	if (ret == -EALREADY) {
+		/* An ongoing commit may not cover this ineligible transaction. */
+		if (ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE) &&
+		    !jbd2_transaction_committed(journal, commit_tid)) {
+			ext4_fc_update_stats(sb, EXT4_FC_STATUS_INELIGIBLE, 0, 0,
+					commit_tid);
+			return jbd2_complete_transaction(journal, commit_tid);
+		}
 		/* There was an ongoing commit, check if we need to restart */
 		if (atomic_read(&sbi->s_fc_subtid) <= subtid &&
 		    tid_gt(commit_tid, journal->j_commit_sequence))
@@ -2726,6 +2740,7 @@ static const char * const fc_ineligible_reasons[] = {
 	[EXT4_FC_REASON_MIGRATE] = "Inode format migration",
 	[EXT4_FC_REASON_VERITY] = "fs-verity enable",
 	[EXT4_FC_REASON_MOVE_EXT] = "Move extents",
+	[EXT4_FC_REASON_QUOTA_INODE] = "Quota inode changed",
 };
 
 int ext4_fc_info_show(struct seq_file *seq, void *v)
diff --git a/fs/ext4/fast_commit.h b/fs/ext4/fast_commit.h
index 2f77a37fb1018..6889161dbe0b6 100644
--- a/fs/ext4/fast_commit.h
+++ b/fs/ext4/fast_commit.h
@@ -100,6 +100,7 @@ enum {
 	EXT4_FC_REASON_MIGRATE,
 	EXT4_FC_REASON_VERITY,
 	EXT4_FC_REASON_MOVE_EXT,
+	EXT4_FC_REASON_QUOTA_INODE,
 	EXT4_FC_REASON_MAX
 };
 
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d31..eec8cf33a4e73 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -929,6 +929,11 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 		internal_handle = true;
 	}
 
+	/* Internal quota inode mappings cannot be replayed by fast commit. */
+	if (ext4_is_quota_file(inode) &&
+	    is_special_ino(inode->i_sb, inode->i_ino))
+		ext4_fc_mark_ineligible(inode->i_sb,
+					EXT4_FC_REASON_QUOTA_INODE, handle);
 	ext4_fc_track_inode(handle, inode);
 	/*
 	 * New blocks allocate and/or writing to unwritten extent
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04b..76d617e023d2c 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -7539,6 +7539,10 @@ static ssize_t ext4_quota_write(struct super_block *sb, int type,
 			(unsigned long long)off, (unsigned long long)len);
 		return -EIO;
 	}
+	/* Size can grow even when the quota inode's last block is mapped. */
+	if (inode->i_size < off + len && ext4_is_quota_file(inode) &&
+	    is_special_ino(sb, inode->i_ino))
+		ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_QUOTA_INODE, handle);
 
 	do {
 		bh = ext4_bread(handle, inode, blk,
diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
index 92048da9dae43..f73288d0d6ffe 100644
--- a/include/trace/events/ext4.h
+++ b/include/trace/events/ext4.h
@@ -105,6 +105,7 @@ TRACE_DEFINE_ENUM(EXT4_FC_REASON_ENCRYPTED_FILENAME);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_MIGRATE);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_VERITY);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_MOVE_EXT);
+TRACE_DEFINE_ENUM(EXT4_FC_REASON_QUOTA_INODE);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_MAX);
 
 #undef EM
@@ -141,7 +142,8 @@ TRACE_SNAP_ERR
 		{ EXT4_FC_REASON_ENCRYPTED_FILENAME,	"ENCRYPTED_FILENAME"}, \
 		{ EXT4_FC_REASON_MIGRATE,		"MIGRATE"},	\
 		{ EXT4_FC_REASON_VERITY,		"VERITY"},	\
-		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"})
+		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"},	\
+		{ EXT4_FC_REASON_QUOTA_INODE, "QUOTA_INODE"})
 
 TRACE_DEFINE_ENUM(CR_POWER2_ALIGNED);
 TRACE_DEFINE_ENUM(CR_GOAL_LEN_FAST);

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
