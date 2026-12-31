Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713573;
	b=M8DWHZl9C9jEkQ3Coia5lHYh0j8h+elOH5vvWmW/WuMyTGZWRsvHFGI01OhFBKGgmgG6
	 lPAQeX+ad4c2Q9f9EmBBzMgWs1tZEuZ8WriVD7Eo/wZ2vAQS+PCclzUkgBfCHy8O29vGQ
	 BepSQGz84H7R2l45uV6GgLmJrcI4cPsBGs4qwbaVgMSDL+eTAJiJ+V6szFUi2PbwPUG5N
	 mSb28r4ivZzJFywzabZlItfSbNAtMGXaQyeu9tSfwQuzdA0c87gsmnwfbxDxLp5neQpBm
	 +b3hThXeqYGq14EbzNio2e3qV8X35ejw+m3NZ6umKqahXctGvvWWN92Uwg4NAV0kVDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ADJLLkwkJnpThHDqY4/Akyu4rLUxk5ck2ivg5zaiBIc=;
	b=rq96NqXObET/3PSjnwyJetM6+y+Zu7akG2lbHuda9ueC+Wh8/oKhGwIbh2/JTpZu37pA
	 FOQsg1NlsSlx1797asH9hWJMVqwb2t5UpbS5K266q+4lvLvWJxtrtBBa4HWW2FAPnYzuA
	 Wl2r+UDqMbTU++b48qyDx4Zfz8+GZfef8/Srlmo7Fpa9fajY1kgBMbR2lW5thMfZbm+SS
	 vk0jjMuAj8kGts4oQJ7G5+nWlKUNbPI7QlotJGmwyalX2c9YHNKJS/3My0vjUTJqEFDGO
	 fU3cHouVVsctItoIPY9wlPIteLWYwVeeXescdH2gY7CSoP+0PaAoGvfvJ+NoiFLRh4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wl31fSfi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E6E606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 10:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wl31fSfi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6C01F000DB;
	Thu, 31 Dec 2026 10:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713572;
	bh=ADJLLkwkJnpThHDqY4/Akyu4rLUxk5ck2ivg5zaiBIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wl31fSfi2hq8glsjWcew3J4Pd+zkGESJUpiXHdSlF81HnShvdN0CdNAYJKqpMAbAB
	 x7OgzP4tTMBrg+1oPDEsA3EQOF/OvxqM8OP2UrVFF/ZsIJMM+wSFhaXGg+yEmLUS5q
	 hLDzEx8onxNcontI93VyOh4A8pNhltEeftWIlyfiejMBElS15lmMOY3phEQ21wNH5e
	 jTaLCgkNHAj2U/nnBgzVzODlXD+lTDpxYDs3BHIORf/8RmqsscvOjjZdZAZGkau6jG
	 MuZO9fZYNeSxMJJbsDtPcQtq7L+omj+SU/f/dvbDprTgFgNRuZpZlUv+oHrSo7wcoh
	 xJgwU6RX2JALw==
Message-ID: <sashiko-outbox-293861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ext4: do not zeroout unwritten extents during
 end-IO conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261231102756.2988662-2-sunjunchao@bytedance.com>
References: <20261231102756.2988662-1-sunjunchao@bytedance.com>
 <20261231102756.2988662-2-sunjunchao@bytedance.com>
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
Date: Thu, 31 Dec 2026 10:39:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ext4: disabling end-IO zeroout breaks preallocated writes at
  quota limit
- [Medium] ext4: existing KUnit end-IO zeroout tests fail in
  extents-test.c
--

commit 7bb1d64e869dfad86b78caaed55db5ad1a805bb3
Author: Julian Sun <sunjunchao@bytedance.com>

ext4: do not zeroout unwritten extents during end-IO conversion

This commit adds an allow_zeroout parameter to
ext4_split_convert_extents() and passes false from
ext4_convert_unwritten_extents_endio() so end-IO extent splits no longer
fall back to zeroing adjacent blocks on failure.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c3..1c048c75a82cd 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c

[ ... ]

> @@ -3968,8 +3973,12 @@ ext4_convert_unwritten_extents_endio(handle_t *han=
dle, struct inode *inode,
>  	ext_debug(inode, "logical block %llu, max_blocks %u\n",
>  		  (unsigned long long)ee_block, ee_len);
> =20
> +	/*
> +	 * Never zeroout during end-IO: blocks outside @map may hold live data
> +	 * from another io_end or parallel direct I/O write.
> +	 */
>  	return ext4_split_convert_extents(handle, inode, map, path, flags,
> -					  NULL);
> +					  NULL, false);
>  }

[Severity: High]
Does disabling zeroout here regress writes into preallocated space when an
unprivileged user is at their hard block quota limit?

When a split needs a new tree block, ext4_ext_insert_extent() maps
EXT4_GET_BLOCKS_METADATA_NOFAIL to EXT4_MB_USE_RESERVED, not
EXT4_MB_USE_ROOT_BLOCKS.  ext4_mb_new_blocks() only calls
dquot_alloc_block_nofail() for EXT4_MB_USE_ROOT_BLOCKS, so this hits -EDQUO=
T.

For an unprivileged user who preallocated up to their quota limit and writes
into the middle of an unwritten extent (e.g. via O_DIRECT or fsync() running
ext4_end_io_end() synchronously), -EDQUOT now propagates out instead of
zeroing out.

This breaks the fallocate() space-reservation guarantee and can leave
written buffered data unconverted with a KERN_EMERG data-loss warning.
Exempting EXT4_MB_USE_RESERVED from quota hard limits in
ext4_mb_new_blocks() would prevent this regression.

[ ... ]

> @@ -6533,7 +6542,7 @@ struct ext4_ext_path *ext4_split_convert_extents_te=
st(handle_t *handle,
>  			unsigned int *allocated)
>  {
>  	return ext4_split_convert_extents(handle, inode, map, path,
> -					  flags, allocated);
> +					  flags, allocated, true);
>  }
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_split_convert_extents_test);

[Severity: Medium]
Do the three end-IO zeroout KUnit cases in fs/ext4/extents-test.c fail with
this change?

In test_handle_unwritten_params[], three TEST_CREATE_BLOCKS cases with
EXT4_GET_BLOCKS_CONVERT and is_zeroout_test set inject -ENOSPC and expect
the full extent to be zeroed and marked written.  With allow_zeroout false,
the extent stays unwritten and unzeroed, failing test_split_convert().

Separately, ext4_split_convert_extents_test() hardcodes allow_zeroout to
true, leaving the allow_zeroout =3D false path uncovered by direct KUnit
tests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231102756.2988=
662-1-sunjunchao@bytedance.com?part=3D1
