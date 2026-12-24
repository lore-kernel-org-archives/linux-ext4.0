Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138099;
	b=bwlMrko0N2DU0dcqGM4vaVbKOdFTvCVVcKL48ZYnXpzlk0sesS9jNYXsnnyuL0yWfoP2
	 yGjnt+CzVRDDMO0DhHqBfb2K82gNc5yd40g7RXl5xz1aXvoCUScwqNqAJ6Vx07EXVpgyQ
	 46tVkjKoOUT70zK1Kfq/b7i9tlz5ZMiaFh7HlISphwZ6dxPZRXFS+UhXLTL0Z3AMPCCRs
	 Q01BvclqPvGSfA0y7y1LP009ll4i3HAmUjaCHYFVLCE1BbW2FmuKyiX2f6ysFop6CqAqi
	 bCzjYVI1Qa99rGNBk5cxjJ6A7SKkoo6vGQK1iSV2amtofI3/v9twzowwlU7XJDEGfGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D0M0WEiWyDLCd1WVYRSC4mspQktCCmup7PNkw2xwn9E=;
	b=5ForiKnEjhfOpWPtNDWlfXE8G9zqdpngZTJU2Q+v1ZEwAi98joR9qg2Z9x1crdLRuaBd
	 Ww5JN+Ul+eeA1mYvse3L6tu2OA35c7FHKIqYE7rOi0CQmicRnJ0Utzaz0/vYLiQREROYZ
	 xLbzk+QRbKt5qR+gX8wKZay0BeLe3jG1CBRgJcbzNLHWzk2heEx6zYtWP/goOb7spxlP2
	 S/RvIteWm39PjzHKvBvuGCSQl/Ofb+3RP3SCvXM8B3gWWP89yKdgVWpK97FQNN5LyGye1
	 iYrLa2h5B/FgfxY8e/81C0mV/TEGPYaNAXCPSZYFhTmcxX9rb4OdfUvrMkUIQf1bjnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMptcl6j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A68606A320
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 18:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMptcl6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC61D1F000DA;
	Thu, 24 Dec 2026 18:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798138099;
	bh=D0M0WEiWyDLCd1WVYRSC4mspQktCCmup7PNkw2xwn9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nMptcl6jkMqqB0iSWTXAna9+8cFoerTxBTmOFtEJHLHkiMeeH6U754guQd34a4r7M
	 AhmJGFyolKKZuXJ/1K01l0GXKYbyhI3Me1+Q9kRyX5mm+ThCgvJgK5VpuLStbBXdYa
	 Xxazpmo8Ge8PXcd02nxl4hRnnGJc8VGbNlBGcnhaUkeEp87t2h3V4C3BBuxqCrONSH
	 iZcsRrbJkyEWG5qd2ylPYjms3OeCnaHC/T083JHxSiwD1W65unMLwM0GtYSsWvkH78
	 Cl/pcg9s/+TARIs7Dr9RxKzfaAZE8Lv46GDtKm765wqmOe8hEwT6GmsWQdeKdLUtAj
	 uEl7oZp0FQE5A==
Message-ID: <sashiko-outbox-287605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: refuse unwritten extents in ext4_ind_migrate()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S3VzaGFsIEtoZW1rYSAoT3BlblNlYyk=?= <security@opensec.in>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224183154.4092583-1-security@opensec.in>
References: <20261224183154.4092583-1-security@opensec.in>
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
Date: Thu, 24 Dec 2026 18:48:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: Fixes tag in commit message cites 996bb9fddd5b instead of
  d6f123a92974
--

commit fc445ec151b1c8f1840387a91300797729552cf1
Author: Kushal Khemka (OpenSec) <security@opensec.in>

> ext4: refuse unwritten extents in ext4_ind_migrate()
>
> "chattr -e" on an unwritten extent can lose blocks. They stay marked as
> used but belong to no file, and only a forced e2fsck gives them back.
>
> ext4_ind_migrate() uses the raw ee_len as the length of the extent. For
> an unwritten extent this value is 0x8000 too large. If the extent starts
> just below logical block 2^32, start + len - 1 wraps to a small number
> and passes the EXT4_NDIR_BLOCKS check. The function then clears i_data,
> the copy loop does not run, and nothing frees the blocks.
>
> An indirect map cannot describe unwritten blocks, so return -EOPNOTSUPP
> for them. Also use ext4_ext_get_actual_len() to read the length.
>
> To reproduce, as a normal user on ext4 with 4k blocks:
>
>   touch a
>   fallocate -n -o $((0xffff7ff9*4096)) -l 32768 a
>   chattr -e a
>   rm a
>
> chattr should refuse this, but it succeeds, and df shows 8 blocks less.
> One extent can lose up to 32767 blocks, so in a loop an unprivileged
> user can use up the free space without owning any files. Enforced quota
> stops this at the limit.
>
> Reproduced on an unmodified mainline kernel. With this patch, chattr
> fails with "Operation not supported" and no blocks are lost. chattr -e
> on a small written file still works, and the ext4_migrate KUnit tests
> pass.
>
> Fixes: 996bb9fddd5b ("ext4: support simple conversion of extent-mapped in=
odes to use i_blocks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>

[Severity: Low]
Should the Fixes: tag cite d6f123a92974 ("ext4: be more strict when migrati=
ng
to non-extent based file") instead of 996bb9fddd5b ("ext4: support simple
conversion of extent-mapped inodes to use i_blocks")?

The earlier commit checked len > EXT4_NDIR_BLOCKS, which already rejected
every unwritten extent because raw ee_len exceeds EXT_INIT_MAX_LEN (0x8000).
The 32-bit wraparound in end =3D le32_to_cpu(ex->ee_block) + len - 1 was
introduced later when switching to an end-block check:

  Fixes: d6f123a92974 ("ext4: be more strict when migrating to non-extent b=
ased file")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224183154.4092=
583-1-security@opensec.in?part=3D1
