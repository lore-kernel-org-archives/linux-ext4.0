Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681865;
	b=JMS1iJbthbEHaAjwhh2r0y9CduTSIXZZ1m1d0fWZTES/jxlK+qaNHawwvQY7YeQlUTyR
	 VAJau17V7wz3WlhgC3ax+eR+FIvlhEKKSHJP3YnbJ5BeWnY7g8JFS195yeFcGuDoA9pzo
	 +ty1Xi90cngfPQyjpQ6Yaapi52SCkxc3xymsz3OOWrU4sQJIJXxYS4vRDi3eggy5ot9ZP
	 s9yjlHdV1lp8JrukTdwHh3ngc2DGKcnVCmonv7uKRwlYTnjTH9eTbuzQdt5ABWDJo5MEH
	 44YrN3zf+Ra3sn6SyyV8rXnMY3mwcY/1tGURzLT6u4S9v/m8jW3P+vKRmZmileEorWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0f2iCiA/gXBfe1105ICwwPAGT4RmOCagAbUaoZo9uVM=;
	b=c+APpQGLrniO5aJ6V3JzD00+tRHUcxINNIjGW+Igs2t7WPqLPuWOso3YKvuCYATbR+cr
	 csHZNhcP2p8rp94tzFvfUwtsqa9a9H0lO3pV98SwfLlGK/DOwfAJ+pkQTZfWfBFoXrBLS
	 62tJfCMDeCOLnagNvgtIk3uZO69ByRdU1m4LR1YsKiWEeUU01sH3akfWYzbx9QU4e0Iwt
	 399S0T8Quc21mmaXU1t6a4vbfvedljUMCJCXnEbyfESqP4V+Hj+x6OJum8xS+zadKjJg1
	 STGg7Nw0ioridE6m2uqpOd3LIGBekLRAXqCzTx6ruw3VRWBgTgt5wkZCe2fUdozdAlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmO5m10T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F26606A330;
	Mon,  7 Dec 2026 22:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmO5m10T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 505BF1F00A04;
	Mon,  7 Dec 2026 22:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681864;
	bh=0f2iCiA/gXBfe1105ICwwPAGT4RmOCagAbUaoZo9uVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lmO5m10TNtBAL2Tr2ldmHVgFN/oSRQAQYr8msNSajAWF0hahA3yRDAJeCZWZiPL4q
	 tmAniIOKwWxOxOLd1ND+5hwwQDfYssl70KdAnHNi1ZSS7nL6r/sdJ4781/JETdtj16
	 xIJq8uLYowuwB8oU5CKUk2dBrG7sWzQvTEDarO+L/UNqljUGmWbp9RPmcTa9UQoKHb
	 92PLRQ9wv5jIHKTivt+qenxf3if6TU9vBEEbB6HMC+srP3QOVYqgCtOna/zshWYh53
	 8RaSVc/+4JF1khH7CZrUPlXY+iL4wTO4OpkJZeoVidMvV+reBP7+g3ggZleSDlzbgx
	 ZQW/93JKcVRQA==
Message-ID: <sashiko-outbox-255262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 16/23] xfs: add fs-verity support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-17-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-17-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:17:43 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] xfs: xfs_diflags_to_iflags() transiently clears S_VERITY in
  fileattr_set
- [Medium] xfs: uninitialized folio cached on hole in
  xfs_fsverity_get_descriptor()
- [Medium] xfs: unlocked xfs_fsverity_write_merkle() races with scrub
  and pNFS
- [Medium] xfs: broken error rollback in xfs_fsverity_reset_inode()
- [Medium] xfs: 32-bit pgoff_t overflow in xfs_fsverity_read_merkle()
- [Medium] xfs: unconditional xfs_trans_set_sync() in
  xfs_fsverity_end_enable()
- [Low] xfs: off-by-one s_maxbytes check in
  xfs_fsverity_get_descriptor()
--

commit 2797c3e22f227fa5661ab2a3e19ce9c18b9441ce
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: add fs-verity support

This commit implements XFS fs-verity operations to store and read the
Merkle tree and verity descriptor in the data fork past EOF, and restricts
incompatible fileattr changes on verity inodes.

> diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
> index e6a8665e8ab2e..28b6656393bd0 100644
> --- a/fs/xfs/xfs_fsverity.c
> +++ b/fs/xfs/xfs_fsverity.c

[ ... ]

> +	/*
> +	 * Make sure we can open large file on a 32-bit kernel
> +	 */
> +	if (rec.br_startoff + rec.br_blockcount >
> +			XFS_B_TO_FSB(mp, inode->i_sb->s_maxbytes))
> +		return -EFBIG;
> +
> +	last_block_offset =3D
> +		XFS_FSB_TO_B(mp, rec.br_startoff + rec.br_blockcount);
> +	if (last_block_offset <=3D xfs_fsverity_metadata_offset(ip))
> +		return -ENODATA;
> +
> +	desc_size_pos =3D last_block_offset - sizeof(__be32);
> +	error =3D fsverity_pagecache_read(inode, (char *)&d_desc_size,
> +			sizeof(d_desc_size), desc_size_pos);
> +	if (error)
> +		return error;
> +
> +	desc_size =3D be32_to_cpu(d_desc_size);
> +	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE))
> +		return -ERANGE;
> +	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos))
> +		return -ERANGE;

[Severity: Low]
Should the s_maxbytes check use XFS_B_TO_FSBT() instead of XFS_B_TO_FSB()?

On 64-bit kernels where s_maxbytes is LLONG_MAX, XFS_B_TO_FSB() rounds up
to 1ULL << (63 - sb_blocklog).  If a corrupted extent ends at that block,
XFS_FSB_TO_B() shifts into the sign bit of xfs_fsize_t and the subsequent
read overflows signed loff_t in fsverity_pagecache_read() and
xfs_iomap_end_fsb().

last_block_offset is also declared as block-offset type xfs_fileoff_t
despite holding a byte offset.

In addition, the XFS_IS_CORRUPT() checks here (and the desc_pos check
below) return -ERANGE instead of -EFSCORRUPTED, conflating on-disk
corruption with the caller-buffer-too-small -ERANGE return code.

[ ... ]

> +	desc_pos =3D round_down(desc_size_pos - desc_size, blocksize);
> +	if (desc_pos < xfs_fsverity_metadata_offset(ip))
> +		return -ERANGE;
> +
> +	error =3D fsverity_pagecache_read(inode, buf, desc_size, desc_pos);

[Severity: Medium]
Can fsverity_pagecache_read() cache uninitialized kernel page memory as
uptodate in inode->i_mapping here?

On first open of an S_VERITY inode, xfs_fsverity_get_descriptor() runs
while fsverity_get_info(inode) is still NULL.  For any hole at or past
xfs_fsverity_metadata_offset(ip), xfs_bmbt_to_iomap() sets
IOMAP_F_FSVERITY, so iomap_read_folio_iter() takes the fs-verity hole
branch:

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

Because ctx->vi is NULL, neither fsverity_fill_zerohash() nor
folio_zero_range() runs before the range is marked uptodate.  On
sub-page-block filesystems this leaves uninitialized tail bytes past
last_block_offset marked uptodate in the descriptor folio, and on a
corrupted image where [desc_pos, last_block_offset) spans a hole,
FS_IOC_READ_VERITY_METADATA can return uninitialized kernel memory to
userspace.

[ ... ]

> +	/*
> +	 * Ensure that we've persisted the verity information before we enable
> +	 * it on the inode and tell the caller we have sealed the inode.
> +	 */
> +	ip->i_diflags2 |=3D XFS_DIFLAG2_VERITY;
> +
> +	xfs_trans_log_inode(tp, ip, XFS_ILOG_CORE);
> +	xfs_trans_set_sync(tp);

[Severity: Medium]
Does xfs_trans_set_sync(tp) need to be unconditional here (and in
xfs_fsverity_reset_inode()) instead of gated on xfs_has_wsync(mp)?

Unconditional XFS_TRANS_SYNC forces a synchronous CIL push, data cache
flush, and iclog write wait on every FS_IOC_ENABLE_VERITY call, turning
bulk enablement workloads into a synchronous barrier storm and stalling
concurrent CIL commits.

Crash consistency is already preserved without it because data, Merkle
tree, descriptor writeback, and xfs_free_eofblocks() complete before
tr_ichange is logged, and CIL checkpoints commit in order.  Other
per-inode XFS ioctls such as xfs_ioctl_setattr_get_trans() only set
XFS_TRANS_SYNC when xfs_has_wsync(mp) is enabled.

> +	error =3D xfs_trans_commit(tp);
> +	xfs_iunlock(ip, XFS_ILOCK_EXCL);
> +	if (error)
> +		goto out;
> +
> +	inode_set_flags(inode, S_VERITY, S_VERITY);
> +	return error;
> +
> +out:
> +	error2 =3D xfs_fsverity_reset_inode(ip);

[Severity: Medium]
If xfs_trans_commit(tp) fails here, does XFS_DIFLAG2_VERITY remain set in
memory on ip->i_diflags2?

When xfs_trans_commit() fails, the filesystem shuts down and
xfs_fsverity_reset_inode() returns early from
xfs_fsverity_delete_metadata() before reaching ip->i_diflags2 &=3D
~XFS_DIFLAG2_VERITY.  That leaves XFS_DIFLAG2_VERITY stale on the in-core
inode while S_VERITY is unset, so xfs_fileattr_get() and
xfs_ioctl_setattr_check_verity() misclassify the inode as a verity file.

Conversely, on every earlier failure path (such as desc =3D=3D NULL or
descriptor write failure), neither S_VERITY nor XFS_DIFLAG2_VERITY was
ever set, yet xfs_fsverity_reset_inode() still allocates and synchronously
commits a tr_ichange transaction to clear an already-unset flag.  Clearing
ip->i_diflags2 under XFS_ILOCK_EXCL on commit failure and calling only
xfs_fsverity_delete_metadata() on rollback avoids both issues.

[ ... ]

> +static struct page *
> +xfs_fsverity_read_merkle(
> +	struct inode		*inode,
> +	pgoff_t			index)
> +{
> +	index +=3D xfs_fsverity_metadata_offset(XFS_I(inode)) >> PAGE_SHIFT;
> +
> +	return generic_read_merkle_tree_page(inode, index);
> +}
> +
> +/*
> + * Retrieve a merkle tree block.
> + */
> +static void
> +xfs_fsverity_readahead_merkle_tree(
> +	struct inode		*inode,
> +	pgoff_t			index,
> +	unsigned long		nr_pages)
> +{
> +	index +=3D xfs_fsverity_metadata_offset(XFS_I(inode)) >> PAGE_SHIFT;
> +
> +	generic_readahead_merkle_tree(inode, index, nr_pages);
> +}

[Severity: Medium]
Can this pgoff_t addition overflow on 32-bit kernels and wrap Merkle tree
lookups into regular file data pages?

xfs_fsverity_begin_enable() caps i_size at
XFS_FSVERITY_LARGEST_FILE_FSB(mp) (~8 TiB on 32-bit), but
xfs_fsverity_get_descriptor() only bounds the last extent against
s_maxbytes (~16 TiB).  On a crafted or corrupted image with i_size near
16 TiB, adding xfs_fsverity_metadata_offset(ip) >> PAGE_SHIFT to index
wraps 32-bit pgoff_t into [0, i_size), causing data pages to be read as
Merkle tree pages, marked PG_checked, or self-deadlocked on a locked data
folio undergoing verification.

Checking inode->i_size against XFS_FSVERITY_LARGEST_FILE_FSB(mp) in
xfs_fsverity_get_descriptor() prevents the wrap.

[ ... ]

> +static int
> +xfs_fsverity_write_merkle(
> +	struct file		*file,
> +	const void		*buf,
> +	u64			pos,
> +	unsigned int		size,
> +	const u8		*zero_digest,
> +	unsigned int		digest_size)
> +{
> +	struct inode		*inode =3D file_inode(file);
> +	struct xfs_inode	*ip =3D XFS_I(inode);
> +	loff_t			position =3D pos +
> +		xfs_fsverity_metadata_offset(ip);
> +
> +	if (position + size > inode->i_sb->s_maxbytes)
> +		return -EFBIG;
> +
> +	if (xfs_fsverity_is_hashes_of_zeroed_blocks(ip, buf, size, zero_digest,
> +						    digest_size))
> +		return 0;
> +
> +	return iomap_fsverity_write(file, position, size, buf,
> +			xfs_buffered_write_iomap_next,
> +			&xfs_iomap_write_ops);
> +}

[Severity: Medium]
Can unlocked buffered writes here race with online BMBT repair and pNFS
block layout mapping?

enable_verity() drops inode_lock() across build_merkle_tree(), so
xfs_fsverity_write_merkle() creates delalloc extents and dirties folios
without holding XFS_IOLOCK_EXCL or XFS_MMAPLOCK_EXCL.  Neither
xchk_setup_inode_bmap() nor xfs_fs_map_blocks() checks
fsverity_is_building(), so both rely on those locks to keep writers out
between flushing/invalidating the page cache and taking XFS_ILOCK_EXCL:

CPU0 (FS_IOC_ENABLE_VERITY)         CPU1 (BMBT repair)
build_merkle_tree()
  /* no IOLOCK or MMAPLOCK */
                                    xchk_setup_inode_bmap()
                                      xfs_ilock(IOLOCK_EXCL | MMAPLOCK_EXCL)
                                      filemap_fdatawrite() / fdatawait()
                                      invalidate_inode_pages2()
  xfs_fsverity_write_merkle()
    iomap_fsverity_write()
      /* adds delalloc + dirty */
                                      xfs_ilock(ILOCK_EXCL)
                                    xrep_bmap_build_new_fork()
                                      xfs_bmbt_commit_staged_btree()
                                        <-- drops live delalloc extents

Replacing the data fork from on-disk rmap records while live in-memory
delalloc extents exist corrupts ip->i_delayed_blks accounting and silently
drops Merkle tree blocks.  The same window in xfs_fs_map_blocks() for
read-only pNFS layouts can hit WARN_ON_ONCE(-EBUSY) in
invalidate_inode_pages2() or ASSERT(imap.br_startblock !=3D DELAYSTARTBLOCK=
).

[ ... ]

> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index c76e36dadf952..516b25313ea23 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c

[ ... ]

> @@ -748,6 +749,42 @@ xfs_ioctl_setattr_check_projid(
>  	return 0;
>  }
> =20
> +static int
> +xfs_ioctl_setattr_check_verity(
> +	struct xfs_inode	*ip,
> +	struct file_kattr	*fa)
> +{
> +	struct xfs_mount	*mp =3D ip->i_mount;
> +	bool			verity =3D IS_VERITY(VFS_IC(ip)) ||
> +			(ip->i_diflags2 & XFS_DIFLAG2_VERITY);
> +
> +	if (!verity && !fsverity_is_building(VFS_I(ip)))
> +		return 0;

[Severity: High]
Allowing xfs_fileattr_set() on a live verity inode calls
xfs_ioctl_setattr_xflags() -> xfs_diflags_to_iflags(); can that
transiently clear S_VERITY for concurrent lockless readers?

xfs_diflags_to_iflags() in fs/xfs/xfs_iops.c clears and re-sets
inode->i_flags in two non-atomic steps rather than using
inode_set_flags():

CPU0 (FS_IOC_SETFLAGS)              CPU1 (open / read)
xfs_fileattr_set()
  xfs_ioctl_setattr_xflags()
    xfs_diflags_to_iflags()
      inode->i_flags &=3D
        ~(... | S_VERITY);
                                    fsverity_file_open() /
                                    xfs_file_read_iter()
                                      IS_VERITY(inode) =3D=3D 0
                                        <-- bypasses verity checks
      inode->i_flags |=3D flags;

Because fsverity_file_open(), xfs_file_read_iter(), and
xfs_get_iomap_read_ops() check IS_VERITY(inode) locklessly, an
unprivileged file owner calling FS_IOC_SETFLAGS (for example toggling
FS_NOATIME_FL) can open a window where a concurrent open(O_RDWR) mutates
a sealed verity file or a read bypasses Merkle-tree verification.

Updating inode->i_flags atomically via inode_set_flags() avoids the
transient clear and also prevents clobbering concurrent atomic updates to
inode->i_flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D16
