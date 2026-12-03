Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266503;
	b=oserWrCacKA/bcWAWejeMiVBAuq1qxQ+xsK/K9IIM/xrJ248DdecoIu2p+Ytaxku+RrX
	 rkrX1ZxB56n2qEBZoayyJu2wxJEDtndPkj2PHcmxMziiE3flBSW97WkXOrS4ikKLVW0C9
	 AMWs4Ny12IJvKPofZ49D5vqNzCTd9MYjWyYovHEc6J8ChZam6l7UjgvOoCp4IeO9DmHvq
	 tY7zeZsPvPpVSxt+H5a+WclrOhnVLb4+3alnMdib/DquJJEv1OV87ncVKld9XB6WnNWLj
	 xeEYY7QYGJq+YidoyIl+dhtdgBWQzXH5FuQZXDGoxXqcOFTeEwZSBVQJ6T8z/2UpcCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YXDZMxtHsn57RQovwNWvqOEDvhj/FAcWpXmzh8EQFoE=;
	b=jcJXinp6YTWzvvBe6R+fe3UDgq+v+6CnMd0efYEhNxGh+obnzDOqQHMkzEt5YIHHLFZS
	 0BHWVEK5icaRBnZQhrA6dK/nryiS95P/WngCCxl/YrlCsZLXoZvmr0S6dtkjHlbkiwXBI
	 K4OTbQGfLf/LNzJW+RIxVCtyABU+BP45Pkz4vG57oklVpE20gUmbXoaUq+48BxPhAo15n
	 W3phhI3uXFZvdoOqs+IOjFtoFec0hncZjVNu1xL5xVmmEmviV/hFPRa6MKTitM+8jklrB
	 m4Gc+dBgGQB0o9t4f8frBE1bNwcmLDQ+L38Cd0K2UfDK4pNGQI4tfYt4dpY4vneahFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AP3USAE;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC5B606A322
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 02:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AP3USAE
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-717080a2d50so12512739eaf.0
        for <linux-ext4@vger.kernel.org>; Wed, 02 Dec 2026 18:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796266502; x=1796871302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YXDZMxtHsn57RQovwNWvqOEDvhj/FAcWpXmzh8EQFoE=;
        b=0AP3USAEubrEwXXE07Wqp+lQkSFAxIS8FBCeEK1QTHtxkAl3bQsdumcvW9VOzeYrCL
         ltfG1ZtuGDE58FUpLBBAsUtEOSQrIsQq5HJw6FaJPs8gtgO9AhdWKWhDNOUUzV7yuQTf
         lwV7DGHndXtmsDmdMI7jyZQJIHvOatZhmEzeeYe0juJqU15rOtCF1ye5J7onDIIwxo+6
         D8NITxVa/Dx/BeyxzwmHkzgCWmtcjPX1Za8d48wSKTo19LK6OXidhqtPI3Q8noWX92Qz
         vhjNMvTimPFEOFPe+xqMGbFrNfB68ofLteAmPbr6D4/i7N8VHkkG0fTGONauZjUdJ9MP
         NMIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266502; x=1796871302;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YXDZMxtHsn57RQovwNWvqOEDvhj/FAcWpXmzh8EQFoE=;
        b=KxrACIf1wOYxp2eYwR85y0WXWa+iknST/R4skPQYGARqROHwe4s5E5AUpVc1Q/6XIJ
         Z4uQMzgEIL3nx35dKiLGZB6tkDGhGlZI6eVhrIbLTfH+wONMqtcSxw74M7RkBTtikaNq
         nmwWF0q4nVo9nkoz4TbvpqWyfgZVFUdM8pvbYO051yXwm8s1fVTuOVerG84qcO1IC6W2
         6jP9HCT17XwQNotyEjtQPMNsU/UESfFiLab7MXNQbu25y4l2NdMP41GhOGgkXI5xrlDs
         +5Oc0zwk7TJI4GZBkkAWlxsGlz4Qr1flKEf+IPWbBs/uh+nLekp2pTBSXtmcRlhFYHMh
         dCWQ==
X-Forwarded-Encrypted: i=1; AL+hErErJ46FWjfT2082lrE1Dz1o/md7ihn1SGej8cTShrqUIit9LUNEv1cqswE5BhPzqcPgACf2SUwJ14fm@vger.kernel.org
X-Gm-Message-State: APuU4Z/eClWNOwsUzA+aE+hcqMglxHV0mUsrdJRYPuYkp5AHCxOwAWvL
	72Y42cAPiXZ8cF+tRzWnrzz8DujCLIlH0DPJccrdz8wB+ie0gmR2wyg7
X-Gm-Gg: AZFdTZfB3kMj+FLR8Ol1lR7oBDaWm1v7UrQq51ZsSym9AuZbYi+Be60YAsef0bXNwhw
	vVrAZJDVvLqNECVyYxbCjYXqlUYkPmvEPi/DTR0jrMEgltxw9fkoKULFfom+Pehn0xYbAOpSvbQ
	zIruyrz0r6O2odNEEN7wHq+UAw6J88ofnpnL5GMe9hfbmpdnY9NzmMP+VgCbkH4QrrXrntLaPH6
	9db/hZFGW+xRGjdFH6ZXbsgL0lU7Ah3Sfi61XB1Z5OEFexf0proeav1XcHG4CZxdN00wH2Xq11/
	rm4hUyLsSxR7LrXTvdANpy+kgyUDl5aVYDct4Q2fE5kflXnozRsoIXh34R+4eIyRy9beiAsuQpt
	lOLwx1ejosIWY6siho+z8zoPE9h4U6sMkYZNnJyIpNdPsJYbhgFUo1fRY5EG5t6MaHxPqZL4tZV
	Z4kEJiY5Vxs5xeRh5hp5owz8YiU7VQr5iH43c5qBbVT0aNxM4fDQEqgaq3YuoLR2X0UaFn/FLoZ
	XjmgbzyrfABSybT7zY8JR24KC9wj4gdrqRDkOyfrprUoqiD1ydo5GBRpio2Q3zxAhQLnFZwr7PX
	p2NwXMwEDFs17P67p/IM0tPHO2eT83V1DY3JnAp1OtNeLnNLfojsFINHWKMKR3RJoY/aV9myjnZ
	LrMP+Qbzi+Q7z/Lro/3JiJ/lHvOcggcCaOW7u4Yd3aEkjf/xNwb/rzqvMgcHp857rdNO1
X-Received: by 2002:a05:6820:221c:b0:71b:b200:252e with SMTP id 006d021491bc7-71bb20026c3mr12833349eaf.39.1796266502243;
        Wed, 02 Dec 2026 18:55:02 -0800 (PST)
Received: from Wes-PC.localdomain (108-212-132-20.lightspeed.irvnca.sbcglobal.net. [108.212.132.20])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b3806fc45sm29187615eaf.8.2026.12.02.18.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:55:01 -0800 (PST)
From: Wesley Atwell <atwellwea@gmail.com>
To: tytso@mit.edu,
	jack@suse.cz
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	atwellwea@gmail.com
Subject: [PATCH v2] ext4: require a quota check after unclean fast-commit mounts
Date: Wed,  2 Dec 2026 19:54:45 -0700
Message-ID: <kernel-ext4-fc-quota-recovery-v2-d1a77368f2d9e49c0f709e35e6b6637186fa2908@gmail.com>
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

Fast-commit replay can restore an fsynced file's extents without replaying
the matching internal quota-file updates. The file then survives a crash
with too little quota charged, allowing its owner to exceed a hard limit.

For filesystems with the quota and fast-commit features, keep the
superblock marked unclean during a writable mount. Refuse recovery on a
writable mount until e2fsck replays the journal and reconciles quota
usage. A read-only mount may replay when the repair marker is already
durable; it leaves that marker set until e2fsck completes. Restore the
clean state only after a successful journal shutdown. Ordinary
quota-accounted writes can continue to use fast commits; the full-check
cost moves to recovery of unclean mounts.

Writable mounts using an alternate superblock are refused because the
repair marker must be recorded on the primary superblock. Read-only
alternate-superblock mounts remain available. The barrier requirement
applies only when fast commits are enabled at runtime.

Write the marker with its checksum under the superblock buffer lock,
including when a clean filesystem is mounted writable, so a concurrent
MMP error writer cannot submit a mismatched checksum. Journal replay can
restore an older superblock image with the clean bit set. Reassert the
marker after replay, before read-only recovery clears the journal's
recovery flag.

Existing quota and fast-commit filesystems need one forced e2fsck check
before their first writable mount with this change. The marker cannot
detect an undercharge left on a clean-looking image by older recovery.

On the ext4 dev kernel, a QEMU guest fsynced an 8 MiB file and lost power.
Direct kernel recovery kept the file but charged only its previous 4 MiB
and allowed a further 10 MiB write under a 16 MiB hard limit. With this
change, direct recovery was refused, stock e2fsck -p restored the
8,392,704-byte charge, and the follow-up write stopped at the limit.
Read-only recovery of an old crash image with a clean superblock logged
in the journal kept the repair marker set. The next writable mount still
required e2fsck, which restored the quota charge and hard-limit check.

This contribution was developed with AI assistance.

Fixes: aa75f4d3daaeb ("ext4: main fast-commit commit path")
Link: https://lore.kernel.org/linux-ext4/kernel-7f509bcdfe16388c-v1.atwellwea@gmail.com/
Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
---
Changes since v1:
- Keep routine quota writes eligible for fast commits and require a full
  quota check only after an unclean shutdown.
- Preserve the repair marker through read-only replay, including older logs.

 fs/ext4/super.c | 134 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 122 insertions(+), 12 deletions(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04b..00d4150ba9ad1 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -71,6 +71,7 @@ static int ext4_load_journal(struct super_block *, struct ext4_super_block *,
 static int ext4_show_options(struct seq_file *seq, struct dentry *root);
 static void ext4_update_super(struct super_block *sb);
 static int ext4_commit_super(struct super_block *sb);
+static int ext4_commit_super_invalid(struct super_block *sb);
 static int ext4_mark_recovery_complete(struct super_block *sb,
 					struct ext4_super_block *es);
 static int ext4_clear_journal_err(struct super_block *sb,
@@ -3207,6 +3208,29 @@ int ext4_seq_options_show(struct seq_file *seq, void *offset)
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_seq_options_show);
 
+static bool ext4_fc_quota_guard(struct super_block *sb)
+{
+	return ext4_has_feature_quota(sb) &&
+		ext4_has_feature_fast_commit(sb);
+}
+
+static int ext4_fc_quota_mark_repair_needed(struct super_block *sb)
+{
+	struct ext4_sb_info *sbi = EXT4_SB(sb);
+	struct ext4_super_block *es = sbi->s_es;
+	int err;
+
+	if (!(le16_to_cpu(es->s_state) & EXT4_VALID_FS) ||
+	    sbi->s_sb_block != 1 || bdev_read_only(sb->s_bdev))
+		return 0;
+
+	/* Keep the fsck requirement through journal-only recovery. */
+	err = ext4_commit_super_invalid(sb);
+	if (err || test_opt(sb, BARRIER))
+		return err;
+	return blkdev_issue_flush(sb->s_bdev);
+}
+
 static int ext4_setup_super(struct super_block *sb, struct ext4_super_block *es,
 			    int read_only)
 {
@@ -3240,6 +3264,11 @@ static int ext4_setup_super(struct super_block *sb, struct ext4_super_block *es,
 		ext4_msg(sb, KERN_WARNING,
 			 "warning: checktime reached, "
 			 "running e2fsck is recommended");
+	if (ext4_fc_quota_guard(sb)) {
+		err = ext4_fc_quota_mark_repair_needed(sb);
+		if (err)
+			goto done;
+	}
 	if (!sbi->s_journal)
 		es->s_state &= cpu_to_le16(~EXT4_VALID_FS);
 	if (!(__s16) le16_to_cpu(es->s_max_mnt_count))
@@ -5618,6 +5647,37 @@ static int __ext4_fill_super(struct fs_context *fc, struct super_block *sb)
 			goto failed_mount3a;
 	}
 
+	if (ext4_fc_quota_guard(sb)) {
+		if (sbi->s_sb_block != 1 && !sb_rdonly(sb)) {
+			ext4_msg(sb, KERN_ERR,
+				 "quota fast commit requires primary superblock");
+			err = -EOPNOTSUPP;
+			goto failed_mount3a;
+		}
+		/* RO replay is safe when the repair marker is already durable. */
+		if ((needs_recovery || !(sbi->s_mount_state & EXT4_VALID_FS)) &&
+		    (!sb_rdonly(sb) ||
+		     (!test_opt(sb, NOLOAD) &&
+		      (sbi->s_mount_state & EXT4_VALID_FS)))) {
+			if (needs_recovery && !sb_rdonly(sb)) {
+				err = ext4_fc_quota_mark_repair_needed(sb);
+				if (err)
+					goto failed_mount3a;
+			}
+			ext4_msg(sb, KERN_ERR,
+				 "run e2fsck before quota fast-commit recovery");
+			err = -EUCLEAN;
+			goto failed_mount3a;
+		}
+		if (!sb_rdonly(sb) && !test_opt(sb, BARRIER) &&
+		    test_opt2(sb, JOURNAL_FAST_COMMIT)) {
+			ext4_msg(sb, KERN_ERR,
+				 "quota fast commit requires barriers");
+			err = -EINVAL;
+			goto failed_mount3a;
+		}
+	}
+
 	err = -EINVAL;
 	/*
 	 * The first inode we look at is the journal inode.  Don't try
@@ -6314,6 +6374,13 @@ static int ext4_load_journal(struct super_block *sb,
 		err = jbd2_journal_load(journal);
 		if (enable_write)
 			sb->s_flags |= SB_RDONLY;
+		/* Replay can restore an older, clean superblock image. */
+		if (ext4_fc_quota_guard(sb) &&
+		    !(EXT4_SB(sb)->s_mount_state & EXT4_VALID_FS)) {
+			int err2 = ext4_fc_quota_mark_repair_needed(sb);
+
+			err = err ? : err2;
+		}
 		if (save && memcmp(((char *) es) + EXT4_S_ERR_START,
 				   save, EXT4_S_ERR_LEN)) {
 			memcpy(((char *) es) + EXT4_S_ERR_START,
@@ -6440,16 +6507,23 @@ static void ext4_update_super(struct super_block *sb)
 	unlock_buffer(sbh);
 }
 
-static int ext4_commit_super(struct super_block *sb)
+static int ext4_write_super(struct super_block *sb, bool invalidate)
 {
 	struct buffer_head *sbh = EXT4_SB(sb)->s_sbh;
 
 	if (!sbh)
 		return -EINVAL;
 
-	ext4_update_super(sb);
+	if (!invalidate)
+		ext4_update_super(sb);
 
 	lock_buffer(sbh);
+	if (invalidate) {
+		/* Submit the repair marker with its matching checksum. */
+		EXT4_SB(sb)->s_es->s_state &= cpu_to_le16(~EXT4_VALID_FS);
+		ext4_superblock_csum_set(sb);
+	}
+
 	/* Buffer got discarded which means block device got invalidated */
 	if (!buffer_mapped(sbh)) {
 		unlock_buffer(sbh);
@@ -6485,6 +6559,16 @@ static int ext4_commit_super(struct super_block *sb)
 	return 0;
 }
 
+static int ext4_commit_super(struct super_block *sb)
+{
+	return ext4_write_super(sb, false);
+}
+
+static int ext4_commit_super_invalid(struct super_block *sb)
+{
+	return ext4_write_super(sb, true);
+}
+
 /*
  * Have we just finished recovery?  If so, and if we are mounting (or
  * remounting) the filesystem readonly, then we will end up with a
@@ -6711,6 +6795,7 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
 	ext4_group_t g;
 	int err = 0;
 	int alloc_ctx;
+	bool finish_fc_quota_ro = false;
 #ifdef CONFIG_QUOTA
 	int enable_quota = 0;
 	int i, j;
@@ -6811,6 +6896,15 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
 
 	es = sbi->s_es;
 
+	if (ext4_fc_quota_guard(sb) && !test_opt(sb, BARRIER) &&
+	    test_opt2(sb, JOURNAL_FAST_COMMIT) &&
+	    (!sb_rdonly(sb) || !(fc->sb_flags & SB_RDONLY))) {
+		ext4_msg(sb, KERN_ERR,
+			 "quota fast commit requires barriers");
+		err = -EINVAL;
+		goto restore_opts;
+	}
+
 	if (sbi->s_journal) {
 		ext4_init_journal_params(sb, sbi->s_journal);
 		set_task_ioprio(sbi->s_journal->j_task, ctx->journal_ioprio);
@@ -6844,18 +6938,27 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
 			 * readonly, and if so set the rdonly flag and then
 			 * mark the partition as valid again.
 			 */
-			if (!(es->s_state & cpu_to_le16(EXT4_VALID_FS)) &&
-			    (sbi->s_mount_state & EXT4_VALID_FS))
-				es->s_state = cpu_to_le16(sbi->s_mount_state);
-
-			if (sbi->s_journal) {
-				/*
-				 * We let remount-ro finish even if marking fs
-				 * as clean failed...
-				 */
-				ext4_mark_recovery_complete(sb, es);
+			if (ext4_fc_quota_guard(sb) && sbi->s_journal) {
+				finish_fc_quota_ro = true;
+			} else {
+				if (!(es->s_state & cpu_to_le16(EXT4_VALID_FS)) &&
+				    (sbi->s_mount_state & EXT4_VALID_FS))
+					es->s_state = cpu_to_le16(sbi->s_mount_state);
+				if (sbi->s_journal)
+					ext4_mark_recovery_complete(sb, es);
 			}
 		} else {
+			if (ext4_fc_quota_guard(sb) &&
+			    (sbi->s_sb_block != 1 ||
+			     !(le16_to_cpu(es->s_state) & EXT4_VALID_FS) ||
+			     es->s_last_orphan ||
+			     ext4_has_feature_orphan_present(sb) ||
+			     ext4_has_feature_journal_needs_recovery(sb))) {
+				ext4_msg(sb, KERN_ERR,
+					 "run e2fsck before writable quota fast-commit remount");
+				err = -EUCLEAN;
+				goto restore_opts;
+			}
 			/* Make sure we can mount this feature set readwrite */
 			if (ext4_has_feature_readonly(sb) ||
 			    !ext4_feature_set_ok(sb, 0)) {
@@ -6981,6 +7084,13 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
 	 */
 	if (test_opt2(sb, ABORT))
 		ext4_abort(sb, ESHUTDOWN, "Abort forced by user");
+	if (finish_fc_quota_ro && !ext4_emergency_state(sb) &&
+	    !ext4_mark_recovery_complete(sb, es) &&
+	    !(es->s_state & cpu_to_le16(EXT4_VALID_FS)) &&
+	    (sbi->s_mount_state & EXT4_VALID_FS)) {
+		es->s_state = cpu_to_le16(sbi->s_mount_state);
+		ext4_commit_super(sb);
+	}
 
 	return 0;
 

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
