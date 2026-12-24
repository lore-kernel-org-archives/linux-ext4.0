Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082497;
	b=2GsAfJDHjggJZ7dMjypjZ4AxUuozGPgAdtWroaCxxnMSUIEWDieLKB18f1g7dBnvqV4Y
	 IxCvBdzbC0jVkqDOSK2/3dcuMurmrukrUkoTT7QlVx3mYMtEps9ZsZIxuE3m1ra9Hdb9b
	 mqNLLT2Y8XYZO6aRsVBjgQOGyLXLm8ewEKLSmhtD8N31Z4YeouTWtpJwEsJKUqPuTrEpY
	 FyRNWLApedmxxFTUAuhbcxlkFXNZpS6KSu27Ku7VXURgAO4ziCfpMVuX432xImwO1qyYk
	 MKh3zwWXh4ILQpOcnGLVA+RNz0FWsDH+Sv6GK+W3w4yMH5+NxQYnNwzRb2CZs3qUBCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cVmdDmzf7dUa5+afiA+nMeJpCTE/BXh8G1MCaGoo+6g=;
	b=d7Kz87ViYRZ6oCCfO7sGh0l4Ytg1ExLtYd3apqni+Q1EtckCsPaO/7y84J3zhg86+qyv
	 SYcdv1ZGsGIll1DdOgMqdmhTls1z9c1w0Pu/V2nJQl6Ob4YqfBHJMlizE1h+l+/TTw0G2
	 +3TGK6gKpJQIyhPTHWOH4HUKJHBl0TOAv6MxM+stWSOAnK+OJbK5ZjhNIPcW7GtcvBQ0R
	 ocEWPCv7Q1S7LWYNPlV+boD9EtUQyVL1RHZ7Ja3DdATxODdwES3CHAnXf5QekmEDZqLCe
	 D537u3Ld/jP5UMNSKwwvpX0fSfq9LVD8/9P4U2KfKJPUhO5ZM3j7BhuxM2AsWuPXxIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mf/oGtyh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF46606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 03:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mf/oGtyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 872C61F000D9;
	Thu, 24 Dec 2026 03:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082496;
	bh=cVmdDmzf7dUa5+afiA+nMeJpCTE/BXh8G1MCaGoo+6g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mf/oGtyh7Xn4i/hJwVRyLiI+XRXxa/w1LPJKRb1Vq74yNL+RwOh14NRrtKLd3X2G2
	 cUxMGkI6ZapwNSXG+zNeu4HvQ9tBZr877H8VWpoTMzdsZPJ5Kme9pP5NbTxe5Uf266
	 fHsTxUgGTEOUXdbNqUakMFTQwEWiov4t3stgQMXZ4Pmr2/uJV9A/jcJSfroAJcs6IP
	 QwAuyJQdSAcDs41sfIvloU66VIQoT0zB7voc+0fOpp/IC7+MpGwflTG1EDzapwxFa8
	 +AjwUmoovAZJdDYrOco2S+vc+b/vAy4Xwjnl6+pFpGx8kZfAqiB0bEZwbJlgl26SY8
	 b2H4iidjy656w==
Message-ID: <sashiko-outbox-286796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] ext4: keep disksize grow blocked on failed zeroed
 EOF writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224030007.47168-2-zhuruofan.zrf@alibaba-inc.com>
References: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>
 <20261224030007.47168-2-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 03:21:36 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Critical] ext4: skipping unwritten conversion with ret =3D=3D 0 causes
  silent data loss
- [High] ext4: ext4_sync_file() spuriously returns -EIO on healthy
  pending EOF state
- [High] ext4: ext4_truncate_down() syncs failed EOF block before shrink
  invalidation
- [High] ext4: ext4_update_disksize_before_punch() returns -EIO on
  non-enclosing punch
- [High] ext4: disksize_grow_blocked check forces sync writeback on
  healthy writes
- [High] ext4: clean EOF folio eviction before redirty wedges or exposes
  stale data
- [High] ext4: ext4_iomap_discard_folio() punches delalloc EOF block,
  wedging inode
- [High] ext4: inode UAF after iomap_finish_ioends() in
  ext4_iomap_finish_ioend()
- [High] ext4: deadlock locking folio in ext4_iomap_finish_ioend() on
  rsv_conversion_wq
- [Medium] ext4: ext4_iomap_redirty_disksize_pending() skips dirty
  multi-block folios
- [Medium] ext4: direct I/O reads and non-extending writes bypass
  blocked EOF protection
- [Medium] ext4: ext4_iomap_wb_submit_zeroed_eof() ignores
  DISKSIZE_GROW_FAILED
- [Medium] ext4: unbounded EOF folio redirty causes writeback storms on
  persistent errors
--

commit b3247d7993e96eaab7667a93ade05ed20a100225
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow blocked on failed zeroed EOF writeback

This commit adds EXT4_STATE_DISKSIZE_GROW_FAILED so that a failed writeback
or discard of a zeroed EOF block keeps i_disksize growth blocked and
redirties the folio for retry instead of clearing the pending state.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c3..590f957472ccc 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -4684,6 +4684,11 @@ static int ext4_alloc_file_blocks(struct file *fil=
e, loff_t offset, loff_t len,
>  		if (ret)
>  			return ret;
>  	}
> +	if (new_size && ext4_state_disksize_grow_blocked(inode)) {
> +		ret =3D ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
> +		if (ret)
> +			return ret;
> +	}

[Severity: High]
Does checking ext4_state_disksize_grow_blocked() here force synchronous
writeback on healthy non-O_SYNC operations?

ext4_state_disksize_grow_blocked() returns true for healthy
EXT4_STATE_DISKSIZE_GROW_PENDING as well as EXT4_STATE_DISKSIZE_GROW_FAILED.
Right above this hunk, ext4_block_zero_eof() sets
EXT4_STATE_DISKSIZE_GROW_PENDING on any extending fallocate() or
FALLOC_FL_ZERO_RANGE from a block-unaligned EOF, so this immediately stalls
under exclusive i_rwsem in filemap_write_and_wait_range().

The same check in ext4_write_checks() forces synchronous writeback on
normal buffered writes past i_disksize whenever healthy
EXT4_STATE_DISKSIZE_GROW_PENDING is set (for example after truncate-up),
defeating the async deferral design.

> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index cfb22d0d57289..1c08aa3367749 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c

[ ... ]

> @@ -585,6 +592,12 @@ static ssize_t ext4_dio_write_checks(struct kiocb *i=
ocb, struct iov_iter *from,
>  		*dio_flags =3D IOMAP_DIO_FORCE_WAIT;
>  	}
> =20
> +	if (*extend) {
> +		ret =3D ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
> +		if (ret)
> +			goto out;
> +	}

[Severity: Medium]
Can non-extending direct writes and direct reads still bypass
EXT4_STATE_DISKSIZE_GROW_FAILED?

A non-extending O_DIRECT write overlapping the block containing unaligned
i_disksize has *extend =3D=3D false, so it skips ext4_iomap_sync_zeroed_eof=
()
and enters __iomap_dio_rw() -> kiocb_invalidate_pages().  In the clean
window before redirty (or once AS_EIO has been consumed),
filemap_write_and_wait_range() returns 0 and
invalidate_inode_pages2_range() evicts the folio holding the zeroed EOF
tail, discarding the in-memory zeros while stale bytes remain on disk.

Likewise, ext4_dio_read_iter() does not check
ext4_state_disksize_grow_blocked() before calling iomap_dio_read_simple()
or iomap_dio_rw().  When the failed EOF folio is clean or evicted
(especially under RWF_NOWAIT, where kiocb_write_and_wait() skips
filemap_check_errors()), direct reads can DMA-read the stale un-zeroed tail
bytes past i_disksize directly from disk.

> diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
> index 2999c2cc8fcfa..86afca5da60e5 100644
> --- a/fs/ext4/fsync.c
> +++ b/fs/ext4/fsync.c
> @@ -145,6 +145,11 @@ int ext4_sync_file(struct file *file, loff_t start, =
loff_t end, int datasync)
>  	ret =3D file_write_and_wait_range(file, start, end);
>  	if (ret)
>  		goto out;
> +	if (ext4_inode_buffered_iomap(inode) &&
> +	    ext4_state_disksize_grow_blocked(inode)) {
> +		ret =3D -EIO;
> +		goto out;
> +	}

[Severity: High]
Can ext4_sync_file() spuriously return -EIO on a healthy inode when
EXT4_STATE_DISKSIZE_GROW_PENDING is set?

ext4_state_disksize_grow_blocked() is true for healthy pending writeback as
well as the failed state.  For a ranged sync below i_disksize (such as an
O_SYNC overwrite of [0, 4096) when i_disksize is 8500), ext4_write_checks()
does not sync the pending EOF block and ext4_iomap_wb_submit_zeroed_eof()
skips submitting it because range_start < pstart + plen, so
EXT4_STATE_DISKSIZE_GROW_PENDING stays set and ext4_sync_file() returns
-EIO.

Even for a full-range fsync(), ext4_sync_file() does not hold i_rwsem, so a
concurrent extending write or truncate-up can set
EXT4_STATE_DISKSIZE_GROW_PENDING right after file_write_and_wait_range()
returns 0 and trigger the same spurious -EIO.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..61b724894cda3 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> +void ext4_iomap_redirty_disksize_pending(struct inode *inode)
> +{
> +	loff_t pstart;
> +	unsigned int plen;
> +	struct folio *folio;
> +
> +	if (!ext4_inode_buffered_iomap(inode))
> +		return;
> +	plen =3D ext4_iomap_get_disksize_blocked_range(inode, &pstart);
> +	if (!plen)
> +		return;
> +
> +	folio =3D filemap_lock_folio(inode->i_mapping, pstart >> PAGE_SHIFT);
> +	if (IS_ERR(folio))
> +		return;

[Severity: High]
What happens if the clean EOF folio is evicted before
ext4_iomap_redirty_disksize_pending() locks it?

Both ext4_iomap_finish_ioend() and ext4_iomap_writepages() clear
PG_writeback and unlock the already-clean folio before calling
ext4_iomap_redirty_disksize_pending(), leaving a window where reclaim or
posix_fadvise(POSIX_FADV_DONTNEED) can evict it:

rsv_conversion_wq                 CPU1
ext4_iomap_finish_ioend()
  iomap_finish_ioends()
    folio_end_writeback(folio)
                                  posix_fadvise(POSIX_FADV_DONTNEED)
                                    evicts clean folio
ext4_iomap_redirty_disksize_pending()
  filemap_lock_folio() -> -ENOENT  <-- zeroed tail lost

If the folio stays absent, ext4_iomap_sync_zeroed_eof() finds nothing to
write and returns -EIO permanently.  Worse, if a read or a non-extending
buffered write below i_disksize reloads the folio from disk, it brings back
the stale tail bytes; writing that folio back tags the ioend as
EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO, clears EXT4_STATE_DISKSIZE_GROW_FAILED,
and advances i_disksize over stale data.

> +	folio_wait_writeback(folio);
> +	if (ext4_state_disksize_grow_blocked(inode) &&
> +	    !folio_test_dirty(folio))
> +		folio_mark_dirty(folio);
> +	folio_unlock(folio);
> +	folio_put(folio);
> +}

[Severity: Medium]
Does gating folio_mark_dirty() on !folio_test_dirty(folio) miss per-block
dirty state on multi-block or large folios?

iomap_writeback_folio() clears PG_dirty and all per-block dirty bits in
iomap_folio_state before submission.  If a sibling block in the same folio
is dirtied before ext4_iomap_redirty_disksize_pending() runs,
folio_test_dirty(folio) is already true, so folio_mark_dirty() ->
iomap_dirty_folio() is skipped and the failed EOF block stays clean in
iomap_folio_state.

Later writeback then writes only the sibling block without tagging the
ioend as EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO and cleans the folio, causing
ext4_iomap_sync_zeroed_eof() to fail with -EIO even after the storage
recovers and allowing reclaim to evict the folio.

[ ... ]

> @@ -4454,12 +4557,13 @@ static void ext4_iomap_discard_folio(struct folio=
 *folio, loff_t pos)
>  	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
> =20
>  	/*
> -	 * Clear the disksize-grow-pending state if the zeroed EOF block
> -	 * fails to write back and is discarded.
> +	 * The zeroed EOF block failed to write back and was discarded: keep
> +	 * disksize growth blocked and the page cache folio dirty so that a
> +	 * later writeback retries it.
>  	 */
> -	plen =3D ext4_iomap_get_disksize_pending_range(inode, &pstart);
> +	plen =3D ext4_iomap_get_disksize_blocked_range(inode, &pstart);
>  	if (plen && pos <=3D pstart && folio_next_pos(folio) >=3D pstart + plen)
> -		ext4_iomap_clear_disksize_pending(inode);
> +		ext4_iomap_fail_disksize_pending(inode);
>  }

[Severity: High]
Does ext4_iomap_punch_delalloc() here wedge the inode permanently when a
delalloc EOF block fails writeback mapping?

ext4_block_iomap_zero_range() allows EXT4_STATE_DISKSIZE_GROW_PENDING to be
set on a delalloc EOF block.  If writeback mapping then fails (for example
with transient -ENOSPC or -ENOMEM), ext4_iomap_punch_delalloc() removes the
delayed extent so the block becomes a hole, while
ext4_iomap_fail_disksize_pending() sets EXT4_STATE_DISKSIZE_GROW_FAILED.

Redirtying the folio does not recreate the delayed extent, so subsequent
writeback hits ext4_map_blocks(..., EXT4_GET_BLOCKS_IO_SUBMIT), maps
IOMAP_HOLE, and skips creating an ioend in iomap_add_to_ioend().
ext4_iomap_end_bio() never runs to clear EXT4_STATE_DISKSIZE_GROW_FAILED,
leaving the inode permanently returning -EIO.

[ ... ]

> @@ -4498,11 +4602,12 @@ static int ext4_iomap_writeback_submit(struct iom=
ap_writepage_ctx *wpc,
> =20
>  	/*
>  	 * Mark the I/O as DISKSIZE_GROW_IO by setting io_private to
> -	 * EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO if it covers the pending range.
> -	 * Such I/O will allow or trigger i_disksize advancement in the
> -	 * ioend worker.
> +	 * EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO if it covers the pending or
> +	 * failed range.  A successful I/O of a failed block recovers the
> +	 * inode; such I/O will also allow or trigger i_disksize advancement
> +	 * in the ioend worker.
>  	 */
> -	plen =3D ext4_iomap_get_disksize_pending_range(inode, &pstart);
> +	plen =3D ext4_iomap_get_disksize_blocked_range(inode, &pstart);

[Severity: Medium]
Should ext4_iomap_wb_submit_zeroed_eof() also switch to
ext4_iomap_get_disksize_blocked_range()?

It still calls ext4_iomap_get_disksize_pending_range(), which returns 0
once EXT4_STATE_DISKSIZE_GROW_FAILED replaces the pending bit.  When cyclic
or ranged writeback starts past pstart + plen, it skips proactively
submitting the redirtied failed EOF block, delaying recovery during that
writeback pass.

[ ... ]

> @@ -4597,6 +4702,8 @@ static int ext4_iomap_writepages(struct address_spa=
ce *mapping,
> =20
>  	trace_ext4_writepages(inode, wbc);
>  	ret =3D iomap_writepages(&wpc);
> +	if (ret && ext4_state_disksize_failed(inode))
> +		ext4_iomap_redirty_disksize_pending(inode);
>  	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
>  	ext4_writepages_up_read(sb, alloc_ctx);

[Severity: Medium]
Can unconditionally redirtying the failing EOF folio here and in
ext4_iomap_finish_ioend() cause a writeback retry storm on persistent
errors?

ext4_iomap_redirty_disksize_pending() has no retry limit, backoff, or
ext4_emergency_state() check.  Under a persistent write error or -ENOSPC,
each background writeback pass makes progress on the folio and redirties it
again, so wb_writeback() immediately requeues the inode and spins the
flusher kworker hammering the failing device and rsv_conversion_wq.

In ext4_iomap_finish_ioend(), even after data_err=3Dabort aborts the journa=
l,
the folio is still redirtied and then ignored by ext4_iomap_writepages() on
ext4_emergency_state(), leaving it pinned dirty against reclaim until
eviction or unmount.

[ ... ]

> @@ -5247,6 +5346,8 @@ int ext4_update_disksize_before_punch(struct inode =
*inode, loff_t offset,
>  		size =3D offset + len;
>  	if (EXT4_I(inode)->i_disksize >=3D size)
>  		return 0;
> +	if (ext4_state_disksize_grow_blocked(inode))
> +		return -EIO;

[Severity: High]
Does this return -EIO on healthy FALLOC_FL_PUNCH_HOLE and
FALLOC_FL_ZERO_RANGE calls that do not enclose the pending EOF block?

Right above this hunk, ext4_iomap_sync_zeroed_eof(inode, offset, offset +
len) returns 0 without flushing whenever offset > pstart or end < pstart +
plen.  For example, on a healthy inode with i_disksize =3D 500, i_size =3D
8192, and EXT4_STATE_DISKSIZE_GROW_PENDING set, punching [4096, 8192) skips
the sync and then hits this check, failing a valid syscall with -EIO.

[ ... ]

> @@ -7071,6 +7178,12 @@ static int ext4_truncate_down(struct inode *inode,=
 loff_t oldsize,
>  	if (newsize =3D=3D oldsize)
>  		goto truncate;
> =20
> +	if (ext4_state_disksize_failed(inode)) {
> +		ret =3D ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	/* Shrink. */
>  	handle =3D ext4_journal_start(inode, EXT4_HT_INODE, 3);
>  	if (IS_ERR(handle))
> @@ -7093,7 +7206,7 @@ static int ext4_truncate_down(struct inode *inode, =
loff_t oldsize,
>  	 * Truncate the zeroed EOF block invalidates the pending disksize
>  	 * update, so clear the disksize-grow-pending state.
>  	 */
> -	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
> +	if (ext4_state_disksize_grow_blocked(inode) &&
>  	    (newsize <=3D EXT4_I(inode)->i_disksize))
>  		ext4_iomap_clear_disksize_pending(inode);

[Severity: High]
Should the sync in ext4_truncate_down() be skipped when newsize <=3D
i_disksize?

As written, truncating down to or below i_disksize (such as ftruncate(fd,
0)) attempts to write back the failed EOF block before reaching the
invalidation check below.  If writeback still fails, it returns -EIO
instead of clearing EXT4_STATE_DISKSIZE_GROW_FAILED, and ext4_setattr()
passes that -EIO to ext4_std_error(), escalating a discarded-block write
failure into a filesystem-wide error (emergency read-only or panic).

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..d6603729bed8f 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c

[ ... ]

> @@ -696,7 +703,9 @@ static void ext4_iomap_finish_ioend(struct iomap_ioen=
d *ioend)
>  			goto out_journal;
>  	}
> =20
> -	if (ioend->io_flags & IOMAP_IOEND_UNWRITTEN)
> +	if ((ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
> +	    !(ext4_state_disksize_grow_blocked(inode) &&
> +	      end > READ_ONCE(EXT4_I(inode)->i_disksize)))
>  		ret =3D ext4_convert_unwritten_extents(handle, inode, pos,
>  						     size, NULL);

[Severity: Critical]
Does skipping ext4_convert_unwritten_extents() while leaving ret =3D=3D 0 c=
ause
silent data loss?

When an unwritten-extent ioend past i_disksize completes with bi_status =3D=
=3D
0 while EXT4_STATE_DISKSIZE_GROW_FAILED is set, conversion is skipped and
iomap_finish_ioends(ioend, 0) clears PG_writeback without recording a
mapping error or redirtying the folios.  (If the ioend straddles
i_disksize, unwritten blocks below i_disksize are skipped as well.)

Once the failed EOF block later writes back, i_disksize advances to i_size
and fsync() succeeds, but after folio eviction or remount reads of those
unconverted extents return zeroes.

> @@ -712,6 +721,8 @@ static void ext4_iomap_finish_ioend(struct iomap_ioen=
d *ioend)
>  	}
>  out:
>  	iomap_finish_ioends(ioend, ret);
> +	if (redirty_pending)
> +		ext4_iomap_redirty_disksize_pending(inode);
>  }

[Severity: High]
Can calling ext4_iomap_redirty_disksize_pending(inode) after
iomap_finish_ioends() cause a use-after-free on inode?

ext4_iomap_end_bio() queues i_rsv_conversion_work without taking an inode
reference, and inode eviction does not flush i_rsv_conversion_work; the
only pin keeping inode alive is PG_writeback on the bio's folios blocking
truncate_inode_pages_final().  iomap_finish_ioends() clears PG_writeback
and frees the ioend before ext4_iomap_redirty_disksize_pending() runs:

rsv_conversion_wq                 CPU1
ext4_iomap_finish_ioend()
  iomap_finish_ioends()
    folio_end_writeback(folio)
                                  evict() -> ext4_evict_inode()
                                    truncate_inode_pages_final()
                                    ext4_clear_inode()
                                    destroy_inode() -> call_rcu()
                                  (RCU grace period)
                                    kmem_cache_free(inode)
ext4_iomap_redirty_disksize_pending(inode)
  down_read(&ei->i_data_sem)       <-- use-after-free

[Severity: High]
Can ext4_iomap_redirty_disksize_pending() deadlock when called from
rsv_conversion_wq?

rsv_conversion_wq is allocated with max_active =3D 1 and processes ioends
sequentially in ext4_iomap_end_io().  Calling filemap_lock_folio() and
folio_wait_writeback() from inside this worker inverts the folio_lock ->
rsv_conversion_wq ordering used by callers such as
truncate_inode_pages_range() and writeback_iter():

CPU0                              rsv_conversion_wq
----                              -----------------
lock(folio)
                                  (running i_rsv_conversion_work)
folio_wait_writeback(folio)
                                  filemap_lock_folio()

 *** DEADLOCK ***

CPU0: truncate_inode_pages_range() -> folio_wait_writeback()
rsv_conversion_wq: ext4_iomap_end_io() -> ext4_iomap_finish_ioend() ->
                   ext4_iomap_redirty_disksize_pending()

It can also self-deadlock in folio_wait_writeback() on a multi-block folio
when another ioend for the same folio sits behind this one in ioend_list,
or when new writeback is submitted on the folio before filemap_lock_folio()
acquires the lock, stalling all deferred ioend completions on the
superblock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224030007.4716=
8-2-zhuruofan.zrf@alibaba-inc.com?part=3D1
