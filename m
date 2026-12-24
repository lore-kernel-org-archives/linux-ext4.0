Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098475;
	b=dHPal6NAZvs8iLl+Q0oeGR+ZwkxskhhC2SVy1tEe1yuHx7wqZZVzbnTl/REfjHVuNMYS
	 0MERAOQi/7KmhcYqUIHV69XlQvmtk3+8ot5y6F2jSRjQV6+ByHUhFhzBl0xj47XB1SXHY
	 CTXS501k3CRVI9+PMx3XCzJOGz7pM9JMUohlmTr/rfkGKgt2SUKyg9oYZTW6ywogfsDhd
	 MX/dDiHwUFBjk2oVKnJ4hYf26IcbQ8H1WXOF2ODJOuCah8ToHc7fzQQ937ByWDp/+ken4
	 g/1zBNO+nK1ov6WC1sY07uV3ZcgThQYzOIWtoV/C8OnKaJL0mNYphQV9h70xGUPJ8fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8kOZT5sas2S83e3jIwrgnuoSXtlKsQsU8gx1EPHyjAQ=;
	b=CtdcYtLdFh3P92k/hV4mzD8ZxfrRgnTkHSZtif55uoTl2zyD3Uj7joosCptzY2pj7i17
	 eVKYxNyMBeM+4AjCzO8w+6oiqFzYGmQAbO9TmOBAHbUNfPZazZ6MJjLcjvSP+9w0idazY
	 t8Wgd5bwW2DdcRrB+q5IyEatCt6Ecf8Rinh0F4ALjZjv+gA3Sa4ImLK6MZAq3NMASD4q9
	 CXY3U6Mgkji6LvbprBFS5I32fWWn43lTNO50rXdu/XndU0Jh9CfaLbR+85EjL2NwEktnL
	 rmxWKYdCz77akQrl/x2qVEGfPhVC7L48s4ur1E/eMrLz+q+pLiEtYt5qT915OUCgi4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GY+6yR+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBDD606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 07:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GY+6yR+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FB801F000D9;
	Thu, 24 Dec 2026 07:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098474;
	bh=8kOZT5sas2S83e3jIwrgnuoSXtlKsQsU8gx1EPHyjAQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GY+6yR+m3o5uxivxp3Uv0do3OLme3RCM21G1bc2eFRffS80LBnu4tFIemgxL/MVlr
	 HxnHZMZr8nrlXGCRJJmPZ5rQ7vnzENWhab/Cxu1Cgy1QNFZzzL/2KXcQfVRLatRL/u
	 YpjhdgJQs0+4VK7aVIy30Kn1dcFECDQTjDc4rzsBOrFCL3unglAA5JUmynuVVeoGvo
	 w8EsZzt+qm2iOgAzZbctjcpvYMpr18VuSl/ZEjSeI2a6zEfo+bU2UP/zvRRUJb7s2w
	 VCjhm/odDXVDEWtT02P8kFblN48xqfuPBXyo24gMbzIxQ1WNe1+iBE10Qe4NhBQl5O
	 ELy3mcRZW/VPg==
Message-ID: <sashiko-outbox-287023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reject empty fast-commit delete ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261224073553.1581745-1-shawnq1@163.com>
References: <20261224073553.1581745-1-shawnq1@163.com>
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
Date: Thu, 24 Dec 2026 07:47:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: redundant guard, epilogue, and shadowed var in
  ext4_fc_replay_scan()
--

commit 8813507f7b26f494a4dc237c35397502defac462
Author: Shawn Shao <shawnq1@163.com>

ext4: reject empty fast-commit delete ranges

This commit validates fast-commit DEL_RANGE tags to reject empty or
overflowing logical block ranges during both the scan and replay phases,
and adds a KUnit regression test for a zero-length DEL_RANGE tag.

> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 9beb423b208f8..6a96bcfd792af 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c

[ ... ]

> @@ -2548,6 +2555,25 @@ static int ext4_fc_replay_scan(journal_t *journal,
>  			ret =3D JBD2_FC_REPLAY_CONTINUE;
>  			fallthrough;
>  		case EXT4_FC_TAG_DEL_RANGE:
> +			if (tl.fc_tag =3D=3D EXT4_FC_TAG_DEL_RANGE) {
> +				struct ext4_fc_del_range lrange;
> +				ext4_lblk_t start;
> +				u32 len;
> +
> +				memcpy(&lrange, val, sizeof(lrange));
> +				start =3D le32_to_cpu(lrange.fc_lblk);
> +				len =3D le32_to_cpu(lrange.fc_len);
> +				if (!ext4_fc_del_range_is_valid(start, len)) {
> +					ext4_debug("Scan phase, invalid DEL_RANGE, blk %lld\n",
> +						   bh->b_blocknr);
> +					ret =3D JBD2_FC_REPLAY_STOP;
> +					break;
> +				}
> +			}
> +			state->fc_cur_tag++;
> +			state->fc_crc =3D ext4_chksum(state->fc_crc, cur,
> +						    EXT4_FC_TAG_BASE_LEN + tl.fc_len);
> +			break;
>  		case EXT4_FC_TAG_LINK:
>  		case EXT4_FC_TAG_UNLINK:
>  		case EXT4_FC_TAG_CREAT:

[Severity: Low]
Can this avoid the inner tl.fc_tag check and duplicated tag/CRC epilogue
by separating EXT4_FC_TAG_ADD_RANGE from EXT4_FC_TAG_DEL_RANGE and
letting the valid DEL_RANGE case fall through into EXT4_FC_TAG_LINK?

Also, the local ext4_lblk_t start shadows the enclosing __u8 *start in
ext4_fc_replay_scan(), which triggers -Wshadow warnings under W=3D2 builds.
Renaming it or passing le32_to_cpu(lrange.fc_lblk) directly avoids the
shadowing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073553.1581=
745-1-shawnq1@163.com?part=3D1
