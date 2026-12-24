Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085013;
	b=0aEFAWEQDABr0SCUFNbtMRvMOpGZ+Ek+he8/DFa8LNrV4I8qo/qUmeRmYW3dbUe3QMuu
	 5rObxcDNZJkOUSUu57qEwhgjC/oshQZ+7i0mPUoGieGuiMpexWNtwJ/l8OuBEWLa95B7J
	 r4WFvcVOTTq1hgF2ja9pvDkzVmo2YlsELvSHs27Wf9kiC9M3E8Oh4GjVkXxWehrSjvHCP
	 bev9CX6fCK69S2SIDUe00QIvnUl9Nk0b5fMuESW/rz6imuUUHK/zQg64h11O+lJnrWbf4
	 HxO1hl8KWaM8OgVmd235yT3U6ZJu+JCnT59yVotOvauD47AdcTw4iHnepCDj+Z64I9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZVCaimoLy/2Zv++7ZH0yx/50ID42+8Va55RvyxpqEso=;
	b=P6ejOxHsPBdZb1Zc2VhsYEHrciUvwuzl30LfJwqhGcj/vbIwxa2tpvQ1N4fPmCMdYUdw
	 jvYzoy507GHmtqtQUCRwK45ofok85A8MwZzty26QuJtCGpHZ4dqHY43v2hnolLDQkAKaF
	 63SfhsYG3PeR3uZhAJYPQF697ZxtHz6F61WoOt3zg6bhmknC6jg0NxdB7uG0sAs4H1Oma
	 H/XULMz7xGX1qoGLTUA41GtSNXOOadxRV/fLQHmEULOsAuo5jocGt+OfK2T1t+RxNzjFU
	 BJWx6OSMNTGQXIVWMqY+8rONXqVkws8PMPNEbpNI2GMHofL+Ozv+T9Zy5T4prxEtN+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOjhTR6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022E3606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 04:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOjhTR6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9570E1F000D9;
	Thu, 24 Dec 2026 04:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798085012;
	bh=ZVCaimoLy/2Zv++7ZH0yx/50ID42+8Va55RvyxpqEso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oOjhTR6FtyS9Br2rfUH6IA5DqJsWgVqRGDdzjQZtKRJlnYSnsZNLfyG0HVwxCuKdf
	 fWK5+x5U6pYThLQgIni+wv/BfdTXtK/GgGfm7fN9n1enM0oQ+wUQEeaFQpGcd5RHC8
	 i1CARXErcszoevmSREhoyb5EQ7J2qhUHRgzJJSCzuHBxqyLRLlmHYwgbiOWey+2FYe
	 NZreL2xVgwICrYcIh8sLLHdAgpAFAXg9gGIRGioAc+hiEQg9mc2FpjciYkcElDUifQ
	 ZMPqT5xygcEMNSgNxOArFbGJ/C8q9VHE7EA2nobKDXWSMbDngydzysnufVotcwm2h4
	 +RcCmGgPMZIsA==
Message-ID: <sashiko-outbox-286839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] ext4: keep disksize grow blocked on failed zeroed
 EOF writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224034646.98522-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224034646.98522-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 04:03:32 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] ext4: ext4_alloc_file_blocks() zeroes EOF before recovering
  failed EOF block
- [High] ext4: ext4_sync_file() writes and journals on frozen or
  RO-remounting fs
- [High] ext4: self-deadlock on i_rwsem in ext4_sync_file() from DIO
  writes
- [High] ext4: ext4_iomap_recover_zeroed_eof() wipes valid user data
  above i_disksize
- [High] ext4: ext4_punch_hole() and ext4_truncate_down() bypass failed
  EOF recovery
- [High] ext4: ext4_iomap_recover_zeroed_eof() skips i_disksize update
  on holes
- [High] ext4: unwritten extent conversion past blocked i_disksize
  exposes stale data
- [Medium] ext4: direct I/O reads can bypass failed EOF guard and read
  stale tail bytes
- [Medium] ext4: ext4_dio_write_checks() can sleep under IOCB_NOWAIT
  during EOF recovery
- [Medium] ext4: missing inode_dio_wait() before
  ext4_iomap_recover_zeroed_eof()
- [Medium] ext4: lockless TOCTOU race in
  ext4_iomap_blocked_range_overlap()
- [Medium] ext4: ext4_iomap_recover_zeroed_eof() swallows
  ext4_iomap_finish_ioend() errors
- [Low] ext4: dead DISKSIZE_GROW_PENDING check in
  ext4_iomap_wb_update_disksize()
--

commit 32bac5c18d294a23a06668b7273c0e958b6aa95b
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow blocked on failed zeroed EOF writeback

This commit introduces EXT4_STATE_DISKSIZE_GROW_FAILED so that a failed
writeback or discard of a zeroed EOF block keeps i_disksize advancement
blocked instead of clearing the pending state.  Subsequent writes,
fallocate, truncate, and fsync paths re-zero and flush the failed block
to recover, while reads and direct I/O overlapping the failed block
return -EIO.

> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index dc2c181337a16..9f44c2ce57d58 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h

[ ... ]

> +static inline bool ext4_iomap_blocked_range_overlap(struct inode *inode,
> +						    loff_t offset, loff_t len)
> +{
> +	unsigned int blocksize =3D i_blocksize(inode);
> +	loff_t disksize, start, end;
> +
> +	if (!ext4_state_disksize_failed(inode) || len <=3D 0)
> +		return false;
> +	disksize =3D READ_ONCE(EXT4_I(inode)->i_disksize);
> +	start =3D round_down(disksize, blocksize);
> +	end =3D start + blocksize;
> +	if (offset >=3D end)
> +		return false;
> +	if (offset >=3D start)
> +		return true;
> +	return len > start - offset;
> +}

[Severity: Medium]
Can ext4_iomap_blocked_range_overlap() race with recovery completion and
return a spurious -EIO or VM_FAULT_SIGBUS on an unrelated healthy block?

Callers such as ext4_iomap_buffered_read_begin() and ext4_page_mkwrite() ->
ext4_iomap_buffered_do_write_begin() hold neither i_rwsem nor i_data_sem:

CPU0                              CPU1
ext4_page_mkwrite() (block 2)
  ext4_iomap_buffered_do_write_begin()
    ext4_state_disksize_failed()
      -> true (block 0 failed)
                                  ext4_iomap_end_bio()
                                    ext4_iomap_clear_disksize_pending()
                                  ext4_iomap_wb_update_disksize()
                                    i_disksize =3D 10000 (block 2)
    disksize =3D READ_ONCE(i_disksize)
      -> 10000 (block 2)
    returns true  <-- spurious -EIO / VM_FAULT_SIGBUS

On 32-bit architectures, lockless READ_ONCE() on 64-bit i_disksize can
also observe a torn value.  Taking i_data_sem for read and rechecking
EXT4_STATE_DISKSIZE_GROW_FAILED, as ext4_iomap_get_disksize_blocked_range()
does, would close both races.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c3..30fbea7c2fdcb 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -4684,6 +4684,13 @@ static int ext4_alloc_file_blocks(struct file *fil=
e, loff_t offset, loff_t len,
>  		if (ret)
>  			return ret;
>  	}
> +	if (ext4_state_disksize_failed(inode) &&
> +	    (new_size ||
> +	     ext4_iomap_blocked_range_overlap(inode, offset, len))) {
> +		ret =3D ext4_iomap_recover_zeroed_eof(inode);
> +		if (ret)
> +			return ret;
> +	}
> =20
>  retry:
>  	while (len_lblk) {

[Severity: High]
Can running ext4_iomap_recover_zeroed_eof() after ext4_block_zero_eof()
allow i_disksize to advance past a newly zeroed, unpersisted EOF block?

If EXT4_STATE_DISKSIZE_GROW_FAILED is set on block 0 while old_size is
unaligned in a later written block 1, an extending fallocate() calls
ext4_block_zero_eof(inode, old_size, LLONG_MAX) first.  Inside
ext4_iomap_mark_disksize_pending(), from >=3D round_up(i_disksize, blocksiz=
e)
skips setting EXT4_STATE_DISKSIZE_GROW_PENDING (and FAILED is still set).

ext4_iomap_recover_zeroed_eof() then flushes only block 0 and clears
FAILED, leaving block 1 dirty with neither flag set.  ext4_update_inode_siz=
e()
then raises i_disksize to new_size before block 1 is written back, exposing
stale post-EOF bytes on crash.  Recovering before ext4_block_zero_eof(), as
ext4_write_checks() and ext4_truncate_up() do, avoids this.

> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index cfb22d0d57289..bd1081c336e3a 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c
> @@ -78,6 +78,12 @@ static ssize_t ext4_dio_read_iter(struct kiocb *iocb, =
struct iov_iter *to)
>  		inode_lock_shared(inode);
>  	}
> =20
> +	if (ext4_iomap_blocked_range_overlap(inode, iocb->ki_pos,
> +					     iov_iter_count(to))) {
> +		inode_unlock_shared(inode);
> +		return -EIO;
> +	}
> +
>  	if (!ext4_should_use_dio(iocb, to)) {

[Severity: Medium]
Can an O_DIRECT read bypass this guard and DMA-read stale tail bytes if
the pending EOF writeback fails right after the check?

ext4_iomap_blocked_range_overlap() returns false while only
EXT4_STATE_DISKSIZE_GROW_PENDING is set:

CPU0                              CPU1
ext4_dio_read_iter(IOCB_NOWAIT)
  inode_lock_shared(inode)
  ext4_iomap_blocked_range_overlap()
    -> false (PENDING, not FAILED)
                                  ext4_iomap_end_bio() (bi_status !=3D 0)
                                    ext4_iomap_fail_disksize_pending()
                                  iomap_finish_ioends()
                                    clears PG_writeback on clean folio
  iomap_dio_read_simple()
    kiocb_write_and_wait()
      -> 0 (skips filemap_check_errors)
    ext4_iomap_begin()
      maps block 0  <-- DMA-reads stale tail bytes

A blocking O_DIRECT read can hit the same path if a concurrent reader
consumes the one-shot AS_EIO error first.  Rechecking
ext4_iomap_blocked_range_overlap() in ext4_iomap_begin() after
kiocb_write_and_wait() would close the window.

[ ... ]

> @@ -550,7 +568,7 @@ static ssize_t ext4_dio_write_checks(struct kiocb *io=
cb, struct iov_iter *from,
> =20
>  	/* Determine whether we need to upgrade to an exclusive lock. */
>  	if (*ilock_shared &&
> -	    (!IS_NOSEC(inode) || *extend || needs_zeroing)) {
> +	    (!IS_NOSEC(inode) || *extend || needs_zeroing || blocked)) {
>  		if (iocb->ki_flags & IOCB_NOWAIT) {
>  			ret =3D -EAGAIN;
>  			goto out;
> @@ -585,6 +603,12 @@ static ssize_t ext4_dio_write_checks(struct kiocb *i=
ocb, struct iov_iter *from,
>  		*dio_flags =3D IOMAP_DIO_FORCE_WAIT;
>  	}
> =20
> +	if (blocked) {
> +		ret =3D ext4_iomap_recover_zeroed_eof(inode);
> +		if (ret)
> +			goto out;
> +	}
> +
>  	ret =3D kiocb_modified(iocb);
>  	if (ret < 0)
>  		goto out;

[Severity: Medium]
Can ext4_dio_write_checks() sleep in ext4_iomap_recover_zeroed_eof() when
IOCB_NOWAIT is set?

In ext4_dio_write_iter(), an unlocked offset + count > i_size_read(inode)
check sets ilock_shared =3D false and takes inode_trylock(inode).  If anoth=
er
task extends the file and fails EOF writeback before inode_trylock(), this
path runs with *ilock_shared, *extend, and needs_zeroing all false while
blocked is true.  Both IOCB_NOWAIT guards are skipped, so recovery sleeps
in ext4_block_zero_range() and filemap_write_and_wait_range() instead of
returning -EAGAIN.

[Severity: Medium]
Should inode_dio_wait(inode) be called before ext4_iomap_recover_zeroed_eof=
()
here and in ext4_sync_file()?

When blocked is true and needs_zeroing is false, ext4_dio_write_checks()
does not drain in-flight DIO, and ext4_sync_file() never calls
inode_dio_wait().  If an async O_DIRECT overwrite to the same block is
still in flight from an earlier shared-lock submission, recovery's
full-block buffered writeback races with that DIO write BIO and can
silently overwrite the direct-I/O data with stale page-cache contents.

> diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
> index 2999c2cc8fcfa..632657744d407 100644
> --- a/fs/ext4/fsync.c
> +++ b/fs/ext4/fsync.c
> @@ -145,6 +145,17 @@ int ext4_sync_file(struct file *file, loff_t start, =
loff_t end, int datasync)
>  	ret =3D file_write_and_wait_range(file, start, end);
>  	if (ret)
>  		goto out;
> +	if (ext4_inode_buffered_iomap(inode) &&
> +	    ext4_state_disksize_failed(inode)) {
> +		inode_lock(inode);
> +		ret =3D ext4_iomap_recover_zeroed_eof(inode);
> +		inode_unlock(inode);
> +		if (ret)
> +			goto out;
> +		ret =3D file_write_and_wait_range(file, start, end);
> +		if (ret)
> +			goto out;
> +	}
> =20
>  	if (!EXT4_SB(inode->i_sb)->s_journal) {

[Severity: High]
Can ext4_sync_file() dirty page cache, submit write BIOs, and start JBD2
transactions on a frozen or read-only-remounting filesystem?

vfs_fsync_range() does not take sb_start_write() and permits fsync() on
frozen filesystems (even on an O_RDONLY descriptor).  Because a failed EOF
folio is clean, freeze_super() completes and sets SB_FREEZE_COMPLETE; a
later fsync() then calls ext4_iomap_recover_zeroed_eof(), dirtying the
folio and submitting writeback whose ioend starts a JBD2 transaction,
hitting WARN_ON(sb->s_writers.frozen =3D=3D SB_FREEZE_COMPLETE) in
ext4_journal_check_start() and corrupting frozen snapshots.

Without sb_start_write() exclusion, a concurrent RW-to-RO remount after
the sb_rdonly() check can similarly write to a read-only filesystem and
hit WARN_ON_ONCE(sb_rdonly(sb)).

[Severity: High]
Does taking inode_lock(inode) here self-deadlock when ext4_sync_file() is
called synchronously from an O_DIRECT | O_SYNC write?

ext4_dio_write_iter() holds inode->i_rwsem across iomap_dio_rw():

ext4_dio_write_iter()
  inode_lock_shared(inode) / inode_lock(inode)
  iomap_dio_rw()
    iomap_dio_complete()
      generic_write_sync()
        vfs_fsync_range()
          ext4_sync_file()
            inode_lock(inode)  <-- self-deadlock

If EXT4_STATE_DISKSIZE_GROW_FAILED is already set and a synchronous
O_DIRECT | O_SYNC overwrite neither extends the file nor overlaps the
failed block (so blocked is false in ext4_dio_write_checks()), or if
PENDING transitions to FAILED during iomap_dio_rw(), the task permanently
deadlocks on inode->i_rwsem.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..3515f6f136959 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> +int ext4_iomap_recover_zeroed_eof(struct inode *inode)
> +{
> +	loff_t pstart;
> +	unsigned int plen;
> +	bool did_zero =3D false, zero_written =3D false;
> +	struct ext4_map_blocks map;
> +	int ret;
> +
> +	if (!ext4_inode_buffered_iomap(inode) ||
> +	    !ext4_state_disksize_failed(inode))
> +		return 0;
> +	plen =3D ext4_iomap_get_disksize_blocked_range(inode, &pstart);
> +	if (!plen)
> +		return 0;
> +	if (WARN_ON_ONCE(!inode_is_locked(inode)))
> +		return -EINVAL;
> +
> +	ret =3D ext4_block_zero_range(inode, pstart, plen, &did_zero,
> +				    &zero_written);
> +	if (ret)
> +		return ret;

[Severity: High]
Can ext4_block_zero_range() here silently wipe valid user data written into
[i_disksize, round_up(i_disksize, blocksize))?

While EXT4_STATE_DISKSIZE_GROW_PENDING is active, buffered writes into that
tail are allowed without waiting.  For example, pwrite(fd, buf, 7, 2000) on
a 1000-byte file calls ext4_block_zero_eof() to set PENDING with i_disksize
at 1000, then copies valid user data to [2000, 2007).

If writeback of block 0 fails transiently, FAILED is set while the folio
still caches the valid user data.  A subsequent write, truncate, or fsync()
calls ext4_iomap_recover_zeroed_eof(), which zeroes the entire [1000, 4096)
range in page cache, persists the zeros, advances i_disksize, and returns 0.

> +	ret =3D filemap_write_and_wait_range(inode->i_mapping, pstart,
> +					   pstart + plen - 1);
> +	if (!ext4_state_disksize_failed(inode))
> +		return 0;
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does checking !ext4_state_disksize_failed(inode) before ret swallow errors
from ext4_iomap_finish_ioend()?

ext4_iomap_end_bio() clears EXT4_STATE_DISKSIZE_GROW_FAILED as soon as the
bio succeeds with bi_status =3D=3D 0, before ext4_iomap_finish_ioend() runs.
If ext4_journal_start(), ext4_iomap_wb_update_disksize(), or
ext4_convert_unwritten_extents() then fails, filemap_write_and_wait_range()
returns that error in ret, but returning 0 early discards it.

> +	map.m_lblk =3D pstart >> inode->i_blkbits;
> +	map.m_len =3D 1;
> +	ret =3D ext4_map_blocks(NULL, inode, &map, 0);
> +	if (ret < 0)
> +		return ret;
> +	if (ret =3D=3D 0 || (map.m_flags & EXT4_MAP_UNWRITTEN)) {
> +		ext4_iomap_clear_disksize_pending(inode);
> +		return 0;
> +	}
> +	return -EIO;
> +}

[Severity: High]
When the failed EOF block maps to a hole or clean unwritten extent, does
clearing the failed state without updating i_disksize leave on-disk
i_disksize stale?

A delalloc EOF block whose writeback fails is punched to a hole by
ext4_iomap_discard_folio() (and an unwritten EOF block stays unwritten on
bio failure) while later blocks are written back and i_size exceeds
i_disksize.  Recovery submits no I/O for the hole or unwritten block, so
ext4_iomap_wb_update_disksize() never runs and i_disksize stays at the old
value.

ext4_sync_file() then commits the journal and returns 0 with stale on-disk
i_disksize, so the file size reverts and synced data beyond the old
i_disksize is lost after crash or eviction.  A later ext4_truncate_up() on
an unaligned i_size in a subsequent written block also skips PENDING
tracking because oldsize >=3D round_up(i_disksize, blocksize), exposing sta=
le
tail bytes on crash.

[ ... ]

> @@ -5247,6 +5367,11 @@ int ext4_update_disksize_before_punch(struct inode=
 *inode, loff_t offset,
>  		size =3D offset + len;
>  	if (EXT4_I(inode)->i_disksize >=3D size)
>  		return 0;
> +	if (ext4_state_disksize_failed(inode)) {
> +		ret =3D ext4_iomap_recover_zeroed_eof(inode);
> +		if (ret)
> +			return ret;
> +	}
> =20
>  	handle =3D ext4_journal_start(inode, EXT4_HT_MISC, 1);

[ ... ]

> @@ -7071,6 +7202,13 @@ static int ext4_truncate_down(struct inode *inode,=
 loff_t oldsize,
>  	if (newsize =3D=3D oldsize)
>  		goto truncate;
> =20
> +	if (ext4_state_disksize_failed(inode) &&
> +	    newsize > READ_ONCE(EXT4_I(inode)->i_disksize)) {
> +		ret =3D ext4_iomap_recover_zeroed_eof(inode);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	/* Shrink. */

[Severity: High]
Can both ext4_punch_hole() and same-size ftruncate() bypass
ext4_iomap_recover_zeroed_eof() and expose stale tail bytes from an evicted
failed EOF block?

ext4_iomap_zero_begin() does not check ext4_iomap_blocked_range_overlap(),
and ext4_iomap_writeback_submit() tags any writeback of the blocked block
as EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO, clearing FAILED and advancing
i_disksize on completion.

For a partial-block FALLOC_FL_PUNCH_HOLE strictly below i_disksize (such as
[0, 500) when i_disksize is 1000), ext4_update_disksize_before_punch()
returns 0 early before recovery.  ext4_punch_hole() then calls
ext4_zero_partial_blocks(), reloading the evicted block with stale bytes in
[1000, 4096), zeroing only [0, 500), and writing it back, which clears
FAILED and advances i_disksize over the stale tail.

Similarly, when newsize =3D=3D oldsize > i_disksize, ext4_truncate_down() j=
umps
to truncate: before recovery, so ext4_truncate() -> ext4_block_zero_eof()
reloads the evicted block with stale bytes in [i_disksize, i_size), zeroes
only [i_size, block_end), and subsequent writeback clears FAILED and
advances i_disksize over the stale bytes.

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..e77fbf966ab52 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c
> @@ -605,6 +605,10 @@ static int ext4_iomap_wb_update_disksize(handle_t *h=
andle, struct inode *inode,
>  	 * i_data_sem.
>  	 */
>  	down_write(&ei->i_data_sem);
> +	if (ext4_state_disksize_grow_blocked(inode)) {
> +		up_write(&ei->i_data_sem);
> +		return 0;
> +	}
>  	i_size =3D i_size_read(inode);

[Severity: High]
Does returning 0 here while EXT4_STATE_DISKSIZE_GROW_FAILED is set allow
ext4_iomap_finish_ioend() to commit written extents past on-disk i_disksize?

When writeback of the zeroed EOF block fails and sets FAILED, writeback of
a newly allocated unwritten block past i_disksize can still succeed.
ext4_iomap_wb_update_disksize() skips updating i_disksize, and
ext4_iomap_finish_ioend() then calls ext4_convert_unwritten_extents(),
leaving an initialized written extent past on-disk i_size without orphan
tracking.

Once all folios are clean, normal inode eviction or a crash drops in-core
i_size and the in-memory FAILED bit.  Reloading the inode resets i_size to
the old i_disksize, so a later ftruncate() exposes the stale written extent
instead of zeroes (and e2fsck flags the initialized extent past EOF as
corruption).

[Severity: Low]
Doesn't this early return on ext4_state_disksize_grow_blocked(inode) make
the EXT4_STATE_DISKSIZE_GROW_PENDING check right below in
ext4_iomap_wb_update_disksize() dead code?

ext4_state_disksize_grow_blocked() already tests both
EXT4_STATE_DISKSIZE_GROW_PENDING and EXT4_STATE_DISKSIZE_GROW_FAILED under
i_data_sem, superseding the is_disksize_grow && ext4_test_inode_state()
fallback and its comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224034646.9852=
2-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
