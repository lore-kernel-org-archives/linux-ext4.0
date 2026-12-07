Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685033;
	b=WRqtU6CqeasSjnBXZm+KOvx8WN1KUGCZWdo5GV2ltgVl5YjlzR8fVGIZZKL6usLgPT8a
	 jivXeSvY6VSwmgVmbEeTXBjU4aPoRVLWRsylr9NdfyrP9wnFNXD1549njMOBI7H9PGQOm
	 +AmAjDzQ8X73XfsINLIH4XyA6UXbzL135a4h5hvmVzXJehpV2T6jl9XQcMcjhfJJfs2I3
	 EH+wunrrfyYaJUynqR0vLwnh56o6x/LuqDntzOuMyoYObvLtPDO2to8HELiRB6+vwZaDU
	 Qw4mxfEUb5qM3FTAy9+75/msZOPsZjg+ffaicGXAJ02FGfGCTQB7tFbYWE/VTYJIU2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dbz6toG5DuHoqMyTlkcpda9UgodfWPDmePq8Uv/sgE0=;
	b=rxsgKAYmqBeeE1dmYdEVVdUmorxz4VwlmozS1S7jh0HueZ09tT3yc6tKoLnzl0kbvNTV
	 fZ5flRoeBzODvuWnrsmA/SZk5hbAybgdXFW012H8W+ePR4T/+Z8dVY5QNnnMBcFV+qSik
	 8BD61A1046Hhiyp6S2vopelRzN05Qf31fP0HkVgkMFUYLBUODoAgE92Og6/Uix52+EI0x
	 9fx814fgzdMO+qk28OBOU47NGI24PR1yJ2f1RS0MdrF6/+cdmcM+LDY7+GUZsL1h16Cjb
	 KDoQz2eOkohIBNl7/C2aa+z6QIw+DqAnZCS9+SkJ41g0HvwxRh0xsnA4FB5EaqiAK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhfbVtNE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FE0606A31D;
	Mon,  7 Dec 2026 23:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhfbVtNE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936421F00936;
	Mon,  7 Dec 2026 23:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685033;
	bh=dbz6toG5DuHoqMyTlkcpda9UgodfWPDmePq8Uv/sgE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fhfbVtNEhXTgENBEfZMxDZSh9d4zn+v9ipKliuvuFO3VKo2nIe3wD6KJT+6Hok8pp
	 hcVLt/zmdIsBZl+GoWx8QiSGdtakE3SIi+1wE7WzJTWwfkUweYTKITV3IBH7XZ37QU
	 aF7OYb6ROJV/MzpGuuyKTSUvUSVVYE4RRzRD0FYGb2ry0maCpXWhC6fnGE56zvRQ7V
	 F3u1rBjkv9VAZVIricpvsS0BYUciykijdyEZTY5ErnzJRANGqQcT8jfYKL0ANcikYy
	 WyHPSPzTsdDNVaTCER7tC+xxol2zkFlI0pr+IS7mm2qjaZ+LPMzEvDGVOnrNHFqViv
	 nH6b8DNMOnZMA==
Message-ID: <sashiko-outbox-255360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 19/23] xfs: add fs-verity ioctls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, "Darrick
 J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-20-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-20-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:10:32 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] xfs: xfs_diflags_to_iflags() transiently clears S_VERITY racing
  with readers
- [High] xfs: pNFS xfs_fs_map_blocks() and fsverity delete omit
  verity/layout guards
- [Medium] iomap: uninitialized page cache marked uptodate on fsverity
  holes
--

commit feb8680a53ea21e1f8464eb6a39e08228cf60d12
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: add fs-verity ioctls

This commit wires up FS_IOC_ENABLE_VERITY, FS_IOC_MEASURE_VERITY, and
FS_IOC_READ_VERITY_METADATA in xfs_file_ioctl() when the filesystem has
fs-verity enabled.

> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index 516b25313ea23..d121472ddb8aa 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -1631,6 +1631,19 @@ xfs_file_ioctl(
>  	case XFS_IOC_VERIFY_MEDIA:
>  		return xfs_ioc_verify_media(filp, arg);
> =20
> +	case FS_IOC_ENABLE_VERITY:
> +		if (!xfs_has_verity(mp))
> +			return -EOPNOTSUPP;
> +		return fsverity_ioctl_enable(filp, arg);

[Severity: High]
Can pNFS block layouts race with FS_IOC_ENABLE_VERITY or bypass fs-verity on
XFS?

xfs_fs_map_blocks() rejects realtime and reflink inodes with -ENXIO, but do=
es
not check fsverity_is_building(inode), IS_VERITY(inode), or
XFS_DIFLAG2_VERITY.  During enable_verity(), inode_lock() is dropped after
setting I_VERITY_BUILDING, and xfs_fsverity_write_merkle() performs buffered
writes and delalloc reservations past EOF without XFS_IOLOCK or XFS_MMAPLOC=
K:

CPU0                                CPU1
fsverity_ioctl_enable()
  enable_verity()
    set I_VERITY_BUILDING
    inode_unlock(inode)
    xfs_fsverity_write_merkle()
      iomap_fsverity_write()
                                    nfsd4_layoutget(IOMODE_READ)
                                      xfs_fs_map_blocks()
                                        invalidate_inode_pages2()
                                          <-- -EBUSY / WARN_ON_ONCE

If invalidate_inode_pages2() misses the dirty pages, xfs_fs_map_blocks() can
also observe a DELAYSTARTBLOCK extent, tripping ASSERT() and WARN(1) in
nfsd4_block_map_extent().

Once verity is enabled, xfs_fs_map_blocks() also continues granting raw blo=
ck
layouts, allowing pNFS clients to read unverified blocks directly from
storage.  Separately, xfs_fsverity_delete_metadata() calls
xfs_itruncate_extents() on post-EOF extents without first recalling leased
layouts via xfs_break_layouts(..., BREAK_UNMAP), so a client holding a layo=
ut
can keep reading blocks after XFS frees and reallocates them.

> +	case FS_IOC_MEASURE_VERITY:
> +		if (!xfs_has_verity(mp))
> +			return -EOPNOTSUPP;
> +		return fsverity_ioctl_measure(filp, arg);

[Severity: High]
Does xfs_diflags_to_iflags() transiently clear S_VERITY and race with
lockless IS_VERITY() readers?

fs/xfs/xfs_iops.c:xfs_diflags_to_iflags() {
    ...
	inode->i_flags &=3D
		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
	inode->i_flags |=3D flags;
}

Once fs-verity is enabled, updating permitted attributes such as
FS_NOATIME_FL or projid via FS_IOC_SETFLAGS or FS_IOC_FSSETXATTR runs
xfs_ioctl_setattr_xflags() -> xfs_diflags_to_iflags() while other threads
check IS_VERITY(inode) without XFS_IOLOCK, XFS_MMAPLOCK, or XFS_ILOCK:

CPU0                                CPU1
xfs_ioctl_setattr_xflags()
  xfs_diflags_to_iflags()
    inode->i_flags &=3D ~(... | S_VERITY);
                                    xfs_file_open(O_RDWR)
                                      fsverity_file_open()
                                        IS_VERITY(inode) =3D=3D 0
                                          <-- writable open succeeds
    inode->i_flags |=3D flags;

Because xfs_file_write_iter() does not re-check IS_VERITY(), a writable open
that slips through this window can modify a sealed fs-verity file.  Concurr=
ent
FS_IOC_MEASURE_VERITY and FS_IOC_READ_VERITY_METADATA calls can also
spuriously fail with -ENODATA.  Using inode_set_flags() or omitting S_VERITY
from the clear mask (as done for S_DAX) would avoid the transient clear.

> +	case FS_IOC_READ_VERITY_METADATA:
> +		if (!xfs_has_verity(mp))
> +			return -EOPNOTSUPP;
> +		return fsverity_ioctl_read_metadata(filp, arg);

[Severity: Medium]
Can FS_IOC_READ_VERITY_METADATA leak uninitialized page-cache memory from
fs-verity holes?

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

On first open, xfs_fsverity_get_descriptor() reads the descriptor through t=
he
page cache via fsverity_pagecache_read() before fsverity_info is cached, so
ctx->vi is NULL.  Any IOMAP_HOLE block at or past
xfs_fsverity_metadata_offset(ip) (such as trailing hole blocks in the
descriptor folio on a sub-page-blocksize filesystem, or a hole inside a
multi-block descriptor on a crafted image) is marked uptodate without being
zeroed.

Once open() succeeds, FS_IOC_READ_VERITY_METADATA reads those uptodate foli=
os
and copies the uninitialized kernel memory to userspace.  Adding an else
folio_zero_range(folio, poff, plen) branch when ctx->vi is NULL would close
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D19
