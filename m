Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715420;
	b=NXB5TgZmLYrx56E8dk6SlLyIMOfcQ7VFrnsHan3MOkgB2lGvraFXkjhxrtWK20vI9++F
	 riU+HkmvebI08sabjWRU4DToUbkTCgYNRZ/okQ3jBrk+rpS9OKcNNQKf9s3Aq43UZIlg8
	 MYZGnuEwj/RcKx5clC+hBHRC/OShZ1wbF2Bj4aFISsSM7oLb5mQkXkRNKOxkC/ZRKdNWU
	 DJDVKU3octy8HWqjAmChEM8elynq57HOePd8ZOeyTWxZaKm5w+sXkPhv8TRR/JP7w2IWz
	 k5Q6D3m7oCv5o0fGW7AeSUuMO6aBAxUfB7NSDFSgipP0UWY1cFzZymmsiu1L+KaVRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715420;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+jmots+9mhM9X378PHqznpwdaLzlpiwE7HISjLm7+VM=;
	b=EkBJ5ENLaBErl9AGFPD0aaUTcRtS6ShtWMZLRBKGMaMAaODMDqpdhMQRxbPW79a/N2Io
	 dqqE2ES99kSeyhfNmlhq8FGJpuhqf2B8xSlMj2qINXFPt2+XlGIlksiHkjfTOpen0ox+2
	 GsOHRhUlYVVjaCnaK1D3kW7rzNK+sVVh1aixF8R7Lxd6WGpMsTR9/Ndo/vtJE+KxGZs/Y
	 mYxjFeOMo2i3RneNyp7VoNKvGx+6acBDyQqJk+EP7icPYnwm6ryNZ8RlmToD/ad4ZcUQh
	 zdVUJrCX59I7aUcpEkmmkF56UValA9AAjRsi0rQumsTx6uusnA2VXiPl2VPm8w4jemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOPp4+9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867A0606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOPp4+9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32411F0092B;
	Tue,  8 Dec 2026 07:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715420;
	bh=+jmots+9mhM9X378PHqznpwdaLzlpiwE7HISjLm7+VM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EOPp4+9hnIkLWdwJc3u/vLxMzNE5Uc4ZjthhHmcHzIwy3pviaocfGCJIjvNHVkFaj
	 iADoPx05wEpH9mHhH5zmfAx64jdLftyi17JcxIwC9ZuHuDHIejaA3TJ8TuGRwITpE4
	 fB6R6E5TablrT/jyYhkTmv93ogGKXUZPFHL6NFEfSPmMTRRkuwSg9tx+aBQ8wFyDyX
	 o8eFNC28/2QUz3/VGRqmuB3eyV0yJB7ozSsyPxGcoK1f7O1QGUoi6CsWGMl7ibIXNt
	 njwsj6xIRWN/l4IDkGCBo/rflQHH5wtM9GbU4tfDtqXcpFVPooXYmNdOZJPpOJ+w1R
	 FW6RoPdLb/kOQ==
Message-ID: <sashiko-outbox-255928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: account buddy cache as kernel file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261208072545.672340-1-sunjunchao@bytedance.com>
References: <20261208072545.672340-1-sunjunchao@bytedance.com>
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
Date: Tue, 08 Dec 2026 07:36:59 +0000

> ext4 stores its multiblock allocator's buddy bitmaps in a per-superblock
> internal inode (sbi->s_buddy_cache). This cache is shared across the
> filesystem, bounded by two blocks per block group, and consists of clean,
> reclaimable folios.
>=20
> Currently its folios are charged to whichever memcg happens to load a
> block group first, inflating that cgroup's memory usage and risking
> unnecessary memcg reclaim or -ENOMEM under a tight memory.max limit.
>=20
> Mark sbi->s_buddy_cache->i_mapping with AS_KERNEL_FILE when creating it
> in ext4_mb_init_backend() so its folios are charged to root_mem_cgroup
> and accounted in NR_KERNEL_FILE_PAGES.
>=20
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208072545.6723=
40-1-sunjunchao@bytedance.com?part=3D1
