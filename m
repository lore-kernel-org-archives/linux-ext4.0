Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079553;
	b=SNCzbpixAruIVK15IwpGix4JzteObBLGlmy4Ql2s8lPxgkP2uFtgIqTwGar+hipnnPd6
	 jX3foDX+K/EfWdsJtMkA6Q4FhU6NRqndwfUSWEnCuRqq1tn1qJxCRvq1k6LAyRI+YmcCb
	 tYfeo03DxM+Ove11kSaSVTsLqg1BGtHDny61h14DAano6D0yRpG481rCnSB+tOAMvjX7h
	 tNEmRXlUuNrVqhdLgn1jOsm/hvJ31EYf3qcJHxPp8gUxOuLXAM88JtrBz35I1DgVqYfAQ
	 RrAEiORwi7ViQe1Pva40VJRk6Puq3FzCaF99tuwhYKGmfppCGocWq1AihTov3wCCvJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HOOEN2IBrZmTUF9UcsDeDhyd41Knk650WaBCuFTEZLg=;
	b=3SYnIfEsgkjekZaEUSiianDYb6ZZtlMqw7+hI6vK7g69zEeGzAcN4uKfiSElrL/6izW2
	 8WEKu56RBxJQ1YLUbCAZq36kUQIK4dAAVTkJHTgxrh4YPN4Ylso1NXu/GbwcGIRgI8zz2
	 ZAsWPPu+l8h93fYDV1RmYmrfV/dE6b9L1l4IkcioTEX7POqHEntW0nCxCuM933Q+f1m6s
	 oZDYOORqeUbiIcWsNEwIeYkPZDBHmPojOMneM3qCBx2bgoitwTuMmO8MhaDcrNCGov5ZC
	 ixTKUJseRIk5TRgkMFUiHZnigF4L0w8ztxIx8ikjcp0P2wJvbwZt3lAM7Lp4M4FCasQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYzgwHNW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED97606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 02:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYzgwHNW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53DA1F000D9;
	Thu, 24 Dec 2026 02:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079553;
	bh=HOOEN2IBrZmTUF9UcsDeDhyd41Knk650WaBCuFTEZLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LYzgwHNWMq8OQoMHLSHrhUUj3+xXii+Z/1C8fHme0T3wbeufVN1JFHEkPm7u6+xtV
	 1ykx10uxRG3gsgW0HDORlD1lK+GiqKGFyrdrhXxXax3+6FHueyGDuP+sM290Zx09Tp
	 qCundHmkkqZyGzuAA0Dwjc5NMNofZqTfpAg5DEFzowvcigQyYnXdD87YvQngVpV1hh
	 Q7cXRG8GXvJmHfN76cU3vh9kglkW8Za4w8SMoHtA1BxLbmAcZb4WYmaOAvrkRBGrn5
	 ed5LnMp4Mgy7D/dRDRkrRA+ZsrvKGnn6T5cfH7hYse6/wVkA7mi+RgeNf8P1zojSnB
	 BRBARinUMu0+A==
Message-ID: <sashiko-outbox-286763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ext4: keep disksize grow pending until zeroed EOF
 write succeeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224021330.57902-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224021330.57902-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 02:32:32 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Critical] ext4: DISKSIZE_GROW_FAILED recovery zeroes valid user data
  below i_size
- [High] ext4: DISKSIZE_GROW_FAILED wedges recovery on hole or clean
  unwritten EOF
- [High] ext4: DIO and alloc_file_blocks() drop orphan before
  PENDING/FAILED sync
- [High] ext4: ext4_sync_file() returns 0 while DISKSIZE_GROW_FAILED
  freezes i_disksize
- [High] ext4: ext4_update_disksize_before_punch() skips FAILED sync on
  partial range
- [High] ext4: non-atomic FAILED-to-PENDING recovery deadlocks
  rsv_conversion_wq
- [High] ext4: unwritten extent conversion past i_disksize on
  DISKSIZE_GROW_FAILED
- [High] ext4: ext4_iomap_wb_update_disksize() races with
  FAILED-to-PENDING recovery
- [Medium] ext4: ext4_dio_write_checks() blocks under IOCB_NOWAIT on
  FAILED state
- [Medium] ext4: ext4_change_inode_journal_flag() omits
  DISKSIZE_GROW_PENDING check
- [Medium] ext4: DISKSIZE_GROW_FAILED forces exclusive lock and sync on
  overwrites
- [Medium] ext4: concurrent writeback during recovery leaves
  DISKSIZE_GROW_FAILED set
- [Medium] ext4: split test_bit reads in
  ext4_iomap_get_disksize_pending_range() race
- [Medium] ext4: truncate down under DISKSIZE_GROW_FAILED skips new EOF
  pending tracking
- [Medium] ext4: DISKSIZE_GROW_FAILED causes writeback and
  rsv_conversion_wq amplification
--

commit 2c655cadb89c49eeefce729d3f20f978313ec710
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow pending until zeroed EOF write succeeds

This commit adds an EXT4_STATE_DISKSIZE_GROW_FAILED inode state bit to keep
i_disksize growth blocked after a zeroed EOF block fails writeback or is
discarded, while waking waiters to avoid deadlocking rsv_conversion_wq.  It
also adds recovery checks to re-zero and sync the pending EOF range before
writes, fallocate, and truncate-up, and rejects journal flag changes or
bootloader inode swaps while failed.

> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index dc2c181337a16..5b6ff6760e783 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h

[ ... ]

> @@ -3846,7 +3849,8 @@ static inline void ext4_update_i_disksize(struct in=
ode *inode, loff_t newsize)
>  		     !inode_is_locked(inode));
>  	down_write(&EXT4_I(inode)->i_data_sem);
>  	if (newsize > EXT4_I(inode)->i_disksize &&
> -	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
> +	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
> +	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
>  		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
>  	up_write(&EXT4_I(inode)->i_data_sem);
>  }

[Severity: High]
Can making ext4_update_i_disksize() a no-op under
EXT4_STATE_DISKSIZE_GROW_FAILED break ext4_update_disksize_before_punch()
for ranges that do not cover the pending EOF block?

ext4_update_disksize_before_punch() passes [offset, offset + len) to
ext4_iomap_sync_zeroed_eof(), which returns 0 without syncing whenever that
range does not cover [pstart, pstart + plen).  ext4_update_i_disksize()
then silently skips advancing i_disksize and returns 0.

For a block-aligned FALLOC_FL_ZERO_RANGE above pstart, ext4_zero_range()
then calls ext4_truncate_page_cache_block_range() and discards dirty page
cache before ext4_alloc_file_blocks() fails with -EIO, losing buffered
writes without zeroing disk blocks.  For FALLOC_FL_PUNCH_HOLE, punching
proceeds above i_disksize, violating the invariant that i_disksize covers
the punched range first.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c3..2d7e3fa5a506d 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -4644,6 +4644,12 @@ static int ext4_alloc_file_blocks(struct file *fil=
e, loff_t offset, loff_t len,
>  	bool orphan =3D false;
> =20
>  	BUG_ON(!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
> +	if (unlikely(ext4_test_inode_state(inode,
> +					   EXT4_STATE_DISKSIZE_GROW_FAILED))) {
> +		ret =3D ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
> +		if (ret)
> +			return ret;
> +	}
>  	map.m_lblk =3D offset >> blkbits;
>  	map.m_len =3D len_lblk =3D EXT4_MAX_BLOCKS(len, offset, blkbits);

[Severity: High]
Can ext4_alloc_file_blocks() and ext4_dio_write_checks() still drop the
orphan entry while initialized written extents exist past i_disksize?

Both checks only test EXT4_STATE_DISKSIZE_GROW_FAILED at entry and do not
sync EXT4_STATE_DISKSIZE_GROW_PENDING.  In ext4_alloc_file_blocks(),
ext4_block_zero_eof() itself sets EXT4_STATE_DISKSIZE_GROW_PENDING right
before ext4_orphan_add() and ext4_convert_unwritten_extents().  If that
pending writeback is still in flight or transitions to FAILED,
ext4_update_inode_size() skips raising i_disksize while ext4_orphan_del()
still removes the inode from the orphan list.

The same happens in ext4_dio_write_iter() when an extending O_DIRECT write
starts while EXT4_STATE_DISKSIZE_GROW_PENDING is already set and transitions
to FAILED during iomap_dio_rw(): ext4_handle_inode_extension() leaves
i_disksize frozen and deletes the orphan entry, losing committed extending
writes on crash or unmount and causing e2fsck errors.

> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index cfb22d0d57289..cc695e591c0bd 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c

[ ... ]

> @@ -550,7 +559,7 @@ static ssize_t ext4_dio_write_checks(struct kiocb *io=
cb, struct iov_iter *from,
> =20
>  	/* Determine whether we need to upgrade to an exclusive lock. */
>  	if (*ilock_shared &&
> -	    (!IS_NOSEC(inode) || *extend || needs_zeroing)) {
> +	    (!IS_NOSEC(inode) || *extend || needs_zeroing || failed)) {

[Severity: Medium]
Should non-extending overwrites below i_disksize be demoted to an exclusive
i_rwsem and stalled on EOF sync when EXT4_STATE_DISKSIZE_GROW_FAILED is set?

Adding failed unconditionally here serializes parallel aligned O_DIRECT
overwrites and fails them if EOF writeback keeps failing (for example under
persistent -ENOSPC), even though they never extend i_disksize or touch the
orphan list.  The same applies to non-extending buffered overwrites in
ext4_write_checks() and FALLOC_FL_KEEP_SIZE (new_size =3D=3D 0) in
ext4_alloc_file_blocks().

[ ... ]

> @@ -585,6 +594,12 @@ static ssize_t ext4_dio_write_checks(struct kiocb *i=
ocb, struct iov_iter *from,
>  		*dio_flags =3D IOMAP_DIO_FORCE_WAIT;
>  	}
> =20
> +	if (unlikely(failed)) {
> +		ret =3D ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
> +		if (ret)
> +			goto out;
> +	}
> +

[Severity: Medium]
Can an IOCB_NOWAIT direct write reach ext4_iomap_sync_zeroed_eof() and
block here?

ext4_dio_write_iter() sets ilock_shared =3D false based on an unlocked
i_size_read() check and acquires inode_trylock().  If a concurrent size
extension or RLIMIT_FSIZE truncation in ext4_generic_write_checks() makes
*extend and needs_zeroing false while failed is true, both earlier
IOCB_NOWAIT checks are bypassed and this call blocks in
filemap_write_and_wait_range() instead of returning -EAGAIN.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..e5f5aa3201cba 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> @@ -171,7 +198,8 @@ unsigned int ext4_iomap_get_disksize_pending_range(st=
ruct inode *inode,
>  	unsigned int blocksize =3D i_blocksize(inode);
>  	loff_t disksize;
> =20
> -	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
> +	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
> +	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
>  		return 0;
> =20
>  	/*
> @@ -181,7 +209,8 @@ unsigned int ext4_iomap_get_disksize_pending_range(st=
ruct inode *inode,
>  	 */
>  	down_read(&EXT4_I(inode)->i_data_sem);
>  	disksize =3D READ_ONCE(EXT4_I(inode)->i_disksize);
> -	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) ||
> +	if ((!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
> +	     !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) ||
>  	    WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize))) {

[Severity: Medium]
Can the two separate ext4_test_inode_state() reads here miss a concurrent
FAILED-to-PENDING transition and falsely return 0?

CPU0 (rsv_conversion_wq)            CPU1 (ext4_block_zero_eof)
ext4_iomap_wb_disksize_pending_wait()
  ext4_iomap_get_disksize_pending_range()
    test(PENDING) -> 0
                                    ext4_iomap_mark_disksize_pending()
                                      set PENDING
                                    clear FAILED
    test(FAILED) -> 0
    return 0  <-- skips wait
  ext4_iomap_wb_update_disksize()
    i_disksize =3D 8192  <-- stale data exposed

With PENDING set and i_disksize now block-aligned, writeback of the zeroed
EOF folio later hits WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize)), skips
tagging the ioend as EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO, and leaves PENDING
stuck.  Sampling *ext4_inode_state_wait_word(inode) with a single
READ_ONCE() avoids the split read.

[Severity: Medium]
Does returning a non-zero range here when only
EXT4_STATE_DISKSIZE_GROW_FAILED is set cause unnecessary writeback and
rsv_conversion_wq amplification?

While FAILED is set, normal writeback cannot clear FAILED or advance
i_disksize, yet ext4_iomap_wb_submit_zeroed_eof() still issues futile
filemap_fdatawrite_range()/filemap_flush_range() scans on every writepages
pass past pstart + plen.  ext4_iomap_writeback_submit() also tags
overlapping bios as EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO and defers them to the
single-threaded per-superblock rsv_conversion_wq, where
ext4_iomap_finish_ioend() emits spurious pending-wait trace events and runs
empty JBD2 transactions with down_write(i_data_sem).

Writeback-only callers should check only EXT4_STATE_DISKSIZE_GROW_PENDING.

[ ... ]

> @@ -4454,12 +4483,13 @@ static void ext4_iomap_discard_folio(struct folio=
 *folio, loff_t pos)
>  	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
> =20
>  	/*
> -	 * Clear the disksize-grow-pending state if the zeroed EOF block
> -	 * fails to write back and is discarded.
> +	 * The zeroed EOF block failed to write back and was discarded:
> +	 * keep disksize growth blocked until it is zeroed and written
> +	 * again.
>  	 */
>  	plen =3D ext4_iomap_get_disksize_pending_range(inode, &pstart);
>  	if (plen && pos <=3D pstart && folio_next_pos(folio) >=3D pstart + plen)
> -		ext4_iomap_clear_disksize_pending(inode);
> +		ext4_iomap_fail_disksize_pending(inode);
>  }

[Severity: High]
Does setting EXT4_STATE_DISKSIZE_GROW_FAILED after punching delalloc wedge
recovery permanently with -EIO?

ext4_iomap_punch_delalloc() turns the EOF block into an IOMAP_HOLE right
before ext4_iomap_fail_disksize_pending() sets FAILED.  On every subsequent
recovery attempt, ext4_iomap_sync_zeroed_eof() calls ext4_block_zero_eof()
-> iomap_zero_range(), which skips IOMAP_HOLE without calling
iomap_zero_iter() and leaves did_zero false.

The same happens after a writeback bio fails on an unwritten EOF extent:
ext4_iomap_finish_ioend() skips unwritten conversion and leaves a clean
folio over EXT4_MAP_UNWRITTEN, so ext4_iomap_zero_begin() produces an empty
folio batch and iomap_zero_range() again leaves did_zero false.  Because
ext4_block_zero_eof() only clears EXT4_STATE_DISKSIZE_GROW_FAILED when
did_zero is true, FAILED stays set and every later write, fallocate, or
truncate-up fails with -EIO until truncate-down or eviction.

[ ... ]

> @@ -5058,19 +5088,18 @@ int ext4_iomap_sync_zeroed_eof(struct inode *inod=
e, loff_t offset, loff_t end)
>  	if (!plen || offset > pstart || end < pstart + plen)
>  		return 0;
> =20
> +	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
> +		ret =3D ext4_block_zero_eof(inode, pstart, pstart + plen);
> +		if (ret)
> +			return ret;
> +	}
> +

[Severity: Critical]
Can re-zeroing [pstart, pstart + plen) here silently destroy valid user data
below i_size?

Suppose i_disksize is 1000 and the file is extended to 8192, setting
EXT4_STATE_DISKSIZE_GROW_PENDING while i_disksize stays 1000.  Userspace can
then write valid data into [1000, 4096) via pwrite() while PENDING is set
(before a transient bio error sets FAILED), or via MAP_SHARED mmap + msync()
after FAILED is set because ext4_iomap_page_mkwrite() does not check FAILED
and ext4_iomap_end_bio() keeps FAILED set on bio success.

Any later write, fallocate, or truncate-up calls
ext4_iomap_sync_zeroed_eof(), which zeroes [1000, 4096) and flushes it to
disk.  Similarly, downward ftruncate() to 2500 leaves FAILED set in
ext4_truncate_down() and ext4_block_zero_eof() rewinds from back to pstart
(1000), silently wiping valid user data in [1000, 2500) in both page cache
and on disk.

[ ... ]

> @@ -5129,10 +5180,17 @@ int ext4_block_zero_eof(struct inode *inode, loff=
_t from, loff_t end)
>  			err =3D ext4_jbd2_inode_add_write(handle, inode, from,
>  							length);
>  			ext4_journal_stop(handle);
> -		} else if (ext4_inode_buffered_iomap(inode))
> +		} else if (ext4_inode_buffered_iomap(inode) &&
> +			   (!failed || recover_failed))
>  			err =3D ext4_iomap_mark_disksize_pending(inode, from);
>  		if (err)
>  			return err;
> +		if (failed && recover_failed &&
> +		    ext4_inode_buffered_iomap(inode) &&
> +		    ext4_test_inode_state(inode,
> +					  EXT4_STATE_DISKSIZE_GROW_PENDING))
> +			ext4_clear_inode_state(inode,
> +					EXT4_STATE_DISKSIZE_GROW_FAILED);
>  	}

[Severity: High]
Can clearing EXT4_STATE_DISKSIZE_GROW_FAILED after
ext4_iomap_mark_disksize_pending() unlocks the dirty folio strand PENDING
and deadlock rsv_conversion_wq?

CPU0 (ext4_block_zero_eof)          CPU1 (writeback / bio completion)
ext4_iomap_mark_disksize_pending()
  set PENDING (FAILED still 1)
  folio_unlock(folio)
                                    submit & complete folio bio
                                    ext4_iomap_end_bio()
                                      test(FAILED) =3D=3D 1 -> skip clear
                                    folio now clean, PENDING still 1
clear FAILED  <-- PENDING=3D1, FAILED=3D0, no in-flight I/O

The same stranding occurs if CPU1 fails the bio or discards the folio:
ext4_iomap_fail_disksize_pending() sees fbit already set and returns without
clearing pbit.  Any later writeback ioend past the EOF block then sleeps
forever in ext4_iomap_wait_disksize_pending() on the single-threaded
rsv_conversion_wq, hanging extent conversion and fsync across the
filesystem.  Transitioning FAILED to PENDING atomically via cmpxchg while
holding the folio lock in ext4_iomap_mark_disksize_pending() avoids the
{PENDING=3D1, FAILED=3D1} window.

Separately, ext4_iomap_end_bio() calls ext4_iomap_clear_disksize_pending(),
which clears PENDING and FAILED in two steps without i_rwsem; a concurrent
EOF zeroing that sets PENDING and fails between those two steps can have its
new FAILED bit erased by the delayed clear.

[Severity: Medium]
What happens if concurrent writeback completes the re-zeroed folio after
iomap_zero_range() unlocks it and before ext4_iomap_mark_disksize_pending()
locks it?

CPU0 (ext4_block_zero_eof)          CPU1 (background writeback)
iomap_zero_range()
  zero & dirty folio, unlock
                                    submit & complete folio bio (status 0)
                                    ext4_iomap_end_bio()
                                      test(FAILED) =3D=3D 1 -> skip clear
                                    folio now clean
ext4_iomap_mark_disksize_pending()
  folio not dirty -> skip PENDING
test(PENDING) =3D=3D 0 -> keep FAILED
ext4_iomap_sync_zeroed_eof()
  return -EIO  <-- spurious error

Because ext4_iomap_end_bio() skips clearing FAILED while FAILED is set and
clearing FAILED here is gated on PENDING being set, the caller gets a
spurious -EIO even though the re-zeroed EOF folio was written back cleanly.

[ ... ]

> @@ -7093,7 +7157,10 @@ static int ext4_truncate_down(struct inode *inode,=
 loff_t oldsize,
>  	 * Truncate the zeroed EOF block invalidates the pending disksize
>  	 * update, so clear the disksize-grow-pending state.
>  	 */
> -	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
> +	if ((ext4_test_inode_state(inode,
> +				   EXT4_STATE_DISKSIZE_GROW_PENDING) ||
> +	     ext4_test_inode_state(inode,
> +				   EXT4_STATE_DISKSIZE_GROW_FAILED)) &&
>  	    (newsize <=3D EXT4_I(inode)->i_disksize))
>  		ext4_iomap_clear_disksize_pending(inode);

[Severity: Medium]
Can truncating down to an unaligned newsize above i_disksize while
EXT4_STATE_DISKSIZE_GROW_FAILED is set expose pre-truncate data on crash?

If block 0 fails writeback (i_disksize =3D 100, FAILED =3D 1) while block 1
converts to a written extent with non-zero data, ftruncate() to 5000 keeps
FAILED set for block 0 and calls ext4_truncate() ->
ext4_block_zero_eof(inode, 5000, LLONG_MAX).  In ext4_block_zero_eof(),
failed is true and recover_failed is false for block 1, so [5000, 8192) is
zeroed only in dirty page cache without pending tracking.

A subsequent extending O_DIRECT write at [8192, 12288) syncs only block 0,
which clears FAILED and advances i_disksize to 5000, and then advances
on-disk i_disksize to 12288 while [5000, 8192) on disk still contains
pre-truncate bytes.

[ ... ]

> @@ -7848,6 +7915,10 @@ int ext4_change_inode_journal_flag(struct inode *i=
node, int val)
>  		filemap_invalidate_unlock(inode->i_mapping);
>  		return err;
>  	}
> +	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
> +		filemap_invalidate_unlock(inode->i_mapping);
> +		return -EIO;
> +	}
>  	/* Before switch the inode journalling mode evict all the page cache. */
>  	truncate_pagecache(inode, 0);

[Severity: Medium]
Should this check also test EXT4_STATE_DISKSIZE_GROW_PENDING, matching
swap_inode_boot_loader() and the commit message?

If EXT4_STATE_DISKSIZE_GROW_PENDING is still set after
filemap_write_and_wait() returns 0, ext4_change_inode_journal_flag(inode, 1)
truncates pagecache and calls ext4_disable_buffered_iomap(inode).  Neither
iomap writeback nor ext4_evict_inode() will then clear PENDING, leaving
i_disksize growth blocked and triggering WARN_ON_ONCE in
ext4_destroy_inode().

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..274edd43a4d4c 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c
> @@ -605,6 +605,10 @@ static int ext4_iomap_wb_update_disksize(handle_t *h=
andle, struct inode *inode,
>  	 * i_data_sem.
>  	 */
>  	down_write(&ei->i_data_sem);
> +	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
> +		up_write(&ei->i_data_sem);
> +		return 0;
> +	}
>  	i_size =3D i_size_read(inode);

[Severity: High]
Does returning 0 here let ext4_iomap_finish_ioend() convert unwritten
extents past i_disksize while EXT4_STATE_DISKSIZE_GROW_FAILED is set?

When block 0 fails writeback (i_disksize =3D 100, FAILED =3D 1) and an unwr=
itten
extent at block 1 [4096, 8192) completes writeback,
ext4_iomap_wb_update_disksize() skips advancing i_disksize and returns 0.
ext4_iomap_finish_ioend() then falls through to
ext4_convert_unwritten_extents(), creating an initialized written extent
beyond on-disk i_disksize without orphan-list protection.

This violates ext4's on-disk invariant, causing e2fsck errors after a crash
and exposing stale non-zero data in [4096, 8192) if the inode is evicted or
reloaded at i_size =3D 100 and later extended via ftruncate().

[Severity: High]
Can a non-grow ioend past i_disksize race with FAILED-to-PENDING recovery
here and advance i_disksize before the re-zeroed EOF block is persisted?

CPU0 (rsv_conversion_wq)            CPU1 (ext4_iomap_sync_zeroed_eof)
ext4_iomap_wb_disksize_pending_wait()
  PENDING =3D=3D 0 -> return
ext4_journal_start()
                                    ext4_block_zero_eof()
                                      zero block 0 in page cache only
                                      set PENDING, clear FAILED
ext4_iomap_wb_update_disksize()
  test(FAILED) =3D=3D 0
  i_disksize =3D 8192  <-- unpersisted zeroed EOF block

For non-grow ioends, ext4_iomap_wb_update_disksize() does not check
EXT4_STATE_DISKSIZE_GROW_PENDING, so i_disksize advances to 8192 while
[1000, 4096) on disk still holds stale data.  Subsequent writeback of folio
0 then hits WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize)) and leaves PENDING
permanently set.  Checking both PENDING and FAILED atomically under
i_data_sem via a single READ_ONCE() prevents the race.

[Severity: High]
Can fsync() or fdatasync() silently return 0 while
EXT4_STATE_DISKSIZE_GROW_FAILED keeps on-disk i_disksize frozen behind
i_size?

After background writeback of block 0 fails and sets FAILED, a caller that
opens the file afterward (or calls fsync() a second time once f_wb_err is
consumed) runs ext4_sync_file() -> file_write_and_wait_range().  Even when
dirty pages beyond i_disksize write back cleanly,
ext4_iomap_wb_update_disksize() skips advancing i_disksize and returns 0,
and ext4_sync_file() never checks or retries
EXT4_STATE_DISKSIZE_GROW_FAILED.

ext4_fsync_journal() then commits with stale on-disk i_size =3D=3D i_disksi=
ze
and fsync() reports success, silently losing committed file extensions and
newly synced data beyond i_disksize on crash or remount.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224021330.5790=
2-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
