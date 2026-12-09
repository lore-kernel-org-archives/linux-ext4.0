Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800147;
	b=HLYHoSya2oBRtiBWvTB6pGaDwjreGkvgUP2VaYBVRxlf6/HHqBklvDRh14bFbX3+kpIR
	 0KmEj4iRVvrJ7cdS0Fh0rHCWLE+Fa9xsUo7FRIzMQVXmmN41o9HbE0DzL4YqMJc6CRBv5
	 KoSt15bPAMA4ReeKJ/sxKxxL84JcGSNzToiGYDn/vQsFV56GRqjkdGT1xH6p3/eGzpsjf
	 wabaZqwRafULv9DOFZeRWSVK2o/bMzPCMyKKBHjQVtN+dwwqESq03xVS/rqa9um+YJKZr
	 CIMbdlb6L7ncaURXvIzeeJ28Z10DVzM+5nzUtY8JgS3Fr9BWH6f5pO9G9IsD+fzzKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800147;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D9/qGGnV2yBr+tq1bJvtIqCDC2gu8YMNTQNiFt+USGw=;
	b=WDov5S0BTAoLNft2gzSmDo26D5sbQvE/DuoXOcB9wJgPE0UjAlZ6xJRADSeQHaNzwRZF
	 jV5oqCm0TtVvxvQzjzerJZ/pXjdITBs6dFGAQtuMStPS7MaqU+tXRHazx4ZryntTzJZCV
	 HF9Zl3DOXGDfuOugLhujXt4vOABKNDl5IC/GIYXB3eHdxsEY31P7t+xEcJYX+iPhNjvVm
	 sUXaH/35WhOVLHl/tUPvf7gPlezEn4hLjmVpaHZhUBSVJPAXIGjhol6NxDsbBZvHFp3er
	 VQ0yQEBSRItWli5+V+VKQUGu6lTp12s5yuGKKAYO6CoHTR2RGu9hU0eGNT8IFsMAjrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PRHpLjyo;
	arc=none smtp.remote-ip=95.215.58.116
Received: from mta1.migadu.com (out-116.mta1.migadu.com [95.215.58.116])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63345606A31D
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 07:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63345606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PRHpLjyo
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=am2ZZ5p+vwkJSQFjoVaTOLenQ8fwfA3G8T+t3Dmiiec=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796800144; v=1; x=1797404944;
 b=PRHpLjyo4c4tJpey0+kTr9U5UqMi1E4sjRdopk7E88ZFU5EpFdzo0smq/5aMabvtpmpBor0z
 jKqsAtFc38XKLiWD0Zhhqr+fUyWHz8HONGL+U0smOmPioG6z6poTBvNZ1OJkmRS704m8BKe9UnV
 sWRX3nxDhCRAM+fr9xi+40bw=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8d08d6e5547097fc;
	Wed, 09 Dec 2026 07:09:04 +0000
X-Mizu-Trace-ID: 8d08d6e5547097fc
X-Migadu-Flow: FLOW_OUT
From: Lingxing Guo <lingxing.guo@linux.dev>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	harshadshirwadkar@gmail.com,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Lingxing Guo <lingxing.guo@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v4] ext4: reject fast commits for non-extent inodes
Date: Wed,  9 Dec 2026 07:08:14 +0000
Message-Id: <20261209070814.4177524-1-lingxing.guo@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208153129.2989381-1-lingxing.guo@linux.dev>
References: <20261208153129.2989381-1-lingxing.guo@linux.dev>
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

Fast commit replay assumes that block mappings use extents. On a
filesystem created with -O ^extent,^64bit,fast_commit, replay can
misinterpret indirect block pointers in i_block and fail journal
recovery after a successful fsync().

Require a full JBD2 commit for unsupported non-extent inodes in the
inode, range and create tracking paths. Check the format before testing
global eligibility so that a newer non-extent update can advance
s_fc_ineligible_tid even when an older transaction is ineligible.

Check directories before skipping inode and range tracking. On a
filesystem without extents, a directory that outgrows its inline
storage switches to indirect blocks. Preserve the existing handling
of inodes that still use inline data.

Validate the inode passed to __ext4_fc_track_create() directly. During
RENAME_WHITEOUT, ext4_rename() passes the whiteout inode along with
the old dentry, which still refers to the file being renamed.

Add the NON_EXTENT reason and report the missing counters in the fast
commit statistics tracepoint. Extend KUnit coverage for directory
formats, create-only updates, whiteouts and ineligible TID tracking.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>
---
 fs/ext4/fast_commit-test.c  | 114 +++++++++++++++++++++++++++++++++++-
 fs/ext4/fast_commit.c       |  51 +++++++++++++---
 fs/ext4/fast_commit.h       |   1 +
 include/trace/events/ext4.h |  10 +++-
 4 files changed, 165 insertions(+), 11 deletions(-)

Changes since v3:
- Check the explicit inode in __ext4_fc_track_create() to cover
  RENAME_WHITEOUT, which passes a whiteout inode separately from
  the old dentry.
- Add KUnit coverage for the whiteout create tracking path.

Testing:
- KUnit: ext4_fast_commit_test, 14/14 passed on the final v4.

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 07cb9c043cd2..f943d75c2858 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -44,6 +44,7 @@
 #define TEST_FILE1_INO		13
 #define TEST_FILE2_INO		14
 #define TEST_SUBDIR_INO		15
+#define TEST_WHITEOUT_INO	16
 #define TEST_CSUM_SEED		0x12345678U
 
 struct fc_mock_block {
@@ -302,7 +303,7 @@ static void init_mock_inode_slot(struct fc_test_ctx *ctx,
 	raw_inode->i_mode = cpu_to_le16(mode);
 	raw_inode->i_links_count = cpu_to_le16(inode->i_nlink);
 	raw_inode->i_extra_isize = cpu_to_le16(TEST_EXTRA_ISIZE);
-	if (S_ISREG(mode)) {
+	if (S_ISREG(mode) || S_ISDIR(mode)) {
 		ext4_set_inode_flag(inode, EXT4_INODE_EXTENTS);
 		ext4_ext_tree_init(NULL, inode);
 		raw_inode->i_flags = cpu_to_le32(EXT4_EXTENTS_FL);
@@ -1096,6 +1097,8 @@ static int fast_commit_test_init(struct kunit *test)
 			     S_IFREG | 0644);
 	init_mock_inode_slot(ctx, &ctx->inodes[4], TEST_SUBDIR_INO,
 			     S_IFDIR | 0755);
+	init_mock_inode_slot(ctx, &ctx->inodes[5], TEST_WHITEOUT_INO,
+			     S_IFCHR | WHITEOUT_MODE);
 
 	return 0;
 }
@@ -1288,6 +1291,7 @@ static void test_fc_track_inode_and_range(struct kunit *test)
 	sbi->s_fc_ineligible_tid = 0;
 
 	/* 3) Inline data inode marks fs ineligible on track_range */
+	ext4_clear_inode_flag(file1, EXT4_INODE_EXTENTS);
 	ext4_set_inode_flag(file1, EXT4_INODE_INLINE_DATA);
 	ext4_set_inode_state(file1, EXT4_STATE_MAY_INLINE_DATA);
 	ei1->i_inline_off = 164;
@@ -1300,6 +1304,7 @@ static void test_fc_track_inode_and_range(struct kunit *test)
 	ext4_clear_inode_flag(file1, EXT4_INODE_INLINE_DATA);
 	ext4_clear_inode_state(file1, EXT4_STATE_MAY_INLINE_DATA);
 	ei1->i_inline_off = 0;
+	ext4_set_inode_flag(file1, EXT4_INODE_EXTENTS);
 	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
 	sbi->s_fc_ineligible_tid = 0;
 
@@ -1377,6 +1382,110 @@ static void test_fc_track_inode_and_range(struct kunit *test)
 	ctx->journal.j_flags &= ~JBD2_FAST_COMMIT_ONGOING;
 }
 
+static void test_fc_non_extent_directory(struct kunit *test)
+{
+	struct fc_test_ctx *ctx = test->priv;
+	struct super_block *sb = ctx->sb;
+	struct ext4_sb_info *sbi = ctx->sbi;
+	struct inode *dir = get_mock_inode(ctx, TEST_DIR_INO);
+	struct ext4_inode_info *ei = EXT4_I(dir);
+
+	/* Extent directories remain eligible even in journal-data mode. */
+	ctx->running_txn.t_tid = 10;
+	ctx->journal_mode = EXT4_INODE_JOURNAL_DATA_MODE;
+	ext4_fc_track_inode(&ctx->handle, dir);
+	KUNIT_EXPECT_FALSE(test,
+			   ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+
+	/* Inline directories retain their existing tracking behavior. */
+	ext4_clear_inode_flag(dir, EXT4_INODE_EXTENTS);
+	ext4_set_inode_flag(dir, EXT4_INODE_INLINE_DATA);
+	ext4_set_inode_state(dir, EXT4_STATE_MAY_INLINE_DATA);
+	ei->i_inline_off = 164;
+	ext4_fc_track_inode(&ctx->handle, dir);
+	ext4_fc_track_range(&ctx->handle, dir, 0, 1);
+	KUNIT_EXPECT_FALSE(test,
+			   ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+
+	/* After inline data is removed, an indirect directory is ineligible. */
+	ext4_clear_inode_flag(dir, EXT4_INODE_INLINE_DATA);
+	ext4_clear_inode_state(dir, EXT4_STATE_MAY_INLINE_DATA);
+	ei->i_inline_off = 0;
+	ext4_fc_track_inode(&ctx->handle, dir);
+	KUNIT_EXPECT_TRUE(test,
+			  ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_EQ(test,
+			sbi->s_fc_stats.fc_ineligible_reason_count
+				[EXT4_FC_REASON_NON_EXTENT],
+				1U);
+	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 10U);
+
+	/* A later range update must advance the recorded ineligible TID. */
+	ctx->running_txn.t_tid = 11;
+	ext4_fc_track_range(&ctx->handle, dir, 2, 3);
+	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 11U);
+
+	/* Cleanup of the older TID must preserve the newer ineligible state. */
+	ext4_fc_cleanup_test(&ctx->journal, 1, 10);
+	KUNIT_EXPECT_TRUE(test,
+			  ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 11U);
+
+	ext4_fc_cleanup_test(&ctx->journal, 1, 11);
+	KUNIT_EXPECT_FALSE(test,
+			   ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 0U);
+
+	ext4_set_inode_flag(dir, EXT4_INODE_EXTENTS);
+}
+
+static void test_fc_non_extent_create(struct kunit *test)
+{
+	struct fc_test_ctx *ctx = test->priv;
+	struct super_block *sb = ctx->sb;
+	struct ext4_sb_info *sbi = ctx->sbi;
+	struct inode *file = get_mock_inode(ctx, TEST_FILE2_INO);
+	struct dentry dentry;
+
+	ext4_clear_inode_flag(file, EXT4_INODE_EXTENTS);
+	init_mock_dentry(&dentry, NULL, "create-only", file, sb);
+
+	ext4_fc_track_create(&ctx->handle, &dentry);
+
+	KUNIT_EXPECT_TRUE(test,
+			  ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_EQ(test,
+			sbi->s_fc_stats.fc_ineligible_reason_count
+				[EXT4_FC_REASON_NON_EXTENT],
+				1U);
+	KUNIT_EXPECT_TRUE(test, list_empty(&sbi->s_fc_dentry_q[FC_Q_MAIN]));
+	KUNIT_EXPECT_TRUE(test,
+			  list_empty(&sbi->s_fc_dentry_q[FC_Q_STAGING]));
+}
+
+static void test_fc_whiteout_create(struct kunit *test)
+{
+	struct fc_test_ctx *ctx = test->priv;
+	struct ext4_sb_info *sbi = ctx->sbi;
+	struct inode *dir = get_mock_inode(ctx, TEST_DIR_INO);
+	struct inode *file = get_mock_inode(ctx, TEST_FILE1_INO);
+	struct inode *whiteout = get_mock_inode(ctx, TEST_WHITEOUT_INO);
+	struct dentry parent, old;
+
+	/* The old dentry still names the regular file during a whiteout rename. */
+	init_mock_dentry(&parent, NULL, "dir", dir, ctx->sb);
+	init_mock_dentry(&old, &parent, "old", file, ctx->sb);
+	__ext4_fc_track_create(&ctx->handle, whiteout, &old);
+
+	KUNIT_EXPECT_TRUE(test,
+			  ext4_test_mount_flag(ctx->sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, ctx->running_txn.t_tid);
+	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_ineligible_reason_count
+			[EXT4_FC_REASON_NON_EXTENT], 1U);
+	KUNIT_EXPECT_TRUE(test, list_empty(&sbi->s_fc_dentry_q[FC_Q_MAIN]));
+	KUNIT_EXPECT_TRUE(test, list_empty(&sbi->s_fc_dentry_q[FC_Q_STAGING]));
+}
+
 /* =========================================================================
  * 4. Dentry Update Tracking and Inode Deletion (ext4_fc_del)
  * =========================================================================
@@ -2692,6 +2801,9 @@ static struct kunit_case fast_commit_test_cases[] = {
 	KUNIT_CASE(test_fc_init_and_eligibility),
 	KUNIT_CASE(test_fc_mark_ineligible),
 	KUNIT_CASE(test_fc_track_inode_and_range),
+	KUNIT_CASE(test_fc_non_extent_directory),
+	KUNIT_CASE(test_fc_non_extent_create),
+	KUNIT_CASE(test_fc_whiteout_create),
 	KUNIT_CASE(test_fc_track_dentry_and_del),
 	KUNIT_CASE(test_fc_reserve_space_and_tlv_writing),
 	KUNIT_CASE(test_fc_snapshot_inode_and_ranges),
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f..1f1a2f0a365f 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -235,6 +235,16 @@ static bool ext4_fc_eligible(struct super_block *sb)
 		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
 }
 
+/*
+ * Fast commit replay requires extent-based block mappings, except for
+ * inline-data inodes, which have dedicated replay handling.
+ */
+static bool ext4_fc_is_non_extent_inode(struct inode *inode)
+{
+	return !ext4_has_inline_data(inode) &&
+		!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS);
+}
+
 /*
  * Wait for an inode fast-commit state bit to clear while dropping the
  * fast-commit lock around schedule().
@@ -544,6 +554,15 @@ void __ext4_fc_track_create(handle_t *handle, struct inode *inode,
 	struct __track_dentry_update_args args;
 	int ret;
 
+	if (ext4_fc_is_non_extent_inode(inode)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
+		return;
+	}
+
+	if (!ext4_fc_eligible(inode->i_sb))
+		return;
+
 	args.dentry = dentry;
 	args.op = EXT4_FC_TAG_CREAT;
 
@@ -554,10 +573,7 @@ void __ext4_fc_track_create(handle_t *handle, struct inode *inode,
 
 void ext4_fc_track_create(handle_t *handle, struct dentry *dentry)
 {
-	struct inode *inode = d_inode(dentry);
-
-	if (ext4_fc_eligible(inode->i_sb))
-		__ext4_fc_track_create(handle, inode, dentry);
+	__ext4_fc_track_create(handle, d_inode(dentry), dentry);
 }
 
 /* __track_fn for inode tracking */
@@ -576,12 +592,24 @@ void ext4_fc_track_inode(handle_t *handle, struct inode *inode)
 {
 	int ret;
 
-	if (S_ISDIR(inode->i_mode))
+	if (S_ISDIR(inode->i_mode)) {
+		if (ext4_fc_is_non_extent_inode(inode))
+			ext4_fc_mark_ineligible(inode->i_sb,
+						EXT4_FC_REASON_NON_EXTENT,
+						handle);
 		return;
+	}
 
 	if (ext4_should_journal_data(inode)) {
 		ext4_fc_mark_ineligible(inode->i_sb,
-					EXT4_FC_REASON_INODE_JOURNAL_DATA, handle);
+					EXT4_FC_REASON_INODE_JOURNAL_DATA,
+					handle);
+		return;
+	}
+
+	if (ext4_fc_is_non_extent_inode(inode)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
 		return;
 	}
 
@@ -642,10 +670,13 @@ void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t star
 	struct __track_range_args args;
 	int ret;
 
-	if (S_ISDIR(inode->i_mode))
+	if (ext4_fc_is_non_extent_inode(inode)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
 		return;
+	}
 
-	if (!ext4_fc_eligible(inode->i_sb))
+	if (S_ISDIR(inode->i_mode))
 		return;
 
 	if (ext4_has_inline_data(inode)) {
@@ -654,6 +685,9 @@ void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t star
 		return;
 	}
 
+	if (!ext4_fc_eligible(inode->i_sb))
+		return;
+
 	args.start = start;
 	args.end = end;
 
@@ -2726,6 +2760,7 @@ static const char * const fc_ineligible_reasons[] = {
 	[EXT4_FC_REASON_MIGRATE] = "Inode format migration",
 	[EXT4_FC_REASON_VERITY] = "fs-verity enable",
 	[EXT4_FC_REASON_MOVE_EXT] = "Move extents",
+	[EXT4_FC_REASON_NON_EXTENT] = "Unsupported non-extent inode format",
 };
 
 int ext4_fc_info_show(struct seq_file *seq, void *v)
diff --git a/fs/ext4/fast_commit.h b/fs/ext4/fast_commit.h
index 2f77a37fb101..2e13c17a4a59 100644
--- a/fs/ext4/fast_commit.h
+++ b/fs/ext4/fast_commit.h
@@ -100,6 +100,7 @@ enum {
 	EXT4_FC_REASON_MIGRATE,
 	EXT4_FC_REASON_VERITY,
 	EXT4_FC_REASON_MOVE_EXT,
+	EXT4_FC_REASON_NON_EXTENT,
 	EXT4_FC_REASON_MAX
 };
 
diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
index 92048da9dae4..0afa482580b7 100644
--- a/include/trace/events/ext4.h
+++ b/include/trace/events/ext4.h
@@ -105,6 +105,7 @@ TRACE_DEFINE_ENUM(EXT4_FC_REASON_ENCRYPTED_FILENAME);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_MIGRATE);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_VERITY);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_MOVE_EXT);
+TRACE_DEFINE_ENUM(EXT4_FC_REASON_NON_EXTENT);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_MAX);
 
 #undef EM
@@ -141,7 +142,8 @@ TRACE_SNAP_ERR
 		{ EXT4_FC_REASON_ENCRYPTED_FILENAME,	"ENCRYPTED_FILENAME"}, \
 		{ EXT4_FC_REASON_MIGRATE,		"MIGRATE"},	\
 		{ EXT4_FC_REASON_VERITY,		"VERITY"},	\
-		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"})
+		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"},		\
+		{ EXT4_FC_REASON_NON_EXTENT,		"NON_EXTENT"})
 
 TRACE_DEFINE_ENUM(CR_POWER2_ALIGNED);
 TRACE_DEFINE_ENUM(CR_GOAL_LEN_FAST);
@@ -2911,7 +2913,7 @@ TRACE_EVENT(ext4_fc_stats,
 	),
 
 	TP_printk("dev %d,%d fc ineligible reasons:\n"
-		  "%s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u"
+		  "%s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, "
 		  "num_commits:%lu, ineligible: %lu, numblks: %lu",
 		  MAJOR(__entry->dev), MINOR(__entry->dev),
 		  FC_REASON_NAME_STAT(EXT4_FC_REASON_XATTR),
@@ -2924,6 +2926,10 @@ TRACE_EVENT(ext4_fc_stats,
 		  FC_REASON_NAME_STAT(EXT4_FC_REASON_FALLOC_RANGE),
 		  FC_REASON_NAME_STAT(EXT4_FC_REASON_INODE_JOURNAL_DATA),
 		  FC_REASON_NAME_STAT(EXT4_FC_REASON_ENCRYPTED_FILENAME),
+		  FC_REASON_NAME_STAT(EXT4_FC_REASON_MIGRATE),
+		  FC_REASON_NAME_STAT(EXT4_FC_REASON_VERITY),
+		  FC_REASON_NAME_STAT(EXT4_FC_REASON_MOVE_EXT),
+		  FC_REASON_NAME_STAT(EXT4_FC_REASON_NON_EXTENT),
 		  __entry->fc_commits, __entry->fc_ineligible_commits,
 		  __entry->fc_numblks)
 );
