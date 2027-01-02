Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798910440;
	b=Zj4R0rCPkjz2V3QhHzSChXE5lrCuRDLjXkpg000TdaYgQpN9j+afVgD6aBOdJjo810S0
	 Qxl17BmrCIPN/J1TZ7p26Jdywkk8Y3J6iKQnpjnxZJcKE/evv1Kpv//byzCauYv3GrFX2
	 ft1dFjBVkou4m17SVVrDxUDL74yan+ZsKBqnPbW2x9yAEWThBPnij7+9HB2iXBPVQBD0n
	 j/gu7hUTyJbyRM/rx9+v74FkMbW3smTLHJg5DPHQxeodSyU/KBzBlo2wV4fpruUXzQzjr
	 cmTVQvuszRTpXwtbopTZCc7xjpJqvfQ6bHFrikXc0gUgxCizyXxRJ2Hd4zFJzc6dLNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yaSTT7f/QUks7WcRT9LQtFqmSUfMFXwuKYNe4BbDm/0=;
	b=NU2d9UHjRkYbPSuTAN6DOfEaKeWKJ/wlqtns0J1nWpEcqzKE5B3nTLS/q+l8iwkiEd4c
	 RaQEmgxKqxeJMpFofn4oIfylCySh/XpXqL9Uf82CyBCQ1gueuAW3dNJSwfbMoGu2JaJ4o
	 b+tYQvLbdpSoCC/8gjWHivDOgOzNj3T0AnNU7oY3gw1mMSab9U4D0diPa7mXrxDAQZ2Iv
	 ++DHK3zRossIBfIPVcS9MxhJLa2f9mWfeWnyFuQEQCcR31HhnPMq2eBQA9IXHieQaQw8n
	 1Qg4CyiYfAzPMCxYrgfmdmUPEGsqDIRZGG96YsXWu643RTwE1a9lFxA9OUlOeP2k1cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QM+/lsfY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEA2606A31F
	for <linux-ext4@vger.kernel.org>; Sat,  2 Jan 2027 17:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM+/lsfY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CF61F000C4;
	Sat,  2 Jan 2027 17:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798910440;
	bh=yaSTT7f/QUks7WcRT9LQtFqmSUfMFXwuKYNe4BbDm/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QM+/lsfYXHJ2iYOMFKmwwFHShA/i2RSrOHdMbn+GFUSlvqkzFFBt/F0vVQe8DNDu8
	 leCNUnr6S6j0VDkdEw+uzPvSmOFO341a0tKpO4SCDEWhC9dD29jb8S5M2m11HeAf1S
	 YTnQ2h3odquHOFNJG/fRGNsCtk/12hHr7CnjTWviaUmjcEtRQHGitUreE9X8XxNGAY
	 qZUW+3EHdOwfx7j+TtHxrVZHnUOa3AR54Wcq67182VO+O1qbieSp6scTeRqiJft0bx
	 J/pv2z+WPLhx4kTFDVKDzLLbsZDmqnp0q4Ckb910Xm5wgboEuEaDEqEoQnkx4rF7GS
	 bCc7HnNscIGqg==
Message-ID: <sashiko-outbox-295662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reserve extent tree credits for inline data
 conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270102170926.2370886-1-petr.vanek@e2b.dev>
References: <20270102170926.2370886-1-petr.vanek@e2b.dev>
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
Date: Sat, 02 Jan 2027 17:20:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: lockless flag check race in ext4_index_trans_blocks()
  during conversion
--

commit a990f56a6037925bc909685f88d358f30391a28a
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

ext4: reserve extent tree credits for inline data conversion

This commit counts inline-data inodes as extent-mapped on extent-enabled
filesystems in ext4_index_trans_blocks(), adds an extra credit in
ext4_convert_inline_data_to_extent() for the inode buffer, and removes
the unreachable inline-data shortcut in ext4_ext_index_trans_blocks()
along with updating the KUnit tests.

Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..5e3d9ddcfa014 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -7422,7 +7422,10 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_file_getattr);
>  static int ext4_index_trans_blocks(struct inode *inode, int lblocks,
>  				   int pextents)
>  {
> -	if (!(ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)))
> +	/* Inline data is converted to an extent tree on extent filesystems. */
> +	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS) &&
> +	    !(ext4_has_inline_data(inode) &&
> +	      ext4_has_feature_extents(inode->i_sb)))
>  		return ext4_ind_trans_blocks(inode, lblocks);
>  	return ext4_ext_index_trans_blocks(inode, pextents);
>  }

[Severity: Medium]
Can this lockless check race with inline-data conversion and fall back to
ext4_ind_trans_blocks()?

ext4_write_begin() calls ext4_index_trans_blocks() without xattr_sem,
while ext4_page_mkwrite() can concurrently convert the inode.
ext4_destroy_inline_data_nolock() sets EXT4_INODE_EXTENTS before clearing
EXT4_INODE_INLINE_DATA, the reverse of the check order here:

CPU0                                CPU1
ext4_write_begin()
  ext4_index_trans_blocks()
    test EXT4_INODE_EXTENTS -> 0
                                    ext4_page_mkwrite()
                                      ...
                                      ext4_destroy_inline_data_nolock()
                                        set EXT4_INODE_EXTENTS
                                        clear EXT4_INODE_INLINE_DATA
                                        i_inline_off =3D 0
    ext4_has_inline_data() -> 0
    return ext4_ind_trans_blocks()  <-- underestimated credits

Because ext4_write_begin() computes needed_blocks once before
retry_journal: and never recomputes it on -EAGAIN, the underestimated
handle size is reused on every retry and keeps failing with -EAGAIN if
the running transaction cannot extend.

ext4_has_inline_data() also reads i_inline_off without READ_ONCE() while
fs/ext4/inline.c updates it without WRITE_ONCE(), creating a data race.

In the reverse transition, ext4_create_inline_data() clears
EXT4_INODE_EXTENTS before setting EXT4_INODE_INLINE_DATA, leaving both
flags clear during ext4_restore_inline_data() rollback.

Checking ext4_has_inline_data() before EXT4_INODE_EXTENTS with matching
ordering (plus READ_ONCE()/WRITE_ONCE() on i_inline_off) and setting
EXT4_INODE_INLINE_DATA before clearing EXT4_INODE_EXTENTS in
ext4_create_inline_data() would close these windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102170926.2370=
886-1-petr.vanek@e2b.dev?part=3D1
