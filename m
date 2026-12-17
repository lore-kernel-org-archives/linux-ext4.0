Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501295;
	b=qDat9v5iaUNYI8idEjR5Vps8UQTB6B097Wf0jDmbHdioxPqVNiXSQAuRPSKLS1OST4St
	 DnfLCTJ5Kxcln/u1dYGV7E/XzSQpFv1MhmqeDC952ZkGMhWWgE6QsiLl+AutWdQ3w+en6
	 XDx0ippntGM9ImGOywi2Nd79Ow+REHNOFrT3J1x2V3rOHA/J+9mQS3G6o17QA6PfjEaxF
	 FJTPA4ldQUE73kbZARjd78rUupluGQrIGdWiN+uxM0Ex+NU2V4PkY/fqr+A13lejAm+c6
	 FnOeT/MA5s09hp1asAfEumBlL1bhka0vNVu5xz0gG/ZP/CKc8Kp6K20NNr0jrfHZadg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ie48jwwjkbUan3SVC5fHx4IDkup0fXJWKn8I5gpbfcc=;
	b=rjR+SGrFe/CeZaHTSNweAsDt+7DhzBu4T1I09kVanJEtssWEXeSmESrNHdCoq30yLAV9
	 H9lk74WY2zAjWNztmpPqPWhwNsnQIZQoWF+CPtYstHPxIf0z56Lia/KkqfCs8KIAGy/s3
	 +yObEYB0i+MS9+HUoROpHgKV43zVMRILfBWoI9flQEq9N+XGwVUU8Ev8D7mFZVnMhZb/3
	 wjlnT+GKMuXaJ+XWrxLgf5jKSgG9BLFvuxY/7NVKpIPhCejPQMiXcTejGgXpzyUYskRGh
	 5NAqfqIpupLJcu0iKUp7Mp3fn1AA3RbUM6SAGxq/WGbzggKziQRnOZfoEe8FgwasPnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxGF0EJt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F07C606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 09:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxGF0EJt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 706BE1F01564;
	Thu, 17 Dec 2026 09:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501294;
	bh=ie48jwwjkbUan3SVC5fHx4IDkup0fXJWKn8I5gpbfcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nxGF0EJtNB8JdRgGE8x3wEAzg1Tp4v8IDLMBPAKzcuJmrAOVQ/KZxJGi0DvACcUAc
	 xdUE29eHV47tpidJsnUyeqSrOo+THqhkfrigS1ofRHg/UaWTOV0cwId3KOtdS4LFcW
	 JX2fVh2I7lJBL/qZFQVqnvbdvgVeCmcl1gRBRZgka2ZbFcqFcVjEgPYIdXO6qesJ2j
	 QmUR9hKn7bQQCgZGEGvM2RK+Eh7PVTyJwY++k7pEMcwAWxeF+9e6bO6CDem77fF7pr
	 jqZacUQMjJqG/bifFMNgC80vYVIqG1FT9Tk+kwSbS6SmXrv8euCrFzdeE2ZNIHpoxr
	 6YpLYWEH3SN9A==
Message-ID: <sashiko-outbox-274940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: clamp implied cluster allocations to the
 maximum extent length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261217094618.872918-1-yifeichu24@gmail.com>
References: <20261217094618.872918-1-yifeichu24@gmail.com>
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
Date: Thu, 17 Dec 2026 09:54:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: duplicate extent-length clamp in ext4_ext_map_blocks()
--

commit 1a484328bda8665bbf9e0a9bc861143e3da6d6e1
Author: Yifei Chu <yifeichu24@gmail.com>

ext4: clamp implied cluster allocations to the maximum extent length

This commit clamps ar.len to EXT_UNWRITTEN_MAX_LEN or EXT_INIT_MAX_LEN at
the got_allocated_blocks label in ext4_ext_map_blocks() so that implied
bigalloc cluster allocations do not exceed the maximum extent length.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c3..1f7ed15768bb2 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -4509,6 +4509,16 @@ int ext4_ext_map_blocks(handle_t *handle, struct i=
node *inode,
>  		ar.len =3D allocated;
> =20
>  got_allocated_blocks:
> +	/*
> +	 * The implied cluster allocation paths above bypass the extent length
> +	 * clamping.  A bigalloc cluster can be larger than the maximum extent
> +	 * length, so clamp here before the length is stored in ee_len.
> +	 */
> +	if (flags & EXT4_GET_BLOCKS_UNWRIT_EXT)
> +		ar.len =3D min_t(unsigned int, ar.len, EXT_UNWRITTEN_MAX_LEN);
> +	else
> +		ar.len =3D min_t(unsigned int, ar.len, EXT_INIT_MAX_LEN);

[Severity: Low]
Could the existing map->m_len clamp in ext4_ext_map_blocks() be moved
above the first get_implied_cluster_alloc() call instead of adding a
second clamp here?

ext4_ext_map_blocks() already clamps map->m_len before normal allocation.
Clamping ar.len at got_allocated_blocks duplicates that check and leaves
map->m_len unclamped when trace_ext4_get_implied_cluster_alloc_exit()
runs, logging a length larger than the extent actually inserted.

get_implied_cluster_alloc() matches clusters using only map->m_lblk and
narrows map->m_len with min(), so hoisting the existing clamp covers both
paths in one place and keeps the tracepoint consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217094618.8729=
18-1-yifeichu24@gmail.com?part=3D1
