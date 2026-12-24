Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114530;
	b=Dj3E6xYrlurqIVyvUMfhuOy23HFFPlIYWzo0Wd8mTVAI1mi6vd06CHgT/jD6CEIkyCr+
	 +FKoHSAx4ksy7OHUgVNHxB7P2O4ka/aMP9zcak+pGZSeah11p1tuRHkYxAX76Lsihjv00
	 XkvUJJGkFHJsV5mbZqb6ptj7T8+fQVVqx4RI1IF/SNNTdDvNbSiF7xC8GYjC185YHaDim
	 ghypS0jrHHY84yTHZ9us51XGzovZE9qL5JTJ1ipPZ0bxHxlBxJSf/7pOFHQtGJLNNxqb6
	 eoy+7Tn8O+sOskVStmZDRA2wrf26aLvnltdOEgkJ2/fsjlSGpcGgnBbzcIcqYGdXbBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UdN2CF2YNzSiE956V4dHJG0ZsJip0RCrwlM2Bz/BKj4=;
	b=tzP/5LtBAbz+a5oevegSSB9lpH+SUd7+4aPbLZNregeslZ6EtopT8pUZ2fjOTaLhX0oi
	 DeDHwSYEYQC6aS1L5+KuIEDFiRW9zBNYKwfhvVd1wsYRWqhA7gN2GFWUYTsKFBkQEypPl
	 R5GVk1dYuzb5D2U0ghMgNShxeG7lmvZWP++XHorjj755luDvge3uoBkIl0eTQhabMo2ZG
	 ouzXH52p0i2GdOzrsq+vZnX2bARqCtKEVqFfE32kOy+q19w37ES3GuUB+a5PZP9LDN6Sw
	 ejedEFlgILOefaHmJbhhd+eS2Y0roSDWQhbMfpJqD4v5K8q/v/msjfvhpFBgcT6zIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5D78QVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC801606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5D78QVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CAC51F000D9;
	Thu, 24 Dec 2026 12:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114530;
	bh=UdN2CF2YNzSiE956V4dHJG0ZsJip0RCrwlM2Bz/BKj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l5D78QVj/86+5xBPBS06fn7hYPHGTHpmTcj8Okn9Asiwb7QvJF7gJ/52pNgKfO4Oy
	 184kvlkRBxTYsX37CMmEjuvl33LL3BYdJZ9B6HXhO2aQCn2pw5ROxRKsXdR+SC3EiF
	 Qs1Tg1x4fhcX7XZtsa/FDiDUH/S7g8mBZ8k9q9/vEaSjBdlilC5siEMsRZSpOz39kO
	 ShePC2bzD5/hZeTg+VKxfebRCnl6512YzswdjaXmeubagBl96mRzlTRpEVSIzHfyte
	 73dIOn3oSnGHaUnY6Ut+VafdecDPPaIQNoldcqj15N+j5wgMM/wnKg7zvIURpN6cSs
	 ddG0kjO4vR4oQ==
Message-ID: <sashiko-outbox-287296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ext4: keep valid groups usable next to a faulty
 bitmap in the cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261224-mb-faulty-bitmap-v1-2-ef15dd836a4d@samsung.com>
References: <20261224-mb-faulty-bitmap-v1-0-ef15dd836a4d@samsung.com>
 <20261224-mb-faulty-bitmap-v1-2-ef15dd836a4d@samsung.com>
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
Date: Thu, 24 Dec 2026 12:15:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: ext4_mb_init_cache() caches all-0xff folio on
  non-corrupt error
--

commit 70422548181b85548992364ed719f9d10d985b6b
Author: Daejun Park <daejun7.park@samsung.com>

ext4: keep valid groups usable next to a faulty bitmap in the cache

This commit changes ext4_mb_init_cache() to skip a group and continue when
ext4_read_block_bitmap_nowait() returns an error, rather than aborting
initialization of the entire buddy cache folio.

> diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
> index b78bf33f9570a..15f15a77cb166 100644
> --- a/fs/ext4/mballoc.c
> +++ b/fs/ext4/mballoc.c
> @@ -1437,7 +1437,7 @@ static int ext4_mb_init_cache(struct folio *folio, =
char *incore, gfp_t gfp)
>  		if (IS_ERR(bh[i])) {
>  			err =3D PTR_ERR(bh[i]);
>  			bh[i] =3D NULL;
> -			goto out;
> +			continue;
>  		}
>  		mb_debug(sb, "read bitmap for group %u\n", group);
>  	}

[Severity: Medium]
Can continuing here publish an all-0xff folio as uptodate when
ext4_read_block_bitmap_nowait() fails without marking the group corrupt?

When ext4_sb_getblk() returns NULL, ext4_read_block_bitmap_nowait() returns
ERR_PTR(-ENOMEM) without setting EXT4_GROUP_INFO_BBITMAP_CORRUPT.  Skipping
the group lets ext4_mb_init_cache() reach folio_mark_uptodate(folio) with
the 0xff-filled folio still in s_buddy_cache.

If an initialized group's folio is evicted and reloaded during that
failure, later lookups see an uptodate folio with the corrupt flag clear.
ext4_mb_simple_scan_group() then finds no free clusters despite positive
bb_counters and triggers ext4_grp_locked_error().

For an uninitialized group sharing a folio with a healthy sibling,
ext4_mb_load_buddy_gfp() also turns the skipped -ENOMEM into -EFSCORRUPTED.
Should this only continue when EXT4_MB_GRP_BBITMAP_CORRUPT(grinfo) is set
and keep goto out otherwise?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mb-faulty-=
bitmap-v1-0-ef15dd836a4d@samsung.com?part=3D2
