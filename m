Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673236;
	b=BYBYt6X1AagMaSIUSGSNuuUJlUFzwHGsjoVZmqzN+Vho6qoPvdZMVu64TMZJj6Bc/bjh
	 FPsZTkevlmLP0wqyu4P84CfH9k4NKjFWnFzrogoYTC8enOSiuxxZPTs81KcJpGT983eUY
	 uBRT24JQoHOiYuEr8PSUYUnKznvmtIwPyLEhhFLoP6ZRUwN4xi8SEi4TZc96BUwqsTw5g
	 EJ7UGVDkmhdbktiRTl83cf+7Rxg61KGbLlBPqgc4WgXWepp0PfUw0Fis7QkDVfjAr8Mbi
	 xwWuL966x/DYtqXMNca3PXFrLsAvSHzxXYFDIQTvbyc6KT/o6dtMgub3NtqDLE24xjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IIQx3tgJeAljWbzZuUXc3u+xnXcNZzVms3bn1CuBdFg=;
	b=eN5yGT1+6gZapvbdBGIuYqncjGegadcSBZoEwd0Q3DbVCjiTSLbekMqX8cVUKkvPg6sf
	 4VZtva9vbpIVfNZyl88+U3tyZRBZdS5QpiKQ1aZ89xgIqSdvZV3/fu2n/zfi2CotUmVpu
	 /fBc/IW3ZzT99k4IvDfnKNbamkzZzteDkP8sbB0CFGCVjntnhZkwA3SVSzRbSAS0caODP
	 wCkv+hio6Cc9NpvgvviTjiC5/MxUG7JDQRmR5UIpHOV/eIrZ2nhT8gl/MF3BqUvey+bYN
	 cRfj1JAZiPS9y+BtmHo7X/xeGemxHkGmlaDsw0nPcZvnLECuqrbiRaboBX+zftn6wxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FexE2fhy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C22606A32D;
	Mon,  7 Dec 2026 19:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FexE2fhy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435121F00936;
	Mon,  7 Dec 2026 19:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673235;
	bh=IIQx3tgJeAljWbzZuUXc3u+xnXcNZzVms3bn1CuBdFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FexE2fhyAfLw37bymd1+enoq7B2Rb6/e/qdiEGqyJZfBw9eNRXWeWm+/ETEV3Jilq
	 cM6alfSYZzw/m54IvFDeYBBsg+51GLrQa+VS6Bb6ejiMsEuW8kRwXnTqSmAHlkASZH
	 fUfgFwFPGoxnOp9uQarrX9QehXiJ1/ZpStP1xtK0+aZ8szd/mQkxR+Uew/WNKZkSQn
	 TU3b+7SKM0MS7OBFPTdLfY5yZ7px//FwlsmLXXff9nBk0rkWVzcswt7RpNx4eXG4s7
	 fQSRCa5LPqYHFkhYkdY+Q/YFAZ+PkbmfAlB81xWGjuQnU8fnMbHGT3jm0U+C6EdFKG
	 qnfxzP5yBwSvQ==
Message-ID: <sashiko-outbox-254944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v21 09/23] xfs: don't allow to enable DAX on
 fs-verity sealed inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-10-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-10-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:53:54 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] xfs: non-atomic S_VERITY clear and missing barrier in
  xfs_diflags_to_iflags()
--

commit 535eb697fdcbca902f3a82fe8273a6804cb82a06
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: don't allow to enable DAX on fs-verity sealed inode

This patch prevents enabling DAX on inodes with XFS_DIFLAG2_VERITY set in
xfs_inode_should_enable_dax().

> diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
> index 8c2c06cadf703..bb9c1da6c852f 100644
> --- a/fs/xfs/xfs_iops.c
> +++ b/fs/xfs/xfs_iops.c
> @@ -1391,6 +1391,8 @@ xfs_inode_should_enable_dax(
>  		return false;
>  	if (!xfs_inode_supports_dax(ip))
>  		return false;
> +	if (ip->i_diflags2 & XFS_DIFLAG2_VERITY)
> +		return false;
>  	if (xfs_has_dax_always(ip->i_mount))
>  		return true;
>  	if (ip->i_diflags2 & XFS_DIFLAG2_DAX)

[Severity: High]
Can xfs_diflags_to_iflags() transiently clear S_VERITY on a live fs-verity
inode?  In commit "xfs: introduce fsverity on-disk changes",
xfs_diflags_to_iflags() clears S_VERITY before setting it back in two
non-atomic steps:

fs/xfs/xfs_iops.c:xfs_diflags_to_iflags() {
	...
	inode->i_flags &=3D
		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
	inode->i_flags |=3D flags;
}

An unprivileged file owner toggling a permitted flag such as
FS_XFLAG_NOATIME via FS_IOC_FSSETXATTR reaches xfs_diflags_to_iflags() on a
live verity inode while concurrent open(O_RDWR) reads IS_VERITY(inode)
without holding inode_lock, XFS_MMAPLOCK, or XFS_ILOCK:

CPU0                                CPU1
xfs_ioctl_setattr_xflags()
  xfs_diflags_to_iflags()
    i_flags &=3D ~(...|S_VERITY)
                                    open(O_RDWR)
                                      xfs_file_open()
                                        fsverity_file_open()
                                          IS_VERITY() =3D=3D false
                                            <-- bypasses write check
    i_flags |=3D flags

If open(O_RDWR) hits that window, it obtains a writable file descriptor on a
sealed fs-verity file and subsequent writes can modify or corrupt it.

Separately, plain &=3D and |=3D updates omit the try_cmpxchg ordering that
fsverity_active() pairs its smp_mb() against.  Using inode_set_flags() and
not masking out S_VERITY would avoid both the transient clear and the
missing barrier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D9
