Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644414;
	b=hLfo7ec4eGFDZeAEtxrsWp+GkuXwiTAkxNdN4E/B1Yq5gCQWw7iwJxbSA8Vd7ANgidWs
	 sRvOG4ZhtRJuxkFbOWN/sZOHiWum7FyLZFcRtc9EguewxLFGPYERF57NQVzeayZfY+hzF
	 WaoQLlbVfU6QuLtaaNcqSvzHUe3oii5nWTnpqXc1yzdR33K6ciR1OMj0CTZQV92QBzotW
	 uMvWJ0U0b892eyb9b/tskFY+E3hW2BDVWLNJc109Hc0BQTlY7RegROvTaHhqHrgUX2GEQ
	 VKsVlGdbZm80ZJqYuR60JHLKjMpwsRuoEE20VlYmEHv5ZMDMMtsGlraufsKZ13jcOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7O5Ze9rLOg5LGB8RG7dFKFh1I1H/95UEmknUj+/5Z4I=;
	b=vfbcqZ1csJfCqlCKjjKY1Jb6Auyq4MjiypNBKNAuRk5xsxCd9jzb/TPBktPRMr8rtaPt
	 bX3hZyhVHKumMlT7TZhVm6L1iuxTqsb82yrDYLukULIdLwDpyCH4zKJAPJ06P6vdSgwoG
	 A6QGLn6+qzu1UmrI81tO+1Tub61gP33Wy0/3heA5sF1dxZBGWO1o4Zupf6p4RezBEjgIZ
	 3HhDtHvpwKu5luT2X7Z4riW6SaNNZJgb+7lqFhE0/1BNutd55Cr88eCxjD06qTXmlODUw
	 LfNlhuYTQc8NQTpGmhKQjRl5hnyAPgDAAK0Uia/8ku5VyAVmbEE5GiC/9/NVVAZH+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYBHzLuj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2999A606A31F
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 11:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYBHzLuj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980941F00936;
	Mon,  7 Dec 2026 11:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644413;
	bh=7O5Ze9rLOg5LGB8RG7dFKFh1I1H/95UEmknUj+/5Z4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NYBHzLujbx4a8Yeyyf9VB1Awb65QqImAXiJUM1C82duMBB7v64G384087hRwMCtZH
	 7Ky53fLS/h1MmOd03d0em6/1/GPKVDEWD7KgK34/KLLoCG/q8Dn+oIT8g6XpmO4+Oo
	 3+WANL662fZIPPQQBAkCoxa29dEPrJtO5QqfPbx7wJHyITuHb9PbvO6r2C2HIhbRay
	 2G+85twEZ92MBt8fZjvDX14GJ6UAw3wHK5nMGU/KZTuUjGngSxqH9P5Mjcg2iIuGHj
	 M4qimzXlGACBuwi7zzB+IyxIOUHDH55C1SYWzZqBplyPcykmuEKrpmLaNJOqCcl0I7
	 H3hW8Z1cqwmog==
Message-ID: <sashiko-outbox-253946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: check a cached xattr block before comparing it
 for sharing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261207112652.2350490-1-piyus@iiitd.ac.in>
References: <20261207112652.2350490-1-piyus@iiitd.ac.in>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:53:33 +0000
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
- [Medium] ext4: ext4_xattr_block_cache_find() fails setxattr on
  corrupted cache entry
--

commit c57e19c1038f7f7c94c5c825cbdd28b2e08986c8
Author: Piyus Kedia <piyus@iiitd.ac.in>

ext4: check a cached xattr block before comparing it for sharing

This commit validates candidate xattr blocks returned by mbcache with
ext4_xattr_check_block() before ext4_xattr_cmp() compares them, and marks
newly written xattr blocks as verified.

> diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> index 277731c424a09..5de5fd687c4f0 100644
> --- a/fs/ext4/xattr.c
> +++ b/fs/ext4/xattr.c

[ ... ]

> @@ -3196,7 +3198,22 @@ ext4_xattr_block_cache_find(struct inode *inode,
>  						 (unsigned long)ce->e_value);
>  			mb_cache_entry_put(ea_block_cache, ce);
>  			return bh;
> -		} else if (ext4_xattr_cmp(header, BHDR(bh)) =3D=3D 0) {
> +		}
> +		/*
> +		 * The mbcache entry outlives the buffer: if the buffer was
> +		 * dropped since the block was checked, this is a fresh read
> +		 * that nothing has checked, and ext4_xattr_cmp() trusts the
> +		 * value offsets.
> +		 */
> +		error =3D ext4_xattr_check_block(inode, bh);
> +		if (error) {
> +			/* Do not offer this block for sharing again. */
> +			clear_bit(MBE_REUSABLE_B, &ce->e_flags);
> +			brelse(bh);
> +			mb_cache_entry_put(ea_block_cache, ce);
> +			return ERR_PTR(error);
> +		}

[Severity: Medium]
Can returning ERR_PTR(error) here corrupt an unrelated healthy inode
under errors=3Dcontinue?

On an in-place update of an unshared xattr block, ext4_xattr_block_set()
modifies and dirties bs->bh before calling ext4_xattr_block_cache_find().
Returning an error here sends ext4_xattr_block_set() to cleanup: with
bs->bh already dirty in the live transaction.

With an ea_inode, cleanup: then drops ea_inode's refcount and frees its
quota while the dirtied bs->bh already records ea_inode->i_ino on disk,
leaving a dangling ea_inode reference.

When !ext4_emergency_state(inode->i_sb), should this clear MBE_REUSABLE_B,
call brelse(bh), and continue scanning with mb_cache_entry_find_next()
(matching ext4_xattr_inode_cache_find()) instead of returning
ERR_PTR(error)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207112652.2350=
490-1-piyus@iiitd.ac.in?part=3D1
