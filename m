Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103349;
	b=Do+J+Bbmjf9RrMFag0vUoY68BKQVj4sMDWZQA9Vk5RfBrIaXWHnoyHpd4J155aAlRlE2
	 kkOqkahRSR1YIVBjnxTrNeVr0yOYJtt3q0qKcElejF9EPjlWWS5sA9E2DmxbXEQKDJZ9T
	 H8l4OF/CH/SedziU+L2Sv6jRuQ1o5GWoKXqIxUhqGkpLVHz+V861CdJ2d5UIOeLYkkGVf
	 m79X8LSpR3guARaXvwZXEOemiifOe1PUp+VIEttlIyxfLxrXSoZaCCwt0+Z+Jo7Q9Xcz6
	 b9vuK9s1I3lzvdV5WGhGBJA8Kh5/a3rrLxNyIUvbJdyFxjSlkoXdWZy2nEED5EBb8iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DzWHVH285FZ0x0n9X0HmxwPyTikx6ZIpk15CVmGgJF8=;
	b=rx8rhVjX1i5MV2pfgVGXvTHciKwl/O4A1AI+Gobt2kZPuPqBC21qDNyazdgZ6FbeLrAP
	 uEUwgRAdq/ylHSLW40L3KNCHyGB5hYdqUIKwAK5Y4hg7fwvX7qLkKUSq2gRcBVWS+AZoV
	 QSOxy77b5nc9CRBKTtptdllRQoFsRQWxsKALL+y5NZ+lKK4hc7sYx37EbSJuCLAwfCS1o
	 /ODPV/jTRWboAt1UJIREGHfPe7iyIFZ34j43fQ8AnT4jooHMj4VFRKC9QVr7jM0KrEjL+
	 R5L7C6QS4Gw7BX9H0zlVpKOgFiJs2U/Oov7ATGxJUb3NEPaXqRM1qlsdD5Bvb+gf3VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqVXKNWK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E67E606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 09:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqVXKNWK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13421F000DB;
	Thu, 24 Dec 2026 09:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103349;
	bh=DzWHVH285FZ0x0n9X0HmxwPyTikx6ZIpk15CVmGgJF8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aqVXKNWK1+FTPRVLft/LXyVOg0FGPq51uJQzf+2170hDDZRSQ3tFDIFYZDJHbcXgq
	 La0h53+Y1vaxkB1vRcTPaUmB+0rZxtfJx31IKgzL+aDgIVY6ZOoxlv6e83qCfTWarh
	 DHZRwCHqPo0kRt42OUIU0AvBjdtvk7M2DDqNaEt+Hh/0dODLkW0Z1Fy/U1XwYRwSHq
	 1kuaH2XkO7G/RzJ5YX5SNAk2xbB4yfGRTTLBx8vNNh55UmOS0DPd95mW8kX40pwXtQ
	 Q0ap7h4AbJ4BkINUfmCFmYF79OJ+fzp8g8YsqtZnAAn5LeUUNzWRcQ26AuNSIRPsYp
	 Etve5vCDxiOOw==
Message-ID: <sashiko-outbox-287103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] ext4: keep disksize grow blocked on failed zeroed
 EOF writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224084355.2668-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224084355.2668-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 09:09:08 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ext4: writeback during FAILED state leaves unwritten extents
  unconverted
- [High] ext4: PENDING-to-FAILED transition in ext4_setattr() triggers
  ext4_std_error()
- [Medium] ext4: unlocked rollback in
  ext4_iomap_clear_failed_and_update_disksize()
- [Medium] ext4: ext4_iomap_recover_zeroed_eof() clears PENDING with bio
  in flight
- [Medium] ext4: synchronous EOF zeroing and writeback on healthy sparse
  extending DIO
- [Medium] ext4: ext4_ioctl_setflags() sets immutable on disksize-failed
  inode
- [Medium] ext4: TOCTOU between ext4_iomap_end_bio() and
  ext4_iomap_sync_zeroed_eof()
--

commit 3529cf769fe5ab221a442eddeab1d332feb1a3d9
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow blocked on failed zeroed EOF writeback

This commit adds EXT4_STATE_DISKSIZE_GROW_FAILED to keep i_disksize growth
blocked when writeback of a zeroed EOF block fails, and adds recovery paths
for mutating operations on affected buffered-iomap inodes.

> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index cfb22d0d57289..679c19fcaf89a 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c

[ ... ]

> @@ -534,8 +557,27 @@ static ssize_t ext4_dio_write_checks(struct kiocb *i=
ocb, struct iov_iter *from,
> =20
>  	offset =3D iocb->ki_pos;
>  	count =3D ret;
> +	old_size =3D i_size_read(inode);
> =20
>  	*extend =3D ext4_extending_io(inode, offset, count);

[ ... ]

> +	zero_eof =3D *extend && ext4_inode_buffered_iomap(inode) &&
> +		   !ext4_verity_in_progress(inode) && offset > old_size &&
> +		   !IS_ALIGNED(old_size, i_blocksize(inode));

[ ... ]

> @@ -585,6 +627,44 @@ static ssize_t ext4_dio_write_checks(struct kiocb *i=
ocb, struct iov_iter *from,
>  		*dio_flags =3D IOMAP_DIO_FORCE_WAIT;
>  	}
> =20
> +	if (blocked_eof || sync_eof || zero_eof) {
> +		if (iocb->ki_flags & IOCB_NOWAIT) {
> +			ret =3D -EAGAIN;
> +			goto out;
> +		}
> +		if (!needs_zeroing)
> +			inode_dio_wait(inode);
> +		if (sync_eof) {
> +			ret =3D ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
> +			if (ret)
> +				goto out;
> +		} else if (blocked_eof) {
> +			ret =3D ext4_iomap_recover_zeroed_eof(inode);
> +			if (ret)
> +				goto out;
> +		}
> +		if (zero_eof) {
> +			unsigned int blocksize =3D i_blocksize(inode);
> +
> +			ret =3D ext4_block_zero_eof(inode, old_size, offset);
> +			if (ret)
> +				goto out;
> +			if (ext4_state_disksize_grow_blocked(inode)) {
> +				ret =3D ext4_iomap_sync_zeroed_eof(inode, 0,
> +								 LLONG_MAX);
> +			} else {
> +				loff_t bstart =3D round_down(old_size, blocksize);
> +				loff_t bend =3D bstart + blocksize - 1;
> +
> +				ret =3D filemap_write_and_wait_range(inode->i_mapping,
> +								   bstart,
> +								   bend);
> +			}
> +			if (ret)
> +				goto out;
> +		}
> +	}

[Severity: Medium]
Should zero_eof run unconditionally on healthy sparse extending direct I/O
writes?

For every sparse extending O_DIRECT write past a block-unaligned i_size
(such as 512-byte strided appends on a 4 KiB block filesystem), this path
now drains in-flight DIO via inode_dio_wait(), instantiates a page-cache
folio, synchronously reads the old EOF block in
ext4_iomap_zero_read_folio_range(), and then runs synchronous writeback and
rsv_conversion_wq journal completion before submitting the direct I/O write.

That turns each write into three serialized I/Os with page-cache pollution,
even when the previous direct I/O write already zeroed the block tail.

[ ... ]

> diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
> index 2999c2cc8fcfa..999f732db35c9 100644
> --- a/fs/ext4/fsync.c
> +++ b/fs/ext4/fsync.c
> @@ -142,9 +142,27 @@ int ext4_sync_file(struct file *file, loff_t start, =
loff_t end, int datasync)
>  	if (sb_rdonly(inode->i_sb))
>  		goto out;
> =20
> +	/*
> +	 * Do not flush dirty folios above a blocked i_disksize while the
> +	 * zeroed EOF block is in the failed state; doing so would fail their
> +	 * ioends with -EIO and leave their unwritten extents unconverted.
> +	 * Recovery runs only in mutating paths that already hold VFS write
> +	 * protection and i_rwsem.
> +	 */
> +	if (unlikely(ext4_inode_buffered_iomap(inode) &&
> +		     ext4_state_disksize_failed(inode))) {
> +		ret =3D -EIO;
> +		goto out;
> +	}

[Severity: High]
Can background writeback or other non-fsync flushers still flush dirty
folios above a blocked i_disksize while EXT4_STATE_DISKSIZE_GROW_FAILED is
set?

ext4_iomap_writepages() has no guard for the pure failed state
(EXT4_STATE_DISKSIZE_GROW_FAILED set, EXT4_STATE_DISKSIZE_GROW_PENDING
clear).  When periodic writeback or sync(2) runs, iomap_writepages() clears
PG_dirty, allocates unwritten extents, and submits write bios whose ioends
then fail with -EIO in ext4_iomap_wb_check_disksize_blocked(), skipping
ext4_convert_unwritten_extents() without redirtying the folios.

Once recovery later succeeds and advances i_disksize, those clean folios
are never written back again, so reads return zeroes after page-cache
eviction or remount.  ext4_change_inode_journal_flag() and
swap_inode_boot_loader() also call filemap_write_and_wait() before checking
ext4_state_disksize_grow_blocked(), and ext4_iomap_buffered_do_write_begin()
still allows mmap write faults to dirty new folios above the failed block.

[ ... ]

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..d099bba13967d 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> +	down_write(&ei->i_data_sem);
> +	if (ext4_state_disksize_failed(inode)) {
> +		loff_t isize =3D i_size_read(inode);
> +
> +		if (isize > ei->i_disksize) {
> +			old_disksize =3D ei->i_disksize;
> +			new_disksize =3D isize;
> +			WRITE_ONCE(ei->i_disksize, new_disksize);
> +			updated =3D true;
> +		}
> +		ext4_iomap_clear_disksize_pending(inode);
> +	}
> +	up_write(&ei->i_data_sem);
> +
> +	if (updated) {
> +		ret =3D ext4_mark_iloc_dirty(handle, inode, &iloc);
> +		if (ret)
> +			EXT4_ERROR_INODE_ERR(inode, -ret,
> +					     "Failed to mark inode dirty");
> +	} else {
> +		brelse(iloc.bh);
> +	}
> +
> +	err =3D ext4_journal_stop(handle);
> +	if (!ret)
> +		ret =3D err;
> +	if (ret && updated) {
> +		down_write(&ei->i_data_sem);
> +		if (ei->i_disksize =3D=3D new_disksize &&
> +		    !ext4_state_disksize_grow_blocked(inode)) {
> +			WRITE_ONCE(ei->i_disksize, old_disksize);
> +			ext4_iomap_mark_disksize_failed(inode);
> +		}
> +		up_write(&ei->i_data_sem);
> +	}

[Severity: Medium]
Is it safe to shrink ei->i_disksize back to old_disksize and re-arm
EXT4_STATE_DISKSIZE_GROW_FAILED after dropping i_data_sem?

CPU0                                   rsv_conversion_wq
ext4_iomap_clear_failed_and_update_disksize()
  down_write(&ei->i_data_sem)
  ei->i_disksize =3D new_disksize
  ext4_iomap_clear_disksize_pending()
  up_write(&ei->i_data_sem)
                                       ext4_iomap_finish_ioend()
                                         sees not failed, new_disksize
                                         ext4_convert_unwritten_extents()
  ext4_mark_iloc_dirty() / stop fails
  down_write(&ei->i_data_sem)
  ei->i_disksize =3D old_disksize        <-- written extents past i_disksize
  ext4_iomap_mark_disksize_failed()
  up_write(&ei->i_data_sem)

Rolling ei->i_disksize backward leaves converted written extents beyond
i_disksize without an orphan entry.  In addition, if ext4_mark_iloc_dirty()
succeeded and ext4_journal_stop() failed, iloc.bh already contains
new_disksize while in-core state reverts to old_disksize and failed.
Since ext4_reserve_inode_write() already completed, ext4_mark_iloc_dirty()
can run while still holding i_data_sem.

[ ... ]

> +	if (need_writeback) {
> +		ret =3D filemap_write_and_wait_range(inode->i_mapping,
> +						   block_start, block_end - 1);
> +		if (ret) {
> +			ext4_iomap_fail_disksize_pending(inode);
> +			return ret;
> +		}
> +		if (!ext4_state_disksize_failed(inode))
> +			return 0;
> +		ext4_iomap_fail_disksize_pending(inode);
> +		return -EIO;
> +	}

[Severity: Medium]
Can ext4_iomap_recover_zeroed_eof() clear EXT4_STATE_DISKSIZE_GROW_PENDING
while a recovery bio is still in flight?

filemap_write_and_wait_range() skips __filemap_fdatawait_range() whenever
filemap_fdatawrite_range() returns -EIO.  On a multi-block folio,
iomap_add_to_ioend() can submit the EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO bio
for the failed EOF block and then hit -EIO mapping a later dirty sibling
block in the same folio.

CPU0                                   rsv_conversion_wq / bio end_io
ext4_iomap_recover_zeroed_eof()
  filemap_write_and_wait_range()
    submits disksize-grow bio
    sibling block mapping returns -EIO
    skips __filemap_fdatawait_range()
  ext4_iomap_fail_disksize_pending()   <-- wakes waiters with bio in flight
                                       ext4_iomap_wb_check_disksize_blocked=
()
                                         sees pending=3D0, failed=3D1 -> -E=
IO
                                       ext4_iomap_end_bio()
                                         clears failed / clobbers pending

Waiting explicitly with filemap_fdatawait_range() before calling
ext4_iomap_fail_disksize_pending() would avoid waking waiters or returning
before the submitted bio completes.

[ ... ]

> @@ -7265,6 +7805,35 @@ int ext4_setattr(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
>  			goto err_out;
>  		}
> =20
> +		if (ext4_state_disksize_failed(inode)) {
> +			bool need_recover =3D attr->ia_size >=3D oldsize;
> +
> +			if (!need_recover) {
> +				down_read(&EXT4_I(inode)->i_data_sem);
> +				need_recover =3D ext4_state_disksize_failed(inode) &&
> +					       attr->ia_size >
> +					       EXT4_I(inode)->i_disksize;
> +				up_read(&EXT4_I(inode)->i_data_sem);
> +			}
> +			if (need_recover) {
> +				if (!dio_waited) {
> +					filemap_invalidate_unlock(inode->i_mapping);
> +					inode_dio_wait(inode);
> +					dio_waited =3D true;
> +					goto retry_truncate;
> +				}
> +				/*
> +				 * Return data-recovery errors directly instead
> +				 * of escalating them to ext4_std_error().
> +				 */
> +				error =3D ext4_iomap_recover_zeroed_eof(inode);
> +				if (error) {
> +					filemap_invalidate_unlock(inode->i_mapping);
> +					return error;
> +				}
> +			}
> +		}

[Severity: High]
What happens if an in-flight EXT4_STATE_DISKSIZE_GROW_PENDING bio fails
after this check and before ext4_block_zero_eof() runs during truncate?

On an unaligned shrink (i_disksize < newsize < oldsize) or same-size
truncate, ext4_truncate_down() calls truncate_pagecache(), which waits on
the failing pending EOF folio in truncate_inode_partial_folio() ->
folio_wait_writeback().  Once that bio fails and sets
EXT4_STATE_DISKSIZE_GROW_FAILED, ext4_truncate() calls
ext4_block_zero_eof() -> __ext4_iomap_zero_begin(), which returns -EIO.

That -EIO bypasses the early return above, skips on-disk orphan removal in
ext4_truncate(), and reaches ext4_std_error() at err_out:, forcing the
filesystem read-only or panicking even under data_err=3Dignore.  The same
escalation can happen in ext4_truncate_up() if the pending bio fails before
its ext4_block_zero_eof() call.

[ ... ]

> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712c..8d34424d2805e 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c
> @@ -431,6 +431,12 @@ static long swap_inode_boot_loader(struct super_bloc=
k *sb,
>  	inode_dio_wait(inode);
>  	inode_dio_wait(inode_bl);
> =20
> +	if (ext4_state_disksize_grow_blocked(inode) ||
> +	    ext4_state_disksize_grow_blocked(inode_bl)) {
> +		err =3D -EIO;
> +		goto err_out;
> +	}

[Severity: Medium]
Should ext4_ioctl_setflags() also check or recover
EXT4_STATE_DISKSIZE_GROW_FAILED before setting EXT4_IMMUTABLE_FL?

Unlike swap_inode_boot_loader() here and ext4_change_inode_journal_flag(),
ext4_ioctl_setflags() calls filemap_write_and_wait() without checking
ext4_state_disksize_grow_blocked().  If dirty folios remain above
i_disksize, that flush fails their ioends with -EIO and leaves unwritten
extents unconverted; if no dirty pages remain and AS_EIO was already
consumed, filemap_write_and_wait() returns 0 and marks the inode immutable
while still failed.

Once S_IMMUTABLE is set, mutating recovery paths fail with -EPERM and
evicting the closed inode clears the failed state without advancing on-disk
i_disksize, silently reverting the file size on reload.

[ ... ]

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..2be53b3907876 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c

[ ... ]

> @@ -751,8 +839,12 @@ void ext4_iomap_end_bio(struct bio *bio)
>  	 * state set in ext4_block_zero_eof() and wake up all waiters
>  	 * that will update the inode i_disksize.
>  	 */
> -	if (io_mode =3D=3D EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
> -		ext4_iomap_clear_disksize_pending(ioend->io_inode);
> +	if (io_mode =3D=3D EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO) {
> +		if (ioend->io_bio.bi_status)
> +			ext4_iomap_fail_disksize_pending(ioend->io_inode);
> +		else
> +			ext4_iomap_clear_disksize_pending(ioend->io_inode);
> +	}

[Severity: Medium]
Does clearing EXT4_STATE_DISKSIZE_GROW_PENDING here before
ext4_iomap_finish_ioend() runs open a TOCTOU window in
ext4_iomap_sync_zeroed_eof()?

CPU0                                   bio end_io / rsv_conversion_wq
                                       ext4_iomap_end_bio()
                                         ext4_iomap_clear_disksize_pending()
                                         queue_work(rsv_conversion_wq, ...)
ext4_dio_write_checks()
  ext4_iomap_sync_zeroed_eof()
    state not blocked -> returns 0
ext4_dio_write_iter()
  converts extending extent to written
                                       ext4_iomap_finish_ioend()
                                         metadata fails -> re-arms failed
  ext4_handle_inode_extension()
    raises i_size, i_disksize blocked  <-- written extent past i_disksize
    ext4_orphan_del()

Because ext4_iomap_sync_zeroed_eof() returns 0 immediately once both state
bits are clear, it skips waiting for PG_writeback and metadata completion.
On O_SYNC fallocate or zero_range, the same window lets the syscall return
before ext4_iomap_finish_ioend() has advanced and dirtied i_disksize in the
journal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224084355.2668=
-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
