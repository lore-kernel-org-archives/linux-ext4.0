Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653511;
	b=2i0Ovuv8soghdOFg+UVTrJsj3056De1j8/VWMsGbPDUp7uS2jvzMaHpeAAJ+fvu3dJH8
	 Xo2WN/Q4bAeUy8Lxkz6SAeRi918GnmeWnc0do6FWE9ZK2LAJOjWAi6Jvex3GVeSOpCh6t
	 mIjp5e6PBTjwnImuvLnqv8K8P1zwZWePq8x5obYNaSzmSzOhXzhlGLFE+0Jm8fE4SCQoC
	 mW+pa21zL56YHrtdnRWKfpXnjTsjfb3dhP/fQgfrbhigFkKZsSv7gfko6A/5/DR0P7rOW
	 UH4Gd/vh8AyjnBHOpdfYBNGPw+mBlNdO7mR0mbVZbqFP3CPaqeXXUL4IH2HC0HArcyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rkQ6iy5mumd/L/vljrnBnhT7SIyk3WdS8yFc16/+16w=;
	b=g4c3AQEItxGS+akj2R0NlaVNu+DBw3WYilezLr72Fq3QZ5MEJfXCJ7yghG44ZvSJQS55
	 fPVLRqTLZAGY1w7buo3kCLRiNaORBDj09hMQ3lGvTF23Vxa9kx9nnZcGQ0wla3BH8AP7t
	 F23vxhUpD++a52QU3QjLD3/T7NSt3ktuKik+6CvH3Wqop7FU4vNY5D7hLM6nZqSOM477f
	 oeCFDXANkjeiPmkv8MlbunxgmwketjMbtvbE69WR0ZNWlX7CMnWV0ILfeVxOYkeJO3nlV
	 oNragJl73oOAMw3HUnP5xfqQXpMnMo17ovgXFoiOzchOjLOWBJywV054Ize71OVVxGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebhMZOMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F317606A31D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 14:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebhMZOMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC1E1F00936;
	Mon,  7 Dec 2026 14:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653510;
	bh=rkQ6iy5mumd/L/vljrnBnhT7SIyk3WdS8yFc16/+16w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ebhMZOMi7Gs85sXYF4xy/gWD0IiA37kTplMxAa+2SXhtyYD0aQqv3RRcfDXByXbDW
	 7GKaFrdXaAGxQKnEytshoN+ktsHkGmMRtKyWwn9aN1A1UAAjkheJ+Hfm7KnLcmVLeO
	 YwiIlDfiwRRR2keP1vvaMvgrhp7f6hRrzoh6Hv/zs0xNW1HuEH4irczH0OCiazY94+
	 R3M4ZXVaIq9O7Ib9A3vjSjuskBS9p0TDISKBzF2GkMGiCCDPCBnvCKvV4yW/9+LxNX
	 uNRVXUKFkfMdQ5tBmBy2A3BCixQ0L7lAx/ryz7EJxoFhi/kw3c313vpAEpZMzU8H80
	 MJAvmtc8uPh/Q==
Message-ID: <sashiko-outbox-254232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: don't casefold a directory before the encoding is
 loaded
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261207140027.2577907-1-piyus@iiitd.ac.in>
References: <20261207140027.2577907-1-piyus@iiitd.ac.in>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:25:10 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> EXT4_IOC_SET_TUNE_SB_PARAM can set the casefold feature on a mounted
> filesystem.  It writes s_encoding to the on-disk superblock, but the
> unicode map, sb->s_encoding, is only loaded by ext4_encoding_init() at
> mount time and stays NULL.  ext4_ioctl_setflags() checks only the
> feature, so FS_IOC_SETFLAGS then sets the casefold flag on an empty
> directory, and the first lookup in it passes the NULL map to
> utf8_casefold():
>=20
>   BUG: KASAN: null-ptr-deref in utf8nlookup (fs/unicode/utf8-norm.c:306)
>   Read of size 8 at addr 0000000000000018 by task x/9441
>    utf8nlookup (fs/unicode/utf8-norm.c:306)
>    utf8byte (fs/unicode/utf8-norm.c:502)
>    utf8_casefold (fs/unicode/utf8-core.c:110)
>    ext4_fname_setup_ci_filename (fs/ext4/namei.c:1226)
>    ext4_fname_prepare_lookup (fs/ext4/crypto.c:54)
> [ ... ]
>=20
> Fixes: 04a91570ac67 ("ext4: implemet new ioctls to set and get superblock=
 parameters")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207140027.2577=
907-1-piyus@iiitd.ac.in?part=3D1
