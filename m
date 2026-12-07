Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687438;
	b=M0t65VzK6j17xujLRzrXtHdlWGfWzWkAOYF5WqgWGcN7gzsZcjykPi+zvp81cOsT7vnx
	 cvJizeD+pRGHigSHtcN9Ui8S46ZCnV0YlmDuHlVJKuJkXR2TG+hGQHG5rAnsBAM06oieE
	 VRu7ezKmZU4PIqab/IGUL8xjEzBN/bRypduj8vTdJWUylcs/PZxdCmWtoC2sbrEfG7T7c
	 kHHf8MFN3uJfZf/3JFoDUd9eXLiajXWIvEWc/I9Knhx07KFEmtTumE42Z3oMPfpmP6lc5
	 DbHC+jCNoR5UDZ/9OuSEePgbQ8VqpMPW3VfnpObw7dLllXj+wvcWCKXJwWQCJ9vpFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ktuP7Zi3aXwdRODxYR5C8BzJXLKF6tFoMEDi7oLd6vg=;
	b=eC5HOdYg+WrJVCxJHjSF+Jjopf7goAWPengxFK3rHBEAl+6HBkS4me8qRPZ7M4qiUAK9
	 YvfR/xZq9q8BVQpc7JoGChbw2pDynWDD15hW8x+cpnPVyr9K6phA3DReLbaydwmvKcMLa
	 VS2tESMir/6AJzbcxNymPEFVCxrzOw+4QbyUxtU/sL/oFTHcAjPKYe3NKFTZXfZE98Ohg
	 SUr6cjcI1Iojs4cG+npFdtbEKkAMi/4RhDm2gqpPEwWkKp4rUWZbMmxG3lI4U7JrMMBfl
	 9Mw2XKZ0lA6fyOFV5om3X3HoZfd4wNXd7+OyUK+I9XH7WuMBsvtBcs5Oqnv4vIiY7pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQ+pgVZ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D68606A31D;
	Mon,  7 Dec 2026 23:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQ+pgVZ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F691F00A04;
	Mon,  7 Dec 2026 23:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687437;
	bh=ktuP7Zi3aXwdRODxYR5C8BzJXLKF6tFoMEDi7oLd6vg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bQ+pgVZ2zaxi5gEHX+XoRN5bQgby1p8tsRUDUJINU+iDZiqzZ9i75N2xpyMhayx4a
	 kVrnnJ1fvdD8m2fk/M6ZGklFhgFht83r6K1MCPcTqTn5BeGtNLG7vV9JUmMKj2o/lk
	 /TbWzYWSde0bBHgTpSxmYcXT7RTtEXyE450egjrFmK+Yw6LKVlGqB7HJbQt29/bytJ
	 abr/p2TxaCWkNqCMLLmsCTz5TFn7ANInFjj+LCHWc25mqxxiyfDl/LA2H528hinVC8
	 H2/xsnXL8JUSrb9iBQcnZtmDSaYoW9Wl/WBz17y/L7204c/jMbYVMnTJy+1BBRgSe1
	 i6t3pa/Smme9w==
Message-ID: <sashiko-outbox-255415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 22/23] xfs: introduce health state for corrupted
 fsverity metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, "Darrick
 J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-23-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-23-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:50:36 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] xfs: XFS_SICK_INO_FSVERITY is never cleared by online scrub
  or repair
- [Medium] xfs: xfs_fsverity_get_descriptor() races with online verity
  repair
- [Medium] xfs: XFS_B_TO_FSB() ceiling check in
  xfs_fsverity_get_descriptor() overflows
- [Low] xfs: undersized verity descriptor skips XFS_SICK_INO_FSVERITY
  reporting
--

commit 7de81c5ec6f38c746b84d4e1dcb1fbaa23307381
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: introduce health state for corrupted fsverity metadata

This commit adds XFS_SICK_INO_FSVERITY and XFS_BS_SICK_FSVERITY health
flags, maps them for bulkstat reporting, and marks inodes sick when
xfs_fsverity_get_descriptor() encounters corrupted descriptor metadata.

> diff --git a/fs/xfs/libxfs/xfs_health.h b/fs/xfs/libxfs/xfs_health.h
> index 1d45cf5789e86..932b447190da7 100644
> --- a/fs/xfs/libxfs/xfs_health.h
> +++ b/fs/xfs/libxfs/xfs_health.h
> @@ -104,6 +104,7 @@ struct xfs_rtgroup;
>  /* Don't propagate sick status to ag health summary during inactivation =
*/
>  #define XFS_SICK_INO_FORGET	(1 << 12)
>  #define XFS_SICK_INO_DIRTREE	(1 << 13)  /* directory tree structure */
> +#define XFS_SICK_INO_FSVERITY	(1 << 14)  /* fsverity metadata */

[Severity: Medium]
Does online scrub or repair ever clear XFS_SICK_INO_FSVERITY?

Online repair fixes broken fsverity metadata under XFS_SCRUB_TYPE_INODE,
where xchk_prepare_iscrub() -> xchk_inode_setup_verity() sets
XFS_SICK_INO_FSVERITY via xfs_fsverity_get_descriptor() and
xrep_inode_zap_verity() removes the broken verity state.

On the clean post-repair re-scrub, xchk_update_health() only clears
XFS_SICK_INO_CORE and XFS_SICK_INO_FORGET because type_to_health_flag[]
has no entry for XFS_SICK_INO_FSVERITY and nothing calls
xchk_mark_healthy_if_clean() for it.

The repaired inode then stays marked sick until unmount, preventing normal
reclaim in xfs_reclaim_igrab().  When it is later inactivated,
xfs_inactive_health() sees XFS_SICK_INO_FSVERITY without
XFS_SICK_INO_FORGET and falsely marks the AG sick with XFS_SICK_AG_INODES.

[ ... ]

> diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
> index 28b6656393bd0..0f6f02701900a 100644
> --- a/fs/xfs/xfs_fsverity.c
> +++ b/fs/xfs/xfs_fsverity.c
> @@ -104,8 +104,10 @@ xfs_fsverity_get_descriptor(
>  	if (error)
>  		return error;
> =20
> -	if (is_empty)
> +	if (is_empty) {
> +		xfs_inode_mark_sick(ip, XFS_SICK_INO_FSVERITY);
>  		return -ENODATA;
> +	}

[Severity: Medium]
Can xfs_fsverity_get_descriptor() race with online verity repair?

xfs_fsverity_get_descriptor() never takes XFS_IOLOCK or XFS_MMAPLOCK, and
it drops XFS_ILOCK_EXCL right after xfs_bmap_last_extent() before
validating the descriptor, calling fsverity_pagecache_read(), and calling
xfs_inode_mark_sick().

Meanwhile, xchk_prepare_iscrub() truncates post-EOF folios under
XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL and then sleeps in xchk_trans_alloc()
and xchk_ino_dqattach() before taking XFS_ILOCK_EXCL to run
xrep_inode_zap_verity():

CPU0 (open)                         CPU1 (online repair)
xfs_fsverity_get_descriptor()
  xfs_ilock(ip, XFS_ILOCK_EXCL)
  xfs_bmap_last_extent(...)
  xfs_iunlock(ip, XFS_ILOCK_EXCL)
                                    xchk_prepare_iscrub()
                                      xchk_ilock(..., XFS_MMAPLOCK_EXCL)
                                      truncate_inode_pages(...)
  fsverity_pagecache_read(...)  <-- repopulates post-EOF folios
                                      xchk_ilock(..., XFS_ILOCK_EXCL)
                                      xrep_inode_zap_verity()
                                        xfs_bunmapi_range(...)
                                        clear S_VERITY
  xfs_inode_mark_sick(...)      <-- marks repaired inode sick

Because fsverity_pagecache_read() -> xfs_read_iomap_begin() only acquires
XFS_ILOCK_SHARED, it can fault post-EOF folios back into the pagecache
before xrep_inode_zap_verity() unmaps the extents, leaving stale uptodate
folios over unmapped holes.

The in-flight open can also resume after repair clears S_VERITY and
falsely mark the healthy non-verity inode with XFS_SICK_INO_FSVERITY.

[ ... ]

> @@ -116,8 +118,10 @@ xfs_fsverity_get_descriptor(
> =20
>  	last_block_offset =3D
>  		XFS_FSB_TO_B(mp, rec.br_startoff + rec.br_blockcount);
> -	if (last_block_offset <=3D xfs_fsverity_metadata_offset(ip))
> +	if (last_block_offset <=3D xfs_fsverity_metadata_offset(ip)) {
> +		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
>  		return -ENODATA;
> +	}

[Severity: Medium]
Could XFS_FSB_TO_B() overflow signed int64_t here on a 64-bit kernel?

The -EFBIG check right above this uses ceiling XFS_B_TO_FSB(mp,
inode->i_sb->s_maxbytes).  When s_maxbytes is LLONG_MAX, XFS_B_TO_FSB()
rounds up to 1ULL << (63 - sb_blocklog), so a crafted on-disk extent
ending at that block passes the check.

XFS_FSB_TO_B() then shifts into the sign bit of xfs_fsize_t (signed
left-shift undefined behavior), setting last_block_offset to
0x8000000000000000 and desc_size_pos to 0x7ffffffffffffffc, which later
overflows signed loff_t to LLONG_MIN in xfs_iomap_end_fsb() and
fsverity_pagecache_read().  Using floor XFS_B_TO_FSBT() in the -EFBIG
check rejects such extents.

[ ... ]

> @@ -126,10 +130,15 @@ xfs_fsverity_get_descriptor(
>  		return error;
> =20
>  	desc_size =3D be32_to_cpu(d_desc_size);
> -	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE))
> +	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE)) {
> +		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
>  		return -ERANGE;
> -	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos))
> +	}
> +
> +	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos)) {
> +		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
>  		return -ERANGE;
> +	}
> =20
>  	if (!buf_size)
>  		return desc_size;

[Severity: Low]
Should desc_size also be checked against sizeof(struct
fsverity_descriptor) before returning on a buf_size =3D=3D 0 probe?

If the on-disk descriptor size trailer is corrupted to zero or any value
smaller than sizeof(struct fsverity_descriptor),
xfs_fsverity_get_descriptor() returns that value without calling
xfs_inode_mark_sick().  fsverity_get_descriptor() then rejects it with
-EMSGSIZE without a second callback, so undersized descriptor corruption
is never reported to XFS health.

Returning early here before checking desc_pos <
xfs_fsverity_metadata_offset(ip) also lets fsverity_get_descriptor()
allocate a descriptor buffer before the second call detects an invalid
desc_pos.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D22
