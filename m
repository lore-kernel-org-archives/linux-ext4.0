Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581535;
	b=Yxfx9s3iW+LRRRKiuqYSixeY/QlgGH2clTrb1i0e5v4/getQoFEnT6lYwgSDBMitKcD3
	 XVVINnoBWoPq84Xg6Qk1RJroWy6E4hpdHsDVHqBc+mAop3eH2AroNTChoi3/vsecnRsrG
	 61yrF+vPwqC9Ps7MJ8eH3xJfbjJKnzlWo54klFPDhQP9C5kXg/7VgZVCeswRtDxVrEuCx
	 L/dhSbhkMmqC9vAA2z6yoER0Yk7gOIPb3u/Pt/mxZr650G8PqC+oATQSg9p20CIGIYbtZ
	 e8zYvv41/GUBuVwEXbhmfA1CkEEkGbrwoWcd6c4PIMF2znPQT5BWYOnk8LjQtohNawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nRucOH7zNl4CbmJV4uZ1fFYyJwXmbE0EWUhR4rkcadk=;
	b=hNyUlmx+hQUWkBnpCSZqf3eKSDVtul3bx2Beiu9lrZPSuhoKfdZAbIaonqKnwZAmS2sX
	 Fp4WRZkB8FI12Pxa5SR/zWoPEcfZpwDXix6FIGMizMrs7O9t8IO5yhVu4muyt0O5dK0Na
	 yFC/4nOuKq1yosWSeeR0pATBZRyWaRNqCakF2TE4EcqEmai6YFpEyx3w4NAxRRvnvbQ1j
	 1glkuyHzEAMkxkoc7EqIvX2jqbn2YJi1TovVbADGOowet3jf0p4C6yfAjJF5irqh2MNQN
	 nipcKXTgu0UtsXGUmDfPjUb1eWnAP6doMhjO76Don+/NvZy/3ZDrRwHu/meUzE69g6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA5pwScO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022FD606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 08:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA5pwScO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE771F000D9;
	Fri, 18 Dec 2026 08:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581534;
	bh=nRucOH7zNl4CbmJV4uZ1fFYyJwXmbE0EWUhR4rkcadk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oA5pwScOyXL7zxaeJaDlJpi26TCNkxALM53SfpDj7DZw5STdrzujSb7L5o19bYYDk
	 s7EZi2d7fJT1GcD8xQa1chZsLftfnfVHLGa2xOzLRN/oIKEItFsOjM1PH/s1DCccPD
	 RZfwt2gdv7VKPY6d26DGxhluqTFKagvZ04b56Oi16tYQ0Dbj2AO8DJdfeFULgfiViG
	 s+nN302m7lDrB1TIEAdlIlMoDsjgsHk96ki99ulqFvTzAXC/A/XeFJYD9v8moOJ6To
	 JWxOD5Eu5Idk9mWAXsGptUixY+NSgr9F7hl8NgaWyhtkbjr+HaVQf+lVqCHuvPaNIh
	 FowL6moBzVX0g==
Message-ID: <sashiko-outbox-276971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] jbd2: replace j_barrier mutex and
 j_barrier_count with j_blocked
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261218080001.2350423-2-sunjunchao@bytedance.com>
References: <20261218080001.2350423-1-sunjunchao@bytedance.com>
 <20261218080001.2350423-2-sunjunchao@bytedance.com>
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
Date: Fri, 18 Dec 2026 08:12:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] jbd2: removing j_barrier mutex drops lockdep tracking for update
  barrier
--

commit 6e89f569f71c39982b300a47de6a88f2605b7261
Author: Julian Sun <sunjunchao@bytedance.com>

jbd2: replace j_barrier mutex and j_barrier_count with j_blocked

This commit removes journal->j_barrier and replaces j_barrier_count with
a boolean j_blocked flag to block new handles and serialize
jbd2_journal_lock_updates() callers.

> diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
> index 85d84d909f785..7548f61d91012 100644
> --- a/fs/jbd2/transaction.c
> +++ b/fs/jbd2/transaction.c

[ ... ]

> @@ -859,10 +859,17 @@ void jbd2_journal_wait_updates(journal_t *journal)
>   */
>  void jbd2_journal_lock_updates(journal_t *journal)
>  {
> +	might_sleep();
>  	jbd2_might_wait_for_commit(journal);
> =20
>  	write_lock(&journal->j_state_lock);
> -	++journal->j_barrier_count;
> +	while (journal->j_blocked) {
> +		write_unlock(&journal->j_state_lock);
> +		wait_event(journal->j_wait_transaction_locked,
> +			   !READ_ONCE(journal->j_blocked));
> +		write_lock(&journal->j_state_lock);
> +	}
> +	WRITE_ONCE(journal->j_blocked, true);
> =20
>  	/* Wait until there are no reserved handles */
>  	if (atomic_read(&journal->j_reserved_credits)) {
> @@ -876,14 +883,6 @@ void jbd2_journal_wait_updates(journal_t *journal)
>  	jbd2_journal_wait_updates(journal);
> =20
>  	write_unlock(&journal->j_state_lock);
> -
> -	/*
> -	 * We have now established a barrier against other normal updates, but
> -	 * we also need to barrier against other jbd2_journal_lock_updates() ca=
lls
> -	 * to make sure that we serialise special journal-locked operations
> -	 * too.
> -	 */
> -	mutex_lock(&journal->j_barrier);
>  }
> =20
>  /**
> @@ -894,13 +893,11 @@ void jbd2_journal_lock_updates(journal_t *journal)
>   *
>   * Should be called without the journal lock held.
>   */
> -void jbd2_journal_unlock_updates (journal_t *journal)
> +void jbd2_journal_unlock_updates(journal_t *journal)
>  {
> -	J_ASSERT(journal->j_barrier_count !=3D 0);
> -
> -	mutex_unlock(&journal->j_barrier);
>  	write_lock(&journal->j_state_lock);
> -	--journal->j_barrier_count;
> +	J_ASSERT(journal->j_blocked);
> +	WRITE_ONCE(journal->j_blocked, false);
>  	write_unlock(&journal->j_state_lock);
>  	wake_up_all(&journal->j_wait_transaction_locked);
>  }

[Severity: Low]
Does removing journal->j_barrier drop lockdep tracking across the journal
update barrier?

Previously, holding journal->j_barrier until jbd2_journal_unlock_updates()
let lockdep check ordering between outer locks (such as sb->s_umount in
ext4_freeze()) and inner locks (such as journal->j_checkpoint_mutex in
jbd2_journal_flush()), as well as recursive calls and non-owner unlocks.

With j_blocked, jbd2_might_wait_for_commit() only acquires and releases
j_trans_commit_map at entry, and J_ASSERT(journal->j_blocked) only checks
that some task holds the barrier, so ABBA deadlocks or mismatched unlocks
will go undetected.

Adding a lockdep_map (similar to j_trans_commit_map) acquired in
jbd2_journal_lock_updates() and released in jbd2_journal_unlock_updates()
would preserve this coverage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218080001.2350=
423-1-sunjunchao@bytedance.com?part=3D1
