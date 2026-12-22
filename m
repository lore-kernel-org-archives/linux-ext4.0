Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972355;
	b=kw3ozcbvi9qX0jnYACkzADHgG6NVzs9NWVRy/3AAKUGpevaUIo3yrL3cdagYoW4fhpOd
	 laphc7a4jo71ENYmxsNrOyCkqjFQsVA6AvBcBEr2lXOh61UB3H4HPbZJ6vl74V1mH6/3F
	 GguDF6CdN76S4Hs7EodKeCr0JzITxDOB8PeCbfeIGxNb1qAdzD10uvR0ftUNyTrR4rreI
	 hBeQIuh6sbTSc4phBGD7+P7T1jGHqGXKygoeRo3yZoNhQGJzFsZrwoHisLPsd/mb6nbKo
	 VC7SFylH6dlqqTYJd7jQhbH1ZrIHFxzbVic0T9/hZ9fgU5YnTvLUnZHBUJ5vflqFk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972355;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZMTJSyb9vz16+5kTFkmCkme58vMd7dU4Hv8jjux3N6k=;
	b=SwjDC5WUTRYCFgo6vR8MgFbMUxjAO60mxKuBrgFlYPjpZ8zumAgQWmMyzhxUYUgXQDaG
	 yq6zyqVVRDkWHyLFQpVsVRlrzHV5ECCgptDX0BTyyzJOC2pCAe+50EZF2id8CC707j/q/
	 AdAyA/oH6yVR5HURgt+5C5CsT4g+1txu6vcHBob0yGPix0fDeUZS6czYKE0GASJyGudBK
	 Zx5/eCYDMq/g1VenjLt/wAasq88VFI1IU3w3ULrC8tQWTqJDGCfObyNnuijUXIWVzqxAl
	 XfSxz3ilUJ2pMjjYfYvd5RtRTGuHwaNomwTxiZ7MiPERzNO9Ugk0R0lZ9J6bRSj20og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaIBQoMK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46572606A31A;
	Tue, 22 Dec 2026 20:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaIBQoMK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5D481F000DA;
	Tue, 22 Dec 2026 20:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972355;
	bh=ZMTJSyb9vz16+5kTFkmCkme58vMd7dU4Hv8jjux3N6k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eaIBQoMK6ASQv8uGcBCqHsq6VHfU4AKmhqhLBpK8iv3YpphlfoGR7H4q28TjLNE3w
	 ImWIfA38J/LKmwP9ypaBh33yOfkTzttk3e8G0VSYRY36h2TkAKCzEZceUXOaluip31
	 mQIayUstDSBAZ935fSJevtGX2x9k9LFbHfTAwhs24ts6YwM/6FcOOQv5EWWaZQXaE6
	 TrHHrQuomISgTzWJ/YQ3Na1fUbg9Yh4dMq5L6lQXbyycsEgE9wH1THl6fVJRWJV5jx
	 C7cZf2ngDeXKfpnntvu03WMKS1SuVU8jgI56WnaOoMy098+Q+v67ZLclI1PihJrLbT
	 wMDjxraQuOSMg==
Date: Tue, 22 Dec 2026 20:45:53 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: shaos <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, linux-fsdevel@vger.kernel.org,
	fsverity@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ext4: verify hole ranges in mpage reads
Message-ID: <20261222204553.GB1103432@google.com>
References: <20261222111501.216609-1-shawnq1@163.com>
 <20261222111517.216640-1-shawnq1@163.com>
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
In-Reply-To: <20261222111517.216640-1-shawnq1@163.com>

On Tue, Dec 22, 2026 at 11:15:17AM +0000, shaos wrote:
> From: Shawn Shao <shawnq1@163.com>
> 
> ext4_mpage_readpages() zero-fills the suffix of a folio after finding a
> hole. When mapped data precedes the hole, the bio covers only the mapped
> prefix and the zero-filled suffix is not verified against the fs-verity
> Merkle tree. This affects ext4 when the filesystem block size is smaller
> than PAGE_SIZE (supported since v6.3), or when large folios are enabled
> (new in v6.19).
> 
> Submit a pending bio before synchronous verification, then verify the
> zero-filled suffix before completing the folio. This also keeps the
> all-hole case covered by the same range check.
> 
> Fixes: db85d14dc5c5 ("ext4: allow verity with fs block size < PAGE_SIZE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Changes in v2:
> - Verify the exact hole range and submit the pending bio before the
>   synchronous verification.
> 
> Tested: Five-image x86_64 QEMU run with 1 KiB ext4 blocks. A tampered
> tail-hole read returned EIO; clean and valid sparse controls succeeded.
> 
>  fs/ext4/readpage.c |   16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
> index c7b6cdb2e1243..06db84ceccd09 100644
> --- a/fs/ext4/readpage.c
> +++ b/fs/ext4/readpage.c
> @@ -252,11 +252,19 @@ static int ext4_mpage_readpages(struct inode *inode, struct fsverity_info *vi,
>  			}
>  		}
>  		if (first_hole != blocks_per_folio) {
> -			folio_zero_segment(folio, first_hole << blkbits,
> -					  folio_size(folio));
> +			size_t hole_offset = (size_t)first_hole << blkbits;
> +			size_t hole_len = folio_size(folio) - hole_offset;
> +
> +			/* Any bio below only covers mapped blocks. */
> +			if (vi && bio) {
> +				blk_crypto_submit_bio(bio);
> +				bio = NULL;
> +			}
> +			folio_zero_range(folio, hole_offset, hole_len);
> +			if (vi && !fsverity_verify_blocks(vi, folio, hole_len,
> +							  hole_offset))
> +				goto set_error_page;
>  			if (first_hole == 0) {
> -				if (vi && !fsverity_verify_folio(vi, folio))
> -					goto set_error_page;
>  				folio_end_read(folio, true);
>  				continue;
>  			}

When blocksize < PAGE_SIZE and i_size is not page-aligned, this splits
the final readahead bio even when the hole is fully past EOF, then calls
fsverity_verify_blocks() only to scan zeroes we just wrote.

Also, inserting the bio flush moved it under the "Any bio below only
covers mapped blocks" comment, which is about the verification rather
than the flush.

How about:

	folio_zero_range(folio, hole_offset, hole_len);
	/*
	 * Verify the zeroed suffix here since any bio built below only
	 * covers mapped blocks. Submit any pending bio first so it is
	 * not held unsubmitted while blocking on Merkle tree reads.
	 */
	if (vi && pos + (loff_t)hole_offset < i_size_read(inode)) {
		if (bio) {
			blk_crypto_submit_bio(bio);
			bio = NULL;
		}
		if (!fsverity_verify_blocks(vi, folio, hole_len, hole_offset))
			goto set_error_page;
	}
