Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094244;
	b=wp+f/axwUtHhpPZQJSpDVOXg+JnU2E6givgi5vjxqDWiTUike+fofndBy8AHSI1gip0u
	 +60dYzJW+wLALVwLWyCBs2QzAcl4kznslyICCEahrlAX4+nBzr5hQRfn/DY8LU/DU96dm
	 WTukc1KJ0VflhR0DgPXZjbW4BczcRe6SMdLbDszl9RjvoA/h9kZZPqxdTTtYbjlWmHhmf
	 rTV8VJcJ3y8sSH4Vhbji82y2fs1//+zyXcJA2Xinwuq24q20smwpjvmZRls/Hd/rf108u
	 wTmBamdonXfUJvPI/3mT659fpuvHLQ4Wlt+0xs8JJRhiWo3Mt4aTvJT97OdwdtP2lzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094244;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gNjsTjzK0pGmIKswrAyljnvwC5NEMqBGeop1L21rmWY=;
	b=IX8JIE0yZmM/Mv/P30VGKZM2i3TgXAOGUCvf2ocmr7cQZxK1yV18rbBAQr489J2sR7Ep
	 7hKt84/Y7oMB/t2vr2LCMIlBfxf9pbjHRM8RYiUnAbNZr7Opcyb11aaRtX6Vdn+HMmceG
	 MXGiwqCeA/7JM2uHtWDMbTycj7MscDg5QQZ2xMTAVab2kwUK0crjygPk4+dqhTTf7Aau2
	 IBo2HooDskVz15vo1JcE2gSlBlazVjV06AOiq/t9/MNLB2KVly4U4ftBtSKx/TKtnjuNo
	 5i2eM9Kqyqr9b2yWYhNBfkCcCfKWsIdkol0NAvwNErghWUYzMEnNui4vcaMspUJVypQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5GfiXx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FC4606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 06:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5GfiXx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8773B1F000D9;
	Thu, 24 Dec 2026 06:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094243;
	bh=gNjsTjzK0pGmIKswrAyljnvwC5NEMqBGeop1L21rmWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m5GfiXx2JeYqmstZXhaZb1RKk5PlNccelE1rzJL92uGDHIc37zDFSpME1z8uUX0cj
	 1AQ9DdcF9zt+a+Wv3SkIVw3GFiI47R7mBFmkwS4mdoFWdCQbeZX2c2k39dRiaX8mHQ
	 C0RJYEnSocyfmBo6SBpa35RvJqPc5WzA7J8IF3+gvgd9bw3M08vA1A8ddTgXphTiFR
	 MF2JXj9lxYgW3xDZBG1GtuJZFnXtlGyOmow0cxhZ0GKzuFUzcaYFOKLwQoQki1m5cU
	 ilCvzIpjLV0msxndxxCn+cr8gfXPvk+UalquOXD9UtO5kV5cRfapjAypqm2dDLtWrZ
	 z5e0ItzU+cDSg==
Message-ID: <sashiko-outbox-286942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ext4: keep disksize grow blocked on failed zeroed
 EOF writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224060757.87826-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224060757.87826-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 06:37:23 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] ext4: ext4_sync_file() flushes dirty pages before FAILED
  recovery
- [High] ext4: AB-BA deadlock between recovery and ioend worker on
  multi-block folios
- [Medium] ext4: trylocks in ext4_sync_file() cause spurious EIO on
  contention or freeze
- [Medium] ext4: ext4_truncate_down() clears FAILED state before
  ext4_truncate()
- [Medium] ext4: i_disksize advances while FAILED stays set across
  ext4_journal_stop()
- [Medium] ext4: split i_data_sem rollback and FAILED re-arm race in
  ioend finish
- [Medium] ext4: hold exclusive i_data_sem across
  ext4_mark_inode_dirty() on ioend
- [Medium] ext4: redundant i_data_sem locks in ext4_iomap_finish_ioend()
- [Medium] ext4: per-DIO i_data_sem lock during healthy PENDING state
- [Medium] ext4: live inode eviction drops
  EXT4_STATE_DISKSIZE_GROW_FAILED
- [Low] ext4: unnecessary inode_dio_wait() in ext4_setattr() during
  PENDING
--

commit 670c5e0029c545aa1ed860c38b9fbc71941c3bbf
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow blocked on failed zeroed EOF writeback

This commit adds EXT4_STATE_DISKSIZE_GROW_FAILED to keep i_disksize growth
and extent conversion blocked after a zeroed EOF block writeback fails, and
adds recovery paths across read, write, truncate, fallocate, and fsync.

> diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
> index 2999c2cc8fcfa..20f36f6c09427 100644
> --- a/fs/ext4/fsync.c
> +++ b/fs/ext4/fsync.c
> @@ -145,6 +146,40 @@ int ext4_sync_file(struct file *file, loff_t start, =
loff_t end, int datasync)
>  	ret =3D file_write_and_wait_range(file, start, end);
>  	if (ret)
>  		goto out;
> +	if (ext4_inode_buffered_iomap(inode) &&
> +	    ext4_state_disksize_failed(inode)) {

[Severity: High]
Can running file_write_and_wait_range() before recovering
EXT4_STATE_DISKSIZE_GROW_FAILED cause silent data loss on a retried fsync()?

If a block above i_disksize is dirty while EXT4_STATE_DISKSIZE_GROW_FAILED
is set (for example from the original extending write or a later mmap
write), the first file_write_and_wait_range() flushes it while the inode is
still blocked.  ext4_iomap_finish_ioend() fails the ioend with -EIO and
skips ext4_convert_unwritten_extents(), leaving the folio clean while its
extent stays unwritten on disk, and file_write_and_wait_range() advances
f_wb_err and returns -EIO before recovery runs.

A retried fsync() then sees no dirty pages and no pending error, recovers
the failed EOF block, advances on-disk i_disksize past the unconverted
block, and returns 0.  After page-cache eviction or reboot, that block
reads back as zeroes.  Should recovery run before the initial
file_write_and_wait_range()?

> +		if (!file->f_path.mnt ||
> +		    !sb_start_write_trylock(inode->i_sb)) {
> +			ret =3D -EIO;
> +			goto out;
> +		}
> +		if (mnt_get_write_access(file->f_path.mnt)) {
> +			sb_end_write(inode->i_sb);
> +			ret =3D -EIO;
> +			goto out;
> +		}
> +		if (ext4_emergency_state(inode->i_sb) ||
> +		    sb_rdonly(inode->i_sb) || !inode_trylock(inode)) {
> +			mnt_put_write_access(file->f_path.mnt);
> +			sb_end_write(inode->i_sb);
> +			ret =3D -EIO;
> +			goto out;
> +		}

[Severity: Medium]
Will these non-blocking trylocks return spurious -EIO to userspace on
normal contention?

If two threads call fsync() on the same inode after storage recovers, or if
a concurrent O_DIRECT read holds shared i_rwsem or the filesystem is
briefly frozen via FIFREEZE, sb_start_write_trylock() or inode_trylock()
fails and ext4_sync_file() immediately reports -EIO on a healthy
filesystem.

Calling generic_write_sync() after releasing i_rwsem in
ext4_dio_write_iter() (using IOMAP_DIO_NOSYNC, as
ext4_buffered_write_iter() does) would avoid the self-deadlock without
needing trylocks here.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..b05f426a3935d 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> +static int ext4_iomap_check_dio_blocked(struct inode *inode, loff_t offs=
et,
> +					loff_t length, unsigned int flags)
> +{

[ ... ]

> +	if (!ext4_inode_buffered_iomap(inode) || length <=3D 0 ||
> +	    !ext4_state_disksize_grow_blocked(inode))
> +		return 0;
> +
> +	if (flags & IOMAP_NOWAIT) {
> +		if (!down_read_trylock(&EXT4_I(inode)->i_data_sem))
> +			return -EAGAIN;
> +	} else {
> +		down_read(&EXT4_I(inode)->i_data_sem);
> +	}

[Severity: Medium]
Does calling ext4_iomap_check_dio_blocked() from ext4_iomap_begin() defeat
the extent status tree fast path for non-extending direct I/O while
EXT4_STATE_DISKSIZE_GROW_PENDING is set?

Cached DIO reads and overwrites normally resolve in ext4_map_blocks() via
ext4_es_lookup_extent() without touching i_data_sem.  Because
ext4_state_disksize_grow_blocked() is true during healthy pending
writeback, every DIO mapping to any offset now takes i_data_sem, adding
cacheline contention and causing spurious -EAGAIN for IOCB_NOWAIT DIO on
unrelated blocks whenever a writer holds i_data_sem.

[ ... ]

> +static int ext4_iomap_clear_failed_and_update_disksize(struct inode *ino=
de)
> +{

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
> +			ret =3D ext4_mark_inode_dirty(handle, inode);
> +			if (ret) {
> +				WRITE_ONCE(ei->i_disksize, old_disksize);
> +				updated =3D false;
> +			}
> +		}
> +	}
> +	up_write(&ei->i_data_sem);
> +
> +	if (ret)
> +		EXT4_ERROR_INODE_ERR(inode, -ret, "Failed to mark inode dirty");
> +	err =3D ext4_journal_stop(handle);
> +	if (!ret)
> +		ret =3D err;

[Severity: Medium]
Can publishing new_disksize while leaving EXT4_STATE_DISKSIZE_GROW_FAILED
set across ext4_journal_stop() race with concurrent reads, page faults, and
ioend workers?

CPU0 (recovery)                    CPU1 (read / page_mkwrite)
ext4_iomap_clear_failed_and_update_disksize()
  down_write(&ei->i_data_sem)
  ei->i_disksize =3D new_disksize    /* unaligned, in healthy block 2 */
  up_write(&ei->i_data_sem)
  ext4_journal_stop(handle)        /* sleeps, failed bit still set */
                                   ext4_iomap_buffered_read_begin()
                                     ext4_iomap_get_disksize_failed_range()
                                       down_read(&ei->i_data_sem)
                                       /* sees failed bit + new_disksize */
                                       returns -EIO  <-- spurious error

Because ext4_iomap_get_disksize_failed_range() derives the failed block
from ei->i_disksize, a concurrent buffered read or ext4_page_mkwrite()
(neither holds i_rwsem) on the unrelated block containing new_disksize
fails spuriously with -EIO or VM_FAULT_SIGBUS during ext4_journal_stop().

In the same window before an ext4_journal_stop() failure rolls ei->i_disksi=
ze
back to old_disksize, a concurrent ext4_iomap_finish_ioend() can also see
end <=3D ei->i_disksize and convert unwritten extents past old_disksize.

[ ... ]

> +	filemap_fdatawait_range(inode->i_mapping, block_start, block_end - 1);
> +
> +	if (!ext4_iomap_start_disksize_recovery(inode))
> +		return ext4_state_disksize_failed(inode) ? -EIO : 0;
> +
> +	/*
> +	 * If the failed block is still cached and uptodate, dirty only
> +	 * that block without re-zeroing [i_disksize, block_end), so valid
> +	 * user data written above i_disksize while PENDING was active is
> +	 * preserved.  If the folio was evicted, reload and zero the stale
> +	 * [pstart, block_end) tail.
> +	 */
> +	ret =3D iomap_file_unshare(inode, block_start, blocksize,
> +				 ext4_iomap_recover_unshare_next,
> +				 &ext4_iomap_recover_write_ops);

[Severity: High]
Can arming EXT4_STATE_DISKSIZE_GROW_PENDING before locking the EOF folio
cause an ABBA deadlock on multi-block folios (such as large folios or
blocksize < PAGE_SIZE)?

Suppose folio 0 covers blocks 0 and 1, i_disksize is inside clean block 0
in the failed state, and sibling block 1 in folio 0 is dirty:

CPU0 (recovery)                      CPU1 (writeback / ioend)
ext4_iomap_recover_zeroed_eof()
  ext4_iomap_start_disksize_recovery()
    /* sets pending bit */
                                     ext4_iomap_writepages()
                                       lock folio 0, set PG_writeback
                                       submit block 1 only, unlock folio 0
                                     ... (bio completes on rsv_conversion_w=
q)
                                     ext4_iomap_finish_ioend()
                                       ext4_iomap_wb_disksize_pending_wait()
                                         ext4_iomap_wait_disksize_pending()
                                           <-- blocks before clearing
                                               PG_writeback on folio 0
  iomap_file_unshare()
    ext4_iomap_recover_get_folio()
      lock folio 0
      folio_wait_writeback(folio)  <-- hangs forever

Because block 1 does not cover block 0, its ioend is not tagged
EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO, so the ioend worker blocks
uninterruptibly waiting for EXT4_STATE_DISKSIZE_GROW_PENDING before
iomap_finish_ioends() can clear PG_writeback on folio 0.  CPU0 holds
exclusive i_rwsem and folio 0's lock while waiting for PG_writeback, so
neither side can ever wake the other.

[ ... ]

>  	/* Do not change i_size. */
> -	if (newsize =3D=3D oldsize)
> +	if (newsize =3D=3D oldsize) {
> +		if (ext4_state_disksize_failed(inode)) {
> +			down_write(&EXT4_I(inode)->i_data_sem);
> +			if (ext4_state_disksize_failed(inode) &&
> +			    newsize <=3D EXT4_I(inode)->i_disksize)
> +				ext4_iomap_clear_disksize_pending(inode);
> +			up_write(&EXT4_I(inode)->i_data_sem);
> +		}
>  		goto truncate;
> +	}
> =20
>  	/* Shrink. */
>  	handle =3D ext4_journal_start(inode, EXT4_HT_INODE, 3);
> @@ -7093,7 +7604,7 @@ static int ext4_truncate_down(struct inode *inode, =
loff_t oldsize,
>  	 * Truncate the zeroed EOF block invalidates the pending disksize
>  	 * update, so clear the disksize-grow-pending state.
>  	 */
> -	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
> +	if (ext4_state_disksize_grow_blocked(inode) &&
>  	    (newsize <=3D EXT4_I(inode)->i_disksize))
>  		ext4_iomap_clear_disksize_pending(inode);

[Severity: Medium]
What happens if ext4_mark_inode_dirty() or ext4_truncate() fails after
EXT4_STATE_DISKSIZE_GROW_FAILED is cleared here?

For an unaligned newsize <=3D i_disksize, both the newsize =3D=3D oldsize p=
ath
and the shrink path clear EXT4_STATE_DISKSIZE_GROW_FAILED to idle before
ext4_mark_inode_dirty() and ext4_truncate() -> ext4_block_zero_eof() run.
If either fails (for example -EIO reading an evicted failed EOF block back
from disk), ext4_truncate_down() returns without restoring
EXT4_STATE_DISKSIZE_GROW_FAILED.

On an errors=3Dcontinue mount, the inode stays in the idle state with stale
unzeroed tail bytes still on disk, so a subsequent extending O_DIRECT write
can advance i_disksize and expose them.

> @@ -7250,9 +7761,12 @@ int ext4_setattr(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
>  				if (error)
>  					goto err_out;
>  			}
> +		}
> +		if (shrink || ext4_state_disksize_grow_blocked(inode)) {
>  			/*
> -			 * Blocks are going to be removed from the inode. Wait
> -			 * for dio in flight.
> +			 * Blocks are going to be removed from the inode, or
> +			 * a blocked zeroed EOF block may need recovery. Wait
> +			 * for dio in flight before taking invalidate_lock.
>  			 */
>  			inode_dio_wait(inode);
>  		}

[Severity: Low]
Does ext4_setattr() need to call inode_dio_wait() when only
EXT4_STATE_DISKSIZE_GROW_PENDING is set?

ext4_truncate_up() and ext4_truncate_down() only call
ext4_iomap_recover_zeroed_eof() when EXT4_STATE_DISKSIZE_GROW_FAILED is
set.  Checking ext4_state_disksize_grow_blocked() here stalls extending and
same-size ftruncate() for all unrelated in-flight async DIO during healthy
pending writeback, contrary to the commit message's note that truncate
stays async.

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..7474067c57669 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c

[ ... ]

> -	up_write(&ei->i_data_sem);
>  	ret =3D ext4_mark_inode_dirty(handle, inode);
> +	if (ret && *new_disksize > *old_disksize) {
> +		WRITE_ONCE(ei->i_disksize, *old_disksize);
> +		*new_disksize =3D *old_disksize;
> +	}
> +	up_write(&ei->i_data_sem);

[Severity: Medium]
Does holding exclusive i_data_sem across ext4_mark_inode_dirty() hurt
scalability on extending buffered writes?

Previously up_write(&ei->i_data_sem) ran before ext4_mark_inode_dirty().
Now every extending writeback ioend, even in the normal idle state, holds
exclusive i_data_sem across __ext4_mark_inode_dirty() ->
ext4_reserve_inode_write(), which can block on synchronous inode-table disk
reads and JBD2 write-access waits while stalling concurrent
ext4_map_blocks() and ext4_da_map_blocks() callers.

Since ext4_iomap_finish_ioend() already rolls back i_disksize by
reacquiring i_data_sem on ext4_journal_stop() failure, could i_data_sem be
released before ext4_mark_inode_dirty() and reacquired only on error?

[ ... ]

> -	if (!(ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
> -	    end <=3D READ_ONCE(EXT4_I(inode)->i_disksize) && !is_disksize_grow)
> -		goto out;
> +	if (!(ioend->io_flags & IOMAP_IOEND_UNWRITTEN) && !is_disksize_grow) {
> +		bool within_disksize;
> +
> +		if (!ext4_state_disksize_grow_blocked(inode) &&
> +		    end <=3D READ_ONCE(EXT4_I(inode)->i_disksize))
> +			goto out;
> +		down_read(&EXT4_I(inode)->i_data_sem);
> +		within_disksize =3D end <=3D EXT4_I(inode)->i_disksize;
> +		up_read(&EXT4_I(inode)->i_data_sem);
> +		if (within_disksize)
> +			goto out;
> +	}
> =20
>  	/* Wait for disksize-pending zeroed data to be written out. */
>  	ext4_iomap_wb_disksize_pending_wait(inode, pos, size);
> =20
> +	if (unlikely(ext4_state_disksize_grow_blocked(inode) &&
> +		     ext4_iomap_ioend_past_disksize(inode, end))) {
> +		ret =3D -EIO;
> +		goto out;
> +	}
> +
>  	/*
>  	 * We may need to convert one extent, update the i_disksize and
>  	 * dirty the inode.
>  	 */
> @@ -689,9 +722,12 @@ static void ext4_iomap_finish_ioend(struct iomap_ioe=
nd *ioend)
>  	}
> =20
>  	/* Update on-disk size after I/O is completed. */
> -	if (end > READ_ONCE(EXT4_I(inode)->i_disksize) || is_disksize_grow) {
> +	if (end > READ_ONCE(EXT4_I(inode)->i_disksize) || is_disksize_grow ||
> +	    ext4_state_disksize_grow_blocked(inode)) {
>  		ret =3D ext4_iomap_wb_update_disksize(handle, inode, end,
> -						    is_disksize_grow);
> +						    is_disksize_grow,
> +						    &old_disksize,
> +						    &new_disksize);

[Severity: Medium]
Can these repeated i_data_sem acquisitions per ioend be avoided?

For every unwritten overwrite ioend with end <=3D i_disksize while healthy
EXT4_STATE_DISKSIZE_GROW_PENDING is set, ext4_iomap_finish_ioend() now
takes i_data_sem three times: once in ext4_iomap_wb_disksize_pending_wait()
(now that the lockless early return was removed), once in
ext4_iomap_ioend_past_disksize(), and once exclusively in
ext4_iomap_wb_update_disksize() only to see end <=3D ei->i_disksize and
return 0.

In addition, every non-unwritten extending ioend now falls through to a
redundant down_read/up_read of i_data_sem in the first block even when the
inode is idle.

[ ... ]

>  out_journal:
>  	err =3D ext4_journal_stop(handle);
> +	if (err < 0 && new_disksize > old_disksize) {
> +		down_write(&EXT4_I(inode)->i_data_sem);
> +		if (EXT4_I(inode)->i_disksize =3D=3D new_disksize &&
> +		    !ext4_state_disksize_grow_blocked(inode))
> +			WRITE_ONCE(EXT4_I(inode)->i_disksize, old_disksize);
> +		up_write(&EXT4_I(inode)->i_data_sem);
> +	}
>  	if (!ret)
>  		ret =3D err;
>  out_err:
> @@ -711,6 +754,27 @@ static void ext4_iomap_finish_ioend(struct iomap_ioe=
nd *ioend)
>  			 inode->i_ino, ret);
>  	}
>  out:
> +	/*
> +	 * ext4_iomap_end_bio() cleared PENDING/FAILED on a successful data
> +	 * bio to avoid workqueue deadlocks.  If metadata completion then
> +	 * failed while i_disksize remained unaligned inside this ioend's
> +	 * block, re-arm FAILED before ending folio writeback so subsequent
> +	 * operations retry instead of observing a stale on-disk size.
> +	 */
> +	if (unlikely(!ioend->io_bio.bi_status && is_disksize_grow &&
> +		     ret < 0)) {
> +		struct ext4_inode_info *ei =3D EXT4_I(inode);
> +		unsigned int blocksize =3D i_blocksize(inode);
> +
> +		down_read(&ei->i_data_sem);
> +		if (!IS_ALIGNED(ei->i_disksize, blocksize) &&
> +		    round_down(pos, blocksize) <=3D ei->i_disksize &&
> +		    ei->i_disksize < round_up(end, blocksize) &&
> +		    (ei->i_disksize < i_size_read(inode) ||
> +		     (ioend->io_flags & IOMAP_IOEND_UNWRITTEN)))
> +			ext4_iomap_mark_disksize_failed(inode);
> +		up_read(&ei->i_data_sem);
> +	}

[Severity: Medium]
Can this re-arm path spuriously mark EXT4_STATE_DISKSIZE_GROW_FAILED during
a concurrent unaligned ext4_truncate_down(), and leave an unlocked window
during rollback?

CPU0 (truncate)                       CPU1 (ioend worker)
                                      ext4_iomap_end_bio()
                                        /* bio ok, clears pending bit */
ext4_truncate_down(newsize)
  down_write(&ei->i_data_sem)
  i_size_write(inode, newsize)
  __ext4_set_i_disksize(inode, newsize)
  up_write(&ei->i_data_sem)
  truncate_pagecache()
    folio_wait_writeback()
                                      ext4_iomap_finish_ioend()
                                        /* metadata fails, ret < 0 */
                                        down_read(&ei->i_data_sem)
                                        /* matches IOMAP_IOEND_UNWRITTEN */
                                        ext4_iomap_mark_disksize_failed()
                                        up_read(&ei->i_data_sem)
                                        iomap_finish_ioends()
  ext4_truncate()
    ext4_block_zero_eof()
      ext4_iomap_zero_begin()
        returns -EIO  <-- triggers ext4_std_error() in ext4_setattr()

Because ext4_iomap_end_bio() already cleared
EXT4_STATE_DISKSIZE_GROW_PENDING, ext4_truncate_down() can lower i_size and
i_disksize to a new unaligned size and wait in truncate_pagecache() before
the unwritten EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO ioend fails metadata
completion.  Re-arming EXT4_STATE_DISKSIZE_GROW_FAILED on
IOMAP_IOEND_UNWRITTEN then makes ext4_truncate() fail with -EIO and call
ext4_std_error(), remounting the filesystem read-only under default
errors=3Dremount-ro.

In addition, ext4_iomap_wb_update_disksize() exposes new_disksize before
ext4_journal_stop() succeeds, and on ext4_journal_stop() failure the
rollback drops i_data_sem before re-arming EXT4_STATE_DISKSIZE_GROW_FAILED,
leaving an unlocked idle window for concurrent DIO or O_DSYNC operations.

> @@ -751,8 +815,12 @@ void ext4_iomap_end_bio(struct bio *bio)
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
Can live inode eviction silently drop EXT4_STATE_DISKSIZE_GROW_FAILED and
expose stale pre-truncate tail bytes on a subsequent O_DIRECT write?

After an unaligned ftruncate() shrink zeroes the EOF block tail and its
writeback fails, ext4_iomap_end_bio() sets the purely in-memory
EXT4_STATE_DISKSIZE_GROW_FAILED bit while iomap_finish_ioends() clears
PG_writeback and leaves the folio clean.  Once the file is closed, page
reclaim can evict the clean folio and inode reclaim can evict the live
inode via ext4_evict_inode() -> ext4_destroy_inode() (which only checks
EXT4_STATE_DISKSIZE_GROW_PENDING), permanently losing the failed state.

If the file is then reopened with O_DIRECT and extended past the old EOF
block, ext4_dio_write_checks() sees neither failed nor pending state and
never calls ext4_block_zero_eof(), so i_disksize advances past the unzeroed
EOF block and later reads expose the stale pre-truncate tail bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224060757.8782=
6-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
