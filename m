Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034230;
	b=a4ZHLwqAIIY9V4mbdCV6oGkLpewkdadxnWgTgQ/4V3xC8F9UIpDr8cUgRjihnzlA8OTE
	 nsr1ZpAmORU50sD2urFPcGPsY/rZmDlbZINmnjlflGZWbei9S2+AvfmZ1RLFVT/u7pokd
	 f/ZNYPYFsIeDbaVCdN4ngckyaHjczRTa+iPnVn5Kf2mqMm6WSButdPWOLfmFWGQENNK/l
	 ksP0iawLKFdHmxN7ZbczgcvJ+pF4g4krMqlxq5h+Cl6v/oEQwa1sTd9Z3Z9e1xdb0aAX0
	 /fj3JPX31v+skXdrPQ9L95kgBCam30Gd7kUa6XI7i7NtsFBCT5w+hu/Bul07UyLdw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NXXD9DJL2WsYFL2ATAUbpAs6S/pjEJfePzzpyGLpySg=;
	b=0oXM5UpqX16/ya3hO4WJx5LI/WbyE93f1YThGC9ko+Az9a9oS5LR1cuSyDqqCAnbYRWN
	 zaCWhivzOtAy3VYWo6l4ptVh4mFBofoIxa31RU2UcrXx145EQx4SPYiKORDXIPNIjVQZk
	 w6/AljKR6ZPMia5WGf7RnovKw/zsD0w3MKPYoN0YX/Yg1DUWlP3UOXc4YFrvDSKOGcima
	 cL5Chtb8atVH8cb7Pm99ckjbc3I/SNvQPwUaK/xFPPULIWxvMbNQaHQSr33ydlo+4gAOA
	 YHt4Vit//ExTBzIdZ64AckWcDMc9JuNhX02tb6tZzfoi2cc9pPGk7jt9QuDXicKuh1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuR4vgL5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C711606A31D;
	Sat, 12 Dec 2026 00:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuR4vgL5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FED31F01564;
	Sat, 12 Dec 2026 00:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034229;
	bh=NXXD9DJL2WsYFL2ATAUbpAs6S/pjEJfePzzpyGLpySg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GuR4vgL5dQmafE5n1LLCvL8FTCeRAk5vBHTg7C5XzHaYcJYxTbsIDNdSs3WkMWdik
	 CTGZRWkqizZ09S8KB7GFH7XziURT7biCKboRwVB+/XlmS9QweIo00M90qLYuRd4INt
	 gSSWaAgnVd5AVnNnOxBmdWzoM8koEvlUjBmabMOY2gn5TDfY+/GVGGN/nfov6lw5OG
	 mxc8ZFt19JXSDmPHhrcTiy2hugZSYx+yRJ3RuEn4HPvQAAMVBz9FEMnmUeginatbWI
	 CoWlTlZ/ket/yz5hDT9KPfqZ3Ov2syrPK4T0JUi/SiaXMArCI8oO5wCoBGMuVogJ5b
	 Y8y9DFZ4zOIrg==
Message-ID: <sashiko-outbox-264760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v22 26/26] xfs: enable ro-compat fs-verity
 flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261211233232.76047-27-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-27-aalbersh@kernel.org>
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
Date: Sat, 12 Dec 2026 00:10:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: xchk_inode_setup_verity() misses warning when
  CONFIG_FS_VERITY is off
--

commit aa9be7d0706db2b654a07d9c152011b4f3a2f806
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: enable ro-compat fs-verity flag

This commit adds XFS_SB_FEAT_RO_COMPAT_VERITY to XFS_SB_FEAT_RO_COMPAT_ALL
when CONFIG_FS_VERITY is enabled, so kernels without fs-verity support only
allow read-only mounts of fs-verity filesystems.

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

[Severity: Medium]
When CONFIG_FS_VERITY is disabled, does read-only online scrub miss setting
XFS_SCRUB_OFLAG_WARNING on fs-verity inodes?

Excluding XFS_SB_FEAT_RO_COMPAT_VERITY from XFS_SB_FEAT_RO_COMPAT_ALL still
allows read-only mounts of fs-verity filesystems, and xchk_validate_inputs()
permits read-only online scrub on read-only mounts.

When scrubbing an fs-verity inode, xfs_diflags_to_iflags() sets S_VERITY,
but xchk_inode_setup_verity() returns early because fsverity_active()
unconditionally returns false when CONFIG_FS_VERITY is disabled:

fs/xfs/scrub/common.c:xchk_inode_setup_verity() {
	sc->verity_state =3D XCHK_VERITY_OK;

	if (!S_ISREG(inode->i_mode) || xfs_is_internal_inode(sc->ip))
		return 0;

	if (!fsverity_active(inode))
		return 0;
    ...
}

Because sc->verity_state stays XCHK_VERITY_OK instead of
XCHK_VERITY_UNCHECKED, xchk_inode() skips xchk_ino_set_warning() and reports
the fs-verity inode as clean even though its verity metadata was not
checked.

Checking IS_VERITY(inode) first in xchk_inode_setup_verity() and setting
sc->verity_state to XCHK_VERITY_UNCHECKED when !IS_ENABLED(CONFIG_FS_VERITY)
would report the warning while still letting fsverity_ensure_verity_info()
be compiled out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233232.7604=
7-1-aalbersh@kernel.org?part=3D26
