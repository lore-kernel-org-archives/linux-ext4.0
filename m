Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140827;
	b=4mRM5ZxLCDqvx6b6eIF3jtKKNJf/FdMCicWd51ouuYq2nkpvcjaroSMwr4Xfy/nMrjZl
	 TXTdB9yku6tP+jLWSkVPnXv1GgI6H6Abg18uEeI2VtZxjRLo1DT/wn0bnolRaFzhdett+
	 wE/6nq1JRYpExPQZUC0JUzKj+52aHyYbCsONAa3SImm+0wJ+QfyGSB6Y3X7u+wPFIaa+K
	 jv9c49B7+9Kl3/YQducO75CmL+pknDoDZld8UIxLr9qleAP4nCQbTFI4U5LzdyxZn0liH
	 EZGVxU4bow0pD8IgJTcAG4lII196Z4JkCXObkZ7qguWngZ81sBqAGD9l2y1d0pBiUjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LA6wdemd0s+TdnZ6YLn+bffBUXG4jbZtBpe/40/fZ/E=;
	b=F2qZcZx21eKE4lHyDSDiNsyUGl9FXv0X24Yyt7DaYxli1PFoELnHHwVeT/fcuXCZzxau
	 THUomNmnaBDnqkZDt23IV5+g7kbjblq1xRAVuoTs9HfZpVMN7L+q23C4dAFACRR6T1UUe
	 O8H8On2dw0J+2PlX0QoPdV/q2l/7MzCgfQMUPITNjZG/aGe9vm9ri8y/Np0cdy7zlXQ64
	 JsKRG9MNIHDB9WSSRvKtf7Yx/0RBzF1U8VzpZbxzPx53XN+sIe2GixFaxFekvUFduiY6e
	 ols9incq95PfdlcwaCfsvR4Y5jF7ph/WWXt9a/gqwyHge3lUZuk6+cEOFZKsUtDgEIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZfJQcLS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC35606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZfJQcLS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6D51F01562;
	Sun, 13 Dec 2026 05:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140827;
	bh=LA6wdemd0s+TdnZ6YLn+bffBUXG4jbZtBpe/40/fZ/E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gZfJQcLSum5ZVjOgRPgcv5LgaAC7+ggOggjalCl1AZCvmdUohCwvd2/jPbcPNuQkX
	 8fC1BGGEsuXTxY2xWD8y4HTwo05rU6dtC8kfhm4J7sgG0kosDRK/hU9uIfjE/9H7hh
	 lm4m/hjZnhSDgPtYk1xBWy8QS4zWvvXnP83bLpnPWBhRKh+5gZe8emJQk04fJnRZjq
	 Y8Uhq3s6lMGBzHpblba6+3QaCnKA94dWjW/aJLN//qTfXZLkMCv9myEaIO+KhTZUxC
	 Uf1U+vKQbUceYhtAYXLMOVzVj5B75hT84d+FtumnihJGjiJ8+cGiL9O741AoGSFE1n
	 +j1N4Rn8gc7Og==
Message-ID: <sashiko-outbox-266326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/15] jbd2: add remaining single-thread KUnit tests for
 fs/jbd2/journal.c
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-14-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-14-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:47:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] jbd2: race in test_get_log_tail_priority_and_wrap() after force
  commit
- [Low] jbd2: unlocked j_flags writes in test_write_superblock_paths()
- [Low] jbd2: unlocked j_flags read after force_commit in journal-test
- [Low] jbd2: unlocked percpu_counter_set() in
  test_shrinker_count_and_scan_objects()
--

commit 74696d205cee256d8e51b1d6ad2cc5292ad58d9a
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: add remaining single-thread KUnit tests for fs/jbd2/journal.c

This commit adds KUnit tests to fs/jbd2/journal-test.c covering the
remaining single-thread paths in fs/jbd2/journal.c and exports the
required internal symbols for jbd2-test.

> diff --git a/fs/jbd2/journal-test.c b/fs/jbd2/journal-test.c
> index e6f17608b1c22..2eee2e5149175 100644
> --- a/fs/jbd2/journal-test.c
> +++ b/fs/jbd2/journal-test.c

[ ... ]

> @@ -1973,6 +1978,2897 @@ static void test_feature_clear_and_reenable_fc(s=
truct kunit *test)

[ ... ]

> +static void test_get_log_tail_priority_and_wrap(struct kunit *test)
> +{

[ ... ]

> +	handle =3D jbd2_journal_start(fx->journal, 1);
> +	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
> +	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
> +	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
> +
> +	KUNIT_EXPECT_EQ(test, jbd2_journal_get_log_tail(fx->journal, &tid, &blk=
),
> +			1);
> +	KUNIT_EXPECT_EQ(test, tid, 0U);
> +	KUNIT_EXPECT_EQ(test, blk, 66UL);
> +
> +	handle =3D jbd2_journal_start(fx->journal, 1);
> +	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
> +	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
> +	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
> +
> +	KUNIT_EXPECT_EQ(test, jbd2_journal_get_log_tail(fx->journal, &tid, &blk=
),
> +			1);
> +	KUNIT_EXPECT_EQ(test, tid, 1U);
> +	KUNIT_EXPECT_EQ(test, blk, 67UL);
> +}

[Severity: Low]
Can jbd2_journal_get_log_tail() race with kjournald2 teardown here and
observe the just-committed empty transaction still linked on
j_checkpoint_transactions?

jbd2_journal_commit_transaction() links commit_transaction onto
j_checkpoint_transactions even when t_checkpoint_list is NULL, publishes
j_commit_sequence, and drops j_state_lock before later dropping the empty
transaction:

test thread                       kjournald2
                                  jbd2_journal_commit_transaction()
                                    link txn onto j_checkpoint_transactions
                                    WRITE_ONCE(j_commit_sequence, t_tid)
                                    write_unlock(&j_state_lock)
jbd2_journal_force_commit()
  jbd2_log_wait_commit() returns
jbd2_journal_get_log_tail()
  sees txn on checkpoint list  <-- stale tid/blk returned
                                    write_lock(&j_state_lock)
                                    __jbd2_journal_drop_transaction()

If the test thread runs in that window, jbd2_journal_get_log_tail()
returns the stale TID and block instead of the expected idle tail,
causing intermittent KUnit failures.  Waiting with wait_for_stats_tid()
or jbd2_test_wait_commit_idle() after both jbd2_journal_force_commit()
calls closes the race.

[ ... ]

> +static void test_mark_journal_empty_fields_and_fc_preservation(struct ku=
nit *test)
> +{

[ ... ]

> +	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x51), 0);
> +	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
> +	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);

[Severity: Low]
Does this unlocked read of fx->journal->j_flags race with kjournald2
finishing commit teardown?

Because jbd2_journal_force_commit() can return as soon as
j_commit_sequence is published, kjournald2 can concurrently clear
JBD2_FULL_COMMIT_ONGOING and JBD2_FAST_COMMIT_ONGOING in j_flags under
j_state_lock, producing a KCSAN data race.  Waiting via
wait_for_stats_tid() / jbd2_test_wait_commit_idle() or reading j_flags
under j_state_lock avoids it.

[ ... ]

> +static void test_write_superblock_paths(struct kunit *test)
> +{

[ ... ]

> +	/* Without JBD2_BARRIER, REQ_FUA | REQ_PREFLUSH are stripped. */
> +	fx->journal->j_flags &=3D ~JBD2_BARRIER;

[ ... ]

> +	/* With JBD2_BARRIER, REQ_PREFLUSH | REQ_FUA are preserved. */
> +	fx->journal->j_flags |=3D JBD2_BARRIER;

[Severity: Low]
Should these updates to fx->journal->j_flags hold j_state_lock?

jbd2_test_load() has already started kjournald2(), which reads
journal->j_flags under write_lock(&journal->j_state_lock) in its main
loop, so these unlocked read-modify-writes cause a KCSAN data race.
Wrapping them in write_lock(&fx->journal->j_state_lock), as
test_trans_will_send_data_barrier_non_committing() does, fixes it.

[ ... ]

> +static void test_shrinker_count_and_scan_objects(struct kunit *test)
> +{

[ ... ]

> +	/* Fold all CPUs' deltas into fbc->count so count_objects is exact on S=
MP. */
> +	percpu_counter_set(&fx->journal->j_checkpoint_jh_count,
> +			   percpu_counter_sum(&fx->journal->j_checkpoint_jh_count));
> +	KUNIT_EXPECT_EQ(test, sh->count_objects(sh, &sc), 3UL);

[ ... ]

> +	percpu_counter_set(&fx->journal->j_checkpoint_jh_count,
> +			   percpu_counter_sum(&fx->journal->j_checkpoint_jh_count));
> +	KUNIT_EXPECT_EQ(test, sh->count_objects(sh, &sc), 0UL);

[Severity: Low]
Can these unlocked percpu_counter_set() calls race with concurrent VM
reclaim updating j_checkpoint_jh_count?

jbd2_journal_init_dev() registers j_shrinker globally, so memory reclaim
can run jbd2_journal_shrink_scan() -> __jbd2_journal_remove_checkpoint()
-> percpu_counter_dec() under j_list_lock.  Because percpu_counter_set()
zeroes remote per-CPU slots without excluding lockless
percpu_counter_add_batch() updates, calling it without j_list_lock causes
a KCSAN data race and can lose a decrement between percpu_counter_sum()
and percpu_counter_set().

Under memory pressure, the exact-count scan_objects() assertions after
sync_blockdev() / sync_fs_block() and cond_resched() here, in
test_get_log_tail_priority_and_wrap(), and in
setup_clean_tail_nonzero_s_start() can also flake if global reclaim scans
j_shrinker first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D13
