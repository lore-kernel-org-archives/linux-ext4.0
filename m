Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894146;
	b=yGkT9wiOrbiSrwzcEuGpp5kVMxTLKyC+qIJEnFrN+L9GzXo3mTZNwrrEQiswzreQ92zD
	 bPkKfgr2x6wCk6GdWxPsWrighUACVja0fiJRbyXMxIE3SzW4zh62hWm/tdJRBu1WeoN1H
	 rulxinAKkynmgR0dj4oJyqllmW2KuZDqt2L3+wOFJ/gEFS2xF3lefjlQa+hB5mdZtEIgO
	 zYciUZ+uXyyAqUqDn0QcA/FWKV2yH3B31xvn9i2lYYXegwU2C6gmZLuUrjxbs/ELcxsuw
	 m9WoipdR88OYiH3JdbGnfI9MXMXmEMvGK9QJ536PZ8ACE5HDl2M6hAjDIn1qHibnJpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894146;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vo03055g8/o07eVoTut1UY4DCzCqjGWnGksjvSBk3wY=;
	b=EIBC5/NWV2YH5b8blM9U9QqMd4qfMTKppRhCl04SVy9fl2XrMkFfbIPV9LGCCu5keAnH
	 sjd2d4hksC5BMKZZe/WR30u/W5BTOvAkwThi7DxVGZ473W27w7JVnkrL9p75XptGC0U5g
	 pIzkSve8fctBtbfRNy/h8Da2QAKgGkd6P24WzPFHbxY/4oh5fOqIJjap7//bEvg9hb4Fz
	 oAXJBqF8W6mgo8EOQ8PByVckLTKdZzZkQ+/+VAZL9EiVKEmJ6Iknrz46csoXkU9BmEFUa
	 5mkKBmW0uHdm+DA8YyXh7vnZPADr5PhhvAdUAq72yVA/poT1yaCPFoS4S9fFbm4Alxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBJfA2uv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A17606A327;
	Thu, 10 Dec 2026 09:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBJfA2uv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB441F0092B;
	Thu, 10 Dec 2026 09:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894146;
	bh=vo03055g8/o07eVoTut1UY4DCzCqjGWnGksjvSBk3wY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mBJfA2uvV62qcsgHsHXziAuEYLOqRvE+0qveDd0teQ3hlAcuyvVQflg6DThnzh4hU
	 6sfagH2qp1H4gpx4VS7z6Bc1V3TcZ9j8ue2CKb8gTNqcichKRpw2G2ysTNOJV1JtSL
	 V0LGFbjfIvBH05gMc301VtkEdoYEkEttGdpI0hmxT+I9hhv06RjpBVVlNB9Jx8vx/8
	 Kvq9hLsunCFerzXv9nI3rIXHBaH5yJOCA+gxbFKD/6DJudAMNAEQRM008lMiRy76pQ
	 NVZ1uy+CCcRMyjvymTSHMJIGidNV5b/SfX20OCvALZdItD1yS5PebTuE0Sb5Vevm8x
	 hop9dHH3IkO9g==
Date: Thu, 10 Dec 2026 10:15:41 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com, "Darrick J. Wong" <djwong@kernel.org>, 
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 21/23] xfs: check and repair the verity inode flag
 state
Message-ID: <axmoLy21S_nwGk1F@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-22-aalbersh@kernel.org>
 <sashiko-outbox-255396@kernel.org>
 <20261208075041.GH29399@lst.de>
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
In-Reply-To: <20261208075041.GH29399@lst.de>

On 2026-12-08 08:50:41, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 11:36:45PM +0000, sashiko-bot@kernel.org wrote:
> > [Severity: Medium]
> > Can swallowing -EFBIG here cause online repair to permanently strip fs-verity
> > from valid large files?
> > 
> > On a 64K-page host mounting a 4K-block filesystem with a valid >4.4 TB
> > fs-verity file, fsverity_init_merkle_tree_params() returns -EFBIG due to the
> > sub-page verified-block bitmap limit (and 32-bit kernels return -EFBIG in
> > xfs_fsverity_get_descriptor() past s_maxbytes, whereas xchk_dinode() only
> > warns on isize > s_maxbytes).  Returning 0 with fsverity_get_info() still
> > NULL makes xchk_inode_verity_broken() return true, so repair clears
> > XFS_DIFLAG2_VERITY and S_VERITY and unmaps the Merkle tree and descriptor.
> 
> Should we just prevent the mount in this case?

The EFBIG and EINVAL both could mean corruption or runtime error. I
looked into making fsverity more consistent with returning
corruption vs runtime error codes but it doesn't seem to be that
easily distinguishable. I decided to treat these as corruption and
clear fsverity here as userspace won't be able to use this inode
anyway if getting descriptor fails.

I don't think there's clear condition in what case we should not
mount (or I don't get it what case you're suggesting). Same for
these key errors below/signing.

> 
> > [Severity: Medium]
> > Does this default branch abort inode scrub and repair on valid runtime
> > conditions and on -EFSBADCRC?
> > 
> > xfs_fsverity_get_descriptor() returns -EOPNOTSUPP when sb_blocksize >
> > PAGE_SIZE and propagates -EFSBADCRC from xfs_bmap_last_extent().  With
> > CONFIG_FS_VERITY_BUILTIN_SIGNATURES, fsverity_verify_signature() can also
> > return -EPERM, -ENOKEY, -EKEYREJECTED, -ENOPKG, -EKEYEXPIRED, or
> > -EKEYREVOKED.  Any of these aborts xchk_prepare_iscrub() and aborts
> > xrep_dinode_core() right after xrep_trans_commit() has committed raw dinode
> > updates, skipping xrep_inode_problems(), xrep_inode_unlinked(), and
> > xrep_inode_reset_dquots().
> 
> Same.
> 
> > [Severity: Medium]
> > Can a concurrent open() repopulate post-EOF folios after
> > truncate_inode_pages() and before xrep_inode_zap_verity() clears S_VERITY?
> > 
> > xfs_file_open() -> fsverity_ensure_verity_info() ->
> > xfs_fsverity_get_descriptor() does not acquire XFS_IOLOCK or
> > XFS_MMAPLOCK_SHARED (mapping->invalidate_lock), and drops XFS_ILOCK_EXCL
> > before calling fsverity_pagecache_read() -> read_cache_folio().  Both
> > xchk_prepare_iscrub() and xrep_dinode_core() sleep in xchk_trans_alloc() and
> > dqattach before taking XFS_ILOCK_EXCL:
> 
> Looks like this needs a re-check once the ilock has been taken?

Not sure what to re-check here. The truncation happens in the
beginning of scrub while it holds the XFS_IOLOCK, by the time we get
to the xrep_inode_zap_verity() we now hold XFS_ILOCK. In zap_verity
repair removes fsverity flag and extents. So, we can not truncate
here, that's why it's done in xchk_prepare_iscrub()

I left it like this for now as even if concurrent open re-reads
the pages and then inode grows, the pages would contain fsverity
metadata (which is fine??).

hmm but this will probably expose the issue reported for iomap
zeroing (so maybe it worth zero out the region in else branch)

-- 
- Andrey
