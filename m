Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140843;
	b=3fIkN+98tgefrjTj5GDvixDYamA1b6EeKcKI6KuiXN0GN2CVHTgJYkNq+U7uLd8xkOvf
	 7uX++RgFMoz7A1TA1SWg6AaPgXXKP9h/HnQmGy0xTBDdunPFuusgIykuPyRZhgGb1RmVx
	 fhLPexOLOexKwQnAQWjsSL8WwUbnSwS+WocbLpE7OQ60mTWzWStMGMQQcdTVWEEpw5q8P
	 nNFFZpCYd+K3OXDqLZXmTFOCFequipswqheeq5r2snEtYzU4xSOf13F3OVemnaJb+/FgE
	 DrhL8i8AHaCet55qpHFpTloLCSdskjdxzYWbpfOXtMW49ohgMhmJvofn0vt+N91RXjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S0jbMTaZvYmfnrCipl6/UEJTnOScaHajlBgLFygIX9g=;
	b=qdpxNIgGsabiVqdDgsQK9ex72Sc/KE8NHFX6Ryc2pJzK3wQMVtKWXhATihuHvPyHSzVD
	 VdrXqCRNkCRvPaj7uu1cnnN11LcIv648Q4iZPITQZTjnWFaur66XjYTyszla1rjvmjX1E
	 g3SXdkgjib0G8BilofvHKfEp8Kx7nN3HihdbdbkJkNXZGI0s/QYHhDhToXuR57myOJSZD
	 wLsQ1rmIweu4RJ8PxXel2APrHBbAg+X3LGMEauEjlsa5HuvQy8/RUGMYo3w5RIPKUkhlK
	 mmeLFYZClx26ZwHMkUqVf9owOK7BSrpIygC4kO7lYiLim500W1hE7NwNbsAKlVY6rHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZzBXFcJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E572A606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZzBXFcJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADEBB1F01562;
	Sun, 13 Dec 2026 05:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140842;
	bh=S0jbMTaZvYmfnrCipl6/UEJTnOScaHajlBgLFygIX9g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oZzBXFcJcoPeIl1DXTgffFIHlGmrX3Y6wgmluR1zu+W7XMDG2EF9Tv/marudjn+lP
	 0FIKGanT6G5B25Wva8w88JMSq5NVFpgo/lW+hOKmw1/YZnWCi0PEbdnWBRhiUehijd
	 rmP8fu1yh0lnr7+oDe1bAl+sxVMHbKnM31Dd184CUjppF2ZzArhD77WyGbR/ixz/76
	 jHSR6DT6dLBRT6SOLb1MNKd6le1rv0eBXGo1c7qk0WeEnvbNNORgfXkPtRQgp5Z51W
	 OfQldwJcwbjDe8T7i8vzZBXbx0hU2qA2ENMdqopt5py6d8r05QG7LgZg+nkvVzdGR2
	 3raeZl8Oeriog==
Message-ID: <sashiko-outbox-266327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/15] jbd2: add KUnit tests for fs/jbd2/commit.c
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-13-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-13-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:47:22 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] jbd2: commit-test b_frozen_data rotation test contradicts
  known-bug test
- [Medium] jbd2: race overwriting j_private and callbacks before warm-up
  commit idle
- [Low] jbd2: unlocked read of b_cp_transaction in commit-test
- [Low] jbd2: unlocked read of j_flags racing with kjournald2 in
  commit-test
- [Low] jbd2: TOCTOU race between buffer_jbd() and
  jbd2_journal_set_triggers()
--

commit 58429f07c730aa9656da4f91fbddfa2d784acd08
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: add KUnit tests for fs/jbd2/commit.c

This commit adds the jbd2_commit_test KUnit suite in fs/jbd2/commit-test.c
and wires it into fs/jbd2/Makefile to test commit formatting, barrier
ordering, phase transitions, error handling, and commit-then-recover
integration.

> diff --git a/fs/jbd2/commit-test.c b/fs/jbd2/commit-test.c
> new file mode 100644
> index 0000000000000..f057dc5292232
> --- /dev/null
> +++ b/fs/jbd2/commit-test.c

[ ... ]

> +	if (bh_trig) {
> +		if (buffer_jbd(bh_trig))
> +			jbd2_journal_set_triggers(bh_trig, NULL);
> +		brelse(bh_trig);
> +	}

[Severity: Low]
Can this hit WARN_ON_ONCE(!jh) in jbd2_journal_set_triggers()?

After commit, bh_trig is pinned only by the checkpoint list.  Because
fx->fs_disk is a live gendisk, background writeback followed by
jbd2_journal_shrink_scan() can remove the checkpoint and detach the
journal_head between buffer_jbd(bh_trig) and jbd2_journal_set_triggers().

Grabbing jh with jbd2_journal_grab_journal_head() and clearing
jh->b_triggers when non-NULL avoids the TOCTOU window.  The same pattern
appears for bh_esc in test_commit_frozen_and_committed_data_rotation().

[ ... ]

> +	jbd2_test_io_log_reset(fx->j_disk);
> +	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x44), 0);
> +	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
> +
> +	/* JBD2_FLUSHED cleared, superblock updated first before log writes. */
> +	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);

[Severity: Low]
Does this read of fx->journal->j_flags race with kjournald2 clearing
JBD2_FULL_COMMIT_ONGOING?

jbd2_journal_force_commit() returns as soon as j_commit_sequence advances,
before kjournald2 finishes jbd2_journal_commit_transaction() and updates
journal->j_flags under write_lock(&journal->j_state_lock).  Under KCSAN
this plain unlocked load races with those stores; reading j_flags under
j_state_lock or after jbd2_test_wait_commit_idle() avoids the data race.

[ ... ]

> +			spin_lock(&jh->b_state_lock);
> +			tx =3D jh->b_transaction;
> +			committed =3D jh->b_committed_data;
> +			jlist =3D jh->b_jlist;
> +			cp_tx =3D jh->b_cp_transaction;
> +			spin_unlock(&jh->b_state_lock);

[Severity: Low]
Should fx->journal->j_list_lock be held when reading jh->b_cp_transaction?

b_cp_transaction is protected by journal->j_list_lock, and the checkpoint
shrinker (__jbd2_journal_remove_checkpoint()) clears it holding only
j_list_lock, not jh->b_state_lock.  Nesting spin_lock(&fx->journal->j_list_=
lock)
inside b_state_lock, as in test_commit_checkpoint_dirty_and_clean_release(),
avoids a KCSAN data race.

[ ... ]

> +	/* Attach frozen copy + frozen triggers to bh_rot to test rotation. */
> +	frozen =3D kmalloc(1024, GFP_KERNEL);
> +	KUNIT_EXPECT_NOT_NULL(test, frozen);
> +	if (!err && !stop_err && frozen) {
> +		memset(frozen, 0x44, 1024);
> +		jh =3D jbd2_journal_grab_journal_head(bh_rot);
> +		KUNIT_EXPECT_NOT_NULL(test, jh);
> +		if (jh) {
> +			spin_lock(&jh->b_state_lock);
> +			jh->b_frozen_data =3D frozen;
> +			jh->b_frozen_triggers =3D trig;
> +			spin_unlock(&jh->b_state_lock);
> +			jbd2_journal_put_journal_head(jh);
> +			frozen =3D NULL;
> +		}
> +	}

[ ... ]

> +			KUNIT_EXPECT_NULL(test, f_data);
> +			KUNIT_EXPECT_NULL(test, f_trig);
> +			KUNIT_EXPECT_NOT_NULL(test, c_data);
> +		}
> +		KUNIT_EXPECT_EQ(test, committed_byte, (u8)0x44);

[Severity: Medium]
Does test_commit_frozen_and_committed_data_rotation() contradict
test_commit_undo_escaped_magic_no_stale_committed_data()?

Here bh_rot gets b_frozen_data attached manually while b_next_transaction
is NULL, and after commit the test asserts that b_committed_data is
non-NULL and rotated to 0x44.  Immediately below, the known-bug test
asserts the opposite contract: when b_next_transaction is NULL,
b_committed_data must be NULL after commit.

In production, do_get_write_access() only allocates copy-out b_frozen_data
when setting b_next_transaction, so fixing commit.c to rotate b_frozen_data
only when b_next_transaction is non-NULL will break this test.  Attaching a
real concurrent next transaction via the fixture pause gate would test
rotation in a valid state.

[ ... ]

> +	/* Warm-up commit (TID 2) clears JBD2_FLUSHED and advances head to 68. =
*/
> +	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 1, 0x01), 0);
> +	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
> +	KUNIT_ASSERT_EQ(test, fx->journal->j_head, 68UL);

[ ... ]

> +	orig_priv =3D fx->journal->j_private;
> +	orig_commit_cb =3D fx->journal->j_commit_callback;
> +	fx->journal->j_private =3D cb_rec;
> +	fx->journal->j_commit_callback =3D record_commit_cb;
> +	fx->journal->j_fc_cleanup_callback =3D record_fc_cleanup_cb;

[Severity: Medium]
Can overwriting j_private and the commit callbacks here race with
kjournald2 still finishing the warm-up commit?

jbd2_journal_force_commit() returns as soon as j_commit_sequence advances
in jbd2_journal_commit_transaction(), before j_commit_callback and
j_fc_cleanup_callback run:

test thread                        kjournald2 (warm-up TID 2)
jbd2_journal_force_commit()
                                     j_commit_sequence =3D 2
  (returns)                          write_unlock(&j_state_lock)
...
j_private =3D cb_rec
                                     jbd2_test_default_commit_cb()
                                       fx =3D journal->j_private
                                       cb_gate_maybe_pause(&fx->...)
                                         <-- out-of-bounds lock access

Because jbd2_test_default_commit_cb() casts j_private to struct
jbd2_test_fx *, replacing j_private with cb_rec before the warm-up
callback runs causes out-of-bounds memory corruption.  If kjournald2
instead sees the new callbacks, cb_rec counts TID 2 as well and fails the
callback count assertions.

Waiting for jbd2_test_wait_commit_idle() right after the warm-up commit
closes this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D12
