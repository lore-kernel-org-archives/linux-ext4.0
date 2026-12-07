Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647410;
	b=CX9Iq2hdyYDFYMtkwdgAiF3JkGtGPAV3GneckP05Sdrgb7T0LiWH8c3NBel4/t4kRX2f
	 pPFXCH1ioMhnmdqG8pYUm8pcqOMJqDmibMMQ5G9Bj8pJQKHSq+2/OoC3Ze88G5MfzLkxE
	 rfXSjFUncgbqNrIlMgMRnpWYQ3hDPM4WIKbRc+gbkNEiU90Zk1x+EKjlC8Zn4Awji6uF5
	 OFCmM0Y06rPAvwXKfsFe/F2GxsTY1//nYaC9mjvWSdtC1K+VGhLLZbjd31IgF1XTMelWk
	 JQZK0oSkz136a2ocORbxN7Wxtlc26rkjaw/LC08I+g3TVlap4CnE8uIVlxxihLqpMWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=htPzTrxXLaFn5D8ZvbnYam+TJesn9Lr3Mb81e1onrsg=;
	b=1JfS/8CFjVN5MkywvZJ7FCw8bS7eb4HXgKd/m+PpQbTexGHYpG+xx1erxvCsbhzFsIsY
	 CWigUw3v32/zmOQfpvUrBjml4Pn9VFM8ZVuOvnotoTgxuYMXMdot5Qlq0jxqnQI2oQVjZ
	 C34nemS5RHDKBd+wvCHpsUON7UwhgepIL3acnUl+AjPMv/gl7Vy7ouZ+6YSoLjGOyE0fU
	 frPjgYq+Fcg7L3fhH62NmCbI71yfIKfE99imcRKd/ruPfpTBhsxM0/CMFl+oj9cgaNb3x
	 PxaagUxjENBjKI0mBbjjSgWF5LGn9AU4d+1cQoKithh6oVo9hx8Bq/xHiqUsDD2cveg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gIKghCWJ;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DC3606A321
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 12:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gIKghCWJ
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04bea9a93so31552505ad.3
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 04:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796647409; x=1797252209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=htPzTrxXLaFn5D8ZvbnYam+TJesn9Lr3Mb81e1onrsg=;
        b=gIKghCWJzhwWPUyh58n3N6jlHfcw2PQuM0D6ymJ56pKGU3lO0zfNJiC1dMvm1RQwLP
         SWqLWYiQVQA2dHERKDAUMF9he8ZfzvGS2FHNzkhOBPAsp0kOWa2Cqz3+bMhp+ins5HcE
         tywO+AxQmmYpk9tUbJ3uCawaui1bGk4w4zTGnuLN9nvBpsioUEvRn6/SO/sw/4OnB/tj
         II4+AnkrtKThqAoE3r4/O0bJH5qaGFGJr5lr5tcbTTHTmSXfQ8H0SXRr0bp3F3Pvx7q8
         9RenNCxo4xKeEm7xRhAcBclaL2O56nNQkbD4eNsBMyQKwOFHM84BsKmxWZGfllKMUMji
         IGIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647409; x=1797252209;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htPzTrxXLaFn5D8ZvbnYam+TJesn9Lr3Mb81e1onrsg=;
        b=rPztlXrlg6CRtsHBXTpHkVbO966YSBR84TuHZgRyuBK0C60sfOpUAu06Kj2lVexB6V
         SVokJxEx1VWZ0ZxvqcBzUmiXgD5YHuXuwJ8gF/G7znd2hbc7M/HyizgfhusRkgbVI8BY
         LT7OhRiLqpFUOL2ofmQZDP1YkOVhSyPV+TIl1hJj8LeNbhBn6HqJZeanG1SNDWlwD3XF
         O2SDHrXSx49QuxQeVqqHJES087mAw+mihyfbbjBrgU2f7N6ROfOZHtj/bkBxesJpGLUb
         mb6VuoV9t9fJF7Y0wO9iyXD3cn+PDLXTiqYwxTdmrbQdwg1usE95Kg3DPU4aDmSvsp0Y
         mOHQ==
X-Gm-Message-State: AB4q+uEBFQrp8//vtE+8LTDuy4Bj/7onO1+bFFTSzSXMvP96zKgp1rvS
	BV9kBNVQ6YYgKkIHBHw6R4H9LaBHaZTne5RK/FOoHVdb1yTQtQB43J4Pmb6CU/+1XfMsGqbAeY2
	e6cuE
X-Gm-Gg: AZFdTZfueudZdg17miKLdqpALlRehJBOcfqa662EJ51XtivQ5e4651tuHLdfJzmOxeR
	7O/kxi1yBQ7O1/8BVvaLj10ypGHVlGXD5WeW98vRCaFAeiUL7PuszqjBvjYOsKe0EUcH1B8dxGk
	zpBk2FyPIdC9en4U1GV2oMJQ/cLwxS/aXz1N0frlo7e8wBEccvv2ZklK1wYbsMUjYLpKbEk45v2
	yWyPYDzNSic4EpemYAoZkD8+8SHM1mXIFbgo5iN2x5SS3lN9L6QvynRxCuZDgsHc0UG4QBCPP97
	EagFBNzhwhtz4fpo9rg+At8IIUKMXY0ZMc7digcxmF0mmiKldxFN14peoQv7ZDj5xWbNsBAjRzG
	rmSt/mhpAfJJUxZ9NtfgYXUtq5SwGCNcZVJtjUBQ2AHj8r7rxMPUUoQt4O3HkS4E0WG6gI/zgI/
	IvL+TWo3W7MNTwfna2luqnoj25ZlyekXgRjngbLPKXDBQNGTKQ+GL+KYO10SGu1STaRDdUmZoZ8
	jPGZquzbfFv4zLudLC/bOvEym9HfmbA604/ibNZsa6wlv+5PKk/MThqOV6s5aJzuV/96jzu/8MC
	WTCRjAeO8oFmNn7th8yBkMB1IdYDXUJ3jg==
X-Received: by 2002:a17:902:d50e:b0:2e5:98d7:8202 with SMTP id d9443c01a7336-2f1ba131cc7mr107660135ad.13.1796647409110;
        Mon, 07 Dec 2026 04:43:29 -0800 (PST)
Received: from localhost ([116.132.239.73])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm48197225ad.76.2026.12.07.04.43.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:43:28 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	harshadshirwadkar@gmail.com
Subject: [PATCH] ext4, jbd2: avoid fast commit deadlock with jbd2_journal_lock_updates()
Date: Mon,  7 Dec 2026 20:43:24 +0800
Message-Id: <20261207124324.3081886-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

On an ext4 filesystem with fast_commit enabled, running fast commit (e.g.
fsync() or O_SYNC fallocate()) together with operations that flush the
journal under jbd2_journal_lock_updates() (e.g. EXT4_IOC_GROUP_EXTEND,
EXT4_IOC_RESIZE_FS, ext4_freeze(), remount, or EXT4_IOC_CHECKPOINT) can
hang the filesystem permanently.

This happens because of a three-way deadlock between
JBD2_FAST_COMMIT_ONGOING (FC_ONGOING below), journal->j_barrier, and
kjournald2:

  Task A (fast commit)     Task B (resize/flush)    kjournald2
  ====================     =====================    ==========
  jbd2_fc_begin_commit()
    set FC_ONGOING
  ext4_fc_flush_data()
                           jbd2_journal_lock_updates()
                             mutex_lock(j_barrier)
                           jbd2_journal_flush()
                             start commit --------> commit_transaction()
                             jbd2_log_wait_commit()   wait on j_fc_wait
                             (waits for kjournald2)   (waits for A to
                                                       clear FC_ONGOING)
  jbd2_journal_lock_updates()
    mutex_lock(j_barrier)
    (waits for B to
     unlock j_barrier)

To break the deadlock, add jbd2_journal_trylock_updates() and use it in
Step 4 of ext4_fc_perform_commit(). On -EAGAIN, ext4_fc_commit() takes its
existing fallback path to a full commit.

Fast commit is a best-effort optimization that can always fall back to a
full commit when a journal barrier is active. Letting fast commit back off
leaves jbd2_journal_lock_updates() unchanged for all other callers
(including ocfs2). By contrast, making jbd2_journal_lock_updates() wait
for ongoing fast commits would add a new lock dependency under outer locks
like s_writepages_rwsem (e.g. ext4_change_inode_journal_flag()) and could
starve barrier callers under heavy fsync() load.

Along with the fix, make three small related improvements:

- In jbd2_journal_trylock_updates(), take j_barrier before incrementing
  j_barrier_count so a failed trylock does not briefly block new handles,
  and return -EAGAIN if j_barrier_count is already non-zero.
- In jbd2_fc_begin_commit(), after checking ongoing commits, return
  -EAGAIN if j_barrier_count is non-zero. Doing this check afterwards lets
  concurrent fsync() callers keep waiting on j_fc_wait during an active
  fast commit's own barrier, while still falling back early when an
  external barrier is active.
- In ext4_fc_commit(), count -EAGAIN from jbd2_fc_begin_commit() as
  EXT4_FC_STATUS_INELIGIBLE instead of EXT4_FC_STATUS_FAILED.

Before this patch, both the syzbot reproducer and a concurrent
fallocate(O_SYNC) + EXT4_IOC_GROUP_EXTEND test reliably triggered the
hang; with this patch applied, it no longer occurs.

Reported-by: syzbot+4ee057e61dec17f56dd3@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/linux-ext4/6b158edb.fe9f304b.d2479.0118.GAE@google.com/
Fixes: 857d32f26181 ("ext4: rework fast commit commit path")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/fast_commit.c | 23 ++++++++++++++------
 fs/jbd2/journal.c     | 19 ++++++++++++++--
 fs/jbd2/transaction.c | 50 +++++++++++++++++++++++++++++++++++++++++++
 include/linux/jbd2.h  |  1 +
 4 files changed, 85 insertions(+), 8 deletions(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 0cac890cf370..9f20956489fa 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -56,8 +56,9 @@
  *     deleted while it is being flushed.
  * [2] Flush data buffers to disk and clear "EXT4_STATE_FC_FLUSHING_DATA"
  *     state.
- * [3] Lock the journal by calling jbd2_journal_lock_updates(). This ensures
- *     that all the existing handles finish and no new handles can start.
+ * [3] Try to lock the journal by calling jbd2_journal_trylock_updates(). This
+ *     ensures that all the existing handles finish and no new handles can
+ *     start, falling back to a full commit if another barrier is active.
  * [4] Mark all the fast commit eligible inodes as undergoing fast commit by
  *     setting "EXT4_STATE_FC_COMMITTING" state, and snapshot the inode state
  *     needed for log writing.
@@ -1389,8 +1390,16 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
 		return ret;
 	}
 
-	/* Step 4: Mark all inodes as being committed. */
-	jbd2_journal_lock_updates(journal);
+	/*
+	 * Step 4: Mark all inodes as being committed. Use trylock here because
+	 * JBD2_FAST_COMMIT_ONGOING blocks kjournald2; waiting on j_barrier
+	 * would deadlock with a barrier holder waiting in jbd2_journal_flush().
+	 */
+	ret = jbd2_journal_trylock_updates(journal);
+	if (ret) {
+		kvfree(inodes);
+		return ret;
+	}
 	lock_start = ktime_get();
 	/*
 	 * The journal is now locked. No more handles can start and all the
@@ -1597,8 +1606,10 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 		 * Commit couldn't start. Just update stats and perform a
 		 * full commit.
 		 */
-		ext4_fc_update_stats(sb, EXT4_FC_STATUS_FAILED, 0, 0,
-				commit_tid);
+		ext4_fc_update_stats(sb,
+				ret == -EAGAIN ? EXT4_FC_STATUS_INELIGIBLE :
+						 EXT4_FC_STATUS_FAILED,
+				0, 0, commit_tid);
 		return jbd2_complete_transaction(journal, commit_tid);
 	}
 
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index 3a4f3f613ead..c786e9dfa6c4 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -58,6 +58,7 @@ MODULE_PARM_DESC(jbd2_debug, "Debugging level for jbd2");
 EXPORT_SYMBOL(jbd2_journal_extend);
 EXPORT_SYMBOL(jbd2_journal_stop);
 EXPORT_SYMBOL(jbd2_journal_lock_updates);
+EXPORT_SYMBOL(jbd2_journal_trylock_updates);
 EXPORT_SYMBOL(jbd2_journal_unlock_updates);
 EXPORT_SYMBOL(jbd2_journal_get_write_access);
 EXPORT_SYMBOL(jbd2_journal_get_create_access);
@@ -699,8 +700,9 @@ int jbd2_log_wait_commit(journal_t *journal, tid_t tid)
  * Start a fast commit. If there's an ongoing fast or full commit wait for
  * it to complete. Returns 0 if a new fast commit was started. Returns -EALREADY
  * if a fast commit is not needed, either because there's an already a commit
- * going on or this tid has already been committed. Returns -EINVAL if no jbd2
- * commit has yet been performed.
+ * going on or this tid has already been committed. Returns -EAGAIN if an
+ * external journal update barrier is active. Returns -EINVAL if no jbd2 commit
+ * has yet been performed.
  */
 int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
 {
@@ -730,6 +732,19 @@ int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
 		finish_wait(&journal->j_fc_wait, &wait);
 		return -EALREADY;
 	}
+
+	/*
+	 * Check j_barrier_count after checking for ongoing commits, so other
+	 * fast commit callers still wait on j_fc_wait while an active fast
+	 * commit holds its own barrier. If j_barrier_count is still non-zero,
+	 * it belongs to an external caller (e.g. resize, freeze, remount), so
+	 * return early instead of setting JBD2_FAST_COMMIT_ONGOING.
+	 */
+	if (journal->j_barrier_count) {
+		write_unlock(&journal->j_state_lock);
+		return -EAGAIN;
+	}
+
 	journal->j_flags |= JBD2_FAST_COMMIT_ONGOING;
 	write_unlock(&journal->j_state_lock);
 
diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
index 85d84d909f78..8437c3ab11b2 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -886,6 +886,56 @@ void jbd2_journal_lock_updates(journal_t *journal)
 	mutex_lock(&journal->j_barrier);
 }
 
+/**
+ * jbd2_journal_trylock_updates() - try to lock journal updates.
+ * @journal:  Journal to lock.
+ *
+ * Try to take the journal barrier without waiting on another barrier holder.
+ * Fast commit uses this instead of jbd2_journal_lock_updates() because
+ * JBD2_FAST_COMMIT_ONGOING blocks kjournald2; waiting on j_barrier would
+ * deadlock with a barrier holder waiting in jbd2_journal_flush().
+ *
+ * Takes j_barrier before incrementing j_barrier_count so a failed trylock
+ * does not briefly block new handles in start_this_handle(). Once j_barrier
+ * is acquired, this still sleeps until running handles finish.
+ *
+ * Returns 0 on success, or -EAGAIN if another barrier is already active.
+ */
+int jbd2_journal_trylock_updates(journal_t *journal)
+{
+	jbd2_might_wait_for_commit(journal);
+
+	if (!mutex_trylock(&journal->j_barrier))
+		return -EAGAIN;
+
+	write_lock(&journal->j_state_lock);
+	/*
+	 * Back off if another jbd2_journal_lock_updates() caller has already
+	 * incremented j_barrier_count and is waiting for running handles to
+	 * finish before taking j_barrier.
+	 */
+	if (journal->j_barrier_count) {
+		write_unlock(&journal->j_state_lock);
+		mutex_unlock(&journal->j_barrier);
+		return -EAGAIN;
+	}
+	++journal->j_barrier_count;
+
+	/* Wait until there are no reserved handles */
+	if (atomic_read(&journal->j_reserved_credits)) {
+		write_unlock(&journal->j_state_lock);
+		wait_event(journal->j_wait_reserved,
+			   atomic_read(&journal->j_reserved_credits) == 0);
+		write_lock(&journal->j_state_lock);
+	}
+
+	/* Wait until there are no running t_updates */
+	jbd2_journal_wait_updates(journal);
+
+	write_unlock(&journal->j_state_lock);
+	return 0;
+}
+
 /**
  * jbd2_journal_unlock_updates () - release barrier
  * @journal:  Journal to release the barrier on.
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index e3886963ba00..773754e8955f 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -1547,6 +1547,7 @@ bool jbd2_journal_try_to_free_buffers(journal_t *journal, struct folio *folio);
 extern int	 jbd2_journal_stop(handle_t *);
 extern int	 jbd2_journal_flush(journal_t *journal, unsigned int flags);
 extern void	 jbd2_journal_lock_updates (journal_t *);
+extern int	 jbd2_journal_trylock_updates(journal_t *journal);
 extern void	 jbd2_journal_unlock_updates (journal_t *);
 
 void jbd2_journal_wait_updates(journal_t *);
-- 
2.39.5

