Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139580;
	b=y8xfvnkFpKEwVUY6SH1NG+dM3xgj0sMwmR1esQ0srB8qlOEJVO7e8OKPhO1JW4PlueX9
	 XzPFxQDfeKbItUVAMdcETB5pSNS0pVimA1z8DIQrR0iFcFG5D4fNjH7+CnAynOyEWogp1
	 IaQGD9I1h0dH22/fwjIVJQmOL205kdysjLR8llXa3vCcYVEkTa555vJav/MfO64aG28UI
	 JvsHkpa6Gity1vknHSXbYZ37Dc4o2Q7LAhG0NRXeHrdq0NROVkQrFdam2vxDCzz00r5cT
	 Fr5capNpteuIwK4EwZU5kMavRwHLy3vYLnUh9+xeXx1UEOZ8G0Ot/KerXTyi16Plkuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m+u21+6U3aymfMUPi7EqeX5D1Xhp8P7M7Cdjzs2+ucw=;
	b=EhLFZyp9Vldzw3wzzOCX5IBEKS2IaPrwjXt1KsesVuufSbzSdcY6hwbTJVVAC8NBrBKI
	 FSFWePNV++RWXyjJXO++tWFvI+YVGcW/JRcKDherKXTJUdD1ALdGMP2nQwBCmHeSIBUtu
	 6k3EebQ0eR+jyb3iFondZEN4gTxKDb6l+5C19O56XWYEX96w5fJ9fdsXvrttYZLCNg0mD
	 4mC5/H5+T8DcPOJ3jBjV97AIN7SYeYdbpwFqfKdrAOd4kZjWyptD0rUtzzVEWOauNbGLO
	 hcfLz/fGznUcYj6fFl+jedQLa+lXMg4Ya/V/4+IlXTpObERcOq5eUCXNgaCqiXImL6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=KcXsTuWp;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA19F606A32F
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA19F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=KcXsTuWp
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q76x032434
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139569; bh=m+u21+6U3aymfMUPi7EqeX5D1Xhp8P7M7Cdjzs2+ucw=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=KcXsTuWpi3ZuXYWaCb28Iv3lRxhVLVXfjG8FsQWQV4MgPHkspNfnZP8en4BlSiTsV
	 FyYRStnqjhtoGsnF95LiGETZf2dxHhWSpO7IRVHL33ob0pL3vWAK4Z2nxoPYJZu0wi
	 l5RI6qHWp/eqYPZKOisCg3FzfDaMNxivP1G/XYr9Tbmkv/+Gyj2iJuMoa5EmvHLIh/
	 16Fnh2Kie4ufVFM8EM7MMK4EcsAHxjm8WuLjxc+kOdcFy6jwWyI0FZU9E3N6hLGFzM
	 JFrvI+i0JeKTeBFE4xnCVUlyvnoSz+jw3SsbeFnC0IysdY7ecz32F7cPhuQnLe8RGc
	 eTeKxJKlRj96A==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id A02652E0140; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>
Subject: [PATCH 14/15] jbd2: add concurrency and anonymous-superblock KUnit tests
Date: Sun, 13 Dec 2026 00:26:00 -0500
Message-ID: <20261213052604.3026989-15-tytso@mit.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213052604.3026989-1-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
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

Add the 30 multi-thread ([2nd-thread], [pause-gate]) and anonymous VFS
superblock ([anon-sb]) KUnit tests across all five fs/jbd2 test suites,
and give the anonymous-superblock fixture an unregistered
writeback-capable BDI (bdi_alloc()) so filemap_fdatawrite_range()
invokes a_ops->writepages synchronously.

Signed-off-by: Theodore Ts'o <tytso@mit.edu>
---
 fs/jbd2/checkpoint-test.c  |  435 +++++++-
 fs/jbd2/commit-test.c      |  633 +++++++++++-
 fs/jbd2/jbd2-test-lib.c    |   12 +-
 fs/jbd2/journal-test.c     |  600 +++++++++++
 fs/jbd2/revoke-test.c      |  110 +++
 fs/jbd2/transaction-test.c | 1910 +++++++++++++++++++++++++++++++++++-
 6 files changed, 3688 insertions(+), 12 deletions(-)

diff --git a/fs/jbd2/checkpoint-test.c b/fs/jbd2/checkpoint-test.c
index 6424d2969aa9..f8e7e0652230 100644
--- a/fs/jbd2/checkpoint-test.c
+++ b/fs/jbd2/checkpoint-test.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * KUnit tests for fs/jbd2/checkpoint.c (single-thread behaviors).
+ * KUnit tests for fs/jbd2/checkpoint.c.
  */
 
 #include <kunit/resource.h>
@@ -16,6 +16,7 @@
 #include <linux/spinlock.h>
 #include <linux/string.h>
 #include <linux/wait.h>
+#include <linux/wait_bit.h>
 
 #include "jbd2-test-lib.h"
 
@@ -2396,6 +2397,433 @@ test_checkpoint_unmapped_sb_aborts_on_tail_cleanup(struct kunit *test)
 	}
 }
 
+/* Phase 8: concurrency ([2nd-thread], [pause-gate]) and [anon-sb] tests. */
+
+static int cp_p8_worker_force_commit_fn(void *arg)
+{
+	return jbd2_journal_force_commit(arg);
+}
+
+static int cp_p8_worker_do_checkpoint_fn(void *arg)
+{
+	journal_t *j = arg;
+	int ret;
+
+	mutex_lock_io(&j->j_checkpoint_mutex);
+	ret = jbd2_log_do_checkpoint(j);
+	mutex_unlock(&j->j_checkpoint_mutex);
+	return ret;
+}
+
+static int cp_p8_worker_wait_for_space_fn(void *arg)
+{
+	journal_t *j = arg;
+
+	write_lock(&j->j_state_lock);
+	__jbd2_log_wait_for_space(j);
+	write_unlock(&j->j_state_lock);
+	return 0;
+}
+
+static void test_remove_checkpoint_last_buf_non_finished_txn(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w;
+	struct buffer_head *bh;
+	struct journal_head *jh;
+	transaction_t *cp_txn = NULL;
+	int ret = -1, txn_state = -1;
+	bool only_buf = false;
+	bool list_empty_after = false;
+	bool txn_kept = false;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x81), 0);
+
+	bh = __getblk(fx->fs_disk->bdev, 10, JBD2_TEST_DEFAULT_BLKSIZE);
+	KUNIT_ASSERT_NOT_NULL(test, bh);
+
+	/* Pause kjournald2 in T_COMMIT_CALLBACK before T_FINISHED. */
+	jbd2_test_cb_gate_arm(&fx->commit_cb_gate);
+	w = jbd2_test_worker_start(test, fx, cp_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->commit_cb_gate,
+						     2 * HZ));
+
+	/* Clean the buffer so teardown sees no dirty page left behind. */
+	KUNIT_EXPECT_EQ(test, sync_dirty_buffer(bh), 0);
+
+	spin_lock(&fx->journal->j_list_lock);
+	cp_txn = fx->journal->j_checkpoint_transactions;
+	if (cp_txn && cp_txn->t_checkpoint_list) {
+		jh = cp_txn->t_checkpoint_list;
+		txn_state = cp_txn->t_state;
+		only_buf = (jh->b_cpnext == jh);
+
+		/*
+		 * Removing the last buffer of a non-T_FINISHED transaction
+		 * empties t_checkpoint_list and returns 0 without dropping or
+		 * freeing the transaction.
+		 */
+		ret = __jbd2_journal_remove_checkpoint(jh);
+		list_empty_after = (cp_txn->t_checkpoint_list == NULL);
+		txn_kept = (fx->journal->j_checkpoint_transactions == cp_txn);
+	}
+	spin_unlock(&fx->journal->j_list_lock);
+
+	KUNIT_EXPECT_NOT_NULL(test, cp_txn);
+	KUNIT_EXPECT_EQ(test, txn_state, T_COMMIT_CALLBACK);
+	KUNIT_EXPECT_TRUE(test, only_buf);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_TRUE(test, list_empty_after);
+	KUNIT_EXPECT_TRUE(test, txn_kept);
+	KUNIT_EXPECT_EQ(test,
+			percpu_counter_sum(&fx->journal->j_checkpoint_jh_count),
+			(s64)0);
+
+	/*
+	 * Releasing commit_cb_gate lets kjournald2 transition cp_txn to
+	 * T_FINISHED, observe t_checkpoint_list == NULL, and drop/free it.
+	 */
+	jbd2_test_cb_gate_release(&fx->commit_cb_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	spin_lock(&fx->journal->j_list_lock);
+	cp_txn = fx->journal->j_checkpoint_transactions;
+	spin_unlock(&fx->journal->j_list_lock);
+	KUNIT_EXPECT_NULL(test, cp_txn);
+
+	brelse(bh);
+}
+
+static void test_log_do_checkpoint_relogged_buffer_forces_commit(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w;
+	struct buffer_head *bh_a, *bh_b, *bh_first, *bh_second;
+	transaction_t *t1 = NULL;
+	tid_t t1_tid = 0, tail_seq;
+	handle_t *h;
+	u32 forced_count = 0;
+	bool flushed_first;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, true, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, true);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	bh_a = __getblk(fx->fs_disk->bdev, 10, JBD2_TEST_DEFAULT_BLKSIZE);
+	KUNIT_ASSERT_NOT_NULL(test, bh_a);
+	bh_b = __getblk(fx->fs_disk->bdev, 11, JBD2_TEST_DEFAULT_BLKSIZE);
+	if (!bh_b) {
+		brelse(bh_a);
+		KUNIT_FAIL_AND_ABORT(test, "__getblk(bh_b) failed");
+	}
+
+	/* Commit two dirty buffers in T1 so both sit on T1->t_checkpoint_list. */
+	h = jbd2_journal_start(fx->journal, 2);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T1) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bhs;
+	}
+	t1_tid = h->h_transaction->t_tid;
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh_a), 0);
+	memset(bh_a->b_data, 0x31, JBD2_TEST_DEFAULT_BLKSIZE);
+	set_buffer_uptodate(bh_a);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh_a), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh_b), 0);
+	memset(bh_b->b_data, 0x32, JBD2_TEST_DEFAULT_BLKSIZE);
+	set_buffer_uptodate(bh_b);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh_b), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	if (jbd2_journal_force_commit(fx->journal)) {
+		KUNIT_FAIL(test, "force_commit(T1) failed");
+		goto out_bhs;
+	}
+
+	/* Inspect checkpoint list order so the 2nd buffer is the relogged one. */
+	spin_lock(&fx->journal->j_list_lock);
+	t1 = fx->journal->j_checkpoint_transactions;
+	bh_first = t1 && t1->t_checkpoint_list ?
+		   jh2bh(t1->t_checkpoint_list) : NULL;
+	bh_second = t1 && t1->t_checkpoint_list ?
+		    jh2bh(t1->t_checkpoint_list->b_cpnext) : NULL;
+	spin_unlock(&fx->journal->j_list_lock);
+	if (!bh_first || !bh_second || bh_first == bh_second) {
+		KUNIT_FAIL(test, "unexpected T1 checkpoint list");
+		goto out_bhs;
+	}
+
+	/*
+	 * Relog bh_second in T2 and keep h open so kjournald2 cannot complete
+	 * T2 until we stop h; meanwhile jbd2_log_do_checkpoint() must batch
+	 * bh_first, flush that batch, bump cs_forced_to_close, request T2
+	 * commit, drop j_checkpoint_mutex, and sleep on j_wait_done_commit.
+	 */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T2) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bhs;
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh_second), 0);
+	memset(bh_second->b_data, 0x39, JBD2_TEST_DEFAULT_BLKSIZE);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh_second), 0);
+
+	jbd2_test_io_log_reset(fx->fs_disk);
+	w = jbd2_test_worker_start(test, fx, cp_p8_worker_do_checkpoint_fn,
+				   fx->journal);
+
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_worker_wait_wq(w,
+						   &fx->journal->j_wait_done_commit,
+						   2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&w->done));
+	KUNIT_EXPECT_FALSE(test,
+			   mutex_is_locked(&fx->journal->j_checkpoint_mutex));
+
+	flushed_first = jbd2_test_io_log_has(fx->fs_disk, JBD2_IO_WRITE, true,
+					     bh_first->b_blocknr, 0, true);
+	KUNIT_EXPECT_TRUE(test, flushed_first);
+
+	spin_lock(&fx->journal->j_list_lock);
+	if (fx->journal->j_checkpoint_transactions == t1)
+		forced_count = t1->t_chp_stats.cs_forced_to_close;
+	spin_unlock(&fx->journal->j_list_lock);
+	KUNIT_EXPECT_EQ(test, forced_count, 1U);
+
+	/* Stopping h lets T2 commit and unblocks jbd2_log_do_checkpoint(). */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	/* T1 is dropped and log tail advanced past T1. */
+	read_lock(&fx->journal->j_state_lock);
+	tail_seq = fx->journal->j_tail_sequence;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_TRUE(test, tid_gt(tail_seq, t1_tid));
+
+out_bhs:
+	brelse(bh_a);
+	brelse(bh_b);
+}
+
+static void test_log_do_checkpoint_locked_buffer_waits_and_retries(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w;
+	struct buffer_head *bh_a, *bh_b, *bh_first, *bh_locked;
+	transaction_t *t1, *cp_after;
+	handle_t *h;
+	unsigned long deadline;
+	int ref_before;
+	bool waiter_observed = false;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, true, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, true);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	bh_a = __getblk(fx->fs_disk->bdev, 12, JBD2_TEST_DEFAULT_BLKSIZE);
+	KUNIT_ASSERT_NOT_NULL(test, bh_a);
+	bh_b = __getblk(fx->fs_disk->bdev, 13, JBD2_TEST_DEFAULT_BLKSIZE);
+	if (!bh_b) {
+		brelse(bh_a);
+		KUNIT_FAIL_AND_ABORT(test, "__getblk(bh_b) failed");
+	}
+
+	h = jbd2_journal_start(fx->journal, 2);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T1) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bhs;
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh_a), 0);
+	memset(bh_a->b_data, 0x76, JBD2_TEST_DEFAULT_BLKSIZE);
+	set_buffer_uptodate(bh_a);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh_a), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh_b), 0);
+	memset(bh_b->b_data, 0x77, JBD2_TEST_DEFAULT_BLKSIZE);
+	set_buffer_uptodate(bh_b);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh_b), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	if (jbd2_journal_force_commit(fx->journal)) {
+		KUNIT_FAIL(test, "force_commit(T1) failed");
+		goto out_bhs;
+	}
+
+	spin_lock(&fx->journal->j_list_lock);
+	t1 = fx->journal->j_checkpoint_transactions;
+	bh_first = t1 && t1->t_checkpoint_list ?
+		   jh2bh(t1->t_checkpoint_list) : NULL;
+	bh_locked = t1 && t1->t_checkpoint_list ?
+		    jh2bh(t1->t_checkpoint_list->b_cpnext) : NULL;
+	spin_unlock(&fx->journal->j_list_lock);
+	if (!bh_first || !bh_locked || bh_first == bh_locked) {
+		KUNIT_FAIL(test, "unexpected T1 checkpoint list");
+		goto out_bhs;
+	}
+
+	/*
+	 * Lock bh_locked: worker batches bh_first, hits !trylock_buffer() on
+	 * bh_locked, bumps bh_locked->b_count, and sleeps in wait_on_buffer().
+	 */
+	ref_before = atomic_read(&bh_locked->b_count);
+	lock_buffer(bh_locked);
+
+	w = jbd2_test_worker_start(test, fx, cp_p8_worker_do_checkpoint_fn,
+				   fx->journal);
+
+	deadline = jiffies + 2 * HZ;
+	while (time_before(jiffies, deadline)) {
+		if (atomic_read(&bh_locked->b_count) > ref_before &&
+		    wq_has_sleeper(bit_waitqueue(&bh_locked->b_state,
+						 BH_Lock))) {
+			waiter_observed = true;
+			break;
+		}
+		if (completion_done(&w->done))
+			break;
+		cond_resched();
+		schedule_timeout_uninterruptible(1);
+	}
+
+	KUNIT_EXPECT_TRUE(test, waiter_observed);
+	KUNIT_EXPECT_FALSE(test, completion_done(&w->done));
+	KUNIT_EXPECT_EQ(test, atomic_read(&bh_locked->b_count),
+			ref_before + 1);
+
+	/* Unlock bh_locked so worker flushes batch, retries, and finishes T1. */
+	unlock_buffer(bh_locked);
+
+	/*
+	 * After completion, both the temporary wait_on_buffer() reference and
+	 * the detached journal_head (BH_JBD) reference must be released.
+	 */
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+	KUNIT_EXPECT_FALSE(test, buffer_jbd(bh_locked));
+	KUNIT_EXPECT_LE(test, atomic_read(&bh_locked->b_count),
+			ref_before - 1);
+	KUNIT_EXPECT_GE(test, atomic_read(&bh_locked->b_count), 1);
+
+	spin_lock(&fx->journal->j_list_lock);
+	cp_after = fx->journal->j_checkpoint_transactions;
+	spin_unlock(&fx->journal->j_list_lock);
+	KUNIT_EXPECT_NULL(test, cp_after);
+
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 12)[0], (u8)0x76);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 13)[0], (u8)0x77);
+
+out_bhs:
+	brelse(bh_a);
+	brelse(bh_b);
+}
+
+static void test_log_wait_for_space_tail_stuck_waits_committing_txn(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w_wait;
+	tid_t tid1 = 0;
+	unsigned long delta = 0, target_free;
+	unsigned long space_left;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/*
+	 * Start T1 asynchronously via jbd2_journal_start_commit() (so nobody
+	 * else sleeps on j_wait_done_commit) and pause T1 in T_COMMIT_JFLUSH
+	 * on the synchronous commit record. T1 has t_tid == j_tail_sequence
+	 * and j_checkpoint_transactions == NULL.
+	 */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 14, 0x91), 0);
+
+	jbd2_test_gate_arm(fx->j_disk, JBD2_IO_WRITE, false, 0,
+			   REQ_PREFLUSH | REQ_FUA);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, &tid1), 1);
+	KUNIT_EXPECT_NE(test, tid1, 0U);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fx->j_disk, 2 * HZ));
+
+	/*
+	 * Temporarily lower j_free so jbd2_log_space_left() is below
+	 * j_max_transaction_buffers while keeping j_free well above 1.
+	 * Because j_checkpoint_transactions == NULL and T1->t_tid ==
+	 * j_tail_sequence, jbd2_cleanup_journal_tail() returns 1 (tail stuck)
+	 * and __jbd2_log_wait_for_space() must drop j_checkpoint_mutex and be
+	 * the sole waiter sleeping on j_wait_done_commit waiting for T1.
+	 */
+	target_free = fx->journal->j_max_transaction_buffers;
+	write_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_free > target_free) {
+		delta = fx->journal->j_free - target_free;
+		fx->journal->j_free -= delta;
+	}
+	space_left = jbd2_log_space_left(fx->journal);
+	write_unlock(&fx->journal->j_state_lock);
+
+	KUNIT_EXPECT_LT(test, space_left,
+			(unsigned long)fx->journal->j_max_transaction_buffers);
+
+	w_wait = jbd2_test_worker_start(test, fx,
+					cp_p8_worker_wait_for_space_fn,
+					fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_worker_wait_wq(w_wait,
+						   &fx->journal->j_wait_done_commit,
+						   2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&w_wait->done));
+	KUNIT_EXPECT_FALSE(test,
+			   mutex_is_locked(&fx->journal->j_checkpoint_mutex));
+
+	/* Always restore j_free and release gate before joining worker. */
+	write_lock(&fx->journal->j_state_lock);
+	fx->journal->j_free += delta;
+	write_unlock(&fx->journal->j_state_lock);
+	jbd2_test_gate_release(fx->j_disk);
+
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w_wait, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, tid1), 0);
+	KUNIT_EXPECT_EQ(test, w_wait->ret, 0);
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_FALSE(test,
+			   mutex_is_locked(&fx->journal->j_checkpoint_mutex));
+}
+
 static struct kunit_case jbd2_checkpoint_test_cases[] = {
 	KUNIT_CASE(test_checkpoint_list_order_after_commit),
 	KUNIT_CASE(test_checkpoint_remove_checkpoint_paths),
@@ -2429,6 +2857,11 @@ static struct kunit_case jbd2_checkpoint_test_cases[] = {
 	KUNIT_CASE(test_checkpoint_wait_for_space_cleans_tail_when_cp_empty),
 	KUNIT_CASE(test_checkpoint_wait_for_space_no_progress_aborts_enospc),
 	KUNIT_CASE(test_checkpoint_unmapped_sb_aborts_on_tail_cleanup),
+	/* Phase 8: concurrency and anon-sb tests. */
+	KUNIT_CASE(test_remove_checkpoint_last_buf_non_finished_txn),
+	KUNIT_CASE(test_log_do_checkpoint_relogged_buffer_forces_commit),
+	KUNIT_CASE(test_log_do_checkpoint_locked_buffer_waits_and_retries),
+	KUNIT_CASE(test_log_wait_for_space_tail_stuck_waits_committing_txn),
 	{}
 };
 
diff --git a/fs/jbd2/commit-test.c b/fs/jbd2/commit-test.c
index f057dc529223..305d5861f23c 100644
--- a/fs/jbd2/commit-test.c
+++ b/fs/jbd2/commit-test.c
@@ -10,10 +10,14 @@
 #include <linux/buffer_head.h>
 #include <linux/container_of.h>
 #include <linux/crc32.h>
+#include <linux/fs.h>
 #include <linux/jbd2.h>
 #include <linux/minmax.h>
+#include <linux/mm.h>
 #include <linux/module.h>
+#include <linux/pagemap.h>
 #include <linux/percpu_counter.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/time64.h>
@@ -25,6 +29,33 @@
  * Local helpers (DAMP: explicit parameters at every call site)
  */
 
+/*
+ * jbd2_journal_commit_transaction() wakes j_wait_done_commit before taking
+ * j_history_lock to update j_stats; wait for kjournald2 to publish ts_tid.
+ */
+static bool wait_for_commit_stats(journal_t *j, unsigned long expected_tid)
+{
+	unsigned long deadline = jiffies + 2 * HZ;
+	unsigned long cur;
+
+	if (!jbd2_test_wait_commit_idle(j, 2 * HZ))
+		return false;
+
+	while (time_before(jiffies, deadline)) {
+		spin_lock(&j->j_history_lock);
+		cur = j->j_stats.ts_tid;
+		spin_unlock(&j->j_history_lock);
+		if (cur >= expected_tid)
+			return true;
+		cond_resched();
+		schedule_timeout_uninterruptible(1);
+	}
+	spin_lock(&j->j_history_lock);
+	cur = j->j_stats.ts_tid;
+	spin_unlock(&j->j_history_lock);
+	return cur >= expected_tid;
+}
+
 static int journal_dirty_buf(struct jbd2_test_fx *fx, handle_t *handle, u64 blk,
 			     const void *data, struct buffer_head **bh_out)
 {
@@ -819,7 +850,7 @@ static void test_commit_empty_transaction(struct kunit *test)
 	/* Only a single commit block written at 65; txn dropped at phase 7. */
 	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 66UL);
 	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 2U);
-	KUNIT_EXPECT_EQ(test, fx->journal->j_stats.ts_tid, 1UL);
+	KUNIT_EXPECT_TRUE(test, wait_for_commit_stats(fx->journal, 1UL));
 
 	hdr = (journal_header_t *)jbd2_test_block(fx->j_disk, 65);
 	KUNIT_EXPECT_EQ(test, be32_to_cpu(hdr->h_magic), JBD2_MAGIC_NUMBER);
@@ -2555,6 +2586,7 @@ static void test_commit_callbacks_stats_and_fc_off_reset(struct kunit *test)
 	struct jbd2_test_fx *fx;
 	struct jbd2_test_sb_params p;
 	struct commit_cb_rec *rec;
+	struct transaction_stats_s stats;
 	void *orig_priv;
 	void (*orig_commit_cb)(journal_t *journal, transaction_t *txn);
 	int err1, err2;
@@ -2586,10 +2618,14 @@ static void test_commit_callbacks_stats_and_fc_off_reset(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, err1, 0);
 	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_off, 0UL);
 	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 11U);
-	KUNIT_EXPECT_EQ(test, fx->journal->j_stats.ts_tid, 1UL);
-	KUNIT_EXPECT_EQ(test, fx->journal->j_stats.run.rs_handle_count, 1U);
-	KUNIT_EXPECT_EQ(test, fx->journal->j_stats.run.rs_blocks, 2U);
-	KUNIT_EXPECT_EQ(test, fx->journal->j_stats.run.rs_blocks_logged, 4U);
+	KUNIT_EXPECT_TRUE(test, wait_for_commit_stats(fx->journal, 1UL));
+	spin_lock(&fx->journal->j_history_lock);
+	stats = fx->journal->j_stats;
+	spin_unlock(&fx->journal->j_history_lock);
+	KUNIT_EXPECT_EQ(test, stats.ts_tid, 1UL);
+	KUNIT_EXPECT_EQ(test, stats.run.rs_handle_count, 1U);
+	KUNIT_EXPECT_EQ(test, stats.run.rs_blocks, 2U);
+	KUNIT_EXPECT_EQ(test, stats.run.rs_blocks_logged, 4U);
 
 	KUNIT_EXPECT_EQ(test, rec->commit_calls, 1U);
 	KUNIT_EXPECT_PTR_EQ(test, rec->last_commit_journal, fx->journal);
@@ -2625,10 +2661,14 @@ static void test_commit_callbacks_stats_and_fc_off_reset(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, err2, 0);
 	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_off, 0UL);
 	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 12U);
-	KUNIT_EXPECT_EQ(test, fx->journal->j_stats.ts_tid, 2UL);
-	KUNIT_EXPECT_EQ(test, fx->journal->j_stats.run.rs_handle_count, 2U);
-	KUNIT_EXPECT_EQ(test, fx->journal->j_stats.run.rs_blocks, 3U);
-	KUNIT_EXPECT_EQ(test, fx->journal->j_stats.run.rs_blocks_logged, 7U);
+	KUNIT_EXPECT_TRUE(test, wait_for_commit_stats(fx->journal, 2UL));
+	spin_lock(&fx->journal->j_history_lock);
+	stats = fx->journal->j_stats;
+	spin_unlock(&fx->journal->j_history_lock);
+	KUNIT_EXPECT_EQ(test, stats.ts_tid, 2UL);
+	KUNIT_EXPECT_EQ(test, stats.run.rs_handle_count, 2U);
+	KUNIT_EXPECT_EQ(test, stats.run.rs_blocks, 3U);
+	KUNIT_EXPECT_EQ(test, stats.run.rs_blocks_logged, 7U);
 	KUNIT_EXPECT_GE(test, fx->journal->j_average_commit_time,
 			30000000000ULL);
 	KUNIT_EXPECT_LT(test, fx->journal->j_average_commit_time,
@@ -3477,6 +3517,576 @@ static void test_commit_then_recover_multi_txn_with_escape_and_revoke(struct kun
 	KUNIT_EXPECT_EQ(test, fx->journal->j_failed_commit, 0U);
 }
 
+/* Phase 8: concurrency ([2nd-thread], [pause-gate]) and [anon-sb] tests. */
+
+static int c_p8_worker_force_commit_fn(void *arg)
+{
+	return jbd2_journal_force_commit(arg);
+}
+
+struct c_p8_ordered_inode {
+	struct jbd2_inode jinode;
+	unsigned int submit_calls;
+	unsigned int finish_calls;
+	bool submit_saw_commit_running;
+	bool finish_saw_commit_running;
+	int submit_ret;
+	int finish_ret;
+};
+
+static int c_p8_submit_cb(struct jbd2_inode *jinode)
+{
+	struct c_p8_ordered_inode *oi =
+		container_of(jinode, struct c_p8_ordered_inode, jinode);
+
+	oi->submit_calls++;
+	if (READ_ONCE(jinode->i_flags) & JI_COMMIT_RUNNING)
+		oi->submit_saw_commit_running = true;
+	return oi->submit_ret;
+}
+
+static int c_p8_finish_cb(struct jbd2_inode *jinode)
+{
+	struct c_p8_ordered_inode *oi =
+		container_of(jinode, struct c_p8_ordered_inode, jinode);
+
+	oi->finish_calls++;
+	if (READ_ONCE(jinode->i_flags) & JI_COMMIT_RUNNING)
+		oi->finish_saw_commit_running = true;
+	return oi->finish_ret;
+}
+
+static void test_commit_freed_file_mapping_vs_blockdev_buffer(
+		struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *data_inode, *gate_inode;
+	struct jbd2_inode *gate_ji;
+	struct folio *folio;
+	struct buffer_head *file_bh, *bdev_bh;
+	struct jbd2_test_worker *w;
+	handle_t *h;
+	u64 bdev_blk;
+
+	fs_disk = jbd2_test_disk_create(test, 1024,
+					JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	j_disk = jbd2_test_disk_create(test, 1024,
+				       JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	asb = jbd2_test_anon_sb_create(test, fs_disk);
+	data_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	gate_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk,
+					    JBD2_TEST_SEP_SB_BLK,
+					    JBD2_TEST_SEP_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	gate_ji = jbd2_test_fx_zalloc(fx, sizeof(*gate_ji));
+	jbd2_journal_init_jbd_inode(gate_ji, gate_inode);
+
+	/* File-mapping buffer (!sb_is_blkdev_sb) with Mapped, New, and Req set. */
+	folio = jbd2_test_folio_create(test, data_inode, 0, 0, 1024,
+				       fs_disk->bdev);
+	bdev_blk = folio_size(folio) / 1024 + 8;
+	file_bh = folio_buffers(folio);
+	set_buffer_new(file_bh);
+	set_buffer_req(file_bh);
+	folio_unlock(folio);
+
+	/* Blockdev buffer (sb_is_blkdev_sb) at a distinct block on fs_disk. */
+	bdev_bh = __getblk(fs_disk->bdev, bdev_blk, 1024);
+	if (!bdev_bh) {
+		folio_put(folio);
+		KUNIT_FAIL_AND_ABORT(test, "__getblk failed");
+	}
+	set_buffer_uptodate(bdev_bh);
+	set_buffer_new(bdev_bh);
+	set_buffer_req(bdev_bh);
+
+	/* Dirty both in T1 and pause T1 in T_FLUSH. */
+	h = jbd2_journal_start(fx->journal, 2);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T1) failed: %ld",
+			   PTR_ERR(h));
+		goto out_put;
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, file_bh), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, file_bh), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bdev_bh), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bdev_bh), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, c_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	/*
+	 * While j_running_transaction == NULL, full-invalidate folio so file_bh
+	 * gets BH_Freed with b_next_transaction == NULL.
+	 */
+	folio_lock(folio);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio, 0,
+						      folio_size(folio)),
+			0);
+	folio_unlock(folio);
+
+	/*
+	 * Forget bdev_bh in T2: sets BH_Freed and b_next_transaction = T2.
+	 * T1 refiles bdev_bh to T2's BJ_Forget with BH_Freed still set, then
+	 * committing T2 runs commit phase 6 with BH_Freed && !b_next_transaction.
+	 */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (!IS_ERR(h)) {
+		get_bh(bdev_bh);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_forget(h, bdev_bh), 0);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start(T2) failed: %ld",
+			   PTR_ERR(h));
+	}
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	/* File-mapping buffer had Mapped/New/Req/Freed cleared and b_bdev = NULL. */
+	KUNIT_EXPECT_FALSE(test, buffer_freed(file_bh));
+	KUNIT_EXPECT_FALSE(test, buffer_jbddirty(file_bh));
+	KUNIT_EXPECT_FALSE(test, buffer_mapped(file_bh));
+	KUNIT_EXPECT_FALSE(test, buffer_new(file_bh));
+	KUNIT_EXPECT_FALSE(test, buffer_req(file_bh));
+	KUNIT_EXPECT_NULL(test, file_bh->b_bdev);
+
+	/* Commit T2 so bdev_bh hits BH_Freed && !b_next_transaction on commit. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_EXPECT_FALSE(test, buffer_freed(bdev_bh));
+	KUNIT_EXPECT_FALSE(test, buffer_jbddirty(bdev_bh));
+	KUNIT_EXPECT_TRUE(test, buffer_mapped(bdev_bh));
+	KUNIT_EXPECT_PTR_EQ(test, bdev_bh->b_bdev, fs_disk->bdev);
+
+	jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+out_put:
+	brelse(bdev_bh);
+	folio_put(folio);
+}
+
+static void test_commit_freed_truncated_folio_releases_buffers(
+		struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *data_inode, *gate_inode;
+	struct jbd2_inode *gate_ji;
+	struct folio *folio;
+	struct buffer_head *file_bh;
+	struct jbd2_test_worker *w;
+	handle_t *h;
+
+	fs_disk = jbd2_test_disk_create(test, 1024,
+					JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	j_disk = jbd2_test_disk_create(test, 1024,
+				       JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	asb = jbd2_test_anon_sb_create(test, fs_disk);
+	data_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	gate_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk,
+					    JBD2_TEST_SEP_SB_BLK,
+					    JBD2_TEST_SEP_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	gate_ji = jbd2_test_fx_zalloc(fx, sizeof(*gate_ji));
+	jbd2_journal_init_jbd_inode(gate_ji, gate_inode);
+
+	folio = jbd2_test_folio_create(test, data_inode, 0, 0, 1024,
+				       fs_disk->bdev);
+	file_bh = folio_buffers(folio);
+	folio_unlock(folio);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T1) failed: %ld",
+			   PTR_ERR(h));
+		goto out_put;
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, file_bh), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, file_bh), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, c_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	/*
+	 * Invalidate folio while committing (sets BH_Freed, keeps buffers
+	 * pinned), then detach folio from the page cache via truncate so
+	 * folio->mapping == NULL when commit phase 6 calls release_buffer_page().
+	 */
+	folio_lock(folio);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio, 0,
+						      folio_size(folio)),
+			0);
+	folio_unlock(folio);
+	truncate_inode_pages(data_inode->i_mapping, 0);
+
+	KUNIT_EXPECT_NULL(test, folio->mapping);
+	KUNIT_EXPECT_NOT_NULL(test, folio_buffers(folio));
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	/* release_buffer_page() stripped all buffers from the truncated folio. */
+	KUNIT_EXPECT_NULL(test, folio_buffers(folio));
+
+	jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+out_put:
+	folio_put(folio);
+}
+
+static void test_commit_ordered_data_helpers(struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *inode;
+	struct folio *folio;
+	struct jbd2_inode ji;
+	unsigned long flags;
+	unsigned int calls;
+	loff_t last_start, last_end;
+
+	fs_disk = jbd2_test_disk_create(test, 1024,
+					JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	j_disk = jbd2_test_disk_create(test, 1024,
+				       JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	asb = jbd2_test_anon_sb_create(test, fs_disk);
+	inode = jbd2_test_create_data_inode(test, asb, 8 * PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk,
+					    JBD2_TEST_SEP_SB_BLK,
+					    JBD2_TEST_SEP_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Mark a folio dirty inside [1, 4) so filemap_fdatawrite_range() runs. */
+	folio = jbd2_test_folio_create(test, inode, 1, 0, 1024, fs_disk->bdev);
+	folio_mark_dirty(folio);
+	folio_unlock(folio);
+
+	/* 1. jbd2_submit_inode_data() edge cases and exact byte-range writeout. */
+	KUNIT_EXPECT_EQ(test, jbd2_submit_inode_data(fx->journal, NULL), 0);
+
+	jbd2_journal_init_jbd_inode(&ji, inode);
+	ji.i_flags = JI_WAIT_DATA;
+	ji.i_dirty_start_page = 1;
+	ji.i_dirty_end_page = 4;
+	KUNIT_EXPECT_EQ(test, jbd2_submit_inode_data(fx->journal, &ji), 0);
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	calls = asb->wp_rec.calls;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+	KUNIT_EXPECT_EQ(test, calls, 0U);
+
+	/* Empty range (start_page >= end_page) skips writepages. */
+	ji.i_flags = JI_WRITE_DATA;
+	ji.i_dirty_start_page = 3;
+	ji.i_dirty_end_page = 3;
+	KUNIT_EXPECT_EQ(test, jbd2_submit_inode_data(fx->journal, &ji), 0);
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	calls = asb->wp_rec.calls;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+	KUNIT_EXPECT_EQ(test, calls, 0U);
+
+	/* Valid range [1, 4) -> bytes [1 << PAGE_SHIFT, (4 << PAGE_SHIFT) - 1]. */
+	ji.i_dirty_start_page = 1;
+	ji.i_dirty_end_page = 4;
+	KUNIT_EXPECT_EQ(test, jbd2_submit_inode_data(fx->journal, &ji), 0);
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	calls = asb->wp_rec.calls;
+	last_start = asb->wp_rec.last_start;
+	last_end = asb->wp_rec.last_end;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+	KUNIT_EXPECT_EQ(test, calls, 1U);
+	KUNIT_EXPECT_EQ(test, last_start, (loff_t)1 << PAGE_SHIFT);
+	KUNIT_EXPECT_EQ(test, last_end, ((loff_t)4 << PAGE_SHIFT) - 1);
+
+	/* 2. jbd2_wait_inode_data() and jbd2_journal_finish_inode_data_buffers(). */
+	KUNIT_EXPECT_EQ(test, jbd2_wait_inode_data(fx->journal, NULL), 0);
+
+	/* Clean mapping with valid range returns 0. */
+	ji.i_flags = JI_WAIT_DATA;
+	ji.i_dirty_start_page = 1;
+	ji.i_dirty_end_page = 4;
+	KUNIT_EXPECT_EQ(test, jbd2_wait_inode_data(fx->journal, &ji), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_finish_inode_data_buffers(&ji), 0);
+
+	/* Record AS_EIO on the mapping to distinguish early returns from wait. */
+	mapping_set_error(inode->i_mapping, -EIO);
+
+	/* Missing JI_WAIT_DATA returns 0 even with AS_EIO set. */
+	ji.i_flags = JI_WRITE_DATA;
+	KUNIT_EXPECT_EQ(test, jbd2_wait_inode_data(fx->journal, &ji), 0);
+
+	/* NULL i_vfs_inode returns 0. */
+	ji.i_flags = JI_WAIT_DATA;
+	ji.i_vfs_inode = NULL;
+	KUNIT_EXPECT_EQ(test, jbd2_wait_inode_data(fx->journal, &ji), 0);
+	ji.i_vfs_inode = inode;
+
+	/* Empty range (start_page == end_page and start_page > end_page) -> 0. */
+	ji.i_dirty_start_page = 2;
+	ji.i_dirty_end_page = 2;
+	KUNIT_EXPECT_EQ(test, jbd2_wait_inode_data(fx->journal, &ji), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_finish_inode_data_buffers(&ji), 0);
+
+	ji.i_dirty_start_page = 5;
+	ji.i_dirty_end_page = 2;
+	KUNIT_EXPECT_EQ(test, jbd2_wait_inode_data(fx->journal, &ji), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_finish_inode_data_buffers(&ji), 0);
+
+	/* Non-empty range propagates AS_EIO and keeps error for subsequent waits. */
+	ji.i_dirty_start_page = 0;
+	ji.i_dirty_end_page = 2;
+	KUNIT_EXPECT_EQ(test, jbd2_wait_inode_data(fx->journal, &ji), -EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_finish_inode_data_buffers(&ji),
+			-EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_wait_inode_data(fx->journal, &ji), -EIO);
+
+	folio_put(folio);
+}
+
+static void test_commit_ordered_data_callbacks_refile_and_errors(
+		struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *inode_a, *inode_b, *err_inode;
+	struct folio *folio_err;
+	struct c_p8_ordered_inode *oi_both, *oi_wait;
+	struct jbd2_inode *ji_refile, *ji_detach, *ji_err;
+	struct jbd2_test_worker *w;
+	transaction_t *t2 = NULL;
+	handle_t *h;
+	unsigned long flags;
+
+	fs_disk = jbd2_test_disk_create(test, 1024,
+					JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	j_disk = jbd2_test_disk_create(test, 1024,
+				       JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	asb = jbd2_test_anon_sb_create(test, fs_disk);
+	inode_a = jbd2_test_create_data_inode(test, asb, 4 * PAGE_SIZE);
+	inode_b = jbd2_test_create_data_inode(test, asb, 4 * PAGE_SIZE);
+	err_inode = jbd2_test_create_data_inode(test, asb, 4 * PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk,
+					    JBD2_TEST_SEP_SB_BLK,
+					    JBD2_TEST_SEP_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/*
+	 * 1. JI_COMMIT_RUNNING is set during submit and finish callbacks and
+	 * cleared afterwards; JI_WAIT_DATA-only inode skips submit callback.
+	 */
+	oi_both = jbd2_test_fx_zalloc(fx, sizeof(*oi_both));
+	oi_wait = jbd2_test_fx_zalloc(fx, sizeof(*oi_wait));
+	ji_refile = jbd2_test_fx_zalloc(fx, sizeof(*ji_refile));
+	ji_detach = jbd2_test_fx_zalloc(fx, sizeof(*ji_detach));
+	ji_err = jbd2_test_fx_zalloc(fx, sizeof(*ji_err));
+	jbd2_journal_init_jbd_inode(&oi_both->jinode, inode_a);
+	jbd2_journal_init_jbd_inode(&oi_wait->jinode, inode_b);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+	fx->journal->j_submit_inode_data_buffers = c_p8_submit_cb;
+	fx->journal->j_finish_inode_data_buffers = c_p8_finish_cb;
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, &oi_both->jinode,
+							0, PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_wait(h, &oi_wait->jinode,
+						       0, PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+
+	KUNIT_EXPECT_EQ(test, oi_both->submit_calls, 1U);
+	KUNIT_EXPECT_TRUE(test, oi_both->submit_saw_commit_running);
+	KUNIT_EXPECT_EQ(test, oi_both->finish_calls, 1U);
+	KUNIT_EXPECT_TRUE(test, oi_both->finish_saw_commit_running);
+
+	KUNIT_EXPECT_EQ(test, oi_wait->submit_calls, 0U);
+	KUNIT_EXPECT_EQ(test, oi_wait->finish_calls, 1U);
+	KUNIT_EXPECT_TRUE(test, oi_wait->finish_saw_commit_running);
+
+	KUNIT_EXPECT_EQ(test, oi_both->jinode.i_flags & JI_COMMIT_RUNNING, 0UL);
+	KUNIT_EXPECT_EQ(test, oi_wait->jinode.i_flags & JI_COMMIT_RUNNING, 0UL);
+	KUNIT_EXPECT_NULL(test, oi_both->jinode.i_transaction);
+	KUNIT_EXPECT_NULL(test, oi_wait->jinode.i_transaction);
+	jbd2_journal_release_jbd_inode(fx->journal, &oi_both->jinode);
+	jbd2_journal_release_jbd_inode(fx->journal, &oi_wait->jinode);
+
+	/* Restore default callbacks for the remaining subcases. */
+	fx->journal->j_submit_inode_data_buffers =
+		jbd2_test_default_submit_inode_data;
+	fx->journal->j_finish_inode_data_buffers =
+		jbd2_journal_finish_inode_data_buffers;
+
+	/*
+	 * 2. During commit, inode with i_next_transaction refiles to T2 with
+	 * dirty range intact, while detached inode clears its dirty range.
+	 */
+	jbd2_journal_init_jbd_inode(ji_refile, inode_a);
+	jbd2_journal_init_jbd_inode(ji_detach, inode_b);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, ji_refile,
+							PAGE_SIZE, PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, ji_detach,
+							PAGE_SIZE, PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, c_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (!IS_ERR(h)) {
+		t2 = h->h_transaction;
+		KUNIT_EXPECT_EQ(test,
+				jbd2_journal_inode_ranged_write(h, ji_refile,
+								2 * PAGE_SIZE,
+								PAGE_SIZE),
+				0);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start(T2) failed: %ld",
+			   PTR_ERR(h));
+	}
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	KUNIT_EXPECT_PTR_EQ(test, ji_refile->i_transaction, t2);
+	KUNIT_EXPECT_NULL(test, ji_refile->i_next_transaction);
+	KUNIT_EXPECT_EQ(test, ji_refile->i_dirty_start_page, (pgoff_t)1);
+	KUNIT_EXPECT_EQ(test, ji_refile->i_dirty_end_page, (pgoff_t)3);
+
+	KUNIT_EXPECT_NULL(test, ji_detach->i_transaction);
+	KUNIT_EXPECT_NULL(test, ji_detach->i_next_transaction);
+	KUNIT_EXPECT_EQ(test, ji_detach->i_dirty_start_page, (pgoff_t)0);
+	KUNIT_EXPECT_EQ(test, ji_detach->i_dirty_end_page, (pgoff_t)0);
+
+	/* Finish T2 so ji_refile detaches cleanly. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_EXPECT_NULL(test, ji_refile->i_transaction);
+	jbd2_journal_release_jbd_inode(fx->journal, ji_refile);
+	jbd2_journal_release_jbd_inode(fx->journal, ji_detach);
+
+	/*
+	 * 3. Finish-data callback error (AS_EIO) logs a warning without
+	 * aborting the journal.
+	 */
+	folio_err = jbd2_test_folio_create(test, err_inode, 0, 0, 1024,
+					   fs_disk->bdev);
+	folio_mark_dirty(folio_err);
+	folio_unlock(folio_err);
+
+	jbd2_journal_init_jbd_inode(ji_err, err_inode);
+	mapping_set_error(err_inode->i_mapping, -EIO);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		folio_put(folio_err);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_wait(h, ji_err, 0,
+						       PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, 0);
+
+	/* 4. Submit-data callback error aborts the journal with -EIO. */
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	asb->wp_rec.inject_err = -EIO;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (!IS_ERR(h)) {
+		KUNIT_EXPECT_EQ(test,
+				jbd2_journal_inode_ranged_write(h, ji_err, 0,
+								PAGE_SIZE),
+				0);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal),
+				-EIO);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start failed: %ld", PTR_ERR(h));
+	}
+
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	asb->wp_rec.inject_err = 0;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -EIO);
+
+	jbd2_journal_release_jbd_inode(fx->journal, ji_err);
+	folio_put(folio_err);
+}
+
 static struct kunit_case jbd2_commit_test_cases[] = {
 	/* 1. On-disk layout & checksum formats */
 	KUNIT_CASE(test_commit_single_buffer_layout),
@@ -3527,6 +4137,11 @@ static struct kunit_case jbd2_commit_test_cases[] = {
 			 jbd2_commit_recover_gen_params),
 	KUNIT_CASE_PARAM(test_commit_then_recover_multi_txn_with_escape_and_revoke,
 			 jbd2_commit_recover_gen_params),
+	/* Phase 8: concurrency and anon-sb tests. */
+	KUNIT_CASE(test_commit_freed_file_mapping_vs_blockdev_buffer),
+	KUNIT_CASE(test_commit_freed_truncated_folio_releases_buffers),
+	KUNIT_CASE(test_commit_ordered_data_helpers),
+	KUNIT_CASE(test_commit_ordered_data_callbacks_refile_and_errors),
 	{}
 };
 
diff --git a/fs/jbd2/jbd2-test-lib.c b/fs/jbd2/jbd2-test-lib.c
index 88ce14a16e55..5d283c5d9b29 100644
--- a/fs/jbd2/jbd2-test-lib.c
+++ b/fs/jbd2/jbd2-test-lib.c
@@ -1887,10 +1887,20 @@ struct jbd2_test_sb_init {
 static int jbd2_test_fill_super(struct super_block *sb, struct fs_context *fc)
 {
 	struct jbd2_test_sb_init *init = fc->fs_private;
+	struct backing_dev_info *bdi;
 	struct inode *root;
 
+	bdi = bdi_alloc(NUMA_NO_NODE);
+	if (!bdi)
+		return -ENOMEM;
+
+	/*
+	 * Use an unregistered writeback-capable BDI so filemap_fdatawrite_range()
+	 * invokes a_ops->writepages synchronously while background flushers
+	 * remain disabled; generic_shutdown_super() calls bdi_put().
+	 */
 	sb->s_maxbytes = MAX_LFS_FILESIZE;
-	sb->s_bdi = &noop_backing_dev_info;
+	sb->s_bdi = bdi;
 	sb->s_bdev = init->disk->bdev;
 	sb->s_blocksize = init->disk->blocksize;
 	sb->s_blocksize_bits = init->disk->blkbits;
diff --git a/fs/jbd2/journal-test.c b/fs/jbd2/journal-test.c
index 2eee2e514917..cd066325745b 100644
--- a/fs/jbd2/journal-test.c
+++ b/fs/jbd2/journal-test.c
@@ -6,6 +6,8 @@
 #include <kunit/test.h>
 #include <linux/blkdev.h>
 #include <linux/buffer_head.h>
+#include <linux/completion.h>
+#include <linux/fs.h>
 #include <linux/jbd2.h>
 #include <linux/mm.h>
 #include <linux/module.h>
@@ -4869,6 +4871,596 @@ static void test_procfs_info_stats_branches(struct kunit *test)
 	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "logged blocks per transaction"));
 }
 
+/* Phase 8: concurrency ([2nd-thread], [pause-gate]) and [anon-sb] tests. */
+
+static const struct address_space_operations j_p8_empty_aops = {
+};
+
+static int j_p8_worker_force_commit_fn(void *arg)
+{
+	return jbd2_journal_force_commit(arg);
+}
+
+struct j_p8_nested_ctx {
+	journal_t *journal;
+	tid_t running_tid;
+	tid_t commit_seq_after;
+	bool running_still_alive;
+};
+
+static int j_p8_worker_force_commit_nested_fn(void *arg)
+{
+	struct j_p8_nested_ctx *ctx = arg;
+	journal_t *j = ctx->journal;
+	handle_t *h;
+	int ret;
+
+	h = jbd2_journal_start(j, 1);
+	if (IS_ERR(h))
+		return PTR_ERR(h);
+
+	ctx->running_tid = h->h_transaction->t_tid;
+
+	/*
+	 * With current->journal_info active, force_commit_nested() skips
+	 * j_running_transaction (avoiding deadlock) and waits for the
+	 * already-committing transaction instead.
+	 */
+	ret = jbd2_journal_force_commit_nested(j);
+
+	read_lock(&j->j_state_lock);
+	ctx->commit_seq_after = j->j_commit_sequence;
+	ctx->running_still_alive = j->j_running_transaction &&
+				   j->j_running_transaction->t_tid ==
+				   ctx->running_tid;
+	read_unlock(&j->j_state_lock);
+
+	jbd2_journal_stop(h);
+	return ret;
+}
+
+struct j_p8_fc_begin_ctx {
+	journal_t *journal;
+	tid_t tid;
+};
+
+static int j_p8_worker_fc_begin_fn(void *arg)
+{
+	struct j_p8_fc_begin_ctx *ctx = arg;
+
+	return jbd2_fc_begin_commit(ctx->journal, ctx->tid);
+}
+
+static void test_init_inode_errors_and_devname_iput(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *nobmap_inode, *hole_inode, *valid_inode;
+	journal_t *bad_j;
+	char expected_name[64];
+	int icount_before, open_err;
+
+	/* Register disk -> anon_sb -> fx so LIFO cleanup destroys journal first. */
+	disk = jbd2_test_disk_create(test, JBD2_TEST_DEFAULT_BLKSIZE,
+				     JBD2_TEST_DEFAULT_DISK_BLOCKS,
+				     JBD2_TEST_DISK_SLASH_NAME);
+	asb = jbd2_test_anon_sb_create(test, disk);
+	asb->bmap_cfg.phys_base = 64;
+
+	/* 1. a_ops->bmap == NULL -> ERR_PTR(-EINVAL). */
+	nobmap_inode = jbd2_test_create_journal_inode(test, asb, 1536, false);
+	bad_j = jbd2_journal_init_inode(nobmap_inode);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(bad_j));
+	if (IS_ERR(bad_j))
+		KUNIT_EXPECT_EQ(test, PTR_ERR(bad_j), -EINVAL);
+
+	/* 2. bmap() returning block 0 for logical block 0 -> ERR_PTR(-EINVAL). */
+	asb->bmap_cfg.hole_lblk = 0;
+	hole_inode = jbd2_test_create_journal_inode(test, asb, 1536, true);
+	bad_j = jbd2_journal_init_inode(hole_inode);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(bad_j));
+	if (IS_ERR(bad_j))
+		KUNIT_EXPECT_EQ(test, PTR_ERR(bad_j), -EINVAL);
+	asb->bmap_cfg.hole_lblk = ~0ULL;
+
+	/* 3. Valid inode: sets j_inode, formats j_devname ('/'->'!'), iput(). */
+	valid_inode = jbd2_test_create_journal_inode(test, asb, 1536, true);
+	valid_inode->i_ino = 4242;
+
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 64, 1536);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, true);
+	p.sb_blk = 64;
+	p.s_first = 1;
+	p.s_maxlen = 1536;
+	p.s_head = 1;
+	jbd2_test_format(disk, &p);
+
+	icount_before = atomic_read(&valid_inode->i_count);
+	open_err = jbd2_test_open_inode(fx, valid_inode);
+
+	KUNIT_ASSERT_EQ(test, open_err, 0);
+	KUNIT_EXPECT_PTR_EQ(test, fx->journal->j_inode, valid_inode);
+	KUNIT_EXPECT_EQ(test, atomic_read(&valid_inode->i_count),
+			icount_before + 1);
+
+	snprintf(expected_name, sizeof(expected_name), "jbd2!kunit%d-4242",
+		 disk->ida_id);
+	KUNIT_EXPECT_STREQ(test, fx->journal->j_devname, expected_name);
+	KUNIT_EXPECT_NULL(test, strchr(fx->journal->j_devname, '/'));
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+	KUNIT_EXPECT_EQ(test, atomic_read(&valid_inode->i_count),
+			icount_before);
+}
+
+static void test_bmap_inode_journal_extents_and_errors(struct kunit *test)
+{
+	struct jbd2_test_disk *disk, *disk2;
+	struct jbd2_test_anon_sb *asb, *asb2;
+	struct jbd2_test_fx *fx, *fx_err;
+	struct jbd2_test_sb_params p;
+	struct inode *j_inode, *err_inode;
+	const struct address_space_operations *saved_aops;
+	unsigned long long phys = 0;
+
+	disk = jbd2_test_disk_create(test, JBD2_TEST_DEFAULT_BLKSIZE, 2560, 0);
+	asb = jbd2_test_anon_sb_create(test, disk);
+	asb->bmap_cfg.phys_base = 64;
+	asb->bmap_cfg.split_extents = true;
+	asb->bmap_cfg.split_at = 512;
+	asb->bmap_cfg.second_phys_base = 1200;
+	asb->bmap_cfg.hole_lblk = 10;
+
+	j_inode = jbd2_test_create_journal_inode(test, asb, 1280, true);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 64, 1280);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, true);
+	p.sb_blk = 64;
+	p.s_first = 1;
+	p.s_maxlen = 1280;
+	p.s_head = 1;
+	jbd2_test_format(disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open_inode(fx, j_inode), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* First extent: linear mapping from phys_base (64). */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx->journal, 0, &phys), 0);
+	KUNIT_EXPECT_EQ(test, phys, 64ULL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx->journal, 5, &phys), 0);
+	KUNIT_EXPECT_EQ(test, phys, 69ULL);
+
+	/* Second discontiguous extent starting at logical block 512 -> 1200. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx->journal, 512, &phys), 0);
+	KUNIT_EXPECT_EQ(test, phys, 1200ULL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx->journal, 520, &phys), 0);
+	KUNIT_EXPECT_EQ(test, phys, 1208ULL);
+
+	/* Hole (bmap returns 0) aborts journal (-EFSCORRUPTED) and returns -EIO. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx->journal, 10, &phys), -EIO);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -EFSCORRUPTED);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+
+	/* bmap() returning negative error aborts journal (-EINVAL) and returns -EIO. */
+	disk2 = jbd2_test_disk_create(test, JBD2_TEST_DEFAULT_BLKSIZE, 2048, 0);
+	asb2 = jbd2_test_anon_sb_create(test, disk2);
+	asb2->bmap_cfg.phys_base = 64;
+	err_inode = jbd2_test_create_journal_inode(test, asb2, 1280, true);
+	fx_err = jbd2_test_fx_create_with_disks(test, disk2, disk2, 64, 1280);
+	fx_err->anon_sb = asb2;
+	jbd2_test_format(disk2, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open_inode(fx_err, err_inode), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx_err), 0);
+
+	saved_aops = err_inode->i_mapping->a_ops;
+	err_inode->i_mapping->a_ops = &j_p8_empty_aops;
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx_err->journal, 5, &phys),
+			-EIO);
+	err_inode->i_mapping->a_ops = saved_aops;
+
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx_err->journal));
+	KUNIT_EXPECT_EQ(test, fx_err->journal->j_errno, -EINVAL);
+}
+
+static void test_start_commit_committing_only(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w;
+	tid_t expected_tid = 0, got_tid = 0;
+	bool running_null = false, committing_present = false;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x31), 0);
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_running_transaction)
+		expected_tid = fx->journal->j_running_transaction->t_tid;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_ASSERT_NE(test, expected_tid, 0U);
+
+	/* Pause commit in T_COMMIT_JFLUSH on the synchronous commit record. */
+	jbd2_test_gate_arm(fx->j_disk, JBD2_IO_WRITE, false, 0,
+			   REQ_PREFLUSH | REQ_FUA);
+	w = jbd2_test_worker_start(test, fx, j_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fx->j_disk, 2 * HZ));
+
+	read_lock(&fx->journal->j_state_lock);
+	running_null = (fx->journal->j_running_transaction == NULL);
+	committing_present = (fx->journal->j_committing_transaction != NULL);
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_TRUE(test, running_null);
+	KUNIT_EXPECT_TRUE(test, committing_present);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, &got_tid),
+			1);
+	KUNIT_EXPECT_EQ(test, got_tid, expected_tid);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, NULL), 1);
+
+	jbd2_test_gate_release(fx->j_disk);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+}
+
+static void test_force_commit_nested_active_handle_waits_committing(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w_nested;
+	struct j_p8_nested_ctx *ctx;
+	handle_t *h;
+	tid_t tid1 = 0;
+	int ret;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	ctx = jbd2_test_fx_zalloc(fx, sizeof(*ctx));
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/*
+	 * Subcase 1: active handle with only a running txn and no committing
+	 * txn returns 0 immediately without deadlocking on our own handle.
+	 */
+	h = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+	ret = jbd2_journal_force_commit_nested(fx->journal);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	/*
+	 * Subcase 2: trigger T1 asynchronously via jbd2_journal_start_commit()
+	 * and pause T1 in T_COMMIT_JFLUSH so nobody else sleeps on
+	 * j_wait_done_commit. A worker holding an open handle on T2 calling
+	 * jbd2_journal_force_commit_nested() must skip T2 and be the sole
+	 * waiter sleeping on j_wait_done_commit until T1 finishes.
+	 */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 12, 0x45), 0);
+
+	jbd2_test_gate_arm(fx->j_disk, JBD2_IO_WRITE, false, 0,
+			   REQ_PREFLUSH | REQ_FUA);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, &tid1), 1);
+	KUNIT_EXPECT_NE(test, tid1, 0U);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fx->j_disk, 2 * HZ));
+
+	ctx->journal = fx->journal;
+	w_nested = jbd2_test_worker_start(test, fx,
+					  j_p8_worker_force_commit_nested_fn,
+					  ctx);
+
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_worker_wait_wq(w_nested,
+						   &fx->journal->j_wait_done_commit,
+						   2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&w_nested->done));
+
+	jbd2_test_gate_release(fx->j_disk);
+
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w_nested, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, tid1), 0);
+	KUNIT_EXPECT_EQ(test, w_nested->ret, 1);
+	KUNIT_EXPECT_EQ(test, ctx->running_tid, tid1 + 1);
+	KUNIT_EXPECT_TRUE(test, tid_geq(ctx->commit_seq_after, tid1));
+	KUNIT_EXPECT_TRUE(test, ctx->running_still_alive);
+}
+
+static void test_trans_will_send_data_barrier_external_committing(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w;
+	tid_t tid = 0;
+	unsigned long desc_blk;
+	int state = -1;
+
+	/* Separate j_disk != fs_disk (external journal) with JBD2_BARRIER. */
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, true, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, true);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/*
+	 * Case A: committing external txn with t_need_data_flush == 0 returns 0
+	 * even before T_COMMIT_DFLUSH.
+	 */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 8, 0x11), 0);
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_running_transaction)
+		tid = fx->journal->j_running_transaction->t_tid;
+	desc_blk = fx->journal->j_head;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_ASSERT_NE(test, tid, 0U);
+
+	/* Match first descriptor block at j_head (T_COMMIT state). */
+	jbd2_test_gate_arm(fx->j_disk, JBD2_IO_WRITE, true, desc_blk, 0);
+	w = jbd2_test_worker_start(test, fx, j_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fx->j_disk, 2 * HZ));
+
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_committing_transaction)
+		state = fx->journal->j_committing_transaction->t_state;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_EQ(test, state, T_COMMIT);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal, tid), 0);
+
+	jbd2_test_gate_release(fx->j_disk);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	/*
+	 * Case B: committing external txn with t_need_data_flush == 1 returns 1
+	 * in T_COMMIT (< T_COMMIT_DFLUSH) and 0 once in T_COMMIT_DFLUSH.
+	 */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 9, 0x22), 0);
+	tid = 0;
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_running_transaction)
+		tid = fx->journal->j_running_transaction->t_tid;
+	desc_blk = fx->journal->j_head;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_ASSERT_NE(test, tid, 0U);
+
+	/* Query while running sets t_need_data_flush = 1 and returns 1. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal, tid), 1);
+
+	jbd2_test_gate_arm(fx->j_disk, JBD2_IO_WRITE, true, desc_blk, 0);
+	w = jbd2_test_worker_start(test, fx, j_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fx->j_disk, 2 * HZ));
+
+	state = -1;
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_committing_transaction)
+		state = fx->journal->j_committing_transaction->t_state;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_EQ(test, state, T_COMMIT);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal, tid), 1);
+
+	/*
+	 * Arm gate on the distinct fs_disk FLUSH (T_COMMIT_DFLUSH) before
+	 * releasing j_disk so commit stops cleanly at the DFLUSH boundary.
+	 */
+	jbd2_test_gate_arm(fx->fs_disk, JBD2_IO_FLUSH, false, 0, 0);
+	jbd2_test_gate_release(fx->j_disk);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fx->fs_disk, 2 * HZ));
+
+	state = -1;
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_committing_transaction)
+		state = fx->journal->j_committing_transaction->t_state;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_EQ(test, state, T_COMMIT_DFLUSH);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal, tid), 0);
+
+	jbd2_test_gate_release(fx->fs_disk);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+}
+
+static void test_trans_will_send_data_barrier_internal_committing(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w;
+	tid_t tid = 0;
+	unsigned long desc_blk;
+	int state = -1;
+
+	/* Single disk (internal journal: j_fs_dev == j_dev) with JBD2_BARRIER. */
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/*
+	 * Case A: committing internal txn in T_COMMIT (< T_COMMIT_JFLUSH)
+	 * returns 1 even when t_need_data_flush is 0.
+	 */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x33), 0);
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_running_transaction)
+		tid = fx->journal->j_running_transaction->t_tid;
+	desc_blk = fx->journal->j_head;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_ASSERT_NE(test, tid, 0U);
+
+	jbd2_test_gate_arm(fx->j_disk, JBD2_IO_WRITE, true, desc_blk, 0);
+	w = jbd2_test_worker_start(test, fx, j_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fx->j_disk, 2 * HZ));
+
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_committing_transaction)
+		state = fx->journal->j_committing_transaction->t_state;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_EQ(test, state, T_COMMIT);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal, tid), 1);
+
+	jbd2_test_gate_release(fx->j_disk);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	/*
+	 * Case B: committing internal txn in T_COMMIT_JFLUSH (sync commit
+	 * record carrying REQ_PREFLUSH | REQ_FUA) returns 0.
+	 */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 11, 0x44), 0);
+	tid = 0;
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_running_transaction)
+		tid = fx->journal->j_running_transaction->t_tid;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_ASSERT_NE(test, tid, 0U);
+
+	jbd2_test_gate_arm(fx->j_disk, JBD2_IO_WRITE, false, 0,
+			   REQ_PREFLUSH | REQ_FUA);
+	w = jbd2_test_worker_start(test, fx, j_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fx->j_disk, 2 * HZ));
+
+	state = -1;
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_committing_transaction)
+		state = fx->journal->j_committing_transaction->t_state;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_EQ(test, state, T_COMMIT_JFLUSH);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal, tid), 0);
+
+	jbd2_test_gate_release(fx->j_disk);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+}
+
+static void test_fc_begin_commit_waits_ongoing_fast_and_full(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w_fc, *w_full;
+	struct j_p8_fc_begin_ctx *fc_ctx1, *fc_ctx2;
+	tid_t future_tid, running_tid = 0;
+	unsigned long jflags;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	fc_ctx1 = jbd2_test_fx_zalloc(fx, sizeof(*fc_ctx1));
+	fc_ctx2 = jbd2_test_fx_zalloc(fx, sizeof(*fc_ctx2));
+	KUNIT_ASSERT_NOT_NULL(test, fc_ctx1);
+	KUNIT_ASSERT_NOT_NULL(test, fc_ctx2);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+
+	/* Perform one full commit so ts_tid > 0 and JBD2_FLUSHED is clear. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x11), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 1));
+
+	/*
+	 * Subcase 1: worker blocks on j_fc_wait while JBD2_FAST_COMMIT_ONGOING
+	 * is set and wakes with -EALREADY once jbd2_fc_end_commit() clears it.
+	 */
+	future_tid = READ_ONCE(fx->journal->j_commit_sequence) + 1;
+	KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(fx->journal, future_tid), 0);
+	KUNIT_EXPECT_NE(test,
+			fx->journal->j_flags & JBD2_FAST_COMMIT_ONGOING, 0UL);
+
+	fc_ctx1->journal = fx->journal;
+	fc_ctx1->tid = future_tid;
+	w_fc = jbd2_test_worker_start(test, fx, j_p8_worker_fc_begin_fn,
+				      fc_ctx1);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_worker_wait_wq(w_fc,
+						   &fx->journal->j_fc_wait,
+						   2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&w_fc->done));
+
+	KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit(fx->journal), 0);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w_fc, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w_fc->ret, -EALREADY);
+
+	/*
+	 * Subcase 2: worker blocks on j_fc_wait while JBD2_FULL_COMMIT_ONGOING
+	 * is set (paused at T_COMMIT_JFLUSH before j_commit_sequence advances)
+	 * and wakes with -EALREADY once the full commit completes.
+	 */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 11, 0x22), 0);
+	read_lock(&fx->journal->j_state_lock);
+	if (fx->journal->j_running_transaction)
+		running_tid = fx->journal->j_running_transaction->t_tid;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_ASSERT_NE(test, running_tid, 0U);
+
+	jbd2_test_gate_arm(fx->j_disk, JBD2_IO_WRITE, false, 0,
+			   REQ_PREFLUSH | REQ_FUA);
+	w_full = jbd2_test_worker_start(test, fx, j_p8_worker_force_commit_fn,
+					fx->journal);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fx->j_disk, 2 * HZ));
+
+	read_lock(&fx->journal->j_state_lock);
+	jflags = fx->journal->j_flags;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_NE(test, jflags & JBD2_FULL_COMMIT_ONGOING, 0UL);
+
+	fc_ctx2->journal = fx->journal;
+	fc_ctx2->tid = running_tid;
+	w_fc = jbd2_test_worker_start(test, fx, j_p8_worker_fc_begin_fn,
+				      fc_ctx2);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_worker_wait_wq(w_fc,
+						   &fx->journal->j_fc_wait,
+						   2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&w_fc->done));
+
+	jbd2_test_gate_release(fx->j_disk);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w_full, 2 * HZ));
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w_fc, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w_full->ret, 0);
+	KUNIT_EXPECT_EQ(test, w_fc->ret, -EALREADY);
+}
+
 static struct kunit_case jbd2_journal_test_cases[] = {
 	KUNIT_CASE_PARAM(test_smoke_load_commit_destroy,
 			 jbd2_blksize_gen_params),
@@ -4969,6 +5561,14 @@ static struct kunit_case jbd2_journal_test_cases[] = {
 	KUNIT_CASE(test_jbd_inode_init_and_release),
 	KUNIT_CASE(test_shrinker_count_and_scan_objects),
 	KUNIT_CASE(test_procfs_info_stats_branches),
+	/* Phase 8: concurrency and anon-sb tests. */
+	KUNIT_CASE(test_init_inode_errors_and_devname_iput),
+	KUNIT_CASE(test_bmap_inode_journal_extents_and_errors),
+	KUNIT_CASE(test_start_commit_committing_only),
+	KUNIT_CASE(test_force_commit_nested_active_handle_waits_committing),
+	KUNIT_CASE(test_trans_will_send_data_barrier_external_committing),
+	KUNIT_CASE(test_trans_will_send_data_barrier_internal_committing),
+	KUNIT_CASE(test_fc_begin_commit_waits_ongoing_fast_and_full),
 	{}
 };
 
diff --git a/fs/jbd2/revoke-test.c b/fs/jbd2/revoke-test.c
index 392b60422dc6..50422f712a4b 100644
--- a/fs/jbd2/revoke-test.c
+++ b/fs/jbd2/revoke-test.c
@@ -6,8 +6,10 @@
 #include <kunit/test.h>
 #include <linux/blkdev.h>
 #include <linux/buffer_head.h>
+#include <linux/fs.h>
 #include <linux/jbd2.h>
 #include <linux/module.h>
+#include <linux/pagemap.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 
@@ -2140,6 +2142,112 @@ test_revoke_recover_relogged_after_revoke_replayed(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 13)[1023], (u8)0x22);
 }
 
+/* Phase 8: concurrency ([2nd-thread], [pause-gate]) and [anon-sb] tests. */
+
+static void test_cancel_revoke_unhashed_file_buffer_clears_bdev_alias(
+		struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *inode;
+	struct folio *folio;
+	struct buffer_head *alias_bh, *file_bh;
+	struct journal_head *jh;
+	handle_t *h;
+	const u64 blk = 16;
+	int alias_ref_before, err;
+
+	/* Separate fs_disk keeps 1 KiB file folios clear of the log on 64K PAGE_SIZE. */
+	fs_disk = jbd2_test_disk_create(test, 1024,
+					JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	j_disk = jbd2_test_disk_create(test, 1024,
+				       JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	asb = jbd2_test_anon_sb_create(test, fs_disk);
+	inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk,
+					    JBD2_TEST_SEP_SB_BLK,
+					    JBD2_TEST_SEP_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Create file folio before __getblk so no assert fires while holding alias_bh. */
+	folio = jbd2_test_folio_create(test, inode, 0, blk, 1024,
+				       fs_disk->bdev);
+	file_bh = folio_buffers(folio);
+	folio_unlock(folio);
+
+	alias_bh = __getblk(fs_disk->bdev, blk, 1024);
+	if (!alias_bh) {
+		folio_put(folio);
+		KUNIT_FAIL_AND_ABORT(test, "__getblk failed");
+	}
+	set_buffer_uptodate(alias_bh);
+
+	h = jbd2__journal_start(fx->journal, 2, 0, 2, GFP_NOFS, 0, 0);
+	if (IS_ERR(h)) {
+		brelse(alias_bh);
+		folio_put(folio);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2__journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+
+	/*
+	 * Revoke block via hashed bdev alias (get_bh balances revoke's forget).
+	 * alias_bh now has BH_Revoked and BH_RevokeValid set, and a revoke
+	 * record exists in journal->j_revoke.
+	 */
+	get_bh(alias_bh);
+	err = jbd2_journal_revoke(h, blk, alias_bh);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_TRUE(test, buffer_revoked(alias_bh));
+	KUNIT_EXPECT_TRUE(test, buffer_revokevalid(alias_bh));
+
+	alias_ref_before = atomic_read(&alias_bh->b_count);
+
+	/*
+	 * Cancel revoke through the unhashed file-mapping buffer
+	 * (!sb_is_blkdev_sb). Must delete the revoke record, clear BH_Revoked
+	 * on alias_bh, and balance alias_bh->b_count (commit 981fcc5674e6).
+	 */
+	jh = jbd2_journal_add_journal_head(file_bh);
+	jbd2_journal_cancel_revoke(h, jh);
+	jbd2_journal_put_journal_head(jh);
+
+	KUNIT_EXPECT_FALSE(test, buffer_revoked(alias_bh));
+	KUNIT_EXPECT_TRUE(test, buffer_revokevalid(alias_bh));
+	KUNIT_EXPECT_EQ(test, atomic_read(&alias_bh->b_count),
+			alias_ref_before);
+	KUNIT_EXPECT_TRUE(test, buffer_revokevalid(file_bh));
+	KUNIT_EXPECT_FALSE(test, buffer_revoked(file_bh));
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_test_revoke(fx->journal, blk,
+						 h->h_transaction->t_tid),
+			0);
+
+	/*
+	 * Second cancel when file_bh already has BH_RevokeValid=1, BH_Revoked=0
+	 * (need_cancel == 0, no record in hash): must leave alias_bh untouched.
+	 */
+	set_buffer_revoked(alias_bh);
+	jh = jbd2_journal_add_journal_head(file_bh);
+	jbd2_journal_cancel_revoke(h, jh);
+	jbd2_journal_put_journal_head(jh);
+	KUNIT_EXPECT_TRUE(test, buffer_revoked(alias_bh));
+	KUNIT_EXPECT_EQ(test, atomic_read(&alias_bh->b_count),
+			alias_ref_before);
+	clear_buffer_revoked(alias_bh);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	brelse(alias_bh);
+	folio_put(folio);
+}
+
 static struct kunit_case jbd2_revoke_test_cases[] = {
 	KUNIT_CASE(test_revoke_init_destroy_dual_tables),
 	KUNIT_CASE_PARAM(test_revoke_standalone_table_sizes,
@@ -2173,6 +2281,8 @@ static struct kunit_case jbd2_revoke_test_cases[] = {
 	KUNIT_CASE(test_revoke_recover_next_txn_suppressed),
 	KUNIT_CASE(test_revoke_recover_prior_txn_replayed),
 	KUNIT_CASE(test_revoke_recover_relogged_after_revoke_replayed),
+	/* Phase 8: concurrency and anon-sb tests. */
+	KUNIT_CASE(test_cancel_revoke_unhashed_file_buffer_clears_bdev_alias),
 	{}
 };
 
diff --git a/fs/jbd2/transaction-test.c b/fs/jbd2/transaction-test.c
index 8863ebef6fa2..e8c2587dc60d 100644
--- a/fs/jbd2/transaction-test.c
+++ b/fs/jbd2/transaction-test.c
@@ -1,23 +1,28 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * KUnit tests for fs/jbd2/transaction.c (single-thread coverage).
+ * KUnit tests for fs/jbd2/transaction.c.
  */
 
 #include <kunit/test.h>
 #include <linux/buffer_head.h>
 #include <linux/completion.h>
+#include <linux/fs.h>
 #include <linux/jbd2.h>
 #include <linux/jiffies.h>
 #include <linux/ktime.h>
+#include <linux/limits.h>
+#include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pagemap.h>
+#include <linux/percpu_counter.h>
 #include <linux/sched.h>
 #include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
 #include <linux/timer.h>
+#include <linux/wait.h>
 
 #include "jbd2-test-lib.h"
 
@@ -2601,6 +2606,1894 @@ static void test_tx_refile_buffer_unfile_and_promote(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
 }
 
+/* Phase 8: concurrency ([2nd-thread], [pause-gate]) and [anon-sb] tests. */
+
+static int t_p8_worker_force_commit_fn(void *arg)
+{
+	return jbd2_journal_force_commit(arg);
+}
+
+struct t_p8_start_handle_ctx {
+	journal_t *journal;
+	int nblocks;
+	tid_t joined_tid;
+};
+
+static int t_p8_worker_start_handle_fn(void *arg)
+{
+	struct t_p8_start_handle_ctx *ctx = arg;
+	handle_t *h;
+
+	h = jbd2_journal_start(ctx->journal, ctx->nblocks);
+	if (IS_ERR(h))
+		return PTR_ERR(h);
+
+	ctx->joined_tid = h->h_transaction->t_tid;
+	return jbd2_journal_stop(h);
+}
+
+struct t_p8_lock_updates_ctx {
+	journal_t *journal;
+	struct completion acquired;
+	struct completion release;
+};
+
+/*
+ * CRITICAL LOCKDEP RULE: the same worker thread that calls
+ * jbd2_journal_lock_updates() holds the barrier via completion and calls
+ * jbd2_journal_unlock_updates() before exiting.
+ */
+static int t_p8_worker_lock_updates_hold_fn(void *arg)
+{
+	struct t_p8_lock_updates_ctx *ctx = arg;
+
+	jbd2_journal_lock_updates(ctx->journal);
+	complete(&ctx->acquired);
+	wait_for_completion_timeout(&ctx->release, 5 * HZ);
+	jbd2_journal_unlock_updates(ctx->journal);
+	return 0;
+}
+
+struct t_p8_start_reserved_ctx {
+	handle_t *rsv;
+	tid_t joined_tid;
+};
+
+static int t_p8_worker_start_reserved_fn(void *arg)
+{
+	struct t_p8_start_reserved_ctx *ctx = arg;
+	int err;
+
+	err = jbd2_journal_start_reserved(ctx->rsv, 0, 0);
+	if (err)
+		return err;
+
+	ctx->joined_tid = ctx->rsv->h_transaction->t_tid;
+	return jbd2_journal_stop(ctx->rsv);
+}
+
+static bool t_p8_wait_running_state(journal_t *j, int want_state,
+				    unsigned long timeout)
+{
+	unsigned long deadline = jiffies + timeout;
+
+	while (time_before(jiffies, deadline)) {
+		int st = -1;
+
+		read_lock(&j->j_state_lock);
+		if (j->j_running_transaction)
+			st = j->j_running_transaction->t_state;
+		read_unlock(&j->j_state_lock);
+		if (st == want_state)
+			return true;
+		cond_resched();
+		schedule_timeout_uninterruptible(1);
+	}
+	return false;
+}
+
+struct t_p8_frozen_trigger {
+	struct jbd2_buffer_trigger_type trig;
+	unsigned int calls;
+	u8 stamp;
+};
+
+static void t_p8_frozen_cb(struct jbd2_buffer_trigger_type *type,
+			   struct buffer_head *bh, void *mapped_data,
+			   size_t size)
+{
+	struct t_p8_frozen_trigger *ft =
+		container_of(type, struct t_p8_frozen_trigger, trig);
+
+	ft->calls++;
+	if (size > 1)
+		((u8 *)mapped_data)[1] = ft->stamp;
+}
+
+static void test_start_handle_blocks_on_locked_txn(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w;
+	struct t_p8_start_handle_ctx *ctx;
+	handle_t *h;
+	tid_t tid1;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	ctx = jbd2_test_fx_zalloc(fx, sizeof(*ctx));
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+	tid1 = h->h_transaction->t_tid;
+
+	/* Trigger commit while h stays open: T1 enters T_LOCKED and waits. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, NULL), 1);
+	KUNIT_EXPECT_TRUE(test,
+			  t_p8_wait_running_state(fx->journal, T_LOCKED,
+						  2 * HZ));
+
+	ctx->journal = fx->journal;
+	ctx->nblocks = 1;
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_start_handle_fn, ctx);
+
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_worker_wait_wq(w,
+						   &fx->journal->j_wait_transaction_locked,
+						   2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&w->done));
+
+	/* Always stop h before joining worker so kjournald2 can advance T1. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+	KUNIT_EXPECT_EQ(test, ctx->joined_tid, tid1 + 1);
+}
+
+static void test_start_handle_blocks_on_log_space(struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w;
+	struct t_p8_start_handle_ctx *ctx;
+	unsigned long space_before, space_after;
+	int t, i;
+
+	/*
+	 * Minimal 1024-block separate journal (1 KiB blocks, CSUM_V3):
+	 * j_max_transaction_buffers = 341, max user buffers = 334.
+	 * Four transactions of 180 blocks consume ~736 of 1023 log blocks,
+	 * dropping jbd2_log_space_left() below j_max_transaction_buffers.
+	 */
+	fs_disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	j_disk = jbd2_test_disk_create(test, 1024, 1024, 0);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk, 0, 1024);
+	ctx = jbd2_test_fx_zalloc(fx, sizeof(*ctx));
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.sb_blk = 0;
+	p.s_first = 1;
+	p.s_maxlen = 1024;
+	p.s_head = 1;
+	jbd2_test_format(j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	for (t = 0; t < 4; t++) {
+		handle_t *h;
+		int err = 0;
+
+		h = jbd2_journal_start(fx->journal, 180);
+		KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+		for (i = 0; i < 180; i++) {
+			struct buffer_head *bh;
+
+			bh = __getblk(fs_disk->bdev, (u64)t * 180 + i, 1024);
+			if (!bh) {
+				err = -ENOMEM;
+				break;
+			}
+			err = jbd2_journal_get_write_access(h, bh);
+			if (err) {
+				brelse(bh);
+				break;
+			}
+			memset(bh->b_data, 0x40 + t, 1024);
+			set_buffer_uptodate(bh);
+			err = jbd2_journal_dirty_metadata(h, bh);
+			brelse(bh);
+			if (err)
+				break;
+		}
+		KUNIT_EXPECT_EQ(test, err, 0);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+		KUNIT_ASSERT_EQ(test, err, 0);
+		KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal),
+				0);
+	}
+
+	read_lock(&fx->journal->j_state_lock);
+	space_before = jbd2_log_space_left(fx->journal);
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_ASSERT_LT(test, space_before,
+			(unsigned long)fx->journal->j_max_transaction_buffers);
+
+	/*
+	 * Gate checkpoint writeback on fs_disk so start_this_handle() ->
+	 * __jbd2_log_wait_for_space() -> jbd2_log_do_checkpoint() pauses
+	 * deterministically inside the worker.
+	 */
+	jbd2_test_gate_arm(fs_disk, JBD2_IO_WRITE, false, 0, 0);
+
+	ctx->journal = fx->journal;
+	ctx->nblocks = 1;
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_start_handle_fn, ctx);
+
+	KUNIT_EXPECT_TRUE(test, jbd2_test_gate_wait_hit(fs_disk, 2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&w->done));
+	KUNIT_EXPECT_TRUE(test, mutex_is_locked(&fx->journal->j_checkpoint_mutex));
+
+	jbd2_test_gate_release(fs_disk);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	read_lock(&fx->journal->j_state_lock);
+	space_after = jbd2_log_space_left(fx->journal);
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_GE(test, space_after,
+			(unsigned long)fx->journal->j_max_transaction_buffers);
+}
+
+static void test_lock_updates_waits_open_handle_and_blocks_new_start(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w_lock, *w_start;
+	struct t_p8_lock_updates_ctx *lock_ctx;
+	struct t_p8_start_handle_ctx *start_ctx;
+	handle_t *h;
+	int bcount;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	lock_ctx = jbd2_test_fx_zalloc(fx, sizeof(*lock_ctx));
+	start_ctx = jbd2_test_fx_zalloc(fx, sizeof(*start_ctx));
+	KUNIT_ASSERT_NOT_NULL(test, lock_ctx);
+	KUNIT_ASSERT_NOT_NULL(test, start_ctx);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+
+	lock_ctx->journal = fx->journal;
+	init_completion(&lock_ctx->acquired);
+	init_completion(&lock_ctx->release);
+
+	/* 1. lock_updates() must wait on j_wait_updates until h stops. */
+	w_lock = jbd2_test_worker_start(test, fx,
+					t_p8_worker_lock_updates_hold_fn,
+					lock_ctx);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_worker_wait_wq(w_lock,
+						   &fx->journal->j_wait_updates,
+						   2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&lock_ctx->acquired));
+
+	read_lock(&fx->journal->j_state_lock);
+	bcount = fx->journal->j_barrier_count;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_EQ(test, bcount, 1);
+
+	/* Stopping h lets w_lock acquire j_barrier and signal acquired. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_EXPECT_NE(test,
+			wait_for_completion_timeout(&lock_ctx->acquired, 2 * HZ),
+			0UL);
+	KUNIT_EXPECT_TRUE(test, mutex_is_locked(&fx->journal->j_barrier));
+
+	/* 2. A new handle start blocks on j_wait_transaction_locked while locked. */
+	start_ctx->journal = fx->journal;
+	start_ctx->nblocks = 1;
+	w_start = jbd2_test_worker_start(test, fx, t_p8_worker_start_handle_fn,
+					 start_ctx);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_worker_wait_wq(w_start,
+						   &fx->journal->j_wait_transaction_locked,
+						   2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&w_start->done));
+
+	/* Release barrier on the same worker thread that acquired it. */
+	complete(&lock_ctx->release);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w_lock, 2 * HZ));
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w_start, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w_start->ret, 0);
+
+	read_lock(&fx->journal->j_state_lock);
+	bcount = fx->journal->j_barrier_count;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_EQ(test, bcount, 0);
+	KUNIT_EXPECT_FALSE(test, mutex_is_locked(&fx->journal->j_barrier));
+}
+
+static void test_start_reserved_bypasses_locked_txn_and_barrier(
+		struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_test_worker *w_rsv, *w_lock;
+	struct t_p8_start_reserved_ctx *rsv_ctx;
+	struct t_p8_lock_updates_ctx *lock_ctx;
+	handle_t *h, *rsv;
+	tid_t tid1;
+	int bcount, err;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	rsv_ctx = jbd2_test_fx_zalloc(fx, sizeof(*rsv_ctx));
+	lock_ctx = jbd2_test_fx_zalloc(fx, sizeof(*lock_ctx));
+	KUNIT_ASSERT_NOT_NULL(test, rsv_ctx);
+	KUNIT_ASSERT_NOT_NULL(test, lock_ctx);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/*
+	 * Subcase 1: jbd2_journal_start_reserved() succeeds immediately against
+	 * a T_LOCKED transaction without waiting for the commit to switch.
+	 */
+	h = jbd2__journal_start(fx->journal, 2, 2, 0, GFP_NOFS, 0, 0);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+	tid1 = h->h_transaction->t_tid;
+	rsv = h->h_rsv_handle;
+	h->h_rsv_handle = NULL;
+	if (!rsv) {
+		jbd2_journal_stop(h);
+		KUNIT_FAIL_AND_ABORT(test, "missing reserved handle");
+	}
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, NULL), 1);
+	KUNIT_EXPECT_TRUE(test,
+			  t_p8_wait_running_state(fx->journal, T_LOCKED,
+						  2 * HZ));
+
+	rsv_ctx->rsv = rsv;
+	w_rsv = jbd2_test_worker_start(test, fx, t_p8_worker_start_reserved_fn,
+				       rsv_ctx);
+
+	/* Must finish while h is still open holding T1 in T_LOCKED. */
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w_rsv, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w_rsv->ret, 0);
+	KUNIT_EXPECT_EQ(test, rsv_ctx->joined_tid, tid1);
+	KUNIT_EXPECT_EQ(test, atomic_read(&fx->journal->j_reserved_credits), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_log_wait_commit(fx->journal, tid1), 0);
+
+	/*
+	 * Subcase 2: jbd2_journal_start_reserved() succeeds even when
+	 * j_barrier_count > 0 (lock_updates() waits on j_wait_reserved for the
+	 * reserved handle to complete, so reserved handles must bypass the
+	 * barrier to avoid deadlock).
+	 */
+	h = jbd2__journal_start(fx->journal, 2, 2, 0, GFP_NOFS, 0, 0);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+	rsv = h->h_rsv_handle;
+	h->h_rsv_handle = NULL;
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_ASSERT_NOT_NULL(test, rsv);
+
+	lock_ctx->journal = fx->journal;
+	init_completion(&lock_ctx->acquired);
+	init_completion(&lock_ctx->release);
+	w_lock = jbd2_test_worker_start(test, fx,
+					t_p8_worker_lock_updates_hold_fn,
+					lock_ctx);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_worker_wait_wq(w_lock,
+						   &fx->journal->j_wait_reserved,
+						   2 * HZ));
+	KUNIT_EXPECT_FALSE(test, completion_done(&lock_ctx->acquired));
+
+	read_lock(&fx->journal->j_state_lock);
+	bcount = fx->journal->j_barrier_count;
+	read_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_EQ(test, bcount, 1);
+
+	/* Starting the reserved handle succeeds immediately and unblocks w_lock. */
+	err = jbd2_journal_start_reserved(rsv, 0, 0);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (!err)
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(rsv), 0);
+
+	KUNIT_EXPECT_NE(test,
+			wait_for_completion_timeout(&lock_ctx->acquired, 2 * HZ),
+			0UL);
+	complete(&lock_ctx->release);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w_lock, 2 * HZ));
+}
+
+static void test_get_write_access_committing_metadata_and_forget(
+		struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *gate_inode;
+	struct jbd2_inode *gate_ji;
+	struct buffer_head *bh_meta, *bh_forget;
+	struct journal_head *jh_meta, *jh_forget;
+	struct t_p8_frozen_trigger *ftrig;
+	struct jbd2_test_worker *w;
+	transaction_t *t1, *t2;
+	handle_t *h;
+	char *frozen_ptr;
+
+	disk = jbd2_test_disk_create(test, 1024, JBD2_TEST_DEFAULT_DISK_BLOCKS,
+				     0);
+	asb = jbd2_test_anon_sb_create(test, disk);
+	gate_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk,
+					    JBD2_TEST_SINGLE_SB_BLK,
+					    JBD2_TEST_SINGLE_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	ftrig = jbd2_test_fx_zalloc(fx, sizeof(*ftrig));
+	ftrig->trig.t_frozen = t_p8_frozen_cb;
+	ftrig->stamp = 0x55;
+	gate_ji = jbd2_test_fx_zalloc(fx, sizeof(*gate_ji));
+	jbd2_journal_init_jbd_inode(gate_ji, gate_inode);
+
+	bh_meta = __getblk(disk->bdev, 10, 1024);
+	KUNIT_ASSERT_NOT_NULL(test, bh_meta);
+	bh_forget = __getblk(disk->bdev, 11, 1024);
+	if (!bh_forget) {
+		brelse(bh_meta);
+		KUNIT_FAIL_AND_ABORT(test, "__getblk(bh_forget) failed");
+	}
+
+	/* Commit bh_forget in T0 so it sits dirty on T0's checkpoint list. */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T0) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bhs;
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh_forget), 0);
+	memset(bh_forget->b_data, 0x33, 1024);
+	set_buffer_uptodate(bh_forget);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh_forget), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	if (jbd2_journal_force_commit(fx->journal)) {
+		KUNIT_FAIL(test, "force_commit(T0) failed");
+		goto out_bhs;
+	}
+
+	/*
+	 * Build T1: bh_meta on BJ_Metadata (with t_frozen trigger), bh_forget
+	 * forgotten onto BJ_Forget, and gate_ji attached with JI_WRITE_DATA to
+	 * pause T1 in T_FLUSH before any buffer moves to BJ_Shadow.
+	 */
+	h = jbd2_journal_start(fx->journal, 2);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T1) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bhs;
+	}
+	t1 = h->h_transaction;
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh_meta), 0);
+	memset(bh_meta->b_data, 0xaa, 1024);
+	set_buffer_uptodate(bh_meta);
+	jbd2_journal_set_triggers(bh_meta, &ftrig->trig);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh_meta), 0);
+
+	get_bh(bh_forget);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_forget(h, bh_forget), 0);
+
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	jh_meta = bh2jh(bh_meta);
+	jh_forget = bh2jh(bh_forget);
+	KUNIT_EXPECT_PTR_EQ(test, jh_meta->b_transaction, t1);
+	KUNIT_EXPECT_EQ(test, jh_meta->b_jlist, BJ_Metadata);
+	KUNIT_EXPECT_FALSE(test, buffer_shadow(bh_meta));
+	KUNIT_EXPECT_PTR_EQ(test, jh_forget->b_transaction, t1);
+	KUNIT_EXPECT_EQ(test, jh_forget->b_jlist, BJ_Forget);
+
+	/* Start T2 while T1 is paused in T_FLUSH. */
+	h = jbd2_journal_start(fx->journal, 2);
+	if (!IS_ERR(h)) {
+		t2 = h->h_transaction;
+
+		/*
+		 * 1. Committing BJ_Metadata: allocates b_frozen_data, fires
+		 * t_frozen before copying, saves b_frozen_triggers, and sets
+		 * b_next_transaction = T2.
+		 */
+		KUNIT_EXPECT_EQ(test,
+				jbd2_journal_get_write_access(h, bh_meta), 0);
+		frozen_ptr = jh_meta->b_frozen_data;
+		KUNIT_EXPECT_NOT_NULL(test, frozen_ptr);
+		KUNIT_EXPECT_EQ(test, ftrig->calls, 1U);
+		if (frozen_ptr) {
+			KUNIT_EXPECT_EQ(test, (u8)frozen_ptr[0], (u8)0xaa);
+			KUNIT_EXPECT_EQ(test, (u8)frozen_ptr[1], (u8)0x55);
+		}
+		KUNIT_EXPECT_PTR_EQ(test, jh_meta->b_frozen_triggers,
+				    &ftrig->trig);
+		KUNIT_EXPECT_PTR_EQ(test, jh_meta->b_next_transaction, t2);
+		KUNIT_EXPECT_PTR_EQ(test, jh_meta->b_transaction, t1);
+
+		/*
+		 * 2. Second call reuses b_frozen_data without re-copying or
+		 * re-firing t_frozen.
+		 */
+		bh_meta->b_data[0] = (char)0xbb;
+		KUNIT_EXPECT_EQ(test,
+				jbd2_journal_get_write_access(h, bh_meta), 0);
+		KUNIT_EXPECT_PTR_EQ(test, jh_meta->b_frozen_data, frozen_ptr);
+		KUNIT_EXPECT_EQ(test, ftrig->calls, 1U);
+		if (frozen_ptr)
+			KUNIT_EXPECT_EQ(test, (u8)frozen_ptr[0], (u8)0xaa);
+
+		/*
+		 * 3. Committing BJ_Forget (force_copy == 0): sets
+		 * b_next_transaction = T2 without allocating b_frozen_data.
+		 */
+		KUNIT_EXPECT_EQ(test,
+				jbd2_journal_get_write_access(h, bh_forget), 0);
+		KUNIT_EXPECT_NULL(test, jh_forget->b_frozen_data);
+		KUNIT_EXPECT_PTR_EQ(test, jh_forget->b_next_transaction, t2);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start(T2) failed: %ld",
+			   PTR_ERR(h));
+	}
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+	/* T1 used pre-frozen copy without firing t_frozen a second time. */
+	KUNIT_EXPECT_EQ(test, ftrig->calls, 1U);
+
+	/* Clear trigger before stopping h / teardown. */
+	jbd2_journal_set_triggers(bh_meta, NULL);
+	if (!IS_ERR(h))
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+out_bhs:
+	brelse(bh_meta);
+	brelse(bh_forget);
+}
+
+static void test_get_create_access_committing_forget_and_metadata(
+		struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *gate_inode;
+	struct jbd2_inode *gate_ji;
+	struct buffer_head *bh_forget, *bh_meta;
+	struct jbd2_test_worker *w;
+	transaction_t *t2;
+	handle_t *h;
+	int err;
+
+	disk = jbd2_test_disk_create(test, 1024, JBD2_TEST_DEFAULT_DISK_BLOCKS,
+				     0);
+	asb = jbd2_test_anon_sb_create(test, disk);
+	gate_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk,
+					    JBD2_TEST_SINGLE_SB_BLK,
+					    JBD2_TEST_SINGLE_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	gate_ji = jbd2_test_fx_zalloc(fx, sizeof(*gate_ji));
+	jbd2_journal_init_jbd_inode(gate_ji, gate_inode);
+
+	bh_forget = __getblk(disk->bdev, 12, 1024);
+	KUNIT_ASSERT_NOT_NULL(test, bh_forget);
+	bh_meta = __getblk(disk->bdev, 13, 1024);
+	if (!bh_meta) {
+		brelse(bh_forget);
+		KUNIT_FAIL_AND_ABORT(test, "__getblk(bh_meta) failed");
+	}
+
+	/* Commit bh_forget in T0 so T1's forget files it onto BJ_Forget. */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T0) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bhs;
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh_forget), 0);
+	memset(bh_forget->b_data, 0x21, 1024);
+	set_buffer_uptodate(bh_forget);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh_forget), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	if (jbd2_journal_force_commit(fx->journal)) {
+		KUNIT_FAIL(test, "force_commit(T0) failed");
+		goto out_bhs;
+	}
+
+	h = jbd2_journal_start(fx->journal, 2);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T1) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bhs;
+	}
+	get_bh(bh_forget);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_forget(h, bh_forget), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh_meta), 0);
+	memset(bh_meta->b_data, 0x22, 1024);
+	set_buffer_uptodate(bh_meta);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh_meta), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	h = jbd2_journal_start(fx->journal, 2);
+	if (!IS_ERR(h)) {
+		t2 = h->h_transaction;
+
+		/* 1. Committing BJ_Forget succeeds and sets b_next_transaction. */
+		lock_buffer(bh_forget);
+		err = jbd2_journal_get_create_access(h, bh_forget);
+		unlock_buffer(bh_forget);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		KUNIT_EXPECT_PTR_EQ(test, bh2jh(bh_forget)->b_next_transaction,
+				    t2);
+		KUNIT_EXPECT_EQ(test, bh2jh(bh_forget)->b_modified, 0U);
+		KUNIT_EXPECT_NULL(test, bh2jh(bh_forget)->b_frozen_data);
+
+		/* 2. Committing BJ_Metadata aborts the journal with -EROFS. */
+		lock_buffer(bh_meta);
+		err = jbd2_journal_get_create_access(h, bh_meta);
+		unlock_buffer(bh_meta);
+		KUNIT_EXPECT_EQ(test, err, -EROFS);
+		KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+		KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -EROFS);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start(T2) failed: %ld",
+			   PTR_ERR(h));
+	}
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, -EIO);
+
+	if (!IS_ERR(h))
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), -EIO);
+
+	jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+out_bhs:
+	brelse(bh_forget);
+	brelse(bh_meta);
+}
+
+static void test_get_undo_access_committing_forget_forces_frozen_copy(
+		struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *gate_inode;
+	struct jbd2_inode *gate_ji;
+	struct buffer_head *bh;
+	struct journal_head *jh;
+	struct jbd2_test_worker *w;
+	transaction_t *t2;
+	handle_t *h;
+
+	disk = jbd2_test_disk_create(test, 1024, JBD2_TEST_DEFAULT_DISK_BLOCKS,
+				     0);
+	asb = jbd2_test_anon_sb_create(test, disk);
+	gate_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk,
+					    JBD2_TEST_SINGLE_SB_BLK,
+					    JBD2_TEST_SINGLE_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	gate_ji = jbd2_test_fx_zalloc(fx, sizeof(*gate_ji));
+	jbd2_journal_init_jbd_inode(gate_ji, gate_inode);
+
+	bh = __getblk(disk->bdev, 14, 1024);
+	KUNIT_ASSERT_NOT_NULL(test, bh);
+
+	/* Commit bh in T0 so T1's forget puts it on T1's BJ_Forget list. */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T0) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bh;
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh), 0);
+	memset(bh->b_data, 0x44, 1024);
+	set_buffer_uptodate(bh);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	if (jbd2_journal_force_commit(fx->journal)) {
+		KUNIT_FAIL(test, "force_commit(T0) failed");
+		goto out_bh;
+	}
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T1) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bh;
+	}
+	get_bh(bh);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_forget(h, bh), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	jh = bh2jh(bh);
+	KUNIT_EXPECT_EQ(test, jh->b_jlist, BJ_Forget);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (!IS_ERR(h)) {
+		t2 = h->h_transaction;
+
+		/*
+		 * Unlike get_write_access(), get_undo_access() passes
+		 * force_copy = 1 so b_frozen_data is still created on BJ_Forget.
+		 */
+		KUNIT_EXPECT_EQ(test, jbd2_journal_get_undo_access(h, bh), 0);
+		KUNIT_EXPECT_NOT_NULL(test, jh->b_frozen_data);
+		if (jh->b_frozen_data)
+			KUNIT_EXPECT_EQ(test, (u8)jh->b_frozen_data[0],
+					(u8)0x44);
+		KUNIT_EXPECT_NOT_NULL(test, jh->b_committed_data);
+		if (jh->b_committed_data)
+			KUNIT_EXPECT_EQ(test, (u8)jh->b_committed_data[0],
+					(u8)0x44);
+		KUNIT_EXPECT_PTR_EQ(test, jh->b_next_transaction, t2);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start(T2) failed: %ld",
+			   PTR_ERR(h));
+	}
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	if (!IS_ERR(h))
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+out_bh:
+	brelse(bh);
+}
+
+static void test_dirty_metadata_committing_with_next_txn(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *gate_inode;
+	struct jbd2_inode *gate_ji;
+	struct buffer_head *bh;
+	struct journal_head *jh;
+	struct jbd2_test_worker *w;
+	transaction_t *t1, *t2 = NULL;
+	handle_t *h;
+	int credits_before;
+
+	disk = jbd2_test_disk_create(test, 1024, JBD2_TEST_DEFAULT_DISK_BLOCKS,
+				     0);
+	asb = jbd2_test_anon_sb_create(test, disk);
+	gate_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk,
+					    JBD2_TEST_SINGLE_SB_BLK,
+					    JBD2_TEST_SINGLE_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	gate_ji = jbd2_test_fx_zalloc(fx, sizeof(*gate_ji));
+	jbd2_journal_init_jbd_inode(gate_ji, gate_inode);
+
+	bh = __getblk(disk->bdev, 15, 1024);
+	KUNIT_ASSERT_NOT_NULL(test, bh);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T1) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bh;
+	}
+	t1 = h->h_transaction;
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh), 0);
+	memset(bh->b_data, 0x51, 1024);
+	set_buffer_uptodate(bh);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	jh = bh2jh(bh);
+	h = jbd2_journal_start(fx->journal, 2);
+	if (!IS_ERR(h)) {
+		t2 = h->h_transaction;
+		KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh), 0);
+		KUNIT_EXPECT_EQ(test, jh->b_modified, 0U);
+		KUNIT_EXPECT_PTR_EQ(test, jh->b_next_transaction, t2);
+
+		bh->b_data[0] = (char)0x52;
+		credits_before = h->h_total_credits;
+		KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh), 0);
+
+		/*
+		 * Buffer consumes 1 credit, sets b_modified and BH_JBDDirty,
+		 * and remains on committing T1's BJ_Metadata list until T1
+		 * finishes committing.
+		 */
+		KUNIT_EXPECT_EQ(test, jh->b_modified, 1U);
+		KUNIT_EXPECT_TRUE(test, buffer_jbddirty(bh));
+		KUNIT_EXPECT_EQ(test, h->h_total_credits, credits_before - 1);
+		KUNIT_EXPECT_PTR_EQ(test, jh->b_transaction, t1);
+		KUNIT_EXPECT_EQ(test, jh->b_jlist, BJ_Metadata);
+		KUNIT_EXPECT_PTR_EQ(test, jh->b_next_transaction, t2);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start(T2) failed: %ld",
+			   PTR_ERR(h));
+	}
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	/* After T1 finishes, jh must be refiled onto T2's BJ_Metadata list. */
+	if (!IS_ERR(h)) {
+		KUNIT_EXPECT_PTR_EQ(test, jh->b_transaction, t2);
+		KUNIT_EXPECT_NULL(test, jh->b_next_transaction);
+		KUNIT_EXPECT_EQ(test, jh->b_jlist, BJ_Metadata);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	}
+
+	jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+out_bh:
+	brelse(bh);
+}
+
+static void test_forget_committing_txn_freed_and_credit_refund(
+		struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *gate_inode;
+	struct jbd2_inode *gate_ji;
+	struct buffer_head *bh1, *bh2, *bh3;
+	struct jbd2_test_worker *w;
+	transaction_t *t1, *t2;
+	handle_t *h;
+	int credits;
+
+	disk = jbd2_test_disk_create(test, 1024, JBD2_TEST_DEFAULT_DISK_BLOCKS,
+				     0);
+	asb = jbd2_test_anon_sb_create(test, disk);
+	gate_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk,
+					    JBD2_TEST_SINGLE_SB_BLK,
+					    JBD2_TEST_SINGLE_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	gate_ji = jbd2_test_fx_zalloc(fx, sizeof(*gate_ji));
+	jbd2_journal_init_jbd_inode(gate_ji, gate_inode);
+
+	bh1 = __getblk(disk->bdev, 16, 1024);
+	KUNIT_ASSERT_NOT_NULL(test, bh1);
+	bh2 = __getblk(disk->bdev, 17, 1024);
+	if (!bh2) {
+		brelse(bh1);
+		KUNIT_FAIL_AND_ABORT(test, "__getblk(bh2) failed");
+	}
+	bh3 = __getblk(disk->bdev, 18, 1024);
+	if (!bh3) {
+		brelse(bh1);
+		brelse(bh2);
+		KUNIT_FAIL_AND_ABORT(test, "__getblk(bh3) failed");
+	}
+
+	h = jbd2_journal_start(fx->journal, 3);
+	if (IS_ERR(h)) {
+		KUNIT_FAIL(test, "jbd2_journal_start(T1) failed: %ld",
+			   PTR_ERR(h));
+		goto out_bhs;
+	}
+	t1 = h->h_transaction;
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh1), 0);
+	memset(bh1->b_data, 0x61, 1024);
+	set_buffer_uptodate(bh1);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh1), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh2), 0);
+	memset(bh2->b_data, 0x62, 1024);
+	set_buffer_uptodate(bh2);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh2), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh3), 0);
+	memset(bh3->b_data, 0x63, 1024);
+	set_buffer_uptodate(bh3);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh3), 0);
+
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	h = jbd2_journal_start(fx->journal, 4);
+	if (!IS_ERR(h)) {
+		t2 = h->h_transaction;
+
+		/*
+		 * Case 1 (bh1): no prior T2 access (b_next_transaction == NULL).
+		 * Sets BH_Freed and b_next_transaction = T2 without credit refund.
+		 */
+		credits = h->h_total_credits;
+		get_bh(bh1);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_forget(h, bh1), 0);
+		KUNIT_EXPECT_TRUE(test, buffer_freed(bh1));
+		KUNIT_EXPECT_PTR_EQ(test, bh2jh(bh1)->b_transaction, t1);
+		KUNIT_EXPECT_PTR_EQ(test, bh2jh(bh1)->b_next_transaction, t2);
+		KUNIT_EXPECT_EQ(test, h->h_total_credits, credits);
+
+		/*
+		 * Case 2 (bh2): get_write_access() in T2 (b_next_transaction == T2,
+		 * was_modified == 0). Sets BH_Freed without refunding credit.
+		 */
+		KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh2), 0);
+		credits = h->h_total_credits;
+		get_bh(bh2);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_forget(h, bh2), 0);
+		KUNIT_EXPECT_TRUE(test, buffer_freed(bh2));
+		KUNIT_EXPECT_PTR_EQ(test, bh2jh(bh2)->b_next_transaction, t2);
+		KUNIT_EXPECT_EQ(test, h->h_total_credits, credits);
+
+		/*
+		 * Case 3 (bh3): get_write_access() + dirty_metadata() in T2
+		 * (b_next_transaction == T2, was_modified == 1). Sets BH_Freed,
+		 * clears b_modified, and refunds 1 credit.
+		 */
+		KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh3), 0);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh3), 0);
+		credits = h->h_total_credits;
+		get_bh(bh3);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_forget(h, bh3), 0);
+		KUNIT_EXPECT_TRUE(test, buffer_freed(bh3));
+		KUNIT_EXPECT_EQ(test, bh2jh(bh3)->b_modified, 0U);
+		KUNIT_EXPECT_PTR_EQ(test, bh2jh(bh3)->b_next_transaction, t2);
+		KUNIT_EXPECT_EQ(test, h->h_total_credits, credits + 1);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start(T2) failed: %ld",
+			   PTR_ERR(h));
+	}
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	if (!IS_ERR(h))
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+out_bhs:
+	brelse(bh1);
+	brelse(bh2);
+	brelse(bh3);
+}
+
+static void test_try_to_free_buffers_anon_sb_folio(struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *inode;
+	struct folio *folio;
+	struct buffer_head *head;
+	handle_t *h;
+	bool freed;
+
+	/* Separate fs_disk keeps 1 KiB file folios clear of the log on 64K PAGE_SIZE. */
+	fs_disk = jbd2_test_disk_create(test, 1024,
+					JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	j_disk = jbd2_test_disk_create(test, 1024,
+				       JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	asb = jbd2_test_anon_sb_create(test, fs_disk);
+	inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk,
+					    JBD2_TEST_SEP_SB_BLK,
+					    JBD2_TEST_SEP_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	folio = jbd2_test_folio_create(test, inode, 0, 0, 1024, fs_disk->bdev);
+	KUNIT_EXPECT_GE(test, folio_size(folio) / 1024, 4UL);
+	head = folio_buffers(folio);
+
+	/* 1. Unlocked folio triggers WARN_ON_ONCE and returns false. */
+	folio_unlock(folio);
+	kunit_warning_suppress(test) {
+		freed = jbd2_journal_try_to_free_buffers(fx->journal, folio);
+	}
+	KUNIT_EXPECT_FALSE(test, freed);
+	KUNIT_EXPECT_NOT_NULL(test, folio_buffers(folio));
+
+	/* 2. Buffer attached to running b_transaction -> false. */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (!IS_ERR(h)) {
+		KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, head),
+				0);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, head), 0);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	} else {
+		folio_put(folio);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+
+	folio_lock(folio);
+	KUNIT_EXPECT_FALSE(test,
+			   jbd2_journal_try_to_free_buffers(fx->journal,
+							    folio));
+	KUNIT_EXPECT_NOT_NULL(test, folio_buffers(folio));
+	folio_unlock(folio);
+
+	/* 3. Dirty checkpoint buffer -> false. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	folio_lock(folio);
+	KUNIT_EXPECT_TRUE(test, buffer_dirty(head));
+	KUNIT_EXPECT_FALSE(test,
+			   jbd2_journal_try_to_free_buffers(fx->journal,
+							    folio));
+	KUNIT_EXPECT_NOT_NULL(test, folio_buffers(folio));
+
+	/* 4. Clean checkpoint buffer -> removes checkpoint, frees buffers -> true. */
+	KUNIT_EXPECT_EQ(test, sync_dirty_buffer(head), 0);
+	KUNIT_EXPECT_FALSE(test, buffer_dirty(head));
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_journal_try_to_free_buffers(fx->journal, folio));
+	KUNIT_EXPECT_NULL(test, folio_buffers(folio));
+	KUNIT_EXPECT_EQ(test,
+			percpu_counter_sum(&fx->journal->j_checkpoint_jh_count),
+			(s64)0);
+
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
+static void test_invalidate_folio_full_unjournaled_running_checkpoint(
+		struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *inode;
+	struct folio *folio0, *folio1, *folio2;
+	struct buffer_head *bh0, *bh1, *f1_bh0, *f2_bh0;
+	handle_t *h;
+	size_t fsz;
+	u64 nbufs;
+
+	fs_disk = jbd2_test_disk_create(test, 1024,
+					JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	j_disk = jbd2_test_disk_create(test, 1024,
+				       JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	asb = jbd2_test_anon_sb_create(test, fs_disk);
+	inode = jbd2_test_create_data_inode(test, asb, 4 * PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk,
+					    JBD2_TEST_SEP_SB_BLK,
+					    JBD2_TEST_SEP_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/*
+	 * Folio 0: mix of clean checkpointed (bh0), running without checkpoint
+	 * (bh1), and unjournaled (bh2..nbufs-1). Full invalidate zaps all and
+	 * frees folio buffers (may_free == 1).
+	 */
+	folio0 = jbd2_test_folio_create(test, inode, 0, 0, 1024, fs_disk->bdev);
+	fsz = folio_size(folio0);
+	nbufs = fsz / 1024;
+	KUNIT_EXPECT_GE(test, nbufs, 4ULL);
+	bh0 = folio_buffers(folio0);
+	bh1 = bh0->b_this_page;
+	folio_unlock(folio0);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		folio_put(folio0);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, sync_dirty_buffer(bh0), 0);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		folio_put(folio0);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh1), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh1), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	folio_lock(folio0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio0,
+						      0, fsz),
+			0);
+	KUNIT_EXPECT_NULL(test, folio_buffers(folio0));
+	folio_unlock(folio0);
+	folio_put(folio0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+
+	/*
+	 * Folio 1: running buffer that also sits on an older checkpoint list.
+	 * __dispose_buffer() refiles it to BJ_Forget (may_free == 0) and zaps
+	 * the buffer while keeping folio_buffers attached until commit.
+	 */
+	folio1 = jbd2_test_folio_create(test, inode, 1, nbufs, 1024,
+					fs_disk->bdev);
+	f1_bh0 = folio_buffers(folio1);
+	folio_unlock(folio1);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		folio_put(folio1);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, f1_bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, f1_bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		folio_put(folio1);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, f1_bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, f1_bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	folio_lock(folio1);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio1,
+						      0, fsz),
+			0);
+	KUNIT_EXPECT_NOT_NULL(test, folio_buffers(folio1));
+	KUNIT_EXPECT_FALSE(test, buffer_mapped(f1_bh0));
+	KUNIT_EXPECT_NULL(test, f1_bh0->b_bdev);
+	KUNIT_EXPECT_EQ(test, bh2jh(f1_bh0)->b_jlist, BJ_Forget);
+	KUNIT_EXPECT_EQ(test, bh2jh(f1_bh0)->b_modified, 0U);
+	folio_unlock(folio1);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	folio_put(folio1);
+
+	/*
+	 * Folio 2: dirty checkpointed buffer with no running or committing
+	 * transaction removes checkpoint and frees buffers (may_free == 1).
+	 */
+	folio2 = jbd2_test_folio_create(test, inode, 2, 2 * nbufs, 1024,
+					fs_disk->bdev);
+	f2_bh0 = folio_buffers(folio2);
+	folio_unlock(folio2);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		folio_put(folio2);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, f2_bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, f2_bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+
+	folio_lock(folio2);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio2,
+						      0, fsz),
+			0);
+	KUNIT_EXPECT_NULL(test, folio_buffers(folio2));
+	folio_unlock(folio2);
+	folio_put(folio2);
+}
+
+static void test_invalidate_folio_partial_and_committing(struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *data_inode, *gate_inode;
+	struct jbd2_inode *gate_ji;
+	struct folio *folio_p, *folio_f1, *folio_f2;
+	struct buffer_head *bh0, *bh1, *bh2, *f1_bh0, *f2_bh0;
+	struct jbd2_test_worker *w;
+	transaction_t *t_run;
+	handle_t *h;
+	size_t fsz;
+	u64 nbufs;
+
+	fs_disk = jbd2_test_disk_create(test, 1024,
+					JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	j_disk = jbd2_test_disk_create(test, 1024,
+				       JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	asb = jbd2_test_anon_sb_create(test, fs_disk);
+	data_inode = jbd2_test_create_data_inode(test, asb, 4 * PAGE_SIZE);
+	gate_inode = jbd2_test_create_data_inode(test, asb, PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk,
+					    JBD2_TEST_SEP_SB_BLK,
+					    JBD2_TEST_SEP_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	gate_ji = jbd2_test_fx_zalloc(fx, sizeof(*gate_ji));
+	jbd2_journal_init_jbd_inode(gate_ji, gate_inode);
+
+	/*
+	 * Part 1: partial-folio invalidation during committing T_FLUSH.
+	 * bh0 [0,1024): unjournaled
+	 * bh1 [1024,2048): committing with b_bdev != NULL -> -EBUSY
+	 * bh2 [2048,3072): dirty checkpointed -> first partial call attaches to
+	 *                  committing BJ_Forget and clears b_bdev; second
+	 *                  partial call on already-zapped bh2 returns 0.
+	 */
+	folio_p = jbd2_test_folio_create(test, data_inode, 0, 0, 1024,
+					 fs_disk->bdev);
+	fsz = folio_size(folio_p);
+	nbufs = fsz / 1024;
+	KUNIT_EXPECT_GE(test, nbufs, 4ULL);
+	bh0 = folio_buffers(folio_p);
+	bh1 = bh0->b_this_page;
+	bh2 = bh1->b_this_page;
+	folio_unlock(folio_p);
+
+	/* Commit bh2 in T0 so it sits dirty on T0's checkpoint list. */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		folio_put(folio_p);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh2), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh2), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+
+	/* Commit bh1 in T1 and pause T1 in T_FLUSH. */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		folio_put(folio_p);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, bh1), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, bh1), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	folio_lock(folio_p);
+
+	/* Partial range [1024, 2048): committing bh1 -> -EBUSY, bh0 untouched. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio_p,
+						      1024, 1024),
+			-EBUSY);
+	KUNIT_EXPECT_TRUE(test, buffer_mapped(bh0));
+	KUNIT_EXPECT_PTR_EQ(test, bh0->b_bdev, fs_disk->bdev);
+	KUNIT_EXPECT_TRUE(test, buffer_mapped(bh1));
+	KUNIT_EXPECT_PTR_EQ(test, bh1->b_bdev, fs_disk->bdev);
+
+	/* Partial range [2048, 3072): zaps checkpointed bh2 onto committing T1. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio_p,
+						      2048, 1024),
+			0);
+	KUNIT_EXPECT_NULL(test, bh2->b_bdev);
+	KUNIT_EXPECT_EQ(test, bh2jh(bh2)->b_jlist, BJ_Forget);
+
+	/* Repeating [2048, 3072) on committing bh2 with b_bdev == NULL -> 0. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio_p,
+						      2048, 1024),
+			0);
+
+	/* Partial range [0, 1024): zaps bh0 only; leaves bh1 untouched. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio_p,
+						      0, 1024),
+			0);
+	KUNIT_EXPECT_FALSE(test, buffer_mapped(bh0));
+	KUNIT_EXPECT_NULL(test, bh0->b_bdev);
+	KUNIT_EXPECT_TRUE(test, buffer_mapped(bh1));
+	KUNIT_EXPECT_PTR_EQ(test, bh1->b_bdev, fs_disk->bdev);
+
+	folio_unlock(folio_p);
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+	folio_put(folio_p);
+
+	/*
+	 * Part 2a: full-folio invalidation on committing buffer WITHOUT a
+	 * running transaction sets BH_Freed, keeps b_next_transaction == NULL,
+	 * clears b_modified, and keeps folio_buffers pinned (may_free == 0).
+	 */
+	folio_f1 = jbd2_test_folio_create(test, data_inode, 1, nbufs, 1024,
+					  fs_disk->bdev);
+	f1_bh0 = folio_buffers(folio_f1);
+	folio_unlock(folio_f1);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+		folio_put(folio_f1);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, f1_bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, f1_bh0), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	folio_lock(folio_f1);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_invalidate_folio(fx->journal, folio_f1,
+						      0, fsz),
+			0);
+	KUNIT_EXPECT_TRUE(test, buffer_freed(f1_bh0));
+	KUNIT_EXPECT_NULL(test, bh2jh(f1_bh0)->b_next_transaction);
+	KUNIT_EXPECT_EQ(test, bh2jh(f1_bh0)->b_modified, 0U);
+	KUNIT_EXPECT_NOT_NULL(test, folio_buffers(folio_f1));
+	folio_unlock(folio_f1);
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+	folio_put(folio_f1);
+
+	/*
+	 * Part 2b: full-folio invalidation on committing buffer WITH an active
+	 * j_running_transaction sets BH_Freed and attaches b_next_transaction.
+	 */
+	folio_f2 = jbd2_test_folio_create(test, data_inode, 2, 2 * nbufs, 1024,
+					  fs_disk->bdev);
+	f2_bh0 = folio_buffers(folio_f2);
+	folio_unlock(folio_f2);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+		folio_put(folio_f2);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_write_access(h, f2_bh0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_dirty_metadata(h, f2_bh0), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, gate_ji, 0,
+							PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	/*
+	 * Create a running transaction (stop handle immediately so we hold no
+	 * handle across folio_lock; j_commit_interval keeps T_run alive).
+	 */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (!IS_ERR(h)) {
+		t_run = h->h_transaction;
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+		folio_lock(folio_f2);
+		KUNIT_EXPECT_EQ(test,
+				jbd2_journal_invalidate_folio(fx->journal,
+							      folio_f2, 0, fsz),
+				0);
+		KUNIT_EXPECT_TRUE(test, buffer_freed(f2_bh0));
+		KUNIT_EXPECT_PTR_EQ(test, bh2jh(f2_bh0)->b_next_transaction,
+				    t_run);
+		KUNIT_EXPECT_EQ(test, bh2jh(f2_bh0)->b_modified, 0U);
+		KUNIT_EXPECT_NOT_NULL(test, folio_buffers(folio_f2));
+		folio_unlock(folio_f2);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start(T_run) failed: %ld",
+			   PTR_ERR(h));
+	}
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	jbd2_journal_release_jbd_inode(fx->journal, gate_ji);
+	folio_put(folio_f2);
+}
+
+static void test_inode_ranged_write_wait_and_errors(struct kunit *test)
+{
+	struct jbd2_test_disk *disk, *disk1, *disk2;
+	struct jbd2_test_anon_sb *asb, *asb1, *asb2;
+	struct jbd2_test_fx *fx, *fx_corrupt1, *fx_corrupt2;
+	struct jbd2_test_sb_params p;
+	struct inode *inode, *inode1, *inode2;
+	struct jbd2_inode *ji, *ji1, *ji2;
+	struct jbd2_test_worker *w;
+	transaction_t *t1, *t2, *cp_txn;
+	handle_t *h;
+	loff_t start = 0, end = 0;
+	int err;
+
+	disk = jbd2_test_disk_create(test, 1024, JBD2_TEST_DEFAULT_DISK_BLOCKS,
+				     0);
+	asb = jbd2_test_anon_sb_create(test, disk);
+	inode = jbd2_test_create_data_inode(test, asb, 8 * PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk,
+					    JBD2_TEST_SINGLE_SB_BLK,
+					    JBD2_TEST_SINGLE_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	ji = jbd2_test_fx_zalloc(fx, sizeof(*ji));
+	jbd2_journal_init_jbd_inode(ji, inode);
+
+	/*
+	 * 1. _wait sets JI_WAIT_DATA only, converts bytes to page range,
+	 * sets t_need_data_flush = 1, and attaches to t_inode_list.
+	 * Subsequent _write calls add JI_WRITE_DATA and merge via min/max.
+	 */
+	h = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+	t1 = h->h_transaction;
+
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_wait(h, ji,
+						       2 * PAGE_SIZE + 100,
+						       500),
+			0);
+	KUNIT_EXPECT_EQ(test, ji->i_flags, (unsigned long)JI_WAIT_DATA);
+	KUNIT_EXPECT_EQ(test, ji->i_dirty_start_page, (pgoff_t)2);
+	KUNIT_EXPECT_EQ(test, ji->i_dirty_end_page, (pgoff_t)3);
+	KUNIT_EXPECT_TRUE(test, jbd2_jinode_get_dirty_range(ji, &start, &end));
+	KUNIT_EXPECT_EQ(test, start, (loff_t)2 * PAGE_SIZE);
+	KUNIT_EXPECT_EQ(test, end, (loff_t)3 * PAGE_SIZE - 1);
+	KUNIT_EXPECT_EQ(test, t1->t_need_data_flush, 1);
+	KUNIT_EXPECT_PTR_EQ(test, ji->i_transaction, t1);
+	KUNIT_EXPECT_FALSE(test, list_empty(&t1->t_inode_list));
+
+	/* Expand lower bound via ranged_write. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, ji, 0, PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, ji->i_flags,
+			(unsigned long)(JI_WRITE_DATA | JI_WAIT_DATA));
+	KUNIT_EXPECT_EQ(test, ji->i_dirty_start_page, (pgoff_t)0);
+	KUNIT_EXPECT_EQ(test, ji->i_dirty_end_page, (pgoff_t)3);
+
+	/* Expand upper bound via ranged_write. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, ji, 4 * PAGE_SIZE,
+							2 * PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, ji->i_dirty_start_page, (pgoff_t)0);
+	KUNIT_EXPECT_EQ(test, ji->i_dirty_end_page, (pgoff_t)6);
+	KUNIT_EXPECT_TRUE(test, jbd2_jinode_get_dirty_range(ji, &start, &end));
+	KUNIT_EXPECT_EQ(test, start, (loff_t)0);
+	KUNIT_EXPECT_EQ(test, end, (loff_t)6 * PAGE_SIZE - 1);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	/*
+	 * 2. Pause T1 in T_FLUSH; attaching ji to T2 sets i_next_transaction
+	 * and sets T2->t_need_data_flush = 1, then T1 commit refiles ji to T2.
+	 */
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	h = jbd2_journal_start(fx->journal, 1);
+	t2 = NULL;
+	if (!IS_ERR(h)) {
+		t2 = h->h_transaction;
+		KUNIT_EXPECT_EQ(test,
+				jbd2_journal_inode_ranged_write(h, ji,
+								PAGE_SIZE,
+								PAGE_SIZE),
+				0);
+		KUNIT_EXPECT_PTR_EQ(test, ji->i_transaction, t1);
+		KUNIT_EXPECT_PTR_EQ(test, ji->i_next_transaction, t2);
+		KUNIT_EXPECT_EQ(test, t2->t_need_data_flush, 1);
+	} else {
+		KUNIT_FAIL(test, "jbd2_journal_start(T2) failed: %ld",
+			   PTR_ERR(h));
+	}
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, 0);
+
+	if (!IS_ERR(h)) {
+		KUNIT_EXPECT_PTR_EQ(test, ji->i_transaction, t2);
+		KUNIT_EXPECT_NULL(test, ji->i_next_transaction);
+
+		/* 3. Aborted handle -> -EROFS. */
+		jbd2_journal_abort_handle(h);
+		KUNIT_EXPECT_EQ(test,
+				jbd2_journal_inode_ranged_write(h, ji, 0,
+								PAGE_SIZE),
+				-EROFS);
+		KUNIT_EXPECT_EQ(test,
+				jbd2_journal_inode_ranged_wait(h, ji, 0,
+							       PAGE_SIZE),
+				-EROFS);
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), -EIO);
+	}
+	jbd2_journal_release_jbd_inode(fx->journal, ji);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/*
+	 * 4a. Corrupt state: i_transaction == NULL && i_next_transaction != NULL
+	 * triggers WARN_ON_ONCE, aborts journal, and returns -EINVAL.
+	 */
+	disk1 = jbd2_test_disk_create(test, 1024, JBD2_TEST_DEFAULT_DISK_BLOCKS,
+				      0);
+	asb1 = jbd2_test_anon_sb_create(test, disk1);
+	inode1 = jbd2_test_create_data_inode(test, asb1, 4 * PAGE_SIZE);
+	fx_corrupt1 = jbd2_test_fx_create_with_disks(test, disk1, disk1,
+						     JBD2_TEST_SINGLE_SB_BLK,
+						     JBD2_TEST_SINGLE_JMAXLEN);
+	fx_corrupt1->anon_sb = asb1;
+	jbd2_test_format(disk1, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx_corrupt1), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx_corrupt1), 0);
+
+	/* Create a real checkpointed transaction pointer to use as stale txn. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx_corrupt1, 10, 0x71),
+			0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx_corrupt1->journal),
+			0);
+	spin_lock(&fx_corrupt1->journal->j_list_lock);
+	cp_txn = fx_corrupt1->journal->j_checkpoint_transactions;
+	spin_unlock(&fx_corrupt1->journal->j_list_lock);
+	KUNIT_ASSERT_NOT_NULL(test, cp_txn);
+
+	ji1 = jbd2_test_fx_zalloc(fx_corrupt1, sizeof(*ji1));
+	jbd2_journal_init_jbd_inode(ji1, inode1);
+	ji1->i_next_transaction = cp_txn;
+
+	h = jbd2_journal_start(fx_corrupt1->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+	kunit_warning_suppress(test) {
+		err = jbd2_journal_inode_ranged_write(h, ji1, 0, PAGE_SIZE);
+	}
+	ji1->i_next_transaction = NULL;
+	KUNIT_EXPECT_EQ(test, err, -EINVAL);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx_corrupt1->journal));
+	KUNIT_EXPECT_EQ(test, fx_corrupt1->journal->j_errno, -EINVAL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), -EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx_corrupt1), -EIO);
+
+	/*
+	 * 4b. Corrupt state: i_transaction set to a stale non-committing txn
+	 * triggers WARN_ON_ONCE, aborts journal, and returns -EINVAL.
+	 */
+	disk2 = jbd2_test_disk_create(test, 1024, JBD2_TEST_DEFAULT_DISK_BLOCKS,
+				      0);
+	asb2 = jbd2_test_anon_sb_create(test, disk2);
+	inode2 = jbd2_test_create_data_inode(test, asb2, 4 * PAGE_SIZE);
+	fx_corrupt2 = jbd2_test_fx_create_with_disks(test, disk2, disk2,
+						     JBD2_TEST_SINGLE_SB_BLK,
+						     JBD2_TEST_SINGLE_JMAXLEN);
+	fx_corrupt2->anon_sb = asb2;
+	jbd2_test_format(disk2, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx_corrupt2), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx_corrupt2), 0);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx_corrupt2, 11, 0x72),
+			0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx_corrupt2->journal),
+			0);
+	spin_lock(&fx_corrupt2->journal->j_list_lock);
+	cp_txn = fx_corrupt2->journal->j_checkpoint_transactions;
+	spin_unlock(&fx_corrupt2->journal->j_list_lock);
+	KUNIT_ASSERT_NOT_NULL(test, cp_txn);
+
+	ji2 = jbd2_test_fx_zalloc(fx_corrupt2, sizeof(*ji2));
+	jbd2_journal_init_jbd_inode(ji2, inode2);
+	ji2->i_transaction = cp_txn;
+
+	h = jbd2_journal_start(fx_corrupt2->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
+	kunit_warning_suppress(test) {
+		err = jbd2_journal_inode_ranged_write(h, ji2, 0, PAGE_SIZE);
+	}
+	ji2->i_transaction = NULL;
+	KUNIT_EXPECT_EQ(test, err, -EINVAL);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx_corrupt2->journal));
+	KUNIT_EXPECT_EQ(test, fx_corrupt2->journal->j_errno, -EINVAL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), -EIO);
+}
+
+static void test_begin_ordered_truncate_states_and_error(struct kunit *test)
+{
+	struct jbd2_test_disk *fs_disk, *j_disk;
+	struct jbd2_test_anon_sb *asb;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *inode;
+	struct folio *folio;
+	struct jbd2_inode *ji;
+	struct jbd2_test_worker *w;
+	handle_t *h;
+	unsigned long flags;
+	unsigned int calls;
+	loff_t last_start, last_end;
+
+	fs_disk = jbd2_test_disk_create(test, 1024,
+					JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	j_disk = jbd2_test_disk_create(test, 1024,
+				       JBD2_TEST_DEFAULT_DISK_BLOCKS, 0);
+	asb = jbd2_test_anon_sb_create(test, fs_disk);
+	inode = jbd2_test_create_data_inode(test, asb, 4 * PAGE_SIZE);
+	fx = jbd2_test_fx_create_with_disks(test, j_disk, fs_disk,
+					    JBD2_TEST_SEP_SB_BLK,
+					    JBD2_TEST_SEP_JMAXLEN);
+	fx->anon_sb = asb;
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	ji = jbd2_test_fx_zalloc(fx, sizeof(*ji));
+	jbd2_journal_init_jbd_inode(ji, inode);
+
+	/*
+	 * filemap_fdatawrite_range() only invokes a_ops->writepages when the
+	 * mapping has at least one dirty folio (PAGECACHE_TAG_DIRTY).
+	 */
+	folio = jbd2_test_folio_create(test, inode, 1, 0, 1024, fs_disk->bdev);
+	folio_mark_dirty(folio);
+	folio_unlock(folio);
+
+	/* 1. i_transaction == NULL -> no-op. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_begin_ordered_truncate(fx->journal, ji,
+							    2048),
+			0);
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	calls = asb->wp_rec.calls;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+	KUNIT_EXPECT_EQ(test, calls, 0U);
+
+	/* 2. i_transaction == j_running_transaction -> no-op. */
+	h = jbd2_journal_start(fx->journal, 1);
+	if (IS_ERR(h)) {
+		folio_put(folio);
+		KUNIT_FAIL_AND_ABORT(test, "jbd2_journal_start failed: %ld",
+				     PTR_ERR(h));
+	}
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_inode_ranged_write(h, ji, 0,
+							2 * PAGE_SIZE),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_begin_ordered_truncate(fx->journal, ji,
+							    2048),
+			0);
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	calls = asb->wp_rec.calls;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+	KUNIT_EXPECT_EQ(test, calls, 0U);
+
+	/*
+	 * 3. i_transaction == j_committing_transaction (paused at
+	 * submit_data_gate before default submit runs filemap_fdatawrite_range):
+	 * invokes a_ops->writepages with [new_size, LLONG_MAX].
+	 */
+	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
+	w = jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
+				   fx->journal);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
+						     2 * HZ));
+
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_begin_ordered_truncate(fx->journal, ji,
+							    2048),
+			0);
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	calls = asb->wp_rec.calls;
+	last_start = asb->wp_rec.last_start;
+	last_end = asb->wp_rec.last_end;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+	KUNIT_EXPECT_EQ(test, calls, 1U);
+	KUNIT_EXPECT_EQ(test, last_start, (loff_t)2048);
+	KUNIT_EXPECT_EQ(test, last_end, (loff_t)LLONG_MAX);
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+
+	/* 4. Writepages error while committing aborts the journal. */
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	asb->wp_rec.inject_err = -EIO;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_begin_ordered_truncate(fx->journal, ji,
+							    1024),
+			-EIO);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -EIO);
+
+	spin_lock_irqsave(&asb->wp_rec.lock, flags);
+	asb->wp_rec.inject_err = 0;
+	calls = asb->wp_rec.calls;
+	last_start = asb->wp_rec.last_start;
+	last_end = asb->wp_rec.last_end;
+	spin_unlock_irqrestore(&asb->wp_rec.lock, flags);
+	KUNIT_EXPECT_EQ(test, calls, 2U);
+	KUNIT_EXPECT_EQ(test, last_start, (loff_t)1024);
+	KUNIT_EXPECT_EQ(test, last_end, (loff_t)LLONG_MAX);
+
+	jbd2_test_cb_gate_release(&fx->submit_data_gate);
+	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
+	KUNIT_EXPECT_EQ(test, w->ret, -EIO);
+
+	jbd2_journal_release_jbd_inode(fx->journal, ji);
+	folio_put(folio);
+}
+
 static struct kunit_case jbd2_transaction_test_cases[] = {
 	/* 1. Handle start, nesting, credits, reserved handles & stop */
 	KUNIT_CASE(test_tx_start_null_journal),
@@ -2638,6 +4531,21 @@ static struct kunit_case jbd2_transaction_test_cases[] = {
 	KUNIT_CASE(test_tx_forget_aborted_handle_drops_ref),
 	KUNIT_CASE(test_tx_file_buffer_transitions_and_dirty_flags),
 	KUNIT_CASE(test_tx_refile_buffer_unfile_and_promote),
+	/* Phase 8: concurrency and anon-sb tests. */
+	KUNIT_CASE(test_start_handle_blocks_on_locked_txn),
+	KUNIT_CASE(test_start_handle_blocks_on_log_space),
+	KUNIT_CASE(test_lock_updates_waits_open_handle_and_blocks_new_start),
+	KUNIT_CASE(test_start_reserved_bypasses_locked_txn_and_barrier),
+	KUNIT_CASE(test_get_write_access_committing_metadata_and_forget),
+	KUNIT_CASE(test_get_create_access_committing_forget_and_metadata),
+	KUNIT_CASE(test_get_undo_access_committing_forget_forces_frozen_copy),
+	KUNIT_CASE(test_dirty_metadata_committing_with_next_txn),
+	KUNIT_CASE(test_forget_committing_txn_freed_and_credit_refund),
+	KUNIT_CASE(test_try_to_free_buffers_anon_sb_folio),
+	KUNIT_CASE(test_invalidate_folio_full_unjournaled_running_checkpoint),
+	KUNIT_CASE(test_invalidate_folio_partial_and_committing),
+	KUNIT_CASE(test_inode_ranged_write_wait_and_errors),
+	KUNIT_CASE(test_begin_ordered_truncate_states_and_error),
 	{}
 };
 
-- 
2.53.0

