Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715899;
	b=GXoe1rO7cYrVazfDFMkTB6oZrC/XWN3lqJOARDZtQgxvrn893cTYCTiaudaT+f7TthJw
	 TyIzIB30xagrEp5ZIldyF3oh0rGBjNwgIhJvVhGIDDCY+RG3yeZHrHLe6KDvFbAtscJxv
	 NT/R2n3mI2YdLOR3A75rIWiX7qoNNSW5isi5S9AmSgX9LTJv5m5jVtZUjuwXlwEQxpuMu
	 twPcAXqo4C32GXQYHPLdobV6e/wbMKXUtEZLzaUL8sAVuZ59E9xtfNbTppjdBLF+LClh7
	 9gbX7LhFxWXGYUoskwmXdk+0i6XvuLn3XZy8JjG+/WCC6vJMTlTZjdGwTRnr+bFQvng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715899;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=lOYXkZ7MxCskNzd1qgjyVdjNEOOZuMRlzNm45m4Nd4w=;
	b=QwvQORzbogp4Hz3DRay7BdSV3RGOtnonzpczUPaKmz2yszSW7Z0ZlPnyemYUa9/wfRRG
	 aSFlXBaW+tsOT9EFd47O8gqpJJrhqgaCaBvj/oAkdQfj2ur1ZRJs7B1UOUrsJoWpsnPS8
	 L+ukS2IGE3NWxzqP3FF9D2/QIGiIfx1YLmQtMBIFenMp40LAxXFabpm4Z+9ViMLdMqOIH
	 3ECxJIcX5KO5mjguBiVMf0GAxtcy4Re7R9KYPkmb/fURm9d3kkH5Yy2Vg2cOD/LvUYzSt
	 vN9yDoFQu8LNq3bbxikNrHJe3H8XjKdjioXM0Qiyj+gdpbkGLSQevxILFenuM+2EukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E79606A32D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E79606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8052E68CFE; Tue,  8 Dec 2026 08:44:54 +0100 (CET)
Date: Tue, 8 Dec 2026 08:44:54 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev, Eric Biggers <ebiggers@kernel.org>
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 16/23] xfs: add fs-verity support
Message-ID: <20261208074454.GE29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-17-aalbersh@kernel.org> <sashiko-outbox-255262@kernel.org>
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
In-Reply-To: <sashiko-outbox-255262@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

[Eric: I've got a question for you below near the end of the mail]

On Mon, Dec 07, 2026 at 10:17:43PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should the s_maxbytes check use XFS_B_TO_FSBT() instead of XFS_B_TO_FSB()?

Yes.

> > +	/*
> > +	 * Ensure that we've persisted the verity information before we enable
> > +	 * it on the inode and tell the caller we have sealed the inode.
> > +	 */
> > +	ip->i_diflags2 |= XFS_DIFLAG2_VERITY;
> > +
> > +	xfs_trans_log_inode(tp, ip, XFS_ILOG_CORE);
> > +	xfs_trans_set_sync(tp);
> 
> [Severity: Medium]
> Does xfs_trans_set_sync(tp) need to be unconditional here (and in
> xfs_fsverity_reset_inode()) instead of gated on xfs_has_wsync(mp)?
> 
> Unconditional XFS_TRANS_SYNC forces a synchronous CIL push, data cache
> flush, and iclog write wait on every FS_IOC_ENABLE_VERITY call, turning
> bulk enablement workloads into a synchronous barrier storm and stalling
> concurrent CIL commits.
> 
> Crash consistency is already preserved without it because data, Merkle
> tree, descriptor writeback, and xfs_free_eofblocks() complete before
> tr_ichange is logged, and CIL checkpoints commit in order.  Other
> per-inode XFS ioctls such as xfs_ioctl_setattr_get_trans() only set
> XFS_TRANS_SYNC when xfs_has_wsync(mp) is enabled.

Sounds sensible, and unless my reading of the ext4 code is wrong, it
also does not force a sychronous commit.

> [Severity: Medium]
> If xfs_trans_commit(tp) fails here, does XFS_DIFLAG2_VERITY remain set in
> memory on ip->i_diflags2?
> 
> When xfs_trans_commit() fails, the filesystem shuts down and
> xfs_fsverity_reset_inode() returns early from
> xfs_fsverity_delete_metadata() before reaching ip->i_diflags2 &=
> ~XFS_DIFLAG2_VERITY.  That leaves XFS_DIFLAG2_VERITY stale on the in-core
> inode while S_VERITY is unset, so xfs_fileattr_get() and
> xfs_ioctl_setattr_check_verity() misclassify the inode as a verity file.
> 
> Conversely, on every earlier failure path (such as desc == NULL or
> descriptor write failure), neither S_VERITY nor XFS_DIFLAG2_VERITY was
> ever set, yet xfs_fsverity_reset_inode() still allocates and synchronously
> commits a tr_ichange transaction to clear an already-unset flag.  Clearing
> ip->i_diflags2 under XFS_ILOCK_EXCL on commit failure and calling only
> xfs_fsverity_delete_metadata() on rollback avoids both issues.

Yeah, this looks right.

> [Severity: Medium]
> Can this pgoff_t addition overflow on 32-bit kernels and wrap Merkle tree
> lookups into regular file data pages?
> 
> xfs_fsverity_begin_enable() caps i_size at
> XFS_FSVERITY_LARGEST_FILE_FSB(mp) (~8 TiB on 32-bit), but
> xfs_fsverity_get_descriptor() only bounds the last extent against
> s_maxbytes (~16 TiB).  On a crafted or corrupted image with i_size near
> 16 TiB, adding xfs_fsverity_metadata_offset(ip) >> PAGE_SHIFT to index
> wraps 32-bit pgoff_t into [0, i_size), causing data pages to be read as
> Merkle tree pages, marked PG_checked, or self-deadlocked on a locked data
> folio undergoing verification.
> 
> Checking inode->i_size against XFS_FSVERITY_LARGEST_FILE_FSB(mp) in
> xfs_fsverity_get_descriptor() prevents the wrap.

More theoretical, but this looks like a useful sanity check.

> > +	if (xfs_fsverity_is_hashes_of_zeroed_blocks(ip, buf, size, zero_digest,
> > +						    digest_size))
> > +		return 0;
> > +
> > +	return iomap_fsverity_write(file, position, size, buf,
> > +			xfs_buffered_write_iomap_next,
> > +			&xfs_iomap_write_ops);
> > +}
> 
> [Severity: Medium]
> Can unlocked buffered writes here race with online BMBT repair and pNFS
> block layout mapping?
> 
> enable_verity() drops inode_lock() across build_merkle_tree(), so
> xfs_fsverity_write_merkle() creates delalloc extents and dirties folios
> without holding XFS_IOLOCK_EXCL or XFS_MMAPLOCK_EXCL.  Neither
> xchk_setup_inode_bmap() nor xfs_fs_map_blocks() checks
> fsverity_is_building(), so both rely on those locks to keep writers out
> between flushing/invalidating the page cache and taking XFS_ILOCK_EXCL:

Err, yes.  The decision to not hold the inode_lock in enable_verity
does look quite sketchy to me.  Eric, how much of a real life concern
are things like chown while building the merkle tree?

For now I feel like trying to fix this in XFS without an agreement
from the core code is iffy, so I don't think we should block the
series on it, but we need to keep it on our mind.

