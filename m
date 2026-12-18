Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580821;
	b=Yy5/OqnYS+oyTDwzzPnGi3bmLQhdQGSgSd/A5eFBQDp1uvZEpoA9RDutyHg536s5wjSw
	 ScKHH7tcYVIJFZ72YjkRanUfyCo/IZOum3AggpoXyGI5ZyCmc6MLwbqqznUPsFYySBFYI
	 fnFsgQfkeqr+8uSNaeNtjcJKJ0uMf4eMdgOaWznMMDA9yclC7r78MUcxixpcSo7YUwntU
	 oDjUnz3kG9Fr3FW34bIWhInWs4udzBrIq08dgoYOxF8lrq1Js0adhWlg+FmMl6uxM68Yq
	 gISbkRDKuVhsbaqhXxKLc+n/WmxFz4qE6FAEFrWldYYFhyT995rPoAn8w8UjDNyDhnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cenr9HzLrCYqTe3z1WmZTI4Gk7UnD54rFGi7h9m4z0E=;
	b=VglW/9upqczcQGAEZ4k4caM7ur5SG+cCxIqbNv3WClmmC8rQ8sNQFkLp9YLTCCMT5Xxi
	 dK9noCJ3NUsqKsEjX1z7GEx+WMCjB6Kl7ve2BLSIES3KHMopjNI7H9+SyEsy8KSv1n0yX
	 PcrpmOO3zSwc4/KOvvugB4lweMjFsTIXcsPIRribQjztaHVKeQPUluxqcOnOEu4uW4Lj+
	 JcMRSDBAnau+cSb6ERZ1NO252nvMSBSqUBQL7D+HlyquT+uREWxps8uAygWKLsjb2oDwV
	 tcP6rQ9xUIn0i5ZeJfdIVRZ2p7mVZi0GQ0m17WglBLyKWTUMcyneazVn96yVzU6Vfcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=G+m88ZqP;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2062D606A697
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 08:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2062D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=G+m88ZqP
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso200961a91.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 00:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797580820; x=1798185620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cenr9HzLrCYqTe3z1WmZTI4Gk7UnD54rFGi7h9m4z0E=;
        b=G+m88ZqP64wgugwikbBuifJ+CeGzhRPk7tdac8wc4BMvT8/20GGWI2sZlDv6bbEXTl
         I5fFdCN3Vdva6o+KMnvSa9RIM02Hwu/v4/AYBCh4VXh/4kcUoc6VYlCrbEnm7tDZmutE
         L7VzmRdHFiLbXyI6CJubxVkpc+JNm8ISG2n7VeKEdxuC6rl7mbhgYw8kA8kLrMGEPCdc
         tg4MidbiJ1nqN0EiJOZyo+D/9QAz58Dg2M5c1ffW4UPN5BpXGNt55wwJsM5Vx1h+uQaC
         Rh8/OrvZVH8YIiPf2t0vUHyJ7p0jWxKn8B6ZwmQddfLVcd1FtZ5AwIgMc94KuMmJA7Tx
         AuwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580820; x=1798185620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cenr9HzLrCYqTe3z1WmZTI4Gk7UnD54rFGi7h9m4z0E=;
        b=insCLiNoVM34u9032gyQJUjw803cwIfmImeq0t5N/DAqAMdK7EbJLNIRcq6Ij37aU1
         LUmvrHBClEz/p/BYZdN6sLGIr4mdFX/0Ww0gqtBFRp8K/NMw7wiSwmQYPm4VRp/mledV
         Oa48HQ60kaitu+HSo1dXh/sabDkyVNb68x//sMH+FeSU3i7GN989WEX0xQ9we23QpK9R
         NCJl1xomXaoP0RQcXBmLul92wMG3X77l7U/axeZAMVM6YML7gS0uEnvTcO6OoYQDjbH1
         zLX3IhuaQcfQ2iQUI+HpLyMxq+x1wBAuWvKPWfxihedmtgN4mIUp5NWcIDEdGBPGM9K6
         A7JA==
X-Gm-Message-State: AB4q+uH8Hxv2QEJ63QkNwAGbH43Vs7TtOVyiHdsTompvlSj2yi6Sezcn
	8UqvQyrtV5qwzoEuvVKZOxQetSV1l3YYmEo+LPAG9jVqr1gMIQtjtD++JCVUrXiFzOCwG0uVyLL
	UdbgWifY=
X-Gm-Gg: AZFdTZcmcOzuhaw8cjitXH2XHTYMDf91hZ6i8MZpOHGnSUZ/HO9e3Qrx6MOFoAWxP5S
	BF6JIqc11pLc1feoPmkjJwqveX/iPkgThymdVvBz6Dg1IOKHkfoqbsU8zrY1UMJKXiyl14Me7Nl
	K1+D6l8uMlgOkdeJpqqD9V+Ts1KSSypkRWIaR56pmg6JHqY0cHn1ychAverq5rdXqyhV5vJ7G1I
	3fEtvdnLJhAw0K68A8aeX5PDN9+zzzdlMO50hIE09Pj0rdKqYdOV4CvqZBJAoztLtWffCHfljzg
	im+AO2pjDJsaLfR36QiwnrciQ7flbSxdj9nJXWWK3ZZwgdL1gewTALM4zqLX48beUYiTypVNwn/
	ZXr5APLIPlUkjJiRf2GwDlwjDm/TimUlEekfp0PSJsKe4NHp/ClmKM4dPy3nmVKTsz8ZG+me6T1
	xZdVs6PEosYMJFhOmbPAZ2Rsrulul4tKsnrbT44M51YXS45+4ETF+JlrE46+Ado8Ng54tHN58tz
	dauzGRM+c8g1jDKONRONlHBeANGnuKtwOkiCoh5rKgs8zMTtvUE7xSyd3Fvl4qgjwIXO+XQlFv/
	cDk+Yx2Nyjq4DPUwVK570IYfMI2A7cFYpt/atqQLNv6lw4xr/LieePM=
X-Received: by 2002:a17:90b:4f87:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b9700071f4mr2438501a91.7.1797580819853;
        Fri, 18 Dec 2026 00:00:19 -0800 (PST)
Received: from localhost ([116.132.239.96])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm20491214a91.13.2026.12.18.00.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:00:19 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [PATCH v2 2/2] ext4, jbd2: avoid fast commit deadlock with jbd2_journal_lock_updates()
Date: Fri, 18 Dec 2026 16:00:01 +0800
Message-Id: <20261218080001.2350423-3-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218080001.2350423-1-sunjunchao@bytedance.com>
References: <20261218080001.2350423-1-sunjunchao@bytedance.com>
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
JBD2_FAST_COMMIT_ONGOING (FC_ONGOING below), journal->j_blocked, and
kjournald2:

  Task A (fast commit)     Task B (resize/flush)    kjournald2
  ====================     =====================    ==========
  jbd2_fc_begin_commit()
    set FC_ONGOING
  ext4_fc_flush_data()
                           jbd2_journal_lock_updates()
                             j_blocked = true
                           jbd2_journal_flush()
                             start commit --------> commit_transaction()
                             jbd2_log_wait_commit()   wait on j_fc_wait
                             (waits for kjournald2)   (waits for A to
                                                       clear FC_ONGOING)
  jbd2_journal_lock_updates()
    wait on !j_blocked
    (waits for B to
     unlock updates)

To break the deadlock, share __jbd2_journal_lock_updates() between
jbd2_journal_lock_updates() and a new jbd2_journal_trylock_updates()
that returns -EAGAIN if j_blocked is already set, and use it in Step 4
of ext4_fc_perform_commit(). On -EAGAIN, ext4_fc_commit() takes its
existing fallback path to a full commit.

Fast commit is a best-effort optimization that can always fall back to a
full commit when a journal barrier is active. Letting fast commit back off
keeps jbd2_journal_lock_updates() free of fast-commit dependencies for
all other callers (including ocfs2). By contrast, making
jbd2_journal_lock_updates() wait for ongoing fast commits would add a new
lock dependency under outer locks like s_writepages_rwsem (e.g.
ext4_change_inode_journal_flag()) and could starve barrier callers under
heavy fsync() load.

Also return -EAGAIN from jbd2_fc_begin_commit() when j_blocked is set so
fast commit backs off early under an external barrier. Checking j_blocked
after ongoing commits still lets concurrent fsync() callers wait on
j_fc_wait during an active fast commit's own barrier. In
ext4_fc_commit(), count -EAGAIN as EXT4_FC_STATUS_INELIGIBLE instead of
EXT4_FC_STATUS_FAILED.

Verified with concurrent fast commit writers against EXT4_IOC_CHECKPOINT,
online resize2fs, and fsfreeze in KVM; the hang no longer reproduces.

Reported-by: syzbot+4ee057e61dec17f56dd3@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/linux-ext4/6b158edb.fe9f304b.d2479.0118.GAE@google.com/
Fixes: 857d32f26181 ("ext4: rework fast commit commit path")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/fast_commit.c | 24 +++++++++++++++++------
 fs/jbd2/journal.c     | 17 +++++++++++++++-
 fs/jbd2/transaction.c | 45 ++++++++++++++++++++++++++++++++-----------
 include/linux/jbd2.h  |  1 +
 4 files changed, 69 insertions(+), 18 deletions(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f..f385ce60b6a3 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -57,8 +57,9 @@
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
@@ -1404,8 +1405,17 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
 		return ret;
 	}
 
-	/* Step 4: Mark all inodes as being committed. */
-	jbd2_journal_lock_updates(journal);
+	/*
+	 * Step 4: Mark all inodes as being committed. Use trylock here because
+	 * JBD2_FAST_COMMIT_ONGOING blocks kjournald2; waiting for an active
+	 * journal update barrier would deadlock with a barrier holder waiting
+	 * in jbd2_journal_flush().
+	 */
+	ret = jbd2_journal_trylock_updates(journal);
+	if (ret) {
+		kvfree(inodes);
+		return ret;
+	}
 	lock_start = ktime_get();
 	/*
 	 * The journal is now locked. No more handles can start and all the
@@ -1616,8 +1626,10 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 		 * Commit couldn't start. Just update stats and perform a
 		 * full commit.
 		 */
-		ext4_fc_update_stats(sb, EXT4_FC_STATUS_FAILED, 0, 0,
-				commit_tid);
+		ext4_fc_update_stats(sb,
+				     ret == -EAGAIN ? EXT4_FC_STATUS_INELIGIBLE :
+						      EXT4_FC_STATUS_FAILED,
+				     0, 0, commit_tid);
 		return jbd2_complete_transaction(journal, commit_tid);
 	}
 
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index 9a037e9353bc..c49e813da6b6 100644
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
@@ -700,7 +701,8 @@ int jbd2_log_wait_commit(journal_t *journal, tid_t tid)
  * Start a fast commit. If there's an ongoing fast or full commit wait for
  * it to complete. Returns 0 if a new fast commit was started. Returns -EALREADY
  * if a fast commit is not needed, either because there's an already a commit
- * going on or this tid has already been committed. Returns -EINVAL if no jbd2
+ * going on or this tid has already been committed. Returns -EAGAIN if a
+ * journal update barrier is active. Returns -EINVAL if no jbd2
  * commit has yet been performed, or none since the journal was last marked
  * empty.
  */
@@ -742,6 +744,19 @@ int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
 		finish_wait(&journal->j_fc_wait, &wait);
 		return -EALREADY;
 	}
+
+	/*
+	 * Check j_blocked after ongoing commits so concurrent fast commits
+	 * still wait on j_fc_wait while an active fast commit holds the
+	 * barrier. Otherwise someone else holds jbd2_journal_lock_updates();
+	 * bail out before setting JBD2_FAST_COMMIT_ONGOING to avoid
+	 * deadlocking with it.
+	 */
+	if (journal->j_blocked) {
+		write_unlock(&journal->j_state_lock);
+		return -EAGAIN;
+	}
+
 	journal->j_flags |= JBD2_FAST_COMMIT_ONGOING;
 	write_unlock(&journal->j_state_lock);
 
diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
index d18101a3c39c..401211f69b37 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -847,24 +847,16 @@ void jbd2_journal_wait_updates(journal_t *journal)
 	}
 }
 
-/**
- * jbd2_journal_lock_updates () - establish a transaction barrier.
- * @journal:  Journal to establish a barrier on.
- *
- * This locks out any further updates from being started, and blocks
- * until all existing updates have completed, returning only once the
- * journal is in a quiescent state with no updates running.
- *
- * The journal lock should not be held on entry.
- */
-void jbd2_journal_lock_updates(journal_t *journal)
+static int __jbd2_journal_lock_updates(journal_t *journal, bool trylock)
 {
 	might_sleep();
 	jbd2_might_wait_for_commit(journal);
 
 	write_lock(&journal->j_state_lock);
 	while (journal->j_blocked) {
 		write_unlock(&journal->j_state_lock);
+		if (trylock)
+			return -EAGAIN;
 		wait_event(journal->j_wait_transaction_locked,
 			   !READ_ONCE(journal->j_blocked));
 		write_lock(&journal->j_state_lock);
@@ -883,6 +875,37 @@ void jbd2_journal_lock_updates(journal_t *journal)
 	jbd2_journal_wait_updates(journal);
 
 	write_unlock(&journal->j_state_lock);
+	return 0;
+}
+
+/**
+ * jbd2_journal_lock_updates () - establish a transaction barrier.
+ * @journal:  Journal to establish a barrier on.
+ *
+ * This locks out any further updates from being started, and blocks
+ * until all existing updates have completed, returning only once the
+ * journal is in a quiescent state with no updates running.
+ *
+ * The journal lock should not be held on entry.
+ */
+void jbd2_journal_lock_updates(journal_t *journal)
+{
+	__jbd2_journal_lock_updates(journal, false);
+}
+
+/**
+ * jbd2_journal_trylock_updates() - try to establish a transaction barrier.
+ * @journal:  Journal to establish a barrier on.
+ *
+ * Like jbd2_journal_lock_updates(), but returns -EAGAIN immediately if
+ * another transaction barrier is already active. Once the barrier is
+ * acquired, this still sleeps until existing updates complete.
+ *
+ * Return: 0 on success, or -EAGAIN if the journal is already blocked.
+ */
+int jbd2_journal_trylock_updates(journal_t *journal)
+{
+	return __jbd2_journal_lock_updates(journal, true);
 }
 
 /**
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 2f0865a27d6f..6bd077d51547 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -1543,6 +1543,7 @@ bool jbd2_journal_try_to_free_buffers(journal_t *journal, struct folio *folio);
 extern int	 jbd2_journal_stop(handle_t *);
 extern int	 jbd2_journal_flush(journal_t *journal, unsigned int flags);
 extern void	 jbd2_journal_lock_updates (journal_t *);
+int		 jbd2_journal_trylock_updates(journal_t *journal);
 extern void	 jbd2_journal_unlock_updates (journal_t *);
 
 void jbd2_journal_wait_updates(journal_t *);
-- 
2.39.5

