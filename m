Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675460;
	b=QrDeyvdfy8VuK8VsTAna0KQV+reiCjQljtPRZ/iIQFNoUX5jrulIglZs0wVUGrQHqhxY
	 l3HnS9kkhuDj7/vZVra9Zj9R6WienOUXJp0sDuHk6/eOb2kTk6VSlHf6ZmttUus1Wp3ho
	 pLY2Cx9ml00BlgIUCMXICLAQTEefbJb1LFpfZ1af04Or/C0dZHF4QjTtk7vqIOH1dwf+q
	 nmzBr8TreBGTv7+sc4y2Aol/dkfHjNpn2tH5u7dQ7Lh2urnsIWyee5/k/QEeW7SVAGrYu
	 Elmy1zCL2XDNjA57mvaUc/3Ni8a+aXlSzizu/ZLgLJIZFn37EyLfKmhozC1rrJJdxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RZwT04z+vV+KVW99dfylAH4X9f4OIr6DaPU9rrBqtTc=;
	b=4DMuPFxqJVkZ/gy/MAi3YF0fQSHSIJYYg0ahJwn1Hj9ch8e/1+4g/MLx+aAmE+sr22Ml
	 8Gr4SH1HyIt8563o0SrAPtpcFX7Um+0Ea42Y95Rg09nP5tegeMaojAT1YgsSrqPJpsxR6
	 2s6wS73d6ZjRb1cFyvnvYjSVN2vyE2eCxFTtG4IFcXFo2pKHSnNCoETj5t08FjIIwx9Dl
	 SdhIj3opc/FtB3rfcv8eYyzPdQfArlweIyULuHYe2T/txPVYM0PmXiSmgv35lklxTEmqy
	 d/DbWd6CxdBTco5gmK+Rn7+euDmBFYr3KSIFngX2lM6pfJiceEAfuY9n+0nl00RW58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtjEyyU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA5A606A31C;
	Mon,  7 Dec 2026 20:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtjEyyU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1C3F1F00936;
	Mon,  7 Dec 2026 20:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675460;
	bh=RZwT04z+vV+KVW99dfylAH4X9f4OIr6DaPU9rrBqtTc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NtjEyyU7EeiwVF2qfpz2I5U7/LXmjZlfewb6Ak3SF3H0wDxCXB2RJJgNq5qvK22HT
	 VBLgwX4mn+YTcpXp8WrJlvELBpIOegG+OqdTsuzU4fqq7Oof81s/FRnxXY9eCEjCdf
	 /CLxUJuMoS45IeXnkVwDDup2dykXEzkQTs77yhkClMrOnY14DwDl0Mo4QcK7oUL7FG
	 JPMeJMf3r+QTZ7+bt8VJFbtzbjdoen3rFbkqjyQjr5VFvGscTL9RNVlSRRX+XGuL0q
	 P+VsXF/EVvVVon96PTzgkiY/5cQRLLRlOzEopSdnK75XFrCUigDUCbS9v7S/tvJJL0
	 jtVW1mICRA97g==
Message-ID: <sashiko-outbox-255023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v21 11/23] xfs: don't report dio_mem_align
 and dio_offset_align for fsverity files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-12-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-12-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:30:59 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] xfs: xfs_diflags_to_iflags() transiently clears S_VERITY
  locklessly
- [Medium] xfs: statx() still reports atomic write support on fsverity
  files
--

commit 541c98dd3cd3c0051ad0d13d06bbb15fd7f281dc
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: don't report dio_mem_align and dio_offset_align for fsverity files

This commit updates xfs_report_dioalign() to return early with zeroed DIO
alignment fields when fsverity_active() is true, signaling that Direct I/O
is not supported on fs-verity files.

> diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
> index bb9c1da6c852f..23ec065c50012 100644
> --- a/fs/xfs/xfs_iops.c
> +++ b/fs/xfs/xfs_iops.c

[ ... ]

> @@ -579,6 +580,18 @@ xfs_report_dioalign(
>  	struct block_device	*bdev =3D target->bt_bdev;
> =20
>  	stat->result_mask |=3D STATX_DIOALIGN | STATX_DIO_READ_ALIGN;
> +
> +	/*
> +	 * The STATX_DIOALIGN | STATX_DIO_READ_ALIGN flags are used to
> +	 * explicitly report if DIO is supported or not. They can not indicate
> +	 * that fallback to the buffered IO is used for fsverity.
> +	 *
> +	 * Return zero alignment values which also mean that DIO is not
> +	 * supported on this file, see statx(2).
> +	 */
> +	if (fsverity_active(VFS_I(ip)))
> +		return;
> +
>  	stat->dio_mem_align =3D bdev_dma_alignment(bdev) + 1;

[Severity: Medium]
Should atomic write reporting also exclude fs-verity files?

xfs_vn_getattr() calls both xfs_report_dioalign() and
xfs_report_atomic_write() for regular files, but
xfs_inode_can_hw_atomic_write() and xfs_inode_can_sw_atomic_write() only
exclude IS_DAX() inodes.

Because atomic writes require Direct I/O, statx() with STATX_DIOALIGN and
STATX_WRITE_ATOMIC on an fs-verity file reports zero DIO alignments alongsi=
de
STATX_ATTR_WRITE_ATOMIC and non-zero atomic write limits, and
xfs_file_open() also sets FMODE_CAN_ATOMIC_WRITE.  Checking
fsverity_active(VFS_IC(ip)) in both atomic write helpers would keep them
consistent with DIO reporting.

[Severity: High]
Can fsverity_active() here race with xfs_diflags_to_iflags() transiently
clearing S_VERITY?

Commit "xfs: introduce fsverity on-disk changes" added S_VERITY to the
non-atomic read-modify-write in xfs_diflags_to_iflags():

fs/xfs/xfs_iops.c:xfs_diflags_to_iflags() {
	...
	inode->i_flags &=3D
		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
	inode->i_flags |=3D flags;
}

An unprivileged file owner can toggle a permitted flag such as FS_NODUMP_FL
via FS_IOC_SETFLAGS on a live fs-verity file, reaching
xfs_ioctl_setattr_xflags() -> xfs_diflags_to_iflags(ip, false) while another
CPU reads inode->i_flags without i_rwsem, XFS_MMAPLOCK, or XFS_ILOCK:

CPU0                                  CPU1
xfs_ioctl_setattr_xflags()
  xfs_diflags_to_iflags(ip, false)
    inode->i_flags &=3D ~(...|S_VERITY)
                                      xfs_vn_getattr()
                                        xfs_report_dioalign()
                                          fsverity_active()  <-- false
    inode->i_flags |=3D flags

In that window, xfs_report_dioalign() reports non-zero DIO alignments,
concurrent xfs_file_read_iter() calls can bypass buffered fallback and issue
unverified O_DIRECT reads, and xfs_file_open() -> fsverity_file_open() can
miss IS_VERITY() and allow a write open on a sealed fs-verity file.

fsverity_active() also relies on its smp_mb() pairing with the try_cmpxchg
in set_mask_bits() via inode_set_flags().  Updating i_flags with
inode_set_flags() and leaving S_VERITY untouched on live inodes would close
the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D11
