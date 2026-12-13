Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140258;
	b=hrgLEi0X6F08SxSAWMYVbU9VOF1ymjRG1VxLsjReA3F8e3erTheQ2f36lgSqDL9uxtbu
	 1prbfGC7qqvdtPaNM6xiaA/DrLKDpdl1aGIVNksWodyaa1OL1ZXU5LalDI9sL8nOTB+Rp
	 BbscIcIpN+SPkhucw3Nr7jZBo/XFBk/7Xg4Rk5aXj1GqiA+CMVxUGPbnNOqUXp9o9PjBb
	 zom6cyy10K9JcEpOW68JRCEzg/pqVeYAzm3FfVaJU5ePf/aM33GI+2Z10IvJSJOgtvS9e
	 VgY25OVEYKyp+l1RrUvZ381+Ff3UcqbAtCaR0YdovHDiXKBF9aZmKwau7or67FnSVnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PI9FNT3hgjJ/z18bKs3auhjuGmNXbg542t/Mqwl6Lq4=;
	b=DKrJJgJHXl1wKSLY1aNQCYZoWgCQd15ecBiJ2eW9VN0KvBOriLp3ORkvCO/zpiV/Ynn6
	 hifKqjM9ZLyuw90EKyNUs3z7zrDkwZ3AG8/vvA7j0F1SA5yrtzpkVtu0slxyxjWiUgYqs
	 U+J8nP37IavWggnqZJB68InSqjW4fQIoExL0cmktKkLfr9F9uKCJ86pz9oKbHOkmZ/Gg+
	 Wpdob4XnhlqRJhayIAyBqi5Xjg+4muN7kwo+PxnCXvDfbY/OKzkksDbo6z6sJQY7jtcDi
	 iTHEUiPlRnMfJFzzGZ92QxhEDAZLgtqHSnY2h8paLjdqE6ay8V4K2APiNNJ71zfRHLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfNxpcyu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67591606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfNxpcyu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1B591F00936;
	Sun, 13 Dec 2026 05:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140258;
	bh=PI9FNT3hgjJ/z18bKs3auhjuGmNXbg542t/Mqwl6Lq4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JfNxpcyuFDi0Jnh3QnZR6xTzTEZsqJCmbwGmek7KA2i+OK4eFLZ0myqthtURlKhKh
	 E2qv6TBDyQLcyjs4g8l1Bxzf/qnQChHrXmAa5ebKx5m6vpuiZpQR7iYN2N2dcjcrCY
	 jHkRIABvs4EEc/+PEjT3NrHHd3fip5swpRh8WMFY/6cofT23TYCIDtV4wE1o4B4iUH
	 IdoeRg9x5akszl657kQjB6I/3yOVTYzOLU4XHCwgwFJdcIQSiVvK6dj7d7x1Fhdnc3
	 TtVyjCW3uVbewCtGZmwhPvidmEtmDPV8kEiL/Z0ub94R0qF93km8Q0NRdDqDZsAfzR
	 mZoMWIhFhHEnQ==
Message-ID: <sashiko-outbox-266317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/15] jbd2: add KUnit tests for fs/jbd2/journal.c core
 and jbd2.h helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-8-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-8-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:37:37 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] jbd2: use-after-free in restore_abort_action() after
  jbd2_test_close()
- [Low] jbd2: test_destroy_after_short_reset_with_fs_err() expects 0
  instead of -EIO
- [Low] jbd2: test_max_txn_bufs_ignores_s_first() hits WARN_ON(1) via
  KUNIT_EXPECT_LE
- [Low] jbd2: test_feature_clear_and_reenable_fc() hits WARN_ON via
  KUNIT_EXPECT_NULL
--

commit e6abaeb931c850511ab0c91859630d71bb2fd6c9
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: add KUnit tests for fs/jbd2/journal.c core and jbd2.h helpers

This commit adds KUnit tests in fs/jbd2/journal-test.c covering inline
helpers in include/linux/jbd2.h and superblock validation, geometry,
transaction limits, and feature handling in fs/jbd2/journal.c.  It also
exports journal_tag_bytes() when CONFIG_JBD2_KUNIT_TESTS is enabled.

> diff --git a/fs/jbd2/journal-test.c b/fs/jbd2/journal-test.c
> index 326a87db86d12..e6f17608b1c22 100644
> --- a/fs/jbd2/journal-test.c
> +++ b/fs/jbd2/journal-test.c
> @@ -662,6 +662,1317 @@ static void test_fc_enable_after_cycle_record_sb_e=
rr(struct kunit *test)

[ ... ]

> +static void restore_abort_action(void *arg)
> +{
> +	journal_t *j =3D arg;
> +
> +	if (j && !j->j_sb_buffer)
> +		j->j_flags |=3D JBD2_ABORT;
> +}

[ ... ]

> +static void test_destroy_after_short_reset_with_fs_err(struct kunit *tes=
t)
> +{

[ ... ]

> +	KUNIT_ASSERT_EQ(test,
> +			kunit_add_action_or_reset(test, restore_abort_action,
> +						  fx->journal),
> +			0);

[Severity: Medium]
Can restore_abort_action() dereference a freed journal_t pointer during
KUnit teardown?

Once the underlying bug is fixed and this test reaches jbd2_test_close(fx),
jbd2_journal_destroy() frees fx->journal while restore_abort_action()
remains registered with the raw journal_t pointer.  On test exit, KUnit
invokes restore_abort_action(), causing a use-after-free read of
j->j_sb_buffer and potentially a use-after-free write to j->j_flags.

Passing fx to restore_abort_action() and checking fx->journal_alive &&
fx->journal, or calling kunit_remove_action() before jbd2_test_close(),
would avoid this.

> +
> +	KUNIT_EXPECT_EQ(test, jbd2_test_load(fx), -EINVAL);
> +	/*
> +	 * Assert the precondition before calling destroy so running with
> +	 * run_known_bugs=3D1 fails cleanly rather than panicking the kernel.
> +	 */
> +	KUNIT_ASSERT_TRUE(test,
> +			  fx->journal->j_sb_buffer !=3D NULL ||
> +			  is_journal_aborted(fx->journal));
> +	mapping_set_error(disk->bdev->bd_mapping, -EIO);
> +	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), 0);
> +}

[Severity: Low]
Will jbd2_test_close(fx) return -EIO rather than 0 when j_sb_buffer is
preserved?

The assertion above allows a fix that keeps j_sb_buffer non-NULL.  In
jbd2_journal_destroy(), if the journal is not yet aborted,
jbd2_check_fs_dev_write_error() observes the injected -EIO and aborts it,
and then whenever j_sb_buffer is non-NULL and the journal is aborted,
jbd2_journal_destroy() returns -EIO.  Any fix that preserves j_sb_buffer
will therefore fail this expectation.

[ ... ]

> +static void test_max_txn_bufs_ignores_s_first(struct kunit *test)
> +{

[ ... ]

> +	KUNIT_EXPECT_LE(test, (unsigned long)fx->journal->j_max_transaction_buf=
fers,
> +			fx->journal->j_free);
> +
> +	h =3D jbd2_journal_start(fx->journal, 1);

[Severity: Low]
Should this use KUNIT_ASSERT_LE instead of KUNIT_EXPECT_LE?

With run_known_bugs=3D1 on an unfixed kernel, j_max_transaction_buffers
exceeds j_free, so continuing into jbd2_journal_start() ->
add_transaction_credits() -> __jbd2_log_wait_for_space() hits WARN_ON(1)
and panics kernels booted with panic_on_warn=3D1.

[ ... ]

> +static void test_feature_clear_and_reenable_fc(struct kunit *test)
> +{

[ ... ]

> +	jbd2_journal_clear_features(fx->journal, 0, 0,
> +				    JBD2_FEATURE_INCOMPAT_FAST_COMMIT);
> +	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 2048UL);
> +	KUNIT_EXPECT_NULL(test, fx->journal->j_fc_wbuf);
> +
> +	KUNIT_EXPECT_EQ(test,
> +			jbd2_journal_set_features(fx->journal, 0, 0,
> +						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
> +			1);

[Severity: Low]
Should this use KUNIT_ASSERT_NULL instead of KUNIT_EXPECT_NULL?

With run_known_bugs=3D1 on an unfixed kernel, j_fc_wbuf is still non-NULL
after clearing FAST_COMMIT.  Continuing into jbd2_journal_set_features()
-> jbd2_journal_initialize_fast_commit() triggers
WARN_ON(journal->j_fc_wbuf !=3D NULL), which panics under panic_on_warn=3D1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D7
