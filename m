Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910668;
	b=u0oysHyqKdyO8QwnfAwS7ZrOXVAZu2Uiote7HX/+X+Bo8gpqPlci7hJg4grNHBibegXr
	 ILlTc11rhGHovpcYv8jaNabWHzC6ob10+tU6DWJ3A2fR42kYCGU1k0sz0omDsGmKaBGQK
	 X5Jw99hu8pVoGnrmxPWzdqzihfKlRBBb+95/AmtSNTQqYBtWevOlOsqi6sG1qUh67IApp
	 vZLcaet+Rnni9W597dgOuR3/Wp3UqwnPlY6g029cnmlwuN63R/VrkXyoDMAuZHqLOJ9XZ
	 7HNHUTVe/EK3yP4R/iQ8tlsSrsw0Vu6rT80+8YmxXxOhK0fYCqxY+7sHMzd6INIIPTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910668;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:From:Subject:Date:
	 Content-Type:Content-Transfer-Encoding:X-Lms-Return-Path:Cc:
	 Message-Id:Mime-Version:References:To:In-Reply-To;
	bh=HcRnptuCaMyFMqf2uVW/0V6RZHriNFw+A9+qtSk1Igo=;
	b=JhV/kwarPFHHFQrJipcqI06LfFYrCm72bCwuMWalckvhFrxLzQ2HB1k18EScHs+FiLNX
	 HKmrXqPIuRWsAdyHEdudY9yH5GnT/S060Gs22Cp/s5AO9sh9sMLtHFLhFY+uOwFQ86E7G
	 gw7ocnHmrRZcHp5gqQcb5p1G6m32uq4LWelKWXTiaHYqOA9J/IqQ8zS8drwPiZ5x0ZOaF
	 6f2thCWY2z3A90tyNWHHrZLn6aa3yh7z0W6lo7eUkVF2SEYIR0eLVrDTLFqS7Yusdsc1q
	 n5eJcfjvpyAWpouRJnzIcYjSnuZu2FJ5M07p+tDBUCggqROqCA13F8P6E/lsvwpINXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=eWNPXgu6;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF58E606A334
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF58E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=eWNPXgu6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797910663; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=HcRnptuCaMyFMqf2uVW/0V6RZHriNFw+A9+qtSk1Igo=;
 b=eWNPXgu6knYsf2qfTUQ1aqq82ZDbS+eHMuEkX9tSXjQOGeQmjXA91NkaGlaK3MWzjz8+k6
 GeTA+yYESHQwIQ7BzlU3FK4XtsShFFdmIegDyzREZ8DLDPs8Bh1N22L/f3fJz+8oHLb8/a
 jl4jaSyb27OsUuPc91qiOWhEo9WGe7Ufs6eFAOMO/mBOxuO3hLMjdUTdkmQ3UzWqpgqQ4j
 scqQarvgEv95jE/x2xkdAPPbUY+Kr93tVWLvn3RWLBMFZrFg4TnmG9gG4UrenHHSASOLwM
 Ld/QxxQyYL8Em1iBpnQgL7FmAEnLBFgEZ5LntDIGnH9NqKXOs392VYAltMRqUg==
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
From: "Xing Ma" <maxing.lan@bytedance.com>
Subject: [PATCH v4 2/4] jbd2, ext4: track fast commit tids to preserve staging updates
Date: Tue, 22 Dec 2026 11:37:08 +0800
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b29f085+b3ba06+vger.kernel.org+maxing.lan@bytedance.com>
Cc: "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Message-Id: <20261222113706.1478467-3-maxing.lan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222113706.1478467-1-maxing.lan@bytedance.com>
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>
In-Reply-To: <20261222113706.1478467-1-maxing.lan@bytedance.com>

When a thread waits in jbd2_fc_begin_commit() on an ongoing fast commit,
its own updates may have been queued on FC_Q_STAGING and are therefore
not covered by that commit.  Returning -EALREADY as soon as the ongoing
commit finishes can let fsync() return before those updates reach disk.

Track monotonic u64 j_fc_running_tid and j_fc_committed_tid counters in
jbd2 (avoiding 32-bit tid_t wraparound across long runs of fallbacks):

- Sample j_fc_running_tid once on entry under write_lock(&j_state_lock)
  and loop until either a full commit covers the target tid
  (j_commit_sequence), a newer fast commit batch has been committed
  (j_fc_committed_tid > fc_tid), or fast commit admission is acquired.
  This keeps a single lock acquisition on the uncontended path and drops
  the caller-side retry loop.
- Advance j_fc_committed_tid inside __jbd2_fc_clear_commit_ongoing() on
  successful fast commits only; full commits remain tracked solely via
  j_commit_sequence, and fallback or abort leaves j_fc_committed_tid
  unchanged.
- Wake j_fc_wait on journal abort, propagate -EIO across admission,
  completion, and fallback, and update existing KUnit batch assertions.

Sampling on entry is conservative: overlapping fsync() calls may run
an extra fast commit even when no new updates were staged.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/ext4.h             |  3 --
 fs/ext4/fast_commit-test.c |  8 ++--
 fs/ext4/fast_commit.c      | 16 +++----
 fs/ext4/super.c            |  1 -
 fs/jbd2/journal.c          | 98 +++++++++++++++++++++++++-------------
 include/linux/jbd2.h       | 25 ++++++++++
 6 files changed, 101 insertions(+), 50 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a16..27728802159c6 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -1858,9 +1858,6 @@ struct ext4_sb_info {
 	unsigned int s_awu_min;
 	unsigned int s_awu_max;
 
-	/* Ext4 fast commit sub transaction ID */
-	atomic_t s_fc_subtid;
-
 	/*
 	 * After commit starts, the main queue gets locked, and the further
 	 * updates get added in the staging queue.
diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 68f12b6bff530..57e93c1887fa6 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -947,7 +947,6 @@ static int fast_commit_test_init(struct kunit *test)
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_STAGING]);
 	INIT_LIST_HEAD(&sbi->s_fc_dentry_q[FC_Q_MAIN]);
 	INIT_LIST_HEAD(&sbi->s_fc_dentry_q[FC_Q_STAGING]);
-	atomic_set(&sbi->s_fc_subtid, 0);
 	INIT_LIST_HEAD(&sbi->s_orphan);
 	mutex_init(&sbi->s_orphan_lock);
 	spin_lock_init(&sbi->s_bdev_wb_lock);
@@ -1965,8 +1964,9 @@ static void test_fc_commit_paths(struct kunit *test)
 	ctx->journal.j_commit_request = 9;
 	ctx->running_txn.t_tid = 10;
 	ctx->journal.j_fc_off = 0;
+	ctx->journal.j_fc_running_tid = 0;
+	ctx->journal.j_fc_committed_tid = 0;
 	sbi->s_fc_bytes = 0;
-	atomic_set(&sbi->s_fc_subtid, 0);
 	ctx->journal.j_fs_dev = &ctx->ext_jdev;
 	ctx->fc_flush_calls = 0;
 
@@ -1976,7 +1976,7 @@ static void test_fc_commit_paths(struct kunit *test)
 	ext4_fc_track_range(&ctx->handle, file1, 0, 1);
 
 	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
-	KUNIT_EXPECT_EQ(test, atomic_read(&sbi->s_fc_subtid), 1);
+	KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid, 1ULL);
 	KUNIT_EXPECT_EQ(test, ctx->fc_flush_calls, 1U);
 	KUNIT_EXPECT_PTR_EQ(test, ctx->last_flushed_bdev, &ctx->ext_jdev);
 	KUNIT_EXPECT_EQ(test, sbi->s_fc_bytes, (unsigned int)TEST_BLK_SIZE);
@@ -1988,7 +1988,7 @@ static void test_fc_commit_paths(struct kunit *test)
 	/* Second fast commit in the same TID (block 1 starts with INODE, not HEAD) */
 	ext4_fc_track_inode(&ctx->handle, file1);
 	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
-	KUNIT_EXPECT_EQ(test, atomic_read(&sbi->s_fc_subtid), 2);
+	KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid, 2ULL);
 	KUNIT_EXPECT_EQ(test, sbi->s_fc_bytes, (unsigned int)(2 * TEST_BLK_SIZE));
 	memcpy(&tl, ctx->fc_buf_data[1], EXT4_FC_TAG_BASE_LEN);
 	KUNIT_EXPECT_EQ(test, le16_to_cpu(tl.fc_tag), (u16)EXT4_FC_TAG_INODE);
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 7af33fecda79d..83d53b871e6db 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1586,7 +1586,6 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 	struct super_block *sb = journal->j_private;
 	struct ext4_sb_info *sbi = EXT4_SB(sb);
 	int nblks = 0, ret, bsize = journal->j_blocksize;
-	int subtid = atomic_read(&sbi->s_fc_subtid);
 	int status = EXT4_FC_STATUS_OK, fc_bufs_before = 0;
 	ktime_t start_time, commit_time;
 	int old_ioprio, journal_ioprio;
@@ -1599,16 +1598,15 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 	start_time = ktime_get();
 	old_ioprio = get_current_ioprio();
 
-restart_fc:
 	ret = jbd2_fc_begin_commit(journal, commit_tid);
 	if (ret == -EALREADY) {
-		/* There was an ongoing commit, check if we need to restart */
-		if (atomic_read(&sbi->s_fc_subtid) <= subtid &&
-		    tid_gt(commit_tid, journal->j_commit_sequence))
-			goto restart_fc;
 		ext4_fc_update_stats(sb, EXT4_FC_STATUS_SKIPPED, 0, 0,
 				commit_tid);
 		return 0;
+	} else if (ret == -EIO) {
+		ext4_fc_update_stats(sb, EXT4_FC_STATUS_FAILED, 0, 0,
+				     commit_tid);
+		return -EIO;
 	} else if (ret) {
 		/*
 		 * Commit couldn't start. Just update stats and perform a
@@ -1616,7 +1614,10 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 		 */
 		ext4_fc_update_stats(sb, EXT4_FC_STATUS_FAILED, 0, 0,
 				commit_tid);
-		return jbd2_complete_transaction(journal, commit_tid);
+		ret = jbd2_complete_transaction(journal, commit_tid);
+		if (!ret && unlikely(is_journal_aborted(journal)))
+			ret = -EIO;
+		return ret;
 	}
 
 	/*
@@ -1652,7 +1653,6 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 		status = EXT4_FC_STATUS_FAILED;
 		goto fallback;
 	}
-	atomic_inc(&sbi->s_fc_subtid);
 	ret = jbd2_fc_end_commit(journal);
 	set_task_ioprio(current, old_ioprio);
 	if (ret < 0) {
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04b..c71fd23868f97 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -4644,7 +4644,6 @@ static void ext4_fast_commit_init(struct super_block *sb)
 	struct ext4_sb_info *sbi = EXT4_SB(sb);
 
 	/* Initialize fast commit stuff */
-	atomic_set(&sbi->s_fc_subtid, 0);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_MAIN]);
 	INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_STAGING]);
 	INIT_LIST_HEAD(&sbi->s_fc_dentry_q[FC_Q_MAIN]);
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index 26dd55c243042..6220a9afff7fb 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -695,16 +695,37 @@ int jbd2_log_wait_commit(journal_t *journal, tid_t tid)
 	return err;
 }
 
+static int jbd2_fc_check_state(journal_t *journal, tid_t tid, u64 fc_tid)
+{
+	if (unlikely(is_journal_aborted(journal)))
+		return -EIO;
+	if (tid_geq(journal->j_commit_sequence, tid) ||
+	    journal->j_fc_committed_tid > fc_tid)
+		return -EALREADY;
+	/*
+	 * The log was emptied and the superblock on disk says so, which makes
+	 * recovery skip the fast commit area as well. Only a full commit
+	 * records the log tail again.
+	 */
+	if (journal->j_flags & JBD2_FLUSHED)
+		return -EINVAL;
+	return 0;
+}
+
 /*
  * Start a fast commit. If there's an ongoing fast or full commit wait for
- * it to complete. Returns 0 if a new fast commit was started. Returns -EALREADY
- * if a fast commit is not needed, either because there's an already a commit
- * going on or this tid has already been committed. Returns -EINVAL if no jbd2
- * commit has yet been performed, or none since the journal was last marked
- * empty.
+ * it to complete before re-checking whether a new fast commit is still needed.
+ * Returns 0 if a new fast commit was started. Returns -EALREADY if tid has
+ * already been fully committed or a fast commit covering the batch sampled at
+ * entry has already completed. Returns -EINVAL if no jbd2 commit has yet been
+ * performed, or none since the journal was last marked empty. Returns -EIO if
+ * the journal has been aborted.
  */
 int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
 {
+	u64 fc_tid;
+	int ret;
+
 	if (unlikely(is_journal_aborted(journal)))
 		return -EIO;
 	/*
@@ -715,34 +736,30 @@ int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
 		return -EINVAL;
 
 	write_lock(&journal->j_state_lock);
-	if (tid_geq(journal->j_commit_sequence, tid)) {
-		write_unlock(&journal->j_state_lock);
-		return -EALREADY;
-	}
-
-	/*
-	 * The log was emptied and the superblock on disk says so, which makes
-	 * recovery skip the fast commit area as well. Only a full commit
-	 * records the log tail again.
-	 */
-	if (journal->j_flags & JBD2_FLUSHED) {
-		write_unlock(&journal->j_state_lock);
-		return -EINVAL;
-	}
-
-	if (journal->j_flags & JBD2_FULL_COMMIT_ONGOING ||
-	    (journal->j_flags & JBD2_FAST_COMMIT_ONGOING)) {
-		DEFINE_WAIT(wait);
+	fc_tid = journal->j_fc_running_tid;
+	while (1) {
+		ret = jbd2_fc_check_state(journal, tid, fc_tid);
+		if (ret) {
+			write_unlock(&journal->j_state_lock);
+			return ret;
+		}
+		if (journal->j_flags &
+		    (JBD2_FULL_COMMIT_ONGOING | JBD2_FAST_COMMIT_ONGOING)) {
+			DEFINE_WAIT(wait);
 
-		prepare_to_wait(&journal->j_fc_wait, &wait,
-				TASK_UNINTERRUPTIBLE);
-		write_unlock(&journal->j_state_lock);
-		schedule();
-		finish_wait(&journal->j_fc_wait, &wait);
-		return -EALREADY;
+			prepare_to_wait(&journal->j_fc_wait, &wait,
+					TASK_UNINTERRUPTIBLE);
+			write_unlock(&journal->j_state_lock);
+			schedule();
+			finish_wait(&journal->j_fc_wait, &wait);
+			write_lock(&journal->j_state_lock);
+			continue;
+		}
+		break;
 	}
 	WRITE_ONCE(journal->j_flags,
 		   journal->j_flags | JBD2_FAST_COMMIT_ONGOING);
+	journal->j_fc_running_tid++;
 	write_unlock(&journal->j_state_lock);
 
 	return 0;
@@ -752,13 +769,19 @@ EXPORT_SYMBOL(jbd2_fc_begin_commit);
 void __jbd2_fc_clear_commit_ongoing(journal_t *journal, int full)
 {
 	lockdep_assert_held_write(&journal->j_state_lock);
-	if (full)
+	if (!full && !is_journal_aborted(journal) &&
+	    !(journal->j_flags & JBD2_FAST_COMMIT_FALLBACK))
+		journal->j_fc_committed_tid = journal->j_fc_running_tid;
+	if (full) {
 		WRITE_ONCE(journal->j_flags,
 			   journal->j_flags & ~(JBD2_FULL_COMMIT_ONGOING |
-						JBD2_FAST_COMMIT_ONGOING));
-	else
+						JBD2_FAST_COMMIT_ONGOING |
+						JBD2_FAST_COMMIT_FALLBACK));
+	} else {
 		WRITE_ONCE(journal->j_flags,
-			   journal->j_flags & ~JBD2_FAST_COMMIT_ONGOING);
+			   journal->j_flags & ~(JBD2_FAST_COMMIT_ONGOING |
+						JBD2_FAST_COMMIT_FALLBACK));
+	}
 }
 
 void jbd2_fc_clear_commit_ongoing(journal_t *journal, int full)
@@ -790,8 +813,14 @@ static int __jbd2_fc_end_commit(journal_t *journal, bool fallback)
 		    !is_journal_aborted(journal)) {
 			tid = journal->j_running_transaction->t_tid;
 			WRITE_ONCE(journal->j_flags,
-				   journal->j_flags | JBD2_FULL_COMMIT_ONGOING);
+				   journal->j_flags |
+				   JBD2_FULL_COMMIT_ONGOING |
+				   JBD2_FAST_COMMIT_FALLBACK);
 			need_full = true;
+		} else {
+			WRITE_ONCE(journal->j_flags,
+				   journal->j_flags |
+				   JBD2_FAST_COMMIT_FALLBACK);
 		}
 		write_unlock(&journal->j_state_lock);
 	}
@@ -2664,6 +2693,7 @@ void jbd2_journal_abort(journal_t *journal, int errno)
 	if (transaction)
 		__jbd2_log_start_commit(journal, transaction->t_tid);
 	write_unlock(&journal->j_state_lock);
+	wake_up(&journal->j_fc_wait);
 
 	/*
 	 * Record errno to the journal super block, so that fsck and jbd2
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 84871a9af37c3..85446c25bc1cf 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -1295,6 +1295,30 @@ struct journal_s
 	 */
 	void (*j_fc_cleanup_callback)(struct journal_s *journal, int full, tid_t tid);
 
+	/**
+	 * @j_fc_running_tid:
+	 *
+	 * Monotonic 64-bit fast commit batch sequence ID for updates currently
+	 * being queued. Incremented whenever a fast commit starts
+	 * [j_state_lock].
+	 */
+	u64 j_fc_running_tid;
+
+	/**
+	 * @j_fc_committed_tid:
+	 *
+	 * Exclusive upper bound of fast commit batch sequence IDs known to be
+	 * committed by a fast commit: updates queued while @j_fc_running_tid
+	 * == N belong to batch N; starting a fast commit increments
+	 * @j_fc_running_tid to N + 1 so concurrent staging updates belong to
+	 * batch N + 1; completing that fast commit advances @j_fc_committed_tid
+	 * to N + 1 atomically when clearing JBD2_FAST_COMMIT_ONGOING (left
+	 * unchanged on fallback or abort), so all batches strictly less than
+	 * @j_fc_committed_tid (<= N) are committed.  Full commit completion is
+	 * tracked separately via @j_commit_sequence [j_state_lock].
+	 */
+	u64 j_fc_committed_tid;
+
 	/**
 	 * @j_fc_replay_callback:
 	 *
@@ -1418,6 +1442,7 @@ JBD2_FEATURE_INCOMPAT_FUNCS(fast_commit,	FAST_COMMIT)
 						 * logging area */
 #define JBD2_FAST_COMMIT_ONGOING	0x100	/* Fast commit is ongoing */
 #define JBD2_FULL_COMMIT_ONGOING	0x200	/* Full commit is ongoing */
+#define JBD2_FAST_COMMIT_FALLBACK	0x400	/* Fast commit fell back to full */
 #define JBD2_JOURNAL_FLUSH_DISCARD	0x0001
 #define JBD2_JOURNAL_FLUSH_ZEROOUT	0x0002
 #define JBD2_JOURNAL_FLUSH_VALID	(JBD2_JOURNAL_FLUSH_DISCARD | \
-- 
2.39.5
