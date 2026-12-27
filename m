Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365951;
	b=vjo9Is8J9r64C2jnLY04E95GEpaxPQCtxdPJ4cZ0KKe5JZmHpeHYZ28wqjq9DD5TCafR
	 VDhYjkbh+V9qXSP45kasMp8uuz2vDmiVcCJpa/DkWCBLQaeiFx1NFGR9dlpWwdUah5Dl5
	 DpjcbyxWqrGZbEpJMsN/uGzNc/ff87IXuTuXR28j7cTRKb/zY929T2V8SFZurgeHbxMSw
	 i848TyFd8u00nyNnf+Ms8HdjYPbtVyYVoEPtn5kTMQsDY//hWtW9jgXTX1RgMLYwAs/ga
	 0oDlvEtc6OUycdWn9QF9BWJTFD1WaZUEZePstwSUa0VZAstsCp4KNXuXi4ORLwIYjOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uKAW8hPUfGxAT5QKvYTF2NkWg/icKOylHJtNI+uGNZE=;
	b=CP7emD+I7hp6/jXZiL3Ta+dyOLON8fb2CLMY9/D8fmYDCwMaymN7Z4U+0v9XuWsQuBkM
	 6ST9whFVvf75XaRX6euGvkWlIXtNMdpyh8JtdGUZO5/shgGyd3KYL77+WFpcdP4TBJp4r
	 Xwdl1C70qM9a8jlEUPSuPHXH1zdLYzfPO9h+mYbAfXyIsBxf4lPxZiKtwjas/tDVMKaQP
	 tt6RxfSAP39WzCcpFEEe7KsVbxEkLG6XLNkzjx3UtiUpIagQbNDdjAsMA6y7fbu5Gdrxu
	 cCxXPM0CQ8xxvJVaZQaR5m//xWaZUEoVxXSvRJ46TMIILhKnBFw2hvV8Bc72rtIek+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Puw3XoHX;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EE4606A326
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EE4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Puw3XoHX
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-89d6bd67045so2319731b3a.0
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365951; x=1798970751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uKAW8hPUfGxAT5QKvYTF2NkWg/icKOylHJtNI+uGNZE=;
        b=Puw3XoHXU2PPdvc0JtJ/DX9JN22Ank6rkkiSd9Kbmbb7YHYXy+S2nURmPm4G4Jasz8
         uti55E3U/wS2jzSVMRcVNn/RCxQHKTJSaYNmiJC/9JNlSsJoBPw+FWoPF/s4x5wLoflg
         oYvVCLY51sWWN5ZraX3CB2cS8qKdbWylsJie+G2cAyZsfxvhZKaImVlyCdZZ9AQkor0q
         ARAjNUzq5knTwhyY1mHmKB7/JQNw8L8KviFZkBdcG2VDibBA27gLmLffqweU3vuUmWnn
         Ly6pS8ekNraqzLleQy9C1/kIo1gfmhW2yUek+uT8Lbo33gaEaVKaW7BkY+OEV/T8z/yX
         TTxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365951; x=1798970751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKAW8hPUfGxAT5QKvYTF2NkWg/icKOylHJtNI+uGNZE=;
        b=ZyMjvPNsQ1C8pmDTLpLFI8GudgAWMWCKs3FGDFmey2FmpuD8xxN+ePq0vZm+uk72Dv
         YbgKhc8g9vcSlphHPXXNHBDjIvSFQwRhcwlymSPcpEQRJyaujAJjaLvDVZUvfGkOhja5
         0niv+iirl4fnc7q9JQqJJ2lPBlyxaHAlybUId8d+IT4t0ZgjTLL6D6f3Qdoq/eITTtcZ
         OcptiWQxx+1fc0OE6HirNAQVj47tOgu1xesAGoX6iKkHKGAT91yaUBRevABYHu3X/eIy
         YnIyTNJnRSxnhdEKyUGhpjMSyNgSgCgaJ5MMFu9Wz399T6PoR0Vb/2DZJLH8WuKpmomt
         Hweg==
X-Gm-Message-State: AB4q+uGdi0QS+fjza8zeYu1h+HSGv5EzPraI+PdVDd5TuYOQZ9ftDUvh
	sAYgB1v9C+dT1+lUfr2VUpmcXLgO5nUTG0YE70U3mOlhcrWg3A0yJx+RbFhCjFi0AZ8DXmlDabj
	xUOHh+eY=
X-Gm-Gg: AZFdTZd+VMzPgq3QJqNUilOWeoR0J+m53e7LTb0HSMNAIQQ8lgTVs2I2F1e5BYfMCPr
	U4iq0pKdK6WIkVrHfLCIaHx2mOzHkpvprX9kRjCxJ+E7JOTuzEJgBC0bL0SSSmeS5CaIpMAxQcv
	A3jrv1IhWE0NkY5l1QPgwW1SeiW9Upt2+Wgk/wozIQjiyeVXrO54ZjHyajH4ys7zzFClqEdWOdW
	m39rntVl/KbKmnDSmCBMw//eFjnz3cSRJ/AmFgrcMoaf7gI9DK+E2QO4pOaOfaYDa15KVI6N6ER
	aswqVsisETkw9RmPT/kHi3FayT0vbdVCEOb6u3yTWuBPsoUsPW+SJCukvaN+mfAGMtNYiQnjTCb
	FvJ1kYnuRlEabif2156wTIDYFcCGtCPLOEHaHqcfIV79QovwSI9a3gfwqnBfkcrw3ZbyYhF9VhF
	6wDE4h3+c5d8Pf0+2G1vDe2fhY6PQvPyI65ro0dZrcahK3k3lKqTwHoaOlH1fq7nJTDfJYo8dXQ
	66P1206hgMPV1/o0hqj7mYbjhHmRLdigngweYtuoLpTLE5/kRp5JwkWf5nL603ZAaHIEvJUQq2d
	/3V1OcbP6N3eFKp2ktOxp8o9+1iCDAljwzwyfGckKVCIJUyJo2XPVi0d5GbmKqeDyN1ew1c0DIn
	dQCUU7thGBDiA3gc=
X-Received: by 2002:a05:6a00:e0e:b0:88d:4241:9fa4 with SMTP id d2e1a72fcca58-8f274dc1b5cmr9769062b3a.11.1798365950808;
        Sun, 27 Dec 2026 02:05:50 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:50 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 06/12] ext4: declare the credits of truncate and the final iput
Date: Sun, 27 Dec 2026 03:03:16 -0700
Message-ID: <20261227100543.692846-7-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100543.692846-1-adilger@dilger.ca>
References: <20261227100543.692846-1-adilger@dilger.ca>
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

Add ext4_tcred_orphan(), which declares adding an inode to the
orphan list or removing it: the inode and the orphan file block, or
the previous inode on the list, once per object.

Start the first handle of truncate and hole punch, and the handle of
the final iput of an unlinked inode, with declared credits.  The
final iput reserved EXT4_MAXQUOTAS_DEL_BLOCKS() for releasing quota
entries, which is done later in another handle; it now declares the
orphan record, the inode freed with its bitmap and descriptor, the
xattr block, and the usage rewrite of the owner's quota entries.
It declares a truncate only for an inode that has blocks.

The credits that truncate and extent removal ask for when they
extend or restart a handle per step keep their fixed estimates.

Credits requested and blocks dirtied, measured as for chown:

  handle                     before   after   dirtied
  ------                     ------   -----   -------
  final iput, no blocks          60      12         5
  final iput, 1MiB file          98      47         6
  final iput, empty dir          60      24         6
  hole punch                     45      41         5
  truncate                       45      42         5

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4_jbd2.h       |  3 ++
 fs/ext4/ext4_tcred-test.c | 21 ++++++++++
 fs/ext4/ext4_tcred.c      | 31 +++++++++++++++
 fs/ext4/inode.c           | 80 ++++++++++++++++++++++++++-------------
 4 files changed, 109 insertions(+), 26 deletions(-)

diff --git a/fs/ext4/ext4_jbd2.h b/fs/ext4/ext4_jbd2.h
index d924f4ce86..7e3fa7b4fb 100644
--- a/fs/ext4/ext4_jbd2.h
+++ b/fs/ext4/ext4_jbd2.h
@@ -510,6 +510,7 @@ struct ext4_tcred_obj {
 };
 
 #define EXT4_TCO_INODE		0x01	/* inode table block counted */
+#define EXT4_TCO_ORPHAN		0x04	/* orphan list update counted */
 #define EXT4_TCO_QUOTA(type)	(0x10 << (type)) /* held entry counted */
 
 struct ext4_tcred_qid {
@@ -542,6 +543,8 @@ unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitmaps,
 			       unsigned int ibitmaps, unsigned int gdescs);
 unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
 			      struct inode *inode);
+unsigned int ext4_tcred_orphan(struct ext4_tcred *tc, const void *key,
+			       struct inode *inode);
 unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
 			      enum ext4_tcred_qop op);
 bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id);
diff --git a/fs/ext4/ext4_tcred-test.c b/fs/ext4/ext4_tcred-test.c
index df908d17a8..cee3bbffc1 100644
--- a/fs/ext4/ext4_tcred-test.c
+++ b/fs/ext4/ext4_tcred-test.c
@@ -472,6 +472,26 @@ static void tcred_test_quota_held(struct kunit *test)
 }
 #endif
 
+/* the orphan list update is counted once per object, with its inode */
+static void tcred_test_orphan(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	struct ext4_tcred tc;
+	int key;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_orphan(&tc, NULL, f), 2U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_orphan(&tc, NULL, f), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_orphan(&tc, &key, NULL), 2U);
+	ext4_tcred_fini(&tc);
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, NULL, f), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_orphan(&tc, NULL, f), 1U);
+	ext4_tcred_fini(&tc);
+}
+
 static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_init_sb),
 	KUNIT_CASE(tcred_test_blocks_saturate),
@@ -493,6 +513,7 @@ static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_quota_inode),
 	KUNIT_CASE(tcred_test_quota_held),
 #endif
+	KUNIT_CASE(tcred_test_orphan),
 	{}
 };
 
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
index 6f331d346c..075d29c662 100644
--- a/fs/ext4/ext4_tcred.c
+++ b/fs/ext4/ext4_tcred.c
@@ -240,6 +240,37 @@ unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_inode);
 
+static unsigned int ext4_tcred_orphan_to(struct ext4_tcred *tc,
+					 struct ext4_tcred_obj *to)
+{
+	unsigned int credits = ext4_tcred_inode_to(tc, to);
+
+	if (to && (to->eto_flags & EXT4_TCO_ORPHAN))
+		return credits;
+	if (to)
+		to->eto_flags |= EXT4_TCO_ORPHAN;
+
+	return credits + ext4_tcred_blocks(tc, 1);
+}
+
+/**
+ * ext4_tcred_orphan() - declare adding an inode to the orphan list
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode, or NULL if it is allocated in this handle
+ *
+ * Counts the inode and the orphan file block, or the previous inode on
+ * the orphan list when it is removed again, once per object.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_orphan(struct ext4_tcred *tc, const void *key,
+			       struct inode *inode)
+{
+	return ext4_tcred_orphan_to(tc, ext4_tcred_obj(tc, key, inode));
+}
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_orphan);
+
 #ifdef CONFIG_QUOTA
 /*
  * Blocks changed for one quota entry, beyond the quota inode and groups.
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 84fbd21960..03a8ac2cc0 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -234,16 +234,33 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_is_fast_symlink);
 /*
  * Called at the last iput() if i_nlink is zero.
  */
+/*
+ * Declare the first handle of a truncate or hole punch: the inode, the
+ * owner's quota for the freed blocks, and the split of one extent of an
+ * extent inode or a first batch of indirect blocks
+ * (ext4_blocks_for_truncate()), with @nblocks journaled data blocks.
+ * The later steps extend or restart the handle with their own
+ * estimates.
+ */
+static unsigned int ext4_tcred_truncate(struct ext4_tcred *tc,
+					struct inode *inode,
+					unsigned int nblocks)
+{
+	ext4_tcred_inode(tc, NULL, inode);
+	ext4_tcred_quota_inode(tc, inode, EXT4_TCRED_QUOTA_DEL);
+	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
+		return ext4_tcred_blocks(tc, ext4_blocks_for_truncate(inode));
+	if (ext4_should_journal_data(inode))
+		ext4_tcred_blocks(tc, nblocks);
+	return ext4_tcred_extents(tc, inode, nblocks, 1, 1);
+}
+
 void ext4_evict_inode(struct inode *inode)
 {
+	struct ext4_tcred tc;
 	handle_t *handle;
 	int err;
-	/*
-	 * Credits for final inode cleanup and freeing:
-	 * sb + inode (ext4_orphan_del()), block bitmap, group descriptor
-	 * (xattr block freeing), bitmap, group descriptor (inode freeing)
-	 */
-	int extra_credits = 6;
+	int extra_credits;
 	bool freeze_protected = false;
 
 	trace_ext4_evict_inode(inode);
@@ -295,15 +312,25 @@ void ext4_evict_inode(struct inode *inode)
 		freeze_protected = true;
 	}
 
+	/*
+	 * Credits for final inode cleanup and freeing: the orphan record
+	 * (ext4_orphan_del()), the xattr block and the inode freed, and the
+	 * quota usage, whose entries are released later in their own handle
+	 * (see ext4_tcred_quota()).  Then those of ext4_truncate(), which
+	 * is only called if the inode has blocks.
+	 */
+	ext4_tcred_init(&tc, inode->i_sb);
+	ext4_tcred_orphan(&tc, NULL, inode);
+	ext4_tcred_blocks(&tc, 1);
+	ext4_tcred_groups(&tc, 1, 1, 2);
 	if (!IS_NOQUOTA(inode))
-		extra_credits += EXT4_MAXQUOTAS_DEL_BLOCKS(inode->i_sb);
-
-	/*
-	 * Block bitmap, group descriptor, and inode are accounted in both
-	 * ext4_blocks_for_truncate() and extra_credits. So subtract 3.
-	 */
+		ext4_tcred_quota_inode(&tc, inode, EXT4_TCRED_QUOTA_DEL);
+	extra_credits = ext4_tcred_total(&tc);
+	if (inode->i_blocks)
+		ext4_tcred_truncate(&tc, inode, 1);
 	handle = ext4_journal_start(inode, EXT4_HT_TRUNCATE,
-			 ext4_blocks_for_truncate(inode) + extra_credits - 3);
+				    ext4_tcred_total(&tc));
+	ext4_tcred_fini(&tc);
 	if (IS_ERR(handle)) {
 		ext4_std_error(inode->i_sb, PTR_ERR(handle));
 		/*
@@ -5356,8 +5383,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	ext4_lblk_t start_lblk, end_lblk;
 	loff_t max_end = sb->s_maxbytes;
 	loff_t end = offset + length;
+	struct ext4_tcred tc;
 	handle_t *handle;
-	unsigned int credits;
 	unsigned int partial_zeroed = 0;
 	int ret;
 
@@ -5411,11 +5438,11 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 			return ret;
 	}
 
-	if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
-		credits = ext4_chunk_trans_extent(inode, 0);
-	else
-		credits = ext4_blocks_for_truncate(inode);
-	handle = ext4_journal_start(inode, EXT4_HT_TRUNCATE, credits);
+	ext4_tcred_init(&tc, sb);
+	ext4_tcred_truncate(&tc, inode, 0);
+	handle = ext4_journal_start(inode, EXT4_HT_TRUNCATE,
+				    ext4_tcred_total(&tc));
+	ext4_tcred_fini(&tc);
 	if (IS_ERR(handle)) {
 		ret = PTR_ERR(handle);
 		ext4_std_error(sb, ret);
@@ -5528,7 +5555,7 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_attach_jinode);
 int ext4_truncate(struct inode *inode)
 {
 	struct ext4_inode_info *ei = EXT4_I(inode);
-	unsigned int credits;
+	struct ext4_tcred tc;
 	int err = 0, err2;
 	handle_t *handle;
 
@@ -5569,12 +5596,13 @@ int ext4_truncate(struct inode *inode)
 			goto out_trace;
 	}
 
-	if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
-		credits = ext4_chunk_trans_extent(inode, 1);
-	else
-		credits = ext4_blocks_for_truncate(inode);
-
-	handle = ext4_journal_start(inode, EXT4_HT_TRUNCATE, credits);
+	/* the orphan record is added and removed again */
+	ext4_tcred_init(&tc, inode->i_sb);
+	ext4_tcred_orphan(&tc, NULL, inode);
+	ext4_tcred_truncate(&tc, inode, 1);
+	handle = ext4_journal_start(inode, EXT4_HT_TRUNCATE,
+				    ext4_tcred_total(&tc));
+	ext4_tcred_fini(&tc);
 	if (IS_ERR(handle)) {
 		err = PTR_ERR(handle);
 		goto out_trace;
-- 
2.43.0

