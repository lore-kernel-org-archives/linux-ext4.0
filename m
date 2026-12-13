Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140541;
	b=tJQYfYhAfxtq0f++xbWexNUpoEIKXGRsZRSxRIxBPpHgGIMjoB9Y8FV01xkIDmS3o72O
	 39Yh28AxqcZDqzG0kC35tsbyqRkf/HRJnOhLu60mnSgxr3nxyZurXbHolZaiTB0mYO8Kr
	 XRlUe1ttoN7ItNjLAJ/IEQN7/he3c8PeTCnh9Bd0N5BNYmWszBi2tNIKlgsB3lo5/7RYI
	 6ByFCilXQ9hf76A3I/w9hit0DTdRS43typzZx2qg3pn92TONw7KHaTjFfX5P2s1/8cWBQ
	 0FA2nSn7a8Mn0S3GZR5JT+yZB/7k19jc9qGEebr+2AHDuz2I8CUVqA2vHs7Dn2UTkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6+vWPbOnTwzDT1X2YNvR5Swz6TQKJ+3/E8fGvt3ikqs=;
	b=LAA4gGJ52SpCac8sBLomUT1hrwP/zjppi7dO1sGGRvVvL72ZYxfqJPeFy28fsB/4MeHq
	 a5Io2qg1aYqMzOL2LeuD+XO2052iXlLcjNrirYuPWiRTE9a+BtdG/zIffo4mzYMWAwEPA
	 sHPjnerw9N3Ggz/FM4h7XjvqHh2Ot1F+2QBNpFL4TRby/WTlhfb7UlDbD/jWeDNHo7s6l
	 wOeK/ggQP3ct+r1fSCfImKqafIr+zOh+PhK6sQDDQG2MtQ0fZaKSzFZ1zvvstCGbk8NsW
	 ct8Ud3yibZ3iIH9SA71M/yxVmBHMLnmWww2BwtkgDbYeig76/SnVyglowpgzwD8SHhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMaNwndA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1F0606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMaNwndA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3BC91F00936;
	Sun, 13 Dec 2026 05:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140541;
	bh=6+vWPbOnTwzDT1X2YNvR5Swz6TQKJ+3/E8fGvt3ikqs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jMaNwndA/dbEG23wbiC1hwXfVUsQhO/DW0HiYjETVpVNTewwuSWAqmiCYLvWjWWJb
	 egS/iQcy59qZ1GRlayuxx0U3/YQ9Wk48mFm9PrlNb7v8D8BjbBGJtX7oIZCnDV16AU
	 5ReuyTahknhqoAEzIW4EIH99wCPVXlBcveJsvStnLa7tDEHHPTLOylVQxkB3fMAe/g
	 nboPTQ8BYqs2L2Xax9NtrNQghfAjgQJpuKoY4AoE5qWfTOzyDcMJwGXyvLyxdSxUIs
	 bA/eF9uGbftZJyooX++bbxAr2FPQ0L5jc/c6k58rjJ/cUVuDWT/pLjBdzVjt++mmAR
	 495cQHJE7Z8sw==
Message-ID: <sashiko-outbox-266321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/15] jbd2: add KUnit tests for fs/jbd2/transaction.c
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-12-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-12-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:42:20 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] jbd2: unpinned old_txn in
  test_tx_refile_buffer_unfile_and_promote()
- [Medium] jbd2: unlocked bh2jh() in test_tx_forget_checkpoint_only()
  races with shrinker
- [Low] jbd2: transaction-test warning-count expects fail when
  CONFIG_BUG=3Dn
- [Low] jbd2: leak buffer_head refs on partial __getblk() failure in
  transaction-test
- [Low] jbd2: unlocked t_expires write in transaction-test races with
  kjournald2
--

commit dceb43cf158e2a93f1f96672df3126820300dc00
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: add KUnit tests for fs/jbd2/transaction.c

This commit adds the jbd2_transaction_test KUnit suite in
fs/jbd2/transaction-test.c covering single-thread handle lifecycle,
credit/revoke accounting, restart/barrier primitives, buffer access and
triggers, and forget/filing helpers, and exports the required internal
helpers for jbd2-test.

> diff --git a/fs/jbd2/transaction-test.c b/fs/jbd2/transaction-test.c
> new file mode 100644
> index 0000000000000..8863ebef6fa2a
> --- /dev/null
> +++ b/fs/jbd2/transaction-test.c
> @@ -0,0 +1,2652 @@

[ ... ]

> +static void test_tx_start_credit_limits(struct kunit *test)
> +{

[ ... ]

> +	/* 1. nblocks > max_user hits WARN_ON(1) and returns -ENOSPC. */
> +	kunit_warning_suppress(test) {
> +		h =3D jbd2_journal_start(j, max_user + 1);
> +		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
> +	}

[Severity: Low]
Will KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1) fail when CONFIG_BUG=3D=
n?

CONFIG_JBD2_KUNIT_TESTS does not depend on CONFIG_BUG, and when CONFIG_BUG
is disabled, WARN_ON() only evaluates its condition without invoking
warning reporting or incrementing the suppressed warning counter, so the
count stays 0.  The same unguarded expectation appears across eight call
sites in test_tx_start_credit_limits(), test_tx_start_reserved_errors(),
test_tx_restart_failed_detached_stop(),
test_tx_restart_failed_stop_preserves_nofs(), and
test_tx_dirty_metadata_five_einval_cases().

Guarding each expectation with if (IS_ENABLED(CONFIG_BUG)) would avoid
deterministic test failures on CONFIG_BUG=3Dn kernels.

[ ... ]

> +static void test_tx_stop_sync_pf_memalloc_and_expired(struct kunit *test)
> +{

[ ... ]

> +	if (hit)
> +		KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(j, tid), 0);
> +
> +	/*
> +	 * 3. Non-sync handle with expired t_expires <=3D jiffies starts commit
> +	 *    without waiting and leaves t_synchronous_commit =3D=3D 0.
> +	 */
> +	h =3D jbd2_journal_start(j, 1);
> +	KUNIT_ASSERT_FALSE(test, IS_ERR(h));
> +	tid =3D h->h_transaction->t_tid;
> +	h->h_transaction->t_expires =3D jiffies - 1;
> +	jbd2_test_gate_arm(fx->j_disk, JBD2_IO_WRITE, false, 0,
> +			   REQ_PREFLUSH | REQ_FUA);
> +
> +	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);

[Severity: Low]
Can this unlocked write to t_expires race with kjournald2()?

jbd2_log_wait_commit() returns as soon as jbd2_journal_commit_transaction()
updates j_commit_sequence, before kjournald2() finishes post-commit cleanup
and loops back to sleep:

CPU0 (test)                       CPU1 (kjournald2)
-----------                       -----------------
jbd2_log_wait_commit() returns    jbd2_journal_commit_transaction()
jbd2_journal_start()                ...post-commit cleanup...
h->h_transaction->t_expires =3D     write_lock(&j->j_state_lock)
    jiffies - 1;  <-- data race   time_before(jiffies, txn->t_expires)
                                  j->j_commit_request =3D txn->t_tid

In addition to the KCSAN data race, if kjournald2() sees the expired
t_expires before jbd2_journal_stop(h), it starts the commit itself and
bypasses the expired-transaction path in jbd2_journal_stop().  Waiting for
kjournald2 to go idle and taking write_lock(&j->j_state_lock) around the
t_expires update would prevent the race.

[ ... ]

> +static void test_tx_get_write_access_basic_and_fastpath(struct kunit *te=
st)
> +{

[ ... ]

> +	bh1 =3D __getblk(fx->fs_disk->bdev, 10, JBD2_TEST_DEFAULT_BLKSIZE);
> +	bh2 =3D __getblk(fx->fs_disk->bdev, 11, JBD2_TEST_DEFAULT_BLKSIZE);
> +	bh3 =3D __getblk(fx->fs_disk->bdev, 12, JBD2_TEST_DEFAULT_BLKSIZE);
> +	KUNIT_ASSERT_NOT_NULL(test, bh1);
> +	KUNIT_ASSERT_NOT_NULL(test, bh2);
> +	KUNIT_ASSERT_NOT_NULL(test, bh3);

[Severity: Low]
Does this leak buffer_head references if a later __getblk() returns NULL?

If bh2 or bh3 allocation fails, KUNIT_ASSERT_NOT_NULL() aborts the test
without calling brelse() on the buffers already acquired, leaving cached
pages pinned in bd_mapping so fx_verify_no_leaks() fails during teardown.
The same pattern appears in test_tx_get_undo_access(),
test_tx_dirty_metadata_basic_idempotent_and_enospc(),
test_tx_dirty_metadata_five_einval_cases(),
test_tx_forget_unjournaled_and_running(), test_tx_forget_checkpoint_only(),
and test_tx_file_buffer_transitions_and_dirty_flags().

Checking all pointers together and calling brelse() on any non-NULL buffers
before aborting, as test_tx_refile_buffer_unfile_and_promote() does, would
prevent the leak.

[ ... ]

> +static void test_tx_forget_checkpoint_only(struct kunit *test)
> +{

[ ... ]

> +	/* Flush bh_clean to disk so it is checkpoint-only and clean. */
> +	KUNIT_EXPECT_EQ(test, sync_dirty_buffer(bh_clean), 0);
> +	KUNIT_EXPECT_FALSE(test, buffer_dirty(bh_clean));
> +	KUNIT_EXPECT_TRUE(test, buffer_dirty(bh_dirty));

[ ... ]

> +	KUNIT_EXPECT_TRUE(test, buffer_jbd(bh_clean));
> +	if (buffer_jbd(bh_clean)) {
> +		KUNIT_EXPECT_NULL(test, bh2jh(bh_clean)->b_transaction);
> +		KUNIT_EXPECT_NOT_NULL(test, bh2jh(bh_clean)->b_cp_transaction);
> +	}

[Severity: Medium]
Can dereferencing bh2jh(bh_clean) without a lock or jh reference race with
j->j_shrinker and trigger a NULL pointer dereference or use-after-free?

Once sync_dirty_buffer(bh_clean) completes, bh_clean is clean, unlocked,
and has b_transaction =3D=3D NULL with b_jcount =3D=3D 1, so memory reclaim=
 can
evict its checkpoint entry concurrently:

CPU0 (test)                       CPU1 (reclaim)
-----------                       --------------
if (buffer_jbd(bh_clean))         jbd2_journal_shrink_scan()
                                    ...
                                    jbd2_journal_try_remove_checkpoint()
                                      __journal_remove_journal_head()
                                        bh->b_private =3D NULL;
  bh2jh(bh_clean)->b_transaction        clear_buffer_jbd(bh);
    <-- NULL deref / UAF              journal_release_journal_head(jh)

If reclaim completes before jbd2_journal_forget(h, bh_clean), the buffer is
also no longer journaled and the test assertions fail.  The same unlocked
bh2jh() check appears for bh_dirty here and for bh_cp in
test_tx_forget_unjournaled_and_running() if background writeback flushes
them first.

[ ... ]

> +static void test_tx_refile_buffer_unfile_and_promote(struct kunit *test)
> +{

[ ... ]

> +	bh_pin =3D __getblk(fx->fs_disk->bdev, 5, JBD2_TEST_DEFAULT_BLKSIZE);
> +	bh =3D __getblk(fx->fs_disk->bdev, 25, JBD2_TEST_DEFAULT_BLKSIZE);
> +	if (!bh_pin || !bh || !buffer_jbd(bh_pin) ||
> +	    !bh2jh(bh_pin)->b_cp_transaction) {
> +		brelse(bh_pin);
> +		brelse(bh);
> +		KUNIT_FAIL_AND_ABORT(test, "failed to obtain checkpointed txn");
> +	}
> +	old_txn =3D bh2jh(bh_pin)->b_cp_transaction;

[ ... ]

> +	/* 1. b_next_transaction =3D=3D NULL: returns true and unfiles buffer. =
*/
> +	set_buffer_jbddirty(bh);
> +	jbd2_journal_file_buffer(jh, old_txn, BJ_Metadata);

[Severity: Medium]
Can j->j_shrinker free old_txn while
test_tx_refile_buffer_unfile_and_promote() is still using it?

Holding a buffer_head reference on bh_pin does not lock it or attach it to
an active transaction, and fx->fs_disk->bdev is a registered gendisk that
background writeback can flush clean.  Once bh_pin is clean, memory reclaim
can drop the sole checkpoint buffer on old_txn and free it:

CPU0 (test)                     CPU1 (reclaim)
-----------                     --------------
old_txn =3D bh2jh(bh_pin)         /* writeback flushes bh_pin clean */
            ->b_cp_transaction; jbd2_journal_shrink_scan()
                                  ...
                                  jbd2_journal_try_remove_checkpoint()
                                    __jbd2_journal_remove_checkpoint()
                                      __jbd2_journal_drop_transaction()
                                      jbd2_journal_free_transaction(old_txn)
jbd2_journal_file_buffer(
    jh, old_txn, BJ_Metadata);
  <-- use-after-free

If reclaim runs while jh is filed on old_txn,
__jbd2_journal_drop_transaction() trips J_ASSERT(transaction->t_buffers =3D=
=3D
NULL) or J_ASSERT(transaction->t_shadow_list =3D=3D NULL) instead.  Reading
bh2jh(bh_pin)->b_cp_transaction without locking j->j_list_lock or taking a
jh reference can also race with journal_head detachment.

Pinning bh_pin in the running transaction (for example via
jbd2_journal_get_write_access(h, bh_pin)) so
jbd2_journal_try_remove_checkpoint() returns -EBUSY would keep old_txn
alive for the duration of the test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D11
