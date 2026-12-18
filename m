Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556208;
	b=5Wd5UJUcfsL98ryNnaCdkINAcvcqt1EDpQQ6372FMfA5rW9KtZcSuQ5yFYqyudaABtSZ
	 Lu7SwtY9AnpYSl0tsyuuWsA17fda5GfzF4u3cf3CQ0M8YNqpFrCCurAqLhk7MDelhwUoD
	 dEXF3DF2gwM5GHCvLgTiptW9MNybvFLItvgQO/fuUJditO9+QUO13w47mBKKjijZLEuLK
	 O9J94GFAxHq7nC7UaWliScWP7GUc1joAFLBAkVEzSYsYkM3DhdV/RJolcZSH64DAiWkf0
	 yd4zLLNzx+2PfgJEbROkHw/i2+RegQHFG2kCe+sbCrFPXPq+m49srUsDq87X2H1pPjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556208;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x9w9PVCD2AXveRntoPrOuMuHsja1PHnHjc78GWenisI=;
	b=s5AI8c7urQaXDjs8qnmcQ48yELxZXf9+uJJaOSkBsKGJR77Lj/KVfPMPMioC+pc2lA18
	 nKVeVFwv9xIcQwwua6cQxb4iLCvp81C33+V5csopx11Z6F1cYgXsQQGrMOwQx/0BZMWnE
	 XAnSj7X16cvRP//e2mfke2nLPrJKpBGd2R7b17FfzCMgx5tbyLBMzozWqff8P7sfCFSG8
	 hLOW+5keoQypgctlasA6wNSr+icLRJup/iZYatCqjfdGHwbzxFglu4vrB+FP5i+b+NPt7
	 h1PxUmKGvF6cnYhJUlplLtHkrb2XkcNPSh2Tt5pg9F5kaXXvmn4fEL9LFnJxlcKUpHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9bRtZlG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7954606A689;
	Fri, 18 Dec 2026 01:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9bRtZlG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69431F000D9;
	Fri, 18 Dec 2026 01:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556208;
	bh=x9w9PVCD2AXveRntoPrOuMuHsja1PHnHjc78GWenisI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y9bRtZlGNmg1VAJqgETaTQnMsrRBz3lVoFvv3bc9/jXKMbdtdEOUM8kXcT5xLGHSe
	 8SLjTK5XhWOFPFTccqFGVIWPIDMaoUbORJftXJd1E4y5tpaFwjLgqWp6K/rm4QP/WO
	 m34iz6fKFDDwh7do5Q8wxw7VXNNhHb7KViUNTpJp4Hk9m0cFzkQXle3NIV17lePrCX
	 z5yBtjpK37CImJTaQv1f99V8LLQknJI94X7RXyLpjeh0RY8zTTbp8qKs5ZQ01CAksX
	 W3fyuyLIBNHY3//SrKfOFixzLU4Fyzt0YPPE6mYIbksF6JgOREKrFPoVN7E+8KGKgh
	 yj2z1Mz6An1og==
Date: Fri, 18 Dec 2026 01:10:06 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org, fsverity@lists.linux.dev
Subject: Re: [PATCH] fs: verify holes in block-backed fs-verity reads
Message-ID: <20261218011006.GE1493153@google.com>
References: <20261217145619.3923467-1-shawnq1@163.com>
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
In-Reply-To: <20261217145619.3923467-1-shawnq1@163.com>

[+Cc fsverity@lists.linux.dev]

Hi Shawn,

Please Cc the fsverity mailing list on any fsverity related changes.

Comments below.

On Thu, Dec 17, 2026 at 02:56:19PM +0000, Shawn Shao wrote:
> When a hole follows mapped data in an ext4 folio, ext4_mpage_readpages()
> zero-fills the hole but verifies only the mapped prefix submitted in the
> bio. When an interior hole is followed by mapped data, ext4 falls back to
> block_read_full_folio(), which marks synchronous hole buffers uptodate
> without verifying the zero-filled data.
> 
> A read can therefore return zeroes that do not match the fs-verity digest
> instead of failing with EIO. This violates the fs-verity read contract:
> filesystems must verify hole blocks against the Merkle tree.
> 
> Verify the zero-filled range in ext4's mpage path and verify synchronous
> hole buffers in block_read_full_folio() before marking them uptodate.
> 
> Fixes: 22cfe4b48ccb ("ext4: add fs-verity read support")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Thanks for finding this and sending a fix!

This should be split into two patches: one for fs/buffer.c and one for
fs/ext4/readpage.c.

The Fixes tag is incorrect.  The fixed commit is actually 4fa512ce7051
("fs/buffer.c: support fsverity in block_read_full_folio()") for
fs/buffer.c, and db85d14dc5c5 ("ext4: allow verity with fs block size <
PAGE_SIZE") for fs/ext4/readpage.c.

The commit message needs: 'Cc: stable@vger.kernel.org'.

The commit message should mention the situations in which a folio of a
verity file can contain multiple filesystem blocks on ext4: either
fs_blocksize < PAGE_SIZE (since v6.3), or (new in v6.19) when large
folios are enabled.

> diff --git a/fs/buffer.c b/fs/buffer.c
> index f951559e7d32c..b89e99c4034ea 100644
> --- a/fs/buffer.c
> +++ b/fs/buffer.c
> @@ -2295,8 +2295,12 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
>  	size_t blocksize;
>  	int fully_mapped = 1;
>  	bool page_error = false;
> +	struct fsverity_info *vi = NULL;
>  	loff_t limit = i_size_read(inode);
>  
> +	if (folio->index < DIV_ROUND_UP(inode->i_size, PAGE_SIZE))
> +		vi = fsverity_get_info(inode);
> +

This reads raw inode->i_size unconditionally on all non-verity files,
even though i_size_read(inode) was just called on the previous line.  On
non-verity files, i_size can change concurrently.

It also does an unnecessary 64-bit calculation on every non-verity call
to block_read_full_folio().

How about:

	/* This is needed for ext4. */
	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode)) {
		if (folio_pos(folio) < limit)
			vi = fsverity_get_info(inode);
		limit = inode->i_sb->s_maxbytes;
	}

> +				if (!err) {
> +					/* Hole buffers skip bh_end_async_read(). */
> +					if (vi &&
> +					    !fsverity_verify_blocks(vi, folio, blocksize,
> +								    bh_offset(bh)))
> +						page_error = true;
> +					else
> +						set_buffer_uptodate(bh);
> +				}
>  				continue;

Also, further down in block_read_full_folio(), the comment above "if (prev)"
still says "All buffers are uptodate or get_block() returned an error when
trying to map them".  This change makes that comment outdated.  Please update it
to mention verification errors too.

> diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
> index c7b6cdb2e1243..139c4d9c14233 100644
> --- a/fs/ext4/readpage.c
> +++ b/fs/ext4/readpage.c
> @@ -252,11 +252,16 @@ static int ext4_mpage_readpages(struct inode *inode, struct fsverity_info *vi,
>  			}
>  		}
>  		if (first_hole != blocks_per_folio) {
> -			folio_zero_segment(folio, first_hole << blkbits,
> -					  folio_size(folio));
> +			size_t hole_offset = first_hole << blkbits;
> +			size_t hole_len = folio_size(folio) - hole_offset;
> +
> +			folio_zero_segment(folio, hole_offset, folio_size(folio));
> +			/* Verify holes too; the bio below only covers mapped blocks. */
> +			if (vi &&
> +			    !fsverity_verify_blocks(vi, folio, hole_len,
> +						   hole_offset))
> +				goto set_error_page;

A few minor nits here:

- Use (size_t)first_hole << blkbits rather than shifting as unsigned int.
- Use folio_zero_range(folio, hole_offset, hole_len) since hole_len is
  already computed.
- When first_hole == 0 there is no bio below.  So tweak the comment to say
  "any bio below only covers mapped blocks".
- hole_offset)) is off by one space and aligns under '(' instead of 'vi'.

Finally, we'll need a regression test in xfstests for this.  Are you interested
in contributing that?

Note that xfstest generic/574 already tests that fsverity verification
works on a sparse file.  The problem is that it tests a fully sparse
file, rather than mixed cases where only part of a folio contain holes:

        # Sparse file.  Corrupting the Merkle tree should still cause reads to
        # fail, i.e. the filesystem must verify holes.
        corruption_test $block_size 200000 100 10 true true

We might not need a brand new test script in xfstests; just extending
generic/574 to test more hole/data layouts might work well.

Thanks,

- Eric
