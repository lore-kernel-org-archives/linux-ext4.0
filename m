Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254419;
	b=KDDIaKYNzIjwxMuRoy8gHHB8dZDF9gQhgkD0P5BmvBJhCDFeGnLtT9xNxTv4Zy0+q+qp
	 +WFeLXbaLq1poe1GZjKnCXF8aaW2cI4+oKYQZHuYWnh2lhFeQ9f50z13zPdjdJmkp5OOt
	 5IjhU8wGdue/MMysy8QbvdCDHatthrW2CatRAKvYz1O5nefKAJp3Xrfms7tuflZ4pbgF2
	 TtJ7iQTXc0YPY6CqTy/IYwCQsPq6DelpfEsRayemOe3Qk04iON7SZjKwrs+6akp4yl7xi
	 zFzfvL6WP9CkZTY0a04oXZIH5Lof2Qa2DJLNXv1k/aAzeCXAE2zl3lK+eRCqGpmEZdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xamgSTH4zvF1jG40nGQR6LgFYg1brovjraZKWqauHrs=;
	b=wlsAINUX66t6tEugsz7CWTNUjG75d7yUTROrhwqthMYmgnB5qUwdizCpZzDM23VnFUdN
	 LdYM5de9snZJ25pUfmbEZiK6D4htWtwMSWrzIbfReYvv/M3MT3gSmNRre5ut9NC1dxdxg
	 pB6eryczGEcoLHIByV0YQd71XS6pAMQkj02I+QVa4bxCY8pbTp5HGsnXkhBMdmFDW1ZTw
	 onQJpLN52LB7EKfzSDlIbaLC9DnZ20sDQZ/OdP38fOADSbMUA3t7bodeWa7j7jelAx8D8
	 nzOP4cGhEe1soUJurgF83C+5xXgNhMBgrqO5CM4Pmx5P/O/6MH09IE17k9yETcex3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZd4C4Jf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BD9606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZd4C4Jf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2200F1F01564;
	Mon, 14 Dec 2026 13:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254419;
	bh=xamgSTH4zvF1jG40nGQR6LgFYg1brovjraZKWqauHrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eZd4C4JfgVMri+dgSzPf4llqU0X5gBL7TsTAGvJjEgS3mlqrxnqYkxHvsO/bb1Vsu
	 QlxMrjsXU1znqXolNCn0L4NHdAB4CR3nLJoBtZs2xOtIQW73ihEAHjFmnOgoZsRCi5
	 3EksoAnerV47IrW2rWrgEc43LO9+qbbnTyAwHK+34N/0t86foPxoGKwvusdVPv0awp
	 Cx6+eGbIsNtxMlmrD/bZ8l6e1xJfTk2j8xpN1s909og/vQeOWwXQvR5m8nw68dCQQg
	 ZbhUJU0VgCIj5joqwX9SBngkmUSpkmv5nqQjiTCtmWG6wKEPFid28qBqEdBSaOYP7t
	 3ICOf25GmSRQQ==
Message-ID: <sashiko-outbox-268576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] ext4: retry inline data conversion on -EAGAIN
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214130526.1892040-5-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-5-petr.vanek@e2b.dev>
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
Date: Mon, 14 Dec 2026 13:20:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ext4: unbounded -EAGAIN retry loop in
  ext4_convert_inline_data_to_extent()
- [High] ext4: inline data restore races with ext4_page_mkwrite()
--

commit 99bb982b06630966166484f29906d96f2506913e
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

ext4: retry inline data conversion on -EAGAIN

This commit makes ext4_convert_inline_data_to_extent() jump back to its
retry label when ext4_block_write_begin() returns -EAGAIN.

Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index c94bfebdb8779..7a0a18efb753e 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -704,7 +704,8 @@ static int ext4_convert_inline_data_to_extent(struct =
address_space *mapping,
>  		buf =3D NULL;
>  	}
> =20
> -	if (ret =3D=3D -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries=
))
> +	if (ret =3D=3D -EAGAIN ||
> +	    (ret =3D=3D -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retrie=
s)))
>  		goto retry;

[Severity: High]
Can this unbounded retry on -EAGAIN turn into a CPU-spinning livelock?

needed_blocks is computed before the retry label while EXT4_INODE_EXTENTS
is clear, so ext4_block_write_begin() -> ext4_journal_ensure_extent_credits=
()
always needs more credits after ext4_destroy_inline_data_nolock() sets
EXT4_INODE_EXTENTS and calls jbd2_journal_extend().

When t_outstanding_credits sits in that gap below j_max_transaction_buffers,
ext4_journal_start() -> add_transaction_credits() keeps joining the same
T_RUNNING transaction without committing, and jbd2_journal_extend() denies
the extension without starting a commit either.

After the first pass, the dirtied buffers already have b_modified set, so
ext4_journal_stop() returns the credits to the same level and the loop spins
tightly until transaction->t_expires elapses (5 seconds by default, or
longer with commit=3DN), with no retry limit or fatal_signal_pending() chec=
k.

Sizing needed_blocks up front for the post-conversion extent-tree credits
(plus metadata dirtied before ext4_block_write_begin()) would avoid the
extension and let add_transaction_credits() wait for a new transaction.

[Severity: High]
Can the destroy-and-restore cycle on -EAGAIN race with ext4_page_mkwrite()?

ext4_page_mkwrite() runs without inode->i_rwsem, and its unlocked
!ext4_has_inline_data() fast path in ext4_convert_inline_data() assumes
inline-to-extent conversion is monotonic:

CPU0                                 CPU1
ext4_convert_inline_data_to_extent()
  folio_lock(folio 0)
  ext4_destroy_inline_data_nolock()
    /* clears EXT4_INODE_INLINE_DATA */
                                     ext4_page_mkwrite()
                                       ext4_convert_inline_data()
                                         /* !ext4_has_inline_data() -> 0 */
                                       folio_lock(folio 0)  /* blocks */
  ext4_block_write_begin() -> -EAGAIN
  ext4_restore_inline_data()
    /* re-sets EXT4_INODE_INLINE_DATA */
  folio_unlock(folio 0)
                                       ...
                                       ext4_block_page_mkwrite()
                                         _ext4_get_block()
                                           -> -ERANGE  <-- VM_FAULT_SIGBUS

Under nodelalloc or data=3Djournal, _ext4_get_block() sees inline data
restored and returns -ERANGE, which ext4_page_mkwrite() turns into a
spurious VM_FAULT_SIGBUS.

Under delalloc (e.g. via ext4_nonda_switch()), CPU1's block_page_mkwrite()
-> ext4_da_get_block_prep() marks the buffer BH_Mapped | BH_Delay with
b_blocknr =3D ~0, so CPU0's -EAGAIN retry sees buffer_mapped(bh), skips
get_block() after destroying inline data, and leaves block 0 unallocated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214130526.1892=
040-1-petr.vanek@e2b.dev?part=3D4
