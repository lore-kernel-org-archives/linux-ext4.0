Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843829;
	b=3AvWnA3tDtYsqZA+M2Kq5LcyttN2/wrFBlUIiDhSxCsz6te3UKr3BfqhMCEqSyIQQQRL
	 gWakRm2Zynm15w0Py75fBiXsIHzKl7VLcILrAjFn5IAAnYIf4aLkMud+CjMcmaoHZrDU0
	 vw9RtqJGBWMgw0ogLX1qvt4AfYGtW1CbREZpcyIvVCQknQNC8TjahGXHOhWmoOODtXgjA
	 O8GhFyBW8AfoYclK1UIFPbgAvpDkipRNJcAHqbzkB0isxJZVPM2ttoS3X3epnamDW1xeY
	 XJtudJUFGwQ50woAoxckywU7dJqf79C1mzs/FLi/Tz4OlWzWmoxkBTJcPPOYj13XwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843829;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n7UxhHK2keAjoWoKc93w/Q9SC90ynSfTGrNw2frQqBg=;
	b=5aqFxO2f/ffMP9nc4RFcAfVWfcxF0Vhwd5zv5GHT4RD/UZXu9/b8wSnO9xkreCTO4tcb
	 aoib2Y64UPX/6F48GA7EsBfwY+8aQw4WpzJP6FyI7ZXKwAdPeew6W0ldG+HN7njhJ04Xz
	 LI+RVJJHDh/jGZ64++vNSG3CQjEIq1omCh8nChXSVN72TgnKbOSFNZnclOfmSJMVt089F
	 yscFZ1wyqMgEmkxSLU+/FGCY7cPlVDZRw9jDnjQzXHUwAymN7uqEP2ZU4j2VKqYo0uoHZ
	 1Sa7OuvKwXLsw9J2vQcAuDrQCPMGXf9xm4w1FQ86uaScmOSuyIdTfrGTlyRYd7/Ucew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JPjwVcDN;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A197606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 09:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A197606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JPjwVcDN
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qB3LbJPRPfp1+XcQ9mVsIRG3FsYVb8CGBhoW0MEUrMM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797843826; v=1; x=1798448626;
 b=JPjwVcDNnz7Tc06RCGsku6j62M8dYCoIXAn7a0U1tz9gQdFACcdNecjp6A5kcXs2+0D4Prf2
 aTWwmLtlvHwFIOer4nnxDlEj/gPCxFpczQ3KLRXqn8bll48lrfH4WfjfGQHLXOyskEyhgf41hfV
 CiYn90sHs/ZW+vTduvvZLWew=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a58c27b4a126f4c9;
	Mon, 21 Dec 2026 09:03:46 +0000
X-Mizu-Trace-ID: a58c27b4a126f4c9
X-Migadu-Flow: FLOW_OUT
From: Lingxing Guo <lingxing.guo@linux.dev>
To: "Theodore Ts'o" <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Harshad Shirwadkar <harshadshirwadkar@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Lingxing Guo <lingxing.guo@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v6] ext4: reject fast commits for non-extent inodes
Date: Mon, 21 Dec 2026 09:03:35 +0000
Message-Id: <20261221090335.1467049-1-lingxing.guo@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209070814.4177524-1-lingxing.guo@linux.dev>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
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

On a filesystem with fast commits enabled but without extents, journal
recovery can fail after a successful fsync(). Fast commit replay can
interpret indirect block pointers in i_block as an extent tree.

Even a metadata-only update can trigger this. Replaying an INODE
record for a non-inline inode calls ext4_ext_replay_set_iblocks()
to recompute i_blocks by walking the extent tree. This happens even
when there is no ADD_RANGE record.

Require a full JBD2 commit for inodes that use neither extents nor
inline data. Check the format in the inode, range and create tracking
paths before testing global fast commit eligibility. This allows a
newer transaction to advance s_fc_ineligible_tid while an older one
is still ineligible.

Check directories before skipping inode and range tracking. A new
directory can be inline when queued for CREAT and switch to indirect
blocks before the snapshot. Fast commit writes an INODE record for
the new directory before CREAT even if it is off the inode queue.

Check the inode passed to __ext4_fc_track_create() directly. During
RENAME_WHITEOUT the old dentry still refers to the file being renamed,
while the inode passed to the helper is the whiteout.

For mapped overwrites, use the JBD2 commit sequence to decide whether
datasync is needed if the inode lacks extents or fast commit is
ineligible. An empty fast commit list cannot establish that the
metadata is durable in either case.

Reject ADD_RANGE and DEL_RANGE records with -EFSCORRUPTED if the
target inode lacks EXT4_INODE_EXTENTS. ext4_fc_replay_add_range()
updates the extent tree directly and ext4_fc_replay_del_range() calls
ext4_ext_remove_space(). Both require extent-based mappings even
though inline data is supported for INODE records.

Report the NON_EXTENT reason and the missing counters in the fast
commit statistics tracepoint. Add KUnit coverage for tracking, range
replay and iomap datasync decisions.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>
---
Changes since v5:
- Rename ext4_fc_is_non_extent_inode() to
  ext4_fc_inode_format_supported().
- Check EXT4_INODE_EXTENTS when replaying ADD_RANGE and DEL_RANGE
  records and return -EFSCORRUPTED for non-extent inodes.
- Add a KUnit regression test for replaying range records on
  non-extent inodes.
- Explain why replaying an INODE record alone can require
  extent-based block mappings.

Testing:
- x86_64 QEMU KUnit: ext4_fast_commit_test (15/15) and
  ext4_inode_test (42/42).
- test_fc_replay_non_extent_ranges fails on v5 and passes on v6.

 fs/ext4/fast_commit-test.c  | 154 +++++++++++++++++++++++++++++++++++-
 fs/ext4/fast_commit.c       |  61 ++++++++++++--
 fs/ext4/fast_commit.h       |   1 +
 fs/ext4/inode-test.c        |  55 +++++++++++++
 fs/ext4/inode.c             |  13 ++-
 include/trace/events/ext4.h |  10 ++-
 6 files changed, 280 insertions(+), 14 deletions(-)

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 07cb9c043cd2..7c79d7322757 100644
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
@@ -2458,6 +2567,45 @@ static void test_fc_replay_inode_and_dentries(struct kunit *test)
  * =========================================================================
  */
 
+static void test_fc_replay_non_extent_ranges(struct kunit *test)
+{
+	struct fc_test_ctx *ctx = test->priv;
+	struct ext4_sb_info *sbi = ctx->sbi;
+	struct ext4_fc_replay_state *state = &sbi->s_fc_replay_state;
+	struct inode *inode = get_mock_inode(ctx, TEST_FILE1_INO);
+	struct ext4_fc_add_range add = { .fc_ino = cpu_to_le32(TEST_FILE1_INO) };
+	struct ext4_fc_del_range del = {
+		.fc_ino = cpu_to_le32(TEST_FILE1_INO),
+		.fc_len = cpu_to_le32(1),
+	};
+	struct ext4_extent *ex = (struct ext4_extent *)add.fc_ex;
+	u32 crc = 0;
+
+	ext4_clear_inode_flag(inode, EXT4_INODE_EXTENTS);
+	sync_inode_to_raw(find_slot(ctx, inode));
+
+	/* Reject both tags before recording the inode or looking up blocks. */
+	ctx->fail_map_blocks = -EIO;
+	ex->ee_len = cpu_to_le16(1);
+	ext4_ext_store_pblock(ex, 300);
+	KUNIT_ASSERT_TRUE(test, ext4_fc_add_tlv_test(ctx->sb, EXT4_FC_TAG_ADD_RANGE,
+						    sizeof(add), (u8 *)&add, &crc));
+	state->fc_replay_num_tags = 1;
+	KUNIT_EXPECT_EQ(test, ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
+						  PASS_REPLAY, 0, 10),
+			-EFSCORRUPTED);
+	KUNIT_EXPECT_EQ(test, state->fc_modified_inodes_used, 0);
+
+	sbi->s_fc_bytes = 0;
+	KUNIT_ASSERT_TRUE(test, ext4_fc_add_tlv_test(ctx->sb, EXT4_FC_TAG_DEL_RANGE,
+						    sizeof(del), (u8 *)&del, &crc));
+	state->fc_replay_num_tags = 1;
+	KUNIT_EXPECT_EQ(test, ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
+						  PASS_REPLAY, 0, 10),
+			-EFSCORRUPTED);
+	KUNIT_EXPECT_EQ(test, state->fc_modified_inodes_used, 0);
+}
+
 static void test_fc_replay_ranges_and_end_to_end(struct kunit *test)
 {
 	struct fc_test_ctx *ctx = test->priv;
@@ -2692,6 +2840,9 @@ static struct kunit_case fast_commit_test_cases[] = {
 	KUNIT_CASE(test_fc_init_and_eligibility),
 	KUNIT_CASE(test_fc_mark_ineligible),
 	KUNIT_CASE(test_fc_track_inode_and_range),
+	KUNIT_CASE(test_fc_non_extent_directory),
+	KUNIT_CASE(test_fc_non_extent_create),
+	KUNIT_CASE(test_fc_whiteout_create),
 	KUNIT_CASE(test_fc_track_dentry_and_del),
 	KUNIT_CASE(test_fc_reserve_space_and_tlv_writing),
 	KUNIT_CASE(test_fc_snapshot_inode_and_ranges),
@@ -2699,6 +2850,7 @@ static struct kunit_case fast_commit_test_cases[] = {
 	KUNIT_CASE(test_fc_commit_paths),
 	KUNIT_CASE(test_fc_replay_regions_and_scan),
 	KUNIT_CASE(test_fc_replay_inode_and_dentries),
+	KUNIT_CASE(test_fc_replay_non_extent_ranges),
 	KUNIT_CASE(test_fc_replay_ranges_and_end_to_end),
 	{}
 };
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f..e1152fc3c0e3 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -235,6 +235,16 @@ static bool ext4_fc_eligible(struct super_block *sb)
 		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
 }
 
+/*
+ * Fast commit replay requires extent-based block mappings, except for
+ * inline-data inodes, which have dedicated replay handling.
+ */
+static bool ext4_fc_inode_format_supported(struct inode *inode)
+{
+	return ext4_has_inline_data(inode) ||
+	       ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS);
+}
+
 /*
  * Wait for an inode fast-commit state bit to clear while dropping the
  * fast-commit lock around schedule().
@@ -544,6 +554,15 @@ void __ext4_fc_track_create(handle_t *handle, struct inode *inode,
 	struct __track_dentry_update_args args;
 	int ret;
 
+	if (!ext4_fc_inode_format_supported(inode)) {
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
+		if (!ext4_fc_inode_format_supported(inode))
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
+	if (!ext4_fc_inode_format_supported(inode)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
 		return;
 	}
 
@@ -642,10 +670,13 @@ void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t star
 	struct __track_range_args args;
 	int ret;
 
-	if (S_ISDIR(inode->i_mode))
+	if (!ext4_fc_inode_format_supported(inode)) {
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
 
@@ -2176,6 +2210,11 @@ static int ext4_fc_replay_add_range(struct super_block *sb, u8 *val)
 		return 0;
 	}
 
+	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)) {
+		ret = -EFSCORRUPTED;
+		goto out;
+	}
+
 	ret = ext4_fc_record_modified_inode(sb, inode->i_ino);
 	if (ret)
 		goto out;
@@ -2299,6 +2338,11 @@ ext4_fc_replay_del_range(struct super_block *sb, u8 *val)
 		return 0;
 	}
 
+	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)) {
+		ret = -EFSCORRUPTED;
+		goto out;
+	}
+
 	ret = ext4_fc_record_modified_inode(sb, inode->i_ino);
 	if (ret)
 		goto out;
@@ -2726,6 +2770,7 @@ static const char * const fc_ineligible_reasons[] = {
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
 
diff --git a/fs/ext4/inode-test.c b/fs/ext4/inode-test.c
index 529cab24db48..4fd214014a60 100644
--- a/fs/ext4/inode-test.c
+++ b/fs/ext4/inode-test.c
@@ -2899,6 +2899,60 @@ static void inode_test_get_block_bread_and_walk_buffers(struct kunit *test)
  * -------------------------------------------------------------------------
  */
 
+static void inode_test_fc_iomap_datasync(struct kunit *test)
+{
+	static const struct {
+		bool extents;
+		bool ineligible;
+		tid_t committed;
+		bool dirty;
+	} cases[] = {
+		/* i_datasync_tid is 11 and the inode is off the FC list. */
+		{ true,  false, 10, false },
+		{ true,  true,  10, true  },
+		{ false, true,  10, true  },
+		{ false, false, 10, true  },
+		{ false, true,  11, false },
+	};
+	struct inode_test_ctx *ctx = inode_test_setup(test);
+	struct inode *inode = &ctx->ei.vfs_inode;
+	struct iomap iomap = {}, srcmap = {};
+	unsigned int flags = IOMAP_WRITE | IOMAP_DIRECT;
+	journal_t *journal;
+	int i, err;
+
+	journal = kunit_kzalloc(test, sizeof(*journal), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, journal);
+	set_opt2(ctx->sb, JOURNAL_FAST_COMMIT);
+	i_size_write(inode, 4096);
+	ctx->ei.i_disksize = 4096;
+	down_write(&ctx->ei.i_data_sem);
+	ext4_es_insert_extent(inode, 0, 1, INODE_TEST_DATA_BLK0,
+			      EXTENT_STATUS_WRITTEN, 0);
+	up_write(&ctx->ei.i_data_sem);
+	ctx->sbi.s_journal = journal;
+	ctx->ei.i_datasync_tid = 11;
+	KUNIT_ASSERT_TRUE(test, list_empty(&ctx->ei.i_fc_list));
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		if (cases[i].extents)
+			ext4_set_inode_flag(inode, EXT4_INODE_EXTENTS);
+		else
+			ext4_clear_inode_flag(inode, EXT4_INODE_EXTENTS);
+		if (cases[i].ineligible)
+			ext4_set_mount_flag(ctx->sb, EXT4_MF_FC_INELIGIBLE);
+		else
+			ext4_clear_mount_flag(ctx->sb, EXT4_MF_FC_INELIGIBLE);
+		journal->j_commit_sequence = cases[i].committed;
+
+		err = ext4_iomap_begin(inode, 0, 4096, flags, &iomap, &srcmap);
+		KUNIT_ASSERT_EQ(test, err, 0);
+		KUNIT_EXPECT_EQ(test, iomap.type, (u16)IOMAP_MAPPED);
+		KUNIT_EXPECT_EQ_MSG(test, !!(iomap.flags & IOMAP_F_DIRTY),
+				    cases[i].dirty, "case %d", i);
+	}
+	ctx->sbi.s_journal = NULL;
+}
+
 static void inode_test_iomap_and_atomic_writes(struct kunit *test)
 {
 	struct inode_test_ctx *ctx = inode_test_setup(test);
@@ -3762,6 +3816,7 @@ static struct kunit_case ext4_inode_test_cases[] = {
 	KUNIT_CASE(inode_test_da_bigalloc_clusters),
 	KUNIT_CASE(inode_test_map_blocks_paths),
 	KUNIT_CASE(inode_test_get_block_bread_and_walk_buffers),
+	KUNIT_CASE(inode_test_fc_iomap_datasync),
 	KUNIT_CASE(inode_test_iomap_and_atomic_writes),
 	KUNIT_CASE(inode_test_trans_credits_and_disksize),
 	KUNIT_CASE(inode_test_zero_partial_and_eof),
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..6fe96724167d 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -3684,9 +3684,16 @@ static bool ext4_inode_datasync_dirty(struct inode *inode)
 		if (jbd2_transaction_committed(journal,
 			EXT4_I(inode)->i_datasync_tid))
 			return false;
-		if (test_opt2(inode->i_sb, JOURNAL_FAST_COMMIT))
-			return !list_empty(&EXT4_I(inode)->i_fc_list);
-		return true;
+		/*
+		 * Indirect mappings are never fast committed. Other inodes
+		 * can also skip FC tracking while the filesystem is ineligible.
+		 * Neither case can use an empty FC list as proof of durability.
+		 */
+		if (!test_opt2(inode->i_sb, JOURNAL_FAST_COMMIT) ||
+		    !ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS) ||
+		    ext4_test_mount_flag(inode->i_sb, EXT4_MF_FC_INELIGIBLE))
+			return true;
+		return !list_empty(&EXT4_I(inode)->i_fc_list);
 	}
 
 	mmb = ext4_i_metadata_bhs(inode);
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
-- 
2.34.1

