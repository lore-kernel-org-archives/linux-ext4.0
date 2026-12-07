Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672298;
	b=5cwzp30GuFjz6YmLVnReTBuqpBDLamJ0OgP9TVvxdLKf8CVzk487KS0XGdOPyxLO5GBY
	 7okIeSUhh1i8UeIq4EFlajVqyszkxrsrS3AxcCbqfO4bG7a6o5qpw9FnyYofENj8ujSek
	 boE+1X/5qL99Epdua6Ryu+eS/okzYmQiJkzBxkENJv5DEdS1LyRox4ovMdT+8HkAepMi5
	 8yAX68fbEc3rFz21twfbIqkmGRRlHOU2u8lBRUhpnsUWMl0IwF/kkct/i4fK+4j6ONXg2
	 bhCZFj1dSD7o+yuqoyVSAcqUAjKm7Wy7Nzu/X1um2wqcJTu0192Tid4nVxZ/9qLWI4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fzsf734nQDz/jQphtGloMAEOUqc+DkJQlF33PoP+HKc=;
	b=uTdH0VyiYExFfFGW8CYmFFiAd91imTGXC75cugDjw7sOfSvpjTcmVRgxt6a1M7AfcOBv
	 kPnfMUhQkQIRPPM7ueoV6o3aNlSkO7eBRl/UYCHBcHUJGRNcKc4vIUNAcActToNl/EZJe
	 Jj8wkqOX7zwVJPXQFPKOsrStYGVCmSB2pQHFctb1v5WmegY7w7dq++H+rhAw8vXKsbR0b
	 da3moH3weg5oQlQEEVrzpFSkLHI6jJQsAeguTo6NDR/lcpPtEuppHejni3kACwDas1yMs
	 gO4HRLC35yxrMNHYIERCIsxonQ7vHHSrWdDKMZkOW0X9XjBhxpUoKWNmUd+FKtL0rLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrGQ7e5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3869A606A31C;
	Mon,  7 Dec 2026 19:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrGQ7e5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDE021F00A07;
	Mon,  7 Dec 2026 19:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672297;
	bh=fzsf734nQDz/jQphtGloMAEOUqc+DkJQlF33PoP+HKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lrGQ7e5JJ3kTMBaJ2XHLf0mVMnMS8Ud9fVICVUqPZkeJeIdhJ6y2aHTpvWxKNwM6u
	 RNY4prmNumzp5z0lkXxhClCzZsD40lke0LeI/tslUK+4sYUj/nLyT6ro7c8NM+jKAd
	 7jdUv/GX7GuACpv9LAq2FRD96bbMwkBYw67H4mMVU4VOg46ZBnwXhViI3aUrPm1DTQ
	 B3TLitk04uGAsGxGjLinl03pZe6ZQSn28W8JIST7pMElRWY+TVq3f98thO6wu2jd/5
	 J5csDkIVxdX5bDK0vZpv0yvkeDvtUVUc0fRfrzD+u8QVCkv0v+J4nDZBKoO+A+bKjp
	 pEFJRm48VOkNw==
Message-ID: <sashiko-outbox-254906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v21 08/23] xfs: introduce fsverity on-disk
 changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-9-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-9-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:38:16 +0000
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
- [High] xfs: xfs_diflags_to_iflags() non-atomically clears S_VERITY on
  live inodes
--

commit b2f1e1623e3ab378a8bc3b1de14d994eb3ca8f65
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: introduce fsverity on-disk changes

This commit adds the XFS_DIFLAG2_VERITY inode flag, the
XFS_SB_FEAT_RO_COMPAT_VERITY superblock feature bit, and the corresponding
inode verification and flag conversion wiring for fs-verity.

[ ... ]

> diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
> index e04b7d9d212d8..8c2c06cadf703 100644
> --- a/fs/xfs/xfs_iops.c
> +++ b/fs/xfs/xfs_iops.c
> @@ -1419,12 +1419,15 @@ xfs_diflags_to_iflags(
>  		flags |=3D S_NOATIME;
>  	if (init && xfs_inode_should_enable_dax(ip))
>  		flags |=3D S_DAX;
> +	if (xflags & FS_XFLAG_VERITY)
> +		flags |=3D S_VERITY;
> =20
>  	/*
>  	 * S_DAX can only be set during inode initialization and is never set by
>  	 * the VFS, so we cannot mask off S_DAX in i_flags.
>  	 */
> -	inode->i_flags &=3D ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
> +	inode->i_flags &=3D
> +		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
>  	inode->i_flags |=3D flags;
>  }

[Severity: High]
Can clearing S_VERITY in inode->i_flags before re-setting it open a window
where concurrent readers observe IS_VERITY(inode) as false on a live verity
inode?

An unprivileged file owner can invoke FS_IOC_SETFLAGS on a verity-enabled
file, reaching xfs_diflags_to_iflags(ip, false) while open() checks
IS_VERITY(inode) without holding the inode lock:

CPU0                                 CPU1
xfs_fileattr_set()
  xfs_ioctl_setattr_xflags()
    xfs_diflags_to_iflags(..., false)
      inode->i_flags &=3D ~(... | S_VERITY)
                                     do_dentry_open(O_WRONLY)
                                       xfs_file_open()
                                         fsverity_file_open()
                                           IS_VERITY(inode) =3D=3D 0
                                             <-- bypasses -EPERM
      inode->i_flags |=3D flags

A racing open(O_WRONLY) can observe S_VERITY transiently cleared and obtain=
 a
writable file descriptor to a sealed verity file.  In addition, plain
read-modify-write updates to inode->i_flags omit the atomic try_cmpxchg
barrier in set_mask_bits() that fsverity_active()'s smp_mb() pairs with.

Updating inode->i_flags via inode_set_flags() and leaving S_VERITY out of t=
he
clear mask (like S_DAX) would prevent the transient clear and preserve the
required ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D8
