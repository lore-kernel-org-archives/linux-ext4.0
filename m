Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520662;
	b=f3cqmv/1lD/lShLJDlMiAfbouwPMx18gOl6mjk6p/tKHeREIJ+FlfD7cweaudUNyFAUf
	 Ina92j+dKCvJDAr9PCwl2zZfSwIe1HW+lkA9vxg5mE0b3qjZJrMsDWEvaX5/Q6xd7T2NS
	 JzaA5vWe9fh7d+Hryu1JKOXeN0WY+oi456QWrmN+30ujfpN4fePuQ+tgDqQuIBa69YZIF
	 mszWBBfBZodzPjhXRDz1atWvtsiFaAjb/ICAwH1ahimwC9s59BomBlswJe3SdWoTVZsU8
	 qRztKqVveK2raMEk/82aVxB6z4XLxyBAYj/hiRkIjuA5WqQ4ZQGabKhx8dvCXSSpbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MUVYT1xdfEOGbDzC1Zpa3ozCQBTjSlwqOPOaMO021kY=;
	b=IpWcYeAUpVO3xGmGKY66wfusdqja0Sd/+mAX4qYqBHCscVWy/B/MBxV6FafAxpATRWuU
	 aiC9A2w1j5Uk/N8CdkzsCdm7k+i3vdOWQUQkme7puPlxDoHgzkOJgG76MCZ6V+PPzN6F/
	 Bga4ppy2Rrhp115/TlrQH0TNS/GaqNNCUgua1ofLAjNjahgi65ciDlKYRh6aR5w21FvVI
	 2s5Wlehze/EcCBVswdO225b/4QqdzSAgGoqZrudjBBvDBf2r4oiw5zT77qrgaTCq2UVmS
	 nwTzAHycYQ/5Oe/Ir3W3mZSwjVvMquS5X/sP75Ed4mYoWZ36b8GdfU4gPgZNE41CqOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYiY++3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A235606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 15:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYiY++3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9A2F1F000D9;
	Thu, 17 Dec 2026 15:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520661;
	bh=MUVYT1xdfEOGbDzC1Zpa3ozCQBTjSlwqOPOaMO021kY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SYiY++3q0vxX0dld6GLZKqQZsdSgc9sB+KjVMoWNe2PkJeGOiiP9+rhmjV2VQ/nbn
	 IDXIykj2TovxjZhjjjtLw6z4qJViUzSkrsOTos6mqkJUSNkCRUKlMACIVbSAkmP8ny
	 lVjXyMeX5ubBW4ry2YBhf7YzcTf02XTK+B8KtZtIhcsr8p+IEJpdk7mWk/NJYabger
	 eE6GkROLo3AvaqiwFZTS3Tb2mYa54vSP7o9US9VZut0n0jfANp9EQnKE1V7MBkfj5R
	 eDLqyY8QEe+8Ghqsvy6siZW2IbX+S45Ga499yt6QIG+sfiC59U+sh0rd0LOnmZ/W5c
	 lxpZFdbV8Vwyg==
Message-ID: <sashiko-outbox-275542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fs: verify holes in block-backed fs-verity reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261217145619.3923467-1-shawnq1@163.com>
References: <20261217145619.3923467-1-shawnq1@163.com>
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
Date: Thu, 17 Dec 2026 15:17:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ext4: mempool deadlock from unsubmitted bio in
  ext4_mpage_readpages()
- [Low] fs/buffer: missing Fixes tag for block_read_full_folio() verity
  fix
- [Low] fs/buffer: unsynchronized inode->i_size read in
  block_read_full_folio()
- [Low] fs/buffer: per-bh verity hole hashing defeats batching and
  stalls prev
--

commit 189347f0f89523bdb3abb911cd83754d46b00b77
Author: Shawn Shao <shawnq1@163.com>

> fs: verify holes in block-backed fs-verity reads
>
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

[Severity: Low]
Commit 22cfe4b48ccb ("ext4: add fs-verity read support") only added
fs-verity support to ext4_mpage_readpages(); fs-verity in
block_read_full_folio() was introduced separately.  Should this also
include:

  Fixes: 4fa512ce7051 ("fs/buffer.c: support fsverity in block_read_full_fo=
lio()")

> diff --git a/fs/buffer.c b/fs/buffer.c
> index f951559e7d32c..b89e99c4034ea 100644
> --- a/fs/buffer.c
> +++ b/fs/buffer.c
> @@ -2295,8 +2295,12 @@ int block_read_full_folio(struct folio *folio, get=
_block_t *get_block)
>  	size_t blocksize;
>  	int fully_mapped =3D 1;
>  	bool page_error =3D false;
> +	struct fsverity_info *vi =3D NULL;
>  	loff_t limit =3D i_size_read(inode);
> =20
> +	if (folio->index < DIV_ROUND_UP(inode->i_size, PAGE_SIZE))
> +		vi =3D fsverity_get_info(inode);
> +
>  	/* This is needed for ext4. */
>  	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode))
>  		limit =3D inode->i_sb->s_maxbytes;

[Severity: Low]
Is this plain read of inode->i_size a data race with concurrent
i_size_write() on non-verity inodes?

block_read_full_folio() is called without i_rwsem on non-verity
filesystems, so reading inode->i_size directly triggers KCSAN warnings
and can tear on 32-bit SMP kernels.

Moving the lookup inside the IS_ENABLED(CONFIG_FS_VERITY) &&
IS_VERITY(inode) block and reusing limit before overwriting it with
s_maxbytes avoids the race and skips the work for non-verity inodes.

> @@ -2325,8 +2329,15 @@ int block_read_full_folio(struct folio *folio, get=
_block_t *get_block)
>  			if (!buffer_mapped(bh)) {
>  				folio_zero_range(folio, bh_offset(bh),
>  						blocksize);
> -				if (!err)
> -					set_buffer_uptodate(bh);
> +				if (!err) {
> +					/* Hole buffers skip bh_end_async_read(). */
> +					if (vi &&
> +					    !fsverity_verify_blocks(vi, folio, blocksize,
> +								    bh_offset(bh)))
> +						page_error =3D true;
> +					else
> +						set_buffer_uptodate(bh);
> +				}
>  				continue;
>  			}

[Severity: Low]
Does verifying one blocksize at a time inside the buffer loop defeat
batched hashing and stall pending reads on large sparse folios?

When the Merkle tree block size equals blocksize, passing a single
block to fsverity_verify_blocks() prevents sha256_finup_2x() from
interleaving contiguous hole blocks.

In addition, a preceding mapped buffer stays unsubmitted in prev across
subsequent loop iterations, so synchronous Merkle tree reads here delay
submitting prev instead of overlapping data and Merkle tree I/O.

> diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
> index c7b6cdb2e1243..139c4d9c14233 100644
> --- a/fs/ext4/readpage.c
> +++ b/fs/ext4/readpage.c
> @@ -252,11 +252,16 @@ static int ext4_mpage_readpages(struct inode *inode=
, struct fsverity_info *vi,
>  			}
>  		}
>  		if (first_hole !=3D blocks_per_folio) {
> -			folio_zero_segment(folio, first_hole << blkbits,
> -					  folio_size(folio));
> +			size_t hole_offset =3D first_hole << blkbits;
> +			size_t hole_len =3D folio_size(folio) - hole_offset;
> +
> +			folio_zero_segment(folio, hole_offset, folio_size(folio));
> +			/* Verify holes too; the bio below only covers mapped blocks. */
> +			if (vi &&
> +			    !fsverity_verify_blocks(vi, folio, hole_len,
> +						   hole_offset))
> +				goto set_error_page;
>  			if (first_hole =3D=3D 0) {
> -				if (vi && !fsverity_verify_folio(vi, folio))
> -					goto set_error_page;
>  				folio_end_read(folio, true);
>  				continue;
>  			}

[Severity: High]
Can calling fsverity_verify_blocks() while holding an unsubmitted bio
deadlock on fs_bio_set under memory pressure?

During readahead, bio can still hold preceding mapped folios when a
partial-hole folio reaches this branch.  On a Merkle tree pagecache
miss, fsverity_verify_blocks() -> verify_data_block() ->
ext4_read_merkle_tree_page() -> read_mapping_folio() recurses into
ext4_mpage_readpages() and allocates a second bio from fs_bio_set.

Because fs_bio_set only has BIO_POOL_SIZE (2) mempool entries and no
rescuer, two concurrent readers holding unsubmitted outer bios and
blocking in nested bio_alloc() will deadlock permanently (and the
same applies to bio_crypt_ctx_pool on inline-encrypted files).

Even without memory pressure, waiting for a cold Merkle tree read here
stalls submission of the accumulated data bio behind the Merkle tree
round-trip.  Submitting and clearing any pending bio before calling
fsverity_verify_blocks(), as the confused: path does, avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145619.3923=
467-1-shawnq1@163.com?part=3D1
