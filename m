Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140520;
	b=ggdN6dt0fB3I+LXu9B/G/hOW+ZiCTJ3nByYkzxl8KuWHJAZrkDiaOab7vSgeJKzNKUV6
	 I+0wFQQMgrGysXD+b6Z+3lR/Zj21fKmjRbNFdMDNxA8fUA1XdY96CDW5cI6mSzcaQ4Y5h
	 soC78h2a3wE3LV3k23ThLseqmO8Q4N7E45A7Ji1CD7SaTybU11Og8TfieRqiv4h7Tl2DF
	 fl4h+GRgd3rW36YVwIT6B2kUj5kWX3Pn2KgkZNNZuHG6drYaoQH2u6az1iq0gB5pbt710
	 i/G8O6bbm5JhVBq+hDBVuVQN+qfk46FtWXvVYjyfLMLDGQGaYEJzrX58AC8ujGQvX4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xm4KsQlZ/S9wMfnUBnB2+NXIaX/DZm/+1IkNhLiAqIw=;
	b=APk6jL2d5UJcUJqo+foUJllJFpz43KlQy2Uyywl7KCloNSCFJ1/efs91wHYsy0xvCcpV
	 Vy2lTmyWoGCoR9Jz4B/wAEppqmT6axY/HHfKqpUm9wbV34f0L9G7xmx/tWW9yQiNPHIMz
	 yvIK7KVGm8RGvUzI1ef/YKM4/eywMOQQaoDi/xrR6RKGmjBL+cZ5XUK69PVSaEguL2pLd
	 dCtjSOp+6XD8yejKJ6e2qXb6x6UOnCXCQFtZn9fDxBSa6WAsc+Ip218kfQUj8ailOoUcF
	 2mHcTZaYKmP469jZ81hci/4B6FlX5Dbc4Kh6X/72DkRGl/XRHpBi4Mkicu4dHF4hVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2z1P9D2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F84606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2z1P9D2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CC41F00936;
	Sun, 13 Dec 2026 05:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140520;
	bh=xm4KsQlZ/S9wMfnUBnB2+NXIaX/DZm/+1IkNhLiAqIw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=S2z1P9D2s2y1YKXbNp6DyCJBYBHwoR2Eehp583FtiivO70Gu0OufnihOOipGY4BLn
	 YOaJEgEQMms6ORjfCcqxn0ZSxyO+PZWxkW7gI1did4MFgB6EpWdD8Ih/reOmzdOkju
	 MTbNZ2PSQO1wsKeI676sQ3chlZCToID0Hc+c/4lcfc5gcFWiaLZJTnYeagrINwbiAK
	 ZuaFVKEjdODWKWDzbJq+UNLpCFBBGF6+ydwg1elD9tHeRSTFM/JEXnLQuNGbY0R/UN
	 Buh3STQmZmdu2Z0YdCRD9emv6vgURJy5pSFMb/UYNNLA9+OPU1SdotWnOH8gB01SDa
	 cjPBfQD7LREMw==
Message-ID: <sashiko-outbox-266320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/15] jbd2: add KUnit tests for fs/jbd2/revoke.c
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-9-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-9-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:41:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] jbd2: bh->b_count checks in revoke-test.c race with per-CPU
  bh_lrus
- [Low] jbd2: uninitialized err read after kunit_warning_suppress() in
  revoke-test.c
--

commit 3763205904026a48e6fe6fcf69b57f8ef98632c8
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: add KUnit tests for fs/jbd2/revoke.c

This commit adds a KUnit test suite for fs/jbd2/revoke.c in
fs/jbd2/revoke-test.c and exports the required internal revoke helpers
for jbd2-test from fs/jbd2/journal.c.

> diff --git a/fs/jbd2/revoke-test.c b/fs/jbd2/revoke-test.c
> new file mode 100644
> index 0000000000000..392b60422dc61
> --- /dev/null
> +++ b/fs/jbd2/revoke-test.c
> @@ -0,0 +1,2187 @@

[ ... ]

> +static void test_revoke_active_with_null_bh(struct kunit *test)
> +{

[ ... ]

> +	cnt_before =3D atomic_read(&bh->b_count);
> +	err =3D jbd2_journal_revoke(handle, 12ULL, NULL);
> +	KUNIT_EXPECT_EQ(test, err, 0);
> +	KUNIT_EXPECT_TRUE(test, buffer_revoked(bh));
> +	KUNIT_EXPECT_TRUE(test, buffer_revokevalid(bh));
> +	/* Implicitly found bh is __brelse'd without calling forget. */
> +	KUNIT_EXPECT_TRUE(test, buffer_jbd(bh));
> +	KUNIT_EXPECT_TRUE(test, buffer_jbddirty(bh));
> +	KUNIT_EXPECT_EQ(test, atomic_read(&bh->b_count), cnt_before);

[Severity: Medium]
Can these raw bh->b_count checks race with per-CPU bh_lrus?

__getblk() installs bh into the current CPU's bh_lrus, taking a b_count
reference.  When the test thread migrates to another CPU during a sleeping
jbd2 call, __find_get_block_nonatomic() inside jbd2_journal_revoke() misses
the new CPU's LRU and calls bh_lru_install(bh), bumping b_count by 1:

CPU0                              CPU1
__getblk() -> bh_lru_install(bh)
  (b_count +1 in CPU0 bh_lrus)
cnt_before =3D atomic_read(&bh->b_count)
<thread migrates to CPU1>
                                  jbd2_journal_revoke(handle, 12ULL, NULL)
                                    __find_get_block_nonatomic()
                                      bh_lru_install(bh)  <-- b_count +1
                                  atomic_read(&bh->b_count) !=3D cnt_before

Concurrent block I/O on the original CPU can also evict bh from bh_lrus
between snapshots and drop b_count by 1.  The same snapshot pattern
appears in test_clear_buffer_revoked_flags() and
test_revoke_active_with_explicit_bh() (under CONFIG_JBD2_DEBUG=3Dy).

It also affects the five tests that guard a compensating brelse() with
exact b_count equality (test_revoke_exhausted_credits_*(),
test_revoke_already_revoked_*(), and
test_revoke_aborted_handle_fails_erofs_and_drops_bh_ref()).

In those five tests, an LRU install or eviction breaks the equality check,
either skipping brelse() so teardown fails fx_verify_no_leaks() or causing
a double brelse() once the underlying jbd2_journal_revoke() leak is fixed.
Calling invalidate_bh_lrus() before each snapshot avoids per-CPU LRU noise.

[ ... ]

> +static void test_revoke_exhausted_credits_fails_eio(struct kunit *test)
> +{
> +	struct jbd2_test_fx *fx;
> +	struct buffer_head *bh_null, *bh_explicit;
> +	handle_t *handle;
> +	tid_t tid;
> +	int cnt_null, cnt_explicit, err;

[ ... ]

> +	/* Exhausted credits with bh_in =3D=3D NULL (cached buffer found). */
> +	cnt_null =3D atomic_read(&bh_null->b_count);
> +	kunit_warning_suppress(test) {
> +		err =3D jbd2_journal_revoke(handle, 15ULL, NULL);
> +	}
> +	KUNIT_EXPECT_EQ(test, err, -EIO);

[ ... ]

> +	/* Exhausted credits with explicit bh_in. */
> +	get_bh(bh_explicit);
> +	cnt_explicit =3D atomic_read(&bh_explicit->b_count);
> +	kunit_warning_suppress(test) {
> +		err =3D jbd2_journal_revoke(handle, 16ULL, bh_explicit);
> +	}
> +	KUNIT_EXPECT_EQ(test, err, -EIO);

[Severity: Low]
Is err read uninitialized here if kunit_start_suppress_warning() fails?

kunit_warning_suppress() expands to a for loop whose body is skipped when
kunit_start_suppress_warning() returns NULL after a non-aborting
KUNIT_FAIL().  KUNIT_EXPECT_EQ(test, err, -EIO) then reads uninitialized
err (and may warn with -Wmaybe-uninitialized).

In the second block above, a skipped call also leaves err holding stale
-EIO from the first call.  test_revoke_exhausted_credits_drops_bh_ref()
and test_revoke_already_revoked_drops_bh_ref() have the same pattern;
setting err =3D 0 before each kunit_warning_suppress() block avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D8
