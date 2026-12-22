Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910680;
	b=C/6/9svY+ER67zRTy0JmJt1TbEUjlJmjqcdVVFIcb+PKf9gYeN1WzCM8MVWqV88jIjKr
	 t1ApBssxAtGNmNZnrSnFV9ntLVu8zKFAZH8owJSydRbw13gUara4kbjPJcIjJowYaI4M4
	 i1nLnWClS6IaZDSwoQxkyO0u11qFTELBEvFYK9HxJZ5taXp+jBIPvGL8M9xztxp7UEJZ1
	 /mrIiat6n4K1BP6oEFJVLzHgpJUXbmIBacDjsUx1m4I8bFwTTvxxSqKiEtS+pm3Wgnb3O
	 bcg8gjoJGxjONDY9QsllmHb/y+NhQNB+63IJsvHRgHCreX9xQ2cZ3K7zdpGN3jLGQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910680;
	h=DMARC-Filter:DKIM-Signature:To:Subject:X-Original-From:Date:
	 In-Reply-To:X-Lms-Return-Path:References:Cc:Message-Id:Content-Type:
	 From:Mime-Version:Content-Transfer-Encoding;
	bh=vzwMQhFPWZUJLLx2a1z1onT2ohqNc1nw90wPBhpFqNw=;
	b=wVBKkNp0/nw7sdfjIOr1ZMAQAkdlKkYiF1vKb0bJNKte52BknbC5bCkyZiim7jn2jiQ8
	 qmwbx8ey2kT6Xn7m2cMmDn27tVAUIRR/Hr4Jvv9UteigV/xo2z8W9FzjHNtcoTcRzGbuF
	 wgw7pU30+3IRQ6wt1oOS8clGdpvazdASxXrVhq362j6j7uRKq5dYO1ElkEdgTpTPXnB99
	 LCVgnJ8LMvPHqAxOhE/pLbsoloUA2UOkBe/wd+fuIlEJnivqBdbXniIKw76nAI7jOKflT
	 Nqd4FhLoC0C5LJXNJMuc9PfugHC/DAF3GB/9k3A2aW+eik49GG8HDDRXX2o/OebATJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qr27YlpP;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0939606A333
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0939606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qr27YlpP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797910674; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=vzwMQhFPWZUJLLx2a1z1onT2ohqNc1nw90wPBhpFqNw=;
 b=qr27YlpPEo2a7defUXOzNVwORpP2u+jcLtrth/qxXFenHjF7x8nXvoFgxSLRqZ3Dci0nHO
 sods4goi4fwEczUITcX6H53fBJdOODM/cBX9fxtcegoEco2SHgfxlVh4+BeWCmCZcUwGVk
 ekod7BRqLmlhbBxxRfSSS8ZwPAax1K4WVTnFdy40CT8Tc6fyB/83S7D/dDZfesBwD25ODi
 gK7gLKcb6ANXKY/y7+RqIvABDs71JXHF1Ok/bfcbq17+RlGqhcxVG3OTucwysf8ckvkMmA
 Ttf3/tSoO0XLWfK3lIG2/jb+nfYTYtpe9rjduuqR/H2zWc30pmEBWS21qdcIug==
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>
Subject: [PATCH v4 3/4] jbd2, ext4: track fast commit ineligibility on jbd2 transactions
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
Date: Tue, 22 Dec 2026 11:37:09 +0800
In-Reply-To: <20261222113706.1478467-1-maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b29f090+41b96d+vger.kernel.org+maxing.lan@bytedance.com>
References: <20261222113706.1478467-1-maxing.lan@bytedance.com>
Cc: "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Message-Id: <20261222113706.1478467-4-maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
From: "Xing Ma" <maxing.lan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit

Storing fast commit ineligibility on the superblock causes two races:
an ineligible committing transaction suppresses tracking for a newer
transaction, and cleanup clears the flag before a fallback full commit
completes, leaving untracked updates eligible for fast commit.

Move fast commit ineligibility onto jbd2's transaction_t and never
clear it during a transaction's lifetime:

- Mark the handle's transaction via jbd2_fc_mark_ineligible() and carry
  h_fc_ineligible across handle restarts and reserved-handle attachment;
  place t_fc_ineligible with transaction_t's read-mostly tail fields.
- For handleless or detached-handle callers, mark j_running_transaction
  under j_state_lock or set JBD2_FAST_COMMIT_INELIGIBLE_NEXT so the next
  transaction starts ineligible; clear JBD2_FAST_COMMIT_INELIGIBLE_NEXT
  in jbd2_journal_flush() once the journal is emptied and JBD2_FLUSHED
  is set.
- Convert fc_ineligible_reason_count[] to atomic_t to avoid racy
  concurrent increments outside s_fc_lock.
- Tag dentry updates with fcd_tid so full-commit cleanup drops stale
  staging dentry and inode updates already covered by the committed tid
  before splicing newer staging updates into FC_Q_MAIN.
- In ext4_fc_snapshot_inodes(), recheck jbd2_fc_journal_ineligible()
  under s_fc_lock before pinning main and create-only inodes with
  EXT4_STATE_FC_COMMITTING in one pass (falling back with -EAGAIN if a
  CREAT entry's inode is on FC_Q_STAGING and missed ordered data flush),
  and route linked-inode eviction through __ext4_clear_inode(inode,
  true) -> ext4_fc_del_evict() under a single s_fc_lock acquisition.
- Mark resize, migrate, and xattr handles (including inode-body EA inode
  references and i_extra_isize EA expansion) before mutations or credit
  extensions can restart them onto a new transaction, while preserving
  the pre-flush ioctl fallback when a resize returns before starting a
  handle.

Adapt existing KUnit tests to the transaction-owned state; new race
coverage follows in the next patch.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/ext4.h              |   6 +-
 fs/ext4/fast_commit-test.c  | 138 +++++++++++--------------
 fs/ext4/fast_commit.c       | 198 +++++++++++++++++++++++-------------
 fs/ext4/fast_commit.h       |   3 +-
 fs/ext4/inode.c             |   5 +-
 fs/ext4/ioctl.c             |  15 ++-
 fs/ext4/migrate.c           |   1 +
 fs/ext4/namei.c             |   4 +-
 fs/ext4/resize.c            |   5 +
 fs/ext4/super.c             |  14 ++-
 fs/ext4/xattr.c             |  48 ++++++---
 fs/jbd2/journal.c           |  51 ++++++++++
 fs/jbd2/transaction.c       |  10 ++
 include/linux/jbd2.h        |  22 ++++
 include/trace/events/ext4.h |  10 +-
 15 files changed, 344 insertions(+), 186 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index 27728802159c6..03aa3ee2d910d 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -1882,7 +1882,6 @@ struct ext4_sb_info {
 	struct buffer_head *s_fc_bh;
 	struct ext4_fc_stats s_fc_stats;
 	struct ext4_fc_snap_stats s_fc_snap_stats;
-	tid_t s_fc_ineligible_tid;
 #ifdef CONFIG_EXT4_DEBUG
 	int s_fc_debug_max_replay;
 #endif
@@ -1975,7 +1974,6 @@ static inline int ext4_get_resgid(struct ext4_super_block *es)
  */
 enum {
 	EXT4_MF_MNTDIR_SAMPLED,
-	EXT4_MF_FC_INELIGIBLE,	/* Fast commit ineligible */
 	EXT4_MF_JOURNAL_DESTROY	/* Journal is in process of destroying */
 };
 
@@ -3140,6 +3138,7 @@ void ext4_fc_init(struct super_block *sb, journal_t *journal);
 void ext4_fc_init_inode(struct inode *inode);
 void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t start,
 			 ext4_lblk_t end);
+bool ext4_fc_handle_eligible(struct super_block *sb, handle_t *handle);
 void __ext4_fc_track_unlink(handle_t *handle, struct inode *inode,
 	struct dentry *dentry);
 void __ext4_fc_track_link(handle_t *handle, struct inode *inode,
@@ -3153,6 +3152,7 @@ void ext4_fc_track_create(handle_t *handle, struct dentry *dentry);
 void ext4_fc_track_inode(handle_t *handle, struct inode *inode);
 void ext4_fc_mark_ineligible(struct super_block *sb, int reason, handle_t *handle);
 void ext4_fc_del(struct inode *inode);
+void ext4_fc_del_evict(struct inode *inode);
 bool ext4_fc_replay_check_excluded(struct super_block *sb, ext4_fsblk_t block);
 void ext4_fc_replay_cleanup(struct super_block *sb);
 int ext4_fc_commit(journal_t *journal, tid_t commit_tid);
@@ -3164,7 +3164,6 @@ int ext4_fc_record_regions(struct super_block *sb, int ino,
 #if IS_ENABLED(CONFIG_EXT4_KUNIT_TESTS)
 void ext4_fc_set_snap_err_test(int *snap_err, int err);
 bool ext4_fc_disabled_test(struct super_block *sb);
-bool ext4_fc_eligible_test(struct super_block *sb);
 void ext4_fc_snap_stats_update_max_test(atomic64_t *stat, u64 value);
 void ext4_fc_wake_inode_state_test(struct inode *inode, int bit);
 u8 *ext4_fc_reserve_space_test(struct super_block *sb, int len, u32 *crc);
@@ -3284,6 +3283,7 @@ extern u32  ext4_dio_alignment(struct inode *inode);
 extern int  ext4_getattr(const struct mnt_idmap *, const struct path *,
 			 struct kstat *, u32, unsigned int);
 extern void ext4_evict_inode(struct inode *);
+void __ext4_clear_inode(struct inode *inode, bool mark_fc_ineligible);
 extern void ext4_clear_inode(struct inode *);
 extern int  ext4_file_getattr(const struct mnt_idmap *, const struct path *,
 			      struct kstat *, u32, unsigned int);
diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 57e93c1887fa6..f1ae2bde37ee7 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -1147,23 +1147,23 @@ static void test_fc_init_and_eligibility(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, list_empty(&ei->i_fc_dilist));
 	KUNIT_EXPECT_NULL(test, ei->i_fc_snap);
 
-	/* 3) ext4_fc_disabled and ext4_fc_eligible transitions */
+	/* 3) ext4_fc_disabled and ext4_fc_handle_eligible transitions */
 	KUNIT_EXPECT_FALSE(test, ext4_fc_disabled_test(sb));
-	KUNIT_EXPECT_TRUE(test, ext4_fc_eligible_test(sb));
+	KUNIT_EXPECT_TRUE(test, ext4_fc_handle_eligible(sb, &ctx->handle));
 
 	ctx->sbi->s_mount_state |= EXT4_FC_REPLAY;
 	KUNIT_EXPECT_TRUE(test, ext4_fc_disabled_test(sb));
-	KUNIT_EXPECT_FALSE(test, ext4_fc_eligible_test(sb));
+	KUNIT_EXPECT_FALSE(test, ext4_fc_handle_eligible(sb, &ctx->handle));
 	ctx->sbi->s_mount_state &= ~EXT4_FC_REPLAY;
 
-	ext4_set_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
+	ctx->running_txn.t_fc_ineligible = true;
 	KUNIT_EXPECT_FALSE(test, ext4_fc_disabled_test(sb));
-	KUNIT_EXPECT_FALSE(test, ext4_fc_eligible_test(sb));
-	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
+	KUNIT_EXPECT_FALSE(test, ext4_fc_handle_eligible(sb, &ctx->handle));
+	ctx->running_txn.t_fc_ineligible = false;
 
 	clear_opt2(sb, JOURNAL_FAST_COMMIT);
 	KUNIT_EXPECT_TRUE(test, ext4_fc_disabled_test(sb));
-	KUNIT_EXPECT_FALSE(test, ext4_fc_eligible_test(sb));
+	KUNIT_EXPECT_FALSE(test, ext4_fc_handle_eligible(sb, &ctx->handle));
 	set_opt2(sb, JOURNAL_FAST_COMMIT);
 
 	/* 4) ext4_fc_set_snap_err preserves first error */
@@ -1186,6 +1186,11 @@ static void test_fc_init_and_eligibility(struct kunit *test)
  * =========================================================================
  */
 
+static int fc_reason_count(struct ext4_sb_info *sbi, int reason)
+{
+	return atomic_read(&sbi->s_fc_stats.fc_ineligible_reason_count[reason]);
+}
+
 static void test_fc_mark_ineligible(struct kunit *test)
 {
 	struct fc_test_ctx *ctx = test->priv;
@@ -1195,61 +1200,43 @@ static void test_fc_mark_ineligible(struct kunit *test)
 	/* 1) No-op when fast commit is disabled */
 	clear_opt2(sb, JOURNAL_FAST_COMMIT);
 	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR, &ctx->handle);
-	KUNIT_EXPECT_FALSE(test,
-			   ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_FALSE(test, ctx->running_txn.t_fc_ineligible);
 	KUNIT_EXPECT_EQ(test,
-			sbi->s_fc_stats.fc_ineligible_reason_count[EXT4_FC_REASON_XATTR],
-			0U);
+			fc_reason_count(sbi, EXT4_FC_REASON_XATTR),
+			0);
 	set_opt2(sb, JOURNAL_FAST_COMMIT);
 
-	/* 2) Valid handle records t_tid and sets EXT4_MF_FC_INELIGIBLE */
+	/* 2) Valid handle marks its transaction ineligible */
 	ctx->running_txn.t_tid = 10;
 	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR, &ctx->handle);
-	KUNIT_EXPECT_TRUE(test,
-			  ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
-	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 10U);
-	KUNIT_EXPECT_EQ(test,
-			sbi->s_fc_stats.fc_ineligible_reason_count[EXT4_FC_REASON_XATTR],
-			1U);
-
-	/* 3) Higher TID advances s_fc_ineligible_tid; lower TID does not */
-	ctx->running_txn.t_tid = 15;
-	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE, &ctx->handle);
-	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 15U);
+	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
 	KUNIT_EXPECT_EQ(test,
-			sbi->s_fc_stats.fc_ineligible_reason_count[EXT4_FC_REASON_RESIZE],
-			1U);
+			fc_reason_count(sbi, EXT4_FC_REASON_XATTR),
+			1);
 
-	ctx->running_txn.t_tid = 12;
-	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE, &ctx->handle);
-	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 15U);
-	KUNIT_EXPECT_EQ(test,
-			sbi->s_fc_stats.fc_ineligible_reason_count[EXT4_FC_REASON_RESIZE],
-			2U);
-
-	/* 4) NULL handle uses journal->j_running_transaction when present */
-	ctx->running_txn.t_tid = 20;
+	/* 3) NULL handle marks the running transaction when present */
+	ctx->running_txn.t_fc_ineligible = false;
 	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_NOMEM, NULL);
-	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 20U);
+	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
 	KUNIT_EXPECT_EQ(test,
-			sbi->s_fc_stats.fc_ineligible_reason_count[EXT4_FC_REASON_NOMEM],
-			1U);
+			fc_reason_count(sbi, EXT4_FC_REASON_NOMEM),
+			1);
 
-	/* 5) NULL handle with no running transaction sets flag without tid update */
-	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
-	sbi->s_fc_ineligible_tid = 0;
+	/* 4) No running transaction leaves ineligibility for the next one */
 	ctx->journal.j_running_transaction = NULL;
 	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RENAME_DIR, NULL);
 	KUNIT_EXPECT_TRUE(test,
-			  ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
-	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 0U);
+			  (ctx->journal.j_flags &
+			   JBD2_FAST_COMMIT_INELIGIBLE_NEXT) != 0);
 	KUNIT_EXPECT_EQ(test,
-			sbi->s_fc_stats.fc_ineligible_reason_count[EXT4_FC_REASON_RENAME_DIR],
-			1U);
+			fc_reason_count(sbi, EXT4_FC_REASON_RENAME_DIR),
+			1);
 
+	ctx->journal.j_flags &= ~JBD2_FAST_COMMIT_INELIGIBLE_NEXT;
 	ctx->journal.j_running_transaction = &ctx->running_txn;
 	ctx->running_txn.t_tid = 10;
-	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
+	ctx->running_txn.t_fc_ineligible = false;
+	ctx->handle.h_fc_ineligible = 0;
 }
 
 /* =========================================================================
@@ -1260,7 +1247,6 @@ static void test_fc_mark_ineligible(struct kunit *test)
 static void test_fc_track_inode_and_range(struct kunit *test)
 {
 	struct fc_test_ctx *ctx = test->priv;
-	struct super_block *sb = ctx->sb;
 	struct ext4_sb_info *sbi = ctx->sbi;
 	struct inode *dir = get_mock_inode(ctx, TEST_DIR_INO);
 	struct inode *file1 = get_mock_inode(ctx, TEST_FILE1_INO);
@@ -1273,34 +1259,32 @@ static void test_fc_track_inode_and_range(struct kunit *test)
 	ext4_fc_track_range(&ctx->handle, dir, 0, 5);
 	KUNIT_EXPECT_TRUE(test, list_empty(&EXT4_I(dir)->i_fc_list));
 
-	/* 2) Data journalling inode marks fs ineligible */
+	/* 2) Data journalling inode marks transaction ineligible */
 	ctx->journal_mode = EXT4_INODE_JOURNAL_DATA_MODE;
 	ext4_fc_track_inode(&ctx->handle, file1);
-	KUNIT_EXPECT_TRUE(test,
-			  ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
 	KUNIT_EXPECT_EQ(test,
-			sbi->s_fc_stats.fc_ineligible_reason_count[EXT4_FC_REASON_INODE_JOURNAL_DATA],
-			1U);
+			fc_reason_count(sbi, EXT4_FC_REASON_INODE_JOURNAL_DATA),
+			1);
 	KUNIT_EXPECT_TRUE(test, list_empty(&ei1->i_fc_list));
 	ctx->journal_mode = EXT4_INODE_ORDERED_DATA_MODE;
-	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
-	sbi->s_fc_ineligible_tid = 0;
+	ctx->running_txn.t_fc_ineligible = false;
+	ctx->handle.h_fc_ineligible = 0;
 
-	/* 3) Inline data inode marks fs ineligible on track_range */
+	/* 3) Inline data inode marks transaction ineligible on track_range */
 	ext4_set_inode_flag(file1, EXT4_INODE_INLINE_DATA);
 	ext4_set_inode_state(file1, EXT4_STATE_MAY_INLINE_DATA);
 	ei1->i_inline_off = 164;
 	ext4_fc_track_range(&ctx->handle, file1, 0, 1);
-	KUNIT_EXPECT_TRUE(test,
-			  ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
 	KUNIT_EXPECT_EQ(test,
-			sbi->s_fc_stats.fc_ineligible_reason_count[EXT4_FC_REASON_XATTR],
-			1U);
+			fc_reason_count(sbi, EXT4_FC_REASON_XATTR),
+			1);
 	ext4_clear_inode_flag(file1, EXT4_INODE_INLINE_DATA);
 	ext4_clear_inode_state(file1, EXT4_STATE_MAY_INLINE_DATA);
 	ei1->i_inline_off = 0;
-	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
-	sbi->s_fc_ineligible_tid = 0;
+	ctx->running_txn.t_fc_ineligible = false;
+	ctx->handle.h_fc_ineligible = 0;
 
 	/* 4) Special inode (< EXT4_FIRST_INO) does not record range */
 	file1->i_ino = EXT4_ROOT_INO;
@@ -1435,18 +1419,17 @@ static void test_fc_track_dentry_and_del(struct kunit *test)
 	init_mock_dentry(d_f1_link, d_parent, "file1_ln", file1, sb);
 	init_mock_dentry(d_f2, d_parent, "file2", file2, sb);
 
-	/* 1) Encrypted parent directory marks fs ineligible */
+	/* 1) Encrypted parent directory marks transaction ineligible */
 	dir->i_flags |= S_ENCRYPTED;
 	ext4_fc_track_create(&ctx->handle, d_f1);
-	KUNIT_EXPECT_TRUE(test,
-			  ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
 	KUNIT_EXPECT_EQ(test,
-			sbi->s_fc_stats.fc_ineligible_reason_count[EXT4_FC_REASON_ENCRYPTED_FILENAME],
-			1U);
+			fc_reason_count(sbi, EXT4_FC_REASON_ENCRYPTED_FILENAME),
+			1);
 	KUNIT_EXPECT_TRUE(test, list_empty(&sbi->s_fc_dentry_q[FC_Q_MAIN]));
 	dir->i_flags &= ~S_ENCRYPTED;
-	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
-	sbi->s_fc_ineligible_tid = 0;
+	ctx->running_txn.t_fc_ineligible = false;
+	ctx->handle.h_fc_ineligible = 0;
 
 	/* 2) Track create, link, and unlink onto MAIN and STAGING queues */
 	ext4_fc_track_create(&ctx->handle, d_f1);
@@ -1800,28 +1783,26 @@ static void test_fc_cleanup_and_stats(struct kunit *test)
 	 * 2) Full commit cleanup (full = 1):
 	 *    - Inodes with i_sync_tid > tid are requeued; inodes with
 	 *      i_sync_tid <= tid are removed and reset.
-	 *    - s_fc_ineligible_tid is cleared only when tid >= s_fc_ineligible_tid.
+	 *    - Cleanup never clears t_fc_ineligible on the running transaction.
 	 *    - s_fc_bytes is reset to 0.
 	 */
 	ctx->running_txn.t_tid = 15;
 	ext4_fc_track_range(&ctx->handle, file1, 1, 3);
 	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR, &ctx->handle);
-	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 15U);
 
 	/* Full commit of TID 10: file2 (tid 10) removed, file1 (tid 15) kept */
 	ext4_fc_cleanup_test(&ctx->journal, 1, 10);
 	KUNIT_EXPECT_TRUE(test, list_empty(&ei2->i_fc_list));
 	KUNIT_EXPECT_FALSE(test, list_empty(&ei1->i_fc_list));
-	KUNIT_EXPECT_TRUE(test,
-			  ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
 	KUNIT_EXPECT_EQ(test, sbi->s_fc_bytes, 0U);
 
-	/* Full commit of TID 15: file1 removed and ineligibility cleared */
+	/* Full commit of TID 15 removes file1 and keeps t_fc_ineligible */
 	ext4_fc_cleanup_test(&ctx->journal, 1, 15);
 	KUNIT_EXPECT_TRUE(test, list_empty(&ei1->i_fc_list));
-	KUNIT_EXPECT_FALSE(test,
-			   ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
-	KUNIT_EXPECT_EQ(test, sbi->s_fc_ineligible_tid, 0U);
+	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
+	ctx->running_txn.t_fc_ineligible = false;
+	ctx->handle.h_fc_ineligible = 0;
 
 	/*
 	 * 3) ext4_fc_update_stats and ext4_fc_info_show formatting
@@ -1906,16 +1887,15 @@ static void test_fc_commit_paths(struct kunit *test)
 	sbi->s_fc_stats.fc_failed_commits = 0;
 	sbi->s_fc_stats.fc_ineligible_commits = 0;
 
-	/* 2) Ineligible filesystem falls back to full commit */
+	/* 2) Ineligible transaction falls back to full commit */
 	ctx->journal.j_commit_sequence = 9;
 	ctx->journal.j_commit_request = 9;
 	ctx->running_txn.t_tid = 10;
 	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR, &ctx->handle);
 	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
 	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_ineligible_commits, 1UL);
-	ctx->journal.j_flags &= ~JBD2_FULL_COMMIT_ONGOING;
-	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
-	sbi->s_fc_ineligible_tid = 0;
+	ctx->running_txn.t_fc_ineligible = false;
+	ctx->handle.h_fc_ineligible = 0;
 
 	/* 3) Data flush failure (-EIO) clears FLUSHING_DATA and falls back */
 	ctx->journal.j_commit_sequence = 9;
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 83d53b871e6db..bf2d1b07b03a9 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -229,11 +229,11 @@ static bool ext4_fc_disabled(struct super_block *sb)
 		(EXT4_SB(sb)->s_mount_state & EXT4_FC_REPLAY));
 }
 
-static bool ext4_fc_eligible(struct super_block *sb)
+bool ext4_fc_handle_eligible(struct super_block *sb, handle_t *handle)
 {
-	return !ext4_fc_disabled(sb) &&
-		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
+	return !ext4_fc_disabled(sb) && !jbd2_fc_handle_ineligible(handle);
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_handle_eligible);
 
 /*
  * Wait for an inode fast-commit state bit to clear while dropping the
@@ -283,7 +283,7 @@ static void ext4_fc_snap_stats_update_max(atomic64_t *stat, u64 value)
  * Remove inode from fast commit list. If the inode is being committed
  * we wait until inode commit is done.
  */
-void ext4_fc_del(struct inode *inode)
+static void __ext4_fc_del(struct inode *inode, bool mark_ineligible)
 {
 	struct ext4_inode_info *ei = EXT4_I(inode);
 	struct ext4_fc_dentry_update *fc_dentry;
@@ -316,6 +316,22 @@ void ext4_fc_del(struct inode *inode)
 					 &alloc_ctx);
 	}
 
+	/*
+	 * Re-check after waiting: the completed commit may already have
+	 * removed this inode from both queues.  When dropping a linked inode
+	 * that still has pending fast commit state, mark the journal
+	 * ineligible under s_fc_lock before unlinking so a concurrent fast
+	 * commit rechecking under s_fc_lock cannot miss the mark.
+	 */
+	if (list_empty(&ei->i_fc_list) && list_empty(&ei->i_fc_dilist)) {
+		ext4_fc_free_inode_snap(inode);
+		ext4_fc_unlock(inode->i_sb, alloc_ctx);
+		return;
+	}
+	if (mark_ineligible)
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NOMEM,
+					NULL);
+
 	ext4_fc_free_inode_snap(inode);
 	list_del_init(&ei->i_fc_list);
 
@@ -342,40 +358,34 @@ void ext4_fc_del(struct inode *inode)
 	kmem_cache_free(ext4_fc_dentry_cachep, fc_dentry);
 }
 
+void ext4_fc_del(struct inode *inode)
+{
+	__ext4_fc_del(inode, false);
+}
+
+void ext4_fc_del_evict(struct inode *inode)
+{
+	__ext4_fc_del(inode, true);
+}
+
 /*
- * Mark file system as fast commit ineligible, and record latest
- * ineligible transaction tid. This means until the recorded
- * transaction, commit operation would result in a full jbd2 commit.
+ * Mark the handle's transaction (or the running/next transaction if handle is
+ * NULL) as fast commit ineligible.  Ineligibility is stored on the jbd2
+ * transaction and never cleared, so subsequent transactions remain eligible
+ * while an older ineligible transaction commits.
  */
 void ext4_fc_mark_ineligible(struct super_block *sb, int reason, handle_t *handle)
 {
 	struct ext4_sb_info *sbi = EXT4_SB(sb);
-	tid_t tid;
-	bool has_transaction = true;
-	bool is_ineligible;
-	int alloc_ctx;
 
 	if (ext4_fc_disabled(sb))
 		return;
+	if (!IS_ERR_OR_NULL(handle) && unlikely(handle->h_invalid))
+		return;
 
-	if (!IS_ERR_OR_NULL(handle))
-		tid = handle->h_transaction->t_tid;
-	else {
-		read_lock(&sbi->s_journal->j_state_lock);
-		if (sbi->s_journal->j_running_transaction)
-			tid = sbi->s_journal->j_running_transaction->t_tid;
-		else
-			has_transaction = false;
-		read_unlock(&sbi->s_journal->j_state_lock);
-	}
-	alloc_ctx = ext4_fc_lock(sb);
-	is_ineligible = ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
-	if (has_transaction && (!is_ineligible || tid_gt(tid, sbi->s_fc_ineligible_tid)))
-		sbi->s_fc_ineligible_tid = tid;
-	ext4_set_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
-	ext4_fc_unlock(sb, alloc_ctx);
-	WARN_ON(reason >= EXT4_FC_REASON_MAX);
-	sbi->s_fc_stats.fc_ineligible_reason_count[reason]++;
+	jbd2_fc_mark_ineligible(sbi->s_journal, handle);
+	if (!WARN_ON_ONCE((unsigned int)reason >= EXT4_FC_REASON_MAX))
+		atomic_inc(&sbi->s_fc_stats.fc_ineligible_reason_count[reason]);
 }
 
 /*
@@ -464,6 +474,7 @@ static int __track_dentry_update(handle_t *handle, struct inode *inode,
 	node->fcd_op = dentry_update->op;
 	node->fcd_parent = dir->i_ino;
 	node->fcd_ino = inode->i_ino;
+	node->fcd_tid = handle->h_transaction->t_tid;
 	take_dentry_name_snapshot(&node->fcd_name, dentry);
 	INIT_LIST_HEAD(&node->fcd_dilist);
 	INIT_LIST_HEAD(&node->fcd_list);
@@ -511,7 +522,7 @@ void ext4_fc_track_unlink(handle_t *handle, struct dentry *dentry)
 {
 	struct inode *inode = d_inode(dentry);
 
-	if (ext4_fc_eligible(inode->i_sb))
+	if (ext4_fc_handle_eligible(inode->i_sb, handle))
 		__ext4_fc_track_unlink(handle, inode, dentry);
 }
 
@@ -532,7 +543,7 @@ void __ext4_fc_track_link(handle_t *handle,
 void ext4_fc_track_link(handle_t *handle, struct inode *inode,
 			struct dentry *dentry)
 {
-	if (ext4_fc_eligible(inode->i_sb))
+	if (ext4_fc_handle_eligible(inode->i_sb, handle))
 		__ext4_fc_track_link(handle, inode, dentry);
 }
 
@@ -554,7 +565,7 @@ void ext4_fc_track_create(handle_t *handle, struct dentry *dentry)
 {
 	struct inode *inode = d_inode(dentry);
 
-	if (ext4_fc_eligible(inode->i_sb))
+	if (ext4_fc_handle_eligible(inode->i_sb, handle))
 		__ext4_fc_track_create(handle, inode, dentry);
 }
 
@@ -583,7 +594,7 @@ void ext4_fc_track_inode(handle_t *handle, struct inode *inode)
 		return;
 	}
 
-	if (!ext4_fc_eligible(inode->i_sb))
+	if (!ext4_fc_handle_eligible(inode->i_sb, handle))
 		return;
 
 	/*
@@ -643,7 +654,7 @@ void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t star
 	if (S_ISDIR(inode->i_mode))
 		return;
 
-	if (!ext4_fc_eligible(inode->i_sb))
+	if (!ext4_fc_handle_eligible(inode->i_sb, handle))
 		return;
 
 	if (ext4_has_inline_data(inode)) {
@@ -1262,14 +1273,28 @@ static int ext4_fc_snapshot_inodes(journal_t *journal, struct inode **inodes,
 	int alloc_ctx;
 
 	alloc_ctx = ext4_fc_lock(sb);
+	/*
+	 * Recheck ineligibility under s_fc_lock before setting
+	 * EXT4_STATE_FC_COMMITTING.  Handleless eviction calls
+	 * ext4_fc_del_evict(), which marks the journal ineligible and unlinks
+	 * pending inode / create-only entries under s_fc_lock; sharing
+	 * s_fc_lock ensures either we observe the mark and cancel, or
+	 * ext4_fc_del_evict() sees EXT4_STATE_FC_COMMITTING and waits.
+	 */
+	if (jbd2_fc_journal_ineligible(journal)) {
+		ret = -ECANCELED;
+		goto unlock;
+	}
 	list_for_each_entry(iter, &sbi->s_fc_q[FC_Q_MAIN], i_fc_list) {
 		if (i >= inodes_size) {
 			atomic64_inc(&sbi->s_fc_snap_stats.snap_fail_inodes_cap);
 			ext4_fc_set_snap_err(snap_err,
 					     EXT4_FC_SNAP_ERR_INODES_CAP);
 			ret = -E2BIG;
-			goto unlock;
+			goto clear_committing;
 		}
+		ext4_set_inode_state(&iter->vfs_inode,
+				     EXT4_STATE_FC_COMMITTING);
 		inodes[i++] = &iter->vfs_inode;
 	}
 
@@ -1286,27 +1311,37 @@ static int ext4_fc_snapshot_inodes(journal_t *journal, struct inode **inodes,
 		ei = list_first_entry(&fc_dentry->fcd_dilist,
 				      struct ext4_inode_info, i_fc_dilist);
 		inode = &ei->vfs_inode;
-		if (!list_empty(&ei->i_fc_list))
+		/*
+		 * Inodes already on s_fc_q[FC_Q_MAIN] were marked
+		 * EXT4_STATE_FC_COMMITTING above.  If an inode is not marked
+		 * yet but still has a non-empty i_fc_list, it is queued on
+		 * s_fc_q[FC_Q_STAGING], so ext4_fc_flush_data() did not flush
+		 * its ordered data; fall back to a full commit rather than
+		 * skipping pinning or committing unflushed data ranges.
+		 */
+		if (ext4_test_inode_state(inode, EXT4_STATE_FC_COMMITTING))
 			continue;
+		if (!list_empty(&ei->i_fc_list)) {
+			ret = -EAGAIN;
+			goto clear_committing;
+		}
 
 		if (i >= inodes_size) {
 			atomic64_inc(&sbi->s_fc_snap_stats.snap_fail_inodes_cap);
 			ext4_fc_set_snap_err(snap_err,
 					     EXT4_FC_SNAP_ERR_INODES_CAP);
 			ret = -E2BIG;
-			goto unlock;
+			goto clear_committing;
 		}
-		/*
-		 * Create-only inodes may only be referenced via fcd_dilist and
-		 * not appear on s_fc_q[MAIN]. They may hit the last iput while
-		 * we are snapshotting, but inode eviction calls ext4_fc_del(),
-		 * which waits for FC_COMMITTING to clear. Mark them FC_COMMITTING
-		 * so the inode stays pinned and the snapshot stays valid until
-		 * ext4_fc_cleanup().
-		 */
 		ext4_set_inode_state(inode, EXT4_STATE_FC_COMMITTING);
 		inodes[i++] = inode;
 	}
+	goto unlock;
+
+clear_committing:
+	/* s_fc_lock was never dropped, so no waiter observed FC_COMMITTING. */
+	for (idx = 0; idx < i; idx++)
+		ext4_clear_inode_state(inodes[idx], EXT4_STATE_FC_COMMITTING);
 unlock:
 	ext4_fc_unlock(sb, alloc_ctx);
 
@@ -1402,7 +1437,7 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
 		return ret;
 	}
 
-	/* Step 4: Mark all inodes as being committed. */
+	/* Step 4: Mark all inodes as being committed and snapshot them. */
 	jbd2_journal_lock_updates(journal);
 	lock_start = ktime_get();
 	/*
@@ -1411,13 +1446,6 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
 	 * window so log writing can consume only stable snapshots without
 	 * doing logical-to-physical mapping.
 	 */
-	alloc_ctx = ext4_fc_lock(sb);
-	list_for_each_entry(iter, &sbi->s_fc_q[FC_Q_MAIN], i_fc_list) {
-		ext4_set_inode_state(&iter->vfs_inode,
-				     EXT4_STATE_FC_COMMITTING);
-	}
-	ext4_fc_unlock(sb, alloc_ctx);
-
 	ret = ext4_fc_snapshot_inodes(journal, inodes, inodes_size,
 				      &snap_inodes, &snap_ranges, &snap_err);
 	jbd2_journal_unlock_updates(journal);
@@ -1624,7 +1652,7 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 	 * After establishing journal barrier via jbd2_fc_begin_commit(), check
 	 * if we are fast commit ineligible.
 	 */
-	if (ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE)) {
+	if (jbd2_fc_journal_ineligible(journal)) {
 		status = EXT4_FC_STATUS_INELIGIBLE;
 		goto fallback;
 	}
@@ -1763,19 +1791,56 @@ static void ext4_fc_cleanup(journal_t *journal, int full, tid_t tid)
 		kmem_cache_free(ext4_fc_dentry_cachep, fc_dentry);
 	}
 
+	if (full) {
+		struct ext4_fc_dentry_update *tmp_dentry;
+		struct ext4_inode_info *tmp_ei;
+
+		/*
+		 * Drop staging dentry and inode updates belonging to
+		 * transactions already covered by this full commit (queued
+		 * after JBD2_FULL_COMMIT_ONGOING was set, before handles
+		 * drained) so a later eligible fast commit cannot replay stale
+		 * updates from an ineligible transaction.
+		 *
+		 * Filtering s_fc_q[FC_Q_STAGING] by ei->i_sync_tid matches the
+		 * FC_Q_MAIN loop above: ext4_fc_track_template() writes
+		 * ei->i_sync_tid under ei->i_fc_lock before enqueueing, and
+		 * ext4_update_inode_fsync_trans() only advances it
+		 * monotonically to newer transactions after
+		 * jbd2_journal_wait_updates() drains the committing one, so a
+		 * newer transaction's update is never dropped.
+		 */
+		list_for_each_entry_safe(fc_dentry, tmp_dentry,
+					 &sbi->s_fc_dentry_q[FC_Q_STAGING],
+					 fcd_list) {
+			if (!tid_geq(tid, fc_dentry->fcd_tid))
+				continue;
+			list_del_init(&fc_dentry->fcd_list);
+			list_del_init(&fc_dentry->fcd_dilist);
+			release_dentry_name_snapshot(&fc_dentry->fcd_name);
+			kmem_cache_free(ext4_fc_dentry_cachep, fc_dentry);
+		}
+		list_for_each_entry_safe(ei, tmp_ei, &sbi->s_fc_q[FC_Q_STAGING],
+					 i_fc_list) {
+			bool drop;
+
+			spin_lock(&ei->i_fc_lock);
+			/* i_sync_tid only advances monotonically; see above. */
+			drop = tid_geq(tid, data_race(READ_ONCE(ei->i_sync_tid)));
+			if (drop)
+				ext4_fc_reset_inode(&ei->vfs_inode);
+			spin_unlock(&ei->i_fc_lock);
+			if (drop)
+				list_del_init(&ei->i_fc_list);
+		}
+		sbi->s_fc_bytes = 0;
+	}
+
 	list_splice_init(&sbi->s_fc_dentry_q[FC_Q_STAGING],
 				&sbi->s_fc_dentry_q[FC_Q_MAIN]);
 	list_splice_init(&sbi->s_fc_q[FC_Q_STAGING],
 				&sbi->s_fc_q[FC_Q_MAIN]);
 
-	if (tid_geq(tid, sbi->s_fc_ineligible_tid)) {
-		sbi->s_fc_ineligible_tid = 0;
-		ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
-	}
-
-	if (full)
-		sbi->s_fc_bytes = 0;
-
 	/*
 	 * Clear the ongoing commit flag while still holding s_fc_lock so no
 	 * concurrent tracking call can observe the flag set and land on
@@ -2773,7 +2838,7 @@ int ext4_fc_info_show(struct seq_file *seq, void *v)
 	seq_puts(seq, "Ineligible reasons:\n");
 	for (i = 0; i < EXT4_FC_REASON_MAX; i++)
 		seq_printf(seq, "\"%s\":\t%d\n", fc_ineligible_reasons[i],
-			stats->fc_ineligible_reason_count[i]);
+			atomic_read(&stats->fc_ineligible_reason_count[i]));
 
 	seq_printf(seq,
 		   "Snapshot stats:\n%llu inodes\n%llu ranges\n%lluus lock_updates_avg\n%lluus lock_updates_max\n",
@@ -2831,12 +2896,6 @@ bool ext4_fc_disabled_test(struct super_block *sb)
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_disabled_test);
 
-bool ext4_fc_eligible_test(struct super_block *sb)
-{
-	return ext4_fc_eligible(sb);
-}
-EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_eligible_test);
-
 void ext4_fc_snap_stats_update_max_test(atomic64_t *stat, u64 value)
 {
 	ext4_fc_snap_stats_update_max(stat, value);
@@ -2956,6 +3015,7 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_submit_bh);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_issue_flush);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_init_inode);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_del);
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_del_evict);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_mark_ineligible);
 EXPORT_SYMBOL_FOR_EXT4_TEST(__ext4_fc_track_unlink);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_track_unlink);
diff --git a/fs/ext4/fast_commit.h b/fs/ext4/fast_commit.h
index 2f77a37fb1018..813581f526902 100644
--- a/fs/ext4/fast_commit.h
+++ b/fs/ext4/fast_commit.h
@@ -112,13 +112,14 @@ struct ext4_fc_dentry_update {
 	int fcd_op;		/* Type of update create / unlink / link */
 	int fcd_parent;		/* Parent inode number */
 	int fcd_ino;		/* Inode number */
+	tid_t fcd_tid;		/* Transaction ID that queued this update */
 	struct name_snapshot fcd_name;	/* Dirent name */
 	struct list_head fcd_list;
 	struct list_head fcd_dilist;
 };
 
 struct ext4_fc_stats {
-	unsigned int fc_ineligible_reason_count[EXT4_FC_REASON_MAX];
+	atomic_t fc_ineligible_reason_count[EXT4_FC_REASON_MAX];
 	unsigned long fc_num_commits;
 	unsigned long fc_ineligible_commits;
 	unsigned long fc_failed_commits;
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d31..1b68ba00dc3da 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -393,9 +393,8 @@ void ext4_evict_inode(struct inode *inode)
 	 */
 	WARN_ON_ONCE(!list_empty_careful(&inode->i_io_list));
 
-	if (!list_empty(&EXT4_I(inode)->i_fc_list))
-		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NOMEM, NULL);
-	ext4_clear_inode(inode);	/* We must guarantee clearing of inode... */
+	/* We must guarantee clearing of inode... */
+	__ext4_clear_inode(inode, true);
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_evict_inode);
 
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712c..c05f5075a1c08 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -984,7 +984,9 @@ static long ext4_ioctl_group_add(struct file *file,
 
 	err = ext4_group_add(sb, input);
 	if (EXT4_SB(sb)->s_journal) {
-		ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE, NULL);
+		if (!jbd2_fc_journal_ineligible(EXT4_SB(sb)->s_journal))
+			ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE,
+						NULL);
 		jbd2_journal_lock_updates(EXT4_SB(sb)->s_journal);
 		err2 = jbd2_journal_flush(EXT4_SB(sb)->s_journal, 0);
 		jbd2_journal_unlock_updates(EXT4_SB(sb)->s_journal);
@@ -1648,8 +1650,10 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		err = ext4_group_extend(sb, EXT4_SB(sb)->s_es, n_blocks_count);
 		if (EXT4_SB(sb)->s_journal) {
-			ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE,
-						NULL);
+			if (!jbd2_fc_journal_ineligible(EXT4_SB(sb)->s_journal))
+				ext4_fc_mark_ineligible(sb,
+							EXT4_FC_REASON_RESIZE,
+							NULL);
 			jbd2_journal_lock_updates(EXT4_SB(sb)->s_journal);
 			err2 = jbd2_journal_flush(EXT4_SB(sb)->s_journal, 0);
 			jbd2_journal_unlock_updates(EXT4_SB(sb)->s_journal);
@@ -1780,7 +1784,10 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		err = ext4_resize_fs(sb, n_blocks_count);
 		if (EXT4_SB(sb)->s_journal) {
-			ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE, NULL);
+			if (!jbd2_fc_journal_ineligible(EXT4_SB(sb)->s_journal))
+				ext4_fc_mark_ineligible(sb,
+							EXT4_FC_REASON_RESIZE,
+							NULL);
 			jbd2_journal_lock_updates(EXT4_SB(sb)->s_journal);
 			err2 = jbd2_journal_flush(EXT4_SB(sb)->s_journal, 0);
 			jbd2_journal_unlock_updates(EXT4_SB(sb)->s_journal);
diff --git a/fs/ext4/migrate.c b/fs/ext4/migrate.c
index 807bd30341e68..3b9017736b171 100644
--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -523,6 +523,7 @@ int ext4_ext_migrate(struct inode *inode)
 		retval = PTR_ERR(handle);
 		goto out_tmp_inode;
 	}
+	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_MIGRATE, handle);
 
 	i_data = ei->i_data;
 	memset(&lb, 0, sizeof(lb));
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f4..85942dde3421a 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -3865,9 +3865,7 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 
 		if (new.inode)
 			ext4_fc_track_unlink(handle, new.dentry);
-		if (test_opt2(sb, JOURNAL_FAST_COMMIT) &&
-		    !(EXT4_SB(sb)->s_mount_state & EXT4_FC_REPLAY) &&
-		    !(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE))) {
+		if (ext4_fc_handle_eligible(sb, handle)) {
 			__ext4_fc_track_link(handle, old.inode, new.dentry);
 			__ext4_fc_track_unlink(handle, old.inode, old.dentry);
 			if (whiteout)
diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
index 8bc79819ef160..1f081a3523c56 100644
--- a/fs/ext4/resize.c
+++ b/fs/ext4/resize.c
@@ -550,6 +550,7 @@ static int setup_new_flex_group_blocks(struct super_block *sb,
 	handle = ext4_journal_start_sb(sb, EXT4_HT_RESIZE, EXT4_MAX_TRANS_DATA);
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
+	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE, handle);
 
 	group = group_data[0].group;
 	for (i = 0; i < flex_gd->count; i++, group++) {
@@ -1155,6 +1156,7 @@ static void update_backups(struct super_block *sb, sector_t blk_off, char *data,
 		err = PTR_ERR(handle);
 		goto exit_err;
 	}
+	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE, handle);
 
 	if (meta_bg == 0) {
 		group = ext4_list_backups(sb, &three, &five, &seven);
@@ -1572,6 +1574,7 @@ static int ext4_flex_group_add(struct super_block *sb,
 		err = PTR_ERR(handle);
 		goto exit;
 	}
+	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE, handle);
 
 	BUFFER_TRACE(sbi->s_sbh, "get_write_access");
 	err = ext4_journal_get_write_access(handle, sb, sbi->s_sbh,
@@ -1785,6 +1788,7 @@ static int ext4_group_extend_no_check(struct super_block *sb,
 		ext4_warning(sb, "error %d on journal start", err);
 		return err;
 	}
+	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE, handle);
 
 	BUFFER_TRACE(EXT4_SB(sb)->s_sbh, "get_write_access");
 	err = ext4_journal_get_write_access(handle, sb, EXT4_SB(sb)->s_sbh,
@@ -1947,6 +1951,7 @@ static int ext4_convert_meta_bg(struct super_block *sb, struct inode *inode)
 	handle = ext4_journal_start_sb(sb, EXT4_HT_RESIZE, credits);
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
+	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RESIZE, handle);
 
 	BUFFER_TRACE(sbi->s_sbh, "get_write_access");
 	err = ext4_journal_get_write_access(handle, sb, sbi->s_sbh,
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index c71fd23868f97..aa2bbb34eb2f9 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -1606,11 +1606,14 @@ static void destroy_inodecache(void)
 	kmem_cache_destroy(ext4_inode_cachep);
 }
 
-void ext4_clear_inode(struct inode *inode)
+void __ext4_clear_inode(struct inode *inode, bool mark_fc_ineligible)
 {
 	struct mapping_metadata_bhs *mmb = ext4_i_metadata_bhs(inode);
 
-	ext4_fc_del(inode);
+	if (mark_fc_ineligible)
+		ext4_fc_del_evict(inode);
+	else
+		ext4_fc_del(inode);
 	if (mmb)
 		mmb_invalidate(mmb);
 	clear_inode(inode);
@@ -1646,6 +1649,11 @@ void ext4_clear_inode(struct inode *inode)
 	}
 	fscrypt_put_encryption_info(inode);
 }
+
+void ext4_clear_inode(struct inode *inode)
+{
+	__ext4_clear_inode(inode, false);
+}
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_clear_inode);
 
 static struct inode *ext4_nfs_get_inode(struct super_block *sb,
@@ -4649,8 +4657,6 @@ static void ext4_fast_commit_init(struct super_block *sb)
 	INIT_LIST_HEAD(&sbi->s_fc_dentry_q[FC_Q_MAIN]);
 	INIT_LIST_HEAD(&sbi->s_fc_dentry_q[FC_Q_STAGING]);
 	sbi->s_fc_bytes = 0;
-	ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
-	sbi->s_fc_ineligible_tid = 0;
 	mutex_init(&sbi->s_fc_lock);
 	memset(&sbi->s_fc_stats, 0, sizeof(sbi->s_fc_stats));
 	memset(&sbi->s_fc_snap_stats, 0, sizeof(sbi->s_fc_snap_stats));
diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 277731c424a09..d618f4d7f1222 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -1193,7 +1193,7 @@ ext4_xattr_inode_dec_ref_all(handle_t *handle, struct inode *parent,
 	struct inode *ea_inode;
 	struct ext4_xattr_entry *entry;
 	struct ext4_iloc iloc = { .bh = NULL };
-	bool dirty = false;
+	bool dirty = false, fc_marked = false;
 	unsigned int ea_ino;
 	int err;
 	int credits;
@@ -1224,6 +1224,12 @@ ext4_xattr_inode_dec_ref_all(handle_t *handle, struct inode *parent,
 		if (err)
 			continue;
 
+		/* Mark before EA inode ref updates can restart the handle. */
+		if (!fc_marked) {
+			ext4_fc_mark_ineligible(parent->i_sb,
+						EXT4_FC_REASON_XATTR, handle);
+			fc_marked = true;
+		}
 		err = ext4_journal_ensure_credits_fn(handle, credits, credits,
 			ext4_free_metadata_revoke_credits(parent->i_sb, 1),
 			ext4_xattr_restart_fn(handle, parent, bh, block_csum,
@@ -2485,19 +2491,20 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 			goto cleanup;
 	}
 
+	if (value && ((!is.s.not_found && ext4_xattr_value_same(&is.s, &i)) ||
+		      (!bs.s.not_found && ext4_xattr_value_same(&bs.s, &i)))) {
+		error = 0;
+		goto cleanup;
+	}
+
+	/* Mark before the first mutation can restart the handle. */
+	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR, handle);
 	if (!value) {
 		if (!is.s.not_found)
 			error = ext4_xattr_ibody_set(handle, inode, &i, &is);
 		else if (!bs.s.not_found)
 			error = ext4_xattr_block_set(handle, inode, &i, &bs);
 	} else {
-		error = 0;
-		/* Xattr value did not change? Save us some work and bail out */
-		if (!is.s.not_found && ext4_xattr_value_same(&is.s, &i))
-			goto cleanup;
-		if (!bs.s.not_found && ext4_xattr_value_same(&bs.s, &i))
-			goto cleanup;
-
 		if (ext4_has_feature_ea_inode(inode->i_sb) &&
 		    (EXT4_XATTR_SIZE(i.value_len) >
 			EXT4_XATTR_MIN_LARGE_EA_SIZE(inode->i_sb->s_blocksize)))
@@ -2548,8 +2555,6 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 		if (IS_SYNC(inode))
 			ext4_handle_sync(handle);
 	}
-	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR, handle);
-
 cleanup:
 	brelse(is.iloc.bh);
 	brelse(bs.bh);
@@ -2621,8 +2626,6 @@ ext4_xattr_set(struct inode *inode, int name_index, const char *name,
 
 		error = ext4_xattr_set_handle(handle, inode, name_index, name,
 					      value, value_len, flags);
-		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR,
-					handle);
 		error2 = ext4_journal_stop(handle);
 		if (error == -ENOSPC &&
 		    ext4_should_retry_alloc(sb, &retries))
@@ -2756,7 +2759,8 @@ static int ext4_xattr_move_to_block(handle_t *handle, struct inode *inode,
 static int ext4_xattr_make_inode_space(handle_t *handle, struct inode *inode,
 				       struct ext4_inode *raw_inode,
 				       int isize_diff, size_t ifree,
-				       size_t bfree, int *total_ino)
+				       size_t bfree, int *total_ino,
+				       bool *fc_marked)
 {
 	struct ext4_xattr_ibody_header *header = IHDR(inode, raw_inode);
 	struct ext4_xattr_entry *small_entry;
@@ -2805,6 +2809,11 @@ static int ext4_xattr_make_inode_space(handle_t *handle, struct inode *inode,
 		if (!entry->e_value_inum)
 			total_size += EXT4_XATTR_SIZE(
 					      le32_to_cpu(entry->e_value_size));
+		if (!*fc_marked) {
+			ext4_fc_mark_ineligible(inode->i_sb,
+						EXT4_FC_REASON_XATTR, handle);
+			*fc_marked = true;
+		}
 		error = ext4_xattr_move_to_block(handle, inode, raw_inode,
 						 entry);
 		if (error)
@@ -2835,6 +2844,7 @@ int ext4_expand_extra_isize_ea(struct inode *inode, int new_extra_isize,
 	int error = 0, tried_min_extra_isize = 0;
 	int s_min_extra_isize = le16_to_cpu(sbi->s_es->s_min_extra_isize);
 	int isize_diff;	/* How much do we need to grow i_extra_isize */
+	bool fc_marked = false;
 
 retry:
 	isize_diff = new_extra_isize - EXT4_I(inode)->i_extra_isize;
@@ -2895,7 +2905,7 @@ int ext4_expand_extra_isize_ea(struct inode *inode, int new_extra_isize,
 
 	error = ext4_xattr_make_inode_space(handle, inode, raw_inode,
 					    isize_diff, ifree, bfree,
-					    &total_ino);
+					    &total_ino, &fc_marked);
 	if (error) {
 		if (error == -ENOSPC && !tried_min_extra_isize &&
 		    s_min_extra_isize) {
@@ -2907,6 +2917,11 @@ int ext4_expand_extra_isize_ea(struct inode *inode, int new_extra_isize,
 		goto cleanup;
 	}
 shift:
+	if (!fc_marked) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR,
+					handle);
+		fc_marked = true;
+	}
 	/* Adjust the offsets and shift the remaining entries ahead */
 	ext4_xattr_shift_entries(IFIRST(header), EXT4_I(inode)->i_extra_isize
 			- new_extra_isize, (void *)raw_inode +
@@ -2946,6 +2961,10 @@ int ext4_xattr_delete_inode(handle_t *handle, struct inode *inode,
 	struct inode *ea_inode;
 	int error;
 
+	/* Mark before credit extension can detach this transaction. */
+	if (EXT4_I(inode)->i_file_acl)
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR, handle);
+
 	error = ext4_journal_ensure_credits(handle, extra_credits,
 			ext4_free_metadata_revoke_credits(inode->i_sb, 1));
 	if (error < 0) {
@@ -3026,7 +3045,6 @@ int ext4_xattr_delete_inode(handle_t *handle, struct inode *inode,
 					 error);
 			goto cleanup;
 		}
-		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR, handle);
 	}
 	error = 0;
 cleanup:
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index 6220a9afff7fb..868f0b8f9a439 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -792,6 +792,55 @@ void jbd2_fc_clear_commit_ongoing(journal_t *journal, int full)
 }
 EXPORT_SYMBOL(jbd2_fc_clear_commit_ongoing);
 
+void jbd2_fc_mark_ineligible(journal_t *journal, handle_t *handle)
+{
+	if (!IS_ERR_OR_NULL(handle)) {
+		if (handle->h_invalid)
+			return;
+		handle->h_fc_ineligible = 1;
+		/*
+		 * For reserved handles, h_transaction shares a union with
+		 * h_journal; h_fc_ineligible will propagate to the target
+		 * transaction when start_this_handle() attaches it.
+		 */
+		if (handle->h_reserved)
+			return;
+		if (handle->h_transaction) {
+			WRITE_ONCE(handle->h_transaction->t_fc_ineligible,
+				   true);
+			return;
+		}
+		/*
+		 * Detached handle (e.g. after a failed restart): mark the
+		 * running/next transaction conservatively rather than
+		 * silently dropping the ineligibility request.
+		 */
+	}
+	write_lock(&journal->j_state_lock);
+	if (journal->j_running_transaction)
+		WRITE_ONCE(journal->j_running_transaction->t_fc_ineligible,
+			   true);
+	else
+		WRITE_ONCE(journal->j_flags,
+			   journal->j_flags |
+			   JBD2_FAST_COMMIT_INELIGIBLE_NEXT);
+	write_unlock(&journal->j_state_lock);
+}
+EXPORT_SYMBOL(jbd2_fc_mark_ineligible);
+
+bool jbd2_fc_journal_ineligible(journal_t *journal)
+{
+	bool ineligible;
+
+	read_lock(&journal->j_state_lock);
+	ineligible = (journal->j_flags & JBD2_FAST_COMMIT_INELIGIBLE_NEXT) ||
+		(journal->j_running_transaction &&
+		 READ_ONCE(journal->j_running_transaction->t_fc_ineligible));
+	read_unlock(&journal->j_state_lock);
+	return ineligible;
+}
+EXPORT_SYMBOL(jbd2_fc_journal_ineligible);
+
 /*
  * Stop a fast commit. If fallback is set, this function starts commit of
  * the running transaction before any other fast commit can start.
@@ -2570,6 +2619,8 @@ int jbd2_journal_flush(journal_t *journal, unsigned int flags)
 	J_ASSERT(!journal->j_checkpoint_transactions);
 	J_ASSERT(journal->j_head == journal->j_tail);
 	J_ASSERT(journal->j_tail_sequence == journal->j_transaction_sequence);
+	WRITE_ONCE(journal->j_flags,
+		   journal->j_flags & ~JBD2_FAST_COMMIT_INELIGIBLE_NEXT);
 	write_unlock(&journal->j_state_lock);
 out:
 	return err;
diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
index 85d84d909f785..4c9d8e330ed66 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -102,6 +102,14 @@ static void jbd2_get_transaction(journal_t *journal,
 	transaction->t_max_wait = 0;
 	transaction->t_start = jiffies;
 	transaction->t_requested = 0;
+	if (journal->j_flags & JBD2_FAST_COMMIT_INELIGIBLE_NEXT) {
+		transaction->t_fc_ineligible = true;
+		WRITE_ONCE(journal->j_flags,
+			   journal->j_flags &
+			   ~JBD2_FAST_COMMIT_INELIGIBLE_NEXT);
+	} else {
+		transaction->t_fc_ineligible = false;
+	}
 }
 
 /*
@@ -429,6 +437,8 @@ static int start_this_handle(journal_t *journal, handle_t *handle,
 	 */
 	update_t_max_wait(transaction, ts);
 	handle->h_transaction = transaction;
+	if (handle->h_fc_ineligible)
+		WRITE_ONCE(transaction->t_fc_ineligible, true);
 	handle->h_requested_credits = blocks;
 	handle->h_revoke_credits_requested = handle->h_revoke_credits;
 	handle->h_start_jiffies = jiffies;
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 85446c25bc1cf..4ea22adc038e4 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -483,6 +483,8 @@ struct jbd2_revoke_table_s;
  * @h_reserved: Flag for handle for reserved credits.
  * @h_aborted: Flag indicating fatal error on handle.
  * @h_invalid: Flag for a handle not attached to a journal (ext4 nojournal mode).
+ * @h_fc_ineligible: Flag indicating transactions touched by this handle are
+ *	ineligible for fast commit.
  * @h_type: For handle statistics.
  * @h_line_no: For handle statistics.
  * @h_start_jiffies: Handle Start time.
@@ -515,6 +517,7 @@ struct jbd2_journal_handle
 	unsigned char	h_reserved:	1;
 	unsigned char	h_aborted:	1;
 	unsigned char	h_invalid:	1;
+	unsigned char	h_fc_ineligible:1;
 	unsigned char	h_type;
 	unsigned short	h_line_no;
 
@@ -721,6 +724,13 @@ struct transaction_s
 
 	/* Disk flush needs to be sent to fs partition [no locking] */
 	int			t_need_data_flush;
+
+	/*
+	 * Set if this transaction is ineligible for fast commit.  Once set on
+	 * a transaction, it is never cleared.  Placed with read-mostly fields
+	 * to avoid false sharing with hot buffer-list counters.
+	 */
+	bool			t_fc_ineligible;
 };
 
 struct transaction_run_stats_s {
@@ -1443,6 +1453,7 @@ JBD2_FEATURE_INCOMPAT_FUNCS(fast_commit,	FAST_COMMIT)
 #define JBD2_FAST_COMMIT_ONGOING	0x100	/* Fast commit is ongoing */
 #define JBD2_FULL_COMMIT_ONGOING	0x200	/* Full commit is ongoing */
 #define JBD2_FAST_COMMIT_FALLBACK	0x400	/* Fast commit fell back to full */
+#define JBD2_FAST_COMMIT_INELIGIBLE_NEXT 0x800	/* Next txn is FC ineligible */
 #define JBD2_JOURNAL_FLUSH_DISCARD	0x0001
 #define JBD2_JOURNAL_FLUSH_ZEROOUT	0x0002
 #define JBD2_JOURNAL_FLUSH_VALID	(JBD2_JOURNAL_FLUSH_DISCARD | \
@@ -1720,6 +1731,8 @@ void jbd2_fc_release_bufs(journal_t *journal);
 /* Internal jbd2 helper; caller must hold j_state_lock for writing. */
 void __jbd2_fc_clear_commit_ongoing(journal_t *journal, int full);
 void jbd2_fc_clear_commit_ongoing(journal_t *journal, int full);
+void jbd2_fc_mark_ineligible(journal_t *journal, handle_t *handle);
+bool jbd2_fc_journal_ineligible(journal_t *journal);
 
 static inline bool jbd2_fc_commit_ongoing(journal_t *journal)
 {
@@ -1734,6 +1747,15 @@ static inline bool jbd2_fc_commit_ongoing(journal_t *journal)
 		(JBD2_FULL_COMMIT_ONGOING | JBD2_FAST_COMMIT_ONGOING);
 }
 
+static inline bool jbd2_fc_handle_ineligible(handle_t *handle)
+{
+	if (IS_ERR_OR_NULL(handle) ||
+	    unlikely(handle->h_reserved || handle->h_invalid ||
+		     !handle->h_transaction))
+		return true;
+	return READ_ONCE(handle->h_transaction->t_fc_ineligible);
+}
+
 /*
  * is_journal_abort
  *
diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
index 92048da9dae43..2416f6a5a446a 100644
--- a/include/trace/events/ext4.h
+++ b/include/trace/events/ext4.h
@@ -2897,17 +2897,17 @@ TRACE_EVENT(ext4_fc_stats,
 	),
 
 	TP_fast_assign(
+		struct ext4_fc_stats *stats = &EXT4_SB(sb)->s_fc_stats;
 		int i;
 
 		__entry->dev = sb->s_dev;
 		for (i = 0; i < EXT4_FC_REASON_MAX; i++) {
 			__entry->fc_ineligible_rc[i] =
-				EXT4_SB(sb)->s_fc_stats.fc_ineligible_reason_count[i];
+				atomic_read(&stats->fc_ineligible_reason_count[i]);
 		}
-		__entry->fc_commits = EXT4_SB(sb)->s_fc_stats.fc_num_commits;
-		__entry->fc_ineligible_commits =
-			EXT4_SB(sb)->s_fc_stats.fc_ineligible_commits;
-		__entry->fc_numblks = EXT4_SB(sb)->s_fc_stats.fc_numblks;
+		__entry->fc_commits = stats->fc_num_commits;
+		__entry->fc_ineligible_commits = stats->fc_ineligible_commits;
+		__entry->fc_numblks = stats->fc_numblks;
 	),
 
 	TP_printk("dev %d,%d fc ineligible reasons:\n"
-- 
2.39.5
