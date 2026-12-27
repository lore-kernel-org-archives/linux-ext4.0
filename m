Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365953;
	b=04nwn6KRPN4bIzy26YkzXk0g8y1RKU8zvFLu7t9lVFbPBX5pUSDUxRnM3bavWLGi/8j4
	 FV/BLqPPBQ34vtKMRkOg/qaFfpwnoiRtbRm3PlakRMSR6XhjkKZBduDNK3Fi1Ky1JprAn
	 2Mkdo6y5N3feel1YVJNZS3gILjszohqH9ViOJqvsHq3xfxSN+j6nUvMiSxfnHnhpdE6jj
	 gUUqTU4NvQIWhScN/WZVp1cCObjPZQiB+TZJQUZG4tSSDPB9HsGx30mQ1UW0trGU/Osms
	 T2i1pA295XPlXX2UufzDsCKj1o7n/e0QFiZvDIXl95Y2p1daA5m2cvrMeSXfwwyMAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dYbRsnN/JThMPJprBVhrwwpouENMrgmgGKIdCm9Gv/E=;
	b=iFIPvSKh3GX1BNhTN8UGUAM1uzZCqMmfuB5HU0g/dIff3I9l0WAeYWEN4GQ9tBB2I6/b
	 Bn8x+iELHy7D9sHPJXi4zyKRO/557dcjI1KgAY+mLEUGXxwx/X+GLZVIfEmpc00EIIstf
	 55aBxeg5SPrDrr3wc3TEWH8RGFwuor5m/OKE5pZpn75klg62n44+2ZRkBUUbgL0EKPtb0
	 7qn4MG+sGCGDhC1uCI1Jcs1Ju8Hmo/DNn6o29qKQFPLxBA1U4xoyYYTiwlzPTxZbR/4Zh
	 NXmGSXS31WoxCY/DZiqBRv7Xy1rFaZTcdZjsifuoHeLBJxG9+5mIw43/TuTI12YHXog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="BB7U9/Eo";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FD7606A322
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FD7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BB7U9/Eo
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f22973cad1so2103334b3a.2
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365953; x=1798970753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYbRsnN/JThMPJprBVhrwwpouENMrgmgGKIdCm9Gv/E=;
        b=BB7U9/EoZLXg7PfpMkDB0ZieH+viSWI6791FMXEyss1jXiTGkKSldvKBiZIO+J0cym
         /WE1WmrZ6anLBBuNxffOgn4aLAEvChkv/T2vaM2p1TznMUzAuLjz3TdDpru8AoBgoe7H
         7eHlFseve41XJEK1iwB/xuDbSqo3NE32VjVjDfbPA9YePnr41LkLbZqzkwFnvQBSvrXv
         LPiFBd1Kw2gyVD1VyQaZt4QI6btgqnpdqaRXJt+a9wELmwX/pK17+hSzp9AeB/u/u5FN
         QZoAhQ4FRY9iaawfsLqioEg75Y8Xpqki52MDvlITEkpwTuyhikVKZlmv+QWp980xCJC6
         qExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365953; x=1798970753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYbRsnN/JThMPJprBVhrwwpouENMrgmgGKIdCm9Gv/E=;
        b=RqaNJ+sKcWeW/8JzxmQDKulH3vN2WxHmSs2ufpMuONDGCtokBvy65VRejsyuaJ0Yx6
         jB2YveGtqD7NCydLzZhSrmpdNbPis09zqWMLUBFZy6L2fVAXXKdl9N0OPaV9vomOzBzF
         /vYypBXYccxG51UXSF9gKE5FudKNox7JAP+Yhd58asjXLoo9iWdJFdwMlaBO81Img8ZG
         vEzw3y5cqhSyE0hQcraDIC7p8bxbWC9ftgFXpVdExoBQLrFPAU8qhLXwAqHTWpRBzArJ
         Ftj1qAonvoqPO2HBUTKetgEkK9XBucSfrEipQvdh2O1Nm275fb4zpfNB3tVEEjfLTHx5
         YPUg==
X-Gm-Message-State: AB4q+uHgicvdSSwXUe6LNNUcF1ioCa6sBWprobYYubBDDt5KzHFtaSAv
	ZCOEAJlnCiiRAmNMTOikoetg8P+t3UBbQRK/GYhBsIK7zks3IsYq3NabM+28s1CO8ia5e1UFob7
	TCB9Z62s=
X-Gm-Gg: AZFdTZeVc6TVBlGYZgOH4rJ7gaBpqP5W89plYXGH9HDbxhxmas0VVpr/g456H/6wp+d
	FLZkyYBnyJHBiuupq0HdTjhZbFL4gqJ77DtturFsXLHB7YO1g+iQWgMKf6thnr7MNQTtFq93mVR
	h9w6rDBEF35qiV+r27qbRM8RnHeYYVC6MuiVsLJQO8x2QanSs2Ml0CHt56aSQukc0fWyPLtgBqi
	WhKf4DH6QOeqMmS0CZMXoA/d1MBHpDAJc7WOzJ9nluet1lYCFeLQEk7H3AM7FUCXE+rpjYv+jid
	QLFuASLIworgJWagGzE/BiMvQCkHB5r2YsGJlC7nARZpgj2SAIuMM1zmP2pWdXMXOMHAe6lMF9R
	tNxvEyX6FVewN4i/TWX0bS/0Y1SNl4nNDHOR8BzCqD5Uh32vTSiX3EozpQ3rb+nn3fEd6KVDmNs
	DQANHPP39umV/ysUfyvVFMCMAh+akUCKNjR+V5O4XEepj3WHdQrx1TgCq37KN5icLOKDcRZoBUx
	vxPfdZD6BWlool24EgyLzsDa5ldi3Swv8SikBsdEeHW+AKO2W6wIpLWAEmDCgLVLain1GlgyquS
	WDY4I84Hmh0JTiTcWJ8BVIPZWJdZD0rHoV5Ny/WA4r4qTjxk72IKtbUViN0xCmBr8AXuWySlCVG
	S1fKLC7Vu52fx1dE=
X-Received: by 2002:a05:6a00:1826:b0:8f2:2617:d689 with SMTP id d2e1a72fcca58-8f274d9d7b1mr13482609b3a.32.1798365952809;
        Sun, 27 Dec 2026 02:05:52 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:52 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 08/12] ext4: add KUnit tests for the xattr credit declarations
Date: Sun, 27 Dec 2026 03:03:18 -0700
Message-ID: <20261227100543.692846-9-adilger@dilger.ca>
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

Test ext4_tcred_inode_alloc() and ext4_tcred_xattr_set(): the old
xattr block counted once per inode, the references of the EA inodes
of a cloned block, a new inode, inline data pushed out to a block,
the value and orphan record of EA inodes with the ea_inode feature,
and the project quota entry of a new EA inode, which is allocated
unless the owner holds it.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4_tcred-test.c | 115 ++++++++++++++++++++++++++++++++++++++
 fs/ext4/ext4_tcred.c      |   3 +
 2 files changed, 118 insertions(+)

diff --git a/fs/ext4/ext4_tcred-test.c b/fs/ext4/ext4_tcred-test.c
index cee3bbffc1..826132032d 100644
--- a/fs/ext4/ext4_tcred-test.c
+++ b/fs/ext4/ext4_tcred-test.c
@@ -492,6 +492,117 @@ static void tcred_test_orphan(struct kunit *test)
 	ext4_tcred_fini(&tc);
 }
 
+/* inode table block, inode and block bitmaps and descriptor */
+static void tcred_test_inode_alloc(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct ext4_tcred tc;
+	int key;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode_alloc(&tc, &key), 4U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, &key, NULL), 0U);
+	ext4_tcred_fini(&tc);
+}
+
+/*
+ * The inode, the old xattr block (once per inode) and the new one, each
+ * with a bitmap and descriptor, and the references of a cloned block.
+ */
+static void tcred_test_xattr_set(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	/* in another inode table block */
+	struct inode *g = tcred_test_inode(test, 100, S_IFREG | 0644);
+	struct ext4_tcred tc;
+	int key;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_xattr_set(&tc, NULL, f, 10, true),
+			1U + 3U + 3U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_xattr_set(&tc, NULL, f, 10, true),
+			3U);
+	KUNIT_EXPECT_EQ(test, __ext4_tcred_xattr_set(&tc, NULL, g, 2, 10,
+						     true), 1U + 5U + 3U);
+	/* a new inode */
+	KUNIT_EXPECT_EQ(test, ext4_tcred_xattr_set(&tc, &key, NULL, 10, true),
+			1U + 3U + 3U);
+	ext4_tcred_fini(&tc);
+
+	/* inline data may be pushed out to a block */
+	ext4_set_inode_flag(f, EXT4_INODE_INLINE_DATA);
+	EXT4_I(f)->i_inline_off = 1;
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_xattr_set(&tc, NULL, f, 10, true),
+			7U + 1U + 5U);
+	ext4_tcred_fini(&tc);
+}
+
+/*
+ * With ea_inode, a new EA inode holds the value, and a replaced value
+ * may lose the reference of its old EA inode, which is orphaned.
+ */
+static void tcred_test_xattr_set_ea_inode(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	struct ext4_tcred tc;
+
+	ext4_set_feature_ea_inode(ctx->sb);
+	ext4_tcred_init(&tc, ctx->sb);
+	/* EA inode allocation 4, 3 value blocks + 1 tree block, 8 groups */
+	KUNIT_EXPECT_EQ(test, ext4_tcred_xattr_set(&tc, NULL, f, 3 * 4096,
+						   true), 7U + 4U + 4U + 8U);
+	ext4_tcred_fini(&tc);
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_xattr_set(&tc, NULL, f, 3 * 4096,
+						   false), 7U + 4U + 4U + 8U + 2U);
+	ext4_tcred_fini(&tc);
+}
+
+#ifdef CONFIG_QUOTA
+/*
+ * The owner's quota is rewritten, and the project entry of a new EA
+ * inode allocated unless the owner holds it.
+ */
+static void tcred_test_xattr_set_quota(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	unsigned int init;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	struct inode *root = tcred_test_inode(test, EXT4_ROOT_INO,
+					      S_IFDIR | 0755);
+	struct dentry *root_dentry;
+	struct dquot *dquot;
+	struct ext4_tcred tc;
+
+	root_dentry = kunit_kzalloc(test, sizeof(*root_dentry), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, root_dentry);
+	dquot = kunit_kzalloc(test, sizeof(*dquot), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, dquot);
+	root_dentry->d_inode = root;
+	ctx->sb->s_root = root_dentry;
+	init = tcred_test_quota_enable(test);
+	ext4_set_feature_ea_inode(ctx->sb);
+
+	/* 2 value and tree blocks with their bitmaps and descriptors */
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_xattr_set(&tc, NULL, f, 10, true),
+			7U + 3U + 4U + 2U + 4U + init);
+	ext4_tcred_fini(&tc);
+
+	RCU_INIT_POINTER(EXT4_I(f)->i_dquot[PRJQUOTA], dquot);
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_xattr_set(&tc, NULL, f, 10, true),
+			7U + 3U + 4U + 2U + 4U);
+	ext4_tcred_fini(&tc);
+	RCU_INIT_POINTER(EXT4_I(f)->i_dquot[PRJQUOTA], NULL);
+	ctx->sb->s_root = NULL;
+}
+#endif
+
 static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_init_sb),
 	KUNIT_CASE(tcred_test_blocks_saturate),
@@ -512,8 +623,12 @@ static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_quota_many_ids),
 	KUNIT_CASE(tcred_test_quota_inode),
 	KUNIT_CASE(tcred_test_quota_held),
+	KUNIT_CASE(tcred_test_xattr_set_quota),
 #endif
 	KUNIT_CASE(tcred_test_orphan),
+	KUNIT_CASE(tcred_test_inode_alloc),
+	KUNIT_CASE(tcred_test_xattr_set),
+	KUNIT_CASE(tcred_test_xattr_set_ea_inode),
 	{}
 };
 
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
index 7c69320951..ca6d94d977 100644
--- a/fs/ext4/ext4_tcred.c
+++ b/fs/ext4/ext4_tcred.c
@@ -256,6 +256,7 @@ unsigned int ext4_tcred_inode_alloc(struct ext4_tcred *tc, const void *key)
 	return ext4_tcred_inode(tc, key, NULL) +
 	       ext4_tcred_groups(tc, 1, 1, 1);
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_inode_alloc);
 
 static unsigned int ext4_tcred_orphan_to(struct ext4_tcred *tc,
 					 struct ext4_tcred_obj *to)
@@ -752,6 +753,7 @@ unsigned int __ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
 
 	return credits;
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(__ext4_tcred_xattr_set);
 
 /**
  * ext4_tcred_xattr_set() - declare setting or removing an xattr
@@ -789,4 +791,5 @@ unsigned int ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
 	return __ext4_tcred_xattr_set(tc, key, inode, ea_refs, value_len,
 				      is_create);
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_xattr_set);
 
-- 
2.43.0

