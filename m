Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034981;
	b=n1xYnJLxBEuGsiK8JVk9FW9ZcF7dbTtJ4bJHTg3tq5YA3w+4H+v4iKr/kS5mNZU3aZU9
	 eWfHxDIKqum8ODxYqE+eS6WKK31iH1P8SWlge5g8ED5i0ComFncMGhJ8IedIUKQHgly2w
	 BNPQFgfXheh3bevMQcUuOK/Z32HcgnYQbLEvniKDUFMg7IhgFPsRHCl/Il4HJ+U1EojFS
	 OTirdaNsZBex1RyFmvzI3lFIlWg8hm7k3bpJQ48YhgBVvZOAMy9D5Z9+0XxAuyueAkAly
	 +dxpg2q+/ZAgPaui5aECkoeccKn1zdcIU8X1fxc+95eDJDm/+7rTFoLQ/NuY8yb8qlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SZT2KPG6j1vekVtHwGEKgFykhMOHe5TTe6wQVz6J66U=;
	b=0e5Ig6lpj+eqWVfOVZQzheGPzGZ5LqLAszhUXE9a1OhZkJ0MMdpT8nv18F58ALw84WJz
	 fpTyyvCN6za4+sFhoLdWYdCrZbmR7JUWs2E+0OgbjSpb82MZn+S0gSMPB2CEIww6fzgYM
	 IL44QwYJfpUTMkUlW26KqNU02OsYuLM6PNyQCrYi3ut2QYGZ3mukEPZATwoyqvBpEKcLI
	 1YUpLGfOTHMp8stVzyoeShyscl/X/K37pzjbQpCRcY5MI6vFnF1ENKuodHzLyEnHIfLVJ
	 D5Hhe3dliFQe/zCeFHD0LLw86GMSJzONMAlwlKnUWeBYGM2gIPFNH/ebVsMoPcpda9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfLB8e0X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B170606A31A;
	Sat, 12 Dec 2026 00:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfLB8e0X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3FBB1F00936;
	Sat, 12 Dec 2026 00:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034980;
	bh=SZT2KPG6j1vekVtHwGEKgFykhMOHe5TTe6wQVz6J66U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RfLB8e0Xs3S0C8eWzjn9ocJ17BrseqqD6fKsuAmxsTW2c1e7rJVsFvMy2XoP8Bncp
	 MWITOGVQA2oTf+5GZpwVxNsNFB3kzzPPvy7GKS0dclncpP9O3sVQZlDo300EnTf5yZ
	 fUllbloBazYL1zJzTggaxbSnZuRh+abxPO7mgOL4PohslXKjIWLOxrasshhZhary4u
	 UdXzXexMw+aAdviuJgCmG0GK1VVjx07xST2B7l26f9Dp4bcai35Gu07PaUTaywofBT
	 4v0I+f9MjgC6sYiOl4xKUSU3ewXlsnKa+20EZ663LDgxy3WERAusSVjIF6vGJLcy30
	 5Iz+zWI24WGNQ==
Message-ID: <sashiko-outbox-264798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v22 24/26] xfs: check and repair the verity
 inode flag state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261211233232.76047-25-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-25-aalbersh@kernel.org>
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
Date: Sat, 12 Dec 2026 00:22:58 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] xfs: xchk_inode_setup_verity() misclassifies bmbt medium
  error (-ENODATA)
- [Medium] xfs: xrep_inode() unmaps verity extents before fixing
  i_nblocks
- [Medium] xfs: race between xrep_inode_clear_verity() and
  fsverity_ensure_verity_info()
- [Medium] xfs: xrep_inode_verity() zaps active verity without MMAPLOCK
  or vi cleanup
- [Low] xfs: xchk_inode_setup_verity() leaves verity_state OK if
  !CONFIG_FS_VERITY
--

commit 8d8629f8ea0328c4c23f855ea1b4beeb94215888
Author: Darrick J. Wong <djwong@kernel.org>

xfs: check and repair the verity inode flag state

This commit adds fsverity flag and metadata validation to inode scrub and
teaches inode repair to clear XFS_DIFLAG2_VERITY and unmap the post-EOF
Merkle tree when verity activation fails.

> diff --git a/fs/xfs/scrub/common.c b/fs/xfs/scrub/common.c
> index cbfe5e6f779df..814ef452022b2 100644
> --- a/fs/xfs/scrub/common.c
> +++ b/fs/xfs/scrub/common.c

[ ... ]

> @@ -1765,3 +1768,87 @@ xchk_inode_count_blocks(
>  	return xfs_bmap_count_blocks(sc->tp, sc->ip, whichfork, nextents,
>  			count);
>  }
> +
> +int
> +xchk_inode_setup_verity(
> +	struct xfs_scrub	*sc)
> +{
> +	struct inode		*inode =3D VFS_I(sc->ip);
> +	int			error;
> +
> +	sc->verity_state =3D XCHK_VERITY_OK;
> +
> +	if (!S_ISREG(inode->i_mode) || xfs_is_internal_inode(sc->ip))
> +		return 0;
> +
> +	if (!fsverity_active(inode))
> +		return 0;

[Severity: Low]
Does this leave sc->verity_state as XCHK_VERITY_OK when CONFIG_FS_VERITY
is disabled?

On a read-only mount of a verity filesystem with CONFIG_FS_VERITY=3Dn,
xfs_diflags_to_iflags() still sets S_VERITY on verity inodes, while
fsverity_active() returns false unconditionally.  xchk_inode_setup_verity()
then returns 0 with XCHK_VERITY_OK instead of XCHK_VERITY_UNCHECKED, so
xchk_inode() omits XFS_SCRUB_OFLAG_WARNING even though this kernel cannot
validate the verity metadata.

Checking IS_VERITY(inode) and setting XCHK_VERITY_UNCHECKED when
!IS_ENABLED(CONFIG_FS_VERITY) would report the unchecked state consistently.

[ ... ]

> +	case -ENODATA:
> +	case -EINVAL:
> +	case -EMSGSIZE:
> +	case -ERANGE:
> +	case -EBADMSG:
> +		if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
> +						   XFS_SICK_INO_BMBTD_ZAPPED)) {
> +			sc->verity_state =3D XCHK_VERITY_BAD_FORK;
> +		} else {
> +			sc->verity_state =3D XCHK_VERITY_BAD_DESC;

[Severity: Medium]
Can a bmbt block medium read error (BLK_STS_MEDIUM -> -ENODATA) be
misclassified as XCHK_VERITY_BAD_DESC here?

When xfs_fsverity_get_descriptor() -> xfs_bmap_last_extent() ->
xfs_iread_extents() hits a medium error reading a bmbt block,
xfs_iread_extents() does not mark XFS_SICK_INO_BMBTD (xfs_metadata_is_sick()
only matches -EFSCORRUPTED and -EFSBADCRC) and propagates -ENODATA directly.
Online repair then treats a storage read error as bad verity metadata; if
the medium error is transient and xfs_bunmapi_range() succeeds, repair
permanently destroys a valid Merkle tree and clears XFS_DIFLAG2_VERITY.

Checking xfs_need_iread_extents(&sc->ip->i_df) before classifying -ENODATA
as XCHK_VERITY_BAD_DESC, or translating disk -ENODATA to -EIO in
xfs_fsverity_get_descriptor(), would avoid this.

> diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
> index a9ccf763c0596..88340f9da9a22 100644
> --- a/fs/xfs/scrub/inode_repair.c
> +++ b/fs/xfs/scrub/inode_repair.c

[ ... ]

> @@ -2198,6 +2260,71 @@ xrep_inode_reset_dquots(
>  # define xrep_inode_reset_dquots(sc)		(0)
>  #endif
> =20
> +STATIC int
> +xrep_inode_clear_verity(
> +	struct xfs_scrub	*sc)
> +{
> +	sc->ip->i_diflags2 &=3D ~XFS_DIFLAG2_VERITY;
> +	inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
> +
> +	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
> +	return xrep_roll_trans(sc);
> +}

[Severity: Medium]
Can clearing S_VERITY here race with a concurrent open(O_RDONLY) in
fsverity_ensure_verity_info() and leave a leaked fsverity_info in
fsverity_info_hash?

xfs_fsverity_get_descriptor() drops XFS_ILOCK_EXCL after checking S_VERITY
and reading the last extent, before calling fsverity_pagecache_read() and
before fsverity_ensure_verity_info() hashes the fsverity_info.  Because
open(O_RDONLY) does not take XFS_IOLOCK or XFS_MMAPLOCK, it can pass the
S_VERITY check and stall on filemap_invalidate_lock_shared() until scrub
teardown:

CPU0 (open O_RDONLY)                  CPU1 (scrub repair)
fsverity_ensure_verity_info()
  xfs_fsverity_get_descriptor()
    xfs_ilock(ILOCK_EXCL)
    check S_VERITY (true)
    xfs_bmap_last_extent()
    xfs_iunlock(ILOCK_EXCL)
                                      xchk_prepare_iscrub()
                                        xchk_ilock(IOLOCK_EXCL)
                                        xchk_inode_setup_verity()
                                          xchk_ilock(MMAPLOCK_EXCL)
                                          truncate_inode_pages()
                                        xchk_ilock(ILOCK_EXCL)
    fsverity_pagecache_read()
      invalidate_lock_shared (waits)
                                      xrep_inode_zap_verity()
                                        xfs_bunmapi_range()
                                        xrep_inode_clear_verity()
                                          clear S_VERITY
                                      xchk_teardown() (unlocks all)
    /* concurrent write now valid */
    reads new descriptor
  fsverity_report_valid_sig()         <-- WARN_ON_ONCE(!IS_VERITY)
  rhashtable_lookup_get_insert_fast() <-- hashed with S_VERITY clear

Because clear_inode() skips fsverity_cleanup_inode() when IS_VERITY(inode)
is false, the hashed fsverity_info leaks across inode eviction with a
dangling inode pointer key.  When xfs_inode_cache later reuses that address
for a larger verity inode, fsverity_get_info() returns the stale entry,
bypassing verification and causing out-of-bounds bitmap accesses on
vi->hash_block_verified in is_hash_block_verified().

[ ... ]

> +STATIC int
> +xrep_inode_verity(
> +	struct xfs_scrub	*sc)
> +{
> +	struct xrep_inode	*ri =3D sc->buf;
> +
> +	/* xchk_inode_setup_verity dropped the Merkle trees in page cache */
> +	if (sc->verity_state =3D=3D XCHK_VERITY_BAD_DESC)
> +		return xrep_inode_zap_verity(sc);
> +
> +	if (ri && ri->zap_verity) {
> +		if (!xrep_inode_can_unmap_verity(sc, ri)) {
> +			xfs_inode_set_eofblocks_tag(sc->ip);
> +			return xrep_inode_clear_verity(sc);
> +		}
> +		return xrep_inode_zap_verity(sc);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
On the ri && ri->zap_verity path, can xrep_inode_verity() unmap post-EOF
extents without XFS_MMAPLOCK_EXCL and clear S_VERITY on an inode that
became validly verity-enabled after xchk_iget()?

When xrep_dinode_size() clears XFS_DIFLAG2_VERITY for an oversized file and
sets ri->zap_verity, xrep_dinode_core() calls xchk_iget() before taking
XFS_IOLOCK_EXCL.  xfs_iget() publishes the inode in pag->pag_ici_root and
unlocks I_NEW, so another thread can truncate the file and run
FS_IOC_ENABLE_VERITY in that window:

CPU0 (scrub repair)                   CPU1 (truncate + enable verity)
xrep_dinode_size()
  ri->zap_verity =3D true
xrep_dinode_core()
  xchk_iget() (publishes sc->ip)
                                      open(), ftruncate()
                                      FS_IOC_ENABLE_VERITY
                                        fsverity_set_info()
                                        set XFS_DIFLAG2_VERITY, S_VERITY
  xchk_ilock(IOLOCK_EXCL)
  xchk_inode_setup_verity()
    fsverity_ensure_verity_info() =3D=3D 0
    verity_state =3D XCHK_VERITY_OK
    (no MMAPLOCK, no page truncate)
xrep_inode_verity()
  if (ri && ri->zap_verity)
    xrep_inode_zap_verity()
      xfs_bunmapi_range()             <-- unmaps active Merkle tree
      xrep_inode_clear_verity()       <-- clears S_VERITY, leaks vi

xrep_inode_verity() enters the ri->zap_verity branch without checking
fsverity_active(VFS_I(sc->ip)).  It unmaps the active Merkle tree without
XFS_MMAPLOCK_EXCL or page-cache truncation and clears S_VERITY without
removing the live fsverity_info from fsverity_info_hash, leaking it with a
dangling inode pointer key on eviction.

[ ... ]

> @@ -2232,6 +2359,10 @@ xrep_inode(
> =20
>  	xfs_trans_ijoin(sc->tp, sc->ip, 0);
> =20
> +	error =3D xrep_inode_verity(sc);
> +	if (error)
> +		return error;
> +
>  	/* If we found corruption of any kind, try to fix it. */
>  	if ((sc->sm->sm_flags & XFS_SCRUB_OFLAG_CORRUPT) ||
>  	    (sc->sm->sm_flags & XFS_SCRUB_OFLAG_XCORRUPT)) {

[Severity: Medium]
Should xrep_inode_verity() run after xrep_inode_problems() repairs
sc->ip->i_nblocks?

An on-disk verity inode can pass xfs_dinode_verify() with an understated
di_nblocks as long as di_nblocks >=3D nextents + naextents.  Because
xrep_inode_verity() calls xfs_bunmapi_range() before
xrep_inode_blockcounts() recomputes i_nblocks, xfs_bmap_del_extent_real()
subtracts the unmapped post-EOF blocks directly from the understated
i_nblocks and commits rolling transactions via xfs_defer_finish().

This can drop i_nblocks below if_nextents + if_anextents or wrap it
unsigned.  A crash before xrep_inode_problems() commits causes log recovery
to fail in xlog_recover_inode_commit_pass2() with -EFSCORRUPTED, and an
error before xrep_inode_blockcounts() completes leaves the invalid i_nblocks
to trigger a filesystem shutdown in xfs_iflush_int().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233232.7604=
7-1-aalbersh@kernel.org?part=3D24
