Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361643;
	b=OXx+bJhY+qzJSLv9JSTNH70w3+OB/J4OzAHHd6kWVhQt/hxCdzJIPzvNWKQqdHtRBfGc
	 dP1tgT+E4hfw9PhJaC64ZzKiV/r+oZdKIQgz1d7ho3TgqppHOFFrCD8yQcG0qRyNcP1kY
	 RO1GcB7aQ8kLsykuNFGM55JR3aTnuvn6kN2hGlam4Fa0PSDyH3mJTx50sCstli3rYZoW+
	 YV7TxN6XiAX4HLqfT5aiCGhueq/Gf0yxJ9ZtXYJ5iKUc2jd4QRztgHKbOEdwxUu88hP/8
	 bAZtlGpi1h8c6bzPXZPsVaAFVFgdMWm7Qd2j4qcNAAvmRZ6Rf8QskhqxIGfopDbmezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361643;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GACjuvKgGGP6bs+RlqRfLorn32oJy+ZEd7jBb1cGnnE=;
	b=P0HZixhU8yOgY+SMX9hYkrryGHPUuY85nTf6ySlxeFz9WzHn/xADD2d9/2mkXZ6UM0WM
	 HxiesaqkX2iPuLPf1nrhO8T2dpfCeS68cEwSTcZ+wn0DVIlvmeej3xIwcnzQ8FxG0HTtk
	 0A6ldxKHgf7mfA+vUEeUBPwvF+BdKLkGuLSMqhGb8mbBxEok1xngAyBCmlV0KQiIEfD8G
	 zf+pS63vwE/NhN6eSMVWRapAOBjL/VCsmHdJ6jNkoKuMl7oDvoMXSU0pcG2ePwpcjVl4W
	 ibygiRn84spriZ5C9dLMHYbBXiJWr9Ydts8d4w2HTivITetd7JKzXgORktzZrFseydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C479F606A68E
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 08:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C479F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f53ed6114dso21051155ad.1
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 00:53:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361635; x=1798966435;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GACjuvKgGGP6bs+RlqRfLorn32oJy+ZEd7jBb1cGnnE=;
        b=sI7bAvfMdq4ovG/hsI7q519UFMSEIHEpH5UTbMC5RKXr4R/EfM9+2/NxZaDWtVZarU
         MR6lp2I0yyvcnww7zm6wX1v/yiK/tCaSJ4WU7isPnvqpr4M1GadDfwGsPzArgQ0fydtM
         7OFN8OI6hfviJyYYKVDNnpDuXCv9oxpnXpqVhNeOUUeUJ+zj0b0P8gedWRck+TpE6khF
         O2gtNlIHxa8yNjx0N2aifMuNCui8wtsxu9IfgXhwkbg3LuADq8bgcpYz+TnHOT7VV1qv
         4oqteElgowicLOKlzecdAFxGdgSy27nszsAEAZo7Re5lFJMw2GXnJ5fxRHmDaiV+/ZKe
         8qeA==
X-Gm-Message-State: AB4q+uGbUXiUMAJZdyJPJsrLR6bWbWMB4opc1z+t76XkxN6SNBZl90Bk
	/RWFv1QN1inYE0oNn4bKocUsXt1YpYVMkxMrQEtdzXn3A+EFaOZ7uoLe
X-Gm-Gg: AZFdTZczKrmE33Cx78N9BEaVxeJOaKMSPrJ6AxJgvT2nklnkAfPaDoXnoqdPGROl3Gp
	X08fdv6v55K8ZF03GwQUdp8qXaRZDXUzQ3HYKUtDdNEAHgayfr9hzjWGyaskLpBTewqeru+F6Im
	T/7d8Lqj8YRT2UEEDPXC50mzuiuowCJgalvwJbN1e8O+Gq/6QEGsDnF19p6LddjSQBcl4Z5NIOF
	e/jJZRI7ELO9Oan57AslUqBMx20ZVxJjoLo9p7vcLmE1uzEcZc5MsdHA74BRukYVzjVdn39i2T5
	jiqTzEhqKpF7sJw3MpUmAuHLrqaGIZoLgPYGTA+epD40pJJE/qQGvK7epDyNeNG19+iF0rqdnUb
	WEC/N7GLXYEAPEswte3KVGVKLp9NtUCdRfm9IPNB8ZCzIXkyMVeJnd1ZA9tDwcZzxW4IrjcQlpe
	dX2UTBmGZKkLUuTERDWuWm3nsGf+IKrsvmX8Pc9oQ35sVK3il6qVmdjoAWFwmV6R3H/0L4Yl9Xx
	QtRH0kalJpAtYcCD20oC4rkrgDjf/wbB2m1fnD4nwf8NVw/CW75liyaKXrZYOfMLkNb4WdAT0tH
	ENw3WV2rZAQ1g2biXFE6sLcNiZW8gbaAdUK3zuRfZaE59DgJgzg=
X-Received: by 2002:a17:903:94b:b0:2f7:6f9a:34ea with SMTP id d9443c01a7336-2f77210e8ecmr119033845ad.14.1798361634933;
        Sun, 27 Dec 2026 00:53:54 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm147203165ad.53.2026.12.27.00.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:53:54 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, djwong@kernel.org
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: respect read-only feature during recovery
Date: Sun, 27 Dec 2026 16:53:48 +0800
Message-ID: <20261227085348.3001686-1-yifeichu24@gmail.com>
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

EXT4_FEATURE_RO_COMPAT_READONLY marks an image that must not be changed.
However, ext4_feature_set_ok() currently returns success as soon as it
sees this feature, before checking unknown RO_COMPAT features and invalid
bigalloc geometry.  It also only sets SB_RDONLY; later mount-time code
can temporarily clear that flag to recover the journal or clean up
orphans.

On a writable block device, ext4 can therefore replay (including fast
commits) or wipe the journal, process orphan inodes, or persist error
information despite the read-only feature.  Recovery and orphan cleanup
override SB_RDONLY for ordinary read-only mounts, so that flag alone
cannot protect an image marked read-only.

Recognize the read-only feature while checking unknown RO_COMPAT bits,
but continue to reject any other unknown bit.  Check bigalloc geometry
before honoring the feature's forced-read-only policy.  Do not load the
journal for a read-only feature image: if recovery is required, fail the
mount unless noload was explicitly requested; otherwise leave the journal
and recovery state untouched.  Since a journal deliberately left unloaded
cannot use journal mount options, skip the no-journal option check for
this case.  Also skip orphan cleanup and prevent error paths from writing
the superblock.

These changes preserve normal read-only mounts, including clean images
with stored journal options, while preventing recovery and other writes
that would violate the on-disk read-only contract.

Fixes: 2cb5cc8b09c9 ("ext4: support read-only images")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/ext4/ext4.h       |  3 ++-
 fs/ext4/orphan.c     |  2 +-
 fs/ext4/super-test.c |  8 +++++++-
 fs/ext4/super.c      | 45 +++++++++++++++++++++++++++++----------------
 4 files changed, 39 insertions(+), 19 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..c5b8291db984 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2402,7 +2402,8 @@ EXT4_FEATURE_INCOMPAT_FUNCS(casefold,		CASEFOLD)
 					 EXT4_FEATURE_RO_COMPAT_QUOTA |\
 					 EXT4_FEATURE_RO_COMPAT_PROJECT |\
 					 EXT4_FEATURE_RO_COMPAT_VERITY |\
-					 EXT4_FEATURE_RO_COMPAT_ORPHAN_PRESENT)
+					 EXT4_FEATURE_RO_COMPAT_ORPHAN_PRESENT |\
+					 EXT4_FEATURE_RO_COMPAT_READONLY)
 
 #define EXTN_FEATURE_FUNCS(ver) \
 static inline bool ext4_has_unknown_ext##ver##_compat_features(struct super_block *sb) \

diff --git a/fs/ext4/orphan.c b/fs/ext4/orphan.c
index 847eca2d866a..d5150d332a3b 100644
--- a/fs/ext4/orphan.c
+++ b/fs/ext4/orphan.c
@@ -401,7 +401,7 @@ void ext4_orphan_cleanup(struct super_block *sb, struct ext4_super_block *es)
 		return;
 	}
 
-	if (bdev_read_only(sb->s_bdev)) {
+	if (bdev_read_only(sb->s_bdev) || ext4_has_feature_readonly(sb)) {
 		ext4_msg(sb, KERN_ERR, "write access "
 			"unavailable, skipping orphan cleanup");
 		return;

diff --git a/fs/ext4/super-test.c b/fs/ext4/super-test.c
index 606798ef0258..c20417f8a0aa 100644
--- a/fs/ext4/super-test.c
+++ b/fs/ext4/super-test.c
@@ -490,7 +490,12 @@ static void test_feature_set_and_compatibility(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ext4_feature_set_ok(sb, 0), 1);
 	KUNIT_EXPECT_TRUE(test, sb_rdonly(sb));
 	sb->s_flags &= ~SB_RDONLY;
-	es->s_feature_ro_compat = orig_ro_compat;
+	es->s_feature_ro_compat = orig_ro_compat |
+		cpu_to_le32(EXT4_FEATURE_RO_COMPAT_READONLY | 0x80000000U);
+	KUNIT_EXPECT_EQ(test, ext4_feature_set_ok(sb, 0), 0);
+	KUNIT_EXPECT_EQ(test, ext4_feature_set_ok(sb, 1), 1);
+	es->s_feature_ro_compat = orig_ro_compat |
+		cpu_to_le32(EXT4_FEATURE_RO_COMPAT_READONLY);
 
 	/* bigalloc requires extents and s_first_data_block == 0 on RW */
 	ext4_set_feature_bigalloc(sb);
@@ -506,6 +511,7 @@ static void test_feature_set_and_compatibility(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ext4_feature_set_ok(sb, 0), 1);
 	es->s_first_data_block = cpu_to_le32(SUPER_TEST_FIRST_DATA_BLK);
 	es->s_feature_ro_compat = orig_ro_compat;
+	sb->s_flags &= ~SB_RDONLY;
 	es->s_feature_incompat = orig_incompat;
 
 	/* Hurd creator OS sets HURD_COMPAT and rejects 64bit and ea_inode */

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..f2524d472c24 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -759,7 +759,8 @@ static void ext4_handle_error(struct super_block *sb, bool force_ro, int error,
 	if (!continue_fs && !ext4_emergency_ro(sb) && journal)
 		jbd2_journal_abort(journal, -error);
 
-	if (!bdev_read_only(sb->s_bdev)) {
+	if (!bdev_read_only(sb->s_bdev) &&
+	    !ext4_has_feature_readonly(sb)) {
 		save_error_info(sb, error, ino, block, func, line);
 		/*
 		 * In case the fs should keep running, we need to writeout
@@ -1131,7 +1132,8 @@ __acquires(bitlock)
 		if (test_opt(sb, WARN_ON_ERROR))
 			WARN_ON_ONCE(1);
 		EXT4_SB(sb)->s_mount_state |= EXT4_ERROR_FS;
-		if (!bdev_read_only(sb->s_bdev)) {
+		if (!bdev_read_only(sb->s_bdev) &&
+		    !ext4_has_feature_readonly(sb)) {
 			save_error_info(sb, EFSCORRUPTED, ino, block, function,
 					line);
 			schedule_work(&EXT4_SB(sb)->s_sb_upd_work);
@@ -3747,12 +3749,6 @@ int ext4_feature_set_ok(struct super_block *sb, int readonly)
 	if (readonly)
 		return 1;
 
-	if (ext4_has_feature_readonly(sb)) {
-		ext4_msg(sb, KERN_INFO, "filesystem is read-only");
-		sb->s_flags |= SB_RDONLY;
-		return 1;
-	}
-
 	/* Check that feature set is OK for a read-write mount */
 	if (ext4_has_unknown_ext4_ro_compat_features(sb)) {
 		ext4_msg(sb, KERN_ERR, "couldn't mount RDWR because of "
@@ -3774,6 +3770,11 @@ int ext4_feature_set_ok(struct super_block *sb, int readonly)
 			 "first_data_block\n");
 		return 0;
 	}
+	if (ext4_has_feature_readonly(sb)) {
+		ext4_msg(sb, KERN_INFO, "filesystem is read-only");
+		sb->s_flags |= SB_RDONLY;
+		return 1;
+	}
 
 #if !IS_ENABLED(CONFIG_QUOTA) || !IS_ENABLED(CONFIG_QFMT_V2)
 	if (!readonly && (ext4_has_feature_quota(sb) ||
@@ -5623,7 +5624,16 @@ static int __ext4_fill_super(struct fs_context *fc, struct super_block *sb)
 	 * The first inode we look at is the journal inode.  Don't try
 	 * root first: it may be modified in the journal!
 	 */
-	if (!test_opt(sb, NOLOAD) && ext4_has_feature_journal(sb)) {
+	if (ext4_has_feature_readonly(sb) &&
+	    ext4_has_feature_journal_needs_recovery(sb) &&
+	    !test_opt(sb, NOLOAD)) {
+		ext4_msg(sb, KERN_ERR,
+			 "journal recovery required on read-only filesystem");
+		err = -EROFS;
+		goto failed_mount3a;
+	}
+	if (!test_opt(sb, NOLOAD) && ext4_has_feature_journal(sb) &&
+	    !ext4_has_feature_readonly(sb)) {
 		err = ext4_load_and_init_journal(sb, es, ctx);
 		if (err)
 			goto failed_mount3a;
@@ -5637,13 +5646,16 @@ static int __ext4_fill_super(struct fs_context *fc, struct super_block *sb)
 	} else {
 		const char *journal_option;
 
-		/* Nojournal mode, all journal mount options are illegal */
-		journal_option = ext4_has_journal_option(sb);
-		if (journal_option != NULL) {
-			ext4_msg(sb, KERN_ERR,
-				 "can't mount with %s, fs mounted w/o journal",
-				 journal_option);
-			goto failed_mount3a;
+		/* Skip journal option checks if a readonly image skips the journal. */
+		if (!ext4_has_feature_readonly(sb) ||
+		    !ext4_has_feature_journal(sb)) {
+			journal_option = ext4_has_journal_option(sb);
+			if (journal_option) {
+				ext4_msg(sb, KERN_ERR,
+					 "can't mount with %s, fs mounted w/o journal",
+					 journal_option);
+				goto failed_mount3a;
+			}
 		}
 
 		sbi->s_def_mount_opt &= ~EXT4_MOUNT_JOURNAL_CHECKSUM;
-- 
2.45.2
