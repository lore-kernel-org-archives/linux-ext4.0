Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034493;
	b=TQtk+iStacNBknXvQlfLUPFcWkxiiaQkxcSAjU4EMJRsyUd2I4D7ZN7xEBNiTkMy75KM
	 AOdZE3+iTislqMkNxH839VjCu6zZTK+rNh2BSlgOgUR3Q2Z92JHLOOIRKzO1QiW88nZrh
	 Tv7cUw84FFN4a5YLO+a1Gv/3AlfzjKUEnLkOE7bx8Q4pEv7x/ZM+1UUXBcumG29Hc09vI
	 YMN6mtdzVmn5hQcahen4CcKbU8b6yCu5mvFQ5okuWH2j/Si/EPgaqfD6RqXVaVepm+bWo
	 /suBxDkQgBui5ahRwKT9Kf80QLhEgxPT39Wg+A2IZ6l0BuZGQ4e2leO1ZQMtZ9C3Tew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V0rfK74WoGGvzeibDo6LIw9mXhBfPPFg9GcNI7Sng5U=;
	b=kVEOG0bjxF+qZ+bJcxVVsCydtg3RkgkzNjfQJH0+kex9RQlbTHcgEzgI0+2JuGOj55mO
	 +B5Nd++qtnv4p/VGIilimwThkftldIXcocmkNlQEMAWVv14D3ObhznqhIT3yB1Q4o8C3h
	 ygtbNxmWvmBDeRrFIw7gti2xqqbZBD3t6ldbAlSJxn4Xy3fEGv3tImASnm67d2MWrBR7f
	 Q8eLk0+cKZ1oTviC0OhSEkK9VMFMGuaL87XmKvJYi7a7x9kHM9uJd4qX4X9WfUHp1SbFj
	 hJgjT6MVFN7EyAVrTqVi24V84mrLqAjY0H+bcgm9yk9gtYyha87Htp7wUws5RCKChZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVVOZEwL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A5D606A31A;
	Sat, 12 Dec 2026 00:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVVOZEwL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26DCC1F01564;
	Sat, 12 Dec 2026 00:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034492;
	bh=V0rfK74WoGGvzeibDo6LIw9mXhBfPPFg9GcNI7Sng5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bVVOZEwLT/Ev1ADHMOudIU17vXtzyrDovnqhUMMmvblVs8z4EvqUKbbrZygbUHOhE
	 dwGLtjIdsoP2dl1NXLzj22YqnRpneRRcAjgj9demXj4J31jt2NF3CrWB0AcHmfl0tq
	 WccCvTz9YLb9Zwn37rqjufAnt+ZULogdMnOOSEYAZaVm2RhffNlhfa7EokT0PMEri4
	 UgtIfaZiHVxnBCF+eg8nKOs1WUsxn8MTRpvzwWUrUb9ZBhigN4wX2kHSghzxB/xBc6
	 kKvef2gHNeRI3PbthSyxb7vf78F+hAg/xjwVuRa67H2+YqaCJAXiwIUtsVRnR0rfnD
	 p/f0Lho636l4Q==
Message-ID: <sashiko-outbox-264764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261211233232.76047-13-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-13-aalbersh@kernel.org>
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
Date: Sat, 12 Dec 2026 00:14:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xfs: libxfs header xfs_format.h uses kernel VFS macro
  MAX_LFS_FILESIZE
--

commit 022bf88aebd113fe09c3bf053f65954c732dc18f
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: introduce fsverity on-disk changes

This commit adds the XFS_SB_FEAT_RO_COMPAT_VERITY superblock feature flag,
the XFS_DIFLAG2_VERITY inode flag, dinode verifier checks, and fs-verity si=
ze
and alignment constants.

> diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
> index 469e879149ac2..e6711a4868834 100644
> --- a/fs/xfs/libxfs/xfs_format.h
> +++ b/fs/xfs/libxfs/xfs_format.h

[ ... ]

> @@ -2031,4 +2037,30 @@ struct xfs_acl {
>  #define SGI_ACL_FILE_SIZE	(sizeof(SGI_ACL_FILE)-1)
>  #define SGI_ACL_DEFAULT_SIZE	(sizeof(SGI_ACL_DEFAULT)-1)
> =20
> +/*
> + * fs-verity stores the Merkle tree in the data fork past EOF, so the fi=
le data
> + * blocks and the tree blocks share the inode's xfs_fileoff_t address sp=
ace.
> + * Cap a verity file at half of the addressable file-offset range (in fi=
lesystem
> + * blocks) so the Merkle tree always fits in the other half.
> + */
> +#define XFS_FSVERITY_LARGEST_FILE_FSB(mp) \
> +	(XFS_B_TO_FSBT((mp), MAX_LFS_FILESIZE) >> 1)
> +
> +/*
> + * Largest di_size, in bytes, that an fs-verity inode can have on disk.
> + *
> + * fs-verity stores the Merkle tree and descriptor in the data fork past=
 EOF,
> + * so reserve half of the signed 64-bit file offset space for them.
> + */
> +#define XFS_FSVERITY_MAX_DI_SIZE	(LLONG_MAX >> 1)

[Severity: Low]
Should XFS_FSVERITY_LARGEST_FILE_FSB() be defined in xfs_format.h when it
depends on MAX_LFS_FILESIZE?

fs/xfs/libxfs/xfs_format.h is a shared libxfs on-disk format header synced
with xfsprogs, and nothing else in libxfs uses MAX_LFS_FILESIZE.  Because
MAX_LFS_FILESIZE is a Linux VFS macro dependent on word size and PAGE_SHIFT,
it also diverges from XFS_FSVERITY_MAX_DI_SIZE on 32-bit architectures.

Moving XFS_FSVERITY_LARGEST_FILE_FSB() to a kernel-only header, or defining
it in terms of on-disk constants such as XFS_FSVERITY_MAX_DI_SIZE, would
avoid pulling a kernel VFS macro into libxfs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233232.7604=
7-1-aalbersh@kernel.org?part=3D12
