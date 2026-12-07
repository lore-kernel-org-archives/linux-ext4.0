Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686607;
	b=nvU87Si1UzXsGb9b8kS7b6ERS+zM9Aikd91D6RWN63IfDJ0exOeeGqeqEQ2sI9erQCBB
	 XDPmXvycpSiNWsM5iFdvlYx2SOEFvIw9UUauGSx//CeQT6TsAvCdeg23tqv8ooTZlWVfp
	 /rdS9lRFtJyvuD33cgSerMfSV6vyaIsrzJ0wLTOXTmJZVkiYOeM9ADNtuYF96WrJsXTl2
	 TYiYwXei7lc6D6Z1I/QbQquZx1El7ILijVLXe0xdzJNdmc2Y5wPjtU6Yy3bntNHF8DKTZ
	 6paFY9ipstuxOV/CYt2mm0zQo22ZlZVHFwaUqRA/Oyka1dZHhSKAB946Qn+sIDCrBwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yMa3uzPp8qW5QcNKnP8YcmwAa9SraoZxTarPienlVqw=;
	b=cQteN54u9xtNmoIP81NTeJdRVT8634GpRkSyMta2k4Oy6AmgYNhLHUcfGPCMR2P1RlEm
	 OWYKINfWvhxDM64oApNVGYQb6jMynQrHzLYzarrLdSaO6Iv0mYc5u9qhOR5tAvJnGMp7E
	 cr64GY+VZIBLHIUoyT1+Noa+n3CM2QqVZSePb+RMZF/tpRqMCRaa/MTQRa7/o9CZiYUCJ
	 3t8oFqAGastcASaQaglXBLDVu7d09rVVystGrLJebehcuP4yuvT5W05MOegnM9zDfS+S+
	 ry3aIJKrAsTpdDeP0Q0DYDCRTPfk04D1W/kw/HQFUA+YG8vcDPj8CjMqQNKam1c4xGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgyynxPc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33827606A31D;
	Mon,  7 Dec 2026 23:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgyynxPc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483D61F0093B;
	Mon,  7 Dec 2026 23:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686606;
	bh=yMa3uzPp8qW5QcNKnP8YcmwAa9SraoZxTarPienlVqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hgyynxPcYd1ynPTvFnUnors0P1aq6xmv9bAG2Hn6skBEiMffvgLY0Pl3x+HyAH7Gu
	 v8I+/wqMv5/qwgOW1p46WIjlYN5CTAK+B1egxUuwGzB/VtA9OcgKsRQifNAv+CTcHN
	 BXjxezqqAUhJN8iOiSEDEW5hxb4Aq4RPa2rv/UFvQUhJjctrGwgKushxfUtKPsaia1
	 iU7w8b4/PoYkJaGKF7y6D7V5SjzpD0eOzWw9P6pSW+r3tQhAVIaU5Y60dNmUOyoerA
	 7I8OINruuKHf29WEgCTYrWJVTO4kTV/RbNQCiLZSHl4XuMy5oNThlff9awF8olEpOO
	 ZrJPOwqwoeWrg==
Message-ID: <sashiko-outbox-255396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 21/23] xfs: check and repair the verity inode flag
 state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, "Darrick
 J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-22-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-22-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:36:45 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] xfs: unhandled errors in xchk_inode_setup_verity() abort
  scrub and repair
- [Medium] xfs: concurrent open() repopulates post-EOF folios during
  verity repair
- [Medium] xfs: xrep_dinode_flags() clears VERITY before validating
  METADATA flag
- [Medium] xfs: verity scrub/repair mishandles zapped or corrupt data
  forks
- [Medium] xfs: xchk_inode_setup_verity() swallows -EFBIG and zaps valid
  verity files
- [Medium] xfs: zero block reservation in xrep_dinode_core() for
  bigrtalloc verity zap
- [Low] xfs: xrep_inode() runs reflink and flag repairs before
  xrep_inode_verity()
- [Low] xfs: xrep_inode_flags() clears DAX before removing broken verity
  flag
--

commit 82cf4692cfe88dcbe83afa148332b748ba4b2f6f
Author: Darrick J. Wong <djwong@kernel.org>

xfs: check and repair the verity inode flag state

This commit adds online scrub checks and repair handling for the fs-verity
inode flag, clearing the flag and freeing post-EOF Merkle tree extents when
fs-verity activation fails.

> diff --git a/fs/xfs/scrub/common.c b/fs/xfs/scrub/common.c
> index cbfe5e6f779df..8a3ab531e341b 100644
> --- a/fs/xfs/scrub/common.c
> +++ b/fs/xfs/scrub/common.c

[ ... ]

> @@ -1765,3 +1767,66 @@ xchk_inode_count_blocks(
>  	return xfs_bmap_count_blocks(sc->tp, sc->ip, whichfork, nextents,
>  			count);
>  }
> +
> +/*
> + * If this inode has S_VERITY set on it, read the verity info. If the re=
ading
> + * fails with anything other than ENOMEM, the file is corrupt, which we =
can
> + * detect later with fsverity_active.
> + *
> + * Callers must hold the IOLOCK and must not hold the ILOCK of sc->ip be=
cause
> + * activation reads inode data.
> + */
> +int
> +xchk_inode_setup_verity(
> +	struct xfs_scrub	*sc)
> +{
> +	int			error;
> +
> +	if (!S_ISREG(VFS_I(sc->ip)->i_mode) || xfs_is_internal_inode(sc->ip))
> +		return 0;
> +
> +	if (!fsverity_active(VFS_I(sc->ip)))
> +		return 0;
> +
> +	error =3D fsverity_ensure_verity_info(VFS_I(sc->ip));
> +	switch (error) {
> +	case 0:
> +		/* fsverity is active */
> +		break;
> +	case -EFBIG:
> +	case -EINVAL:
> +	case -ENODATA:
> +	case -EMSGSIZE:
> +	case -EFSCORRUPTED:
> +	case -ERANGE:
> +	case -EBADMSG:
> +		/*
> +		 * The nonzero errno codes above are the error codes that can
> +		 * be returned from fsverity on metadata validation errors.
> +		 *
> +		 * EINVAL and EFBIG are not always mean corruption. For example,
> +		 * missing hash algorithm could mean kernel doesn't support it
> +		 * or fsverity descriptor has corrupted value. Let's clear it.
> +		 */
> +		return 0;

[Severity: Medium]
Can swallowing -EFBIG here cause online repair to permanently strip fs-veri=
ty
from valid large files?

On a 64K-page host mounting a 4K-block filesystem with a valid >4.4 TB
fs-verity file, fsverity_init_merkle_tree_params() returns -EFBIG due to the
sub-page verified-block bitmap limit (and 32-bit kernels return -EFBIG in
xfs_fsverity_get_descriptor() past s_maxbytes, whereas xchk_dinode() only
warns on isize > s_maxbytes).  Returning 0 with fsverity_get_info() still
NULL makes xchk_inode_verity_broken() return true, so repair clears
XFS_DIFLAG2_VERITY and S_VERITY and unmaps the Merkle tree and descriptor.

Swallowing -EFSCORRUPTED also turns a corrupt data-fork BMBT read in
xfs_bmap_last_extent() into XFS_SCRUB_OFLAG_CORRUPT on an intact inode core
instead of recording a cross-reference failure.

> +	default:
> +		/* runtime errors */
> +		return error;
> +	}

[Severity: Medium]
Does this default branch abort inode scrub and repair on valid runtime
conditions and on -EFSBADCRC?

xfs_fsverity_get_descriptor() returns -EOPNOTSUPP when sb_blocksize >
PAGE_SIZE and propagates -EFSBADCRC from xfs_bmap_last_extent().  With
CONFIG_FS_VERITY_BUILTIN_SIGNATURES, fsverity_verify_signature() can also
return -EPERM, -ENOKEY, -EKEYREJECTED, -ENOPKG, -EKEYEXPIRED, or
-EKEYREVOKED.  Any of these aborts xchk_prepare_iscrub() and aborts
xrep_dinode_core() right after xrep_trans_commit() has committed raw dinode
updates, skipping xrep_inode_problems(), xrep_inode_unlinked(), and
xrep_inode_reset_dquots().

Environment and keyring policy errors (-EOPNOTSUPP, -ENOKEY, -EPERM,
-EKEYREJECTED, etc.) also cannot return 0 directly, or
xchk_inode_verity_broken() will treat healthy verity files as corrupt and
strip their verity metadata.

> diff --git a/fs/xfs/scrub/inode.c b/fs/xfs/scrub/inode.c
> index bb8d2bc008e01..64d7c8e6ee37d 100644
> --- a/fs/xfs/scrub/inode.c
> +++ b/fs/xfs/scrub/inode.c
> @@ -33,9 +33,28 @@ xchk_prepare_iscrub(
>  	struct xfs_scrub	*sc)
>  {
>  	int			error;
> +	struct xfs_inode	*ip =3D sc->ip;
> =20
>  	xchk_ilock(sc, XFS_IOLOCK_EXCL);
> =20
> +	error =3D xchk_inode_setup_verity(sc);
> +	if (error)
> +		return error;
> +
> +	/*
> +	 * If we're going to repair a file whose fsverity descriptor cannot be
> +	 * activated, drop the stale Merkle tree folios. Once the
> +	 * post-EOF Merkle extents are freed during repair, those uptodate
> +	 * folios would otherwise sit over a hole and could be exposed as file
> +	 * data by a later extending write or truncate.
> +	 *
> +	 * The lock would be unlocked by global scrub machinery.
> +	 */
> +	if (xchk_could_repair(sc) && xchk_inode_verity_broken(ip)) {
> +		xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
> +		truncate_inode_pages(VFS_I(ip)->i_mapping, XFS_ISIZE(ip));
> +	}
> +
>  	error =3D xchk_trans_alloc(sc, 0);
>  	if (error)
>  		return error;

[Severity: Medium]
Can a concurrent open() repopulate post-EOF folios after
truncate_inode_pages() and before xrep_inode_zap_verity() clears S_VERITY?

xfs_file_open() -> fsverity_ensure_verity_info() ->
xfs_fsverity_get_descriptor() does not acquire XFS_IOLOCK or
XFS_MMAPLOCK_SHARED (mapping->invalidate_lock), and drops XFS_ILOCK_EXCL
before calling fsverity_pagecache_read() -> read_cache_folio().  Both
xchk_prepare_iscrub() and xrep_dinode_core() sleep in xchk_trans_alloc() and
dqattach before taking XFS_ILOCK_EXCL:

CPU0 (scrub repair)               CPU1 (open O_RDONLY)
xchk_prepare_iscrub()
  xchk_ilock(XFS_MMAPLOCK_EXCL)
  truncate_inode_pages(...)
  xchk_trans_alloc(...)           xfs_file_open() -> ...
  (sleeps)                          xfs_fsverity_get_descriptor()
                                      xfs_ilock(XFS_ILOCK_EXCL)
                                      inode->i_flags & S_VERITY  /* true */
                                      xfs_bmap_last_extent(...)
                                      xfs_iunlock(XFS_ILOCK_EXCL)
                                      fsverity_pagecache_read(...)
                                        read_cache_folio(...)
                                        <-- repopulates post-EOF folio
  xchk_ilock(XFS_ILOCK_EXCL)
xrep_inode_zap_verity()
  xfs_bunmapi_range(...)
  inode_set_flags(..., 0, S_VERITY)  <-- stale folio remains over hole

Those uptodate post-EOF folios then sit over the freed hole and can be
exposed as file data by a later extending write or truncate.

> diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
> index a9ccf763c0596..d63591388c422 100644
> --- a/fs/xfs/scrub/inode_repair.c
> +++ b/fs/xfs/scrub/inode_repair.c

[ ... ]

> @@ -542,14 +549,17 @@ xrep_dinode_nlinks(
>  /* Fix any conflicting flags that the verifiers complain about. */
>  STATIC void
>  xrep_dinode_flags(
> -	struct xfs_scrub	*sc,
> -	struct xfs_dinode	*dip,
> -	bool			isrt)
> +	struct xrep_inode	*ri,
> +	struct xfs_dinode	*dip)
>  {
> +	struct xfs_scrub	*sc =3D ri->sc;
>  	struct xfs_mount	*mp =3D sc->mp;
>  	uint64_t		flags2 =3D be64_to_cpu(dip->di_flags2);
>  	uint16_t		flags =3D be16_to_cpu(dip->di_flags);
>  	uint16_t		mode =3D be16_to_cpu(dip->di_mode);
> +	bool			isrt =3D ri->rt_extents > 0;
> +	bool			is_meta =3D xfs_dinode_is_metadir(dip) ||
> +					xfs_is_sb_inum(mp, sc->sm->sm_ino);
> =20
>  	trace_xrep_dinode_flags(sc, dip);
> =20
> @@ -577,6 +587,23 @@ xrep_dinode_flags(
>  		dip->di_nrext64_pad =3D 0;
>  	else if (dip->di_version >=3D 3)
>  		dip->di_v3_pad =3D 0;
> +	if (!xfs_has_verity(mp) || !S_ISREG(mode) || is_meta)
> +		flags2 &=3D ~XFS_DIFLAG2_VERITY;
> +
> +	/*
> +	 * fs-verity does not work on zoned inodes or on realtime inodes
> +	 * with a realtime allocation unit larger than a filesystem block.
> +	 * The realtime flag cannot be cleared here because the file's data
> +	 * is already stored on the realtime device, so the fsverity flag
> +	 * has to go.  Free the orphaned Merkle tree past EOF once the inode
> +	 * can be loaded again.
> +	 */
> +	if ((flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
> +	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
> +		flags2 &=3D ~XFS_DIFLAG2_VERITY;
> +		if (xfs_has_verity(mp) && S_ISREG(mode))
> +			ri->zap_verity =3D true;
> +	}
> =20
>  	if (flags2 & XFS_DIFLAG2_METADATA) {
>  		xfs_failaddr_t	fa;

[Severity: Medium]
Can xrep_dinode_flags() silently strip a valid XFS_DIFLAG2_VERITY flag and
orphan the Merkle tree when a user file has a corrupt XFS_DIFLAG2_METADATA
bit?

is_meta is computed from the unvalidated dip->di_flags2 before
xfs_dinode_verify_metadir() checks XFS_DIFLAG2_METADATA.  On a regular
fs-verity file with a stray XFS_DIFLAG2_METADATA bit, XFS_DIFLAG2_VERITY is
cleared without setting ri->zap_verity, and XFS_DIFLAG2_METADATA is then
cleared right below; when the inode reloads with neither S_VERITY nor
ri->zap_verity set, xrep_inode_verity() leaves the post-EOF Merkle tree
extents orphaned in the data fork.

Validating XFS_DIFLAG2_METADATA before computing is_meta avoids this (and t=
he
nested xfs_has_verity(mp) && S_ISREG(mode) check is already guaranteed by t=
he
preceding if).

[ ... ]

> @@ -1659,6 +1697,22 @@ xrep_dinode_core(
>  	if (iget_error)
>  		return iget_error;
> =20
> +	error =3D xchk_inode_setup_verity(sc);
> +	if (error)
> +		return error;

[Severity: Medium]
Does calling xchk_inode_setup_verity() here drop fs-verity and leak post-EOF
Merkle tree extents back into a non-verity file when xrep_dinode_zap_dfork()
zapped the data fork?

When xrep_dinode_zap_dfork() resets a damaged data fork to 0 extents (setti=
ng
XFS_SICK_INO_BMBTD_ZAPPED), xchk_inode_setup_verity() immediately gets
-ENODATA from the empty fork.  xrep_inode_zap_verity() then clears
XFS_DIFLAG2_VERITY and S_VERITY while xfs_bunmapi_range() is a no-op, so
subsequent xrep_bmap_data() reattaches the post-EOF Merkle tree extents from
rmapbt onto a non-verity file.

Separately, when a verity inode passes xfs_iget() with a corrupt out-of-line
data-fork BMBT, xchk_inode_setup_verity() swallows -EFSCORRUPTED from
xfs_iread_extents() and xchk_inode() marks XFS_SCRUB_TYPE_INODE corrupt, so
xrep_inode() fails with -EFSCORRUPTED before XFS_SCRUB_TYPE_BMBTD can repair
the data fork.

> +
> +	/*
> +	 * If verity activation failed, the descriptor read above may have left
> +	 * uptodate post-EOF folios in the page cache.  Drop them before
> +	 * xrep_inode_verity frees the Merkle tree, as xchk_prepare_iscrub does
> +	 * for the normal setup path.
> +	 */
> +	if (xchk_inode_verity_broken(sc->ip) || ri->zap_verity) {
> +		xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
> +		truncate_inode_pages(VFS_I(sc->ip)->i_mapping,
> +				XFS_ISIZE(sc->ip));
> +	}
> +
>  	error =3D xchk_trans_alloc(sc, 0);
>  	if (error)
>  		return error;

[Severity: Medium]
Is it safe to allocate sc->tp with zero block reservation here when
ri->zap_verity is set on a bigrtalloc realtime inode (sb_rextsize > 1)?

When xrep_inode_zap_verity() calls xfs_bunmapi_range() from EOF with
t_blk_res =3D=3D 0, __xfs_bunmapi() skips converting a partial leading writ=
ten
realtime extent at EOF to unwritten, leaving stale post-EOF blocks exposed =
to
a later extending write or truncate.  If a written post-EOF extent ends off
an sb_rextsize boundary, __xfs_bunmapi() hits ASSERT(tp->t_blk_res > 0) and
xfs_bmbt_alloc_block() can return -ENOSPC inside a dirty transaction,
shutting down the filesystem.

Reserving XFS_DIOSTRAT_SPACE_RES(mp, 0) when ri->zap_verity &&
xfs_inode_has_bigrtalloc(sc->ip) matches xfs_setattr_size().

[ ... ]

> @@ -1893,6 +1947,19 @@ xrep_inode_flags(
>  	/* DAX only applies to files and dirs. */
>  	if (!(S_ISREG(mode) || S_ISDIR(mode)))
>  		sc->ip->i_diflags2 &=3D ~XFS_DIFLAG2_DAX;
> +
> +	/* DAX and fsverity do not mix. */
> +	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
> +		sc->ip->i_diflags2 &=3D ~XFS_DIFLAG2_DAX;
> +
> +	/*
> +	 * fsverity only applies to regular user files; remove fsverity flag
> +	 * (corruption) but these inode should not have merkle tree
> +	 */
> +	if (!S_ISREG(mode) || xfs_is_internal_inode(sc->ip)) {
> +		sc->ip->i_diflags2 &=3D ~XFS_DIFLAG2_VERITY;
> +		inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
> +	}
>  }

[Severity: Low]
Should XFS_DIFLAG2_VERITY be cleared before stripping XFS_DIFLAG2_DAX?

On a regular DAX file with a stray corrupt XFS_DIFLAG2_VERITY bit,
xrep_inode_flags() runs before xrep_inode_verity() and strips XFS_DIFLAG2_D=
AX
even though the broken verity flag is about to be removed, leaving neither
flag set (and the non-regular/internal check right below also runs after the
DAX strip).  Clearing invalid XFS_DIFLAG2_VERITY first and checking
!xchk_inode_verity_broken(sc->ip) before clearing XFS_DIFLAG2_DAX preserves
the DAX flag.

[ ... ]

> @@ -2247,6 +2380,15 @@ xrep_inode(
>  			return error;
>  	}
> =20
> +	/*
> +	 * Disable fsverity if it cannot be activated.  Activation failure
> +	 * prohibits the file from being opened, so there cannot be another
> +	 * program with an open fd to what it thinks is a verity file.
> +	 */
> +	error =3D xrep_inode_verity(sc);
> +	if (error)
> +		return error;
> +
>  	/* Reconnect incore unlinked list */
>  	error =3D xrep_inode_unlinked(sc);
>  	if (error)

[Severity: Low]
Should xrep_inode_verity() run before xfs_reflink_clear_inode_flag() and
xrep_inode_problems()?

When a broken-verity inode (or a dinode-repaired regular file where
xrep_dinode_flags() set XFS_DIFLAG2_REFLINK) only has shared extents past
EOF, xfs_reflink_clear_inode_flag() sees those post-EOF extents before
xrep_inode_verity() unmaps them and leaves XFS_DIFLAG2_REFLINK set, so the
post-repair re-scrub still flags XFS_SCRUB_OFLAG_PREEN.  Running
xrep_inode_verity() first also avoids xrep_inode_flags() clearing
XFS_DIFLAG2_DAX based on a broken verity flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D21
