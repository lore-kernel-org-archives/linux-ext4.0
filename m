Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674602;
	b=exS2Tis/biTfBHZnWu3UvalQ8x9SiY72+PzqtVKHW8GboUPogbima0JTO1KykMo7BbO7
	 DVQxaMXHry7DOBX/Vx0/E5s7yO8kNi/lQ5jMxAoMcSGcEH4GtYS6q701z+ffzFeEPffCM
	 VTRKqM3d/sAe16f6qgVPr5MrIIdMiC6rAxIkto08nhWLuXArapy4WxVS9n+IWUsgsHvQ5
	 c5EGPQ3Do/+ME+mS6Bw0eXLqesL/38uI5v5IU9S9a2BLQMurm+IP8DpcTRfPPGkTW2gsz
	 RmJDk5UlMyLc7vDXGUlDiyTSRcuuniihuYUCeiJgK+cH4ijGKwciTduaxnAXAJ+ejfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uXf/c6feXICYDuMZ6U3BcVpW/6GbHRS8F7sKag0VzEg=;
	b=oy5+7t5PtHFiCe3IAjrWBB4D75usp3wz71anwQivfKf+I65FtSNdz/fzU8Unc8BJR4eC
	 Yvx/baspOpPvIsQOGXWQPDHRVdzijpCRe4sFWnKifupVaXYYzKVgj9yt1uJias+a1UY+H
	 sBC2JYjS3MnoldQWhbWBZDanw2KEqSbSY2sZYQV6L0YduTJYlu/2DvkdBdIpLP+036laW
	 fDKT16KYcRGOC7Ly4Gyyr72MAY0S+Ng0A3itxgUETTCBin1ZbCu7kGqYpm2UTL+wOseNY
	 k6UzrIxzkyP1WPIRJEyt02w6VvLYFzWCqGXsmXitN+99MtWaJroqWXdOeoDfkVMGhkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqSH2ywR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B446D606A31C;
	Mon,  7 Dec 2026 20:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqSH2ywR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4461F00936;
	Mon,  7 Dec 2026 20:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674602;
	bh=uXf/c6feXICYDuMZ6U3BcVpW/6GbHRS8F7sKag0VzEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NqSH2ywRUBxBbWBb4YN+4x4WrH+g7NPcgsk/7YpITl+hovYPMkAriidz936hYtGro
	 WNqV3KZbK4ITdl1418Z1Xz/tMsgjhFOigiZbPS3+bUj2P2zndpePf4zAVe4JoDAyFv
	 3+u7gSXc+/g28Mo3OCBaMe4S7riKmr7uShZbZSsdfAjj/NZ1JstFzxnMbtXe0yot8n
	 dmUVpaGcNxAq9RuGh2o/6AKmV18su1tLuA5Wsr4LuotpbuiM/llkXZCPN5faHopbcF
	 ISef3l5Iqgs6MOMUoiyecKCvSZ3AmVWDxc6pC9j0WegPA+pW4B4Etc+YjcXHX9ZQF3
	 tSz6FTHbfsE1Q==
Message-ID: <sashiko-outbox-254991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v21 10/23] xfs: disable direct read path for
 fs-verity files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-11-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-11-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:16:41 +0000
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
- [High] xfs: non-atomic S_VERITY clear/set race in
  xfs_diflags_to_iflags()
- [Medium] xfs: O_DIRECT reads ignore fsverity_is_building() during
  verity enable
- [Low] xfs: unconditional fsverity_active() barrier on buffered reads
- [Low] xfs: stray unused local inode variable in xfs_file_dax_read()
--

commit 59e6dbafab47f9e5d55442edcd2da53471c91957
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: disable direct read path for fs-verity files

This commit falls back to buffered reads when reading fs-verity files with
O_DIRECT, checking fsverity_active() both in xfs_file_read_iter() and after
acquiring XFS_IOLOCK_SHARED in xfs_file_dio_read().

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index f7e474161c224..56fe328540c67 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c

[ ... ]

> @@ -207,6 +227,17 @@ xfs_file_dio_read(
>  	ret =3D xfs_ilock_iocb(iocb, XFS_IOLOCK_SHARED);
>  	if (ret)
>  		return ret;
> +
> +	/*
> +	 * Re-check verity status after acquiring lock. This prevents TOCTOU in
> +	 * xfs_file_read_iter() while falling back from DIO to buffered I/O as
> +	 * now we are holding a lock
> +	 */
> +	if (fsverity_active(VFS_I(ip))) {
> +		xfs_iunlock(ip, XFS_IOLOCK_SHARED);
> +		iocb->ki_flags &=3D ~IOCB_DIRECT;
> +		return xfs_file_buffered_read(iocb, to);
> +	}

[Severity: Medium]
Should this check fsverity_is_building() as well as fsverity_active() (both
here and in xfs_file_read_iter())?

During FS_IOC_ENABLE_VERITY, enable_verity() drops inode_lock() while
I_VERITY_BUILDING is set and writes post-EOF Merkle tree blocks into the
data fork before S_VERITY is set:

CPU0                              CPU1
enable_verity()
  inode_lock(inode)
  /* sets I_VERITY_BUILDING */
  inode_unlock(inode)
  build_merkle_tree()
    xfs_fsverity_write_merkle()
      /* writes post-EOF blocks */
                                  xfs_file_dio_read()
                                    xfs_ilock_iocb(..., XFS_IOLOCK_SHARED)
                                    fsverity_active() -> false
                                    iomap_dio_rw()
                                      /* maps post-EOF Merkle blocks */
                                      <-- -EIO or DMAs Merkle data

Because __iomap_dio_rw() does not clamp the iteration length to i_size, a
concurrent O_DIRECT read starting before EOF and extending past the Merkle
tree offset maps those post-EOF extents.  That causes iomap_dio_iter() to
log a Direct I/O collision warning and return -EIO on IOMAP_DELALLOC, or
DMA raw Merkle tree blocks into the caller's buffer past the returned byte
count on IOMAP_MAPPED.

Checking fsverity_active() || fsverity_is_building() redirects concurrent
O_DIRECT reads to filemap_read(), which stops at i_size, with no gap since
enable_verity() sets S_VERITY before clearing I_VERITY_BUILDING under
inode_lock().

> @@ -226,7 +257,8 @@ xfs_file_dax_read(
>  	struct kiocb		*iocb,
>  	struct iov_iter		*to)
>  {
> -	struct xfs_inode	*ip =3D XFS_I(iocb->ki_filp->f_mapping->host);
> +	struct inode		*inode =3D iocb->ki_filp->f_mapping->host;
> +	struct xfs_inode	*ip =3D XFS_I(inode);
>  	ssize_t			ret =3D 0;

[Severity: Low]
Is this change to xfs_file_dax_read() leftover from an earlier draft?  The
new inode variable is only used to initialize ip and is not needed by this
patch.

[ ... ]

> @@ -277,6 +290,14 @@ xfs_file_read_iter(
>  	if (xfs_is_shutdown(mp))
>  		return -EIO;
> =20
> +	/*
> +	 * In case fs-verity is enabled, we also fallback to the buffered read
> +	 * from the direct read path. Therefore, IOCB_DIRECT is set and need to
> +	 * be cleared (see generic_file_read_iter())
> +	 */
> +	if (fsverity_active(inode))
> +		iocb->ki_flags &=3D ~IOCB_DIRECT;

[Severity: High]
Can lockless IS_VERITY() / fsverity_active() checks race with
xfs_diflags_to_iflags() transiently clearing S_VERITY?

In commit "xfs: introduce fsverity on-disk changes", S_VERITY was added to
the non-atomic clear-then-set mask in xfs_diflags_to_iflags():

fs/xfs/xfs_iops.c:xfs_diflags_to_iflags() {
    ...
	inode->i_flags &=3D
		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
	inode->i_flags |=3D flags;
}

An unprivileged file owner can invoke FS_IOC_SETFLAGS on an O_RDONLY file
descriptor of a live fs-verity inode while lockless readers do not hold
inode_lock():

CPU0                              CPU1
ioctl_setflags()
  xfs_ioctl_setattr_xflags()
    xfs_diflags_to_iflags()
      inode->i_flags &=3D ~...S_VERITY;
                                  xfs_file_open()
                                    fsverity_file_open()
                                      IS_VERITY(inode) -> false
                                      <-- open(O_RDWR) succeeds
      inode->i_flags |=3D flags;

Once fsverity_file_open() is wired into xfs_file_open(), a concurrent
open(O_RDWR) can observe S_VERITY cleared and obtain a writable file
descriptor on a verity-sealed file, breaking fs-verity's read-only
immutability guarantee.  The same window can cause fsverity_ioctl_measure()
to return -ENODATA and violates the memory-ordering contract between
fsverity_active()'s smp_mb() and set_mask_bits().

Using inode_set_flags() in xfs_diflags_to_iflags() and avoiding clearing
S_VERITY on live inodes would prevent this race.

[Severity: Low]
Could this guard fsverity_active(inode) with (iocb->ki_flags & IOCB_DIRECT)?

When CONFIG_FS_VERITY is enabled, fsverity_active() executes a full
smp_mb() whenever S_VERITY is set, so checking it unconditionally adds an
unnecessary memory barrier to every buffered read of an fs-verity file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D10
