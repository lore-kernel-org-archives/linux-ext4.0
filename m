Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365958;
	b=4ezm3QznG2XzpHoAWmsE9bnzMIADqTl0WelTo2N30Zpygy6w9+cVx0j4HOIkjySGnKgC
	 qF5BpZNLDojY449ENYmEalDp4LW49cZVUS6PsVa9DIddLCsbFc92pANec7d10ITzv1LTW
	 1Pt3N3Mb5x2ya/oPma3lxEYQLBilWOxV8xc2nCXslfTAZJ3InJhg2XXsvRovhD+IfiiLf
	 iV1jyaKFUx1cFP/BPIPxKiLOB3dei6W6PRiNCKlp7x7vxKGY/WFQa22+Uxw7sEJTKqp82
	 ep5xACnq/tllZg13csTpq1uRCRztnv3CkdhJmXaD/LqfvTU1m4byAasWU+h0JTiL0Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y6XaNwqKPsBDN3WkDbSEwBRJaxaav6j31p/fXmWMO9I=;
	b=EC+SUx44Q1ag6P13o/E8HPEBtod+BD9uyIZvjKsL0GzxcDEllNAqmQ6em+2WpEiBpscZ
	 3Zp/F5AXFaZdtyvHaYyKcUUiMnaifSBnSLyDND/zLGxGqLhq2PfG/xmTNQ9aii7F09Gcg
	 5Awtr1nBFxnG28Iy4Nlt4+BQj+uAX6r80Xv6eDkT69H+aJc64c8YMjxKQ05hdpbD1mQQa
	 /51DlBRblZYGnDLD+GveTXlafqbBsrslDNovACsINujjoDxmr2q5xdkdAMRvLbvMmqvEN
	 xmSAOv5PV4WowXIYV7kHdUrZVNG2/p36MFb5Tq3WQSiRgpFZRaFEspBbKKT5vyPF5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s6nsuFw8;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD12606A322
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s6nsuFw8
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so1625253b3a.0
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365957; x=1798970757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6XaNwqKPsBDN3WkDbSEwBRJaxaav6j31p/fXmWMO9I=;
        b=s6nsuFw8NpQ2CdBlwbXnAsn772kOHhFXcLYKztBCAN9aOQQdpyX686uz0EfBZCW8qg
         /4XDhpgvNlDklvLAc2sqaJZ25Mfzjr119+QOvlcy01M2a7eOMLtPw9WocrEJTFivHXl4
         2aDAcDYyrchQvt8ZoQTUdBR3RYkY+lB0Iw+9/+1Xp0Zbl6ghQY0z08wO3VDFf8InWWHF
         9e8jE2mlhzvhwlgk9M/g5fvDfCdq/WmiKULIiQaFdFA4TIwViRRqta6E6PJtfuoTEHQx
         CCwkwbvve5VczyMfPrX++77LII5zmM5iLtslqBSRWXmAqzU5oIze14u8Aj5l0ddf8jkL
         0NIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365957; x=1798970757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6XaNwqKPsBDN3WkDbSEwBRJaxaav6j31p/fXmWMO9I=;
        b=15NtRODWEkQyMMbhbGsjymmKt9gltCUEr2rS6PJdDpbvn7edJcx9QtACpXSrdoikDD
         qlpWhlmrpmkOCYk/9nUh2wp7zZPn3FJVfKferbQy0BTIh13oi5JndvLnQpvUv+Dprdz+
         YRCBCH7inbq89WjWdBZCmK9m2rt+MOTJcrj79gWVRdd1/LcS5cFGqqh/WO/ngewqZ0pf
         +2Eh5nTpBHohdENvnzIazg6pj4ESwMsVBg/wD3eM2+oO3UIpU4xZyBBz0T2eQRwLdo9e
         YnX+lOcUVXpXZTlick/5+0brShLBxZY8dve5b6AUiQaZ9Z5ptHBhzkCiaKbkcGlB9xtg
         bH/g==
X-Gm-Message-State: AB4q+uEh0JZtNQa1rb+JlVqzbU0mFBgmdgvTqQPuN4itqN5VkKc/Yf2i
	opFUdfIOzYp5wql4JvIhzM8/Ym99fMznn2LGpLkkQo55HG0cLDOpQOskvSbKnzBlIIbqrGG1Mr2
	EHUiUuMs=
X-Gm-Gg: AZFdTZfvZgxpVQBK0UORX/kvfd++uEjQaqM3L92vQX35YKl+7OfW9RyNR+htrYih5OZ
	FEn53NdzYewcPpw0SN1+q0fyGLDH7tK/5cQzYYL23Wsd3E4VdZJeVBS4FAENryc9S4uGVPlsEF4
	jup5YeWVMcw3BAhWGjSlaLIM7A9t+kWnZHt3XndFyyZcTaGMqCpV1+iknNG9ga959u+IbjO/SGj
	ik0sUNEStGwN73fGX9ZOaVkVVHqepna0L4RHLS8aiSWCUpL3kdUdfla2j5tbMCWhlD8i2fc+jAr
	ztgE9cnoE9zhajNX6osgFcZ4qaH6zHIG9LASEDipHPlyBhwEQWoCyqscmccMPRlVIt/71lLfHsp
	gAdGo0YW7BHFEzJ+NuakkjDczC00t947qylCBl2FCDoKtbdlDR4e8hrPXsk00NFm58Z5OqhR5V5
	YwalM24M48SPUXV+k3L3lqTTdh+v/ip/AyVW0nOoalc+n1SwzzsCgDMQ3HzNsVvzg8NvRTIhIdf
	6MemUhgmWg1fTnf8sM8sJ76lj6ZqLSoj3e7CZRsN57pz8TTbmbB3+vibaaInhimQK/zmAs4KLhn
	j6fzTFoUk+P3aOmPIBjmXhos4PLmV3GjvkX550Zg2TyjVPVren5b18tnYybo9hJ6le5l6xBO1gN
	0ZNHRBk3Y9EBZ7d9OD2VkGLAvx583WwpKrxfU
X-Received: by 2002:a05:6a00:2e08:b0:8e1:cee3:9c3 with SMTP id d2e1a72fcca58-8f274c0ebd8mr13697022b3a.4.1798365956874;
        Sun, 27 Dec 2026 02:05:56 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:56 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 12/12] ext4: remove the undeclared credit helpers
Date: Sun, 27 Dec 2026 03:03:22 -0700
Message-ID: <20261227100543.692846-13-adilger@dilger.ca>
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

Every handle that ext4_new_inode_start_handle() started and every
caller of __ext4_xattr_set_credits() now declares its credits with
struct ext4_tcred.  Remove ext4_new_inode_start_handle(),
ext4_xattr_credits_for_new_inode(), __ext4_xattr_set_credits() and

Remove the KUnit test of ext4_xattr_credits_for_new_inode() and the
checks of __ext4_xattr_set_credits() in the xattr tests; the
ext4_tcred tests cover the declarations that replace them.  Start the
handle of the inode allocation test with a declaration context.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4.h         | 14 ++-----
 fs/ext4/ext4_tcred.c   |  8 ++--
 fs/ext4/ialloc-test.c  | 89 +++++-------------------------------------
 fs/ext4/ialloc.c       | 87 ++++++-----------------------------------
 fs/ext4/migrate-test.c |  2 +-
 fs/ext4/xattr-test.c   | 13 +-----
 fs/ext4/xattr.c        | 84 ---------------------------------------
 fs/ext4/xattr.h        |  3 --
 8 files changed, 33 insertions(+), 267 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index 04f9a39524..be00cb6942 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -3094,19 +3094,15 @@ extern struct inode *__ext4_new_inode(const struct mnt_idmap *, handle_t *,
 				      const struct qstr *qstr, __u32 goal,
 				      uid_t *owner, __u32 i_flags,
 				      int handle_type, unsigned int line_no,
-				      int nblocks, struct ext4_tcred *tc);
+				      struct ext4_tcred *tc);
 
 #define ext4_new_inode(handle, dir, mode, qstr, goal, owner, i_flags)          \
 	__ext4_new_inode(&nop_mnt_idmap, (handle), (dir), (mode), (qstr),      \
-			 (goal), (owner), i_flags, 0, 0, 0, NULL)
-#define ext4_new_inode_start_handle(idmap, dir, mode, qstr, goal, owner, \
-				    type, nblocks)		    \
-	__ext4_new_inode((idmap), NULL, (dir), (mode), (qstr), (goal), (owner), \
-			 0, (type), __LINE__, (nblocks), NULL)
-/* start the handle with the credits declared in @tc plus the new inode */
+			 (goal), (owner), i_flags, 0, 0, NULL)
+/* start the handle with the credits declared in @tc and the new inode */
 #define ext4_new_inode_start_handle_tc(idmap, dir, mode, qstr, type, tc)   \
 	__ext4_new_inode((idmap), NULL, (dir), (mode), (qstr), 0, NULL,      \
-			 0, (type), __LINE__, 0, (tc))
+			 0, (type), __LINE__, (tc))
 
 
 extern void ext4_free_inode(handle_t *, struct inode *);
@@ -3135,8 +3131,6 @@ int ext4_recently_deleted_test(struct super_block *sb, ext4_group_t group,
 			       int ino);
 int ext4_find_inode_bit_test(struct super_block *sb, ext4_group_t group,
 			     struct buffer_head *bitmap, unsigned long *ino);
-int ext4_xattr_credits_for_new_inode_test(struct inode *dir, mode_t mode,
-					  bool encrypt);
 #endif
 
 /* fast_commit.c */
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
index f7c7d34642..50b56bffb3 100644
--- a/fs/ext4/ext4_tcred.c
+++ b/fs/ext4/ext4_tcred.c
@@ -796,10 +796,10 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(__ext4_tcred_xattr_set);
  * @value_len: length of the new value
  * @is_create: no old value is replaced
  *
- * As __ext4_xattr_set_credits(), an xattr change may clone the shared
- * external xattr block: the old block changes its reference count or
- * is freed, the EA inodes it references get one more reference, and a
- * new block is allocated, each with its bitmap and group descriptor.
+ * An xattr change may clone the shared external xattr block: the old
+ * block changes its reference count or is freed, the EA inodes it
+ * references get one more reference, and a new block is allocated,
+ * each with its bitmap and group descriptor.
  * The old block of an inode is counted once per handle: after the
  * first change the inode's block is either unchanged or one already in
  * this handle.  The quota of a new block or EA inode is charged to the
diff --git a/fs/ext4/ialloc-test.c b/fs/ext4/ialloc-test.c
index c68b60c959..1679c26d88 100644
--- a/fs/ext4/ialloc-test.c
+++ b/fs/ext4/ialloc-test.c
@@ -2008,83 +2008,10 @@ static void ialloc_test_mark_inode_used_errors(struct kunit *test)
 }
 
 /* =========================================================================
- * 9. Xattr Credits & Inode Allocation: __ext4_new_inode
+ * 9. Inode Allocation: __ext4_new_inode
  * =========================================================================
  */
 
-#ifdef CONFIG_EXT4_FS_POSIX_ACL
-static struct posix_acl *ialloc_test_err_get_inode_acl(struct inode *inode,
-						       int type, bool rcu)
-{
-	return ERR_PTR(-EIO);
-}
-
-static const struct inode_operations ialloc_test_err_acl_iops = {
-	.get_inode_acl = ialloc_test_err_get_inode_acl,
-};
-#endif
-
-static void ialloc_test_xattr_credits_for_new_inode(struct kunit *test)
-{
-	struct ialloc_test_ctx *ctx = test->priv;
-	struct super_block *sb = ctx->sb;
-	int base, enc_creds, base_ea, enc_ea_creds;
-
-	base = ext4_xattr_credits_for_new_inode_test(ctx->root_inode,
-						     S_IFREG | 0644, false);
-	KUNIT_ASSERT_GE(test, base, 0);
-	if (!IS_ENABLED(CONFIG_SECURITY))
-		KUNIT_EXPECT_EQ(test, base, 0);
-
-	/* Without ea_inode, encryption xattr adds 7 credits */
-	enc_creds = ext4_xattr_credits_for_new_inode_test(ctx->root_inode,
-							  S_IFREG | 0644, true);
-	KUNIT_EXPECT_EQ(test, enc_creds, base + 7);
-
-	/* With ea_inode on 1024B blocks, 40B fscrypt context adds 17 credits */
-	ext4_set_feature_ea_inode(sb);
-	base_ea = ext4_xattr_credits_for_new_inode_test(ctx->root_inode,
-							S_IFREG | 0644, false);
-	enc_ea_creds = ext4_xattr_credits_for_new_inode_test(ctx->root_inode,
-							     S_IFREG | 0644,
-							     true);
-	KUNIT_EXPECT_EQ(test, enc_ea_creds, base_ea + 17);
-	ext4_clear_feature_ea_inode(sb);
-
-#ifdef CONFIG_EXT4_FS_POSIX_ACL
-	{
-		struct posix_acl *acl;
-		const struct inode_operations *orig_iops;
-		int reg_acl, dir_acl, err_acl;
-
-		acl = posix_acl_alloc(1, GFP_KERNEL);
-		KUNIT_ASSERT_NOT_NULL(test, acl);
-		set_cached_acl(ctx->root_inode, ACL_TYPE_DEFAULT, acl);
-		posix_acl_release(acl);
-
-		reg_acl = ext4_xattr_credits_for_new_inode_test(ctx->root_inode,
-								S_IFREG | 0644,
-								false);
-		dir_acl = ext4_xattr_credits_for_new_inode_test(ctx->root_inode,
-								S_IFDIR | 0755,
-								false);
-		KUNIT_EXPECT_EQ(test, reg_acl, base + 7);
-		KUNIT_EXPECT_EQ(test, dir_acl, base + 14);
-		forget_cached_acl(ctx->root_inode, ACL_TYPE_DEFAULT);
-
-		orig_iops = ctx->root_inode->i_op;
-		ctx->root_inode->i_op = &ialloc_test_err_acl_iops;
-		sb->s_flags |= SB_POSIXACL;
-		err_acl = ext4_xattr_credits_for_new_inode_test(ctx->root_inode,
-								S_IFREG | 0644,
-								false);
-		sb->s_flags &= ~SB_POSIXACL;
-		ctx->root_inode->i_op = orig_iops;
-		KUNIT_EXPECT_EQ(test, err_acl, -EIO);
-	}
-#endif
-}
-
 static void ialloc_test_new_inode_types_and_flags(struct kunit *test)
 {
 	struct ialloc_test_ctx *ctx = test->priv;
@@ -2252,6 +2179,7 @@ static void ialloc_test_new_inode_goal_uninit_and_corrupt_skip(struct kunit *tes
 	handle_t *nojournal;
 	struct ialloc_test_blk *iblk0, *iblk2;
 	struct inode *ino_goal, *ino_sb_goal, *ino_skip, *ino_started;
+	struct ext4_tcred tc;
 	struct inode *ino_replay;
 
 	nojournal = ext4_journal_start_sb(sb, EXT4_HT_INODE, 2);
@@ -2307,12 +2235,14 @@ static void ialloc_test_new_inode_goal_uninit_and_corrupt_skip(struct kunit *tes
 
 	ext4_journal_stop(nojournal);
 
-	/* 4. ext4_new_inode_start_handle (handle == NULL) starts handle */
+	/* 4. a declaration context and handle == NULL starts the handle */
 	KUNIT_ASSERT_NULL(test, ext4_journal_current_handle());
-	ino_started = ext4_new_inode_start_handle(&nop_mnt_idmap,
-						  ctx->root_inode,
-						  S_IFREG | 0644, NULL, 66,
-						  NULL, EXT4_HT_INODE, 2);
+	ext4_tcred_init(&tc, sb);
+	tc.etc_new_key = &tc;
+	ino_started = __ext4_new_inode(&nop_mnt_idmap, NULL, ctx->root_inode,
+				       S_IFREG | 0644, NULL, 66, NULL, 0,
+				       EXT4_HT_INODE, __LINE__, &tc);
+	ext4_tcred_fini(&tc);
 	KUNIT_ASSERT_FALSE(test, IS_ERR(ino_started));
 	ialloc_test_track_inode(test, ctx, ino_started);
 	KUNIT_EXPECT_EQ(test, ino_started->i_ino, 66UL);
@@ -2708,7 +2638,6 @@ static struct kunit_case ialloc_test_cases[] = {
 	KUNIT_CASE(ialloc_test_find_inode_bit),
 	KUNIT_CASE(ialloc_test_mark_inode_used_uninit),
 	KUNIT_CASE(ialloc_test_mark_inode_used_errors),
-	KUNIT_CASE(ialloc_test_xattr_credits_for_new_inode),
 	KUNIT_CASE(ialloc_test_new_inode_types_and_flags),
 	KUNIT_CASE(ialloc_test_new_inode_ownership_and_projid),
 	KUNIT_CASE(ialloc_test_new_inode_goal_uninit_and_corrupt_skip),
diff --git a/fs/ext4/ialloc.c b/fs/ext4/ialloc.c
index c43ea04913..73daa00d46 100644
--- a/fs/ext4/ialloc.c
+++ b/fs/ext4/ialloc.c
@@ -941,57 +941,10 @@ int ext4_mark_inode_used(struct super_block *sb, int ino)
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_mark_inode_used);
 
-static int ext4_xattr_credits_for_new_inode(struct inode *dir, mode_t mode,
-					    bool encrypt)
-{
-	struct super_block *sb = dir->i_sb;
-	int nblocks = 0;
-#ifdef CONFIG_EXT4_FS_POSIX_ACL
-	struct posix_acl *p = get_inode_acl(dir, ACL_TYPE_DEFAULT);
-
-	if (IS_ERR(p))
-		return PTR_ERR(p);
-	if (p) {
-		int acl_size = p->a_count * sizeof(ext4_acl_entry);
-
-		nblocks += (S_ISDIR(mode) ? 2 : 1) *
-			__ext4_xattr_set_credits(sb, NULL /* inode */,
-						 NULL /* block_bh */, acl_size,
-						 true /* is_create */);
-		posix_acl_release(p);
-	}
-#endif
-
-#ifdef CONFIG_SECURITY
-	{
-		int num_security_xattrs = 1;
-
-#ifdef CONFIG_INTEGRITY
-		num_security_xattrs++;
-#endif
-		/*
-		 * We assume that security xattrs are never more than 1k.
-		 * In practice they are under 128 bytes.
-		 */
-		nblocks += num_security_xattrs *
-			__ext4_xattr_set_credits(sb, NULL /* inode */,
-						 NULL /* block_bh */, 1024,
-						 true /* is_create */);
-	}
-#endif
-	if (encrypt)
-		nblocks += __ext4_xattr_set_credits(sb,
-						    NULL /* inode */,
-						    NULL /* block_bh */,
-						    FSCRYPT_SET_CONTEXT_MAX_SIZE,
-						    true /* is_create */);
-	return nblocks;
-}
-
 /*
  * Declare the allocation of @inode, its owner's quota, the xattrs set
- * at creation, as ext4_xattr_credits_for_new_inode() counts them, and
- * the orphan list entry that the error paths add.  @inode has its ids
+ * at creation (default ACLs, security xattrs and encryption context),
+ * and the orphan list entry that the error paths add.  @inode has its ids
  * and dquots, but no inode number or blocks yet.  The caller names the
  * new inode with etc_new_key in its own declarations, and a retry with
  * the same context and key declares nothing more.
@@ -1055,7 +1008,7 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 			       umode_t mode, const struct qstr *qstr,
 			       __u32 goal, uid_t *owner, __u32 i_flags,
 			       int handle_type, unsigned int line_no,
-			       int nblocks, struct ext4_tcred *tc)
+			       struct ext4_tcred *tc)
 {
 	struct super_block *sb;
 	struct buffer_head *inode_bitmap_bh = NULL;
@@ -1075,7 +1028,7 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 
 	KUNIT_STATIC_STUB_REDIRECT(__ext4_new_inode, idmap, handle, dir, mode,
 				   qstr, goal, owner, i_flags, handle_type,
-				   line_no, nblocks, tc);
+				   line_no, tc);
 
 	/* Cannot create files in a deleted directory */
 	if (!dir || !dir->i_nlink)
@@ -1129,23 +1082,12 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 	if (err)
 		goto out;
 
-	if (!handle && sbi->s_journal && !(i_flags & EXT4_EA_INODE_FL)) {
-		if (tc)
-			ret2 = ext4_tcred_new_inode(tc, dir, inode, mode,
-						    encrypt);
-		else
-			ret2 = ext4_xattr_credits_for_new_inode(dir, mode,
-								encrypt);
-		if (ret2 < 0) {
-			err = ret2;
+	if (tc && !handle && sbi->s_journal &&
+	    !(i_flags & EXT4_EA_INODE_FL)) {
+		err = ext4_tcred_new_inode(tc, dir, inode, mode, encrypt);
+		if (err)
 			goto out;
-		}
-		if (!tc)
-			nblocks += ret2;
 	}
-	/* also without a journal, where the handle needs a nonzero count */
-	if (tc && !handle)
-		nblocks = ext4_tcred_total(tc);
 
 	if (!goal)
 		goal = sbi->s_inode_goal;
@@ -1220,9 +1162,12 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 		}
 
 		if ((!(sbi->s_mount_state & EXT4_FC_REPLAY)) && !handle) {
-			BUG_ON(nblocks <= 0);
+			if (WARN_ON_ONCE(!tc)) {
+				err = -EINVAL;
+				goto out;
+			}
 			handle = __ext4_journal_start_sb(NULL, dir->i_sb,
-				 line_no, handle_type, nblocks, 0,
+				 line_no, handle_type, ext4_tcred_total(tc), 0,
 				 ext4_trans_default_revoke_credits(sb));
 			if (IS_ERR(handle)) {
 				err = PTR_ERR(handle);
@@ -1833,10 +1778,4 @@ int ext4_find_inode_bit_test(struct super_block *sb, ext4_group_t group,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_find_inode_bit_test);
 
-int ext4_xattr_credits_for_new_inode_test(struct inode *dir, mode_t mode,
-					  bool encrypt)
-{
-	return ext4_xattr_credits_for_new_inode(dir, mode, encrypt);
-}
-EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_xattr_credits_for_new_inode_test);
 #endif
diff --git a/fs/ext4/migrate-test.c b/fs/ext4/migrate-test.c
index 26585260c4..61e2dfc4ea 100644
--- a/fs/ext4/migrate-test.c
+++ b/fs/ext4/migrate-test.c
@@ -329,7 +329,7 @@ static struct inode *migrate_new_inode_stub(const struct mnt_idmap *idmap,
 					    const struct qstr *qstr,
 					    __u32 goal, uid_t *owner,
 					    __u32 i_flags, int handle_type,
-					    unsigned int line_no, int nblocks,
+					    unsigned int line_no,
 					    struct ext4_tcred *tc)
 {
 	struct kunit *test = active_migrate_test;
diff --git a/fs/ext4/xattr-test.c b/fs/ext4/xattr-test.c
index 2626fba488..ae9952dcfb 100644
--- a/fs/ext4/xattr-test.c
+++ b/fs/ext4/xattr-test.c
@@ -405,7 +405,7 @@ static struct inode *__ext4_new_inode_stub(const struct mnt_idmap *idmap,
 					   const struct qstr *qstr,
 					   __u32 goal, uid_t *owner,
 					   __u32 i_flags, int handle_type,
-					   unsigned int line_no, int nblocks,
+					   unsigned int line_no,
 					   struct ext4_tcred *tc)
 {
 	struct kunit *test = kunit_get_current_test();
@@ -1566,7 +1566,7 @@ static void test_xattr_credits_usage_expand_and_delete(struct kunit *test)
 	char val28[28];
 	char buf[64];
 	qsize_t usage = 0;
-	int credits_create, credits_replace, credits_out = -1;
+	int credits_out = -1;
 	int ret;
 
 	fake_journal = kunit_kzalloc(test, sizeof(*fake_journal), GFP_KERNEL);
@@ -1581,16 +1581,7 @@ static void test_xattr_credits_usage_expand_and_delete(struct kunit *test)
 	/*
 	 * 1. Credit calculation and insufficient handle credits check
 	 */
-	credits_create = __ext4_xattr_set_credits(&ctx->sb, inode, NULL,
-						  100, true);
-	KUNIT_EXPECT_GT(test, credits_create, 0);
-
 	ext4_set_feature_ea_inode(&ctx->sb);
-	credits_create = __ext4_xattr_set_credits(&ctx->sb, inode, NULL,
-						  1500, true);
-	credits_replace = __ext4_xattr_set_credits(&ctx->sb, inode, NULL,
-						   1500, false);
-	KUNIT_EXPECT_GT(test, credits_replace, credits_create);
 
 	/* Without a journal (s_journal == NULL), credits_out is 0 */
 	ret = ext4_xattr_set_credits(inode, 1500, true, &credits_out);
diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 129cc6d8b5..9647ced87c 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -963,90 +963,6 @@ static void ext4_xattr_inode_free_quota(struct inode *parent,
 	dquot_free_inode(parent);
 }
 
-int __ext4_xattr_set_credits(struct super_block *sb, struct inode *inode,
-			     struct buffer_head *block_bh, size_t value_len,
-			     bool is_create)
-{
-	int credits;
-	int blocks;
-
-	/*
-	 * 1) Owner inode update
-	 * 2) Ref count update on old xattr block
-	 * 3) new xattr block
-	 * 4) block bitmap update for new xattr block
-	 * 5) group descriptor for new xattr block
-	 * 6) block bitmap update for old xattr block
-	 * 7) group descriptor for old block
-	 *
-	 * 6 & 7 can happen if we have two racing threads T_a and T_b
-	 * which are each trying to set an xattr on inodes I_a and I_b
-	 * which were both initially sharing an xattr block.
-	 */
-	credits = 7;
-
-	/* Quota updates. */
-	credits += EXT4_MAXQUOTAS_TRANS_BLOCKS(sb);
-
-	/*
-	 * In case of inline data, we may push out the data to a block,
-	 * so we need to reserve credits for this eventuality
-	 */
-	if (inode && ext4_has_inline_data(inode))
-		credits += ext4_chunk_trans_extent(inode, 1) + 1;
-
-	/* We are done if ea_inode feature is not enabled. */
-	if (!ext4_has_feature_ea_inode(sb))
-		return credits;
-
-	/* New ea_inode, inode map, block bitmap, group descriptor. */
-	credits += 4;
-
-	/* Data blocks. */
-	blocks = (value_len + sb->s_blocksize - 1) >> sb->s_blocksize_bits;
-
-	/* Indirection block or one level of extent tree. */
-	blocks += 1;
-
-	/* Block bitmap and group descriptor updates for each block. */
-	credits += blocks * 2;
-
-	/* Blocks themselves. */
-	credits += blocks;
-
-	if (!is_create) {
-		/* Dereference ea_inode holding old xattr value.
-		 * Old ea_inode, inode map, block bitmap, group descriptor.
-		 */
-		credits += 4;
-
-		/* Data blocks for old ea_inode. */
-		blocks = XATTR_SIZE_MAX >> sb->s_blocksize_bits;
-
-		/* Indirection block or one level of extent tree for old
-		 * ea_inode.
-		 */
-		blocks += 1;
-
-		/* Block bitmap and group descriptor updates for each block. */
-		credits += blocks * 2;
-	}
-
-	/* We may need to clone the existing xattr block in which case we need
-	 * to increment ref counts for existing ea_inodes referenced by it.
-	 */
-	if (block_bh) {
-		struct ext4_xattr_entry *entry = BFIRST(block_bh);
-
-		for (; !IS_LAST_ENTRY(entry); entry = EXT4_XATTR_NEXT(entry))
-			if (entry->e_value_inum)
-				/* Ref count update on ea_inode. */
-				credits += 1;
-	}
-	return credits;
-}
-EXPORT_SYMBOL_FOR_EXT4_TEST(__ext4_xattr_set_credits);
-
 static int ext4_xattr_inode_update_ref(handle_t *handle, struct inode *ea_inode,
 				       int ref_change)
 {
diff --git a/fs/ext4/xattr.h b/fs/ext4/xattr.h
index 26408c186a..1e19921e06 100644
--- a/fs/ext4/xattr.h
+++ b/fs/ext4/xattr.h
@@ -177,9 +177,6 @@ extern int ext4_xattr_set(struct inode *, int, const char *, const void *, size_
 extern int ext4_xattr_set_handle(handle_t *, struct inode *, int, const char *, const void *, size_t, int);
 extern int ext4_xattr_set_credits(struct inode *inode, size_t value_len,
 				  bool is_create, int *credits);
-extern int __ext4_xattr_set_credits(struct super_block *sb, struct inode *inode,
-				struct buffer_head *block_bh, size_t value_len,
-				bool is_create);
 unsigned int ext4_xattr_block_ea_inodes(struct buffer_head *block_bh);
 unsigned int ext4_xattr_inode_ea_inodes(struct inode *inode);
 
-- 
2.43.0

