Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743942;
	b=L8oKFoUL3HKWTHqH0GC+dZQupN85VLNPkA+khYeJVHmeJqD+BPHC1rKfBhBFhhYdO/01
	 JAK3++ocIAI7px/pf+sW8ckq/yw8D8Hmf90opthcvshp+qsOd3NPkdrBrjaPsK32g1RfN
	 Q0STFlxMviVJU/PZEMSeyyKnGYcmpyMbWRfhk9AQwVPdVr5xYxK9qLIo53xLMwmfvq9bP
	 yM2KPu2q/fkARE1gAEup6V5QliAogpABPKaL1YQEvVN9PiSAtDYuv/8N1mKYujGZtJ/hR
	 bUiuNIIr8qJyLhwmr6rtXNNu6Itwr3LvvSbfmuwoLDKVL3VHfSiJ4FaE1mmlErOB4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743942;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GOgy+gXsV9GbltHhVumFv9kxCVZ8E1pUjkLCwzNTG9I=;
	b=bzsHz5oYBkB0qQbDlMJ2bf6z2DrwJXUh9yBlW4zC3/ehMIqUqd66Fppqn3777I0YyKmN
	 KTTrs0alPCndAOmXbkgT7mawp5u9MBAjR8T1le0HTqdgkSLFZZ4W02AoxlAmAdL1qW0Lt
	 mavwxLjBlDKB9xrSxHNf+Wdi9IeVkZsfYc0r//f04c5uJgITjLNBeCHZ10R8LATXVThGt
	 IRxixBcxXcYM9fZPICiX3eLhljsrceqhJS8jKCjOlCLwJwGRqspzvrhUQHABzNBp/Qm+q
	 FjOKXCHMRE3E8TnNQGAW6+yQQBIXf1WI1+KIhMKp1htbs1YWrLqi/P4Jj28+dTgfGhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wT8nPHZV;
	arc=none smtp.remote-ip=91.218.175.75
Received: from mta0.migadu.com (out-75.mta0.migadu.com [91.218.175.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B99D606A688
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 15:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B99D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wT8nPHZV
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wTnMOHLHQm7Q15BSkc/eLdNI0uGwe+yTmSU47se93A8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796743939; v=1; x=1797348739;
 b=wT8nPHZVzMx4B2hngzv/Jw+UD0/CiYouEcX/Z2jkenotx/Hx7FTtERa+CWjDuYgOUr6U8vv3
 2BIolzveS5sBZ23jYtfH8ZbBYXaS8qyQlqo71CBNXdJOyI5lktKLE3jipTOWDo/n5jtCXtHSNgd
 scPnYqapE/XM0MdUeCVicEhs=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 90940da68e00291a;
	Tue, 08 Dec 2026 15:32:19 +0000
X-Mizu-Trace-ID: 90940da68e00291a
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
Subject: [PATCH v3] ext4: reject fast commits for non-extent inodes
Date: Tue,  8 Dec 2026 15:31:29 +0000
Message-Id: <20261208153129.2989381-1-lingxing.guo@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208031501.1917290-1-lingxing.guo@linux.dev>
References: <20261208031501.1917290-1-lingxing.guo@linux.dev>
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

Fast commit replay assumes extent-based block mappings when replaying
inode and range updates. For inodes using indirect block mappings,
replay may interpret the contents of i_block incorrectly, causing
journal recovery to fail after a successful fsync().

Fast commit tracking must reject unsupported inode formats before
checking global fast commit eligibility. Otherwise, an update in a
newer transaction can be skipped while an older transaction is marked
ineligible. When the older transaction is cleaned up, the ineligible
state may be cleared without covering the newer update.

A directory using inline data can also convert to indirect block
mapping on a filesystem without the extents feature. Check the inode
format before the directory early return, while preserving the
existing handling of extent-based and inline-data directories.

Mark unsupported non-extent inodes as fast commit ineligible in the
inode, range, and create tracking paths, forcing a full JBD2 commit.
The create check also covers newly created inodes without subsequent
inode or range tracking.

Add the NON_EXTENT ineligibility reason and expose all previously
omitted reasons in the fast commit statistics tracepoint. Extend
KUnit coverage for inode formats, create-only operations, and
ineligible transaction cleanup.

On a filesystem created with -O ^extent,^64bit,fast_commit, a
successful fsync() followed by a forced QEMU power loss caused
journal recovery to fail on the unpatched kernel. With the fix,
forced-crash recovery passed for the 8292-byte non-extent file,
inline-to-indirect directory, indirect parent directory, and
extent-based file. All 13 ext4_fast_commit_test KUnit cases passed.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>
---
Changes since v2:
- Check directory inode formats before the directory early return so an
  inline-to-indirect conversion is forced to a full commit while extent
  and inline directories keep their existing behavior.
- Initialize directory mocks as extent inodes and add coverage for
  inline state cleanup, create-only non-extent inodes, and older-TID
  cleanup preserving a newer ineligible transaction.
- Correct inline-data state setup in the existing range tracking test and
  complete the fast commit reason tracepoint.

Testing:
- KUnit: ext4_fast_commit_test, 13/13 passed.
- QEMU forced termination and recovery with commit=600,data=ordered:
  baseline 8292-byte non-extent file, inline-to-indirect directory,
  indirect parent directory, and extent file all passed.

 fs/ext4/fast_commit-test.c  | 87 ++++++++++++++++++++++++++++++++++++-
 fs/ext4/fast_commit.c       | 43 ++++++++++++++++--
 fs/ext4/fast_commit.h       |  1 +
 include/trace/events/ext4.h | 10 ++++-
 4 files changed, 134 insertions(+), 7 deletions(-)

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 07cb9c043cd2..842ca3f71eac 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -302,7 +302,7 @@ static void init_mock_inode_slot(struct fc_test_ctx *ctx,
 	raw_inode->i_mode = cpu_to_le16(mode);
 	raw_inode->i_links_count = cpu_to_le16(inode->i_nlink);
 	raw_inode->i_extra_isize = cpu_to_le16(TEST_EXTRA_ISIZE);
-	if (S_ISREG(mode)) {
+	if (S_ISREG(mode) || S_ISDIR(mode)) {
 		ext4_set_inode_flag(inode, EXT4_INODE_EXTENTS);
 		ext4_ext_tree_init(NULL, inode);
 		raw_inode->i_flags = cpu_to_le32(EXT4_EXTENTS_FL);
@@ -1288,6 +1288,7 @@ static void test_fc_track_inode_and_range(struct kunit *test)
 	sbi->s_fc_ineligible_tid = 0;
 
 	/* 3) Inline data inode marks fs ineligible on track_range */
+	ext4_clear_inode_flag(file1, EXT4_INODE_EXTENTS);
 	ext4_set_inode_flag(file1, EXT4_INODE_INLINE_DATA);
 	ext4_set_inode_state(file1, EXT4_STATE_MAY_INLINE_DATA);
 	ei1->i_inline_off = 164;
@@ -1300,6 +1301,7 @@ static void test_fc_track_inode_and_range(struct kunit *test)
 	ext4_clear_inode_flag(file1, EXT4_INODE_INLINE_DATA);
 	ext4_clear_inode_state(file1, EXT4_STATE_MAY_INLINE_DATA);
 	ei1->i_inline_off = 0;
+	ext4_set_inode_flag(file1, EXT4_INODE_EXTENTS);
 	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
 	sbi->s_fc_ineligible_tid = 0;
 
@@ -1377,6 +1379,87 @@ static void test_fc_track_inode_and_range(struct kunit *test)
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
 /* =========================================================================
  * 4. Dentry Update Tracking and Inode Deletion (ext4_fc_del)
  * =========================================================================
@@ -2692,6 +2775,8 @@ static struct kunit_case fast_commit_test_cases[] = {
 	KUNIT_CASE(test_fc_init_and_eligibility),
 	KUNIT_CASE(test_fc_mark_ineligible),
 	KUNIT_CASE(test_fc_track_inode_and_range),
+	KUNIT_CASE(test_fc_non_extent_directory),
+	KUNIT_CASE(test_fc_non_extent_create),
 	KUNIT_CASE(test_fc_track_dentry_and_del),
 	KUNIT_CASE(test_fc_reserve_space_and_tlv_writing),
 	KUNIT_CASE(test_fc_snapshot_inode_and_ranges),
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f..c8f67e522e09 100644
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
@@ -556,6 +566,12 @@ void ext4_fc_track_create(handle_t *handle, struct dentry *dentry)
 {
 	struct inode *inode = d_inode(dentry);
 
+	if (ext4_fc_is_non_extent_inode(inode)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
+		return;
+	}
+
 	if (ext4_fc_eligible(inode->i_sb))
 		__ext4_fc_track_create(handle, inode, dentry);
 }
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
-- 
2.34.1

