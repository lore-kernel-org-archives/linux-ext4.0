Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034692;
	b=k1AonXzRnhvKMxjaygmB+JP7QknMS5QaeGOjv/aH38XSPgItwOsdviMaOQZ2xmCVmtVu
	 5jvLfSSp2mnV7Tpe5ku99iaQcoRtVL7A8Okq1QnamMeTqFYRVeV+i2wbqN4jYJwCBBH0p
	 sep2ozU0UD8/G5OSS2F1Xq4nQHUbgBAxKOdcxXwAz76xvTu0Ic2wuSemKofOHpY7Vdr+F
	 CorMj5JgaDxjY/VEWX8ji1aUES5n8+x709z0sjFdnVO6pMnvWiGzumbynqpT+ZchzoKxG
	 5WDnNc62NIWRq9qDl3tlKw6+TJxlSo+jWaRvMrvkvrq+AjmobfEjwklDKa3rJaeW2Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kfCiJ7iV8dlS0ql2g+naDb9YYIA0a7T0j29Tv+/AQP4=;
	b=cZhHTroBy7v14kA1O4f0DXu2pMspcQyx8PTx8GikaR3wivm3oRQzFz2l4xG/k3LxMh3S
	 Ltg6tzYvoN+QuKTf8RSIxJTzKiap/BbBvwp7nSR3Zkyp/fVa4hzXjjtWSfDy/xnDYlJX2
	 7hejsMHY5afWQ2u2A48QyrgRSlBJZ6+dAHOTx2W5W5T8OAeNCCgEGiP0dYp/x2Zj1YZr4
	 6muQEhRVQtXTO3KfkXw5GFWAlLsWgLnyXUFe+H0btRC4OLOvKJiaE+6AsM4gIUJkdshcU
	 yt2RVe0gY2tN7qukX0cx7SS8vIyvHI0igzmx4Sfg/UJcIbOU5szLMNhAM3pZ5opRJag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L4Pns/kl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DB5606A31A;
	Sat, 12 Dec 2026 00:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4Pns/kl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FFE81F01562;
	Sat, 12 Dec 2026 00:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034691;
	bh=kfCiJ7iV8dlS0ql2g+naDb9YYIA0a7T0j29Tv+/AQP4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L4Pns/klOfi8ncTaIt/v7nOwOwo0dNcD5QgT5fnz9xg8KTE4/kA3WG0Ybwrr8utPS
	 ZruWKArImm1tWocX+gaICrkdpFOLgUnC6Q2PDuAxPleTyB9ggY3+RT+iYAh82zLku9
	 ekLEXQG7tQ9dRhYh4trg9N3cCPN1yc+wSQHPEXAEe8XQGGlrd8d14F3tF5UCqbJhC/
	 +zUm7snpSJlu6AwEaG5Wv4TtZ7NnOv+1SruxSzeUyDmy34yCbIAd/Fr6j3PHFhkazK
	 wjrcHG9gtQ3GOd4EpU05ErC/l+e+p3rVx17s3eVX7ZZWfwHgbkTP3PXwz6dqdVXLm3
	 1DlqrY/sPdy3g==
Message-ID: <sashiko-outbox-264773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v22 25/26] xfs: introduce health state for
 corrupted fsverity metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261211233232.76047-26-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-26-aalbersh@kernel.org>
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
Date: Sat, 12 Dec 2026 00:18:10 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] xfs: xchk_inode() omits XFS_SICK_INO_FSVERITY on
  XCHK_VERITY_BAD_DESC
- [Medium] xfs: runtime verity descriptor validation skips
  XFS_SICK_INO_FSVERITY
- [Medium] xfs: xfs_fsverity_get_descriptor() marks fsverity sick on
  zapped data fork
- [Medium] xfs: xfs_fsverity_get_descriptor() sickness marking races
  with online repair
- [Medium] xfs: xfs_fsverity_get_descriptor() races with repair to leak
  fsverity_info
- [Low] xfs: stale healthy_mask in xchk_inode() survives repair retries
--

commit b2fa949324a7cc1376deedccf3b98714b67457d4
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: introduce health state for corrupted fsverity metadata

This commit adds the XFS_SICK_INO_FSVERITY and XFS_BS_SICK_FSVERITY health
flags, marks inodes sick when xfs_fsverity_get_descriptor() detects corrupt=
ed
descriptor metadata, and clears the flag in xchk_inode() when fsverity chec=
ks
pass.

[ ... ]

> diff --git a/fs/xfs/scrub/inode.c b/fs/xfs/scrub/inode.c
> index ebbe11d67c29a..e16b2910f3abc 100644
> --- a/fs/xfs/scrub/inode.c
> +++ b/fs/xfs/scrub/inode.c

[ ... ]

> @@ -867,6 +871,19 @@ xchk_inode(
>  	if (sc->verity_state =3D=3D XCHK_VERITY_UNCHECKED)
>  		xchk_ino_set_warning(sc, sc->sm->sm_ino);
> =20
> +	/*
> +	 * If this is (or was) a verity inode, record that we checked its
> +	 * verity state and clear any stale sickness.  After repair zaps
> +	 * verity, S_VERITY is gone, so the sick bit is what tells us that
> +	 * there is a stale health flag to clear.  Don't touch non-verity
> +	 * inodes, and don't clear the sick bit while we cannot activate
> +	 * fsverity.
> +	 */
> +	if (sc->verity_state =3D=3D XCHK_VERITY_OK &&
> +	    (fsverity_active(VFS_I(sc->ip)) ||
> +	     xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_FSVERITY)))
> +		xchk_mark_healthy_if_clean(sc, XFS_SICK_INO_FSVERITY);

[Severity: Medium]
Should xchk_inode() also add XFS_SICK_INO_FSVERITY to sc->sick_mask when
sc->verity_state =3D=3D XCHK_VERITY_BAD_DESC?

type_to_health_flag[XFS_SCRUB_TYPE_INODE] initializes sc->sick_mask to
XFS_SICK_INO_CORE only.  When xchk_inode_setup_verity() maps a generic
fsverity validation error such as -EINVAL or -EMSGSIZE to
XCHK_VERITY_BAD_DESC, xfs_fsverity_get_descriptor() never marked the inode
sick and xchk_update_health() only marks XFS_SICK_INO_CORE corrupt and
checked, leaving XFS_BS_SICK_FSVERITY unset in bulkstat and omitted from
XFS_HEALTHMON_CORRUPT events.

> =20
>  	xchk_inode_check_unlinked(sc);
> =20
>  	xchk_inode_xref(sc, I_INO(sc->ip), &di);

[Severity: Low]
Can calling xchk_mark_healthy_if_clean() here leak a stale
XFS_SICK_INO_FSVERITY bit in sc->healthy_mask across a repair retry?

Because this runs before xchk_inode_check_unlinked() and xchk_inode_xref(),
pass 1 sets sc->healthy_mask even if those later checks flag corruption
(or if a PREEN/FORCE_REBUILD repair runs).  xchk_teardown() releases sc->ip
without clearing sc->healthy_mask, so if the inode is evicted before the
post-repair retry and pass 2 hits XCHK_VERITY_UNCHECKED (for example after
a signing key is revoked), xchk_update_health() still applies the stale
healthy_mask and clears XFS_SICK_INO_FSVERITY.

Moving xchk_mark_healthy_if_clean() after xchk_inode_xref() and resetting
sc->healthy_mask in xchk_teardown() would avoid this.

> diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
> index 5a6779ba00cfa..b94be575253ee 100644
> --- a/fs/xfs/xfs_fsverity.c
> +++ b/fs/xfs/xfs_fsverity.c
> @@ -165,8 +165,10 @@ xfs_fsverity_get_descriptor(
>  	if (error)
>  		return error;
> =20
> -	if (is_empty)
> +	if (is_empty) {
> +		xfs_inode_mark_sick(ip, XFS_SICK_INO_FSVERITY);
>  		return -ENODATA;
> +	}
> =20
>  	/*
>  	 * Make sure we can open large file on a 32-bit kernel
> @@ -180,8 +182,10 @@ xfs_fsverity_get_descriptor(
> =20
>  	last_block_offset =3D
>  		XFS_FSB_TO_B(mp, rec.br_startoff + rec.br_blockcount);
> -	if (last_block_offset <=3D xfs_fsverity_metadata_offset(ip))
> +	if (last_block_offset <=3D xfs_fsverity_metadata_offset(ip)) {
> +		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
>  		return -ENODATA;
> +	}

[Severity: Medium]
Does marking XFS_SICK_INO_FSVERITY here create a false positive when the
data fork is already damaged or zapped?

When xrep_dinode_core() zaps the data fork of a verity file, it marks
XFS_SICK_INO_BMBTD_ZAPPED and immediately calls xchk_inode_setup_verity(),
which reaches xfs_fsverity_get_descriptor() and hits is_empty.  Although
xchk_inode_setup_verity() then classifies -ENODATA as XCHK_VERITY_BAD_FORK,
XFS_SICK_INO_FSVERITY is already set; later data fork repair only clears
XFS_SICK_INO_BMBTD_ZAPPED, leaving XFS_SICK_INO_FSVERITY stuck on the inode
and blocking normal reclaim in xfs_reclaim_igrab().

Skipping xfs_inode_mark_sick() when XFS_SICK_INO_BMBTD or
XFS_SICK_INO_BMBTD_ZAPPED is already set would avoid this.

> =20
>  	desc_size_pos =3D last_block_offset - sizeof(__be32);
>  	error =3D fsverity_pagecache_read(inode, (char *)&d_desc_size,
> @@ -190,10 +194,15 @@ xfs_fsverity_get_descriptor(
>  		return error;
> =20
>  	desc_size =3D be32_to_cpu(d_desc_size);
> -	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE))
> +	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE)) {
> +		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
>  		return -ERANGE;
> -	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos))
> +	}
> +
> +	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos)) {
> +		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
>  		return -ERANGE;
> +	}
> =20
>  	if (!buf_size)
>  		return desc_size;

[Severity: Medium]
What happens when the trailing desc_size is smaller than
sizeof(struct fsverity_descriptor) or when generic fsverity validation
rejects the descriptor payload?

On the initial buf_size =3D=3D 0 probe, xfs_fsverity_get_descriptor() retur=
ns
an undersized desc_size (including 0) without marking XFS_SICK_INO_FSVERITY
and before checking desc_pos < xfs_fsverity_metadata_offset(ip).
fsverity_get_descriptor() then fails immediately with -EMSGSIZE (or later
with -EINVAL/-EBADMSG in validate_fsverity_descriptor()), and
xfs_file_open() propagates the error without marking the inode sick, so
these corrupt descriptors are never reported in bulkstat or healthmon.

> @@ -202,8 +211,10 @@ xfs_fsverity_get_descriptor(
>  		return -ERANGE;
> =20
>  	desc_pos =3D round_down(desc_size_pos - desc_size, blocksize);
> -	if (desc_pos < xfs_fsverity_metadata_offset(ip))
> +	if (desc_pos < xfs_fsverity_metadata_offset(ip)) {
> +		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
>  		return -ERANGE;
> +	}
> =20
>  	error =3D fsverity_pagecache_read(inode, buf, desc_size, desc_pos);
>  	if (error)

[Severity: Medium]
Can xfs_inode_mark_sick() race with online repair clearing S_VERITY and
resurrect XFS_SICK_INO_FSVERITY on a repaired non-verity inode?

xfs_fsverity_get_descriptor() drops XFS_ILOCK_EXCL before checking rec,
reading descriptor bytes, and calling xfs_inode_mark_sick(), while
xfs_file_open() holds no inode locks:

CPU0                              CPU1
xfs_file_open()
  ...
  xfs_fsverity_get_descriptor()
    xfs_ilock(..., ILOCK_EXCL)
    check S_VERITY
    xfs_bmap_last_extent()
    xfs_iunlock(..., ILOCK_EXCL)
                                  xrep_inode_zap_verity()
                                    xrep_inode_clear_verity()
                                    re-scrub -> xchk_update_health()
                                      xfs_inode_mark_healthy()
    xfs_inode_mark_sick()  <-- re-sets XFS_SICK_INO_FSVERITY

A concurrent writer after repair unlocks the inode can also modify i_size
or write user data at desc_size_pos, falsely triggering XFS_IS_CORRUPT()
and xfs_inode_mark_sick().  Because XFS_SICK_INO_FORGET is not set, the
repaired healthy inode is blocked from normal reclaim and later propagates
XFS_SICK_AG_INODES on inactivation.

[Severity: Medium]
Can the same unlocked window in xfs_fsverity_get_descriptor() race with
online repair to leak an orphaned fsverity_info in fsverity_info_hash?

If a corrupted verity inode has a valid desc_size footer and a writer
writes a valid descriptor after repair clears S_VERITY, an in-flight
open(2) can still populate fsverity_info_hash for a non-verity inode:

CPU0                              CPU1
xfs_file_open()
  ...
  xfs_fsverity_get_descriptor()
    check S_VERITY
    xfs_iunlock(..., ILOCK_EXCL)
                                  xrep_inode_zap_verity()
                                    xrep_inode_clear_verity()
                                    unlock inode
                                  writer: write valid descriptor
    fsverity_pagecache_read()
  fsverity_ensure_verity_info()
    rhashtable_lookup_get_insert_fast()  <-- orphaned fsverity_info

Subsequent FS_IOC_ENABLE_VERITY then fails with -EEXIST, and evict() skips
fsverity_cleanup_inode() because IS_VERITY(inode) is false, permanently
leaking the entry with a dangling inode pointer key.

Also, xfs_fsverity_get_descriptor() reads inode->i_size directly without
i_size_read(inode) after releasing XFS_ILOCK_EXCL, which allows a torn
64-bit read on 32-bit SMP kernels once repair re-enables writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233232.7604=
7-1-aalbersh@kernel.org?part=3D25
