Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929105;
	b=J+brBUylzK16s/Uxc7qntBML/YYy+bEcUvm+JiPuT9aQkN89yw7fAY7M/0QVLpKHBfSL
	 zRwmTV4cpZ0R3TS8np69CrHDMgCRjrZFXcjE67tAEUbyWKL3KtjytWNgU8+/1+0B2DcKE
	 vbV30s0+7780IOrhnKOYQm/biZJLGA0d/YmeZEZ4GB83dgdXiOFWz6C2K5icOZNIuE32B
	 99TJ0PNNEW9X1w3KYwAHh4R1ifabl54X4k/Z5ph0t3CgmhYYCLjVSOWo7EnCVDnv5CrhV
	 qATPXSaXKunQOKX4ZmAy8U3athqTs7BTzDdAbV5sy8L/p3TVs2t2Z2IWczXGkJPMkoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=53/ahFimlsHqgG+QxgV/2kb+zPErxUFLFmrj+B8LIpM=;
	b=dY18QuCFjfg4fGSRrPLgeSZ6oDyKNIhchwH09L+LgvbYUZUoTO3vOUgf7cvNB/3u2tXo
	 xiUTNI4PcdWnuzonG5q6bHYPtyCFaCRm2ZXvvcxcdvyoqueRCfEq0z3f+wgvKmof6M3js
	 yVxIqTgzpkVaweVYr/R1CwA+MSjGl9sl5EDI0rgLGqDQKpZcnENjOxjK+coSE560hdpgJ
	 Um5oUXq0CYyV9Gx2jCz/0O9vhQk3AtnQU9EHaAYiLVEmEbFjZS6MW50JEV0ryy/wkfQvl
	 rGe4LPWv+0MYek4fl2Lb/81CTlcsukyBBWU0rZ4p/A2kk0Tki0X2iF4rn/1l/EiM8hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEBQs3TI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E1F606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEBQs3TI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4AD1F000D9;
	Tue, 22 Dec 2026 08:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929105;
	bh=53/ahFimlsHqgG+QxgV/2kb+zPErxUFLFmrj+B8LIpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PEBQs3TIeM6R3l9Kz2nwvnySJ/fQONe2RYMJCpIxoM8Qh57oH+jwXMLWvLuKTAMdO
	 nOn6igB8U68rDS0o7Cpx17Ulc9Bh03KvH64FXLDuRZZOT9sBjZ2q/OxRJ20H0/EOth
	 +tzts+3QHe22GNmGGPhho8IeXKuQRgzE+k9WimzxjU2CZNC0NMOLXgxq86orv0iMKO
	 0kD6QXAgpVk57+uVH8WehSjAtKzawHUl+eFZkpOqxfNLyRAWZ07w1+Pe2DectcoEHT
	 m9H5kQ548E9c0O44mmR2zSF607cFgGppSYhicnrT9UQGzlwL38DWYpEUGYgYZK3U4e
	 EKX3f6fkSHQAQ==
Message-ID: <sashiko-outbox-284015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/8] ext4: retry inline data conversion on -EAGAIN
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222082857.734341-5-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
 <20261222082857.734341-5-petr.vanek@e2b.dev>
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
Date: Tue, 22 Dec 2026 08:45:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ext4: unbounded -EAGAIN retry livelock in
  ext4_convert_inline_data_to_extent()
- [High] ext4: inline data destroy-restore retry races with
  ext4_page_mkwrite()
--

commit 56a6ee7218872d0aaab34ff4337a576c9de79563
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

ext4: retry inline data conversion on -EAGAIN

This commit makes ext4_convert_inline_data_to_extent() jump back to retry
when ext4_block_write_begin() returns -EAGAIN, matching the other callers
updated for journal handle extension failures.

Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index 29ddd1654d075..e722a8add0292 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -696,7 +696,8 @@ static int ext4_convert_inline_data_to_extent(struct =
address_space *mapping,
>  			ext4_orphan_del(NULL, inode);
>  	}
> =20
> -	if (ret =3D=3D -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries=
))
> +	if (ret =3D=3D -EAGAIN ||
> +	    (ret =3D=3D -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retrie=
s)))
>  		goto retry;
> =20
>  	if (folio)

[Severity: High]
Can retrying unconditionally on -EAGAIN livelock when the running
transaction is near j_max_transaction_buffers?

needed_blocks is computed once before retry: while EXT4_INODE_EXTENTS is
clear, so it is smaller than the credits ext4_journal_ensure_extent_credits=
()
requests after ext4_destroy_inline_data_nolock() sets EXT4_INODE_EXTENTS.

When t_outstanding_credits fits needed_blocks but not the extent credits,
ext4_journal_start() re-joins the same T_RUNNING transaction and
jbd2_journal_extend() returns -EAGAIN without starting a commit, while
ext4_journal_stop() returns the unused credits to that same transaction.

With no commit trigger, retry bound, or fatal_signal_pending() check, this
spins at 100% CPU holding inode->i_rwsem until transaction->t_expires
fires.  Sizing needed_blocks for the post-conversion extent-tree credits
upfront would avoid re-joining an undersized transaction.

[Severity: High]
Can the destroy-then-restore retry cycle race with ext4_page_mkwrite()
because EXT4_INODE_INLINE_DATA is transiently cleared before block 0 is
mapped?

CPU0                                CPU1
ext4_convert_inline_data_to_extent()
  lock folio 0, xattr_sem
  ext4_destroy_inline_data_nolock()
    clear EXT4_INODE_INLINE_DATA
                                    ext4_page_mkwrite()
                                      ext4_convert_inline_data()
                                        if (!ext4_has_inline_data())
                                          return 0
                                      lock folio 0 (blocks)
  ext4_block_write_begin() -> -EAGAIN
  ext4_restore_inline_data()
    set EXT4_INODE_INLINE_DATA
  unlock folio 0, xattr_sem
                                      (acquires folio 0)
                                      ext4_block_page_mkwrite()
                                        _ext4_get_block()
                                          -> -ERANGE  <-- SIGBUS

ext4_page_mkwrite() does not hold inode->i_rwsem, and the fast-path check
in ext4_convert_inline_data() runs without xattr_sem or folio_lock.  Under
nodelalloc or data=3Djournal, _ext4_get_block() then sees restored inline
data and returns -ERANGE, failing the page fault with VM_FAULT_SIGBUS.

Under delalloc, CPU1 instead marks folio 0's buffer BH_Mapped | BH_Delay,
causing CPU0's -EAGAIN retry to skip get_block() and leave block 0
unallocated.  Unlocked ext4_has_inline_data() checks in ext4_read_folio()
and ext4_readahead() can similarly fall through to ext4_mpage_readpages().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222082857.7343=
41-1-petr.vanek@e2b.dev?part=3D4
