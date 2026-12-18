Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580815;
	b=ZRO+2FDN/nZ7H1WYqoeBAKqQy2a99133AqLhc+s/yHANuEKoYGMO/bN7L5ZehcN4cGvV
	 o1YsSTKPdiD4Q+Kk3PpMWJrWanCa9IzEThjvxEOpL14qVpiWAFTYQilwfWbUdFRR4kNIC
	 U5DEzv0+reesStdEm2Y/V1TEVb9R32pYm3iAWJ+G+523mIWTpdA5GC+LzfgRgui7rtbDo
	 HmCKtsPN66rlEBnEAtQlzPNFc4Dfn58Ay6ve67SngZkYcF+wN1zcNTjcV+/B7hEUXfAXW
	 rZBDoKbkc+pIEmF9VAN6fYopgIv2L0ErIlwhvnmphCH580gnVnHmR6zU6MHa+QelpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0AFiWNBGJw2vkeAJypKAuu0LW8FUrA4N6hObG3X/seA=;
	b=RXo7gQGIIooCnVR80mCD58hLiAm+zY8du77ngOt7jnoU1PtbxhaXXsTTyoV8ED6tvse3
	 ZGIJVjuqLtb6qq3+JA1xrNzbTHGkn5MznenhkKXk369G6QO9IpQVelihMM1ZA5PHOmVI3
	 QbDvrM9sBrlyK0OpYIFR89E3ejnuFgW9sqbwC7zZXdwQemQYxqe8wcs4JXzT/KCRhbA/J
	 2f7+U2VzpLzjJLpZJ8LoRv0jYTv2fVEuqm7iZFEKAyzw3zPrzp9skFm5vmMx0WQ4AMixi
	 Emys42JqKpjghWbEhGIBvDbUu8Wmh0y1dhGrLSRdKbpi+sO+ijckMcsPw6ipsU8RBiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jDFuLJ94;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D9E606A32F
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 08:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D9E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jDFuLJ94
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1040841a91.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 00:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797580814; x=1798185614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AFiWNBGJw2vkeAJypKAuu0LW8FUrA4N6hObG3X/seA=;
        b=jDFuLJ94mt/Ab0rOsbPfgiDi449gylHr0aQcuR83k6LFP5D14XOodGfA9jPCxDtndj
         0/VqExDUw1WZcQl8PXtjxfoyHkjgGVNOmRUFZpUoNWvvsG65brKfRaOhGZsGRpGSy3RF
         +87TQuY9I3Qt0I3/sf7UnZ546X/Gl+LTM1ZcqGc5Iz8VJ28SqZeBPLIm2Au6s7efpNzB
         RIsUXmpXWVKyPwnz5pLKQtVa1xufYpm63JXSPakRczEWvOkq0l82q/KpjM4xDYSAi74W
         uDhqsHElrvhohotOkEZOsxJaoVnw4HB6VC8UFDyGoGKuw4rVLP/uatMQKj5XysTDVjhv
         +VjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580814; x=1798185614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0AFiWNBGJw2vkeAJypKAuu0LW8FUrA4N6hObG3X/seA=;
        b=JiQxpoB8qnPcjFYmTOgnuWV7lNEXHzwhCAlYOzTnMzkvzl7kEliRqMGgmU9dphMSFg
         mwOPm2fSU8oxCqx2hrjI2FV9aGfBCD+xPURPoQF7erauF9JqfilHzj70xu24frxgJGVa
         BWhDHixaFLBxZ5vZnU3ejTMehfti5qCUxCj9HYiX6+AvwMT3r7IBOBVp0BxKss+z1E86
         ibO7Z1pVVWnR4bcsmMnUwbuYQeh0rcH6N0wT3I03kQbrjd/LbpYdcRKI78kRcK3NkDBx
         4AwOfk+fFlkHFpDtESVjLANmRx0oyzYy4wWpYzlD1mPnEMoOOaLevJjn5mbRe8AMRQnl
         D0GQ==
X-Gm-Message-State: AB4q+uEgN3q00CAwoqgUuA4ar/Wg5EJlEfh+fz6cVuxK+5F6SUWzAb8r
	DvkfCL3xQfAnCHiGF8qWekdpB6PE7o1RmrD6ra50E3E/0PS5W1w+++E6o5McBSaIGaYfqzFU6B8
	PBw/Ehcc=
X-Gm-Gg: AZFdTZfUuzoN3b1qeJvqBNxz30anak9VXjXqfx+kMw4Ku++LtxwhPlwrsxbPtk3hzSL
	LWuuc2vA6+jppYD9faKb+19ifRGf41VW8qWBcWxeuX3FAnB9sTraNgoFtgbqp79KrG1Ps/uJdOq
	3FipnS8X1ksX9aaVpHoqMXLtEMUJgLRtkNF8Dapk406LbJhfFfjKjC7qdfGFIj2IBZuzjUgTXv+
	D07pCPOunrm9aKrk58FvL9hy3jdBchNhQHv+B8K7jhtkXaE7DU0FX7mGLhtpGU9OWI/PG9HcTk7
	6Q1PEnCwbTBuW9OKjd1tNijLQl7rqEH+mcL805eVFxNZjPo/Q1bbIhFfItxw54ukQU8fIRZJCBz
	Oxa57JBaZdGON/rwXTQcBq7yOpMGfPgP/r1/E2HzS4gP6fnyd3YYzEkaT+DRvcOmpVdCnpuxjLz
	kCM6hwy5VEmZWX5yR+OJJEXukc6SSKctuUH+cWDeQwW1j8pPZFTMYkL2qmK5lcRiHQI+Gf0nJQS
	Dux4fKs8a+8m0R6Qklpr3xM9GR2A5yeTiwcaYqJAGk43UfEhPcCLPXhI6aW8Tl9oc26ClglEhdK
	/L1W18iPUIsDsLo3PsttaQOsqwP8JflvDC6pQ/HTMyJ3W1shZiCx7M6y
X-Received: by 2002:a17:90b:264c:b0:3b3:b704:118c with SMTP id 98e67ed59e1d1-3b97002b0aamr3506238a91.65.1797580813760;
        Fri, 18 Dec 2026 00:00:13 -0800 (PST)
Received: from localhost ([116.132.239.221])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f239ef0fd9sm364386b3a.25.2026.12.18.00.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:00:13 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [PATCH v2 1/2] jbd2: replace j_barrier mutex and j_barrier_count with j_blocked
Date: Fri, 18 Dec 2026 16:00:00 +0800
Message-Id: <20261218080001.2350423-2-sunjunchao@bytedance.com>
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

jbd2_journal_lock_updates() currently uses two separate mechanisms:
j_barrier_count (protected by j_state_lock) to block new handles, and
the j_barrier mutex to serialize concurrent jbd2_journal_lock_updates()
callers after draining running updates.

The only benefit of keeping both was batching concurrent barrier callers
into a single handle-draining window: once the first caller drains
running handles, a second waiting caller on j_barrier can run directly
behind it without letting new handles in between. With a single boolean
j_blocked, waking waiters on j_wait_transaction_locked lets new handles
race in before the next barrier caller sets j_blocked again. Since
jbd2_journal_lock_updates() is an infrequent slow path, losing this
batching does not matter.

Remove j_barrier and replace j_barrier_count with a boolean j_blocked
flag. This simplifies the barrier logic and makes it straightforward to
add a shared trylock variant in the next patch.

Suggested-by: Jan Kara <jack@suse.cz>
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/fast_commit-test.c |  1 -
 fs/jbd2/journal.c          |  1 -
 fs/jbd2/transaction.c      | 31 ++++++++++++++-----------------
 include/linux/jbd2.h       | 11 +++--------
 4 files changed, 17 insertions(+), 27 deletions(-)

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 07cb9c043cd2..260b70ce4202 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -975,7 +975,6 @@ static int fast_commit_test_init(struct kunit *test)
 	/* Mock journal, running transaction, and handle setup */
 	rwlock_init(&ctx->journal.j_state_lock);
 	spin_lock_init(&ctx->journal.j_list_lock);
-	mutex_init(&ctx->journal.j_barrier);
 	lockdep_init_map(&ctx->journal.j_trans_commit_map, "jbd2_handle",
 			 &fc_test_commit_key, 0);
 	init_waitqueue_head(&ctx->journal.j_wait_transaction_locked);
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index ee8c916cb922..9a037e9353bc 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -1576,7 +1576,6 @@ static journal_t *journal_init_common(struct block_device *bdev,
 	init_waitqueue_head(&journal->j_wait_reserved);
 	init_waitqueue_head(&journal->j_fc_wait);
 	mutex_init(&journal->j_abort_mutex);
-	mutex_init(&journal->j_barrier);
 	mutex_init(&journal->j_checkpoint_mutex);
 	spin_lock_init(&journal->j_revoke_lock);
 	spin_lock_init(&journal->j_list_lock);
diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
index 85d84d909f78..d18101a3c39c 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -375,10 +375,10 @@ static int start_this_handle(journal_t *journal, handle_t *handle,
 	 * we allow reserved handles to proceed because otherwise commit could
 	 * deadlock on page writeback not being able to complete.
 	 */
-	if (!handle->h_reserved && journal->j_barrier_count) {
+	if (!handle->h_reserved && journal->j_blocked) {
 		read_unlock(&journal->j_state_lock);
 		wait_event(journal->j_wait_transaction_locked,
-				journal->j_barrier_count == 0);
+				!READ_ONCE(journal->j_blocked));
 		goto repeat;
 	}
 
@@ -388,7 +388,7 @@ static int start_this_handle(journal_t *journal, handle_t *handle,
 			goto alloc_transaction;
 		write_lock(&journal->j_state_lock);
 		if (!journal->j_running_transaction &&
-		    (handle->h_reserved || !journal->j_barrier_count)) {
+		    (handle->h_reserved || !journal->j_blocked)) {
 			jbd2_get_transaction(journal, new_transaction);
 			new_transaction = NULL;
 		}
@@ -861,8 +861,15 @@ void jbd2_journal_lock_updates(journal_t *journal)
 {
+	might_sleep();
 	jbd2_might_wait_for_commit(journal);
 
 	write_lock(&journal->j_state_lock);
-	++journal->j_barrier_count;
+	while (journal->j_blocked) {
+		write_unlock(&journal->j_state_lock);
+		wait_event(journal->j_wait_transaction_locked,
+			   !READ_ONCE(journal->j_blocked));
+		write_lock(&journal->j_state_lock);
+	}
+	WRITE_ONCE(journal->j_blocked, true);
 
 	/* Wait until there are no reserved handles */
 	if (atomic_read(&journal->j_reserved_credits)) {
@@ -876,14 +883,6 @@ void jbd2_journal_lock_updates(journal_t *journal)
 	jbd2_journal_wait_updates(journal);
 
 	write_unlock(&journal->j_state_lock);
-
-	/*
-	 * We have now established a barrier against other normal updates, but
-	 * we also need to barrier against other jbd2_journal_lock_updates() calls
-	 * to make sure that we serialise special journal-locked operations
-	 * too.
-	 */
-	mutex_lock(&journal->j_barrier);
 }
 
 /**
@@ -894,13 +893,11 @@ void jbd2_journal_lock_updates(journal_t *journal)
  *
  * Should be called without the journal lock held.
  */
-void jbd2_journal_unlock_updates (journal_t *journal)
+void jbd2_journal_unlock_updates(journal_t *journal)
 {
-	J_ASSERT(journal->j_barrier_count != 0);
-
-	mutex_unlock(&journal->j_barrier);
 	write_lock(&journal->j_state_lock);
-	--journal->j_barrier_count;
+	J_ASSERT(journal->j_blocked);
+	WRITE_ONCE(journal->j_blocked, false);
 	write_unlock(&journal->j_state_lock);
 	wake_up_all(&journal->j_wait_transaction_locked);
 }
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 94f71291ba1f..2f0865a27d6f 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -799,17 +799,12 @@ struct journal_s
 	rwlock_t		j_state_lock ____cacheline_aligned_in_smp;
 
 	/**
-	 * @j_barrier_count:
+	 * @j_blocked:
 	 *
-	 * Number of processes waiting to create a barrier lock [j_state_lock,
+	 * Is the journal blocked by a transaction barrier? [j_state_lock,
 	 * no lock for quick racy checks]
 	 */
-	int			j_barrier_count;
-
-	/**
-	 * @j_barrier: The barrier lock itself.
-	 */
-	struct mutex		j_barrier;
+	bool			j_blocked;
 
 	/**
 	 * @j_running_transaction:
-- 
2.39.5

