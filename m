Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918746;
	b=cCzHIj2loHTKrKpV2RzKId0gzkOcXNDdH6aAyhyNjwI8/4efND7Y5e3OqhgiZ+ZPpRjQ
	 yh4TwI0lLg2hmCmsLDTjIpb3HyR7H0HW67Kj5x5PN6fsbGdXux4sBs5DpmtFXOqWh8VcG
	 Vihe3yM4zeGXgDzPFVQINsPuMnENHKOcfTM0HAxQSDeTYkGBpofHYCo29yqlBMeHBuOVq
	 EUyVI3/+X0QfPkHjoUR0HvgIGw/B7JAAAkqvD9tRJcXUNywNlP5BxQBr1A3j3nxAACgZd
	 PktgHEgJl7QMjvxe8bfuDUsLfkigrKqpMtl3f7tD1UA1JeLnnO0tOZZX6B2XTKrcbfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BAQjVIISildBei9rDoHIzDSRcBtKq0RpOAsiS/RAfmc=;
	b=ron39LmCVGJQgvKmD6C6wK1UVpYl+YGqhCyDhLWo1SkVCAmUIoXGOSOemsCAWDBVaJEB
	 ggwpf4SfSZ/r0y8ytpAojr/V0cZ2a9a4Cv84CMLXZ7CqWDjPj4L9E1zkoq/qeLFgBqJaN
	 caGM/7i3LIhpVzdUdM1lmEORvluKE3LkIEnlJ7czDN+1uTAcupST+h5gWUhVfhHMBNHJS
	 9dyyX9EMROoYPkbP+rhFmtVX0lhay5jieOtiu0pNC3ILec08y6oJrssByi+NBi97SEO3B
	 Cfs/1hGaETcO0XgeiGHCsEDRg+D3PL5s3wxkL2y6GZ91jd/UKu4y0jt0S4dVu6gSKYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLM9j2mX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8D9606A69F
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 16:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLM9j2mX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2600A1F0092B;
	Thu, 10 Dec 2026 16:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918746;
	bh=BAQjVIISildBei9rDoHIzDSRcBtKq0RpOAsiS/RAfmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oLM9j2mX/fjuaDHFZwUoZkl/0jrgVAyc9U6Z4Kql4bxpQWUs12yGYiAePavN8ViTv
	 Nab9hK05Y3pLaSmiEAX3RjHgWO4W6vzbVrOso8jlZ/z1uvrzQOEs4u5lhDRDD0EV/f
	 BP8/Borh4teRBKMm87Vbdl5vsWB/Mq9xSVCDbFSEodfZpCOFFOc5rxlVc6MpJjgopU
	 6WH9UvnXCax5d7vX2rZM2Hi5k4O0psxGf2BXgahd/Rn3QRzaB2kG+5IIyCS3qPeABL
	 RzCbbiv9p/+llKYeiGIRMySicC9akkVa8B14cbrCzSfcT8v0ZsmpQ5VX/vhVUCSKiP
	 KLG0fMpo6Avsw==
Message-ID: <sashiko-outbox-261538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iomap: don't use struct iomap_iter for simple dio
 reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Hellwig" <hch@lst.de>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261210154924.3831950-3-hch@lst.de>
References: <20261210154924.3831950-1-hch@lst.de>
 <20261210154924.3831950-3-hch@lst.de>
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
Date: Thu, 10 Dec 2026 16:05:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: 32-bit truncation bypasses logical block check in
  ext4_simple_begin()
--

commit d7f989faf165a196a52fecd9548154c8c604ae38
Author: Christoph Hellwig <hch@lst.de>

iomap: don't use struct iomap_iter for simple dio reads

This commit changes iomap_dio_read_simple() to pass a plain struct iomap
and a dedicated begin callback instead of struct iomap_iter, and adds
simple begin callbacks for ext4 and xfs.

> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index fbe55721f0fb0..1b86f09165458 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c
> @@ -66,6 +66,39 @@ static bool ext4_should_use_dio(struct kiocb *iocb, st=
ruct iov_iter *iter)
>  	return IS_ALIGNED(iocb->ki_pos | iov_iter_alignment(iter), dio_align);
>  }
> =20
> +static int ext4_simple_begin(struct kiocb *iocb, loff_t length,
> +		struct iomap *iomap)
> +{
> +	struct inode *inode =3D file_inode(iocb->ki_filp);
> +	loff_t end =3D iocb->ki_pos + length - 1;
> +	u8 blkbits =3D inode->i_blkbits;
> +	struct ext4_map_blocks map;
> +	int ret;
> +
> +	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
> +		return -ERANGE;
> +
> +	map.m_lblk =3D iocb->ki_pos >> blkbits;
> +	if (map.m_lblk > EXT4_MAX_LOGICAL_BLOCK)
> +		return -EINVAL;
> +	map.m_len =3D min_t(loff_t, end >> blkbits, EXT4_MAX_LOGICAL_BLOCK) -
> +			  map.m_lblk + 1;
> +	ret =3D ext4_map_blocks(NULL, inode, &map, 0);

[Severity: Low]
Does assigning iocb->ki_pos >> blkbits to 32-bit map.m_lblk before
checking EXT4_MAX_LOGICAL_BLOCK truncate logical block numbers >=3D 2^32?

With block sizes >=3D 8 KiB and huge_file enabled, ext4_max_bitmap_size()
allows indirect-mapped inodes with i_size past (1ULL << 32) << blkbits.
A direct read there passes iomap_dio_read_simple()'s i_size check, wraps
map.m_lblk, and calls ext4_map_blocks() on an unrelated range.

While __iomap_dio_read_simple() rejects a mapped result and falls back
to ext4_iomap_begin(), any error from that bogus lookup (such as -EIO
or -EFSCORRUPTED) is returned instead of -EINVAL.

Checking (iocb->ki_pos >> blkbits) > EXT4_MAX_LOGICAL_BLOCK before
assigning map.m_lblk, as ext4_iomap_begin() does, avoids the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210154924.3831=
950-2-hch@lst.de?part=3D2
