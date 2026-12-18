Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591850;
	b=SAI2QfgIfKBXbopuxjHd9Ju+q4Bxkbw8aFapGSiN9b5AKKXOfDUqCS9wLYzZ5Bgzis5P
	 BJqnTRYCdh45njCOIx0PZUp1VPmjDPiifBH0iB+N19ozivcvZFhiM+NwF4wRU4BcAzEYT
	 C7LF8TzVa7g5MRWFLCRfi73d7ivqjm2Uw2BY1MyPn7HkDIl2XfoYjwlTshcggoV0luiHG
	 gO4fVc8C6t9cMFxu8c1sTlPIXguGg3Gwzm79AC1QyMxwU158Y4JmRCwwYSgBNF1ecPMR7
	 xMbY2SSKGmTF9fqMWgynWbqUw+gAggoRCimOTHgh2hJPs19xDKVSK1aKDMFrySmiORw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mXtymdYFYnL9oLVTAmHBjAgsDQbTItOInpyy0ttG5/Q=;
	b=WWZ+LhFR9YQ8zDGJJB5Le3dyUZyF0H8vGxBOz6Xb4KOGZ4S4yDcbmuzQ9ylxtLc4GZVZ
	 TnWIGrnpqzU+Azshd9Z+eOp9+TKx6R/oZ+hVA1sSL+XXGJNi6Mv1fVlbQaXE6APBwid4p
	 CG1xNX7LCt8upcfAqoEBtvr0w2ug1agpwqtOxJf3c7fS2e5y/xcN79edJ1t/JNJwFoOgV
	 HbcdXJcPE+eo0GF6ALggjEXh5WbOmtNfxqfBxePqt1yB9BfRtrcO4+eIa4LvJQ3wuKCVD
	 8wm4EFuQPYvtLe8lKacVALRcrPZU/oW+15jVHKcCUNrlD89P+v4h62CaK+DPz67OTOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiAg9GT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A31606A32D;
	Fri, 18 Dec 2026 11:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiAg9GT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4B51F000DA;
	Fri, 18 Dec 2026 11:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591850;
	bh=mXtymdYFYnL9oLVTAmHBjAgsDQbTItOInpyy0ttG5/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OiAg9GT4KCcY90zCW0hjHxxEIkO5v6bKBmcXzYG7J71BggtlyotKem3qlIk6U2b7W
	 XWj3+TruzW54MrdCmp4raxFapVem0umYmX6lKviZmZ5TE/Nx6ZL4Sw3771YSAaJcYN
	 +YsCOi4NAqLZSRBDwMcq1hBmTE9jdJE59TVI36TR7RyOM/Oa8geeGWEwehAr17xOQn
	 YgVOvUWogNq+o6rD1LPiaDrY4d7VfcJDZ9+Su5pyuOaHaqc+HwLNiGdNIeN+EhqHaR
	 4xK6Yj6L9u3uGHvi369UQbXhTIXXKGFQxgWOeLTyJLEHRzKs6iUmpAfIiT+nYAGKSw
	 ZT9mePJvucHhA==
Message-ID: <sashiko-outbox-277407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/11] udf: report the direct I/O alignment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chung-Wei Lan" <zwwe1f@gmail.com>
Cc: exfat@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218101202.241119-12-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
 <20261218101202.241119-12-zwwe1f@gmail.com>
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
Date: Fri, 18 Dec 2026 11:04:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] udf: udf_getattr() reports non-zero STATX_DIOALIGN for in-ICB
  files
--

commit 24c35b1082a3a8b4cc23cc2ce5292ef8d779a6d1
Author: Chung-Wei Lan <zwwe1f@gmail.com>

udf: report the direct I/O alignment

This commit adds a ->getattr implementation for regular UDF files that calls
generic_fillattr() and generic_fill_statx_dioalign() to report direct I/O
alignment.

> diff --git a/fs/udf/file.c b/fs/udf/file.c
> index 02e9314818dc6..a55569997f8de 100644
> --- a/fs/udf/file.c
> +++ b/fs/udf/file.c
> @@ -251,6 +251,18 @@ static int udf_setattr(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  	return 0;
>  }
> =20
> +static int udf_getattr(const struct mnt_idmap *idmap, const struct path =
*path,
> +		       struct kstat *stat, u32 request_mask,
> +		       unsigned int query_flags)
> +{
> +	struct inode *inode =3D d_inode(path->dentry);
> +
> +	generic_fillattr(idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);

[Severity: Medium]
Does udf_getattr() report non-zero STATX_DIOALIGN values for in-ICB files?

Under default mount options, newly created and small regular files store
their data inline with i_alloc_type =3D=3D ICBTAG_FLAG_AD_IN_ICB.
udf_direct_IO() returns 0 for these files so O_DIRECT reads (and O_DIRECT
writes that fit in the ICB) fall back to buffered I/O.

Calling generic_fill_statx_dioalign() unconditionally still fills non-zero
dio_mem_align and dio_offset_align for them, which violates the
STATX_DIOALIGN contract and misleads userspace querying direct I/O support.

When STATX_DIOALIGN is requested, should udf_getattr() check i_alloc_type
under down_read(&UDF_I(inode)->i_data_sem) and leave the alignment fields at
0 (with STATX_DIOALIGN set in stat->result_mask) for in-ICB files?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218101202.2411=
19-1-zwwe1f@gmail.com?part=3D11
