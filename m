Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367564;
	b=OsJRZohtNStEUNW93lMikQ8uF4kddXS0O19Z1Pj6WbJ77qgQlixBeCFTKdE7yj6eXMdx
	 7PNxxB44eLtEMtvQi7l3i4syyP0F0nxDC/ZfWXbCqtSctcpvg8whDjJ8dDxtgYR/0Ir3W
	 hlftHdzXHL/0HIQ/dLSwh8hPfSnSDgFDcDX3TZsTrF/+vf2UBn/U4hiB2YbyYuLNUZ2TE
	 qNGm/b0R9HLL9crp8Ka9IvWvMG/aFC6UG84+fkgyleH/finnUVzMhCc0wSAwrOTtVei1D
	 OcXpHyuUno6AfK6UV2kJhj5BviXt/CFCvsxSDJ+IumptajxjBVboZUax0oAyw6jVsgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rAalYYkt2algo8wra9NGHNsVe3RGgdLO/8XAUbVxkJs=;
	b=u8qy2eVoFlA7OCkzeJdAB9d8U5kXGnpYQjxhz/bZNFhh0sfSqDdPQbl9NhmLFqheSVam
	 Vyu9teI1b0MfetkPpsmE1jRBlJyoqA/KAealoY3QeZ3wtznm3NRvauIn8s8XG1/Wuysrp
	 d/Jp3ek7KK0YTsr6l3Bf5pcDvuNIB+obvXCoZZnjoxRM/E20EvJF9ZwlVsHyD0ZZC9jhH
	 JvsPlppL7d9d7ReVMSNI4gUpfpIPhMYbvCnNCLkqMHAhl9kwnSBBD/zS2EMvySppXMKQW
	 zNVQWVY00JfBI9092hoYeVyqPm3n2POjj6zZtI8DDDsTAwG/LSMSgPG8fRv9rnJPpnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFPV0Jg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A6A606A32C
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 06:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFPV0Jg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF2D1F000C2;
	Fri,  4 Dec 2026 06:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796367564;
	bh=rAalYYkt2algo8wra9NGHNsVe3RGgdLO/8XAUbVxkJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XFPV0Jg5z/VsRjKpthAixGHtFKaw7O0RZkcwyBSyy2u57L9n2SLOR5UYQf2DGeWlg
	 O/9plnMupoLVOCcsmKoH1rEv0OlUjKMlL3u25QC+9NWP33TrFKvpokKDa0Ut2Uo1R9
	 c6g2wDjy8TiUkJj5kpzpYLY3yYF1uHn5wqTOGdNHPa9lrfpaZaeKpEtJ5lwy6MOAFC
	 5LhCTE8qoAZ9HhbCvU64Bz2hx0GyAljoTUYaR0AX8f8gS2hDU45rAcnR2iPvSc6gE/
	 d3n9Uz27Md4Brk3KSak5D/HDBSgXy/BPS4iFr6V8kVcHLCBonSfhFHb8SH3hCOQUEK
	 0vXttSxiG2RBg==
Message-ID: <sashiko-outbox-249274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: validate dot entry before reading dotdot in htree
 readdir
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwoncho18@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <179636470936.1110822.11479118660789833770@gmail.com>
References: <179636470936.1110822.11479118660789833770@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:59:23 +0000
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
- [Medium] ext4: ext4_htree_fill_tree() inserts dot before validating
  dot rec_len
--

commit 6f4ef7a8631413a1ffaaa8592a0cf12dd1285622
Author: Kyuwon Cho <kyuwoncho18@gmail.com>

ext4: validate dot entry before reading dotdot in htree readdir

This commit validates that the '.' directory entry's record length in an
htree root block matches the offset of '..' in struct dx_root before
advancing to '..' in ext4_htree_fill_tree().

> diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
> index b2753daad49f4..6b3d82d220a5a 100644
> --- a/fs/ext4/namei.c
> +++ b/fs/ext4/namei.c
> @@ -1054,6 +1054,13 @@ int ext4_htree_fill_tree(struct file *dir_file, __=
u32 start_hash,
>  	}
>  	if (start_hash < 2 || (start_hash =3D=3D2 && start_minor_hash=3D=3D0)) {
>  		de =3D (struct ext4_dir_entry_2 *) frames[0].bh->b_data;
> +		if (unlikely(ext4_rec_len_from_disk(de->rec_len,
> +						    dir->i_sb->s_blocksize) !=3D
> +			     offsetof(struct dx_root, dotdot))) {
> +			EXT4_ERROR_INODE(dir, "Corrupt dir, invalid rec_len for '.'");
> +			err =3D -EFSCORRUPTED;
> +			goto errout;
> +		}
>  		de =3D ext4_next_entry(de, dir->i_sb->s_blocksize);
>  		tmp_str.name =3D de->name;
>  		tmp_str.len =3D de->name_len;

[Severity: Medium]
Does this leave '.' stranded in info->root when readdir starts at offset 0?

When start_hash and start_minor_hash are both 0, the preceding block already
inserts '.' via ext4_htree_store_dirent() before this check fails with
-EFSCORRUPTED.  In ext4_dx_readdir(), info->cookie was already updated and a
negative return jumps to finished without freeing info->root.

On the next getdents64() call on the same fd, ext4_dx_readdir() emits the
stranded '.' from info->root and retries ext4_htree_fill_tree().  Because
'.' was emitted, getdents64() returns a positive byte count instead of
-EFSCORRUPTED with f_pos still at 0, so repeated calls loop forever.

Checking de->rec_len before inserting '.' avoids mutating info->root before
rejecting the corrupt entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179636470936.111082=
2.11479118660789833770@gmail.com?part=3D1
