Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683663;
	b=fmynGEhpHc6+xy++0jF4yVDvXePXwA1vCRMPvSgDn7bMpB4BUaI6XjbzT4IKp2Ab2uu4
	 l748busdjGurBPfDysrXWBSy8xCfEDOOpz3CFIzmwA6g8xfchdxUIK0sS9uEIAWhVgarK
	 d1hrFzvhyDsxu5SUjvukF6ZP5dDlQZVf+hdBKnXQoGWISNrM+DRDQ4CFqV3uByrCdne3s
	 8Em9x8os7NjomYR1W0fXRwMyD0vgGoPfawRMgaVAmhsU3QhkF6PuY2V07A2eWHR/TEYz/
	 3kZdfANEHukcxubn+i5hpmD0ywdoCi0fKvZ8S5K98ZXBKbxazSu6+oOsbC/8Jwefoyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JANOGkt8MGpcM1tsIebEt4OfE+OH3bw375wasPRcfcg=;
	b=Wb6ZhzeYZILqEpZBHKk4sC554+1PDuYjGXYUHsb5QtToya6Eprb0fYCtMqQ78gLHtenf
	 Wuz+dLm8hIr6mF3Bf2UmT4NJHgfP/qPDZkKv6zTY8fLWuS93lk29+LRs1p/ys+sDVXWig
	 n+fjO2SF88plqkuYOIHIz6MCmhWak8rBOZEIKjIdzOOL8Colvo9C1SmGKvPBpi4n+PLcd
	 ctTSHwKyAxrs3vIz3Qqm8fADBcaw6wz3djwq7egf9BZY3FB9XdbzOC4jCKrRyI4Gn7JBH
	 doW/g884gxXZhx3d2piMTlaWk7S5KgIivQylban2yBQnmF5Iuni2M68iut/peAR4+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpcHRhyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F170606A693;
	Mon,  7 Dec 2026 22:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpcHRhyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C4591F00A06;
	Mon,  7 Dec 2026 22:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683662;
	bh=JANOGkt8MGpcM1tsIebEt4OfE+OH3bw375wasPRcfcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CpcHRhypTvJ1KWbmHQG/bWp0lB8HpeamJP4/fs7T9s7EW5Ea3+4ankHoBIQU8eaYx
	 5k6Jnmr25znhiy+aFEbbwtezljeNsON6SqTUT/heHEYDiKWv51yV9Ng4CQmtqfiUa7
	 5OW/Zx8zS8PqqUOgZLmSrvxIWubs0Zi4ehvbY5kw1bfTiWr7MSPcH0/e3jh14BuvNO
	 GFiWCtXkkaKOHvZw9zBsddCYLU7hdZgnN5zFimiXjTuswSOJnc5PXSlmdgmiRkD/BX
	 9f0Reea4VrURUPfYsxcfN7x3AcmJzKC7GbqYl+LqSQe/GtomPCYcbxavw5nmaeNGcj
	 lW+HCv1LGbhPA==
Message-ID: <sashiko-outbox-255328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 18/23] xfs: initialize fs-verity on file open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, "Darrick
 J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-19-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-19-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:47:41 +0000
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
- [High] xfs: non-atomic S_VERITY clear in xfs_diflags_to_iflags() races
  with open
- [Medium] iomap: unzeroed fsverity hole marked uptodate in
  iomap_read_folio_iter()
- [Medium] xfs: XFS_B_TO_FSB() in xfs_fsverity_get_descriptor() allows
  64-bit overflow
--

commit a54033ffd7f56488bce158387a0d72166c28eb65
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: initialize fs-verity on file open

This commit calls fsverity_file_open() from xfs_file_open() to read and
attach fs-verity metadata when opening verity-enabled inodes.

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index 3847a8963169d..b6b4ffbb8a47f 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -1850,11 +1850,18 @@ xfs_file_open(
>  	struct inode	*inode,
>  	struct file	*file)
>  {
> +	int		error;
> +
>  	if (xfs_is_shutdown(XFS_M(inode->i_sb)))
>  		return -EIO;
>  	file->f_mode |=3D FMODE_NOWAIT | FMODE_CAN_ODIRECT;
>  	if (xfs_get_atomic_write_min(XFS_I(inode)) > 0)
>  		file->f_mode |=3D FMODE_CAN_ATOMIC_WRITE;
> +
> +	error =3D fsverity_file_open(inode, file);
> +	if (error)
> +		return error;

[Severity: Medium]
Can opening a verity-enabled inode leave uninitialized kernel memory marked
uptodate in the page cache?

On a cold open, fsverity_file_open() -> xfs_fsverity_get_descriptor() reads
the descriptor through the page cache before fsverity_info is attached, so
iomap_read_folio() sets ctx->vi to NULL.  Because S_VERITY is already set,
xfs_bmbt_to_iomap() sets IOMAP_F_FSVERITY on post-EOF metadata mappings
including holes:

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

When ctx->vi is NULL, fsverity_fill_zerohash() is skipped without zeroing
the folio, yet the range is marked uptodate.  On a corrupted or crafted
image with a hole in the descriptor range (or sharing a folio with a Merkle
tree hole), uninitialized kernel memory is cached as uptodate and can later
be copied to userspace via FS_IOC_READ_VERITY_METADATA.

Calling folio_zero_range(folio, poff, plen) in an else branch when ctx->vi
is NULL would prevent exposing uninitialized page memory.

[Severity: High]
Can a concurrent FS_IOC_SETFLAGS or FS_IOC_FSSETXATTR call cause
fsverity_file_open() to miss S_VERITY on a verity-enabled inode?

xfs_file_open() calls fsverity_file_open() without inode locks, testing
IS_VERITY(inode) locklessly.  Meanwhile, updating allowed flags (such as
FS_NOATIME_FL) on a live verity inode calls xfs_ioctl_setattr_xflags() ->
xfs_diflags_to_iflags(), which clears S_VERITY in inode->i_flags before
setting it back:

CPU0                              CPU1
xfs_ioctl_setattr_xflags()
  xfs_diflags_to_iflags()
    inode->i_flags &=3D ~(... | S_VERITY);
                                  xfs_file_open()
                                    fsverity_file_open()
                                      IS_VERITY(inode)  <-- false
                                    return 0;  <-- opens O_RDWR
    inode->i_flags |=3D flags;

A racing writable open can succeed instead of returning -EPERM, allowing
modification of a verity-sealed file.  A racing cold read-only open can
also skip fsverity_ensure_verity_info(), leaving fsverity_get_info(inode)
NULL so xfs_ioend_submit_read() skips read verification.

Updating inode->i_flags atomically with inode_set_flags() instead of
transiently clearing S_VERITY would close this race window.

[Severity: Medium]
Can XFS_B_TO_FSB() in xfs_fsverity_get_descriptor() allow a 64-bit signed
overflow when opening a corrupted or crafted verity file?

On 64-bit kernels, s_maxbytes is MAX_LFS_FILESIZE (LLONG_MAX).  Because
XFS_B_TO_FSB() rounds up, XFS_B_TO_FSB(mp, inode->i_sb->s_maxbytes)
evaluates to 1ULL << (63 - sb_blocklog), one block past LLONG_MAX:

fs/xfs/xfs_fsverity.c:xfs_fsverity_get_descriptor() {
	...
	if (rec.br_startoff + rec.br_blockcount >
			XFS_B_TO_FSB(mp, inode->i_sb->s_maxbytes))
		return -EFBIG;

	last_block_offset =3D
		XFS_FSB_TO_B(mp, rec.br_startoff + rec.br_blockcount);
	...
}

If the last data-fork extent ends at 1ULL << (63 - sb_blocklog), the check
passes and XFS_FSB_TO_B() shifts into the sign bit of xfs_fsize_t, causing
signed loff_t overflows to LLONG_MIN in fsverity_pagecache_read() and the
iomap read path.

Using XFS_B_TO_FSBT() here would match xfs_fsverity_write_descriptor() and
reject extents extending past s_maxbytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D18
