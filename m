Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057168;
	b=rju3ZENRkKCWIRxISzSZ6shvFgelwjnn/AqH/tFGFGuKUVYH4fGQd2gEXY64Cap3EIGn
	 5KHSbDKWgbNF8w4KK0IsD7PFj1SVEfODLgjrIgTWDuLql1r034GIBxs1UlGgeJ7hiZo5k
	 pukfBmW59jcxumEEPJWYjwqx6BHViOpRIE4IMig339ZfDAT9PbRbnzrUb9UiQYzVb+YMR
	 h7nK0rqcfhycooUf7BoR6EANSPRbAX4AzWytccpFJDWHp1WgAxLFKq0eLiy9XPkyh4Tfh
	 f3RpmBlMfI1w81B4pxGxdEMN2GT1My+odVMZZ3/mIM/zVXE1dy2DCoWazfas9mqXjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057168;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XNluEKSvStShdbrqQRPXISYkC3so87FTG1fnoT1+Tlw=;
	b=YghnNIxygXeEsr5ooVb/ZAPOD6DENMx0MNpnxXtm/yog/0pL4995svaDYwENliJgl9aq
	 8NVEskkGEennhtJMXCeCIybg9ROJ0hbZyueYz7reHtt9hF9JUX0n2XTpP7kdlJvX64sBr
	 jI76xKBHBE9o9rZMaVdmrJ0/PRNHUvct9shNQ2ZCpmamZbMJzhMRSULdcmrnHXFkKC/oj
	 +vigB6R12Jy14jkYsP4vozJw2ykIE55glykea0Q14PkVGGgk8ihmIrLLB8WoCgvWGJB66
	 m7Tv9srleWuqdWCNLwzD6nodEWnTWAk+nzj/wP/JBp9GfV63uzsH2sI2ih078vf0P+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nk3GikFR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082F4606A31A;
	Wed, 23 Dec 2026 20:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nk3GikFR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243251F000D9;
	Wed, 23 Dec 2026 20:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798057167;
	bh=XNluEKSvStShdbrqQRPXISYkC3so87FTG1fnoT1+Tlw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nk3GikFRDWBP6YINgBT+b+oMoa6T9tq+thvz1w9RgOBDAuoBu0WI2Gfi1zc00BEXh
	 6CFnnAxf7LxhCZiPn+kbrCDh+EmecNoNXFAInMx4aXiqEFwunFItu/+R9r3x6Vbx4K
	 Mf/ucYipBgYE6S3Hh7GdbGPD5CO/oz9gRjX4TQHPDlbjeXVenbqlm2YOhLP7IKqcfa
	 QVxGfZX/5geyOmKeeT+EhCqcnzJxktSdDJO8EUT6WZG2bPp3BkHwyfwaRCPZCxwI3/
	 AHUi7nx0zIyrA9wIlL9bbjoEVs9klGOYHYBUF/wJGod6QW8s163Yh51lF7sc7+YrUq
	 MAyULo85Bc8tg==
Date: Wed, 23 Dec 2026 12:19:25 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev, jack@suse.cz, tytso@mit.edu,
	adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com,
	viro@zeniv.linux.org.uk, brauner@kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ext4: verify hole ranges in mpage reads
Message-ID: <20261223201925.GE6642@quark>
References: <20261223070317.727984-1-shawnq1@163.com>
 <20261223070336.728053-1-shawnq1@163.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223070336.728053-1-shawnq1@163.com>

On Wed, Dec 23, 2026 at 07:03:36AM +0000, Shawn Shao wrote:
> ext4_mpage_readpages() zeroes the suffix after finding a hole, but its
> bio covers only the mapped prefix. The hole can therefore be returned without
> verification. A tail hole beyond EOF must not be passed to fs-verity.
> 
> Zero the suffix, then verify it only when its first byte is before EOF. Submit
> any pending bio before the synchronous Merkle-tree read so unrelated I/O is
> not held while verification blocks.

This commit message:

- exceeds the 72 column limit
- incorrectly says that holes beyond EOF "must not be passed to
  fs-verity".
- never addressed the following feedback I gave on v1:

    The commit message should mention the situations in which a folio of
    a verity file can contain multiple filesystem blocks on ext4: either
    fs_blocksize < PAGE_SIZE (since v6.3), or (new in v6.19) when large
    folios are enabled.

Here's a suggestion:

ext4_mpage_readpages() only verified whole-folio holes.  For partially
mapped folios, it zeroed the trailing hole while the bio covered only
the mapped prefix, leaving the hole unverified.  This could happen
either when fs_blocksize < PAGE_SIZE (since v6.3) or when large folios
are enabled (since v6.19).  xfstest generic/574 didn't catch this bug
because it only tests whole-file holes.

Verify the zeroed suffix when it starts before EOF; skip tail holes at
or beyond EOF to avoid unnecessary work.  Submit any pending bio first
so unrelated I/O is not held while reading the Merkle tree.


>  		if (first_hole != blocks_per_folio) {
> -			folio_zero_segment(folio, first_hole << blkbits,
> -					  folio_size(folio));
> -			if (first_hole == 0) {
> -				if (vi && !fsverity_verify_folio(vi, folio))
> +			size_t hole_offset = (size_t)first_hole << blkbits;
> +			size_t hole_len = folio_size(folio) - hole_offset;
> +
> +			folio_zero_range(folio, hole_offset, hole_len);
> +			/*
> +			 * Verify the zeroed suffix because the bio below only covers
> +			 * mapped blocks.  Submit pending I/O before blocking on the
> +			 * Merkle tree.
> +			 */
> +			if (vi && pos + (loff_t)hole_offset < i_size_read(inode)) {

This unnecessarily goes past 80 columns, differing from the surrounding
code.

- Eric
