Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583289;
	b=29SSPvVi4I23fE4bRoYUKZoZPC4pq0p/juj0JW02QJIgu1Rn8XWDQyQKzED4KPv1Pqpb
	 9zHg+PPWvnVdBEAh041O2vMwK3xjGAKUgrbi82Z62LKPBN3XsuSAPrn9WrcL25WFkvs3Z
	 96o9LPgXebwtZ/NAbtmdQZZBPkxRg6IHlE9Wgff96hTGUc0KUki38XSSC5/pLbAA5a6oi
	 9cXPL/IcPNLDd4ly9xCug4CJCKyL5rCLKoDGmHaET+KD9k+NtxgfOD1lqpCTplMA0YIQW
	 irPRltV9WF/CAhagcjjCGvO+3oNRHsZDnrXoV+xgRO1fBZPN/Qg/dtJ2qe9BA6SeJyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IaD/aUtikEdlQ1NeppGc9OwVA6vxh8eUZL0Hb48rgys=;
	b=BjtI8PvVqGRJ0/kL4Xdc1fHa5s5SSP1JoRTsEePecw6vwV4sNBJ7PKOsP2nwNkKNLAxo
	 PzXX1sql3AMGDS90sQ0kWUZ1DEhsvYgsnsEcSk4qHh82ScOY5jEPtW6YO9x5iGSfQi2Sj
	 9iY3CydR84/9IAl4dAzeVmaL27xIMO6ZMQhn0v4HotaojEKmbNPkGoWdSJyqslBUdRv2E
	 QzUkJL9KMG393zQ31H6OdA/9aHMDLl0iLlpq6SXWGdhLrbit4BcQFxBdReZrT2N4MmPsR
	 PpqRL3fuwkXllg3uqYecNdoMJ/yRiaCdA5y0jFguouqUiPqJVk9wgkpc7dy9ezuPEQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZC0FGll+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB65606A31F
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 18:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZC0FGll+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526931F0092B;
	Sun,  6 Dec 2026 18:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583289;
	bh=IaD/aUtikEdlQ1NeppGc9OwVA6vxh8eUZL0Hb48rgys=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZC0FGll+SUNJugeY6jigmAJ+H5DRpC72EVa9fxtN+lPPGrIV9a3ZJ1oMEk71pUR06
	 uQJ87kUGN1gjIlmfkhiEI4hQZ7wuayDOxHfoHiY/Ysa/WkG8U4VRtF2/xjKzggNFXi
	 Ua0so/R/b/0Zl8gWATc4SJ/OG2Cd+1dG6OpNtvo6MUS6SqY+EO2RZ3M42vFqUpLwR2
	 VUN4scFt5dQGSJstMMln8OTNLXHjapj2d0glVhEYIm9HEBO0snxNUP1SZZy/dQbGCe
	 JEYssaX9oC5QrWdSiyJyaojqNEq5O/PZwyxJhO8H8s9naqtkYzNPOjzwR+S82zmHI0
	 uC08Er9fb9mAw==
Message-ID: <sashiko-outbox-252735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: check a cached xattr block before comparing it
 for sharing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261206183029.1771074-1-piyus@iiitd.ac.in>
References: <ext4-xattr-cache-cmp.20261206@iiitd.ac.in>
 <20261206183029.1771074-1-piyus@iiitd.ac.in>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:54:49 +0000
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
- [Low] ext4: newly created xattr blocks omit set_buffer_verified()
- [Low] ext4: ext4_xattr_block_cache_find() leaves corrupted mbcache
  entry reusable
--

commit 44ff28bde766507eb1da04ff97f99ee77e0ca471
Author: Piyus Kedia <piyus@iiitd.ac.in>

ext4: check a cached xattr block before comparing it for sharing

This commit validates candidate xattr blocks returned from the mbcache
with ext4_xattr_check_block() before ext4_xattr_cmp() inspects their
contents, returning the validation error on failure.

> diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> index 277731c424a09..cd90595acb997 100644
> --- a/fs/ext4/xattr.c
> +++ b/fs/ext4/xattr.c

[ ... ]

> @@ -3196,7 +3197,20 @@ ext4_xattr_block_cache_find(struct inode *inode,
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

[Severity: Low]
Will freshly created xattr blocks hit the buffer_verified() fast path
here?

When ext4_xattr_block_set() writes a new xattr block, it calls
ext4_xattr_block_csum_set() and set_buffer_uptodate(new_bh) before
inserting it into ea_block_cache, without calling set_buffer_verified().

The first ext4_xattr_block_cache_find() lookup therefore takes
lock_buffer(bh), recomputes the block checksum under metadata_csum, and
rescans all entries.

Calling set_buffer_verified(new_bh) alongside set_buffer_uptodate(new_bh)
in ext4_xattr_block_set(), as ext4_ext_grow_indepth() does, would keep
newly written resident blocks on the fast path.

> +		if (error) {
> +			brelse(bh);
> +			mb_cache_entry_put(ea_block_cache, ce);
> +			return ERR_PTR(error);
> +		}

[Severity: Low]
Should this clear MBE_REUSABLE_B on ce->e_flags before returning the
error?

On a filesystem mounted with errors=3Dcontinue, leaving MBE_REUSABLE_B set
keeps the corrupted entry reusable in ea_block_cache.  Even unlinking the
inode that owns the corrupted block does not remove ce, because
ext4_xattr_delete_inode() also fails ext4_xattr_check_block() first.

Every later setxattr() on unrelated healthy inodes with the same h_hash
will then hit this entry first in mb_cache_entry_find_first() and fail
with -EFSCORRUPTED or -EFSBADCRC until memory pressure evicts ce or the
filesystem is unmounted.

Calling clear_bit(MBE_REUSABLE_B, &ce->e_flags) before
mb_cache_entry_put(), as ext4_xattr_block_set() does, would let later
lookups skip the corrupted entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206183029.1771=
074-1-piyus@iiitd.ac.in?part=3D1
