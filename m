Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822157;
	b=gPLJaxVVhEJ4hVoTJeU+jS4la93hfYpVQmpPJLGeZCzi91E6TvfyADLAhoUqGQoUmK7/
	 cWVjnhT/Gacfb8AfR7x2M0RoCWx2Vj/BF+D8VMcon9caAncLNZCkBnRimjPtYfnWNw0BN
	 S+8rdXNfz8I1Ogqzyoa71TsLDyJ1RBRLVp4dKMajvAW+AgzYlFv6noNNMxcsdxl64xQKT
	 Ca8eyUUZA7UeSIxe7a62zFO8Ds6idpuChZvQTr0zwAUVd5YLTA18xvQXLNkXVMsD1c8kX
	 OmrMiZ2kvc5yHGyiXZlc66o68+ueVyBTgXEdcfA2fT2zx31fa5U7206AJz9tz1HKBlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822157;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z+SIV+FRXHwL1ni5exDcdBpD4ZVH43e8jX/K6vKEKgw=;
	b=0A+ue10j2W1yfTdegvyHeoxFp7kaMYnwIV69g3zNEgA/n9qfJ4WG9ak+II/rPCcBLGjG
	 9/Uugy5g6M9maGjWiD+KdA8/4sFCOh/OVO45wUF1h4EC/RPMWa28pSuGzjNfIW/aEY8cL
	 1wD81KUVH5+p1TOy8gLz5tfvU9acsSxTOooSWIy1k9HejL6wEMfpIDEpBWCJPoQzrq9vj
	 ddXvOy1EjFWNf/NHXtGR5dS1fnclzxaGDY9maj3X+UgnUgdClpYDCguaSQGcmaNv4LUQA
	 9hCZqTCdWtGOEgiPicc0kbeyybDML4Bh5zFhWIkq1rHTIQIfXKOM5um4e3CybSS2p7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O49Tndxv;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6CD606A335
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 03:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6CD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O49Tndxv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797822156; x=1829358156;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Z+SIV+FRXHwL1ni5exDcdBpD4ZVH43e8jX/K6vKEKgw=;
  b=O49TndxvYNuCZcl4rkHP571eaYWZPmRBeCUg3vkQOudRmdKHgniyQ8sx
   8qdUKJ1PszS53OPBQYDZFX1fY5oBUQULv5A6F7cz7JmpWfra4ozABQrA8
   oeECKNjbxmVbunNhYhoGvitfho4SjwkwhStx4N/uj6V99XFFJj4mxl50o
   9N2AED7j+thSRVUJdD1AxO52IJkbYXenNlkunrQduAzcJ43Rm+g5wy7Hb
   Zad8EGXV0UUzQhp5O70nVuC0/+4xGZ2+I+vT/ioQIXxxKPJ+M3ETQwkFn
   TVSoyaztqpCSpX20AuiidgjM9SGhxl+wd+uNR53UNZ1Q/zg1Pnnr4IsUI
   A==;
X-CSE-ConnectionGUID: D2pRam+ITpyUC0trArIWqw==
X-CSE-MsgGUID: oJUyBrOETgq2UZfZq+eGuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6779562"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6779562"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:02:36 -0800
X-CSE-ConnectionGUID: hw9/B7EsQOy8IETgemfnrA==
X-CSE-MsgGUID: 7Jbpwy9eSLylgTBOJlHk8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18803739"
Received: from linux-pnp-server-17.sh.intel.com ([10.239.166.49])
  by orviesa001.jf.intel.com with ESMTP; 20 Dec 2026 19:02:19 -0800
From: Pan Deng <pan.deng@intel.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Tianyou Li <tianyou.li@intel.com>,
	Wangyang Guo <wangyang.guo@intel.com>,
	Jiebin Sun <jiebin.sun@intel.com>,
	Zhiguo Zhou <zhiguo.zhou@intel.com>,
	Pan Deng <pan.deng@intel.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH 2/2] jbd2: pack t_updates and t_outstanding_credits into one atomic64
Date: Mon, 21 Dec 2026 11:02:32 +0800
Message-ID: <20261221030232.2031714-3-pan.deng@intel.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261221030232.2031714-1-pan.deng@intel.com>
References: <20261221030232.2031714-1-pan.deng@intel.com>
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

After the previous patch, t_updates and t_outstanding_credits are on
cache lines of their own, but start_this_handle() and
stop_this_handle() still do two atomic operations on two contended
cache lines for every handle.

Pack t_outstanding_credits and t_updates into one atomic64_t on one
cache line, and combine the two atomic updates into one in
start_this_handle() and stop_this_handle(). This also shrinks
transaction_t back from 320 to 256 bytes on x86-64.

On 32-bit architectures the packed counter is more expensive to access:
with CONFIG_GENERIC_ATOMIC64 (e.g. 32-bit MIPS/PowerPC) every atomic64_t
op, including reads, takes a hashed spinlock, and on 32-bit x86 even
reads are a locked cmpxchg8b. Such systems have few CPUs (32-bit x86
kernels support at most 8), so they do not see the contention this patch
addresses and only pay for a few more locked operations per handle,
though I have not measured it.

UnixBench fsbuffer on ext4 improves by a further ~1.8% over the previous
patch (median of 20 runs on each kernel, with no overlap between the two
sets), on the same system as the previous patch. In five-run perf c2c
measurements, the number of Remote HITM loads on the counters dropped by
~93% compared to the previous patch.

Signed-off-by: Pan Deng <pan.deng@intel.com>
---

Notes:
    XFS already updates its atomic64_t log grant heads in xfs_log_reserve()
    and xfs_log_ticket_ungrant(), and ext4 uses atomic64_t for
    flex_groups->free_clusters, without a 32-bit fallback, so I did not add
    one here. Happy to add separate atomic_t counters for 32-bit
    configurations if preferred.

 fs/ext4/fast_commit-test.c |   2 +-
 fs/jbd2/checkpoint.c       |   2 +-
 fs/jbd2/commit.c           |  21 ++++---
 fs/jbd2/journal.c          |   2 +-
 fs/jbd2/transaction.c      |  63 ++++++++++++---------
 include/linux/jbd2.h       | 110 ++++++++++++++++++++++++++++++++-----
 6 files changed, 147 insertions(+), 53 deletions(-)

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 07cb9c043cd2..6eb59b253184 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -1003,7 +1003,7 @@ static int fast_commit_test_init(struct kunit *test)
 
 	ctx->running_txn.t_tid = 10;
 	ctx->running_txn.t_state = T_RUNNING;
-	atomic_set(&ctx->running_txn.t_updates, 0);
+	jbd2_t_init_counts(&ctx->running_txn, 0);
 	ctx->journal.j_running_transaction = &ctx->running_txn;
 	ctx->handle.h_transaction = &ctx->running_txn;
 
diff --git a/fs/jbd2/checkpoint.c b/fs/jbd2/checkpoint.c
index 9bbce4c8cadb..1159d9a26c52 100644
--- a/fs/jbd2/checkpoint.c
+++ b/fs/jbd2/checkpoint.c
@@ -727,7 +727,7 @@ void __jbd2_journal_drop_transaction(journal_t *journal, transaction_t *transact
 	J_ASSERT(transaction->t_forget == NULL);
 	J_ASSERT(transaction->t_shadow_list == NULL);
 	J_ASSERT(transaction->t_checkpoint_list == NULL);
-	J_ASSERT(atomic_read(&transaction->t_updates) == 0);
+	J_ASSERT(jbd2_t_updates(transaction) == 0);
 	J_ASSERT(journal->j_committing_transaction != transaction);
 	J_ASSERT(journal->j_running_transaction != transaction);
 
diff --git a/fs/jbd2/commit.c b/fs/jbd2/commit.c
index 00a5a6b369ed..af3a5f3c582b 100644
--- a/fs/jbd2/commit.c
+++ b/fs/jbd2/commit.c
@@ -478,13 +478,13 @@ void jbd2_journal_commit_transaction(journal_t *journal)
 	stats.run.rs_running = jbd2_time_diff(commit_transaction->t_start,
 					      stats.run.rs_locked);
 
-	// waits for any t_updates to finish
+	// waits for any outstanding updates to finish
 	jbd2_journal_wait_updates(journal);
 
 	commit_transaction->t_state = T_SWITCH;
 
-	J_ASSERT (atomic_read(&commit_transaction->t_outstanding_credits) <=
-			journal->j_max_transaction_buffers);
+	J_ASSERT(jbd2_t_credits(commit_transaction) <=
+		 journal->j_max_transaction_buffers);
 
 	/*
 	 * First thing we are allowed to do is to discard any remaining
@@ -547,8 +547,8 @@ void jbd2_journal_commit_transaction(journal_t *journal)
 	/*
 	 * Reserved credits cannot be claimed anymore, free them
 	 */
-	atomic_sub(atomic_read(&journal->j_reserved_credits),
-		   &commit_transaction->t_outstanding_credits);
+	jbd2_t_add_credits(commit_transaction,
+			   -atomic_read(&journal->j_reserved_credits));
 
 	trace_jbd2_commit_flushing(journal, commit_transaction);
 	stats.run.rs_flushing = jiffies;
@@ -595,7 +595,7 @@ void jbd2_journal_commit_transaction(journal_t *journal)
 	stats.run.rs_blocks_logged = 0;
 
 	J_ASSERT(commit_transaction->t_nr_buffers <=
-		 atomic_read(&commit_transaction->t_outstanding_credits));
+		 jbd2_t_credits(commit_transaction));
 
 	bufs = 0;
 	descriptor = NULL;
@@ -670,10 +670,10 @@ void jbd2_journal_commit_transaction(journal_t *journal)
 		}
 
 		/*
-		 * start_this_handle() uses t_outstanding_credits to determine
-		 * the free space in the log.
+		 * start_this_handle() uses the transaction's credits to
+		 * determine the free space in the log.
 		 */
-		atomic_dec(&commit_transaction->t_outstanding_credits);
+		jbd2_t_add_credits(commit_transaction, -1);
 
 		/* Bump b_count to prevent truncate from stumbling over
                    the shadowed buffer!  @@@ This can go if we ever get
@@ -921,8 +921,7 @@ void jbd2_journal_commit_transaction(journal_t *journal)
 	if (err)
 		jbd2_journal_abort(journal, err);
 
-	WARN_ON_ONCE(
-		atomic_read(&commit_transaction->t_outstanding_credits) < 0);
+	WARN_ON_ONCE(jbd2_t_credits(commit_transaction) < 0);
 
 	/*
 	 * Now disk caches for filesystem device are flushed so we are safe to
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index eb8e944f1f9e..cd263635eaea 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -991,7 +991,7 @@ jbd2_journal_get_descriptor_buffer(transaction_t *transaction, int type)
 	bh = __getblk(journal->j_dev, blocknr, journal->j_blocksize);
 	if (!bh)
 		return NULL;
-	atomic_dec(&transaction->t_outstanding_credits);
+	jbd2_t_add_credits(transaction, -1);
 	lock_buffer(bh);
 	memset(bh->b_data, 0, journal->j_blocksize);
 	header = (journal_header_t *)bh->b_data;
diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
index 85d84d909f78..9e5544c4bf5a 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -85,10 +85,9 @@ static void jbd2_get_transaction(journal_t *journal,
 	transaction->t_start_time = ktime_get();
 	transaction->t_tid = journal->j_transaction_sequence++;
 	transaction->t_expires = jiffies + journal->j_commit_interval;
-	atomic_set(&transaction->t_updates, 0);
-	atomic_set(&transaction->t_outstanding_credits,
-		   journal->j_transaction_overhead_buffers +
-		   atomic_read(&journal->j_reserved_credits));
+	jbd2_t_init_counts(transaction,
+			   journal->j_transaction_overhead_buffers +
+			   atomic_read(&journal->j_reserved_credits));
 	atomic_set(&transaction->t_outstanding_revokes, 0);
 	atomic_set(&transaction->t_handle_count, 0);
 	INIT_LIST_HEAD(&transaction->t_inode_list);
@@ -225,18 +224,25 @@ __must_hold(&journal->j_state_lock)
 	}
 
 	/*
+	 * Attach the handle and take its credits in one go. If we fail
+	 * below, the handle is detached again before j_state_lock is
+	 * dropped, without waking j_wait_updates. That is fine: anyone
+	 * waiting for the update count to drop to zero has first stopped
+	 * new handles from attaching here, by setting T_LOCKED or raising
+	 * j_barrier_count under j_state_lock held for writing.
+	 *
 	 * If there is not enough space left in the log to write all
 	 * potential buffers requested by this operation, we need to
 	 * stall pending a log checkpoint to free some more log space.
 	 */
-	needed = atomic_add_return(total, &t->t_outstanding_credits);
+	needed = jbd2_t_attach(t, total);
 	if (needed > journal->j_max_transaction_buffers) {
 		/*
 		 * If the current transaction is already too large,
 		 * then start to commit it: we can then go back and
 		 * attach this handle to a new transaction.
 		 */
-		atomic_sub(total, &t->t_outstanding_credits);
+		jbd2_t_detach(t, total);
 
 		/*
 		 * Is the number of reserved credits in the current transaction too
@@ -270,7 +276,7 @@ __must_hold(&journal->j_state_lock)
 	 * in the new transaction.
 	 */
 	if (jbd2_log_space_left(journal) < journal->j_max_transaction_buffers) {
-		atomic_sub(total, &t->t_outstanding_credits);
+		jbd2_t_detach(t, total);
 		read_unlock(&journal->j_state_lock);
 		jbd2_might_wait_for_commit(journal);
 		write_lock(&journal->j_state_lock);
@@ -290,7 +296,7 @@ __must_hold(&journal->j_state_lock)
 	/* We allow at most half of a transaction to be reserved */
 	if (needed > jbd2_max_user_trans_buffers(journal) / 2) {
 		sub_reserved_credits(journal, rsv_blocks);
-		atomic_sub(total, &t->t_outstanding_credits);
+		jbd2_t_detach(t, total);
 		read_unlock(&journal->j_state_lock);
 		jbd2_might_wait_for_commit(journal);
 		wait_event(journal->j_wait_reserved,
@@ -357,8 +363,8 @@ static int start_this_handle(journal_t *journal, handle_t *handle,
 	jbd2_debug(3, "New handle %p going live.\n", handle);
 
 	/*
-	 * We need to hold j_state_lock until t_updates has been incremented,
-	 * for proper journal barrier handling
+	 * We need to hold j_state_lock until the update count has been
+	 * incremented, for proper journal barrier handling
 	 */
 repeat:
 	read_lock(&journal->j_state_lock);
@@ -422,6 +428,11 @@ static int start_this_handle(journal_t *journal, handle_t *handle,
 		}
 		sub_reserved_credits(journal, blocks);
 		handle->h_reserved = 0;
+		/*
+		 * Reserved handles do not go through add_transaction_credits(),
+		 * so count the handle here.
+		 */
+		jbd2_t_inc_updates(transaction);
 	}
 
 	/* OK, account for the buffers that this operation expects to
@@ -432,11 +443,10 @@ static int start_this_handle(journal_t *journal, handle_t *handle,
 	handle->h_requested_credits = blocks;
 	handle->h_revoke_credits_requested = handle->h_revoke_credits;
 	handle->h_start_jiffies = jiffies;
-	atomic_inc(&transaction->t_updates);
 	atomic_inc(&transaction->t_handle_count);
 	jbd2_debug(4, "Handle %p given %d credits (total %d, free %lu)\n",
 		  handle, blocks,
-		  atomic_read(&transaction->t_outstanding_credits),
+		  jbd2_t_credits(transaction),
 		  jbd2_log_space_left(journal));
 	read_unlock(&journal->j_state_lock);
 	current->journal_info = handle;
@@ -549,7 +559,7 @@ static void __jbd2_journal_unreserve_handle(handle_t *handle, transaction_t *t)
 	WARN_ON(!handle->h_reserved);
 	sub_reserved_credits(journal, handle->h_total_credits);
 	if (t)
-		atomic_sub(handle->h_total_credits, &t->t_outstanding_credits);
+		jbd2_t_add_credits(t, -handle->h_total_credits);
 }
 
 void jbd2_journal_free_reserved(handle_t *handle)
@@ -667,13 +677,12 @@ int jbd2_journal_extend(handle_t *handle, int nblocks, int revoke_records)
 		DIV_ROUND_UP(
 			handle->h_revoke_credits_requested,
 			journal->j_revoke_records_per_block);
-	wanted = atomic_add_return(nblocks,
-				   &transaction->t_outstanding_credits);
+	wanted = jbd2_t_add_credits_return(transaction, nblocks);
 
 	if (wanted > journal->j_max_transaction_buffers) {
 		jbd2_debug(3, "denied handle %p %d blocks: "
 			  "transaction too large\n", handle, nblocks);
-		atomic_sub(nblocks, &transaction->t_outstanding_credits);
+		jbd2_t_add_credits(transaction, -nblocks);
 		goto error_out;
 	}
 
@@ -699,10 +708,9 @@ static void stop_this_handle(handle_t *handle)
 {
 	transaction_t *transaction = handle->h_transaction;
 	journal_t *journal = transaction->t_journal;
-	int revokes;
+	int revokes, credits;
 
 	J_ASSERT(journal_current_handle() == handle);
-	J_ASSERT(atomic_read(&transaction->t_updates) > 0);
 	current->journal_info = NULL;
 	/*
 	 * Subtract necessary revoke descriptor blocks from handle credits. We
@@ -724,12 +732,15 @@ static void stop_this_handle(handle_t *handle)
 			DIV_ROUND_UP(t_revokes - revokes, rr_per_blk);
 		handle->h_total_credits -= revoke_descriptors;
 	}
-	atomic_sub(handle->h_total_credits,
-		   &transaction->t_outstanding_credits);
-	if (handle->h_rsv_handle)
+	credits = handle->h_total_credits;
+	if (handle->h_rsv_handle) {
+		/* Return our credits before waking up j_wait_reserved. */
+		jbd2_t_add_credits(transaction, -credits);
+		credits = 0;
 		__jbd2_journal_unreserve_handle(handle->h_rsv_handle,
 						transaction);
-	if (atomic_dec_and_test(&transaction->t_updates))
+	}
+	if (jbd2_t_detach(transaction, credits))
 		wake_up(&journal->j_wait_updates);
 
 	rwsem_release(&journal->j_trans_commit_map, _THIS_IP_);
@@ -811,7 +822,7 @@ int jbd2_journal_restart(handle_t *handle, int nblocks)
 EXPORT_SYMBOL(jbd2_journal_restart);
 
 /*
- * Waits for any outstanding t_updates to finish.
+ * Waits for any outstanding updates to finish.
  * This is called with write j_state_lock held.
  */
 void jbd2_journal_wait_updates(journal_t *journal)
@@ -836,7 +847,7 @@ void jbd2_journal_wait_updates(journal_t *journal)
 
 		prepare_to_wait(&journal->j_wait_updates, &wait,
 				TASK_UNINTERRUPTIBLE);
-		if (!atomic_read(&transaction->t_updates)) {
+		if (!jbd2_t_updates(transaction)) {
 			finish_wait(&journal->j_wait_updates, &wait);
 			break;
 		}
@@ -872,7 +883,7 @@ void jbd2_journal_lock_updates(journal_t *journal)
 		write_lock(&journal->j_state_lock);
 	}
 
-	/* Wait until there are no running t_updates */
+	/* Wait until there are no running updates */
 	jbd2_journal_wait_updates(journal);
 
 	write_unlock(&journal->j_state_lock);
@@ -2006,7 +2017,7 @@ int jbd2_journal_stop(handle_t *handle)
 	}
 
 	/*
-	 * Once stop_this_handle() drops t_updates, the transaction could start
+	 * Once stop_this_handle() drops its update, the transaction could start
 	 * committing on us and eventually disappear.  So we must not
 	 * dereference transaction pointer again after calling
 	 * stop_this_handle().
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 489b522ad384..32b50396dc8d 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -709,18 +709,19 @@ struct transaction_s
 	int			t_need_data_flush;
 
 	/*
-	 * Number of outstanding updates running on this transaction
-	 * [none]
-	 */
-	atomic_t		t_updates ____cacheline_aligned_in_smp;
-
-	/*
-	 * Number of blocks reserved for this transaction in the journal.
-	 * This is including all credits reserved when starting transaction
-	 * handles as well as all journal descriptor blocks needed for this
-	 * transaction. [none]
+	 * Low 32 bits: number of outstanding updates running on this
+	 * transaction.
+	 *
+	 * High 32 bits: number of blocks reserved for this transaction in the
+	 * journal. This is including all credits reserved when starting
+	 * transaction handles as well as all journal descriptor blocks needed
+	 * for this transaction.
+	 *
+	 * Both live in one atomic64_t so that starting or stopping a handle
+	 * updates them with one atomic operation. Use the jbd2_t_*()
+	 * helpers to access them. [none]
 	 */
-	atomic_t		t_outstanding_credits ____cacheline_aligned_in_smp;
+	atomic64_t		t_updates_and_credits ____cacheline_aligned_in_smp;
 };
 
 struct transaction_run_stats_s {
@@ -1768,6 +1769,90 @@ static inline int jbd2_journal_get_num_fc_blks(journal_superblock_t *jsb)
 	return num_fc_blocks ? num_fc_blocks : JBD2_DEFAULT_FAST_COMMIT_BLOCKS;
 }
 
+/*
+ * Helpers for t_updates_and_credits. The update count is never negative
+ * and never gets near 2^32 (there is at most one running handle per
+ * task), so adding to it never borrows from or carries into the credits.
+ */
+#define JBD2_T_CREDITS_SHIFT	32
+#define JBD2_T_UPDATES_MASK	0xffffffffULL
+
+static inline s64 jbd2_t_pack(int credits, int updates)
+{
+	return ((u64)credits << JBD2_T_CREDITS_SHIFT) + updates;
+}
+
+/* Number of journal credits outstanding on this transaction. */
+static inline int jbd2_t_credits(transaction_t *t)
+{
+	s64 v = atomic64_read(&t->t_updates_and_credits);
+
+	return (int)(v >> JBD2_T_CREDITS_SHIFT);
+}
+
+/* Number of handles currently running on this transaction. */
+static inline int jbd2_t_updates(transaction_t *t)
+{
+	s64 v = atomic64_read(&t->t_updates_and_credits);
+
+	return (int)(v & JBD2_T_UPDATES_MASK);
+}
+
+/* Start @t with @credits and no running handles. */
+static inline void jbd2_t_init_counts(transaction_t *t, int credits)
+{
+	atomic64_set(&t->t_updates_and_credits, jbd2_t_pack(credits, 0));
+}
+
+/* Add @credits, which may be negative. */
+static inline void jbd2_t_add_credits(transaction_t *t, int credits)
+{
+	atomic64_add(jbd2_t_pack(credits, 0), &t->t_updates_and_credits);
+}
+
+/* Add @credits, which may be negative, and return the new credit count. */
+static inline int jbd2_t_add_credits_return(transaction_t *t, int credits)
+{
+	s64 v = atomic64_add_return(jbd2_t_pack(credits, 0),
+				    &t->t_updates_and_credits);
+
+	return (int)(v >> JBD2_T_CREDITS_SHIFT);
+}
+
+/* Count one more handle running on @t, leaving the credits alone. */
+static inline void jbd2_t_inc_updates(transaction_t *t)
+{
+	atomic64_add(1, &t->t_updates_and_credits);
+}
+
+/*
+ * Attach a handle to @t: take @credits and count one more running handle.
+ * Return the new number of outstanding credits.
+ */
+static inline int jbd2_t_attach(transaction_t *t, int credits)
+{
+	s64 v = atomic64_add_return(jbd2_t_pack(credits, 1),
+				    &t->t_updates_and_credits);
+
+	return (int)(v >> JBD2_T_CREDITS_SHIFT);
+}
+
+/*
+ * Detach a handle from @t: give back @credits and drop the handle.
+ * Return true if it was the last handle running on @t.
+ */
+static inline bool jbd2_t_detach(transaction_t *t, int credits)
+{
+	s64 v = atomic64_add_return(jbd2_t_pack(-credits, -1),
+				    &t->t_updates_and_credits);
+	int updates = (int)(v & JBD2_T_UPDATES_MASK);
+
+	/* The count was zero before: no handle was attached. */
+	J_ASSERT(updates >= 0);
+
+	return !updates;
+}
+
 /*
  * Return number of free blocks in the log. Must be called under j_state_lock.
  */
@@ -1777,8 +1862,7 @@ static inline unsigned long jbd2_log_space_left(journal_t *journal)
 	long free = journal->j_free - 32;
 
 	if (journal->j_committing_transaction) {
-		free -= atomic_read(&journal->
-                        j_committing_transaction->t_outstanding_credits);
+		free -= jbd2_t_credits(journal->j_committing_transaction);
 	}
 	return max_t(long, free, 0);
 }
-- 
2.43.0

