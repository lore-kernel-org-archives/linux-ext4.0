Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716246;
	b=ZviJAGsoPnk+hLTLwCU7y4qj7dWWwgGcmAO5QSS/5flNGQt6ozCfH/TG7XjZVHUMeat5
	 cMjedIuivhVm1mXUwLAcuCGxzk+k2y7e8FoMTAHHYIpSozm2mY0cwWOajvnqGTAzgGb70
	 uHFi8BNZ8Smtz/NUv1UOoyoFZRkoaTmUm1Y/c/2QVH3J/R/iLHyOx+wBtKkFBciyupnXW
	 rUFPdL/YhU6xY/ccCrvninv4M5n+5UppFqqFp7j/e4Tav9VxuQnoJ2PtpfgcRYiLnXJ3O
	 KqO3A9APIwkRZX34xKxRXk91aC4ram8HNawdDa8eQPtH/Ug4nXDb1q3K6KBvEg5mQtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716246;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=czvkfw37XnAvRhsO2yzK1zDiEagqaaZ2wyiumxbDhYs=;
	b=wfDQ5ibOrArIur9g2f84wDfx2KKt8pVbsc7d97pMeFzk+jt2+M7tjKlqEwSGBVblX5bK
	 zyb3hgGYuonnnvnNN442icccxilgtDuNfOxdrNVVAZSD3hfZMdpAuII0Ue40KFqrA6Wml
	 v6s2Y7xpr0aWMqHfB/mKGbf6haZXOE9Iv/8QpLyjccUijEGl51MveeejZ7yy6LUTg6+su
	 bVOquqMDKozy+aVafRt3HDp9PovQ9PZHQLLPFwA6PDIxbbdM+J83gw5r6Hkly78HhvcgF
	 Uvcw7gznKVTUctE/ICgX3KjHpVwVdzP6c5ic4Ed4y3oVIL6j1en2qr5RLVD6inJmKvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B9B606A333
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B9B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DDD1368CFE; Tue,  8 Dec 2026 08:50:41 +0100 (CET)
Date: Tue, 8 Dec 2026 08:50:41 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	"Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [PATCH v21 21/23] xfs: check and repair the verity inode flag
 state
Message-ID: <20261208075041.GH29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-22-aalbersh@kernel.org> <sashiko-outbox-255396@kernel.org>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-255396@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 11:36:45PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can swallowing -EFBIG here cause online repair to permanently strip fs-verity
> from valid large files?
> 
> On a 64K-page host mounting a 4K-block filesystem with a valid >4.4 TB
> fs-verity file, fsverity_init_merkle_tree_params() returns -EFBIG due to the
> sub-page verified-block bitmap limit (and 32-bit kernels return -EFBIG in
> xfs_fsverity_get_descriptor() past s_maxbytes, whereas xchk_dinode() only
> warns on isize > s_maxbytes).  Returning 0 with fsverity_get_info() still
> NULL makes xchk_inode_verity_broken() return true, so repair clears
> XFS_DIFLAG2_VERITY and S_VERITY and unmaps the Merkle tree and descriptor.

Should we just prevent the mount in this case?

> [Severity: Medium]
> Does this default branch abort inode scrub and repair on valid runtime
> conditions and on -EFSBADCRC?
> 
> xfs_fsverity_get_descriptor() returns -EOPNOTSUPP when sb_blocksize >
> PAGE_SIZE and propagates -EFSBADCRC from xfs_bmap_last_extent().  With
> CONFIG_FS_VERITY_BUILTIN_SIGNATURES, fsverity_verify_signature() can also
> return -EPERM, -ENOKEY, -EKEYREJECTED, -ENOPKG, -EKEYEXPIRED, or
> -EKEYREVOKED.  Any of these aborts xchk_prepare_iscrub() and aborts
> xrep_dinode_core() right after xrep_trans_commit() has committed raw dinode
> updates, skipping xrep_inode_problems(), xrep_inode_unlinked(), and
> xrep_inode_reset_dquots().

Same.

> [Severity: Medium]
> Can a concurrent open() repopulate post-EOF folios after
> truncate_inode_pages() and before xrep_inode_zap_verity() clears S_VERITY?
> 
> xfs_file_open() -> fsverity_ensure_verity_info() ->
> xfs_fsverity_get_descriptor() does not acquire XFS_IOLOCK or
> XFS_MMAPLOCK_SHARED (mapping->invalidate_lock), and drops XFS_ILOCK_EXCL
> before calling fsverity_pagecache_read() -> read_cache_folio().  Both
> xchk_prepare_iscrub() and xrep_dinode_core() sleep in xchk_trans_alloc() and
> dqattach before taking XFS_ILOCK_EXCL:

Looks like this needs a re-check once the ilock has been taken?

> >  	if (flags2 & XFS_DIFLAG2_METADATA) {
> >  		xfs_failaddr_t	fa;
> 
> [Severity: Medium]
> Can xrep_dinode_flags() silently strip a valid XFS_DIFLAG2_VERITY flag and
> orphan the Merkle tree when a user file has a corrupt XFS_DIFLAG2_METADATA
> bit?
> 
> is_meta is computed from the unvalidated dip->di_flags2 before
> xfs_dinode_verify_metadir() checks XFS_DIFLAG2_METADATA.  On a regular
> fs-verity file with a stray XFS_DIFLAG2_METADATA bit, XFS_DIFLAG2_VERITY is
> cleared without setting ri->zap_verity, and XFS_DIFLAG2_METADATA is then
> cleared right below; when the inode reloads with neither S_VERITY nor
> ri->zap_verity set, xrep_inode_verity() leaves the post-EOF Merkle tree
> extents orphaned in the data fork.
> 
> Validating XFS_DIFLAG2_METADATA before computing is_meta avoids this (and the
> nested xfs_has_verity(mp) && S_ISREG(mode) check is already guaranteed by the
> preceding if).

Sounds reasonable.

> [Severity: Medium]
> Is it safe to allocate sc->tp with zero block reservation here when
> ri->zap_verity is set on a bigrtalloc realtime inode (sb_rextsize > 1)?
> 
> When xrep_inode_zap_verity() calls xfs_bunmapi_range() from EOF with
> t_blk_res == 0, __xfs_bunmapi() skips converting a partial leading written
> realtime extent at EOF to unwritten, leaving stale post-EOF blocks exposed to
> a later extending write or truncate.  If a written post-EOF extent ends off
> an sb_rextsize boundary, __xfs_bunmapi() hits ASSERT(tp->t_blk_res > 0) and
> xfs_bmbt_alloc_block() can return -ENOSPC inside a dirty transaction,
> shutting down the filesystem.
> 
> Reserving XFS_DIOSTRAT_SPACE_RES(mp, 0) when ri->zap_verity &&
> xfs_inode_has_bigrtalloc(sc->ip) matches xfs_setattr_size().

Yes, sounds reasonable.

> 
> [Severity: Low]
> Should XFS_DIFLAG2_VERITY be cleared before stripping XFS_DIFLAG2_DAX?
> 
> On a regular DAX file with a stray corrupt XFS_DIFLAG2_VERITY bit,
> xrep_inode_flags() runs before xrep_inode_verity() and strips XFS_DIFLAG2_DAX
> even though the broken verity flag is about to be removed, leaving neither
> flag set (and the non-regular/internal check right below also runs after the
> DAX strip).  Clearing invalid XFS_DIFLAG2_VERITY first and checking
> !xchk_inode_verity_broken(sc->ip) before clearing XFS_DIFLAG2_DAX preserves
> the DAX flag.

Yes.

> [Severity: Low]
> Should xrep_inode_verity() run before xfs_reflink_clear_inode_flag() and
> xrep_inode_problems()?

Yes.

