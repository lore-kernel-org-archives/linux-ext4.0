Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503908;
	b=vYSBE5jl10uTo3BvUWtm70qswZBMo8grYnrC4Rj5BA9BdifqZjMJ/v9LXaIzHHRP3E1P
	 uSZxpV4CU7D8SOf2F32ZuUMCgTVpMgJY9bVPlP7LFA7djukAQuamCHMCcZUXN1ncQvjGQ
	 sMfvA3Xyy9YxFLE712NihVxJeuAFpPSkIf3tvf/RKLGWa12BgIGmagRFS/efCe7e/k64U
	 9yCj3VokvqXTT9XLatyCn1RznRwUMUgDxjyyV52OpiNqaCFBjR5Q81YNO6EVle7zQR32E
	 V3ycg0tK98h9TeTRY/LGvRAICMx+yWDHsOZYtRKt+F4LDZ+AY3uRAvq2Pf+s0EuHjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NDVJaqqmB4v83Qomq12zoWHPwgQVcMMVl/vyRPF5Sbo=;
	b=1DUp9ueR+TWtuTgjC4mkg7de7H6F0GKdv7NS6DKJLKy2RJ72Yo6WIF7lG8WV7zzlblCN
	 odFpg7ER26HclMZk1Ez29qtmZH2HfDRr0GW270+C5agxzW4vWSCETMGFBe34vN+3LZ2ZX
	 j3XEKwMqp82mOnH8TyM9STJqvyQN6HxG+QGKJP15NYNh1H3JbOtng7Fs3VEt0qmPK4FnT
	 e8Jcezobaz+nB4mqM9m6K/dFSzE6LmyKMcZvL2TA50n5F39QnGr0U1PgfPp4ZJzfatsaA
	 RQCAfm3TbeYEWoUOoXK5u5EBMhXMnRoS4sbp+WZQLTRqPEDoAlEBCzD51QA4kkfCTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zeq63Oqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62461606A31D;
	Thu, 17 Dec 2026 10:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zeq63Oqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE4541F00936;
	Thu, 17 Dec 2026 10:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503908;
	bh=NDVJaqqmB4v83Qomq12zoWHPwgQVcMMVl/vyRPF5Sbo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zeq63OqqzfzQ+/xzFzdilp9moflRylqtloPs8mgxzq8xrlZAEXB3xXVV1enH+7e2D
	 nLLcyrqk56p+VZADOGGW9xwLvPpQgqOUA/CNlf7+nfOONPr2cMjpu9mQ1GfxHlRH+7
	 ua7oKnhPZeLyWYJC4DJ1WxurYkLbIcLiCPM2b9kzl69u48TVW6tnZvo52BMsV5Fb0l
	 1YY4wF/mFgDViw+0FJADZ7c2k5+owlDzyGmdDPt4ujrc7rCpT3fprtSyRhiWsYGgPT
	 6jAhZkA6ei5TJ7gabHzq5/u1tawlv2JpPNK/BwDTWwWQPEzy/Cmr15iBnmlAH9ssUF
	 tIes+5FuJvWaQ==
Message-ID: <sashiko-outbox-275064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/12] fs: copy fiemap extents to userspace after
 ->fiemap() returned
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Christoph
 Hellwig" <hch@lst.de>
Cc: "Chris Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, linux-ext4@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev, dsterba@suse.cz, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261217-work-fiemap-kbuf-v2-8-2ee947d01c84@kernel.org>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-8-2ee947d01c84@kernel.org>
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
Date: Thu, 17 Dec 2026 10:38:26 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] smb: 73-extent fiemap_ioctl() batching causes ~14x RPC
  amplification
- [Medium] fs: missing cond_resched() and signal check in fiemap_ioctl()
  loop
- [Medium] fs: fiemap_next_range() checks s_maxbytes instead of
  per-inode limit
- [Low] btrfs: repeated PAGE_SIZE alloc every 73 extents in
  extent_fiemap()
- [Low] fs: fiemap_ioctl() drops incompatible fm_flags on -EBADR in
  later batches
- [Low] fs: fiemap_ioctl() over-allocates 4 KiB buffer for small extent
  counts
--

commit b3cbb8e0ae53791d8d7a83d6c5583cc03efa0299
Author: Christian Brauner <brauner@kernel.org>

fs: copy fiemap extents to userspace after ->fiemap() returned

This commit collects fiemap extents into a 4 KiB kernel buffer in
fiemap_fill_next_extent() and copies them to userspace after ->fiemap()
returns so user page faults do not occur under filesystem locks. When the
caller's extent array holds more than 73 extents, fiemap_ioctl() loops and
calls ->fiemap() repeatedly for the remaining range.

> diff --git a/fs/ioctl.c b/fs/ioctl.c
> index 036801b57e49d..a374fd54326b4 100644
> --- a/fs/ioctl.c
> +++ b/fs/ioctl.c

[ ... ]

> @@ -197,6 +198,36 @@ int fiemap_prep(struct inode *inode, struct fiemap_e=
xtent_info *fieinfo,
>  }
>  EXPORT_SYMBOL(fiemap_prep);
> =20
> +/* Check whether ->fiemap() filled the buffer and where to continue. */
> +static bool fiemap_next_range(const struct inode *inode,
> +			      const struct fiemap_extent_info *fieinfo,
> +			      u64 *start, u64 *len)
> +{
> +	const struct fiemap_extent *last;
> +	u64 next;
> +
> +	if (fieinfo->fi_extents_mapped < fieinfo->fi_extents_max)
> +		return false;
> +
> +	last =3D &fieinfo->fi_extents_start[fieinfo->fi_extents_mapped - 1];
> +	if (last->fe_flags & FIEMAP_EXTENT_LAST)
> +		return false;
> +
> +	if (check_add_overflow(last->fe_logical, last->fe_length, &next))
> +		return false;
> +
> +	if (next <=3D *start || next - *start >=3D *len)
> +		return false;
> +
> +	/* fiemap_prep() would fail a request that starts here. */
> +	if (next >=3D inode->i_sb->s_maxbytes)
> +		return false;

[Severity: Medium]
Can checking inode->i_sb->s_maxbytes here trigger -EFBIG or an infinite loop
on compressed f2fs inodes?

f2fs_fiemap() enforces a per-inode maxbytes computed from
max_file_blocks(sbi, inode), which is smaller than sb->s_maxbytes for
compressed files, while f2fs_write_checks() still checks sb->s_maxbytes.
If a compressed f2fs file has blocks allocated at or past per-inode maxbytes
and the 73rd extent ends at next >=3D maxbytes with another mapped block af=
ter
it, batch 1 omits FIEMAP_EXTENT_LAST and fiemap_next_range() starts batch 2
at next.

In batch 2, next > maxbytes makes f2fs_fiemap() return -EFBIG on a request
that previously succeeded. When next =3D=3D maxbytes, len clamps to 0 and
blk_len becomes 0, so f2fs_map_blocks() returns early without writing
next_pgofs; f2fs_fiemap() then reads the uninitialized stack variable
next_pgofs and spins under inode_lock_shared() until killed by a fatal
signal.

[ ... ]

> @@ -223,14 +263,57 @@ int fiemap_ioctl(struct inode *inode, struct fiemap=
 __user *ufiemap,
>  	if (fiemap.fm_extent_count > FIEMAP_MAX_EXTENTS)
>  		return -EINVAL;
> =20
> -	fieinfo.fi_flags =3D fiemap.fm_flags;
> -	fieinfo.fi_extents_max =3D fiemap.fm_extent_count;
> -	fieinfo.fi_extents_start =3D ufiemap->fm_extents;
> +	if (fiemap.fm_extent_count) {
> +		extents =3D kmalloc_objs(struct fiemap_extent,
> +				       FIEMAP_BATCH_EXTENTS);
> +		if (!extents)
> +			return -ENOMEM;
> +	}

[Severity: Low]
Does this over-allocate the extents buffer when userspace requests fewer
than FIEMAP_BATCH_EXTENTS entries?

The loop caps fieinfo.fi_extents_max to min_t(unsigned int, left,
FIEMAP_BATCH_EXTENTS), so entries beyond fiemap.fm_extent_count are never
used. Sizing the allocation with min_t(unsigned int, fiemap.fm_extent_count,
FIEMAP_BATCH_EXTENTS) avoids a 4 KiB slab allocation for small queries such
as 1-extent probes.

[ ... ]

> +	for (;;) {
> +		fieinfo.fi_flags =3D flags;
> +		fieinfo.fi_extents_mapped =3D 0;
> +		fieinfo.fi_extents_max =3D min_t(unsigned int, left,
> +					       FIEMAP_BATCH_EXTENTS);
> +
> +		error =3D fiemap_fn(inode, &fieinfo, start, len);

[Severity: Medium]
Does capping fieinfo.fi_extents_max to 73 extents cause ~14x RPC
amplification on SMB3 mounts?

smb3_fiemap() unconditionally requests up to 1024 allocated ranges per
SMB2_ioctl(FSCTL_QUERY_ALLOCATED_RANGES) call, then stops when
fiemap_fill_next_extent() returns 1 on the 73rd extent and frees out_data,
discarding up to 951 already-fetched ranges. Each batch also re-runs
filemap_fdatawait() and the file handle lookup in cifs_fiemap().

[Severity: Low]
Does re-entering btrfs_fiemap() every 73 extents cause repeated PAGE_SIZE
allocations in extent_fiemap()?

Each batch allocates and frees a full PAGE_SIZE cache.entries array (64 KiB
on 64K-page kernels, where 96% goes unused) and a btrfs_path, even though at
most 73 extents can be emitted per call. Commit "btrfs: keep the fiemap
backref context across calls" later in the series preserves backref_ctx
across calls, but cache.entries and btrfs_path are still reallocated on
every batch.

> +
> +		/* Only report the flags of the first call. */
> +		if (!fiemap.fm_mapped_extents)
> +			fiemap.fm_flags =3D fieinfo.fi_flags;

[Severity: Low]
Can this drop the incompatible flag bitmask when a later batch returns
-EBADR?

ovl_fiemap() re-resolves realinode on every batch. If batch 1 maps 73
extents on a lower XFS or ext4 inode with FIEMAP_FLAG_XATTR (clearing it
from fieinfo.fi_flags so fiemap.fm_flags becomes 0) and a concurrent copy-up
moves the file to an upper filesystem without FIEMAP_FLAG_XATTR support such
as btrfs, batch 2 fails with -EBADR and sets fieinfo.fi_flags to
FIEMAP_FLAG_XATTR. Because fiemap.fm_mapped_extents is non-zero,
fiemap.fm_flags stays 0 instead of reporting the unsupported flag.

Checking (!fiemap.fm_mapped_extents || error =3D=3D -EBADR) preserves the -=
EBADR
UAPI contract.

[ ... ]

> +		if (!fiemap_next_range(inode, &fieinfo, &start, &len))
> +			break;
> +
> +		/* Don't sync or cache the extents again. */
> +		flags &=3D ~(FIEMAP_FLAG_SYNC | FIEMAP_FLAG_CACHE);
> +	}

[Severity: Medium]
Should this loop call cond_resched() and check
fatal_signal_pending(current)?

With fm_extent_count up to FIEMAP_MAX_EXTENTS (~76.7 million), this loop can
execute over a million iterations. iomap_fiemap() and
ext4_fill_es_cache_info() contain no reschedule or signal checks, and
copy_to_user() will not fault on a pre-faulted user buffer, so on
CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY kernels a heavily fragmented
cached file can monopolize the CPU and ignore SIGKILL until the scan
finishes.

Calling cond_resched() and returning -EINTR when
fatal_signal_pending(current) is set protects all filesystems at every
73-extent boundary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-work-fiema=
p-kbuf-v2-0-2ee947d01c84@kernel.org?part=3D8
