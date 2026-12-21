Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844691;
	b=gS/eB2P/AnmrSP2jrE38n7t8DXTt1ezzbld7DMZUV1LQ3o5lvY6HK+fcH0Wzkft6koM9
	 lQ5eA5NsMb9H3WlcFDQX1/qGgLeg71vCI7grB9tX3CFHmvhIRe4YtyxXCSz8HTt1nIFQU
	 0N1/ayqEun6MnHPOrZRtadpJJBA7biVZqqBlDa1it+L1DtlIchdmgXveCVlQVEvh6mFRI
	 A9icGpx97Zum8lpWeiun2nsrH+zFQe2/AZ/p2JmdGZQIXMct4U7/cJq1HYg5SzNGMgKY0
	 RTnV6FvCn4bIoPOYWheAg9X30kXsIsAfKjWR6blUm2eIt5IXKjjNtY1Em5djffuUHFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FWSN2+wyBlbsKcAkUWsS0AJlgadZSX0Nx/TlmCCqxSA=;
	b=0buxT0F2T+QZBOiemM0JMDVpKpmjyymYsbfAfqRCX1vAd7z/tJ3allF1ieHpWnEMwsCH
	 wyLGkZSYdJa4lZqVTcPxcKtTlKxABVH4reEUN9Y4wXSzIH0KLBM3o7sV4NDjmSCtWycld
	 7jB3GnFPabNtcW0c5UPWl01UdudpoyIMt/5ZP8L7CP1aYa/+aM6lxA5ab5qFDIrXDWMLM
	 brq1N2jqRxOdHZBqnS+geAqrc59vUJJnhUWdeqwHDYVXLmown/2puu1tx5UWUuHIb/nNC
	 t+4nnxRqRPWX8i09iJHZcxPSOy+7YoJXe6BYZ4O4+cFu9Xc5kwIAfWNL2awmtVVUGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI3LO77y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440A5606A31A;
	Mon, 21 Dec 2026 09:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI3LO77y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8F7F1F000D9;
	Mon, 21 Dec 2026 09:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844690;
	bh=FWSN2+wyBlbsKcAkUWsS0AJlgadZSX0Nx/TlmCCqxSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DI3LO77ynoTXtDszAvRZSnV1zkJqGkhbcb1cBAJYbsK5aKdEY1fFoYz1KHCRowb2i
	 ilarA+ot6ORCBNE5tLuxwFjv+Pb4KyjJFMUnnv2DRcRTQKWnkzeqZ0thofxfQCjnns
	 31CgW/8Fa8RdMnlKy5KnCgLkQ1WANSC9a6JbdjGJ5uXPkCXUsIKKcgA6iDKuaUF0XM
	 4+3oYapHWQE2WmE5APn+qY/QHNkqhPZUg32XG81WSVvnnlfC9QoKTTpse6ORnTKaDJ
	 feduryzN1BkDMDIbCxYUB6iRvc5DOrX0GZmFf4eWQm5cqaebguLVU63pIKH0mJjNVo
	 eZFGar4aImTLg==
Message-ID: <sashiko-outbox-281322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ext4: reject fast commits for non-extent inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingxing Guo" <lingxing.guo@linux.dev>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261221090335.1467049-1-lingxing.guo@linux.dev>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261221090335.1467049-1-lingxing.guo@linux.dev>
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
Date: Mon, 21 Dec 2026 09:18:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: unconditional s_fc_lock contention on non-extent
  tracking paths
- [Low] ext4: unlocked inline/extent race in
  ext4_fc_inode_format_supported()
--

commit c9b4c83721358b0e1ece5debbd6cf6d9c5d209c0
Author: Lingxing Guo <lingxing.guo@linux.dev>

ext4: reject fast commits for non-extent inodes

This commit marks fast commits ineligible for inodes that use neither
extents nor inline data, rejects ADD_RANGE and DEL_RANGE replay on
non-extent inodes, and adjusts iomap datasync checks and fast commit
statistics accordingly.

> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 9beb423b208f8..e1152fc3c0e30 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c
> @@ -235,6 +235,16 @@ static bool ext4_fc_eligible(struct super_block *sb)
>  		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
>  }
> =20
> +/*
> + * Fast commit replay requires extent-based block mappings, except for
> + * inline-data inodes, which have dedicated replay handling.
> + */
> +static bool ext4_fc_inode_format_supported(struct inode *inode)
> +{
> +	return ext4_has_inline_data(inode) ||
> +	       ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS);
> +}
> +

[Severity: Low]
Can ext4_fc_inode_format_supported() race with ext4_create_inline_data()
when called from unlocked paths like ext4_dirty_inode()?

CPU0 (small write)                CPU1 (touch_atime())
ext4_create_inline_data()         ext4_dirty_inode()
  i_inline_off =3D ...                ext4_mark_inode_dirty()
  clear(EXT4_INODE_EXTENTS)           ext4_fc_track_inode()
                                        ext4_fc_inode_format_supported()
                                          ext4_has_inline_data() -> false
                                          test(EXT4_INODE_EXTENTS) -> false
                                        ext4_fc_mark_ineligible(...)
                                          <-- spurious NON_EXTENT
  set(EXT4_INODE_INLINE_DATA)

Neither i_rwsem nor xattr_sem is held on the ext4_dirty_inode() path, so
CPU1 can see both flags clear and spuriously force a full commit with
EXT4_FC_REASON_NON_EXTENT.

Calling ext4_has_inline_data() without xattr_sem also creates a data race
on EXT4_I(inode)->i_inline_off with the plain stores in fs/ext4/inline.c,
and on weakly ordered CPUs can still read i_inline_off =3D=3D 0 after
EXT4_INODE_INLINE_DATA is set.

[ ... ]

> @@ -544,6 +554,15 @@ void __ext4_fc_track_create(handle_t *handle, struct=
 inode *inode,
>  	struct __track_dentry_update_args args;
>  	int ret;
> =20
> +	if (!ext4_fc_inode_format_supported(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
> +		return;
> +	}
> +
> +	if (!ext4_fc_eligible(inode->i_sb))
> +		return;
> +
>  	args.dentry =3D dentry;
>  	args.op =3D EXT4_FC_TAG_CREAT;
> =20

[ ... ]

> @@ -576,12 +592,24 @@ void ext4_fc_track_inode(handle_t *handle, struct i=
node *inode)
>  {
>  	int ret;
> =20
> -	if (S_ISDIR(inode->i_mode))
> +	if (S_ISDIR(inode->i_mode)) {
> +		if (!ext4_fc_inode_format_supported(inode))
> +			ext4_fc_mark_ineligible(inode->i_sb,
> +						EXT4_FC_REASON_NON_EXTENT,
> +						handle);
>  		return;
> +	}
> =20
>  	if (ext4_should_journal_data(inode)) {
>  		ext4_fc_mark_ineligible(inode->i_sb,
> -					EXT4_FC_REASON_INODE_JOURNAL_DATA, handle);
> +					EXT4_FC_REASON_INODE_JOURNAL_DATA,
> +					handle);
> +		return;
> +	}
> +
> +	if (!ext4_fc_inode_format_supported(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
>  		return;
>  	}
> =20
> @@ -642,10 +670,13 @@ void ext4_fc_track_range(handle_t *handle, struct i=
node *inode, ext4_lblk_t star
>  	struct __track_range_args args;
>  	int ret;
> =20
> -	if (S_ISDIR(inode->i_mode))
> +	if (!ext4_fc_inode_format_supported(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
>  		return;
> +	}
> =20
> -	if (!ext4_fc_eligible(inode->i_sb))
> +	if (S_ISDIR(inode->i_mode))
>  		return;
> =20
>  	if (ext4_has_inline_data(inode)) {
> @@ -654,6 +685,9 @@ void ext4_fc_track_range(handle_t *handle, struct ino=
de *inode, ext4_lblk_t star
>  		return;
>  	}
> =20
> +	if (!ext4_fc_eligible(inode->i_sb))
> +		return;
> +

[Severity: Medium]
Will calling ext4_fc_mark_ineligible() before ext4_fc_eligible() here
introduce global sbi->s_fc_lock contention on non-extent files and
directories?

Every __ext4_mark_inode_dirty() invokes ext4_fc_track_inode() twice, via
ext4_reserve_inode_write() and ext4_mark_iloc_dirty().  On each call,
ext4_fc_mark_ineligible() unconditionally takes the global sbi->s_fc_lock
mutex and runs set_bit() on sbi->s_mount_flags.

On multi-CPU workloads with non-extent inodes, concurrent metadata updates
serialize on s_fc_lock for the entire JBD2 transaction and bounce the
cacheline holding s_mount_flags, which is shared with hot read-mostly
fields in struct ext4_sb_info such as s_es, s_group_desc, and s_mount_opt.

A lockless fast path in ext4_fc_mark_ineligible() when handle is non-NULL,
EXT4_MF_FC_INELIGIBLE is already set, and s_fc_ineligible_tid covers
handle->h_transaction->t_tid (plus skipping ext4_set_mount_flag() when
already set) would preserve TID advancement without per-operation locking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221090335.1467=
049-1-lingxing.guo@linux.dev?part=3D1
