Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656868;
	b=3aZdLi8Rf42dRPfHKlOeZZ3T9PfllGxMMf4deqrqYfplR0YRtGYo8kVwI0Am3WpYZf3y
	 6AzKnshxvCsdBOnZFhuHvBtOpdIzPnVdNXAsPT0CFoaTjXRpu/2fHH6yUlxE01ePbu6dS
	 0Xq0ExhC4sZMbKeN5TbTGpfm3/OqefNVP+zNMMozf5IpQxVneXUmqawqagz2TZCIOjFCl
	 BoT9Xj+b7pRjLIZJgOrKHUgYNPIPnFOHEBzKU/lKCfFJm2aQe1XEfBQjYIkpw/94/2x1J
	 aqLlZ10XIWUYVGLnhHC4LD1LGs2h/+cnwZjQBhc7BHr7sZ26R/psJTuf4XYkbTMTBTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656868;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2g/neWhvx+RWfcFFE2gB60QrGJwqijLtQQyJp6R3YWk=;
	b=Exsn81qqngM92IVPtEI3mA7o7qaSVGDR+emGaPtNmubbTqySv5czCerPURSIRh+H3x92
	 X1TEPCUnhnLUL3GBN0xssM0I31tRU4ig4/zLCwXfWOvhnu4V8e4pyXbifDqGvctgOpvu4
	 tV/DDDh/hbUcK8K38pIiY+fAGnu4Iqc4QBUVGybGFwZGtxlM7JALAh3Ti0HMoPROfi0Fz
	 YGt0Gc25jGm8Es0CkIqQ1UfiWuC0oJ941/XhUOqBqIGAR/jpI3MZRASAmaUDk8JkqIG/0
	 KFxJUZ/27F3QcjqLmMtMTQznZxO619dAIKy1XgFyzjYeBu6qixJ8puLj8eNYyhIvj8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnH65BfK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413B3606A31F;
	Wed, 30 Dec 2026 18:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnH65BfK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74B731F000DB;
	Wed, 30 Dec 2026 18:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656867;
	bh=2g/neWhvx+RWfcFFE2gB60QrGJwqijLtQQyJp6R3YWk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GnH65BfK15Z5U6brLtUNDyBwa4c8o3uZ4tUUZnCRpzvnrOeusksTUEYalsQV/U1NT
	 l9PSYvAjeD7mSu9CLas0C+Jmi5y5a/SXiaEzi+roBhDJBHsZJR1IkQZDsGKybstxRR
	 DJ0bZsT/1H8qiWKmJsuOQuJXXB/ig6WEJbWZuKusKBFd4HJb4A+eFKBoFV/VxZJlfO
	 HziVVIAyZwMVLnwEvShLKJjHJ/AWNplJrjBmCDvpx2Cmd0GLjD14FJ6cLHPjnww2Jz
	 fWsuabtpw3Z2RgtCu2ZWacM+pljJLp/jqANIV0iBZ6ewPilGtvccFhL/Mjdcx5YPal
	 5T/7KXkCR7Tdw==
Date: Wed, 30 Dec 2026 10:54:26 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev, jack@suse.cz, tytso@mit.edu,
	adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com,
	viro@zeniv.linux.org.uk, brauner@kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/2] fs: verify holes in block_read_full_folio
Message-ID: <20261230185426.GC2498@sol>
References: <20261225103900.2552712-1-shawnq1@163.com>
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
In-Reply-To: <20261225103900.2552712-1-shawnq1@163.com>

On Fri, Dec 25, 2026 at 10:39:00AM +0000, Shawn Shao wrote:
> fs: verify holes in block_read_full_folio

"fs:" is very broad.  Maybe use "fs/buffer.c:"

> block_read_full_folio() zeroes unmapped buffers and marks them uptodate
> without checking their contents against an fs-verity Merkle tree. A later
> read can therefore return a hole whose zeroes do not match the
> authenticated file data.
> 
> For an fs-verity inode whose folio begins before EOF, obtain the verity
> info and verify each in-file hole buffer after zeroing it. Leave holes beyond EOF
> unverified, and preserve the existing error handling for failed block maps.

Text exceeds 72 columns.

> Fixes: 4fa512ce7051 ("fs/buffer.c: support fsverity in block_read_full_folio()")
> Cc: stable@vger.kernel.org
> Reviewed-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> 
> ---
> Changes in v4:
> - No code or commit-message changes from v3; add Eric Biggers' Reviewed-by.
> 
> Tested: xfstests generic/574 passed all 1 tests on ext4 in x86_64 QEMU
> with CONFIG_FS_VERITY=y.
> diff --git a/fs/buffer.c b/fs/buffer.c
> index 185b076f7fd76..bdb95fdc69b43 100644
> --- a/fs/buffer.c
> +++ b/fs/buffer.c
> @@ -2292,14 +2292,19 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
>  	struct inode *inode = folio->mapping->host;
>  	sector_t iblock, lblock;
>  	struct buffer_head *bh, *head, *prev = NULL;
> +	struct fsverity_info *vi = NULL;
>  	size_t blocksize;
>  	int fully_mapped = 1;
>  	bool page_error = false;
> -	loff_t limit = i_size_read(inode);
> +	loff_t i_size = i_size_read(inode);
> +	loff_t limit = i_size;
>  
> -	/* This is needed for ext4. */
> -	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode))
> +	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode)) {
> +		if (folio_pos(folio) < i_size)
> +			vi = fsverity_get_info(inode);
> +		/* This is needed for ext4. */
>  		limit = inode->i_sb->s_maxbytes;
> +	}

The "/* This is needed for ext4. */" comment should be left where it
was.  Both "folio_pos(folio) < i_size" and "limit =
inode->i_sb->s_maxbytes" are there for the same reason.

>  	head = folio_create_buffers(folio, inode, 0);
>  	blocksize = head->b_size;
> @@ -2325,7 +2330,12 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
>  			if (!buffer_mapped(bh)) {
>  				folio_zero_range(folio, bh_offset(bh),
>  						blocksize);
> -				if (!err)
> +				if (!err && vi &&
> +				    bh_offset(bh) < i_size - folio_pos(folio) &&
> +				    !fsverity_verify_blocks(vi, folio, blocksize,
> +							    bh_offset(bh)))
> +					page_error = true;
> +				else if (!err)
>  					set_buffer_uptodate(bh);
>  				continue;
>  			}
> 

As I mentioned on v1
(https://lore.kernel.org/fsverity/20261218011006.GE1493153@google.com/):

    Also, further down in block_read_full_folio(), the comment above "if
    (prev)" still says "All buffers are uptodate or get_block() returned
    an error when trying to map them".  This change makes that comment
    outdated.  Please update it to mention verification errors too.

- Eric
