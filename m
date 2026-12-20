Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758209;
	b=Pezkse36EoMWVlIbdcja8JwRvoFTYUW5ELtDqn/k9uGA7gE7lK7JuznjWO+hGHzUc1KZ
	 /OUr7I5jf0Wd8PpYwNGZrQz3xZErwGyK5FYIaZxZEHniTp8tv/DKfO9d9+1KllChsYBSN
	 IFItQTyMaBO2Vhb3yrAjAP/G6a1zwA9mqbUqPK5pLWADe7h6+m98l4EgtEPk+8cXJf4aP
	 jeLBArjtkcJzxgQ/79Qqt5Q7wga/YJ4rSccYWwzyUVp9d1zhZ+XPKCPW+y1tujUTAMaMm
	 EOIa7Zy61yENrIRSYD7KzDHFWZSwUdYVDsQXUX5vkFNXEcjzouTTbyfXWun19soUqMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vKtURn7d4kCKvh9MPdGU5qp9TYkvGzlmswMH2cKQrJ8=;
	b=p9OGANAS6lUOD58GR1K/6OX9AzskcrHT2mF9h+7AmDtmGc2HkU30zKpZ55ZZbuMorz0L
	 2g+ASn/PiE/lpDG8u3T3zk8bu3W8b/Ra8jis1oPNYMs/0RQ80x1lwTf+fWinL0ldcWhFM
	 RtI1hTBDyybNox9yAPWiqaecmaRwbK0Xrx+t2FUgwWNlhd+Z3sFTwAzrvLgsdw6290QGJ
	 7oWy1+1uBCoStGHztebqjWLXYhrU1LUe9iI2L64vkwMO6ByAiRpYeOIp2KUP4IReB4K+s
	 HAPBdgz8GDV2zat87bdjKBfvbSvIpclXg7w5EdpPlBZVa7YZ9rnMiyTkNvC8yPrhqqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQZErXsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489AD606A32F
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQZErXsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 089191F000DA;
	Sun, 20 Dec 2026 09:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758209;
	bh=vKtURn7d4kCKvh9MPdGU5qp9TYkvGzlmswMH2cKQrJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FQZErXsKS9WGao+Pz5UiTtUFwcgx8mXpda8m2XpQVTAx8IrJ4lAyZZaY/k1vTsGtd
	 kvIZ+RZkdczL7PkbpWvGOApZpVCbyJKnIHVfQMlSTCep1/v/r/P6XHI0c/mXlWmVaT
	 k2n8yTBOp9owT7B4vIRTo0uKegunw/XoLj3MPvmJ9sDIBI/S1Y/e6KTeyIOAQAcbIw
	 LEKRO215C0n3u9RsVhwKWSrEKQv73HccJgt3iACcDFv9woI6ERpk7yO3TWtZ2VPDPR
	 /kML6mI9EHqYDHrlUX4lD45Hk0oALgnFirUHDX5MCLssidzunz9hZZiH2UzRaj0AUv
	 J2lkeUHrNZfOw==
Message-ID: <sashiko-outbox-280210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/14] ext4: don't zeroout if conv pending ranges are
 present
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-11-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-11-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:16:48 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ext4: failed buffered writeback clears CONVERT_PENDING racing
  with DIO
- [Medium] ext4: ext4_split_extent_at() wipes CONVERT_PENDING before
  zeroout check
- [Medium] ext4: ext4_ext_convert_to_initialized() scans ES tree before
  zeroout checks
- [Medium] ext4: ext4_split_extent_zeroout() drops ES cache partially
  and prematurely
--

commit 8eadd2b8d88e41bbe86e4b2afcec1ace5f876b5b
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: don't zeroout if conv pending ranges are present

This commit adds ext4_ext_has_convert_pending() to check whether the
portions of an extent outside the mapped range contain any
EXTENT_STATUS_CONVERT_PENDING entries, and skips zeroout in
ext4_split_extent_zeroout() and ext4_ext_convert_to_initialized() when
such entries are present.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 7fb48bbece43f..d0c5f5463bcf9 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3337,6 +3337,37 @@ static struct ext4_ext_path *ext4_split_extent_at(=
handle_t *handle,
>  	return path;
>  }
> =20
> +/*
> + * Check whether the part of extent [ee_block, ee_block + ee_len) outsid=
e of the
> + * range in @map has any unwritten range that is pending conversion to w=
ritten.
> + * Such ranges hold valid data and so must not be zeroed
> + */
> +static bool ext4_ext_has_convert_pending(struct inode *inode,
> +						 ext4_lblk_t ee_block,
> +						 unsigned int ee_len,
> +						 struct ext4_map_blocks *map)
> +{
> +	loff_t map_end =3D (loff_t) map->m_lblk + map->m_len;
> +	loff_t ex_end =3D (loff_t) ee_block + ee_len;
> +	uint64_t lblk, len;
> +
> +	/* Check left side */
> +	lblk =3D ee_block;
> +	len =3D map->m_lblk > ee_block ? map->m_lblk - ee_block : 0;
> +	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
> +					  lblk, lblk + len - 1))
> +		return true;
> +
> +	/* Check right side */
> +	lblk =3D map_end;
> +	len =3D ex_end > map_end ? ex_end - map_end : 0;
> +	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
> +					  lblk, lblk + len - 1))
> +		return true;
> +
> +	return false;
> +}
> +

[Severity: High]
Can failed buffered writeback clear EXTENT_STATUS_CONVERT_PENDING while an
overlapping direct I/O write is still in flight, allowing a later zeroout
to overwrite valid direct I/O data?

ext4_io_end_clear_convert_pending() and ext4_iomap_clear_convert_pending()
unconditionally call ext4_es_remove_extent() on writeback or endio errors.
Because ext4_page_mkwrite() takes neither i_rwsem nor inode_dio_wait(),
mmap() buffered writeback can overlap an aligned non-extending O_DIRECT
write on the same unwritten extent:

CPU0 (DIO)              CPU1 (mmap wb)          CPU2 (other write)
ext4_dio_write_iter()
  ext4_map_blocks()
    set CONVERT_PENDING
  submit BIO
                        ext4_page_mkwrite()
                        writeback/endio fails
                          ext4_es_remove_extent()
                            <-- wipes entry
                                                ext4_split_extent_zeroout()
                                                  has_convert_pending() fal=
se
                                                  ext4_issue_zeroout()
                                                    <-- zeroes DIO data

In addition, both clear helpers only hold down_read(&i_data_sem), so
ext4_es_remove_extent() can also race directly with ext4_map_blocks()
checking i_es_seq and marking CONVERT_PENDING under down_read(&i_data_sem),
erasing the entry before the DIO is even submitted.

>  static int ext4_split_extent_zeroout(handle_t *handle, struct inode *ino=
de,
>  				     struct ext4_ext_path *path,
>  				     struct ext4_map_blocks *map, int flags)
> @@ -3354,6 +3385,9 @@ static int ext4_split_extent_zeroout(handle_t *hand=
le, struct inode *inode,
>  	ee_len =3D ext4_ext_get_actual_len(ex);
>  	is_unwrit =3D ext4_ext_is_unwritten(ex);
> =20
> +	if (ext4_ext_has_convert_pending(inode, ee_block, ee_len, map))
> +		return -EINVAL;
> +
>  	if (flags & EXT4_GET_BLOCKS_CONVERT) {
>  		/*
>  		 * EXT4_GET_BLOCKS_CONVERT: Caller wants the range specified by

[Severity: Medium]
Can ext4_split_extent_at() wipe EXTENT_STATUS_CONVERT_PENDING before
ext4_split_extent_zeroout() checks for it?

When a split fails on a depth-0 inode and jumps to fix_extent_len:,
ext4_split_extent_at() restores ex->ee_len in memory before calling
ext4_ext_dirty():

fs/ext4/extents.c:ext4_split_extent_at() {
	...
fix_extent_len:
	ex->ee_len =3D orig_ex.ee_len;
	err =3D ext4_ext_dirty(handle, inode, path + path->p_depth);
	if (!err)
		ex_changed =3D false;
out:
	if (err || insert_err) {
		ext4_free_ext_path(path);
		path =3D err ? ERR_PTR(err) : ERR_PTR(insert_err);
	}
out_path:
	if (IS_ERR(path) && ex_changed)
		/* Remove all remaining potentially stale extents. */
		ext4_es_remove_extent(inode, ee_block, ee_len);
	...
}

If that ext4_ext_dirty() returns -ENOMEM via ext4_reserve_inode_write(),
ex_changed stays true and ext4_es_remove_extent() removes all status
entries in [ee_block, ee_block + ee_len), including any CONVERT_PENDING
entries on neighboring blocks.  ext4_split_extent() then treats -ENOMEM as
eligible for zeroout fallback, sees the restored orig_ex.ee_len in memory,
and enters ext4_split_extent_zeroout(), where
ext4_ext_has_convert_pending() returns false and ext4_issue_zeroout()
overwrites valid on-disk data pending conversion.

[Severity: Medium]
As reported by Zhang Yi on v2 [1], does ext4_split_extent_zeroout() leave
the extent status cache inconsistent with the on-disk extent?

ext4_split_extent_zeroout() marks the entire extent [ee_block,
ee_block + ee_len) initialized on disk without dropping the full range from
i_es_tree after ext4_ext_dirty() succeeds.  Even with the later commit
"ext4: drop extent status cache when zeroing extents", only the zeroed
left and right sub-ranges are dropped before ext4_ext_dirty(), leaving the
mapped sub-range cached as EXTENT_STATUS_UNWRITTEN.  When a caller without
EXT4_EX_NOCACHE on a depth-0 inode then calls ext4_find_extent() in
ext4_split_convert_extents(), ext4_cache_extents() tries to cache the full
EXTENT_STATUS_WRITTEN extent, collides with the remaining unwritten entry,
and triggers an ext4_warning_inode() ("ES cache extent failed").

Dropping the left sub-range right after its ext4_issue_zeroout() also
evicts it prematurely if the right zeroout or ext4_ext_dirty() fails.
Calling ext4_es_remove_extent(inode, ee_block, ee_len) once after
ext4_ext_dirty() succeeds would avoid both issues.

> @@ -3756,7 +3790,8 @@ ext4_ext_convert_to_initialized(handle_t *handle, s=
truct inode *inode,
>  	 * It is safe to convert extent to initialized via explicit
>  	 * zeroout only if extent is fully inside i_size or new_size.
>  	 */
> -	if (ee_block + ee_len <=3D eof_block)
> +	if (ee_block + ee_len <=3D eof_block &&
> +	    !ext4_ext_has_convert_pending(inode, ee_block, ee_len, map))
>  		max_zeroout =3D sbi->s_extent_max_zeroout_kb >>
>  			(inode->i_sb->s_blocksize_bits - 10);
> =20

[Severity: Medium]
Does calling ext4_ext_has_convert_pending() here scan the extent status
tree unnecessarily on hot write paths that will never zeroout?

This runs whenever ee_block + ee_len <=3D eof_block, before checking whether
s_extent_max_zeroout_kb is non-zero, whether *allocated > split_map.m_len,
or whether either side is within max_zeroout blocks.  For writes into
preallocated extents (such as DAX or !dioread_nolock writeback), it does up
to two i_es_lock read_lock() cycles and linear rb_next() walks spanning up
to 32,768 blocks while holding down_write(&i_data_sem), even for interior
writes far from both edges.

It also scans the entire tail even when only head zeroout is eligible,
which overwrites tree->cache_es and suppresses safe single-side head
zeroout if any distant tail block is CONVERT_PENDING.  Computing
max_zeroout first and scanning only the candidate zero_ex1 and zero_ex2
ranges would bound the scan to max_zeroout blocks and avoid scanning when
zeroout cannot run.

[1] https://lore.kernel.org/r/d0da4381-5c92-4017-87dd-d07670db4b0b@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D11
