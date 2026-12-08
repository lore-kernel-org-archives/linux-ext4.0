Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689162;
	b=rEkrs2BdlY2l0aufMIqF4RSn4oY7I+eiZhmyNtMXpJ9U7MKc72MJ2ysHhCOWnYX7QQtX
	 ASBdNiBjQ8VenoaLg4LLY0lCk28/8SsJaH0WKH+rQXNwkRk8FBu5BPMorz4m1tkXvMOa5
	 PiQZ2kuck5cra01M9MLizUTjlhmbi6qVEc1up8nKNmdCkuj4wR2GCb1XsA+6oAIV1huf8
	 sOfk2EENiYdEyIxkpKRK+SdbKlfhE8KxGXhGj7Cy+6vbEEPkQRpNTdn2vbaN0EICYN4gf
	 mJYyK+o8GW7rl07+ueLZ+df1XjAYLPzzWMESN4aiPKqUM1IQVXMHXiNoU6WMZS3pFkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ta5qVPh/a0I3REW5Srz52ArQa3QBE2K2qb21KwD1mLo=;
	b=4fq12M4fzpjs4a06d7HC7isVo05HISThLlLuNWw2Xq6YGwLIJ3fTeMqjq+wu6W0BXl8y
	 1hjE11XBVI7lTsWxY2KXqxQyqhZPnQir/K9dyRLLHMc7iPNI5/SruYZb95RMinjUboaQ+
	 bWXs9TXs6wx3ETdnIgdprtX1Tfi9ZZOZSJISArJv+Es6i6jYOIFy7CtPIxAg84GBAJgk2
	 dttOpvjfOajw3HeXIPv0VjkQ0kBaiXIsBquZ9Rc3cr0tbMOndTAWCVlQyxXbi8X3TCm3w
	 dBzeFvD3PCJHYMrTtYeIMlXpr+wB+MQdReWPkBApPvR1H8L21CIAN7RRVJRrk7QJRUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNOnANyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A7F606A32D;
	Tue,  8 Dec 2026 00:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNOnANyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A581F00A04;
	Tue,  8 Dec 2026 00:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689161;
	bh=Ta5qVPh/a0I3REW5Srz52ArQa3QBE2K2qb21KwD1mLo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eNOnANyPd8sxShY7/JFQQyhJJlLRmKWqJVnofK7K8Jlb5yjXtRuiDaX6XPlcb03oN
	 vq3qwIbZYBJGTzqAw4lomyW0SZvFQSnBSeWu6O9NExbxFSbuGTZBKI5GtExWNJOZXh
	 gFbTM61ihRQXE9Jc+HI1IwNY5YR1Q/HYq30LdNAwWnChf4CoM7UFw8EzSrF9vEB8lN
	 iOEl9V1DsrwjKZaGagezI9KqtvvXMi32kzcGFFzKMEfH6zEAf+4y3h8Op73VdQu49h
	 6jDJD1PTH2t7QoGXamTt2MiCRtMHJI3jmSelqC3vB5BXwi8t4e5G5kdm6fFedE199g
	 LdB70y2SRJeXQ==
Message-ID: <sashiko-outbox-255457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 23/23] xfs: enable ro-compat fs-verity flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-24-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-24-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:19:20 +0000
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
- [High] xfs: transient clearing of S_VERITY in xfs_diflags_to_iflags()
- [High] xfs: pNFS layouts bypass fs-verity protections in
  xfs_fs_map_blocks()
- [Medium] xfs: missing XFS_SICK_INO_FSVERITY clearing in xchk_inode()
  and repair
- [Medium] xfs: missing XFS_MMAPLOCK_SHARED in
  xfs_fsverity_get_descriptor()
- [Medium] xfs: 32-bit pgoff_t wraparound in xfs_fsverity_read_merkle()
- [Medium] iomap: iomap_read_folio_iter() marks unzeroed fsverity holes
  uptodate
- [Medium] xfs: lockless xfs_fsverity_write_merkle() races with online
  bmap repair
--

commit 98bc0833a764e92ade4506fd3fdce35a0fbcbe14
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: enable ro-compat fs-verity flag

This commit adds XFS_SB_FEAT_RO_COMPAT_VERITY to XFS_SB_FEAT_RO_COMPAT_ALL
when CONFIG_FS_VERITY is enabled, allowing read-write mounts of XFS
filesystems with fs-verity enabled.

> diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
> index e6711a4868834..692c72aec986a 100644
> --- a/fs/xfs/libxfs/xfs_format.h
> +++ b/fs/xfs/libxfs/xfs_format.h
> @@ -375,11 +375,23 @@ xfs_sb_has_compat_feature(
>  #define XFS_SB_FEAT_RO_COMPAT_REFLINK  (1 << 2)		/* reflinked files */
>  #define XFS_SB_FEAT_RO_COMPAT_INOBTCNT (1 << 3)		/* inobt block counts */
>  #define XFS_SB_FEAT_RO_COMPAT_VERITY   (1 << 4)		/* fs-verity */
> +
> +/*
> + * Kernels built without fs-verity support don't know how to work with
> + * fs-verity inodes, so don't claim the feature is supported.
> + */
> +#ifdef CONFIG_FS_VERITY
> +# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	XFS_SB_FEAT_RO_COMPAT_VERITY
> +#else
> +# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	0
> +#endif
> +
>  #define XFS_SB_FEAT_RO_COMPAT_ALL \
>  		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
>  		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
> -		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
> -		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
> +		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
> +		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
> +		 XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN)

[Severity: High]
Now that read-write mounts of fs-verity filesystems are enabled, can
xfs_diflags_to_iflags() transiently clear S_VERITY and allow a writable open
on a sealed fs-verity file?

xfs_ioctl_setattr_xflags() calls xfs_diflags_to_iflags(ip, false) on live
fs-verity inodes when an unprivileged file owner updates non-layout flags
such as FS_NOATIME_FL via FS_IOC_SETFLAGS or FS_IOC_FSSETXATTR.
xfs_diflags_to_iflags() clears S_VERITY and re-sets it in two non-atomic
stores, while do_dentry_open() -> xfs_file_open() -> fsverity_file_open()
checks IS_VERITY(inode) without holding XFS_IOLOCK, XFS_MMAPLOCK, or
XFS_ILOCK:

CPU0                                 CPU1
xfs_ioctl_setattr_xflags()
  xfs_diflags_to_iflags()
    inode->i_flags &=3D ~(...|S_VERITY)
                                     do_dentry_open()
                                       xfs_file_open()
                                         fsverity_file_open()
                                           IS_VERITY(inode) =3D=3D false
                                             <-- skips FMODE_WRITE check
    inode->i_flags |=3D flags

If CPU1 observes S_VERITY cleared, __fsverity_file_open() is skipped and a
writable file descriptor is granted on the sealed verity file.  Avoid
masking off S_VERITY in xfs_diflags_to_iflags() and update inode->i_flags
atomically with inode_set_flags().

[Severity: High]
Do pNFS block and SCSI layouts bypass fs-verity protections in
xfs_fs_map_blocks()?

xfs_fs_map_blocks() rejects realtime and reflink inodes with -ENXIO, but
does not reject inodes with fsverity_active(), fsverity_is_building(), or
XFS_DIFLAG2_VERITY.  A remote NFSv4.1+ client can open a sealed verity file
read-only and issue LAYOUTGET with IOMODE_RW, since nfsd_permission() checks
IS_IMMUTABLE() and IS_APPEND() but not IS_VERITY().

xfs_fs_map_blocks() then grants read-write block mappings (including
post-EOF verity metadata), allowing direct overwrites on the block device
and i_size / i_disk_size updates via xfs_fs_commit_blocks() on LAYOUTCOMMIT.
In addition, xfs_fsverity_begin_enable() and xfs_fsverity_end_enable() unmap
post-EOF extents via xfs_itruncate_extents() and xfs_free_eofblocks()
without calling xfs_break_layouts() to recall active pNFS layouts.

[Severity: Medium]
Does iomap_read_folio_iter() mark uninitialized kernel page memory uptodate
on fs-verity holes when ctx->vi is NULL?

fs/iomap/buffered-io.c:iomap_read_folio_iter() {
	...
		if ((iomap->flags & IOMAP_F_FSVERITY) &&
		    iomap->type =3D=3D IOMAP_HOLE) {
			if (ctx->vi)
				fsverity_fill_zerohash(folio, poff, plen,
						       ctx->vi);
			iomap_set_range_uptodate(folio, poff, plen);
		}
	...
}

On the first open of an XFS verity file, xfs_fsverity_get_descriptor() reads
the post-EOF descriptor through the page cache before fsverity_info is
installed (ctx->vi =3D=3D NULL), while xfs_bmbt_to_iomap() sets IOMAP_F_FSV=
ERITY
on post-EOF IOMAP_HOLE mappings.  Without an else branch calling
folio_zero_range(), uninitialized page-cache bytes are marked PG_uptodate.

On filesystems with sb_blocksize < PAGE_SIZE this leaves uninitialized
trailing hole blocks in the descriptor folio, and on a crafted image with a
hole in the descriptor range overlapping the Merkle tree (or the signature
when CONFIG_FS_VERITY_BUILTIN_SIGNATURES=3Dn), FS_IOC_READ_VERITY_METADATA
copies those uninitialized kernel bytes to userspace.  Zero the range with
folio_zero_range() when ctx->vi is NULL, and verify in
xfs_fsverity_get_descriptor() that the descriptor range has no holes and
does not overlap the Merkle tree.

[Severity: Medium]
Should xfs_fsverity_get_descriptor() hold XFS_MMAPLOCK_SHARED while reading
the post-EOF descriptor through the page cache?

xfs_fsverity_get_descriptor() drops XFS_ILOCK_EXCL after
xfs_bmap_last_extent() and calls fsverity_pagecache_read() without holding
XFS_MMAPLOCK_SHARED (mapping->invalidate_lock), which read_cache_folio()
expects.  Meanwhile, online inode repair in xchk_prepare_iscrub() and
xrep_dinode_core() relies on XFS_MMAPLOCK_EXCL to keep post-EOF folios out
of cache between truncate_inode_pages() and xrep_inode_zap_verity():

CPU0                                 CPU1
xchk_prepare_iscrub()
  xchk_ilock(IOLOCK_EXCL|MMAPLOCK_EXCL)
  truncate_inode_pages(..., isize)
                                     xfs_file_open()
                                       xfs_fsverity_get_descriptor()
                                         xfs_ilock(ILOCK_EXCL)
                                         xfs_bmap_last_extent()
                                         xfs_iunlock(ILOCK_EXCL)
  xchk_ilock(ILOCK_EXCL)
  xrep_inode_zap_verity()
    xfs_bunmapi_range()
                                         fsverity_pagecache_read()
                                           <-- reads freed extents

This can submit read bios against freed physical blocks or re-instantiate
uptodate post-EOF folios containing stale verity metadata over holes.
Holding XFS_MMAPLOCK_SHARED across the S_VERITY check,
xfs_bmap_last_extent(), and fsverity_pagecache_read() serializes descriptor
reads against scrub repair.

[Severity: Medium]
Can lockless Merkle tree writes in xfs_fsverity_write_merkle() race with
online bmap repair?

enable_verity() drops inode_lock(inode) (XFS_IOLOCK_EXCL) before calling
build_merkle_tree(), so xfs_fsverity_write_merkle() runs
iomap_fsverity_write() without holding XFS_IOLOCK_EXCL or XFS_MMAPLOCK_EXCL.
Online bmap repair in xchk_setup_inode_bmap() relies on those locks to
exclude buffered writers while invalidating the page cache and committing
the staged fork in xfs_bmbt_commit_staged_btree():

CPU0                                 CPU1
enable_verity()
  inode_unlock(inode)
  build_merkle_tree()
    xfs_fsverity_write_merkle()
      xfs_buffered_write_iomap_begin()
        seq =3D ip->i_df.if_seq
                                     xchk_setup_inode_bmap()
                                       xchk_ilock(IOLOCK|MMAPLOCK_EXCL)
                                       invalidate_inode_pages2()
                                       xchk_ilock(ILOCK_EXCL)
                                       xrep_bmap()
                                         xfs_bmbt_commit_staged_btree()
                                           memcpy(ifp, ifake->if_fork, ...)
      iomap_write_begin()
        xfs_iomap_valid()
          READ_ONCE(ip->i_df.if_seq)  <-- data race / ABA reset to N

xfs_bmbt_commit_staged_btree() overwrites ip->i_df non-atomically and resets
if_seq to the staged fork's extent count N; if N equals the prior if_seq,
xfs_iomap_valid() misses the rebuild and lets a stale iomap read-modify-wri=
te
corrupt a Merkle tree folio.  Concurrent folio dirtying can also make
invalidate_inode_pages2() fail with -EBUSY or leave dirty folios cached
across the fork rebuild.  Acquire XFS_IOLOCK_EXCL around
iomap_fsverity_write() in xfs_fsverity_write_merkle() and monotonically
advance if_seq with WRITE_ONCE() in xfs_bmbt_commit_staged_btree().

[Severity: Medium]
Can the 32-bit pgoff_t addition in xfs_fsverity_read_merkle() wrap into the
file data range and deadlock?

On 32-bit kernels, xfs_dinode_verify_verity() only caps di_size at
XFS_FSVERITY_MAX_DI_SIZE (LLONG_MAX >> 1), and xfs_fsverity_get_descriptor()
only checks the last extent against s_maxbytes without capping i_size to
XFS_FSVERITY_LARGEST_FILE_FSB(mp) or checking that metadata_offset +
tree_size fits in pgoff_t.

On a crafted image with di_size near 32-bit s_maxbytes (for example
0xfffe0000000ULL), index +=3D xfs_fsverity_metadata_offset(XFS_I(inode)) >>
PAGE_SHIFT in xfs_fsverity_read_merkle() (and
xfs_fsverity_readahead_merkle_tree()) wraps back into the file data page
range.  When verifying a locked data folio, read_mapping_folio() can then
look up the same data folio and wait forever on its own folio lock.

[Severity: Medium]
Is XFS_SICK_INO_FSVERITY ever cleared after online inode scrub or repair?

type_to_health_flag[XFS_SCRUB_TYPE_INODE] in fs/xfs/scrub/health.c only maps
to XFS_SICK_INO_CORE, and neither xchk_inode() nor xrep_inode_zap_verity()
marks XFS_SICK_INO_FSVERITY healthy via xchk_mark_healthy_if_clean().  After
xrep_inode_zap_verity() repairs a broken verity inode, xchk_update_health()
clears XFS_SICK_INO_CORE and XFS_SICK_INO_FORGET while leaving
XFS_SICK_INO_FSVERITY set on ip->i_sick.

Bulkstat then continues reporting XFS_BS_SICK_FSVERITY on the repaired
inode, and when the inode is evicted, xfs_inactive_health() sees non-zero
sickness without XFS_SICK_INO_FORGET and marks the parent AG sick with
XFS_SICK_AG_INODES.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D23
