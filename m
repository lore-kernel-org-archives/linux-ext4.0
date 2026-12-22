Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910692;
	b=cU6EJklsi7m0yhkCdlJDb1kcHvIdkRHPir0xdsXcJkVfgIJ57xIsV/tNXjsTKAiOm7NH
	 OtKtLnM+LKN34Hh0iqrVl3geupPvmznjqWp75CGnzc3YLf9knIcUSduFgQCCAnWOVu0Jp
	 EJ6zQPkN+R/aqzJLvnovpSjDGX1X2c+/yIvKA2Arkt2heGoYilHLcap4/tP3e/+FyeJzb
	 JAYew1KIG3CyKBOb0tnt3qFhc64E7kGCS/24JzGHIGKcyj/kCBtHRIpqYq9nTVKey9PMH
	 lG7UdDFByUlhh64EcCbN2cyZH7Fj4mnsVP31ui4Z0cpVRKi7NiNaa6fAYi6SsJqy67w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910692;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Mime-Version:
	 X-Lms-Return-Path:Cc:In-Reply-To:Content-Transfer-Encoding:Message-Id:
	 X-Original-From:Content-Type:References:To;
	bh=7tvAqHHEWPFR+uRy5mRA9h1O0q66zP7PrvQbXS9NM2I=;
	b=FdyL2aSl+dYtRy9FNx1IogPn2+isyDW6A0WmHCI2DDPtSF1gGVgzguA5XPsAz0P8bBzp
	 FrA5E/jfMc1ArM8lIIB/S2VPhpcBVi5q525at2pgPp7HnfD5sjkWJhogChwlGmIg70hsV
	 dzE1zpWwDzKZzGQkwVQFp+pwX78379wGJVGoNK4p7fa3lETYWIjjY4LeQ2t+7YiSPAMrg
	 5rk1Vb75iFqwYdJuLQ87pMapZw8O0SnJjpit7Wu3rNiv2ycVWePLWmlkMW0J9WFMheHam
	 qccF+dvdzEZNevRzvYrrM0WWi7CCKdXA1sHf6lH4XoQVLZwq4dJ0uesSHJmG3+0vHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=bRhm5rhd;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684AB606A334
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 684AB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=bRhm5rhd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797910686; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7tvAqHHEWPFR+uRy5mRA9h1O0q66zP7PrvQbXS9NM2I=;
 b=bRhm5rhdZYariAd8rnWkpScEIV+SfBx/qHotEOHotdvvrhK48dcfRRMS3FMKREYiDy0Mbb
 jTAOfyUGH3P4UeZ+EjNAdkv78kIhIZ7uAZHeX40Qesp+0XVVJe9rpIeGcvfB/qSpvoSa3e
 naiwzwLaESddLMWz2rYHu8mzeB/JiUsSMkRyAhV/8v7xQzZBezV7qoFThG+A9Eeb93OSE+
 qXUNi0gcWHbai0ihV0aodJX0LIFUPU8WgFp49hJX0n8+M5GVGPw5DRTbpspaVST/4AElBi
 4FOe5NY2M/uPF3gM65L1PfZFNP3aUmwT/nHN3MbFpsA4NPd1xJiJ30MHWQL1bg==
From: "Xing Ma" <maxing.lan@bytedance.com>
Subject: [PATCH v4 4/4] ext4: add KUnit coverage for fast commit tracking races
Date: Tue, 22 Dec 2026 11:37:10 +0800
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b29f09c+56857d+vger.kernel.org+maxing.lan@bytedance.com>
Cc: "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
In-Reply-To: <20261222113706.1478467-1-maxing.lan@bytedance.com>
Content-Transfer-Encoding: 7bit
Message-Id: <20261222113706.1478467-5-maxing.lan@bytedance.com>
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
References: <20261222113706.1478467-1-maxing.lan@bytedance.com>
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>

Add KUnit regression tests in fs/ext4/fast_commit-test.c covering the
races and invariants introduced by the preceding three commits using
mocked journal cleanup callbacks and existing KUnit static stubs:

- Verify ext4_fc_cleanup() clears ongoing commit flags while draining
  both inode and dentry FC_Q_STAGING queues so subsequent tracking lands
  on FC_Q_MAIN, and full-commit cleanup drops stale staging dentry and
  inode updates covered by the committed tid while promoting newer ones.
- Exercise concurrent leader and waiter ext4_fc_commit() threads so
  updates staged during an in-flight fast commit are committed by a
  follow-up fast commit with valid TLV payloads and CRCs.
- Verify 64-bit batch counters do not wrap past 2^31 fallbacks or
  truncate across U32_MAX, and full-commit completion of an older
  transaction returns -EALREADY for that transaction's waiter without
  letting a newer transaction's waiter skip committing.
- Verify fallback cleanup without leaking ongoing flags or advancing
  j_fc_committed_tid, -EIO propagation on aborted journals, and
  jbd2_journal_abort() waking a waiter sleeping on j_fc_wait.
- Verify per-transaction ineligibility isolation, reserved-handle
  propagation via jbd2_journal_start_reserved(), detached-handle
  fallback, mixed-queue CREAT -EAGAIN fallback, and handleless
  create-only inode eviction racing with data flush.

Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
Changes in v4:
- Remove stub_fc_clear_commit_ongoing() and its static-stub counters
  after dropping the production wrapper in Patch 1.
- Assert observable post-cleanup invariants directly in
  test_fc_cleanup_and_stats() (jbd2_fc_commit_ongoing() cleared,
  FC_Q_STAGING drained, and subsequent tracking landing on FC_Q_MAIN)
  and count cleanups via atomic_t fc_cleanup_calls in
  test_j_fc_cleanup_cb().

 fs/ext4/fast_commit-test.c | 871 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 850 insertions(+), 21 deletions(-)

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index f1ae2bde37ee7..84738e0b26b98 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -8,7 +8,9 @@
 #include <linux/backing-dev.h>
 #include <linux/blkdev.h>
 #include <linux/buffer_head.h>
+#include <linux/completion.h>
 #include <linux/dcache.h>
+#include <linux/delay.h>
 #include <linux/fs.h>
 #include <linux/fs_context.h>
 #include <linux/iversion.h>
@@ -17,6 +19,7 @@
 #include <linux/mm.h>
 #include <linux/pagemap.h>
 #include <linux/quotaops.h>
+#include <linux/sched/task.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/string.h>
@@ -118,10 +121,18 @@ struct fc_test_ctx {
 	int fc_get_buf_calls;
 	bool fail_fc_wait_bufs;
 	int submit_inode_data_err;
+	struct inode *evict_on_submit_data;
 
 	unsigned int fc_submit_bh_calls;
 	unsigned int fc_submit_tail_calls;
 	unsigned int fc_flush_calls;
+	bool gate_flush;
+	struct completion flush_entered;
+	struct completion allow_flush;
+	unsigned int fallback_cleanup_calls;
+	unsigned int fallback_tid_mismatches;
+	unsigned int fallback_missing_full_flag;
+	atomic_t fc_cleanup_calls;
 	struct block_device *last_flushed_bdev;
 	unsigned int mark_inode_used_calls;
 	int last_marked_ino;
@@ -792,6 +803,11 @@ static int stub_fc_issue_flush(struct block_device *bdev)
 	struct kunit *test = kunit_get_current_test();
 	struct fc_test_ctx *ctx = test->priv;
 
+	if (READ_ONCE(ctx->gate_flush)) {
+		complete(&ctx->flush_entered);
+		if (!wait_for_completion_timeout(&ctx->allow_flush, 15 * HZ))
+			return -ETIMEDOUT;
+	}
 	ctx->fc_flush_calls++;
 	ctx->last_flushed_bdev = bdev;
 	return 0;
@@ -803,20 +819,46 @@ static int mock_submit_inode_data_buffers(struct jbd2_inode *jinode)
 	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
 	struct fc_test_ctx *ctx = container_of(sbi->s_es, struct fc_test_ctx, es);
 
+	if (ctx->evict_on_submit_data) {
+		struct inode *evict = ctx->evict_on_submit_data;
+
+		ctx->evict_on_submit_data = NULL;
+		ext4_fc_del_evict(evict);
+	}
 	return ctx->submit_inode_data_err;
 }
 
 /*
  * Wrapper for journal->j_fc_cleanup_callback used during ext4_fc_commit() tests.
- * Calls the real ext4_fc_cleanup() and, on fallback commits (tid != 0), marks
- * the mock transaction as committed so jbd2_complete_transaction() returns
+ * Calls the real ext4_fc_cleanup() and, on fallback commits (indicated by
+ * JBD2_FULL_COMMIT_ONGOING remaining set after fast-commit cleanup), marks the
+ * mock transaction as committed so jbd2_complete_transaction() returns
  * immediately without waiting for a kjournald2 thread.
  */
 static void test_j_fc_cleanup_cb(journal_t *journal, int full, tid_t tid)
 {
+	struct super_block *sb = journal->j_private;
+	struct ext4_sb_info *sbi = EXT4_SB(sb);
+	struct fc_test_ctx *ctx = container_of(sbi->s_es, struct fc_test_ctx, es);
+	bool expect_full = false;
+	u64 committed;
+
+	read_lock(&journal->j_state_lock);
+	committed = journal->j_fc_committed_tid;
+	if (!full && (journal->j_flags & JBD2_FAST_COMMIT_FALLBACK) &&
+	    (journal->j_flags & JBD2_FULL_COMMIT_ONGOING))
+		expect_full = true;
+	read_unlock(&journal->j_state_lock);
+
 	ext4_fc_cleanup_test(journal, full, tid);
-	if (!full && tid != 0) {
+	atomic_inc(&ctx->fc_cleanup_calls);
+	if (expect_full) {
 		write_lock(&journal->j_state_lock);
+		ctx->fallback_cleanup_calls++;
+		if (journal->j_fc_committed_tid != committed)
+			ctx->fallback_tid_mismatches++;
+		if (!(journal->j_flags & JBD2_FULL_COMMIT_ONGOING))
+			ctx->fallback_missing_full_flag++;
 		journal->j_commit_request = tid;
 		journal->j_commit_sequence = tid;
 		write_unlock(&journal->j_state_lock);
@@ -824,6 +866,62 @@ static void test_j_fc_cleanup_cb(journal_t *journal, int full, tid_t tid)
 	}
 }
 
+struct fc_waiter_ctx {
+	struct kunit *test;
+	journal_t *journal;
+	tid_t tid;
+	u64 committed;
+	int ret;
+	struct completion done;
+};
+
+static int fc_commit_waiter(void *arg)
+{
+	struct fc_waiter_ctx *w = arg;
+
+	if (kthread_should_stop()) {
+		complete(&w->done);
+		return 0;
+	}
+
+	/* Propagate KUnit test context so static stubs apply in this kthread */
+	current->kunit_test = w->test;
+	w->ret = ext4_fc_commit(w->journal, w->tid);
+	read_lock(&w->journal->j_state_lock);
+	w->committed = w->journal->j_fc_committed_tid;
+	read_unlock(&w->journal->j_state_lock);
+	current->kunit_test = NULL;
+	complete(&w->done);
+	return 0;
+}
+
+static int fc_begin_waiter(void *arg)
+{
+	struct fc_waiter_ctx *w = arg;
+
+	if (kthread_should_stop()) {
+		complete(&w->done);
+		return 0;
+	}
+
+	w->ret = jbd2_fc_begin_commit(w->journal, w->tid);
+	complete(&w->done);
+	return 0;
+}
+
+static int fc_waitq_count(wait_queue_head_t *wq)
+{
+	struct wait_queue_entry *entry;
+	unsigned long flags;
+	int count = 0;
+
+	spin_lock_irqsave(&wq->lock, flags);
+	list_for_each_entry(entry, &wq->head, entry)
+		count++;
+	spin_unlock_irqrestore(&wq->lock, flags);
+	return count;
+}
+
 /* --- Suite Setup & Teardown --- */
 
 static void fc_cleanup_all(void *priv)
@@ -975,6 +1073,7 @@ static int fast_commit_test_init(struct kunit *test)
 	rwlock_init(&ctx->journal.j_state_lock);
 	spin_lock_init(&ctx->journal.j_list_lock);
 	mutex_init(&ctx->journal.j_barrier);
+	mutex_init(&ctx->journal.j_abort_mutex);
 	lockdep_init_map(&ctx->journal.j_trans_commit_map, "jbd2_handle",
 			 &fc_test_commit_key, 0);
 	init_waitqueue_head(&ctx->journal.j_wait_transaction_locked);
@@ -986,6 +1085,10 @@ static int fast_commit_test_init(struct kunit *test)
 	atomic_set(&ctx->journal.j_reserved_credits, 0);
 	ctx->journal.j_private = sb;
 	ctx->journal.j_blocksize = TEST_BLK_SIZE;
+	ctx->journal.j_max_transaction_buffers = 64;
+	ctx->journal.j_revoke_records_per_block = 64;
+	ctx->journal.j_total_len = 256;
+	ctx->journal.j_free = 128;
 	ctx->journal.j_dev = &ctx->bdev;
 	ctx->journal.j_fs_dev = &ctx->bdev;
 	ctx->journal.j_flags = JBD2_BARRIER;
@@ -1196,6 +1299,13 @@ static void test_fc_mark_ineligible(struct kunit *test)
 	struct fc_test_ctx *ctx = test->priv;
 	struct super_block *sb = ctx->sb;
 	struct ext4_sb_info *sbi = ctx->sbi;
+	transaction_t *next_txn;
+	handle_t next_handle = {};
+
+	next_txn = kunit_kzalloc(test, sizeof(*next_txn), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, next_txn);
+	next_txn->t_tid = 11;
+	next_handle.h_transaction = next_txn;
 
 	/* 1) No-op when fast commit is disabled */
 	clear_opt2(sb, JOURNAL_FAST_COMMIT);
@@ -1206,28 +1316,97 @@ static void test_fc_mark_ineligible(struct kunit *test)
 			0);
 	set_opt2(sb, JOURNAL_FAST_COMMIT);
 
-	/* 2) Valid handle marks its transaction ineligible */
+	/*
+	 * 2) Valid handle marks only its own transaction ineligible (and
+	 *    records h_fc_ineligible on the handle for restart propagation);
+	 *    a handle belonging to a newer transaction remains eligible.
+	 */
 	ctx->running_txn.t_tid = 10;
 	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR, &ctx->handle);
 	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
+	KUNIT_EXPECT_TRUE(test, ctx->handle.h_fc_ineligible);
+	KUNIT_EXPECT_FALSE(test, ext4_fc_handle_eligible(sb, &ctx->handle));
+	KUNIT_EXPECT_TRUE(test, ext4_fc_handle_eligible(sb, &next_handle));
+	KUNIT_EXPECT_TRUE(test, jbd2_fc_journal_ineligible(&ctx->journal));
 	KUNIT_EXPECT_EQ(test,
 			fc_reason_count(sbi, EXT4_FC_REASON_XATTR),
 			1);
 
-	/* 3) NULL handle marks the running transaction when present */
-	ctx->running_txn.t_fc_ineligible = false;
+	/* Switching running transaction to next_txn restores eligibility */
+	ctx->journal.j_running_transaction = next_txn;
+	KUNIT_EXPECT_FALSE(test, jbd2_fc_journal_ineligible(&ctx->journal));
+
+	/*
+	 * 3) Reserved handles record h_fc_ineligible without touching
+	 *    next_txn (h_transaction aliases h_journal), and attaching the
+	 *    reserved handle via jbd2_journal_start_reserved() propagates
+	 *    h_fc_ineligible onto the target transaction; detached handles
+	 *    conservatively mark j_running_transaction rather than dropping
+	 *    the mark.
+	 */
+	KUNIT_EXPECT_FALSE(test, ext4_fc_handle_eligible(sb, NULL));
+	KUNIT_EXPECT_FALSE(test, ext4_fc_handle_eligible(sb, ERR_PTR(-ENOMEM)));
+	{
+		handle_t *parent, *rsv;
+		handle_t detached_handle = {};
+
+		next_txn->t_journal = &ctx->journal;
+		next_txn->t_state = T_RUNNING;
+		next_txn->t_expires = jiffies + HZ * 60;
+		atomic_set(&next_txn->t_updates, 0);
+		atomic_set(&next_txn->t_outstanding_credits, 0);
+		atomic_set(&next_txn->t_outstanding_revokes, 0);
+		atomic_set(&next_txn->t_handle_count, 0);
+
+		parent = jbd2__journal_start(&ctx->journal, 1, 2, 0,
+					     GFP_NOFS, 0, 0);
+		KUNIT_ASSERT_FALSE(test, IS_ERR(parent));
+		rsv = parent->h_rsv_handle;
+		parent->h_rsv_handle = NULL;
+		KUNIT_ASSERT_EQ(test, jbd2_journal_stop(parent), 0);
+		KUNIT_ASSERT_NOT_NULL(test, rsv);
+
+		KUNIT_EXPECT_FALSE(test, ext4_fc_handle_eligible(sb, rsv));
+		ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR, rsv);
+		KUNIT_EXPECT_TRUE(test, rsv->h_fc_ineligible);
+		KUNIT_EXPECT_FALSE(test, next_txn->t_fc_ineligible);
+
+		KUNIT_ASSERT_EQ(test, jbd2_journal_start_reserved(rsv, 0, 0),
+				0);
+		KUNIT_EXPECT_PTR_EQ(test, rsv->h_transaction, next_txn);
+		KUNIT_EXPECT_TRUE(test, next_txn->t_fc_ineligible);
+		KUNIT_ASSERT_EQ(test, jbd2_journal_stop(rsv), 0);
+		next_txn->t_fc_ineligible = false;
+
+		KUNIT_EXPECT_FALSE(test,
+				   ext4_fc_handle_eligible(sb, &detached_handle));
+		ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR,
+					&detached_handle);
+		KUNIT_EXPECT_TRUE(test, detached_handle.h_fc_ineligible);
+		KUNIT_EXPECT_TRUE(test, next_txn->t_fc_ineligible);
+		next_txn->t_fc_ineligible = false;
+	}
+
+	/* 4) NULL handle marks journal->j_running_transaction when present */
 	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_NOMEM, NULL);
-	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
+	KUNIT_EXPECT_TRUE(test, next_txn->t_fc_ineligible);
+	KUNIT_EXPECT_TRUE(test, jbd2_fc_journal_ineligible(&ctx->journal));
 	KUNIT_EXPECT_EQ(test,
 			fc_reason_count(sbi, EXT4_FC_REASON_NOMEM),
 			1);
 
-	/* 4) No running transaction leaves ineligibility for the next one */
+	/*
+	 * 5) NULL handle with no running transaction sets sticky
+	 *    JBD2_FAST_COMMIT_INELIGIBLE_NEXT so ineligibility is never
+	 *    dropped.
+	 */
 	ctx->journal.j_running_transaction = NULL;
+	KUNIT_EXPECT_FALSE(test, jbd2_fc_journal_ineligible(&ctx->journal));
 	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_RENAME_DIR, NULL);
 	KUNIT_EXPECT_TRUE(test,
 			  (ctx->journal.j_flags &
 			   JBD2_FAST_COMMIT_INELIGIBLE_NEXT) != 0);
+	KUNIT_EXPECT_TRUE(test, jbd2_fc_journal_ineligible(&ctx->journal));
 	KUNIT_EXPECT_EQ(test,
 			fc_reason_count(sbi, EXT4_FC_REASON_RENAME_DIR),
 			1);
@@ -1733,6 +1912,34 @@ static void test_fc_snapshot_inode_and_ranges(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test,
 			  ext4_test_inode_state(file2, EXT4_STATE_FC_COMMITTING));
 	KUNIT_EXPECT_NOT_NULL(test, EXT4_I(file2)->i_fc_snap);
+
+	/*
+	 * 8) Mixed-queue CREAT inode: file2's CREAT is on s_fc_dentry_q[MAIN]
+	 *    while file2->i_fc_list is on s_fc_q[STAGING] (so ordered data
+	 *    flush did not cover file2).  ext4_fc_snapshot_inodes() must fall
+	 *    back with -EAGAIN and clear EXT4_STATE_FC_COMMITTING on earlier
+	 *    inodes rather than skipping pinning or committing unflushed data.
+	 */
+	ext4_clear_inode_state(file1, EXT4_STATE_FC_COMMITTING);
+	ext4_clear_inode_state(file2, EXT4_STATE_FC_COMMITTING);
+	ext4_fc_free_inode_snap_test(file1);
+	ext4_fc_free_inode_snap_test(file2);
+	list_add_tail(&EXT4_I(file2)->i_fc_list, &sbi->s_fc_q[FC_Q_STAGING]);
+
+	snap_err = EXT4_FC_SNAP_ERR_NONE;
+	KUNIT_EXPECT_EQ(test,
+			ext4_fc_snapshot_inodes_test(&ctx->journal, inodes, 2,
+						     &nr_inodes, &nr_ranges,
+						     &snap_err),
+			-EAGAIN);
+	KUNIT_EXPECT_FALSE(test,
+			   ext4_test_inode_state(file1,
+						 EXT4_STATE_FC_COMMITTING));
+	KUNIT_EXPECT_FALSE(test,
+			   ext4_test_inode_state(file2,
+						 EXT4_STATE_FC_COMMITTING));
+	KUNIT_EXPECT_NULL(test, EXT4_I(file2)->i_fc_snap);
+	list_del_init(&EXT4_I(file2)->i_fc_list);
 	kvfree(inodes);
 }
 
@@ -1748,8 +1955,10 @@ static void test_fc_cleanup_and_stats(struct kunit *test)
 	struct ext4_sb_info *sbi = ctx->sbi;
 	struct inode *file1 = get_mock_inode(ctx, TEST_FILE1_INO);
 	struct inode *file2 = get_mock_inode(ctx, TEST_FILE2_INO);
+	struct inode *dir = get_mock_inode(ctx, TEST_DIR_INO);
 	struct ext4_inode_info *ei1 = EXT4_I(file1);
 	struct ext4_inode_info *ei2 = EXT4_I(file2);
+	struct dentry d_parent, d_staged;
 	struct seq_file seq = {};
 	char *buf;
 
@@ -1757,6 +1966,9 @@ static void test_fc_cleanup_and_stats(struct kunit *test)
 	 * 1) Fast commit cleanup (full = 0):
 	 *    - file1 (no FC_REQUEUE) is removed from FC_Q_MAIN and reset.
 	 *    - file2 (FC_REQUEUE set) is requeued and preserves its range.
+	 *    - Ongoing flags are cleared inside ext4_fc_cleanup() after
+	 *      draining FC_Q_STAGING, so subsequent tracking lands on
+	 *      FC_Q_MAIN rather than stranding on FC_Q_STAGING.
 	 */
 	ctx->running_txn.t_tid = 10;
 	ext4_fc_track_range(&ctx->handle, file1, 2, 5);
@@ -1766,7 +1978,17 @@ static void test_fc_cleanup_and_stats(struct kunit *test)
 	ext4_set_inode_state(file2, EXT4_STATE_FC_REQUEUE);
 	sbi->s_fc_bytes = 512;
 
+	ctx->journal.j_flags |= JBD2_FAST_COMMIT_ONGOING;
+	init_mock_dentry(&d_parent, NULL, "dir", dir, sb);
+	init_mock_dentry(&d_staged, &d_parent, "staged", file2, sb);
+	ext4_fc_track_link(&ctx->handle, file2, &d_staged);
+	KUNIT_EXPECT_FALSE(test, list_empty(&sbi->s_fc_dentry_q[FC_Q_STAGING]));
+
 	ext4_fc_cleanup_test(&ctx->journal, 0, 10);
+	KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
+	KUNIT_EXPECT_TRUE(test, list_empty(&sbi->s_fc_q[FC_Q_STAGING]));
+	KUNIT_EXPECT_TRUE(test, list_empty(&sbi->s_fc_dentry_q[FC_Q_STAGING]));
+	KUNIT_EXPECT_FALSE(test, list_empty(&sbi->s_fc_dentry_q[FC_Q_MAIN]));
 	KUNIT_EXPECT_TRUE(test, list_empty(&ei1->i_fc_list));
 	KUNIT_EXPECT_EQ(test, ei1->i_fc_lblk_len, 0U);
 	KUNIT_EXPECT_FALSE(test, list_empty(&ei2->i_fc_list));
@@ -1783,23 +2005,77 @@ static void test_fc_cleanup_and_stats(struct kunit *test)
 	 * 2) Full commit cleanup (full = 1):
 	 *    - Inodes with i_sync_tid > tid are requeued; inodes with
 	 *      i_sync_tid <= tid are removed and reset.
+	 *    - Staging dentry and inode updates with tid <= committed tid are
+	 *      dropped while newer staging updates (> tid) are promoted to
+	 *      FC_Q_MAIN.
 	 *    - Cleanup never clears t_fc_ineligible on the running transaction.
 	 *    - s_fc_bytes is reset to 0.
 	 */
 	ctx->running_txn.t_tid = 15;
 	ext4_fc_track_range(&ctx->handle, file1, 1, 3);
-	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR, &ctx->handle);
-
-	/* Full commit of TID 10: file2 (tid 10) removed, file1 (tid 15) kept */
-	ext4_fc_cleanup_test(&ctx->journal, 1, 10);
-	KUNIT_EXPECT_TRUE(test, list_empty(&ei2->i_fc_list));
+	/* Cleanup cleared ongoing flags, so file1 lands on FC_Q_MAIN. */
+	KUNIT_EXPECT_TRUE(test, list_empty(&sbi->s_fc_q[FC_Q_STAGING]));
 	KUNIT_EXPECT_FALSE(test, list_empty(&ei1->i_fc_list));
-	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
-	KUNIT_EXPECT_EQ(test, sbi->s_fc_bytes, 0U);
 
-	/* Full commit of TID 15 removes file1 and keeps t_fc_ineligible */
-	ext4_fc_cleanup_test(&ctx->journal, 1, 15);
-	KUNIT_EXPECT_TRUE(test, list_empty(&ei1->i_fc_list));
+	/*
+	 * Stage stale (TID 10) and newer (TID 15) dentry and inode updates
+	 * while JBD2_FULL_COMMIT_ONGOING is set.
+	 */
+	ctx->journal.j_flags |= JBD2_FULL_COMMIT_ONGOING;
+	{
+		struct inode *stale_file, *newer_file;
+		struct ext4_fc_dentry_update *fc_dentry;
+
+		init_mock_inode_slot(ctx, &ctx->inodes[5], 16, S_IFREG | 0644);
+		init_mock_inode_slot(ctx, &ctx->inodes[6], 17, S_IFREG | 0644);
+		stale_file = &ctx->inodes[5].ei.vfs_inode;
+		newer_file = &ctx->inodes[6].ei.vfs_inode;
+
+		init_mock_dentry(&d_staged, &d_parent, "stale_link", file2, sb);
+		ctx->running_txn.t_tid = 10;
+		ext4_fc_track_link(&ctx->handle, file2, &d_staged);
+		ext4_fc_track_range(&ctx->handle, stale_file, 4, 6);
+		init_mock_dentry(&d_staged, &d_parent, "newer_link", file1, sb);
+		ctx->running_txn.t_tid = 15;
+		ext4_fc_track_link(&ctx->handle, file1, &d_staged);
+		ext4_fc_track_range(&ctx->handle, newer_file, 7, 9);
+		KUNIT_EXPECT_FALSE(test, list_empty(&sbi->s_fc_q[FC_Q_STAGING]));
+		ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR, &ctx->handle);
+
+		/* Full commit of TID 10: stale main/staging dropped, newer kept */
+		ext4_fc_cleanup_test(&ctx->journal, 1, 10);
+		KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
+		KUNIT_EXPECT_TRUE(test, list_empty(&ei2->i_fc_list));
+		KUNIT_EXPECT_FALSE(test, list_empty(&ei1->i_fc_list));
+		KUNIT_EXPECT_TRUE(test,
+				  list_empty(&EXT4_I(stale_file)->i_fc_list));
+		KUNIT_EXPECT_EQ(test, EXT4_I(stale_file)->i_fc_lblk_len, 0U);
+		KUNIT_EXPECT_FALSE(test,
+				   list_empty(&EXT4_I(newer_file)->i_fc_list));
+		KUNIT_EXPECT_EQ(test, EXT4_I(newer_file)->i_fc_lblk_start, 7U);
+		KUNIT_EXPECT_TRUE(test, list_empty(&sbi->s_fc_q[FC_Q_STAGING]));
+		KUNIT_EXPECT_TRUE(test,
+				  list_empty(&sbi->s_fc_dentry_q[FC_Q_STAGING]));
+		KUNIT_ASSERT_FALSE(test,
+				   list_empty(&sbi->s_fc_dentry_q[FC_Q_MAIN]));
+		fc_dentry = list_first_entry(&sbi->s_fc_dentry_q[FC_Q_MAIN],
+					     struct ext4_fc_dentry_update,
+					     fcd_list);
+		KUNIT_EXPECT_EQ(test, fc_dentry->fcd_tid, 15U);
+		KUNIT_EXPECT_TRUE(test,
+				  list_is_singular(&sbi->s_fc_dentry_q[FC_Q_MAIN]));
+		KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
+		KUNIT_EXPECT_EQ(test, sbi->s_fc_bytes, 0U);
+
+		/* Full commit of TID 15: remaining newer inodes removed */
+		ext4_fc_cleanup_test(&ctx->journal, 1, 15);
+		KUNIT_EXPECT_TRUE(test, list_empty(&ei1->i_fc_list));
+		KUNIT_EXPECT_TRUE(test,
+				  list_empty(&EXT4_I(newer_file)->i_fc_list));
+	}
+
+	/* Fast commit cleanup also keeps t_fc_ineligible */
+	ext4_fc_cleanup_test(&ctx->journal, 0, 15);
 	KUNIT_EXPECT_TRUE(test, ctx->running_txn.t_fc_ineligible);
 	ctx->running_txn.t_fc_ineligible = false;
 	ctx->handle.h_fc_ineligible = 0;
@@ -1854,6 +2130,229 @@ static void test_fc_cleanup_and_stats(struct kunit *test)
  * =========================================================================
  */
 
+static noinline void test_fc_commit_waiter_edges(struct kunit *test,
+						 struct fc_test_ctx *ctx)
+{
+	/*
+	 * 64-bit fast commit batch counters must neither wrap past 2^31
+	 * consecutive fallbacks nor truncate across U32_MAX.
+	 */
+	{
+		u64 saved_run = ctx->journal.j_fc_running_tid;
+		u64 saved_com = ctx->journal.j_fc_committed_tid;
+
+		write_lock(&ctx->journal.j_state_lock);
+		ctx->journal.j_fc_committed_tid = 0;
+		ctx->journal.j_fc_running_tid = (1ULL << 31) + 1;
+		write_unlock(&ctx->journal.j_state_lock);
+
+		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10),
+				0);
+		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit(&ctx->journal), 0);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
+				(1ULL << 31) + 2);
+
+		write_lock(&ctx->journal.j_state_lock);
+		ctx->journal.j_fc_committed_tid = (u64)U32_MAX;
+		ctx->journal.j_fc_running_tid = (u64)U32_MAX + 1;
+		write_unlock(&ctx->journal.j_state_lock);
+
+		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10),
+				0);
+		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit(&ctx->journal), 0);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
+				(u64)U32_MAX + 2);
+
+		write_lock(&ctx->journal.j_state_lock);
+		ctx->journal.j_fc_running_tid = saved_run;
+		ctx->journal.j_fc_committed_tid = saved_com;
+		write_unlock(&ctx->journal.j_state_lock);
+	}
+
+	/*
+	 * Full commit of an older transaction (tid 10) must satisfy a waiter
+	 * for tid 10 (-EALREADY) without allowing a waiter for a newer
+	 * transaction (tid 11) to skip committing.
+	 */
+	{
+		struct fc_waiter_ctx *w;
+		struct task_struct *t[2] = {};
+		unsigned long deadline;
+		bool created_ok = true, wq_ok, done[2] = {}, done_ok = true;
+		int i, end_ret = 0;
+
+		w = kunit_kcalloc(test, 2, sizeof(*w), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, w);
+		for (i = 0; i < 2; i++) {
+			w[i].test = test;
+			w[i].journal = &ctx->journal;
+			w[i].tid = (i == 0) ? 10 : 11;
+			init_completion(&w[i].done);
+		}
+
+		write_lock(&ctx->journal.j_state_lock);
+		ctx->journal.j_commit_sequence = 9;
+		WRITE_ONCE(ctx->journal.j_flags,
+			   ctx->journal.j_flags | JBD2_FULL_COMMIT_ONGOING);
+		write_unlock(&ctx->journal.j_state_lock);
+
+		t[0] = kthread_create(fc_begin_waiter, &w[0], "fc_old_txn");
+		if (IS_ERR(t[0])) {
+			created_ok = false;
+			t[0] = NULL;
+		} else {
+			get_task_struct(t[0]);
+		}
+		if (created_ok) {
+			t[1] = kthread_create(fc_begin_waiter, &w[1],
+					      "fc_new_txn");
+			if (IS_ERR(t[1])) {
+				created_ok = false;
+				t[1] = NULL;
+			} else {
+				get_task_struct(t[1]);
+			}
+		}
+
+		if (created_ok) {
+			wake_up_process(t[0]);
+			wake_up_process(t[1]);
+
+			deadline = jiffies + msecs_to_jiffies(5000);
+			while (fc_waitq_count(&ctx->journal.j_fc_wait) < 2 &&
+			       time_before(jiffies, deadline))
+				usleep_range(500, 1000);
+			wq_ok = (fc_waitq_count(&ctx->journal.j_fc_wait) == 2);
+
+			write_lock(&ctx->journal.j_state_lock);
+			ctx->journal.j_commit_sequence = 10;
+			write_unlock(&ctx->journal.j_state_lock);
+			jbd2_fc_clear_commit_ongoing(&ctx->journal, 1);
+			wake_up(&ctx->journal.j_fc_wait);
+
+			for (i = 0; i < 2; i++) {
+				done[i] = wait_for_completion_timeout(&w[i].done,
+								      msecs_to_jiffies(5000)) > 0;
+				if (!done[i])
+					done_ok = false;
+			}
+			if (!done_ok) {
+				write_lock(&ctx->journal.j_state_lock);
+				ctx->journal.j_commit_sequence = 11;
+				write_unlock(&ctx->journal.j_state_lock);
+				jbd2_fc_clear_commit_ongoing(&ctx->journal, 1);
+				wake_up(&ctx->journal.j_fc_wait);
+				for (i = 0; i < 2; i++) {
+					if (!done[i])
+						wait_for_completion_timeout(&w[i].done,
+									    msecs_to_jiffies(5000));
+				}
+			}
+		} else {
+			wq_ok = false;
+			jbd2_fc_clear_commit_ongoing(&ctx->journal, 1);
+			wake_up(&ctx->journal.j_fc_wait);
+		}
+
+		for (i = 0; i < 2; i++) {
+			if (t[i])
+				kthread_stop_put(t[i]);
+		}
+		if (created_ok && done_ok && w[1].ret == 0)
+			end_ret = jbd2_fc_end_commit(&ctx->journal);
+		else
+			jbd2_fc_clear_commit_ongoing(&ctx->journal, 1);
+		write_lock(&ctx->journal.j_state_lock);
+		ctx->journal.j_commit_sequence = 9;
+		write_unlock(&ctx->journal.j_state_lock);
+
+		KUNIT_ASSERT_TRUE(test, created_ok);
+		KUNIT_ASSERT_TRUE(test, wq_ok);
+		KUNIT_ASSERT_TRUE(test, done_ok);
+		KUNIT_EXPECT_EQ(test, w[0].ret, -EALREADY);
+		KUNIT_EXPECT_EQ(test, w[1].ret, 0);
+		KUNIT_EXPECT_EQ(test, end_ret, 0);
+	}
+
+	/*
+	 * jbd2_journal_abort() must wake a waiter sleeping on j_fc_wait while
+	 * an ongoing fast commit has not yet finished.
+	 */
+	{
+		struct fc_waiter_ctx *abort_w;
+		struct buffer_head *jsb_bh;
+		journal_superblock_t *jsb;
+		struct task_struct *t_abort = NULL;
+		unsigned long deadline;
+		bool created_ok = false, wq_ok = false, done_ok = false;
+		int fallback_ret;
+
+		abort_w = kunit_kzalloc(test, sizeof(*abort_w), GFP_KERNEL);
+		jsb_bh = kunit_kzalloc(test, sizeof(*jsb_bh), GFP_KERNEL);
+		jsb = kunit_kzalloc(test, sizeof(*jsb), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, abort_w);
+		KUNIT_ASSERT_NOT_NULL(test, jsb_bh);
+		KUNIT_ASSERT_NOT_NULL(test, jsb);
+
+		abort_w->test = test;
+		abort_w->journal = &ctx->journal;
+		abort_w->tid = 10;
+		init_completion(&abort_w->done);
+
+		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10),
+				0);
+		t_abort = kthread_create(fc_begin_waiter, abort_w,
+					 "fc_abort_wait");
+		if (!IS_ERR(t_abort)) {
+			created_ok = true;
+			get_task_struct(t_abort);
+			wake_up_process(t_abort);
+
+			deadline = jiffies + msecs_to_jiffies(5000);
+			while (fc_waitq_count(&ctx->journal.j_fc_wait) < 1 &&
+			       time_before(jiffies, deadline))
+				usleep_range(500, 1000);
+			wq_ok = (fc_waitq_count(&ctx->journal.j_fc_wait) == 1);
+
+			/* Unmapped j_sb_buffer makes jbd2_write_superblock() a no-op */
+			ctx->journal.j_sb_buffer = jsb_bh;
+			ctx->journal.j_superblock = jsb;
+			jbd2_journal_abort(&ctx->journal, -EIO);
+
+			/* Waiter must wake and return -EIO before leader finishes */
+			done_ok = wait_for_completion_timeout(&abort_w->done,
+							      msecs_to_jiffies(5000)) > 0;
+		} else {
+			t_abort = NULL;
+		}
+
+		fallback_ret = jbd2_fc_end_commit_fallback(&ctx->journal);
+		if (t_abort) {
+			if (!done_ok) {
+				wake_up(&ctx->journal.j_fc_wait);
+				wait_for_completion_timeout(&abort_w->done,
+							    msecs_to_jiffies(5000));
+			}
+			kthread_stop_put(t_abort);
+		}
+
+		ctx->journal.j_sb_buffer = NULL;
+		ctx->journal.j_superblock = NULL;
+		write_lock(&ctx->journal.j_state_lock);
+		WRITE_ONCE(ctx->journal.j_flags,
+			   ctx->journal.j_flags & ~JBD2_ABORT);
+		ctx->journal.j_errno = 0;
+		ctx->journal.j_commit_request = 9;
+		write_unlock(&ctx->journal.j_state_lock);
+
+		KUNIT_ASSERT_TRUE(test, created_ok);
+		KUNIT_ASSERT_TRUE(test, wq_ok);
+		KUNIT_ASSERT_TRUE(test, done_ok);
+		KUNIT_EXPECT_EQ(test, abort_w->ret, -EIO);
+		KUNIT_EXPECT_EQ(test, fallback_ret, -EIO);
+	}
+}
+
 static void test_fc_commit_paths(struct kunit *test)
 {
 	struct fc_test_ctx *ctx = test->priv;
@@ -1908,7 +2407,7 @@ static void test_fc_commit_paths(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test,
 			   ext4_test_inode_state(file1, EXT4_STATE_FC_FLUSHING_DATA));
 	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_failed_commits, 1UL);
-	ctx->journal.j_flags &= ~JBD2_FULL_COMMIT_ONGOING;
+	KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
 	WRITE_ONCE(ei1->jinode->i_flags, 0);
 	ctx->submit_inode_data_err = 0;
 
@@ -1921,7 +2420,7 @@ static void test_fc_commit_paths(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_ineligible_commits, 3UL);
 	/* Failed commits count does not increment on -EAGAIN */
 	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_failed_commits, 1UL);
-	ctx->journal.j_flags &= ~JBD2_FULL_COMMIT_ONGOING;
+	KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
 
 	/* 5) jbd2_fc_wait_bufs I/O failure (-EIO) records FAILED status */
 	ctx->journal.j_commit_sequence = 9;
@@ -1933,8 +2432,11 @@ static void test_fc_commit_paths(struct kunit *test)
 	ctx->fail_fc_wait_bufs = true;
 	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
 	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_failed_commits, 2UL);
-	ctx->journal.j_flags &= ~JBD2_FULL_COMMIT_ONGOING;
+	KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
 	ctx->fail_fc_wait_bufs = false;
+	KUNIT_EXPECT_EQ(test, ctx->fallback_cleanup_calls, 4U);
+	KUNIT_EXPECT_EQ(test, ctx->fallback_tid_mismatches, 0U);
+	KUNIT_EXPECT_EQ(test, ctx->fallback_missing_full_flag, 0U);
 
 	/*
 	 * 6) Two consecutive successful fast commits in the same TID, with an
@@ -1973,6 +2475,333 @@ static void test_fc_commit_paths(struct kunit *test)
 	memcpy(&tl, ctx->fc_buf_data[1], EXT4_FC_TAG_BASE_LEN);
 	KUNIT_EXPECT_EQ(test, le16_to_cpu(tl.fc_tag), (u16)EXT4_FC_TAG_INODE);
 
+	/*
+	 * 7) Real leader ext4_fc_commit() concurrent with two waiters:
+	 *    - A leader thread enters ext4_fc_commit() for file1 and pauses in
+	 *      ext4_fc_issue_flush(); while ongoing, file2 is tracked onto
+	 *      FC_Q_STAGING and two waiters block in jbd2_fc_begin_commit().
+	 *    - When the leader completes, neither waiter skips; one runs a
+	 *      follow-up fast commit writing file2's INODE/TAIL/CRC, and the
+	 *      second skips with -EALREADY only after that follow-up finishes.
+	 */
+	{
+		struct inode *file2 = get_mock_inode(ctx, TEST_FILE2_INO);
+		struct fc_waiter_ctx *workers;
+		struct task_struct *t[3] = {};
+		int cleanup_before = atomic_read(&ctx->fc_cleanup_calls);
+		unsigned int bytes_before = sbi->s_fc_bytes;
+		unsigned int followup_blk = ctx->journal.j_fc_off + 1;
+		u64 base_tid = ctx->journal.j_fc_running_tid;
+		struct ext4_fc_tl tail_tl;
+		struct ext4_fc_tail tail;
+		__le32 fc_ino;
+		u32 crc;
+		size_t tail_off;
+		unsigned long deadline;
+		int i;
+		bool leader_flushed, ready = false, followup_flushed = false;
+		bool timed_out = false;
+
+		workers = kunit_kcalloc(test, 3, sizeof(*workers), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, workers);
+
+		init_completion(&ctx->flush_entered);
+		init_completion(&ctx->allow_flush);
+		ext4_fc_track_inode(&ctx->handle, file1);
+
+		for (i = 0; i < 3; i++) {
+			workers[i].test = test;
+			workers[i].journal = &ctx->journal;
+			workers[i].tid = 10;
+			workers[i].ret = -EINVAL;
+			init_completion(&workers[i].done);
+			t[i] = kthread_create(fc_commit_waiter,
+					      &workers[i], "fc_work_%d", i);
+			if (IS_ERR(t[i])) {
+				while (--i >= 0)
+					kthread_stop_put(t[i]);
+				KUNIT_ASSERT_FALSE(test, true);
+			}
+			get_task_struct(t[i]);
+		}
+
+		WRITE_ONCE(ctx->gate_flush, true);
+		wake_up_process(t[0]);
+		leader_flushed = wait_for_completion_timeout(&ctx->flush_entered,
+							     5 * HZ);
+		if (leader_flushed) {
+			/* Queue file2 onto FC_Q_STAGING during leader FC */
+			ext4_fc_track_inode(&ctx->handle, file2);
+			KUNIT_EXPECT_FALSE(test,
+					   list_empty(&sbi->s_fc_q[FC_Q_STAGING]));
+			wake_up_process(t[1]);
+			wake_up_process(t[2]);
+
+			deadline = jiffies + 5 * HZ;
+			while (fc_waitq_count(&ctx->journal.j_fc_wait) < 2 &&
+			       time_before(jiffies, deadline))
+				usleep_range(500, 1000);
+			ready = fc_waitq_count(&ctx->journal.j_fc_wait) == 2;
+
+			/* Release only the leader so the follow-up pauses too */
+			reinit_completion(&ctx->flush_entered);
+			complete(&ctx->allow_flush);
+		} else {
+			WRITE_ONCE(ctx->gate_flush, false);
+			complete_all(&ctx->allow_flush);
+		}
+
+		if (leader_flushed && ready) {
+			followup_flushed =
+				wait_for_completion_timeout(&ctx->flush_entered,
+							    5 * HZ);
+			deadline = jiffies + 5 * HZ;
+			while (followup_flushed &&
+			       !fc_waitq_count(&ctx->journal.j_fc_wait) &&
+			       !completion_done(&workers[1].done) &&
+			       !completion_done(&workers[2].done) &&
+			       time_before(jiffies, deadline))
+				usleep_range(500, 1000);
+			KUNIT_EXPECT_EQ(test,
+					fc_waitq_count(&ctx->journal.j_fc_wait), 1);
+			KUNIT_EXPECT_FALSE(test,
+					   completion_done(&workers[1].done));
+			KUNIT_EXPECT_FALSE(test,
+					   completion_done(&workers[2].done));
+		}
+		complete_all(&ctx->allow_flush);
+
+		for (i = 0; i < 3; i++) {
+			if ((i == 0 || leader_flushed) &&
+			    !wait_for_completion_timeout(&workers[i].done,
+							 5 * HZ)) {
+				timed_out = true;
+				write_lock(&ctx->journal.j_state_lock);
+				WRITE_ONCE(ctx->journal.j_flags,
+					   ctx->journal.j_flags | JBD2_ABORT);
+				write_unlock(&ctx->journal.j_state_lock);
+				wake_up(&ctx->journal.j_fc_wait);
+			}
+			kthread_stop_put(t[i]);
+		}
+		WRITE_ONCE(ctx->gate_flush, false);
+		if (timed_out) {
+			write_lock(&ctx->journal.j_state_lock);
+			WRITE_ONCE(ctx->journal.j_flags,
+				   ctx->journal.j_flags & ~JBD2_ABORT);
+			write_unlock(&ctx->journal.j_state_lock);
+		}
+		KUNIT_ASSERT_TRUE(test, leader_flushed);
+		KUNIT_ASSERT_TRUE(test, ready);
+		KUNIT_ASSERT_TRUE(test, followup_flushed);
+		KUNIT_ASSERT_FALSE(test, timed_out);
+		KUNIT_EXPECT_EQ(test, workers[0].ret, 0);
+		KUNIT_EXPECT_EQ(test, workers[1].ret, 0);
+		KUNIT_EXPECT_EQ(test, workers[2].ret, 0);
+		KUNIT_EXPECT_EQ(test, workers[1].committed, base_tid + 2);
+		KUNIT_EXPECT_EQ(test, workers[2].committed, base_tid + 2);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_running_tid,
+				base_tid + 2);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
+				base_tid + 2);
+		KUNIT_EXPECT_EQ(test, atomic_read(&ctx->fc_cleanup_calls),
+				cleanup_before + 2);
+		KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
+		KUNIT_EXPECT_EQ(test, sbi->s_fc_bytes,
+				bytes_before + 2 * TEST_BLK_SIZE);
+		KUNIT_EXPECT_TRUE(test, list_empty(&EXT4_I(file2)->i_fc_list));
+
+		/* Verify follow-up block carries file2's INODE and TAIL TLVs */
+		KUNIT_ASSERT_LT(test, followup_blk,
+				(unsigned int)TEST_MAX_FC_BUFS);
+		memcpy(&tl, ctx->fc_buf_data[followup_blk],
+		       EXT4_FC_TAG_BASE_LEN);
+		KUNIT_EXPECT_EQ(test, le16_to_cpu(tl.fc_tag),
+				(u16)EXT4_FC_TAG_INODE);
+		KUNIT_ASSERT_LE(test,
+				(size_t)(2 * EXT4_FC_TAG_BASE_LEN +
+					 le16_to_cpu(tl.fc_len) +
+					 sizeof(tail)),
+				(size_t)TEST_BLK_SIZE);
+		KUNIT_ASSERT_EQ(test, le16_to_cpu(tl.fc_len),
+				sizeof(fc_ino) + EXT4_GOOD_OLD_INODE_SIZE +
+				TEST_EXTRA_ISIZE);
+		memcpy(&fc_ino,
+		       ctx->fc_buf_data[followup_blk] + EXT4_FC_TAG_BASE_LEN,
+		       sizeof(fc_ino));
+		KUNIT_EXPECT_EQ(test, le32_to_cpu(fc_ino),
+				(u32)TEST_FILE2_INO);
+		memcpy(&tail_tl,
+		       ctx->fc_buf_data[followup_blk] + EXT4_FC_TAG_BASE_LEN +
+		       le16_to_cpu(tl.fc_len),
+		       EXT4_FC_TAG_BASE_LEN);
+		KUNIT_EXPECT_EQ(test, le16_to_cpu(tail_tl.fc_tag),
+				(u16)EXT4_FC_TAG_TAIL);
+		KUNIT_ASSERT_GE(test, (size_t)le16_to_cpu(tail_tl.fc_len),
+				sizeof(tail));
+		tail_off = 2 * EXT4_FC_TAG_BASE_LEN + le16_to_cpu(tl.fc_len);
+		KUNIT_ASSERT_EQ(test, tail_off + le16_to_cpu(tail_tl.fc_len),
+				(size_t)TEST_BLK_SIZE);
+		memcpy(&tail, ctx->fc_buf_data[followup_blk] + tail_off,
+		       sizeof(tail));
+		crc = ext4_chksum(0, ctx->fc_buf_data[followup_blk],
+				  tail_off + offsetof(struct ext4_fc_tail, fc_crc));
+		KUNIT_EXPECT_EQ(test, le32_to_cpu(tail.fc_crc), crc);
+		KUNIT_EXPECT_EQ(test, le32_to_cpu(tail.fc_tid), 10U);
+	}
+
+	/*
+	 * 8) Fallback edge cases:
+	 *    - Already-committed journal with no running transaction returns 0
+	 *      without advancing j_fc_committed_tid or leaking ongoing flags.
+	 *    - Aborted journal propagates -EIO without leaving ONGOING set,
+	 *      both with j_running_transaction present and when it is NULL.
+	 */
+	{
+		u64 committed_before = ctx->journal.j_fc_committed_tid;
+		u64 running_before = ctx->journal.j_fc_running_tid;
+
+		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10), 0);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_running_tid,
+				running_before + 1);
+		ctx->journal.j_commit_sequence = 10;
+		ctx->journal.j_running_transaction = NULL;
+		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit_fallback(&ctx->journal), 0);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
+				committed_before);
+		KUNIT_ASSERT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
+		KUNIT_ASSERT_EQ(test,
+				ctx->journal.j_flags & JBD2_FAST_COMMIT_FALLBACK,
+				0UL);
+
+		/* Aborted fallback with running transaction still present */
+		ctx->journal.j_commit_sequence = 9;
+		ctx->journal.j_running_transaction = &ctx->running_txn;
+		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10), 0);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_running_tid,
+				running_before + 2);
+		write_lock(&ctx->journal.j_state_lock);
+		WRITE_ONCE(ctx->journal.j_flags,
+			   ctx->journal.j_flags | JBD2_ABORT);
+		write_unlock(&ctx->journal.j_state_lock);
+		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit_fallback(&ctx->journal),
+				-EIO);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
+				committed_before);
+		KUNIT_ASSERT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
+		KUNIT_ASSERT_EQ(test,
+				ctx->journal.j_flags & JBD2_FAST_COMMIT_FALLBACK,
+				0UL);
+		write_lock(&ctx->journal.j_state_lock);
+		WRITE_ONCE(ctx->journal.j_flags,
+			   ctx->journal.j_flags & ~JBD2_ABORT);
+		write_unlock(&ctx->journal.j_state_lock);
+
+		/* Aborted fallback with j_running_transaction == NULL */
+		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10), 0);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_running_tid,
+				running_before + 3);
+		write_lock(&ctx->journal.j_state_lock);
+		WRITE_ONCE(ctx->journal.j_flags,
+			   ctx->journal.j_flags | JBD2_ABORT);
+		write_unlock(&ctx->journal.j_state_lock);
+		ctx->journal.j_running_transaction = NULL;
+		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit_fallback(&ctx->journal),
+				-EIO);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
+				committed_before);
+		KUNIT_ASSERT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
+		KUNIT_ASSERT_EQ(test,
+				ctx->journal.j_flags & JBD2_FAST_COMMIT_FALLBACK,
+				0UL);
+		write_lock(&ctx->journal.j_state_lock);
+		WRITE_ONCE(ctx->journal.j_flags,
+			   ctx->journal.j_flags & ~JBD2_ABORT);
+		write_unlock(&ctx->journal.j_state_lock);
+		ctx->journal.j_running_transaction = &ctx->running_txn;
+
+		/*
+		 * Normal FC ending while a full commit is already pending
+		 * (JBD2_FULL_COMMIT_ONGOING set without FALLBACK): clears only
+		 * FAST_COMMIT_ONGOING, advances j_fc_committed_tid, and keeps
+		 * JBD2_FULL_COMMIT_ONGOING set for the waiting full commit.
+		 */
+		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10), 0);
+		write_lock(&ctx->journal.j_state_lock);
+		WRITE_ONCE(ctx->journal.j_flags,
+			   ctx->journal.j_flags | JBD2_FULL_COMMIT_ONGOING);
+		write_unlock(&ctx->journal.j_state_lock);
+		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit(&ctx->journal), 0);
+		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
+				ctx->journal.j_fc_running_tid);
+		KUNIT_EXPECT_EQ(test,
+				ctx->journal.j_flags & JBD2_FAST_COMMIT_ONGOING,
+				0UL);
+		KUNIT_EXPECT_NE(test,
+				ctx->journal.j_flags & JBD2_FULL_COMMIT_ONGOING,
+				0UL);
+		jbd2_fc_clear_commit_ongoing(&ctx->journal, 1);
+		KUNIT_ASSERT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
+	}
+
+	/*
+	 * 9) Aborted journal propagates -EIO directly from ext4_fc_commit()
+	 *    even when j_running_transaction is NULL, and concurrent waiters
+	 *    handle full-commit tid boundaries and journal abort wakeups.
+	 */
+	write_lock(&ctx->journal.j_state_lock);
+	WRITE_ONCE(ctx->journal.j_flags, ctx->journal.j_flags | JBD2_ABORT);
+	write_unlock(&ctx->journal.j_state_lock);
+	ctx->journal.j_running_transaction = NULL;
+	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), -EIO);
+	write_lock(&ctx->journal.j_state_lock);
+	WRITE_ONCE(ctx->journal.j_flags, ctx->journal.j_flags & ~JBD2_ABORT);
+	write_unlock(&ctx->journal.j_state_lock);
+	ctx->journal.j_running_transaction = &ctx->running_txn;
+	test_fc_commit_waiter_edges(test, ctx);
+
+	/*
+	 * 10) Handleless eviction via ext4_fc_del_evict() on a create-only
+	 *     inode (tracked solely on i_fc_dilist) racing during data flush
+	 *     marks the transaction ineligible under s_fc_lock and cancels
+	 *     fast commit as INELIGIBLE before snapshotting.
+	 */
+	{
+		struct inode *dir = get_mock_inode(ctx, TEST_DIR_INO);
+		struct inode *subdir = get_mock_inode(ctx, TEST_SUBDIR_INO);
+		struct dentry d_parent, d_sub;
+		unsigned long commits_before = sbi->s_fc_stats.fc_num_commits;
+		unsigned long inelig_before = sbi->s_fc_stats.fc_ineligible_commits;
+		unsigned long failed_before = sbi->s_fc_stats.fc_failed_commits;
+
+		ctx->journal.j_commit_sequence = 9;
+		ctx->journal.j_commit_request = 9;
+		ctx->running_txn.t_tid = 10;
+		ctx->running_txn.t_fc_ineligible = false;
+		init_mock_dentry(&d_parent, NULL, "dir", dir, sb);
+		init_mock_dentry(&d_sub, &d_parent, "evicted_dir", subdir, sb);
+		ext4_fc_track_create(&ctx->handle, &d_sub);
+		KUNIT_EXPECT_TRUE(test, list_empty(&EXT4_I(subdir)->i_fc_list));
+		KUNIT_EXPECT_FALSE(test,
+				   list_empty(&EXT4_I(subdir)->i_fc_dilist));
+
+		ext4_fc_track_inode(&ctx->handle, file1);
+		WRITE_ONCE(ei1->jinode->i_flags, JI_WRITE_DATA);
+		ctx->evict_on_submit_data = subdir;
+		KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
+		KUNIT_EXPECT_TRUE(test,
+				  list_empty(&EXT4_I(subdir)->i_fc_dilist));
+		KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_num_commits,
+				commits_before);
+		KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_ineligible_commits,
+				inelig_before + 1);
+		KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_failed_commits,
+				failed_before);
+		KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
+		WRITE_ONCE(ei1->jinode->i_flags, 0);
+		ctx->running_txn.t_fc_ineligible = false;
+	}
+
 	ctx->journal.j_fs_dev = &ctx->bdev;
 }
 
-- 
2.39.5
