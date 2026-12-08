Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716318;
	b=YYPCwQAHSFyk9TyR9r/Fzg5peTZ27bi1Hov5XJeqx6drbIBRaaKQ2bWJzeK94BKs8zhf
	 KPRQT2E43RKrcacur+I+0voS/bvpZvuMpj2cYsuM1seGd+84He2xGH05XG2FYqDBJwN4P
	 rl1Ol/zhqjyXKbTana3UiDgftfgv1Srd6bPK7kxqJPD4sg8ajldyW8sRMznD+meI8QR+a
	 M+G4v4pygWXASqPHkUVLOGAjink6WgGZD0rut7qi7ytCp+AYg/gMgilCKf7f67CWCWL7t
	 aKh4RxauYlCnOm9uCsCvk+SiVOWLsbo6EYEiGoFyZDS+IgUYBO/Bj6MfIm/7tDyBuoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716318;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=o3pU7pQ2FLarV6d5WU299fKW7TNaD/zYv3Gsrf/Xp20=;
	b=oNyF0UiB8/ct6ADauX05cwXdGlAHFR0aNP6OMb0ex2UwzaBI7eEAiPwpYzm9nH4O6SZZ
	 NUdeIWZh37TkawTjK6znp2xu6gpn8T43oyBFcV1G6Fu0NhNJHh5yNkqEErPgD5VOH1Tq3
	 OBDgt3hYJ2kVxTNqWU3AyBV6Yzp9u6Ny7p1S77xewX/cdWJxHYX2diwJl7uURW4DqUijc
	 W/4+jw1bgD06Wp0bHiTtdBq9KaA47HYGefJWKo5BLAchSDC1DLAcbOxsQ1LhqxEsg/Vga
	 1vG07X6VwSTGR9awfALFLIPkQH4qi3UcxQJnSlOntfByI1KiUD9X+aLPYPNWRLalzkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B3C606A32F
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B3C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DA28768CFE; Tue,  8 Dec 2026 08:51:53 +0100 (CET)
Date: Tue, 8 Dec 2026 08:51:53 +0100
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
Subject: Re: [PATCH v21 22/23] xfs: introduce health state for corrupted
 fsverity metadata
Message-ID: <20261208075153.GI29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-23-aalbersh@kernel.org> <sashiko-outbox-255415@kernel.org>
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
In-Reply-To: <sashiko-outbox-255415@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 11:50:36PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] xfs: XFS_SICK_INO_FSVERITY is never cleared by online scrub
>   or repair
> - [Medium] xfs: xfs_fsverity_get_descriptor() races with online verity
>   repair
> - [Medium] xfs: XFS_B_TO_FSB() ceiling check in
>   xfs_fsverity_get_descriptor() overflows
> - [Low] xfs: undersized verity descriptor skips XFS_SICK_INO_FSVERITY
>   reporting
> --
> 
> commit 7de81c5ec6f38c746b84d4e1dcb1fbaa23307381
> Author: Andrey Albershteyn <aalbersh@kernel.org>
> 
> xfs: introduce health state for corrupted fsverity metadata
> 
> This commit adds XFS_SICK_INO_FSVERITY and XFS_BS_SICK_FSVERITY health
> flags, maps them for bulkstat reporting, and marks inodes sick when
> xfs_fsverity_get_descriptor() encounters corrupted descriptor metadata.
> 
> > diff --git a/fs/xfs/libxfs/xfs_health.h b/fs/xfs/libxfs/xfs_health.h
> > index 1d45cf5789e86..932b447190da7 100644
> > --- a/fs/xfs/libxfs/xfs_health.h
> > +++ b/fs/xfs/libxfs/xfs_health.h
> > @@ -104,6 +104,7 @@ struct xfs_rtgroup;
> >  /* Don't propagate sick status to ag health summary during inactivation */
> >  #define XFS_SICK_INO_FORGET	(1 << 12)
> >  #define XFS_SICK_INO_DIRTREE	(1 << 13)  /* directory tree structure */
> > +#define XFS_SICK_INO_FSVERITY	(1 << 14)  /* fsverity metadata */
> 
> [Severity: Medium]
> Does online scrub or repair ever clear XFS_SICK_INO_FSVERITY?
> 
> Online repair fixes broken fsverity metadata under XFS_SCRUB_TYPE_INODE,
> where xchk_prepare_iscrub() -> xchk_inode_setup_verity() sets
> XFS_SICK_INO_FSVERITY via xfs_fsverity_get_descriptor() and
> xrep_inode_zap_verity() removes the broken verity state.
> 
> On the clean post-repair re-scrub, xchk_update_health() only clears
> XFS_SICK_INO_CORE and XFS_SICK_INO_FORGET because type_to_health_flag[]
> has no entry for XFS_SICK_INO_FSVERITY and nothing calls
> xchk_mark_healthy_if_clean() for it.
> 
> The repaired inode then stays marked sick until unmount, preventing normal
> reclaim in xfs_reclaim_igrab().  When it is later inactivated,
> xfs_inactive_health() sees XFS_SICK_INO_FSVERITY without
> XFS_SICK_INO_FORGET and falsely marks the AG sick with XFS_SICK_AG_INODES.

Yes, looks like this needs clearing.

> [Severity: Medium]
> Could XFS_FSB_TO_B() overflow signed int64_t here on a 64-bit kernel?
> 
> The -EFBIG check right above this uses ceiling XFS_B_TO_FSB(mp,
> inode->i_sb->s_maxbytes).  When s_maxbytes is LLONG_MAX, XFS_B_TO_FSB()
> rounds up to 1ULL << (63 - sb_blocklog), so a crafted on-disk extent
> ending at that block passes the check.
> 
> XFS_FSB_TO_B() then shifts into the sign bit of xfs_fsize_t (signed
> left-shift undefined behavior), setting last_block_offset to
> 0x8000000000000000 and desc_size_pos to 0x7ffffffffffffffc, which later
> overflows signed loff_t to LLONG_MIN in xfs_iomap_end_fsb() and
> fsverity_pagecache_read().  Using floor XFS_B_TO_FSBT() in the -EFBIG
> check rejects such extents.

Yes, looks like another case for XFS_B_TO_FSBT.

> [Severity: Low]
> Should desc_size also be checked against sizeof(struct
> fsverity_descriptor) before returning on a buf_size == 0 probe?

Sounds reasonable.

