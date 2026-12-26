Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275707;
	b=Upa21vDlyRxTQJx9v+NFeYlixPQa46Eum+7qx2yGSSjqkbrcgfugwE6kbOsJPgwvKwl6
	 Udsc2THT3nF38iYKhaLYLZz3kkcTgUrPkM3f3XpmsONRicXoWPQ3pAOXUmko1w+kQQRtv
	 1NUz7WYhjO0WUtCfmrNYupColXX7IAoUiAbWOwe7Xodc+2JsVqIa5+Eqstp5hGM1Gsrec
	 6rtA9UsTPzYKb0+68UfXQh6kDgbgSxczrkEXfYS5RPbXhGjqLe9dY98bK4lmg4xwCayQI
	 rIfg0GCJxYJLnr8dcHqwO7wbHXrsMPDGvqL5Z3x+Xf/geD+tHqWF+p+mXWzDITHd7BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ViLVYxs9wXmLeNyetr43cnj1c0wlv524Vb+lzXp+2AM=;
	b=42mJf4YmkuNfau9S0WE1EaNl+684H/Psz36rAQiydStk2C8Z5UTm43/FX3Fu2YjaXABE
	 o7jdMpmAKQUJi3p/3wRTVeff4fWcl4Gy0jh++9VVloKGbEJdb0FAbgIKe4Ce95cfCPKsW
	 bOKSO/Nh8mUYNZnb0KTv8qUiBLr404ixShD6dx3FFsA97g0UyxiImBsLfNMvrsL+QfWcF
	 u/G80zYRwZnyJtJ65KbkmzFzx7dcE1vvQNBa+ZHubaHMINu6aPaZfpFcIl4mqSc+X6CqR
	 UVJXOS4G/kBXZeEYyCgqZaw4L6aijnxMZqhy4dDeO9FCd4BpzmsDIx35DV1B3gablFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9NQ2EYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0F4606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 09:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9NQ2EYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFE41F000D9;
	Sat, 26 Dec 2026 09:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798275707;
	bh=ViLVYxs9wXmLeNyetr43cnj1c0wlv524Vb+lzXp+2AM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9NQ2EYe3yYT1HV2CXh7cKfYwd1RJBKzZ6XaSGqzHy6/vVRGFle7EaEk56ZWc+cyc
	 KuwxB/9CM3TCIJ18G9UOlRuYSGPB3Wltl8ayWZd9RFtZefhkEkj0OzayFaGLiEc3Nh
	 MlGZu8HZXYx1chRPQ6ZuVDnxZMojrJoZE2uUAIgu/naV6AcE2lJmvuOjtIvD2hR7A7
	 4m9ziwNdavRBaSEfU72Fg0uTkX42nKRYFf/cPcwJAzZ9ZidyX7G4N1/JY1gbKLE4Ls
	 kf+C3VhhGgdOmIbYbwsyFxx3xxOvPA1YuvUh9yE3nYmzdyyai1p4iyH5TlkB+/Y/qM
	 1EbjdoR/ZdPwg==
Message-ID: <sashiko-outbox-288775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix BUG_ON when mb_group_prealloc is set to 0
 during allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yingjie Wang" <flashhhhha@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261226085102.4073327-1-flashhhhha@gmail.com>
References: <20261226085102.4073327-1-flashhhhha@gmail.com>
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
Date: Sat, 26 Dec 2026 09:01:46 +0000

> ext4_mb_group_or_file() uses group preallocation only when
> s_mb_group_prealloc is not 0.  ext4_mb_normalize_group_request() then
> reads s_mb_group_prealloc again for the goal length.  If 0 is written to
> /sys/fs/ext4/<disk>/mb_group_prealloc in between, the goal length becomes
> 0, ext4_mb_use_best_found() cuts the extent it found down to 0 clusters,
> and the allocation ends in
>=20
>   kernel BUG at fs/ext4/mballoc.c:4211!
>   RIP: 0010:ext4_mb_mark_diskspace_used+0x660/0x800
>   Call Trace:
>    ext4_mb_new_blocks+0x922/0x48a0
>    ext4_ext_map_blocks+0x1a2c/0x5240
>    ext4_map_create_blocks+0xe3/0x580
>    ext4_map_blocks+0xb47/0x13e0
>    ext4_do_writepages+0x1e30/0x3ed0
> [ ... ]
> ext4_mb_initialize_context().  Such a request is then allocated without
> any extra blocks for the group.
>=20
> Fixes: ebbe027797f6 ("ext4: use stream-alloc when mb_group_prealloc set t=
o zero")
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226085102.4073=
327-1-flashhhhha@gmail.com?part=3D1
