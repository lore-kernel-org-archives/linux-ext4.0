Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757128;
	b=E1wPtq/v4D9Jun3IjmWPr5O2yfbIjQEeMW4SEbJnJ0dP7FMrI5t6/FRDGTWEmwzc3sJ0
	 yfZCMISTtvDXkymnKoee5Yr69RHLpvvzeylPCc28SafbAVdNkIqcF+CP3iJn/2BH6CxRP
	 L3UgonStthaW0RmjnKUprFkTE3SJOs56ZZ76wxROpi5A+BYU2xCaMS5xfDCiCp6en3hGa
	 zcxm0wL7n5jNGwiGsD6t7SLLMQLwN456JJVG8YT2+hUUEK6zYSgs32KNFnlowFgq1bbYv
	 aMIOyhWuYRJ6mmFLkL+jtSKrEaPVCUCTjfMkfJbnMsBNBoTOGHcvre+e6SCPSk8BtVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tCz/kRyrdMFbX4Mxatg7yYKnv/ZCuekwp8H8T1X4SJw=;
	b=sepXB8YLZrSjeYeFlNqyi+s+NDeSZ4UVQPPzy1xE9cz/8gifz7unUhsH/FHgBshamB/+
	 kmFnOKeb+FD+/TYoGJN9KsrmTIZ1QPe1hs7DA4DgodCvQ0Wlv0tx76l6VqCPTAOCUh9sY
	 0CmP0R87HDUmaXVXwxCKUVDajVHign2TESszxvux4DdU05AzH1O2VKh15J2Cb2lhvFDjn
	 phkqQ1f8MJtMyRjQ9Wprnny+NwLA7rYqmMT6s1FKqqQ+MVd+ExOU8Oy+cnUyas9rI8Yva
	 HYVQle2MLwI09hMQSxD36gaJH/4ISsm1Q4WZeLFs5coDUyPHG1Fuj5S3ADfzzDdUP+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zh55/UAd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB04606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 08:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zh55/UAd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 900FF1F000D9;
	Sun, 20 Dec 2026 08:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757127;
	bh=tCz/kRyrdMFbX4Mxatg7yYKnv/ZCuekwp8H8T1X4SJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zh55/UAd78M+NtNSp/q3Xzc2PIB+7PdpOQp+q7I3/yU11RUXrZFZweEK/E+yvaE7J
	 P9HKffZJdRaQLcAU3IGPp6+DIQpqH9/UNvBB3+yG/g9HNo29jooLGx/EJRytVTL+hC
	 NhtqXflOPn9p3iIbaYkGGBxA9FjjO3RBTip/QUC/BYHOXg7SfNequZh2J6fS6Mk2YQ
	 s5o5XkzIYmdmNkekxcXR4CZ3ft6aCwOAAP1/Xubs+xks3zNnBJoyPFviUbIj+IJDdB
	 Qun1HpWu5CDzPskSZVI6FZZWcECqN3ON9Tq0Pu3lmY6HcSETG9ldfPQQYCrhxV9OYJ
	 ia6+1q5M4LPMA==
Message-ID: <sashiko-outbox-280189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/14] ext4: introduce CONVERT_PENDING extent status
 type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-3-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-3-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 08:58:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: ext4_es_cache_extent() evicts unwritten extents on
  CONVERT_PENDING
--

commit 05c41f5fba64f793567e835052afb91965f7ddb7
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: introduce CONVERT_PENDING extent status type

This commit adds the EXTENT_STATUS_CONVERT_PENDING extent status type to
track unwritten extents with in-flight I/O awaiting endio conversion,
keeping them in the extent status tree under memory pressure and allowing
them to conflict with on-disk unwritten extents during caching.

> diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
> index b7fb8502f9d46..ac9ba117c64ca 100644
> --- a/fs/ext4/extents_status.c
> +++ b/fs/ext4/extents_status.c

[ ... ]

> @@ -1076,6 +1080,15 @@ void ext4_es_cache_extent(struct inode *inode, ext=
4_lblk_t lblk,
>  	    ext4_es_type(&chkes) =3D=3D EXTENT_STATUS_DELAYED)
>  		return;
> =20
> +	/*
> +	 * An ondisk unwritten extent is allowed to conflict with
> +	 * convert_pending since the latter signifies an ondisk unwritten extent
> +	 * about to be converted to written due to endio.
> +	 */
> +	if (status =3D=3D EXTENT_STATUS_UNWRITTEN &&
> +	    ext4_es_type(&chkes) =3D=3D EXTENT_STATUS_CONVERT_PENDING)
> +		return;
> +
>  	ext4_warning_inode(inode,
>  			   "ES cache extent failed: add [%d,%d,%llu,0x%x] conflict with exist=
ing [%d,%d,%llu,0x%x]\n",
>  			   lblk, len, pblk, status, chkes.es_lblk, chkes.es_len,

[Severity: Medium]
Can this silent return leave preceding unwritten extents evicted from the
extent status tree?

Suppose an on-disk unwritten extent [0, 1000) is split in the extent status
tree into [0, 500) unwritten, [500, 10) EXTENT_STATUS_CONVERT_PENDING, and
[510, 490) unwritten.  When ext4_cache_extents() caches [0, 1000),
ext4_es_cache_extent() calls __es_remove_extent().

Because __es_remove_extent() removes entries incrementally, it erases the
matching [0, 500) unwritten entry before returning -EINVAL on the
EXTENT_STATUS_CONVERT_PENDING entry.  ext4_es_cache_extent() then skips
__es_insert_extent() and returns silently here.

The [0, 500) range stays uncached until endio clears the pending conversion,
causing repeated extent status misses and EXT4_FC_SNAP_ERR_ES_MISS fallbacks
in ext4_fc_snapshot_data_ranges().  Stopping at the first pending entry also
masks any genuine status conflict after it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D3
