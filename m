Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910660;
	b=u0dWfJvLbnXiv9CjyUejOQpnBoRD9WpUvuQjkBHmP8AmgdOunQv2Tia6Uvp/8kzhi9pr
	 xlHLOm+SjTNpcPWvTqrlAAWpTDO06p+jADJ3XDL5wPvdKEPfS/Xt43ECobMKABdlQsUWK
	 XOkaa/Y+jnw13DsyuR/Jp5Ombnw2pQDIdZzx27e3nhqJWe4+ndGJMrKPOIlih7OQ/tFE1
	 QQVHMlJaWEBHpJ4FciBFlV1sPAlvHOOC3tHwQwFvYs3kqRVzchfExtsMNToUvuOenKMm0
	 zogiBtFW1GHPWb4+hKuwkQeM05dh64/ZvdA4urJHewsICuisndWX0NNjn5GEjKOxLXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910660;
	h=DMARC-Filter:DKIM-Signature:To:References:Subject:Date:
	 Content-Transfer-Encoding:X-Original-From:Message-Id:Mime-Version:
	 X-Lms-Return-Path:Cc:From:Content-Type:In-Reply-To;
	bh=fQ0NoVeXD9XeSNq14xeT6vx0htZ51lavjzc7Sla21/A=;
	b=gYd2CxjweatQP2thbEMYxDLQBYOriiUtKfjkD+EkOM1SrXrVzbiZp7CYNx4P1asiaii+
	 dEDwRCT3KoPbu9CJWaaxfOQ1+rDyBuJF9YgRswsZtjADhw5lGVWt3JZtN7bzJxxukgM2J
	 JiXlUwTZR8Dsurp2yYSfZnz02SBx0EyQPn1Fh8gznFez0wnxD15Q1eP6cGRKDgQyF9Vzd
	 8pMMbGSZ38y0lWzVEZCvxdMwELd96FumxdDRXm6WdfXDRRb/oXdAPpUd3NcoBJFwEJtqn
	 SvXrXoQbohciGlkIL2rIPUnYGMZLkhFZes4wzLtDyOktJkZlTOWAljAfbcugnjxQaxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ELmCkDjG;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AC3606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62AC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ELmCkDjG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797910652; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=fQ0NoVeXD9XeSNq14xeT6vx0htZ51lavjzc7Sla21/A=;
 b=ELmCkDjGkjrcbrXZ2bcu/MnczhxfzjBEGGnEOtPKIKQgEeYyiatPuKRrwenGIxP3Qzmg+4
 neITsNCngEKbFyGO/iEYBRIEe3bBgXdJdmGCsQ8XqYO4It5dMDIBUYWK6/Ul2jXnecl2Hm
 24GmW33D409yVxkCtsJ6LgZqHdwF5bQwesPGv50iMphoQan6qfei6z3Li3KndF54nl1zDL
 CIiyXfD8rC7nMUziixuUms1EOW78TPq/MQRoLgOBghfKAnlybyef0Y2oTg2DVM7BEtLf/T
 qOj1lzTcCb9nna1X8xS3EojhushhBxSPpQ23NVxZc8eh3NZ/QUltZVaaz6N1RQ==
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>
References: <20261222113706.1478467-1-maxing.lan@bytedance.com>
Subject: [PATCH v4 1/4] jbd2, ext4: clear ongoing flags while holding s_fc_lock
Date: Tue, 22 Dec 2026 11:37:07 +0800
Content-Transfer-Encoding: 7bit
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
Message-Id: <20261222113706.1478467-2-maxing.lan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b29f07a+c88b23+vger.kernel.org+maxing.lan@bytedance.com>
Cc: "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
From: "Xing Ma" <maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <20261222113706.1478467-1-maxing.lan@bytedance.com>

Currently, ext4_fc_cleanup() drains FC_Q_STAGING into FC_Q_MAIN and
releases s_fc_lock before jbd2 clears JBD2_FAST_COMMIT_ONGOING or
JBD2_FULL_COMMIT_ONGOING under j_state_lock.

A concurrent writer running in this window still sees the ongoing flag
set and queues its inode or dentry update onto FC_Q_STAGING after
ext4_fc_cleanup() has already drained it.  That update can then remain
stranded across the next fast commit, losing fsync()'d metadata after
a crash.

Fix this by introducing jbd2_fc_commit_ongoing() and
jbd2_fc_clear_commit_ongoing() so ext4 clears the ongoing flags while
still holding s_fc_lock (nested safely outside j_state_lock, which is a
process-context rwlock never held across sleeping mutexes):

- Read ongoing bits locklessly via data_race(READ_ONCE(j_flags)) on the
  tracking hot paths; clearing is serialized by the filesystem's fast
  commit lock, while setting is ordered with handle start and commit
  drain.
- On fallback in __jbd2_fc_end_commit(), set JBD2_FULL_COMMIT_ONGOING
  before invoking the cleanup callback only if a running transaction
  exists and the journal is not aborted, preventing both a staging gap
  and a stuck flag while returning -EIO on abort.
- Snapshot j_fc_cleanup_callback once per commit, keep the non-callback
  clear path via shared __jbd2_fc_clear_commit_ongoing(), and update
  the existing KUnit cleanup stub accordingly.

Fixes: bdc8a53a6f2f ("ext4: fast commit may miss file actions")
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
Changes in v4:
- Drop the test-only ext4_fc_clear_commit_ongoing() KUnit static-stub
  wrapper (and its declaration in fs/ext4/ext4.h and
  EXPORT_SYMBOL_FOR_EXT4_TEST() export); call
  jbd2_fc_clear_commit_ongoing() directly from ext4_fc_cleanup() while
  holding s_fc_lock.

 fs/ext4/fast_commit-test.c |  2 +-
 fs/ext4/fast_commit.c      | 25 +++++++++---
 fs/jbd2/commit.c           | 13 +++---
 fs/jbd2/journal.c          | 82 ++++++++++++++++++++++++++++----------
 include/linux/jbd2.h       | 25 +++++++++++-
 5 files changed, 111 insertions(+), 36 deletions(-)

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 07cb9c043cd2c..68f12b6bff530 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -819,8 +819,8 @@ static void test_j_fc_cleanup_cb(journal_t *journal, int full, tid_t tid)
 		write_lock(&journal->j_state_lock);
 		journal->j_commit_request = tid;
 		journal->j_commit_sequence = tid;
-		journal->j_flags &= ~JBD2_FULL_COMMIT_ONGOING;
 		write_unlock(&journal->j_state_lock);
+		jbd2_fc_clear_commit_ongoing(journal, 1);
 	}
 }
 
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f8..7af33fecda79d 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -418,8 +418,7 @@ static int ext4_fc_track_template(
 	alloc_ctx = ext4_fc_lock(inode->i_sb);
 	if (list_empty(&EXT4_I(inode)->i_fc_list))
 		list_add_tail(&EXT4_I(inode)->i_fc_list,
-				(sbi->s_journal->j_flags & JBD2_FULL_COMMIT_ONGOING ||
-				 sbi->s_journal->j_flags & JBD2_FAST_COMMIT_ONGOING) ?
+				jbd2_fc_commit_ongoing(sbi->s_journal) ?
 				&sbi->s_fc_q[FC_Q_STAGING] :
 				&sbi->s_fc_q[FC_Q_MAIN]);
 	ext4_fc_unlock(inode->i_sb, alloc_ctx);
@@ -469,8 +468,7 @@ static int __track_dentry_update(handle_t *handle, struct inode *inode,
 	INIT_LIST_HEAD(&node->fcd_dilist);
 	INIT_LIST_HEAD(&node->fcd_list);
 	alloc_ctx = ext4_fc_lock(sb);
-	if (sbi->s_journal->j_flags & JBD2_FULL_COMMIT_ONGOING ||
-		sbi->s_journal->j_flags & JBD2_FAST_COMMIT_ONGOING)
+	if (jbd2_fc_commit_ongoing(sbi->s_journal))
 		list_add_tail(&node->fcd_list,
 				&sbi->s_fc_dentry_q[FC_Q_STAGING]);
 	else
@@ -1657,17 +1655,24 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 	atomic_inc(&sbi->s_fc_subtid);
 	ret = jbd2_fc_end_commit(journal);
 	set_task_ioprio(current, old_ioprio);
+	if (ret < 0) {
+		ext4_fc_update_stats(sb, EXT4_FC_STATUS_FAILED, 0, 0,
+				     commit_tid);
+		return ret;
+	}
 	/*
 	 * weight the commit time higher than the average time so we
 	 * don't react too strongly to vast changes in the commit time
 	 */
 	commit_time = ktime_to_ns(ktime_sub(ktime_get(), start_time));
 	ext4_fc_update_stats(sb, status, commit_time, nblks, commit_tid);
-	return ret;
+	return 0;
 
 fallback:
 	set_task_ioprio(current, old_ioprio);
 	ret = jbd2_fc_end_commit_fallback(journal);
+	if (ret < 0)
+		status = EXT4_FC_STATUS_FAILED;
 	ext4_fc_update_stats(sb, status, 0, 0, commit_tid);
 	return ret;
 }
@@ -1770,6 +1775,14 @@ static void ext4_fc_cleanup(journal_t *journal, int full, tid_t tid)
 
 	if (full)
 		sbi->s_fc_bytes = 0;
+
+	/*
+	 * Clear the ongoing commit flag while still holding s_fc_lock so no
+	 * concurrent tracking call can observe the flag set and land on
+	 * FC_Q_STAGING after the splice above has already drained it.
+	 */
+	lockdep_assert_held(&sbi->s_fc_lock);
+	jbd2_fc_clear_commit_ongoing(journal, full);
 	ext4_fc_unlock(sb, alloc_ctx);
 	trace_ext4_fc_stats(sb);
 }
@@ -2709,7 +2722,7 @@ void ext4_fc_init(struct super_block *sb, journal_t *journal)
 	journal->j_fc_replay_callback = ext4_fc_replay;
 	if (!test_opt2(sb, JOURNAL_FAST_COMMIT))
 		return;
-	journal->j_fc_cleanup_callback = ext4_fc_cleanup;
+	WRITE_ONCE(journal->j_fc_cleanup_callback, ext4_fc_cleanup);
 }
 
 static const char * const fc_ineligible_reasons[] = {
diff --git a/fs/jbd2/commit.c b/fs/jbd2/commit.c
index 00a5a6b369ed5..ca7ffd3f0a91c 100644
--- a/fs/jbd2/commit.c
+++ b/fs/jbd2/commit.c
@@ -399,6 +399,7 @@ void jbd2_journal_commit_transaction(journal_t *journal)
 	/* Tail of the journal */
 	unsigned long first_block;
 	tid_t first_tid;
+	void (*fc_cleanup)(journal_t *journal, int full, tid_t tid);
 	int update_tail;
 	int csum_size = 0;
 	LIST_HEAD(io_bufs);
@@ -434,7 +435,8 @@ void jbd2_journal_commit_transaction(journal_t *journal)
 	J_ASSERT(journal->j_committing_transaction == NULL);
 
 	write_lock(&journal->j_state_lock);
-	journal->j_flags |= JBD2_FULL_COMMIT_ONGOING;
+	WRITE_ONCE(journal->j_flags,
+		   journal->j_flags | JBD2_FULL_COMMIT_ONGOING);
 	while (journal->j_flags & JBD2_FAST_COMMIT_ONGOING) {
 		DEFINE_WAIT(wait);
 
@@ -1152,16 +1154,17 @@ void jbd2_journal_commit_transaction(journal_t *journal)
 
 	if (journal->j_commit_callback)
 		journal->j_commit_callback(journal, commit_transaction);
-	if (journal->j_fc_cleanup_callback)
-		journal->j_fc_cleanup_callback(journal, 1, commit_transaction->t_tid);
+	fc_cleanup = READ_ONCE(journal->j_fc_cleanup_callback);
+	if (fc_cleanup)
+		fc_cleanup(journal, 1, commit_transaction->t_tid);
 
 	trace_jbd2_end_commit(journal, commit_transaction);
 	jbd2_debug(1, "JBD2: commit %d complete, head %d\n",
 		  journal->j_commit_sequence, journal->j_tail_sequence);
 
 	write_lock(&journal->j_state_lock);
-	journal->j_flags &= ~JBD2_FULL_COMMIT_ONGOING;
-	journal->j_flags &= ~JBD2_FAST_COMMIT_ONGOING;
+	if (!fc_cleanup)
+		__jbd2_fc_clear_commit_ongoing(journal, 1);
 	spin_lock(&journal->j_list_lock);
 	commit_transaction->t_state = T_FINISHED;
 	/* Check if the transaction can be dropped now that we are finished */
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index eb8e944f1f9e6..26dd55c243042 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -741,47 +741,85 @@ int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
 		finish_wait(&journal->j_fc_wait, &wait);
 		return -EALREADY;
 	}
-	journal->j_flags |= JBD2_FAST_COMMIT_ONGOING;
+	WRITE_ONCE(journal->j_flags,
+		   journal->j_flags | JBD2_FAST_COMMIT_ONGOING);
 	write_unlock(&journal->j_state_lock);
 
 	return 0;
 }
 EXPORT_SYMBOL(jbd2_fc_begin_commit);
 
+void __jbd2_fc_clear_commit_ongoing(journal_t *journal, int full)
+{
+	lockdep_assert_held_write(&journal->j_state_lock);
+	if (full)
+		WRITE_ONCE(journal->j_flags,
+			   journal->j_flags & ~(JBD2_FULL_COMMIT_ONGOING |
+						JBD2_FAST_COMMIT_ONGOING));
+	else
+		WRITE_ONCE(journal->j_flags,
+			   journal->j_flags & ~JBD2_FAST_COMMIT_ONGOING);
+}
+
+void jbd2_fc_clear_commit_ongoing(journal_t *journal, int full)
+{
+	write_lock(&journal->j_state_lock);
+	__jbd2_fc_clear_commit_ongoing(journal, full);
+	write_unlock(&journal->j_state_lock);
+}
+EXPORT_SYMBOL(jbd2_fc_clear_commit_ongoing);
+
 /*
  * Stop a fast commit. If fallback is set, this function starts commit of
- * TID tid before any other fast commit can start.
+ * the running transaction before any other fast commit can start.
  */
-static int __jbd2_fc_end_commit(journal_t *journal, tid_t tid, bool fallback)
+static int __jbd2_fc_end_commit(journal_t *journal, bool fallback)
 {
-	if (journal->j_fc_cleanup_callback)
-		journal->j_fc_cleanup_callback(journal, 0, tid);
-	write_lock(&journal->j_state_lock);
-	journal->j_flags &= ~JBD2_FAST_COMMIT_ONGOING;
-	if (fallback)
-		journal->j_flags |= JBD2_FULL_COMMIT_ONGOING;
-	write_unlock(&journal->j_state_lock);
+	void (*fc_cleanup)(journal_t *journal, int full, tid_t tid);
+	tid_t tid = 0;
+	bool need_full = false;
+
+	if (fallback) {
+		write_lock(&journal->j_state_lock);
+		/*
+		 * While JBD2_FAST_COMMIT_ONGOING is held, full commit cannot
+		 * start or detach j_running_transaction, so a NULL running
+		 * transaction means there is no uncommitted transaction left.
+		 */
+		if (journal->j_running_transaction &&
+		    !is_journal_aborted(journal)) {
+			tid = journal->j_running_transaction->t_tid;
+			WRITE_ONCE(journal->j_flags,
+				   journal->j_flags | JBD2_FULL_COMMIT_ONGOING);
+			need_full = true;
+		}
+		write_unlock(&journal->j_state_lock);
+	}
+	fc_cleanup = READ_ONCE(journal->j_fc_cleanup_callback);
+	if (fc_cleanup)
+		fc_cleanup(journal, 0, tid);
+	else
+		jbd2_fc_clear_commit_ongoing(journal, 0);
 	wake_up(&journal->j_fc_wait);
-	if (fallback)
-		return jbd2_complete_transaction(journal, tid);
-	return 0;
+	if (need_full) {
+		int ret = jbd2_complete_transaction(journal, tid);
+
+		if (!ret && unlikely(is_journal_aborted(journal)))
+			ret = -EIO;
+		return ret;
+	}
+	return unlikely(is_journal_aborted(journal)) ? -EIO : 0;
 }
 
 int jbd2_fc_end_commit(journal_t *journal)
 {
-	return __jbd2_fc_end_commit(journal, 0, false);
+	return __jbd2_fc_end_commit(journal, false);
 }
 EXPORT_SYMBOL(jbd2_fc_end_commit);
 
 int jbd2_fc_end_commit_fallback(journal_t *journal)
 {
-	tid_t tid;
-
-	read_lock(&journal->j_state_lock);
-	tid = journal->j_running_transaction ?
-		journal->j_running_transaction->t_tid : 0;
-	read_unlock(&journal->j_state_lock);
-	return __jbd2_fc_end_commit(journal, tid, true);
+	return __jbd2_fc_end_commit(journal, true);
 }
 EXPORT_SYMBOL(jbd2_fc_end_commit_fallback);
 
@@ -2620,7 +2658,7 @@ void jbd2_journal_abort(journal_t *journal, int errno)
 	 */
 	pr_err("Aborting journal on device %s.\n", journal->j_devname);
 
-	journal->j_flags |= JBD2_ABORT;
+	WRITE_ONCE(journal->j_flags, journal->j_flags | JBD2_ABORT);
 	journal->j_errno = errno;
 	transaction = journal->j_running_transaction;
 	if (transaction)
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 69f12366a09a8..84871a9af37c3 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -1287,7 +1287,11 @@ struct journal_s
 	 * @j_fc_cleanup_callback:
 	 *
 	 * Clean-up after fast commit or full commit. JBD2 calls this function
-	 * after every commit operation.
+	 * after every commit operation. When registered, the callback is
+	 * responsible for calling jbd2_fc_clear_commit_ongoing() (typically
+	 * under the filesystem's fast commit lock after draining staging
+	 * queues) so concurrent tracking cannot race with clearing the ongoing
+	 * flag.
 	 */
 	void (*j_fc_cleanup_callback)(struct journal_s *journal, int full, tid_t tid);
 
@@ -1688,6 +1692,22 @@ int jbd2_submit_inode_data(journal_t *journal, struct jbd2_inode *jinode);
 int jbd2_wait_inode_data(journal_t *journal, struct jbd2_inode *jinode);
 int jbd2_fc_wait_bufs(journal_t *journal, int num_blks);
 void jbd2_fc_release_bufs(journal_t *journal);
+/* Internal jbd2 helper; caller must hold j_state_lock for writing. */
+void __jbd2_fc_clear_commit_ongoing(journal_t *journal, int full);
+void jbd2_fc_clear_commit_ongoing(journal_t *journal, int full);
+
+static inline bool jbd2_fc_commit_ongoing(journal_t *journal)
+{
+	/*
+	 * Lockless read of ongoing bits.  Flag clearing is serialized with
+	 * tracking by the filesystem's fast commit lock.  Handles started
+	 * after an ongoing bit is set observe it via j_state_lock in
+	 * start_this_handle().  Other unrelated j_flags bits may be updated
+	 * concurrently under j_state_lock.
+	 */
+	return data_race(READ_ONCE(journal->j_flags)) &
+		(JBD2_FULL_COMMIT_ONGOING | JBD2_FAST_COMMIT_ONGOING);
+}
 
 /*
  * is_journal_abort
@@ -1701,7 +1721,8 @@ void jbd2_fc_release_bufs(journal_t *journal);
 
 static inline int is_journal_aborted(journal_t *journal)
 {
-	return journal->j_flags & JBD2_ABORT;
+	/* Lockless check; j_flags writers may update other bits concurrently */
+	return data_race(READ_ONCE(journal->j_flags)) & JBD2_ABORT;
 }
 
 static inline int is_handle_aborted(handle_t *handle)
-- 
2.39.5
