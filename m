Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115041;
	b=pJZzUWZk/yJXZlJUCowVFV2xogiDtgn0DSDjhWd/w9+DZ8QLkWsMIOqRGtslAv50J9ws
	 xNyt1yEbQTKVlWWWhwOXnX3ykMfmv2dW5ktJ/B8PIx0dZQfxZijAxjuUEvJ9jLqKs+o9N
	 ZlxwX4qH8OCOa5F+aItZwtsmxZHrAYyfjfKAi/G3zWrNY+Ey2aCsfTVPQqPk6F1Z4ZXn7
	 xUjwk9eX1iBYHERoBQY9jGh8g0I1xaOmoMJ1zj2zDaFlap3BD0kMjh8yMqhnphGmcjlug
	 U+ZyuXgxBIon3FV87aQOtReTMi1CfEC92g+00zCGVOd/Otq1AtnYoCt1GiDQiZ6jLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8aybIaNaQIW9E9tA+/bzU8ZDjkMljF4/j5B2EoHtvQk=;
	b=i1QFQB+2zFKbMD4hYIPEerqPSUIRT25LZMIhBZdSKcrxKuYpYOQTQqK8FNfBK3FdA38Y
	 iXG2WKFdA2BNrBWpD7glDQyqmNwmTxrUejUptfp0AoxgsQXUofAqnVRtv0O+mXDWf6dUk
	 4UFOrBKB9YR6X3888L61HiBiGruY00V1gAkQ2Gkv/qwoS+8j2zjv5OtFq4t2h1T6C5rxC
	 yg/m1BsNE5n4JL3BtSURNMOFPDcdjxYt+zLju7q2IigQkRWPh87JRIb0uymX6zikIC0d1
	 vPvRK3UOfKQYeThkeE+EqnfWVSDVxwW6e2IZnA9zN3oHs+SV0KVVXv7zQbPVlQzpMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbB8+mC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7301B606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbB8+mC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27F111F000D9;
	Thu, 24 Dec 2026 12:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115041;
	bh=8aybIaNaQIW9E9tA+/bzU8ZDjkMljF4/j5B2EoHtvQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DbB8+mC6MVewWSQtuH+FeXWzu/NKJiYNmyjE1jm9NjotzNVcAJLcg90awcLsaWyC8
	 qejhSj9oryvbCVFJ6OSogHJeIqRm0sfN7HifcULa3vHUgb/Yv9rhMMRy437zepsdSI
	 fNiKbFl1kOcbHIZfIrX4JDAYgHW1Ohweor/lYMKCS4LmeRTaHbcMNrUNNY30O36K7/
	 36HYzdlPIARz9yi2JdumWYjUH7QISyTI+gh1YqhPGvduq668M0k8a2fiGZ8+o93QJR
	 uCiPr/O41MxwUQYBvqbjYG2te/z9iP41Fe43asn/aZ2lXDdG+9unZHytPN+QhtetXB
	 FA/HLGO5OAt6A==
Message-ID: <sashiko-outbox-287305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11] ext4: keep disksize grow blocked on failed zeroed
 EOF writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224115958.92752-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224115958.92752-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 12:24:00 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] ext4: multi-block folio writeback loses unwritten blocks after
  EOF failure
- [High] ext4: WB_SYNC_NONE deferral in ext4_iomap_do_writepages()
  stalls writeback
- [Medium] ext4: leaked s_disksize_failed_inodes entry on unaligned
  shrink
- [Medium] ext4: spurious -EIO in ext4_iomap_sync_zeroed_eof() racing
  with writeback
- [Medium] ext4: ext4_iomap_recover_zeroed_eof() clears mapping error
  flags
- [Medium] ext4: race in ext4_disksize_failed_record() leaks XArray
  entry and counter
- [Medium] ext4: writeback skips deferring folios while
  i_disksize_grow_io is active
- [Medium] ext4: WB_SYNC_ALL serializes EOF block I/O and workqueue wait
  before data
- [Medium] ext4: per-folio i_data_sem lock and O(N) WB_SYNC_ALL rescan
  in writepages
- [Medium] ext4: missing disksize-failed check in ext4_freeze() and
  ext4_put_super()
--

commit f6508ea2eefc684b108ad241802d7e4ea89d2794
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow blocked on failed zeroed EOF writeback

This commit introduces EXT4_STATE_DISKSIZE_GROW_FAILED and tracks failed
inodes in sbi->s_disksize_failed_inodes so i_disksize growth remains blocked
after a zeroed EOF block writeback failure until the block is recovered or
truncated.  It also adds synchronous recovery on mutating paths and rejects
read-only remounts while failed inodes exist.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..e370fdc03aa16 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> +int ext4_disksize_failed_record(struct inode *inode, gfp_t gfp)
> +{
> +	struct ext4_sb_info *sbi =3D EXT4_SB(inode->i_sb);
> +	XA_STATE(xas, &sbi->s_disksize_failed_inodes, inode->i_ino);
> +	void *old;
> +	int err =3D 0;
> +
> +	if (!ext4_inode_iomap_disksize_tracking(inode) ||
> +	    !ext4_state_disksize_grow_blocked(inode))
> +		return 0;
> +
> +	ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_FAILED_RECORDED);
> +	/*
> +	 * Order setting RECORDED before re-checking grow_blocked under
> +	 * xas_lock, paired with cmpxchg clearing PENDING|FAILED before
> +	 * reading RECORDED in ext4_disksize_failed_clear().
> +	 */
> +	smp_mb__after_atomic();
> +
> +	do {
> +		xas_lock(&xas);
> +		if (!ext4_state_disksize_grow_blocked(inode)) {
> +			old =3D xas_store(&xas, NULL);
> +			if (old)
> +				atomic_dec(&sbi->s_disksize_failed_count);
> +			ext4_clear_inode_state(inode,
> +					       EXT4_STATE_DISKSIZE_FAILED_RECORDED);
> +			xas_unlock(&xas);
> +			xas_destroy(&xas);
> +			return 0;
> +		}
> +		old =3D xas_store(&xas, xa_mk_value(1));
> +		err =3D xas_error(&xas);
> +		if (!err && !old)
> +			atomic_inc(&sbi->s_disksize_failed_count);
> +		xas_unlock(&xas);
> +	} while (xas_nomem(&xas, gfp));
> +
> +	if (err) {
> +		xas_reset(&xas);
> +		xas_lock(&xas);
> +		if (!xas_load(&xas))
> +			ext4_clear_inode_state(inode,
> +					       EXT4_STATE_DISKSIZE_FAILED_RECORDED);
> +		xas_unlock(&xas);
> +	}
> +	return err;
> +}

[Severity: Medium]
Can ext4_disksize_failed_record() store an entry in s_disksize_failed_inodes
and increment s_disksize_failed_count while leaving
EXT4_STATE_DISKSIZE_FAILED_RECORDED cleared?

EXT4_STATE_DISKSIZE_FAILED_RECORDED is set once before xas_lock() and never
re-set under the lock when xas_store() succeeds, and the check under
xas_lock() tests ext4_state_disksize_grow_blocked() (which is also true for
healthy EXT4_STATE_DISKSIZE_GROW_PENDING):

CPU0 (finish_ioend)               CPU1 (truncate_down)
ext4_disksize_failed_record()
  set RECORDED
  xas_nomem() sleeps
                                  clear FAILED (newsize =3D 0)
                                  ext4_mark_inode_dirty() fails
                                  err_restore_failed:
                                    ext4_disksize_failed_clear()
                                      clears RECORDED
                                  (later write arms PENDING)
  xas_lock()
  grow_blocked() is true
  xas_store(..., 1)               <-- stored with RECORDED clear
  atomic_inc(failed_count)

The same state is reached if two concurrent ext4_disksize_failed_record()
callers race and one hits -ENOMEM and clears RECORDED under xas_lock() befo=
re
the other performs xas_store().

Because ext4_disksize_failed_clear() returns early whenever RECORDED is 0,
the XArray entry and s_disksize_failed_count are permanently leaked for the
rest of the mount, rejecting mount -o remount,ro with -EIO and falsely
marking a reloaded or reused inode number as failed.  Re-setting RECORDED
under xas_lock() on a successful store and checking
ext4_state_disksize_failed() instead of ext4_state_disksize_grow_blocked()
should close both races.

[ ... ]

> +	if (wbc->sync_mode =3D=3D WB_SYNC_ALL) {
> +		if (wbc->range_cyclic || wbc->range_end >=3D block_end) {
> +			ret =3D ext4_iomap_wb_flush_pending_eof(inode,
> +							      block_start,
> +							      block_end);
> +			if (ret)
> +				return ret;
> +			/* Pair with smp_mb__after_atomic() in submit. */
> +			smp_rmb();
> +			if (atomic_read_acquire(&ei->i_disksize_grow_io) > 0)
> +				wait_var_event(&ei->i_disksize_grow_io,
> +					       !atomic_read_acquire(&ei->i_disksize_grow_io));
> +			if (ext4_state_disksize_failed(inode))
> +				return -EIO;
> +		}
> +		return 0;
> +	}

[Severity: Medium]
Does this introduce a latency regression on healthy WB_SYNC_ALL writeback
(such as fsync() or fdatasync()) whenever EXT4_STATE_DISKSIZE_GROW_PENDING =
is
set?

Previously, full-file syncs starting before block_end submitted the EOF blo=
ck
and subsequent dirty folios together in merged or concurrent bios in one
round-trip.  Now ext4_iomap_wb_submit_zeroed_eof() splits off the single EOF
block, waits for its storage completion in filemap_fdatawait_range(), and
waits on i_disksize_grow_io for rsv_conversion_wq metadata completion before
submitting any remaining dirty folios, roughly doubling data-write storage
latency on sync-heavy workloads after an unaligned EOF extension.

[ ... ]

> +		if (unlikely(ext4_test_inode_state(inode,
> +						   EXT4_STATE_DISKSIZE_GROW_PENDING))) {
> +			loff_t pstart;
> +			unsigned int plen;
> +
> +			plen =3D ext4_iomap_get_disksize_pending_range(inode,
> +								     &pstart);

[Severity: Medium]
Can background writeback submit dirty folios above i_disksize during the
window after ext4_iomap_end_bio() clears EXT4_STATE_DISKSIZE_GROW_PENDING
while ei->i_disksize_grow_io is still non-zero?

CPU0 (writeback)                  CPU1 (bio / rsv_conversion_wq)
                                  ext4_iomap_end_bio()
                                    clear PENDING (grow_io > 0)
ext4_iomap_wb_submit_zeroed_eof()
  PENDING is clear, returns 0
ext4_iomap_do_writepages()
  PENDING & FAILED clear
  iomap_writeback_folio(folio)    <-- submits higher folio, clears PG_dirty
                                  ext4_iomap_finish_ioend()
                                    metadata error -> sets FAILED
                                    dec grow_io

When the higher folio's ioend later runs ext4_iomap_finish_ioend(),
ext4_iomap_wb_check_disksize_blocked() sees FAILED and aborts with -EIO
without converting its unwritten extents while PG_dirty is already cleared.
Subsequent recovery writes only the EOF block and advances i_disksize past
those unconverted extents, causing silent data loss once the folio is evict=
ed
or after a crash.

> +			if (plen && folio_pos(folio) >=3D pstart + plen) {

[Severity: High]
Does this deferral check miss a multi-block folio that straddles the pending
EOF block?

With large folios or blocksize < PAGE_SIZE, a folio starting at 0 that spans
both the written EOF block [0, blocksize) and dirty delalloc blocks
[blocksize, folio_size) has folio_pos(folio) < pstart + plen, so both
ext4_iomap_do_writepages() and ext4_iomap_wb_flush_pending_eof() pass it to
iomap_writeback_folio().  iomap_writeback_folio() ignores wbc->range_end,
submits all dirty blocks in the folio, and clears all per-block dirty bits:

fs/iomap/buffered-io.c:iomap_writeback_folio() {
	...
	end_aligned =3D round_up(end_pos, i_blocksize(inode));
	while ((rlen =3D iomap_find_dirty_range(folio, &pos, end_aligned))) {
		error =3D iomap_writeback_range(wpc, folio, pos, rlen, end_pos,
				&bytes_submitted);
		if (error)
			break;
		pos +=3D rlen;
	}
	...
	iomap_clear_range_dirty(folio, 0, folio_size(folio));
}

Because block 0 is IOMAP_MAPPED and the higher blocks are allocated as
IOMAP_UNWRITTEN, iomap_add_to_ioend() splits them into separate ioends.  If
the EOF block ioend fails and sets EXT4_STATE_DISKSIZE_GROW_FAILED, the
sibling unwritten-extent ioend aborts with -EIO in ext4_iomap_finish_ioend()
while the folio is already clean; later recovery writes only block 0 and
advances i_disksize past the unconverted extents, causing silent data loss.

> +				folio_redirty_for_writepage(wbc, folio);
> +				if (!*deferred) {
> +					*defer_index =3D folio->index;
> +					*deferred =3D true;
> +				}
> +				if (wbc->sync_mode !=3D WB_SYNC_ALL) {
> +					saved_nr =3D wbc->nr_to_write;
> +					wbc->nr_to_write =3D 0;
> +					stop_none =3D true;
> +				}

[ ... ]

> +	if (stop_none)
> +		wbc->nr_to_write =3D saved_nr;

[Severity: High]
Does restoring wbc->nr_to_write =3D saved_nr after folio_redirty_for_writep=
age()
stall background WB_SYNC_NONE writeback?

When writeback queues the pending EOF folio (folio0) and then defers the ne=
xt
folio (folio1), folio_redirty_for_writepage() adds folio_nr_pages(folio1) to
wbc->pages_skipped.  Setting wbc->nr_to_write =3D 0 makes writeback_iter() =
exit
after subtracting folio_nr_pages(folio1), and restoring wbc->nr_to_write =3D
saved_nr undoes that subtraction while leaving wbc->pages_skipped increment=
ed.

In writeback_sb_inodes(), wrote =3D write_chunk - wbc.nr_to_write -
wbc.pages_skipped then evaluates to 0 whenever folio1 is at least as large =
as
folio0.  requeue_inode() moves the inode onto wb->b_dirty via
redirty_tail_locked() instead of wb->b_more_io, and wb_writeback() bails
immediately, stalling background writeback for up to dirty_writeback_interv=
al
after submitting only the single EOF folio (and causing single-shot
WB_SYNC_NONE callers like filemap_flush() to return 0 without flushing the
rest of the file).

[ ... ]

> +	if (unlikely(flush_pending && deferred && !ret &&
> +		     wbc->sync_mode =3D=3D WB_SYNC_ALL)) {
> +		if (!wbc->range_cyclic) {
> +			loff_t next_start =3D (loff_t)defer_index << PAGE_SHIFT;
> +
> +			if (next_start > wbc->range_start)
> +				wbc->range_start =3D next_start;
> +		}
> +		cond_resched();
> +		goto retry;
> +	}

[Severity: Medium]
Does ext4_iomap_do_writepages() introduce per-folio i_data_sem contention a=
nd
an O(N) WB_SYNC_ALL rescan while EXT4_STATE_DISKSIZE_GROW_PENDING is set?

While EXT4_STATE_DISKSIZE_GROW_PENDING is set on a large file, cyclic
WB_SYNC_NONE writeback walking earlier dirty folios calls
ext4_iomap_get_disksize_pending_range() on every folio, acquiring and
releasing down_read(&ei->i_data_sem) per folio and contending with
down_write(&ei->i_data_sem) callers.

In addition, if EXT4_STATE_DISKSIZE_GROW_PENDING is armed after
ext4_iomap_wb_submit_zeroed_eof() returns 0 during a WB_SYNC_ALL pass,
writeback_iter() does not stop early under WB_SYNC_ALL, so every remaining
tagged folio beyond pstart + plen is locked, write-protected via
folio_mkclean(), and redirtied before jumping to retry and scanning the
entire deferred range a second time.

[ ... ]

> +	/*
> +	 * Wait for any prior writeback and in-flight DISKSIZE_GROW_IO
> +	 * completion on the failed block before inspecting on-disk state.
> +	 */
> +	filemap_fdatawait_range(inode->i_mapping, block_start, block_end - 1);

[Severity: Medium]
Does discarding the return value of filemap_fdatawait_range() silently clear
AS_EIO and AS_ENOSPC across the entire mapping?

filemap_fdatawait_range() calls filemap_check_errors(mapping), which clears
mapping error flags regardless of the byte range.  Callers such as
ext4_collapse_range() invoke ext4_iomap_sync_zeroed_eof() ->
ext4_iomap_recover_zeroed_eof() immediately before
filemap_write_and_wait_range() and truncate_pagecache(), so an unreported
writeback error on another folio of the same inode would be swallowed inste=
ad
of aborting the operation.  Using filemap_fdatawait_range_keep_errors() here
would avoid clearing those errors.

[ ... ]

> +		ret =3D filemap_fdatawrite_range(inode->i_mapping,
> +					       block_start, block_end - 1);
> +		err =3D filemap_fdatawait_range(inode->i_mapping,
> +					      block_start, block_end - 1);
> +		if (!ret)
> +			ret =3D err;
> +		if (ret)
> +			return ret;
> +
> +		if (ext4_test_inode_state(inode,
> +					  EXT4_STATE_DISKSIZE_GROW_PENDING))
> +			return -EIO;

[Severity: Medium]
Can ext4_iomap_sync_zeroed_eof() return a spurious -EIO when racing with
concurrent writeback?

Callers of ext4_iomap_sync_zeroed_eof() hold i_rwsem, but background
writeback and sync/fsync do not:

CPU0 (ext4_iomap_sync_zeroed_eof) CPU1 (background writeback)
                                  folio_prepare_writeback()
                                    folio_clear_dirty_for_io()
filemap_fdatawrite_range()
  range_end < block_end
  no dirty tag -> returns 0
filemap_fdatawait_range()
  no writeback tag -> returns 0
PENDING still set -> -EIO         <-- spurious -EIO
                                  iomap_writeback_folio()
                                    folio_start_writeback()

Because range_end is block_end - 1, ext4_iomap_wb_submit_zeroed_eof() skips
ext4_iomap_wb_flush_pending_eof(), so healthy operations like extending
direct I/O writes or fallocate() fail with -EIO.  Locking the folio to
serialize and retry, as ext4_iomap_wb_flush_pending_eof() does, would close
this window.

[ ... ]

>  	down_write(&EXT4_I(inode)->i_data_sem);
>  	/*
>  	 * Truncate the zeroed EOF block invalidates the pending disksize
>  	 * update, so clear the disksize-grow-pending state.
>  	 */
> -	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
> +	if (ext4_state_disksize_grow_blocked(inode) &&
>  	    (newsize <=3D EXT4_I(inode)->i_disksize))
>  		ext4_iomap_clear_disksize_pending(inode);
> =20
>  	i_size_write(inode, newsize);
>  	__ext4_set_i_disksize(inode, newsize);
>  	up_write(&EXT4_I(inode)->i_data_sem);

[ ... ]

>  	truncate_pagecache(inode, newsize);
> -	return ext4_truncate(inode);
> +	ret =3D __ext4_truncate(inode, eof_zero_err, &eof_zero_done);
> +	if (ret) {
> +		if (newsize !=3D oldsize && !eof_zero_done)
> +			goto err_restore_failed;
> +		ext4_disksize_failed_clear(inode);
> +		return ret;
> +	}
> +	ext4_disksize_failed_clear(inode);
> +	return 0;

[Severity: Medium]
Does shrinking a failed inode to a block-unaligned newsize <=3D i_disksize =
leak
its entry in s_disksize_failed_inodes and s_disksize_failed_count?

ext4_truncate_down() clears EXT4_STATE_DISKSIZE_GROW_FAILED without calling
ext4_disksize_failed_clear(), then calls __ext4_truncate().  Because newsize
is unaligned, __ext4_truncate() -> ext4_block_zero_eof() arms
EXT4_STATE_DISKSIZE_GROW_PENDING before returning.  The subsequent
ext4_disksize_failed_clear() then sees ext4_state_disksize_grow_blocked() is
true and skips erasing the XArray entry and decrementing
s_disksize_failed_count, and ext4_iomap_finish_ioend() never clears it when
the healthy writeback completes.  While the healthy inode stays cached,
mount -o remount,ro in __ext4_remount() fails indefinitely with -EIO.

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..c2c0600840557 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c

[ ... ]

> @@ -6829,6 +6853,12 @@ static int __ext4_remount(struct fs_context *fc, s=
truct super_block *sb)
>  			err =3D sync_filesystem(sb);
>  			if (err < 0)
>  				goto restore_opts;
> +			if (ext4_has_disksize_failed_inodes(sb)) {
> +				ext4_msg(sb, KERN_ERR,
> +					 "can't remount read-only with failed zeroed EOF writeback");
> +				err =3D -EIO;
> +				goto restore_opts;
> +			}
>  			err =3D dquot_suspend(sb, -1);

[Severity: Medium]
Should ext4_freeze() and ext4_put_super() also check
ext4_has_disksize_failed_inodes(sb)?

Because sync_filesystem(sb) ignores per-inode -EIO from
__ext4_iomap_writepages(), both FIFREEZE (freeze_super() -> ext4_freeze())
and clean unmount (generic_shutdown_super() -> ext4_put_super()) succeed,
clear needs_recovery, commit a clean superblock, and drop the in-memory
s_disksize_failed_inodes tracking while dirty folios remain unflushed and
unzeroed pre-truncate EOF tail bytes remain on disk.  After mounting the
snapshot or remounting, a sparse extending O_DIRECT write above an unaligned
i_size advances i_disksize without zeroing the old EOF tail block and expos=
es
stale on-disk data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224115958.9275=
2-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
