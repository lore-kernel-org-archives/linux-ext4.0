Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653904;
	b=s8UtS2pcjC0UUQQIkV6B24V+ypOEvFFdIOvwCqAKWDrjqAhJilXkT8ABO8w51pVk1xQU
	 xUiAoz8eOa0DYdw7i6HFEFZyDkYNZuJcyo1t3Uvz0ei0m9bACh0NeuSRG6BuLWRqhbhHN
	 Sw3bnXWcXVB5N/JSrZlE6/GZQeaiYoEMLPcO6MA0l+TLyotDZcRfp7MbU+g1eVg2jqcbg
	 13CFlr2zmRalxUIriH3UN9Yt/FGGAQ2eDnoggt0vSq1L6H1A/BJLJ6SMoajasxjEAOrIi
	 WMYH8UCbc6GVrmpsZqcVQNez9RN/wiU99n20l2rUr4RlL+m0aD42/LBPXgbWG0jszEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=u6wbxyNE5/UVYmuiMgEHH6XMUfgzx8NdebZK/UL4wl4=;
	b=qKld6DWWp+hvTAYOCOB35zrro8KOdaGoiqURXLLcwWjV0BK1SCS0N5TQAZ8r59X7NwCQ
	 lLt9/0joBtxoL97VNhZWlNCZHZByJ7yBqmpK78BoVX5tgVf0GFZp5rxB1PPlIBcp5YCJc
	 XxWHHYBuYkerSbosQq546lnn/wVvGq9yhtk1BFOBHB8k1I8KeKZvFgHjjwVKO1RXFahGm
	 3J5sVM0EFercgrDMHHq+OlwYVwXpzGPTFeAyT4Zq54rxDDcMMb5x+ao8/vZt77YLJgDep
	 e05LhvHkH3Cp+mdJl5+JsiulEh5NTPoNrbee6zTHXhU4xsYF/7dla9mGR+F2Zrbvvvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrjbNZ0B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974D8606A31F
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 14:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrjbNZ0B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1541F00A14;
	Mon,  7 Dec 2026 14:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653904;
	bh=u6wbxyNE5/UVYmuiMgEHH6XMUfgzx8NdebZK/UL4wl4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BrjbNZ0BmuNaBNv7RTPfB7LqyDgN+9sSh0RCD2xQSYYhuOYK6/10NS3YTyTcKP4sl
	 57K55lGjco/QH+XlxhDHdZR8dKnrITiDf0kG16QNaVC0NTNX5f9Dvc0HtdA/sEBe86
	 S24sYQvi7m7R/S1QrB95zfQVO4QkI/yq2jpBn06PAQoZKDUs4ELdBxvOZESIR85GoO
	 IyEb3Ou8Skh7RR6RyCENVz0ih7aL6nJsi/GWZAnmDxkQ2De/P7xGmhuy+ZyYzpdLHV
	 m0X/G3Ao0sY8Bwi15hHh8CyLXgzmPXc99/eoeDgOUU7KLv18PB//ZKnMWgc6C92Oic
	 PVJ2HY/TtIzlQ==
Message-ID: <sashiko-outbox-254245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ext4: check a cached xattr block before comparing it
 for sharing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261207135714.2574316-1-piyus@iiitd.ac.in>
References: <20261207135714.2574316-1-piyus@iiitd.ac.in>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:31:43 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> ext4_xattr_block_cache_find() reads each block the mbcache offers with
> ext4_sb_bread() and hands it to ext4_xattr_cmp(), which memcmp()s the
> values at the candidate's own e_value_offs.  The mbcache entry outlives
> the buffer: once the clean buffer has been reclaimed, the block is read
> from disk again and nothing checks that copy.  If the block has changed
> on disk meanwhile - on a crafted image where a file's extent points at
> it, by a write to that file - e_value_offs can be anything up to 65535:
>=20
>   BUG: KASAN: use-after-free in memcmp (lib/string.c:665)
>   Read of size 8 at addr ffff888027cfa3c0 by task poc/9468
>    memcmp (lib/string.c:665)
>    ext4_xattr_cmp (fs/ext4/xattr.c:3153) [inline]
>    ext4_xattr_block_cache_find (fs/ext4/xattr.c:3199) [inline]
>    ext4_xattr_block_set (fs/ext4/xattr.c:2074)
>    ext4_xattr_set_handle (fs/ext4/xattr.c:2518)
> [ ... ]
>=20
> Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207135714.2574=
316-1-piyus@iiitd.ac.in?part=3D1
