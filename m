Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141017;
	b=aNpR1yaXjxK+ng+/O5wVZP6OPXnkZw5Y8xaa9idehqFD4fLT9/hkeG+AQFD4w5+mD7j2
	 DI2k6eCnJhv/JMkwbMmIxjgv5sbzriH83vUFmfbAMBHTQPJFuYxRJduyVoo7G4Pl6klvQ
	 XIYmD8Rj30HGWFix9MaWIoKZlE81nd62JYzhSQkdDa6xYWF3IYMkX++TlDmEc29C5zQdL
	 q9RXQcxk67tsf/B/HAMBS/7mUS13ScgV4CQcZdrc50gv5oHFsM3nMCqeM8AHmDppMYXwS
	 ceSaKeXP5JPdqqEXUjm/+w0yEerPPDXQmaQxd9ruNRED0ypc/CnNlQsj6jKNz0os0cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zuiqFWu2oHoRhIQ5TSNneRUrlOZkwIZCKnKQGSlc6eg=;
	b=IvKwzjZm1A5xo0qYIiKCAnVfrn8+S2379lF9UmjUAid3lA5oEpDpWikRqBd0ZlVIjLiE
	 sRCScz4zcyWqQQ7Xparl/jMXYWNTPQHFsMz4ssJuRakSJmefh/tNP5ect7nMxaAs8Qf2i
	 olNvSZzvmsN69y3PEXwfqdQZTBtMcGwUDiTYvoj+9PwAZGJUgZzruUQ+ERDcDM2ejQ4aZ
	 CJkEmXQ+CAwhzhLLYSh52A4O66wrNHY9lsIh5+SgJcJJzxTN/fOERhB39zvRi/b0+rn6k
	 yc7hQDnwB8+3chSAmq/jSMyM/CfOSQooe6hZSc3blHFpxzFsFaJFIus6TKaWUAsrbrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIEdWVwY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8502F606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIEdWVwY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022871F00936;
	Sun, 13 Dec 2026 05:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141017;
	bh=zuiqFWu2oHoRhIQ5TSNneRUrlOZkwIZCKnKQGSlc6eg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WIEdWVwYmwsGUgvGFIb9Jml5DCAYSdU/EKs+0RV7zgBxQldnsdb8xu8AsTlssBMp8
	 2lEr69M5L3aEmu+S49VPmWh7G8D5zGQLqTN2krG2wl2Epd3a4qS3sIFALsjwLGH6mb
	 PdxBUc3YpGea2EEOnLIkl/CP9IKQPoBrhHoqoNTacDAeJ8VT3iV3MscOhPTLQNaenS
	 mRySGUD3/ZS+u3UXVYgJw1cIVzzjymgLriwxaTE2gPuGlljFTK//ovzT8gCucuHigT
	 tU+EgYdGG6j23YkBpxPIBoFaAPVWYiOZSMNG07BB3pZuXdAFZF5fLyiouXiA6FnPLx
	 5gkn6KKa5Cl6g==
Message-ID: <sashiko-outbox-266328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/15] jbd2: add concurrency and anonymous-superblock
 KUnit tests
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-15-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-15-tytso@mit.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 05:50:16 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] jbd2: worker start abort deadlocks teardown or leaks test
  resources
- [Medium] jbd2: missing invalidate_folio on jbd2_test_data_aops leaks
  dirty folios
- [Low] jbd2: checkpoint KUnit test races with T_FINISHED transaction
  drop
- [Low] jbd2: locked-buffer checkpoint test missing commit-idle wait
- [Low] jbd2: use-after-free of cp_txn in remove-checkpoint KUnit test
- [Low] jbd2: unchecked bh2jh() and buffer_head access after gate
  timeout in tests
--

commit afe7e4bfdf1c84ef734cdafb142ad7b8a2626af0
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: add concurrency and anonymous-superblock KUnit tests

This commit adds 30 multi-thread and anonymous-superblock KUnit tests across
the fs/jbd2 test suites, and switches the anonymous-superblock fixture to an
unregistered writeback-capable BDI so filemap_fdatawrite_range() invokes
writepages synchronously.

> diff --git a/fs/jbd2/checkpoint-test.c b/fs/jbd2/checkpoint-test.c
> index 6424d2969aa9f..f8e7e0652230a 100644
> --- a/fs/jbd2/checkpoint-test.c
> +++ b/fs/jbd2/checkpoint-test.c
> @@ -2396,6 +2397,433 @@ test_checkpoint_unmapped_sb_aborts_on_tail_cleanu=
p(struct kunit *test)
>  	}
>  }
> =20
> +/* Phase 8: concurrency ([2nd-thread], [pause-gate]) and [anon-sb] tests=
. */

[ ... ]

> +	spin_lock(&fx->journal->j_list_lock);
> +	cp_txn =3D fx->journal->j_checkpoint_transactions;
> +	if (cp_txn && cp_txn->t_checkpoint_list) {
> +		jh =3D cp_txn->t_checkpoint_list;
> +		txn_state =3D cp_txn->t_state;
> +		only_buf =3D (jh->b_cpnext =3D=3D jh);
> +
> +		/*
> +		 * Removing the last buffer of a non-T_FINISHED transaction
> +		 * empties t_checkpoint_list and returns 0 without dropping or
> +		 * freeing the transaction.
> +		 */
> +		ret =3D __jbd2_journal_remove_checkpoint(jh);
> +		list_empty_after =3D (cp_txn->t_checkpoint_list =3D=3D NULL);
> +		txn_kept =3D (fx->journal->j_checkpoint_transactions =3D=3D cp_txn);
> +	}
> +	spin_unlock(&fx->journal->j_list_lock);

[Severity: Low]
Can reading cp_txn->t_checkpoint_list here trigger a slab use-after-free?

If jbd2_test_cb_gate_wait_hit() times out (checked only with non-fatal
KUNIT_EXPECT_TRUE) and kjournald2 transitions cp_txn to T_FINISHED before
j_list_lock is acquired, __jbd2_journal_remove_checkpoint() drops and frees
cp_txn and returns 1.  Guarding the cp_txn->t_checkpoint_list read on
ret =3D=3D 0 avoids a KASAN splat on timeout or regression.

[ ... ]

> +	/*
> +	 * Releasing commit_cb_gate lets kjournald2 transition cp_txn to
> +	 * T_FINISHED, observe t_checkpoint_list =3D=3D NULL, and drop/free it.
> +	 */
> +	jbd2_test_cb_gate_release(&fx->commit_cb_gate);
> +	KUNIT_EXPECT_TRUE(test, jbd2_test_worker_join(w, 2 * HZ));
> +	KUNIT_EXPECT_EQ(test, w->ret, 0);
> +
> +	spin_lock(&fx->journal->j_list_lock);
> +	cp_txn =3D fx->journal->j_checkpoint_transactions;
> +	spin_unlock(&fx->journal->j_list_lock);
> +	KUNIT_EXPECT_NULL(test, cp_txn);

[Severity: Low]
Can KUNIT_EXPECT_NULL(test, cp_txn) race with kjournald2 dropping cp_txn?

jbd2_journal_commit_transaction() advances j_commit_sequence before calling
j_commit_callback() and before transitioning cp_txn to T_FINISHED and calli=
ng
__jbd2_journal_drop_transaction().  Worker w in jbd2_log_wait_commit() only
waits on j_commit_sequence, so it can exit before kjournald2 finishes:

test thread                     kjournald2
-----------                     ----------
                                j_commit_sequence =3D tid
                                j_commit_callback() -> commit_cb_gate
                                  (worker w wakes and exits)
jbd2_test_cb_gate_release()
jbd2_test_worker_join(w)
spin_lock(&j_list_lock)
cp_txn =3D j_checkpoint_transactions  <-- still non-NULL
                                spin_lock(&j_list_lock)
                                t_state =3D T_FINISHED
                                __jbd2_journal_drop_transaction()

Calling jbd2_test_wait_commit_idle() after releasing commit_cb_gate waits f=
or
JBD2_FULL_COMMIT_ONGOING to clear in the same lock critical section as the
transaction drop.

[ ... ]

> +	/*
> +	 * Lock bh_locked: worker batches bh_first, hits !trylock_buffer() on
> +	 * bh_locked, bumps bh_locked->b_count, and sleeps in wait_on_buffer().
> +	 */
> +	ref_before =3D atomic_read(&bh_locked->b_count);
> +	lock_buffer(bh_locked);
> +
> +	w =3D jbd2_test_worker_start(test, fx, cp_p8_worker_do_checkpoint_fn,
> +				   fx->journal);

[Severity: Medium]
Can an abort inside jbd2_test_worker_start() self-deadlock test teardown on
bh_locked?

jbd2_test_worker_start() aborts the test fatally if kzalloc_obj(),
kthread_create(), or the startup wait fails, skipping unlock_buffer(bh_lock=
ed)
and jumping straight to KUnit cleanup.  Because fx_check_pin_conditions() d=
oes
not check for locked buffers, jbd2_test_fx_cleanup() runs
jbd2_journal_destroy() -> jbd2_log_do_checkpoint() -> wait_on_buffer(bh_loc=
ked)
on the same thread and hangs indefinitely in D state.

Other new tests also hold open handles, detached reserved handles (rsv in
test_start_reserved_bypasses_locked_txn_and_barrier()), or buffer_head and
folio references across jbd2_test_worker_start(), leaking them or pinning t=
he
module on abort.  Registering KUnit cleanup actions (or returning an error
from jbd2_test_worker_start() instead of aborting) avoids the deadlock and
leaks.

[ ... ]

> +	spin_lock(&fx->journal->j_list_lock);
> +	cp_after =3D fx->journal->j_checkpoint_transactions;
> +	spin_unlock(&fx->journal->j_list_lock);
> +	KUNIT_EXPECT_NULL(test, cp_after);

[Severity: Low]
Can KUNIT_EXPECT_NULL(test, cp_after) fail spuriously because T1 has not
reached T_FINISHED yet?

Earlier in test_log_do_checkpoint_locked_buffer_waits_and_retries(), T1 is
committed with jbd2_journal_force_commit() without a subsequent
jbd2_test_wait_commit_idle().  If kjournald2 is preempted between advancing
j_commit_sequence and setting t_state =3D T_FINISHED, the worker removes the
last buffer from T1 while t_state is still T_COMMIT_CALLBACK:

worker (checkpoint)             kjournald2
-------------------             ----------
                                j_commit_sequence =3D T1
                                (preempted before T_FINISHED)
__jbd2_journal_remove_checkpoint()
  t_state !=3D T_FINISHED -> return 0
jbd2_log_do_checkpoint() -> 0
(test joins worker)
cp_after =3D j_checkpoint_transactions  <-- T1 still linked
                                t_state =3D T_FINISHED
                                __jbd2_journal_drop_transaction()

Waiting with jbd2_test_wait_commit_idle() after jbd2_journal_force_commit()
ensures T1 reaches T_FINISHED before checkpointing starts.

> diff --git a/fs/jbd2/commit-test.c b/fs/jbd2/commit-test.c
> index f057dc5292232..305d5861f23c7 100644
> --- a/fs/jbd2/commit-test.c
> +++ b/fs/jbd2/commit-test.c

[ ... ]

> @@ -3477,6 +3517,576 @@ static void test_commit_then_recover_multi_txn_wi=
th_escape_and_revoke(struct kun
>  	KUNIT_EXPECT_EQ(test, fx->journal->j_failed_commit, 0U);
>  }

[ ... ]

> +	/* Mark a folio dirty inside [1, 4) so filemap_fdatawrite_range() runs.=
 */
> +	folio =3D jbd2_test_folio_create(test, inode, 1, 0, 1024, fs_disk->bdev=
);
> +	folio_mark_dirty(folio);
> +	folio_unlock(folio);

[Severity: Medium]
Does this permanently leak the folio and its buffer_heads on every test run?

jbd2_test_data_aops in fs/jbd2/jbd2-test-lib.c sets dirty_folio to
block_dirty_folio (which sets BH_Dirty on every attached buffer_head) and
leaves invalidate_folio NULL, while jbd2_test_data_writepages() never clears
BH_Dirty.  At teardown, jbd2_test_evict_inode() -> truncate_inode_pages_fin=
al()
-> folio_invalidate() becomes a no-op, leaving the buffers BH_Dirty after
folio->mapping is cleared so drop_buffers() can never reclaim them.

The same leak occurs in test_commit_ordered_data_callbacks_refile_and_error=
s()
and test_begin_ordered_truncate_states_and_error(), and five other new tests
leave clean buffers orphaned with dangling b_bdev pointers until reclaim.
Setting .invalidate_folio =3D block_invalidate_folio on jbd2_test_data_aops
fixes both.

> diff --git a/fs/jbd2/transaction-test.c b/fs/jbd2/transaction-test.c
> index 8863ebef6fa2a..e8c2587dc60d0 100644
> --- a/fs/jbd2/transaction-test.c
> +++ b/fs/jbd2/transaction-test.c
> @@ -2601,6 +2606,1894 @@ static void test_tx_refile_buffer_unfile_and_pro=
mote(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
>  }

[ ... ]

> +	jbd2_test_cb_gate_arm(&fx->submit_data_gate);
> +	w =3D jbd2_test_worker_start(test, fx, t_p8_worker_force_commit_fn,
> +				   fx->journal);
> +	KUNIT_EXPECT_TRUE(test,
> +			  jbd2_test_cb_gate_wait_hit(&fx->submit_data_gate,
> +						     2 * HZ));
> +
> +	jh_meta =3D bh2jh(bh_meta);
> +	jh_forget =3D bh2jh(bh_forget);
> +	KUNIT_EXPECT_PTR_EQ(test, jh_meta->b_transaction, t1);
> +	KUNIT_EXPECT_EQ(test, jh_meta->b_jlist, BJ_Metadata);
> +	KUNIT_EXPECT_FALSE(test, buffer_shadow(bh_meta));
> +	KUNIT_EXPECT_PTR_EQ(test, jh_forget->b_transaction, t1);
> +	KUNIT_EXPECT_EQ(test, jh_forget->b_jlist, BJ_Forget);

[Severity: Low]
Can jh_forget->b_transaction dereference NULL if the submit_data_gate wait
times out?

Because jbd2_test_cb_gate_wait_hit() is checked with non-fatal
KUNIT_EXPECT_TRUE(), a timeout after T1 commits leaves bh_forget with its
journal_head detached, turning a test timeout into a kernel oops instead of=
 a
clean KUnit failure.

The same pattern appears in
test_get_create_access_committing_forget_and_metadata() and
test_get_undo_access_committing_forget_forces_frozen_copy(), and in
test_invalidate_folio_partial_and_committing() where a gate timeout allows
jbd2_journal_invalidate_folio() to free f1_bh0/f2_bh0 before buffer_freed()
and bh2jh() read them (use-after-free).  Checking the gate wait result and
buffer_jbd()/folio_buffers() before dereferencing avoids crashing the runne=
r.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D14
