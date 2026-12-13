Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140332;
	b=ezyv3UFE15c6LVz6IAZAAy1Et+6UrRF3jjz4YDadsuHfaK1o9/mKRBkHc6rKe8RnGC3u
	 9GrmsRRJ7RqGcMZVLbugiwK1RrqVchDm8H6u9kYgGMb61biwtR99D7q3dbLqu1b919PQ5
	 1Ll/nzWGLKxuFp7+8/fyonAJ0+5/AbyFGbQNBpqSh+H0e/SQ7WHgjQj3pgz427WzfpBrC
	 Mg+Wp/febf9oRRggPPMaKUj/TxkqWzKBEvoxnQbv/Qkqn0aJwZmlDTZ0qUtUJAkIGQVA1
	 qdhkahA3Hhxvi9ar4Q3df2fOh56S5C56f973ExPvc9r79DXkvb83gNmeoj5hYA2V6sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0WIOOOIXsKbdszRCM0mCt1vy/UZdaewZLmS8eOOc/2k=;
	b=y3fwxuuKycpW1YKU0y1r6U3v+wZalxuuf5zaAR4TUi6GSDMbGCWNn/MojkJDlE4Us9aa
	 kSnqNn9Al6DtBiTuMoW+KMdK6+wsygQhfrJ+D+Bferlrum6YUGqQESHH/kZiHEdpG85uq
	 QXIq4eWHGTh4oBKU+OayK6JfUTmoNWZSVdk4BCApnsDrkxReq4Yn5Hj7sgjhfNx8FLM0/
	 AkdUFnNA3EKrJfIjHTr8QU5mP4K/ghDVI8RwzYQPKWSnq6Ma9gxWpnGX6d/OD58R48wHK
	 YdlYavvoe883GzgYT8s9mcrO4+MDms+flXmVU+ueAQ8JTdKWngy5yEZge+DKMNx720Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD9Rj4f5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419BC606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD9Rj4f5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E57BE1F00936;
	Sun, 13 Dec 2026 05:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140332;
	bh=0WIOOOIXsKbdszRCM0mCt1vy/UZdaewZLmS8eOOc/2k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AD9Rj4f5lAOJ//Rtj69FCRkSOdofq9m/G+WBAiQFo8tNekgAHWUsXNGdoSfWDO84D
	 ZpKvRMpPriMVmMQ1s8Dc/hIUAtWXdOrhbe4hIM42OFCMTrs9TMj523DjHjUO8psEbD
	 DKU7blFwiNM5BBuTzHQJdilsVmQZXu3c3qRHVp85edRNSZxSwpSkP/w+wmP0cnKuIF
	 eTmptfddsb+0hztDfrPiecPeNl85F8KwcXmo+BFUmGjGdkMkB751NxKaBX3e2NTQc2
	 GVZmzf1TaEvpT/LNl1IjCos/YP3izdd3amUGByPwQ4NqD4+R0HjojvWG0FVT5bu/t1
	 VBNGEt3CQVfqQ==
Message-ID: <sashiko-outbox-266318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/15] jbd2: add KUnit tests for fs/jbd2/checkpoint.c
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-10-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-10-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:38:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] jbd2: live j_shrinker races with checkpoint tests causing
  bh2jh() NULL deref
- [Low] jbd2: unconditional suppressed warning count fails under
  CONFIG_BUG=3Dn
- [Low] jbd2: checkpoint_commit_range() races with kjournald2 phase 7
  completion
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] jbd2: premature transaction advancement in
  jbd2_journal_shrink_checkpoint_list() [1]
--

commit bb35fd2709cbf3dc715f882f5ad90f269f2379a3
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: add KUnit tests for fs/jbd2/checkpoint.c

This commit adds KUnit tests in fs/jbd2/checkpoint-test.c covering
single-thread checkpoint list management, shrinking, tail cleanup,
synchronous checkpointing, and space waiting, and exports the required
internal symbols from fs/jbd2/checkpoint.c for jbd2-test.

> diff --git a/fs/jbd2/checkpoint-test.c b/fs/jbd2/checkpoint-test.c
> new file mode 100644
> index 0000000000000..6424d2969aa9f
> --- /dev/null
> +++ b/fs/jbd2/checkpoint-test.c
> @@ -0,0 +1,2443 @@

[ ... ]

> +static void checkpoint_commit_range(struct kunit *test,
> +				    struct jbd2_test_fx *fx,
> +				    u64 start_blk, unsigned int nr_blocks,
> +				    u8 fill_base)
> +{
> +	KUNIT_ASSERT_EQ(test,
> +			checkpoint_dirty_range(fx, start_blk, nr_blocks,
> +					       fill_base),
> +			0);
> +	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
> +}

[Severity: Low]
Can checkpoint_commit_range() return before kjournald2 finishes phase 7 and
sets t_state to T_FINISHED?

test thread                          kjournald2
                                     jbd2_journal_commit_transaction()
                                       t_state =3D T_COMMIT_CALLBACK
                                       WRITE_ONCE(j_commit_sequence, tid)
                                       write_unlock(&j_state_lock)
jbd2_journal_force_commit()
  jbd2_log_wait_commit() returns
test inspects t_state / removes jh   <-- sees T_COMMIT_CALLBACK
                                       j_commit_callback()
                                       t_state =3D T_FINISHED
                                       drop empty transaction

jbd2_log_wait_commit() only waits for j_commit_sequence to advance, so the
test can run while kjournald2 is still in T_COMMIT_CALLBACK.  In that windo=
w,
test_checkpoint_list_order_after_commit() sees T_COMMIT_CALLBACK instead of
T_FINISHED, and __jbd2_journal_remove_checkpoint() on the last buffer retur=
ns
0 instead of 1.

The direct jbd2_journal_force_commit() calls in
test_checkpoint_try_remove_checkpoint_paths() and
test_checkpoint_unmapped_sb_aborts_on_tail_cleanup() have the same window
before an empty transaction is dropped.  Calling jbd2_test_wait_commit_idle=
()
after jbd2_journal_force_commit() avoids this race.

[ ... ]

> +	/* 3. Clean A, then set BH_Lock -> -EBUSY with caller's lock intact. */
> +	err =3D sync_dirty_buffer(bh_a);
> +	if (err) {
> +		brelse(bh_a);
> +		brelse(bh_b);
> +		KUNIT_FAIL_AND_ABORT(test, "sync_dirty_buffer(bh_a) failed: %d",
> +				     err);
> +	}
> +	lock_buffer(bh_a);
> +	spin_lock(&j->j_list_lock);
> +	ret_locked =3D jbd2_journal_try_remove_checkpoint(bh2jh(bh_a));
> +	spin_unlock(&j->j_list_lock);
> +	locked_after_lock =3D buffer_locked(bh_a);
> +	unlock_buffer(bh_a);
> +
> +	KUNIT_EXPECT_EQ(test, ret_locked, -EBUSY);
> +	KUNIT_EXPECT_TRUE(test, locked_after_lock);
> +	KUNIT_EXPECT_EQ(test, percpu_counter_sum(&j->j_checkpoint_jh_count),
> +			(s64)2);
> +
> +	/* 4. Clean unlocked detached non-last buffer A -> 0. */
> +	spin_lock(&j->j_list_lock);
> +	ret_clean_nonlast =3D jbd2_journal_try_remove_checkpoint(bh2jh(bh_a));
> +	cp_after_a =3D j->j_checkpoint_transactions;
> +	spin_unlock(&j->j_list_lock);
> +
> +	KUNIT_EXPECT_EQ(test, ret_clean_nonlast, 0);
> +	KUNIT_EXPECT_NOT_NULL(test, cp_after_a);
> +	KUNIT_EXPECT_FALSE(test, buffer_jbd(bh_a));
> +	KUNIT_EXPECT_EQ(test, percpu_counter_sum(&j->j_checkpoint_jh_count),
> +			(s64)1);
> +
> +	/* 5. Clean unlocked detached last buffer B -> 1, txn dropped. */
> +	spin_lock(&j->j_list_lock);
> +	ret_clean_last =3D jbd2_journal_try_remove_checkpoint(bh2jh(bh_b));

[Severity: Medium]
Can the journal's live VM shrinker detach the journal_head on bh_a or bh_b
before bh2jh() is passed to jbd2_journal_try_remove_checkpoint(), causing a
NULL pointer dereference?

test thread                          reclaim
sync_dirty_buffer(bh_a)
                                     jbd2_journal_shrink_scan()
                                       jbd2_journal_shrink_checkpoint_list()
                                         __jbd2_journal_remove_checkpoint()
                                           __journal_remove_journal_head(bh=
_a)
                                             bh_a->b_private =3D NULL
lock_buffer(bh_a)
spin_lock(&j->j_list_lock)
jbd2_journal_try_remove_checkpoint(bh2jh(bh_a))
  jh2bh(NULL)                        <-- NULL pointer dereference

checkpoint_setup() initializes the journal via journal_init_common(), which
registers journal->j_shrinker on the global shrinker list.  Once bh_a or bh=
_b
is clean, unlocked, and detached from a running transaction, kswapd or dire=
ct
reclaim can run jbd2_journal_shrink_scan() and clear bh->b_private before t=
he
test acquires j_list_lock.

The same asynchronous reclaim can also cause checkpoint_sync_and_remove_blo=
ck()
to return -EINVAL and mutate t_checkpoint_list or j_shrink_transaction duri=
ng
the other clean-buffer tests.

[ ... ]

> +/*
> + * Characterizes JBD2_SHRINK_BUSY_SKIP: every examined buffer (including=
 busy
> + * ones) is charged against *nr_to_scan, and on a single transaction eve=
ry scan
> + * restarts from t_checkpoint_list head, so a busy prefix of K buffers c=
auses
> + * repeated scans with budget <=3D K to free nothing while larger budget=
s skip
> + * past the prefix and free trailing clean buffers.
> + */
> +static void test_checkpoint_shrink_busy_skip_and_prefix(struct kunit *te=
st)

[Severity: High]
This problem wasn't introduced by this patch, but
jbd2_journal_shrink_checkpoint_list() prematurely advances
j_shrink_transaction on early exit [1], and this test codifies the
resulting busy-prefix restart behavior as expected.

When *nr_to_scan reaches zero or need_resched() triggers mid-transaction,
jbd2_journal_shrink_checkpoint_list() sets journal->j_shrink_transaction =3D
next_transaction, abandoning the remaining unscanned buffers in the current
transaction.  On wrap-around, scanning restarts at the head of
t_checkpoint_list, so busy leading buffers repeatedly exhaust the scan budg=
et
and prevent trailing clean buffers from being reclaimed under memory pressu=
re.

Asserting this behavior here rather than marking it with
jbd2_test_known_bug() means fixing the shrinker would break these test
assertions.

[ ... ]

> +	kunit_warning_suppress(test) {
> +		write_lock(&j->j_state_lock);
> +		orig_free =3D j->j_free;
> +		j->j_free =3D 0;
> +		__jbd2_log_wait_for_space(j);
> +		held_write =3D lockdep_is_held_type(&j->j_state_lock, 0);
> +		cp_locked =3D mutex_is_locked(&j->j_checkpoint_mutex);
> +		j->j_free =3D orig_free;
> +		write_unlock(&j->j_state_lock);
> +		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
> +	}

[Severity: Low]
Will KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1) fail when CONFIG_BUG is
disabled?

Neither CONFIG_KUNIT nor CONFIG_JBD2_KUNIT_TESTS depends on CONFIG_BUG.  Wi=
th
CONFIG_BUG=3Dn, WARN_ON(1) compiles to a plain boolean check without calling
__report_bug() or warn_slowpath_fmt(), so the suppressed warning count stays
0.  Guarding this expectation with if (IS_ENABLED(CONFIG_BUG)) allows the
test to pass under CONFIG_BUG=3Dn while still checking the -ENOSPC abort.

[1] https://sashiko.dev/#/bug/linux-fdf7f51b-eb1d-4f4c-9f3b-d00cfb963341

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D9
