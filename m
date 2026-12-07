Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677071;
	b=4zSzOOS6tGC0xv5WIpY9wgwjfy11ZZEnmkEu3kZ21A/FJtjSjgkLthoXjeEpbqgYLKrK
	 RqnkY08gWCq3eNTNA+vEivwZdHz09UMkNNxvSmhNYM6hKNfZzkpoNuOc3yWi3R/sCDq/q
	 UgZVwLu0KqcF/Mbslby07vw3og7MxowNFjANK7NqahBrI2bBgXoYvRZOlx4UuAr/1toOA
	 lulieSTQDQoEM/4tfLx+JdFGTg2jG7Fz+6MHWJ5WWJfpTQg41ynqTW38pqr5YFNaMdntS
	 5VPUSJkJQhR3jTm5SwHw5X5Rg7kw18Ra8X9u8Ns49kC+uV5c/afhWdlpsxKPhficetg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ySTn9KoKs2TyaI5lEj2/A2Vp1NuyyfNtzLw4AjtaxCw=;
	b=Bf25u7Wj0CFHt2PD6qQyvLiFGQlSEywyjMTlES9IRTgQs7P3CDAqjm3qZGBKWpJP0HUk
	 oFsUYaNcu2sI6t70C0ZvLWa/PlS7Gs/LtrTImY0n57JcSOsGeIjiGe8CkBI984xPxCgJf
	 nOSYMLnVvbBaapUBppZNWv3pBwGkcGuujy79AoRC/f7CqwcknX0RIvMQxYJoM9lYx3ONG
	 QFRuOzLbKSRU+tAo2aFNfgpWFNBxy74ETxPoMqQRsuSAFdJd9prvafgziBhEuidmbn+gy
	 dppidTu3PdNVHIlUTyBy/IHaPfS4R9yRlp1Z+pbH/PudqXtogZMaVHgsduGs4fnE2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiAF51fT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30E1606A31C;
	Mon,  7 Dec 2026 20:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiAF51fT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD3F1F00936;
	Mon,  7 Dec 2026 20:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677071;
	bh=ySTn9KoKs2TyaI5lEj2/A2Vp1NuyyfNtzLw4AjtaxCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HiAF51fTWOD1WckZrQEnY0IUZUHZQz32wJzWr9bT673Bqe6xAM07Dbw7KIzxvh1Rz
	 vZIbCRAg05bWU1cIwCU9AxgVOKiwTUgbBzINLLa5kRy43XIsOraStXlSxCJIbqfE92
	 nw6ZNkBj8m2u2ArL0ru9A49gT8OUDsR0brLa4ejIyzDypKvnmCtFXYSAAm6FqJ+yrD
	 WZg3JRwIAamHRFEjZ7T5VvgaioxesCqwxtVL268e4hs0qKbeWsd8nTuL2YC9om5uIH
	 GfSbAEh/cINi6PEvLTf2wJzemfbdVD4brwwJVlTYWCycg1O1mH7tafmd1ckx08IQOj
	 5zzZV1qFoPOuQ==
Message-ID: <sashiko-outbox-255084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v21 12/23] xfs: handle fsverity I/O in
 write/read path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-13-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-13-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:57:50 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] xfs: xfs_diflags_to_iflags() transiently clears S_VERITY
  non-atomically
- [Medium] iomap: iomap_read_folio_iter() skips zeroing IOMAP_F_FSVERITY
  holes
- [Medium] xfs: xfs_ioend_is_append() misfires on fsverity metadata
  ioends
- [Low] xfs: kernel-only headers and i_size_read() in
  libxfs/xfs_verity.{c,h}
- [Low] xfs: missing struct xfs_inode forward declaration in
  libxfs/xfs_verity.h
--

commit b47e89bcf785a358b03c48a2a27122d85d020c78
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: handle fsverity I/O in write/read path

This commit adds xfs_fsverity_metadata_offset() in libxfs and updates
xfs_bmbt_to_iomap() to set IOMAP_F_FSVERITY when mapping offsets in the
fs-verity metadata region of a verity-enabled or verity-building inode.

[ ... ]

> diff --git a/fs/xfs/libxfs/xfs_verity.c b/fs/xfs/libxfs/xfs_verity.c
> new file mode 100644
> index 0000000000000..c1731b89a5a12
> --- /dev/null
> +++ b/fs/xfs/libxfs/xfs_verity.c
> @@ -0,0 +1,20 @@
[ ... ]
> +loff_t
> +xfs_fsverity_metadata_offset(
> +	const struct xfs_inode	*ip)
> +{
> +	return round_up(i_size_read(VFS_IC(ip)), XFS_FSVERITY_START_ALIGN);
> +}
> diff --git a/fs/xfs/libxfs/xfs_verity.h b/fs/xfs/libxfs/xfs_verity.h
> new file mode 100644
> index 0000000000000..da90f798faa8d
> --- /dev/null
> +++ b/fs/xfs/libxfs/xfs_verity.h
> @@ -0,0 +1,13 @@
[ ... ]
> +#include "xfs_platform.h"
> +#include <linux/fsverity.h>

[Severity: Low]
Should xfs_fsverity_metadata_offset() live in kernel-only fs/xfs/ rather th=
an
shared fs/xfs/libxfs/?

Files under fs/xfs/libxfs/ are synced with userspace xfsprogs, where
<linux/fsverity.h> and VFS i_size_read(VFS_IC(ip)) are kernel-only and
headers do not include xfs_platform.h.  No libxfs code calls this helper, a=
nd
xfs_verity.h does not use anything from <linux/fsverity.h> itself (leaving
fs/xfs/xfs_iomap.c relying on it transitively).

> +
> +loff_t xfs_fsverity_metadata_offset(const struct xfs_inode *ip);

[Severity: Low]
Should xfs_verity.h forward-declare "struct xfs_inode;" before this
prototype?  Without it, any translation unit including xfs_verity.h before
xfs_inode.h scopes struct xfs_inode to the parameter list.

[ ... ]

> diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
> index 50eae7ff61453..540f725e9ab4c 100644
> --- a/fs/xfs/xfs_iomap.c
> +++ b/fs/xfs/xfs_iomap.c
[ ... ]
> @@ -54,6 +55,22 @@ xfs_alert_fsblock_zero(
>  	return -EFSCORRUPTED;
>  }
> =20
> +static bool
> +xfs_iomap_is_fsverity_metadata(
> +	struct xfs_inode	*ip,
> +	loff_t			offset)
> +{
> +	struct inode		*inode =3D VFS_I(ip);
> +
> +	if (!(fsverity_active(inode) || fsverity_is_building(inode)))
> +		return false;
> +
> +	if (offset < xfs_fsverity_metadata_offset(ip))
> +		return false;
> +
> +	return true;
> +}

[Severity: High]
Can fsverity_active(inode) transiently observe S_VERITY =3D=3D 0 while
xfs_diflags_to_iflags() updates inode->i_flags?

In fs/xfs/xfs_iops.c:xfs_diflags_to_iflags(), inode->i_flags is updated with
two non-atomic operations that clear S_VERITY before restoring it:

fs/xfs/xfs_iops.c:xfs_diflags_to_iflags() {
    ...
	inode->i_flags &=3D
		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
	inode->i_flags |=3D flags;
}

An unprivileged file owner toggling a flag such as FS_NOATIME_FL via
FS_IOC_SETFLAGS triggers xfs_ioctl_setattr_xflags() ->
xfs_diflags_to_iflags(ip, false) on a live fs-verity inode, racing with
lockless readers of S_VERITY:

CPU0                             CPU1
FS_IOC_SETFLAGS
  xfs_ioctl_setattr_xflags()
    xfs_diflags_to_iflags()
      i_flags &=3D ~(...|S_VERITY)
                                 xfs_read_iomap_begin()
                                   xfs_iunlock(ip, lockmode)
                                   xfs_bmbt_to_iomap()
                                     fsverity_active() =3D=3D false  <-- ra=
ce
                                 iomap_read_folio_iter()
                                   iomap_block_needs_zeroing() =3D=3D true
                                   folio_zero_range()
      i_flags |=3D flags

Because xfs_read_iomap_begin() drops XFS_ILOCK before calling
xfs_bmbt_to_iomap(), omitting IOMAP_F_FSVERITY causes iomap_read_folio_iter=
()
to zero the post-EOF Merkle tree folio in the page cache and mark it
uptodate, leading to -EIO verification failures.  During the same window,
fsverity_file_open() can also miss S_VERITY and allow open(O_RDWR) on a
verity-enabled file, or data reads can skip verification.

Updating inode->i_flags atomically with inode_set_flags() and not masking o=
ff
S_VERITY on live inodes (as ext4, f2fs, and btrfs do) would avoid this race.

[ ... ]

> @@ -152,6 +170,15 @@ xfs_bmbt_to_iomap(
>  			iomap->flags |=3D IOMAP_F_INTEGRITY;
>  	}
> =20
> +	/*
> +	 * Tell iomap when this I/O covers fs-verity metadata so it handles size
> +	 * updates and post-EOF folios correctly.  The attr fork uses a separate
> +	 * offset space, so exclude it.
> +	 */
> +	if (!(iomap_flags & IOMAP_F_XATTR) &&
> +	    xfs_iomap_is_fsverity_metadata(ip, offset))
> +		iomap->flags |=3D IOMAP_F_FSVERITY;
> +

[Severity: Medium]
Now that xfs_bmbt_to_iomap() sets IOMAP_F_FSVERITY, can
iomap_read_folio_iter() mark uninitialized page-cache folios uptodate on a
hole when ctx->vi is NULL?

fs/iomap/buffered-io.c:iomap_read_folio_iter() {
    ...
		if ((iomap->flags & IOMAP_F_FSVERITY) &&
		    iomap->type =3D=3D IOMAP_HOLE) {
			if (ctx->vi)
				fsverity_fill_zerohash(folio, poff, plen,
						       ctx->vi);
			iomap_set_range_uptodate(folio, poff, plen);
    ...
}

When opening a cold S_VERITY inode, fsverity_file_open() ->
xfs_fsverity_get_descriptor() reads the descriptor via
fsverity_pagecache_read() while fsverity_active(inode) is true and ctx->vi =
is
still NULL.  On a crafted XFS image whose descriptor range spans hole blocks
overlapping the Merkle tree offset, those unzeroed folios are cached as
uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
fsverity_read_merkle_tree().

Adding an else branch calling folio_zero_range(folio, poff, plen) when
ctx->vi is NULL avoids caching uninitialized memory.

[Severity: Medium]
Does keeping i_size unchanged for IOMAP_F_FSVERITY writes cause
xfs_ioend_is_append() to misfire on every fs-verity metadata ioend?

Because fs-verity metadata lives at offsets at or above
round_up(i_size, XFS_FSVERITY_START_ALIGN) and i_disk_size stays at i_size,
xfs_ioend_is_append() always evaluates to true for metadata ioends during
FS_IOC_ENABLE_VERITY.  In xfs_end_ioend_write(), every completed metadata
ioend then calls xfs_setfilesize(), allocating a tr_fsyncts transaction and
taking XFS_ILOCK_EXCL only to see xfs_new_eof() return 0 and cancel the
transaction; xfs_ioend_needs_wq_completion() also needlessly routes
non-unwritten metadata ioends to mp->m_unwritten_workqueue.

Clamping the ioend end offset to i_size_read(ioend->io_inode) or excluding
fs-verity metadata offsets in xfs_ioend_is_append() would avoid this extra
transaction and lock churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D12
