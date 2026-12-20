Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757850;
	b=DpmYqcrLb3SxFh6ZK1G09Z9ztTd1D0USXYh+GaTYeuCAza2kf+rv4ncLfNEmXx2D3AMI
	 DZZvLCNRcFVU+aX/nZPZEWphgraC5lZILjebZn6sGeQ2AoN6s61fSb8l3hRrJfQec712r
	 jn1FXPltJunCgIw+uLUi9OZc4GGZ2hSZ4GJPYhJERhXJFwoia72kyuqYFaqIoVwZ/SmW2
	 AeBj3p2I+NY0cZwKI5PhQUEqXNlMQIbOxJ0fJb09w6oWLUJOPA+obNpRWcvoYwvhuvfgK
	 yCT6C0c3eO73fAtiebi0LblKVqLKb6r3s0VxyfLgTslgNAqdOo+5YQqb7QilTfKxYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fqliHbscfskrXMpQriLohlsZko0UJPXTOKCweC27QzE=;
	b=0rymx/I9TcTRkMONZqu9B/RUJvRwpaCVaRxj+gN0ldVUez5KOlydLVu/u7QLCLS/wS69
	 lEhqvcpZq4F75bBqgGJ2zLSCp/1Ox7kqTgPOQU4rSxMa30MzxiwLlBIlXQm8LS4KKbcHe
	 h2TZugRNyVgqnobem+hveNjKH+b6m8p/LXWgbrjAdw5/wx5oLzkwIov7+u9eV71/dxbW9
	 3Ym+aq8u8P2CgRqpm1/39LQjjuqX0yz+bcKgHatzHl78jDnLWeh1fAWT+37SQeyYHTtqG
	 ad8ObvUPA6qXAqA3dM6QG69L5Q4YnvirS96srSz2PWKZ2uoWP4lhx0aYdftUDnhYJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhnkE8hh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF81606A33B
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhnkE8hh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC501F00AED;
	Sun, 20 Dec 2026 09:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757850;
	bh=fqliHbscfskrXMpQriLohlsZko0UJPXTOKCweC27QzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KhnkE8hhdIM6fIJ9eEv+Ycv6gNsVAJf2vr8URN0KWLWAv21+93XP0xaflf++mBUJC
	 eE7Qzc3knk4vXlCSKQnGW+RUtMyLxkCF5L+x+7WMCTBGL4QmdYHyqTX4JwwHv43WCN
	 S+fBOlDrjMEOGGjsxZ/9SqYU6hFMowW05WzZ4rfV6GIsFC+uJp6DJ4hWZTaWAn/eO9
	 MWJrYzZdcJM4u30wlBTWTI/rmPlNuuhtIprz2vzAFD3GdZRkJ53esiiNonXeHrnrgC
	 f8u8BBrgRmJ+f0X09w0L9razQS70n/2CEGVxxcErEcdDGjjA+3N25rLs3QGsn8U5MC
	 eCL9++kONzF0A==
Message-ID: <sashiko-outbox-280198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/14] ext4: add tracking for unwritten
 to-be-converted ranges in iomap buffered path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-10-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-10-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:10:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ext4: ext4_iomap_clear_convert_pending() clears active DIO
  CONVERT_PENDING
- [High] ext4: ext4_iomap_clear_convert_pending() triggers GFP_KERNEL
  NOFAIL reclaim
- [Medium] ext4: per-ioend lock and ES tree churn in
  ext4_iomap_writeback_submit()
--

commit 3c7c22849e5ca391fd338afd9bb7c1b143f8f84f
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: add tracking for unwritten to-be-converted ranges in iomap buffered p=
ath

This commit marks unwritten ranges in the extent status tree as convert
pending before submitting buffered iomap writeback ioends, and removes those
extent status entries on completion errors.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 7650c02cba67f..1f668aeda4d6e 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4498,6 +4498,38 @@ static ssize_t ext4_iomap_writeback_range(struct i=
omap_writepage_ctx *wpc,
>  	return ret;
>  }
> =20
> +/*
> + * Mark the unwritten blocks covered by @ioend as convert pending in the=
 extent
> + * status tree.
> + */
> +static int ext4_iomap_mark_convert_pending(struct inode *inode,
> +					   struct iomap_ioend *ioend)
> +{
> +	u8 blkbits =3D inode->i_blkbits;
> +	ext4_lblk_t lblk =3D ioend->io_offset >> blkbits;
> +	unsigned int len =3D EXT4_MAX_BLOCKS(ioend->io_size, ioend->io_offset,
> +					   blkbits);
> +	struct ext4_map_blocks map;
> +	int ret;
> +
> +	while (len) {
> +		map.m_lblk =3D lblk;
> +		map.m_len =3D len;
> +		ret =3D ext4_map_blocks(NULL, inode, &map,
> +				      EXT4_GET_BLOCKS_CONVERT_PENDING |
> +				      EXT4_GET_BLOCKS_IO_SUBMIT |
> +				      EXT4_EX_NOCACHE);
> +		if (ret < 0)
> +			return ret;
> +		/* Blocks under writeback cannot be a hole. */
> +		if (WARN_ON_ONCE(!ret))
> +			return -EFSCORRUPTED;
> +		lblk +=3D ret;
> +		len -=3D ret;
> +	}
> +	return 0;
> +}
> +
>  static int ext4_iomap_writeback_submit(struct iomap_writepage_ctx *wpc,
>  				       int error)
>  {
> @@ -4507,6 +4539,15 @@ static int ext4_iomap_writeback_submit(struct ioma=
p_writepage_ctx *wpc,
>  	unsigned int blocksize =3D i_blocksize(inode);
>  	loff_t pstart, plen;
> =20
> +	/*
> +	 * The unwritten blocks are about to be written. Mark them convert
> +	 * pending before the I/O is submitted so that endio doesn't zeroout the
> +	 * range.
> +	 */
> +	if (!error && (ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
> +	    ioend->io_size)
> +		error =3D ext4_iomap_mark_convert_pending(inode, ioend);

[Severity: Medium]
Will calling ext4_iomap_mark_convert_pending() on every unwritten ioend
submission add lock contention and extent status tree churn to buffered
writeback?

Previously, ext4_iomap_map_writeback_range() cached the extent in wpc->iomap
and subsequent ioends submitted without extent lookups or locking.  Now
every newly allocated or fallocated ioend runs ext4_map_blocks() while
iomap_add_to_ioend() holds folio_lock on the next dirty folio.

Each call takes down_read(&ei->i_data_sem), contending with concurrent
ext4_iomap_finish_ioend() completions that take down_write(&ei->i_data_sem)
and bump i_es_seq, causing retries.  It also takes write_lock(&ei->i_es_loc=
k)
to split the cached unwritten entry into unreclaimable convert-pending node=
s.

On single-extent files, replacing the sole shrinkable extent drops
i_es_shk_nr to zero and takes the global sbi->s_es_lock synchronously during
submission.  On bigalloc+delalloc mounts, __ext4_es_insert_extent() also
runs __revise_pending() under i_es_lock on every ioend unnecessarily.

[ ... ]

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 1d1cd1362c464..01fcab79cefc3 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c
> @@ -671,6 +671,31 @@ static int ext4_iomap_wb_update_disksize(handle_t *h=
andle, struct inode *inode,
>  	return ret;
>  }
> =20
> +/*
> + * The unwritten range of a failed ioend is marked convert pending befor=
e the
> + * I/O is submitted but will not be converted and must be cleaned up. For
> + * simplicity, we just drop every extent status entry in the range rathe=
r than
> + * hand picking only the convert pending ones. This is safe because no d=
elalloc
> + * extent can exist here since the range is under folio writeback.
> + *
> + * As this is a pure extent status cache change, i_data_sem shared shoul=
d be
> + * enough.
> + */
> +static void ext4_iomap_clear_convert_pending(struct iomap_ioend *ioend)
> +{
> +	struct inode *inode =3D ioend->io_inode;
> +	u8 blkbits =3D inode->i_blkbits;
> +
> +	if (!ioend->io_size)
> +		return;
> +
> +	down_read(&EXT4_I(inode)->i_data_sem);
> +	ext4_es_remove_extent(inode, ioend->io_offset >> blkbits,
> +			      EXT4_MAX_BLOCKS(ioend->io_size,
> +					      ioend->io_offset, blkbits));
> +	up_read(&EXT4_I(inode)->i_data_sem);
> +}

[Severity: High]
Can ext4_iomap_clear_convert_pending() strip an active direct I/O write's
EXTENT_STATUS_CONVERT_PENDING entry and let endio zeroout corrupt its data?

Mmap write faults in ext4_page_mkwrite() only hold
filemap_invalidate_lock_shared() without i_rwsem or inode_dio_wait(), so
buffered writeback can overlap an in-flight aligned async direct I/O write
on the same unwritten extent:

CPU0 (direct I/O)                 CPU1 (mmap + writeback)
ext4_dio_write_iter()
  ext4_iomap_begin()
    ext4_map_blocks(...PENDING)
  submit async bio
                                  ext4_page_mkwrite()
                                    dirty folio on same blocks
                                  ext4_iomap_writepages() fails
                                  ext4_iomap_finish_ioend()
                                    ext4_iomap_clear_convert_pending()
                                      ext4_es_remove_extent()
                                        <-- clears direct I/O entry
adjacent endio converts extent
  ext4_ext_convert_to_initialized()
    ext4_issue_zeroout()          <-- zeroes active direct I/O blocks

Writeback failure does not require a storage error; ENOSPC on a later
delalloc folio passes an error into ext4_iomap_writeback_submit(), skipping
ext4_iomap_mark_convert_pending() while still running
ext4_iomap_clear_convert_pending() on completion.

> @@ -736,6 +761,8 @@ static void ext4_iomap_finish_ioend(struct iomap_ioen=
d *ioend)
>  			 inode->i_ino, ret);
>  	}
>  out:
> +	if (ret && (ioend->io_flags & IOMAP_IOEND_UNWRITTEN))
> +		ext4_iomap_clear_convert_pending(ioend);
>  	iomap_finish_ioends(ioend, ret);
>  }

[Severity: High]
Can ext4_iomap_clear_convert_pending() trigger GFP_KERNEL | __GFP_NOFAIL
reclaim while holding i_data_sem and PG_writeback on rsv_conversion_wq?

At out:, no journal handle or memalloc_nofs_save() scope is active and
PG_writeback is still set.  When a failed ioend splits a wider merged
EXTENT_STATUS_CONVERT_PENDING extent, ext4_es_remove_extent() falls back on
GFP_ATOMIC failure to __es_alloc_extent(true) (GFP_KERNEL | __GFP_NOFAIL):

CPU0 (rsv_conversion_wq)          CPU1 (direct reclaim)
----                              ----
down_read(&ei->i_data_sem)
                                  fs_reclaim_acquire()
fs_reclaim_acquire()
                                  down_write(&ei->i_data_sem)

 *** DEADLOCK ***

CPU0: ext4_iomap_finish_ioend() -> ext4_iomap_clear_convert_pending() ->
      ext4_es_remove_extent() -> __es_alloc_extent(true)
CPU1: prune_icache_sb() -> evict() -> ext4_evict_inode() -> ext4_truncate()

Because rsv_conversion_wq is a single-active WQ_MEM_RECLAIM workqueue,
reentering __GFP_FS/__GFP_IO reclaim here can hang all writeback completions
on the filesystem.  Running the cleanup under memalloc_nofs_save() after
iomap_finish_ioends() (using the local inode, pos, and size) would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D10
