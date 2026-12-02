Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231857;
	b=XJbLHmcvwcs8kjTizm/eG+q0ObUiQnqMEdg/0JEKNU1jJtkYfYr2fJGGSmAKB4N2oB9T
	 Odxg3UDfT1RG+1ZDKvIsxh3qgslI7/4Ytrl+wZBxC6L7KSkMBENf8uUpUKpc69TOhqalD
	 rtiJ6sWBiCcNEoaDo1jFe2iLcTjWgl2PMllwmGlpQ+u8RVOsYHsdhuNdnMhEaFW+g8glC
	 9Ge0RSGVvFpzyOX3tQKRKJweBYcItmTNHl7rxlxmVknxvTZPmdPwGJ1SnOgMsr0BVESvg
	 KSYPdlYyCcGFq2ClezSKYAsaTQ0vxWU8B9Qrkcau3yxytXPv9YyBqoIUk/eZ5Ro00XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=u/NEUQIlje9t9/erjhE+l1l31Qx6tit+Sdd4Lpmfji0=;
	b=r048ssGXzQ3AR/Fjn6n7SkSkmWy5pXwC1a/7APMjsOX0vWBg4komhV/bzNz1Otz4OH4k
	 yvI7qC4aHCvVfOdjaXZj/6hubwrdASoOqoMoffD2U2OUQv8ILNsjmWwaLIFQnQoWz1Xbq
	 XMgMiMIXWHE3DFduEWjcINvmvty5ojVljRgEH6nY/gA+WIl6RVZ0EsmE+I8xpkb3Lm3ku
	 eSA8rrMEDIr/NgaLIYLZeZdQHb9KCfMv1x/lzsIjoP7//r8G7uNfkJOJn3hZ5d2piEFKW
	 z4lRKLna8IoHJgkg2RAp3EILMOLHQRxFifLEMsfeu0mJxMdRdZUPWepA+ZQzvJKzHMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTRl8ROK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9764606A31A;
	Wed,  2 Dec 2026 17:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTRl8ROK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25541F000C1;
	Wed,  2 Dec 2026 17:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231856;
	bh=u/NEUQIlje9t9/erjhE+l1l31Qx6tit+Sdd4Lpmfji0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cTRl8ROKQ3aakLzEFFzpPnrFXKFMnKkB6EnzOKkxNrJ0LNN0XgGCCyCLaXpQLa3Zl
	 sm815CaAq/Kq/mx468EQ+L2zLHcHgH/tgPLEfU8tO3tefH4/2AvPCytaPuvjoxMPQ5
	 CUifpGeAMCM2GxGNxhMkegVunryrFl1zowpbp0iogCEnEY965S7KYxf2r0ddczt1FR
	 5CrZuKmD11XwANWiqQHVw3MuILil851Pr5yiErENve+1XbEJNYf9GaxDfVvwQLXGuc
	 jdDm0gbN0nYzeQ3p2d9g7SxrBmyVKYrbsJer3fCEsfTTWxiT9kA5FwBH3Vl94SzGPB
	 WYuS+qRVVCQAA==
Message-ID: <sashiko-outbox-246316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v20 23/23] xfs: enable ro-compat fs-verity
 flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261202165653.767961-24-aalbersh@kernel.org>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-24-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:17:35 +0000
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
- [High] xfs: XFS_SB_FEAT_RO_COMPAT_VERITY enabled when CONFIG_FS_VERITY
  is unset
- [Medium] xfs: missing XFS_SICK_INO_FSVERITY clearing in xchk_inode()
  and repair
--

commit 5ecf493df61beb05b9242fc3c51aecbbc49d52d6
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: enable ro-compat fs-verity flag

This commit adds XFS_SB_FEAT_RO_COMPAT_VERITY to XFS_SB_FEAT_RO_COMPAT_ALL
so that filesystems with the fs-verity ro-compat feature flag can be
mounted read-write.

> diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
> index 2cb375bdbd76b..16d6e8931df06 100644
> --- a/fs/xfs/libxfs/xfs_format.h
> +++ b/fs/xfs/libxfs/xfs_format.h
> @@ -378,8 +378,9 @@ xfs_sb_has_compat_feature(
>  #define XFS_SB_FEAT_RO_COMPAT_ALL \
>  		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
>  		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
> -		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
> -		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
> +		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
> +		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
> +		 XFS_SB_FEAT_RO_COMPAT_VERITY)
>  #define XFS_SB_FEAT_RO_COMPAT_UNKNOWN	~XFS_SB_FEAT_RO_COMPAT_ALL
>  static inline bool
>  xfs_sb_has_ro_compat_feature(

[Severity: High]
As reported by Christoph Hellwig on v18 [1], should
XFS_SB_FEAT_RO_COMPAT_VERITY be excluded from XFS_SB_FEAT_RO_COMPAT_ALL when
CONFIG_FS_VERITY is disabled?

Allowing read-write mounts on a !CONFIG_FS_VERITY kernel lets online scrub
and repair run with fsverity_active() stubbed out to false, and
xrep_dinode_flags() skips clearing XFS_DIFLAG2_VERITY on realtime or zoned
inodes because of its IS_ENABLED(CONFIG_FS_VERITY) guard:

fs/xfs/scrub/inode_repair.c:xrep_dinode_flags() {
	...
	if (IS_ENABLED(CONFIG_FS_VERITY) &&
	    (flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
		flags2 &=3D ~XFS_DIFLAG2_VERITY;
		if (xfs_has_verity(mp) && S_ISREG(mode))
			ri->zap_verity =3D true;
	}
	...
}

Because xfs_dinode_verify() rejects that flag combination whenever
xfs_has_verity(mp) is true, xrep_dinode_core() logs and commits an inode
buffer that trips the write verifier and shuts down the filesystem.

[Severity: Medium]
Now that XFS_SB_FEAT_RO_COMPAT_VERITY filesystems can be mounted read-write
and repaired online, does inode scrub or repair ever clear
XFS_SICK_INO_FSVERITY?

When xfs_fsverity_get_descriptor() fails (including during
xchk_prepare_iscrub() -> xchk_inode_setup_verity()), it sets
XFS_SICK_INO_FSVERITY on ip->i_sick.  However,
type_to_health_flag[XFS_SCRUB_TYPE_INODE] only maps to XFS_SICK_INO_CORE,
and neither xchk_inode() nor xrep_inode_zap_verity() adds
XFS_SICK_INO_FSVERITY to sc->healthy_mask via xchk_mark_healthy_if_clean().

After xrep_inode_zap_verity() repairs a broken verity inode, the post-repair
xchk_update_health() pass clears XFS_SICK_INO_CORE and XFS_SICK_INO_FORGET
while leaving XFS_SICK_INO_FSVERITY set.  When the repaired inode is later
evicted, xfs_inactive_health() sees XFS_SICK_INO_FSVERITY without
XFS_SICK_INO_FORGET and marks the parent AG sick with XFS_SICK_AG_INODES.

[1] https://lore.kernel.org/r/aums8EgQ8eIoDL_w@infradead.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202165653.7679=
61-1-aalbersh@kernel.org?part=3D23
