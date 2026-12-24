Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100504;
	b=Xcu/dOOSUzBAV+DykZJOEYm8wmIQDv0H+Q3irp6+0IGnia1346+JpnIkm6frVqBZGm7R
	 48W5di3sYiUiUveOJeoE40cmVpckdKgO10QAqaj2WU8RFgu7bBVhoDVtqJHYoQUhVEqSQ
	 ZzO0nsxiz2Fqkk8Ymkit8nlU+CHZ7+goKjLlI/8BEDt2MH9T6/LNiUBlJkkdLJbOgKGOV
	 3bb6EKOI/TeI5m1D/NmmR59a485DFgEFCWx07nZeGaG44eRTOmaMmTc2Gj0VLIOkWQSDF
	 3Ci1MrJTAk4X7tKanWie4mZbTPVb9+ldFX8Zr3MZeYndQb3WzqoCyk3C7bku2PzNr/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eraUncmHSGVLui9zFpZyDgSJ3/fuiKCvi00ehQw+mrk=;
	b=BrCE8d4D3fwZuwS+jGcQhMbcmJGKmqm4LKIogeJNvmCvKoWToSlWQuZE+lIj3M9JPyJF
	 ABjNvtERRHqkO4NhQCKW7fhNsoD6jIVUaCiOojUrF4TENcShIVf/TPBSzJbHDtZdK90IQ
	 dNlUkBuITPXBM663AencLTPDwFNCSg2/3r7xa6Giw4CcWsXcRUJhUY/1GgYWfJm/xT/jd
	 KL9feux2TWCil8V69WHvXfqAUhsi7GhpSd3gryzRwodp7zaSKQGVCAlMpJClyG/xTRhJa
	 a4JBrAFZS4XjmXiuJxCkR5SIDLTTWvezYcCwmEkgSGIIOW/tHRWlVJOGexFt3lfNQHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgezhIlU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1BD606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 08:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgezhIlU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 836741F000D9;
	Thu, 24 Dec 2026 08:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100504;
	bh=eraUncmHSGVLui9zFpZyDgSJ3/fuiKCvi00ehQw+mrk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CgezhIlUv3z4lMW3N62E7OygBJ3ni+N33K/14JRu8D5OjRG6/bwyxBH4o5y77rLm/
	 MBJWMzGpyPpwM1aE1nOAMoW0hufpLr5CNZbQfZcRFWCftOosrASqwEG4w7t7Hh3xD9
	 sqWvDxeEVlhQg82J8q4WHFJ9Pa+tbgm0Bl5TV88Sx3Q0pob8CU4RH6NlrNOY2NfeZS
	 FQCzVPSBvq+umeUdYrMrJXWx92WYhSqX5Ba6cl1QyP6cxcQ8TqGmRma1rNFVRHmNfa
	 yhtDXu0UMdiGNbvhpAatB+vIcwGSHTF58mbpUyc1aMlhemxIfTq3d2z0cZRy0Z0LPH
	 z6XqLk4Ucmt4w==
Message-ID: <sashiko-outbox-287059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] ext4: keep disksize grow blocked on failed zeroed
 EOF writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224075359.57122-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224075359.57122-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 08:21:44 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ext4: ext4_sync_recover_zeroed_eof() deadlocks under swapon()
  and overlayfs
- [High] ext4: recovery errors in ext4_setattr() trigger
  ext4_std_error()
- [Medium] ext4: ext4_write_sync() skips SB_FREEZE_WRITE during async
  DIO completion
- [Medium] ext4: ext4_iomap_recover_zeroed_eof() exposes stale EOF tail
  to readers
- [Medium] ext4: TOCTOU race in ext4_iomap_mark_disksize_pending()
  misses EOF error
- [Medium] ext4: ext4_iomap_finish_ioend() i_disksize rollback races
  with DIO completion
- [Low] ext4: ext4_evict_inode() clears DISKSIZE_GROW_FAILED before
  writeback drain
--

commit c368a9ffdcba7d31eb75195af186bd328c54e69a
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow blocked on failed zeroed EOF writeback

This commit adds EXT4_STATE_DISKSIZE_GROW_FAILED to keep i_disksize growth
blocked after a zeroed EOF writeback failure until the affected range is
recovered or truncated.  It also introduces recovery paths across write,
fallocate, truncate, and fsync, along with IOMAP_DIO_NOSYNC and
iomap_dio_ops->write_sync.

> diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
> index 2999c2cc8fcfa..2230390a2eb3d 100644
> --- a/fs/ext4/fsync.c
> +++ b/fs/ext4/fsync.c

[ ... ]

> @@ -114,18 +115,35 @@ static int ext4_fsync_journal(struct inode *inode, =
bool datasync,
>  	return ext4_fc_commit(journal, commit_tid);
>  }
> =20
> -/*
> - * akpm: A new design for ext4_sync_file().
> - *
> - * This is only called from sys_fsync(), sys_fdatasync() and sys_msync().
> - * There cannot be a transaction open by this task.
> - * Another task could have dirtied this inode.  Its data can be in any
> - * state in the journalling system.
> - *
> - * What we do is just kick off a commit and wait on it.  This will snaps=
hot the
> - * inode to disk.
> - */
> -int ext4_sync_file(struct file *file, loff_t start, loff_t end, int data=
sync)
> +static int ext4_sync_recover_zeroed_eof(struct file *file, struct inode =
*inode,
> +					bool sb_write_held)
> +{
> +	int ret;
> +
> +	if (!sb_write_held) {
> +		if (!file->f_path.mnt || mnt_want_write_file(file))
> +			return -EIO;
> +	}
> +
> +	inode_lock(inode);

[Severity: High]
Can ext4_sync_recover_zeroed_eof() deadlock when ext4_sync_file() is called
from contexts that already hold i_rwsem or SB_FREEZE_WRITE?

SYSCALL_DEFINE2(swapon) holds exclusive inode_lock(inode) across
setup_swap_extents() -> ext4_iomap_swap_activate() ->
iomap_swapfile_activate() -> vfs_fsync() -> ext4_sync_file().  If the inode
has EXT4_STATE_DISKSIZE_GROW_FAILED set past page 0, mnt_want_write_file()
acquires SB_FREEZE_WRITE under i_rwsem (inverting the lock order), and
inode_lock(inode) immediately self-deadlocks the task.

Overlayfs copy-up (ovl_copy_up_workdir() and ovl_copy_up_tmpfile()) also
holds SB_FREEZE_WRITE on the upper superblock via ovl_start_write() (plus
rename and directory locks in the workdir path) when ovl_copy_up_metadata()
calls ovl_sync_file() -> vfs_fsync().  Calling mnt_want_write_file() there
acquires SB_FREEZE_WRITE recursively and deadlocks against a concurrent
FIFREEZE.

[ ... ]

> +ssize_t ext4_write_sync(struct kiocb *iocb, ssize_t count)
> +{
> +	if (iocb_is_dsync(iocb)) {
> +		struct file *file =3D iocb->ki_filp;
> +		struct inode *inode =3D file->f_mapping->host;
> +		int datasync =3D (iocb->ki_flags & IOCB_SYNC) ? 0 : 1;
> +		int ret;
> +
> +		if (!datasync && (inode_state_read_once(inode) & I_DIRTY_TIME))
> +			mark_inode_dirty_sync(inode);
> +		ret =3D __ext4_sync_file(file, iocb->ki_pos - count,
> +				       iocb->ki_pos - 1, datasync, true);

[Severity: Medium]
Is it safe for ext4_write_sync() to pass sb_write_held =3D true when invoked
asynchronously from iomap_dio_complete()?

nfs_local_call_write() drops SB_FREEZE_WRITE via file_end_write() as soon as
write_iter() returns -EIOCBQUEUED for an async O_DSYNC/O_SYNC direct write:

CPU0 (nfs_local_call_write)       s_dio_done_wq
file_start_write(filp)
write_iter() -> -EIOCBQUEUED
file_end_write(filp)
                                  (pending EOF bio fails -> FAILED)
(FIFREEZE -> SB_FREEZE_COMPLETE)
                                  iomap_dio_complete()
                                    ext4_write_sync()
                                      __ext4_sync_file(..., true)
                                        ext4_iomap_recover_zeroed_eof()
                                          ext4_journal_start() <-- frozen sb

Because sb_write_held skips mnt_want_write_file(), recovery dirties
pagecache, submits writeback, and starts a journal transaction on a frozen
superblock, hitting WARN_ON(sb->s_writers.frozen =3D=3D SB_FREEZE_COMPLETE)=
 in
ext4_journal_check_start().

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..c5982ac1323cb 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> @@ -260,6 +470,13 @@ void ext4_evict_inode(struct inode *inode)
>  		if (unlikely(!ext4_emergency_state(inode->i_sb) &&
>  		    mapping_tagged(&inode->i_data, PAGECACHE_TAG_DIRTY)))
>  			ext4_warning_inode(inode, "data will be lost");
> +		if (ext4_inode_buffered_iomap(inode) &&
> +		    ext4_state_disksize_failed(inode)) {
> +			if (!ext4_emergency_state(inode->i_sb))
> +				ext4_warning_inode(inode,
> +						   "evicting inode with failed zeroed EOF writeback");
> +			ext4_iomap_clear_disksize_pending(inode);
> +		}
> =20
>  		truncate_inode_pages_final(&inode->i_data);
>  		goto no_delete;

[Severity: Low]
Should this check and clear run after truncate_inode_pages_final()?

inode_wait_for_writeback() in evict() does not wait for already-submitted
async bio or ioend workqueue completions, so an in-flight DISKSIZE_GROW_IO
writeback can fail while truncate_inode_pages_final() waits in
folio_wait_writeback().  That misses the warning and leaves
EXT4_STATE_DISKSIZE_GROW_FAILED set past eviction; the same can happen on
the unlinked eviction path if ext4_iomap_finish_ioend() fails metadata
completion and re-arms FAILED after the pre-truncate clear.

Separately, ext4_destroy_inode() only checks EXT4_STATE_DISKSIZE_GROW_PENDI=
NG
and does not catch a leaked EXT4_STATE_DISKSIZE_GROW_FAILED bit.

[ ... ]

> @@ -5029,11 +5376,9 @@ static int ext4_iomap_mark_disksize_pending(struct=
 inode *inode, loff_t from)
>  	 * zeroed pending block has been written back or the dirty folio
>  	 * has been discarded.
>  	 */
> -	if (likely(folio_test_dirty(folio) &&
> -		   !ext4_test_inode_state(inode,
> -					  EXT4_STATE_DISKSIZE_GROW_PENDING))) {
> -		trace_ext4_iomap_mark_disksize_pending(inode);
> -		ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING);
> +	if (likely(folio_test_dirty(folio))) {
> +		if (ext4_iomap_set_disksize_pending(inode))
> +			trace_ext4_iomap_mark_disksize_pending(inode);
>  	}

[Severity: Medium]
Can a concurrent writeback failure between ext4_block_zero_range() and
ext4_iomap_mark_disksize_pending() leave the inode IDLE instead of FAILED?

ext4_block_zero_eof() unlocks the zeroed EOF folio inside
ext4_block_zero_range() before ext4_iomap_mark_disksize_pending() re-locks
it to arm EXT4_STATE_DISKSIZE_GROW_PENDING:

CPU0 (ext4_block_zero_eof)        kworker (writeback)
ext4_block_zero_range()
  zero & dirty EOF folio
  folio_unlock(folio)
                                  picks up dirty folio (PENDING =3D=3D 0)
                                  submits untagged bio (not GROW_IO)
                                  bio fails / folio discarded
                                    (FAILED not set)
ext4_iomap_mark_disksize_pending()
  filemap_lock_folio()
  folio_wait_writeback()
  folio_test_dirty() =3D=3D false     <-- returns 0, state stays IDLE

Subsequent size-extending operations, including the new zero_eof fallback
in ext4_dio_write_checks() if AS_EIO was already consumed, then advance
i_disksize past the unzeroed EOF tail block, exposing stale on-disk data.
Arming PENDING in a .put_folio hook while the folio is still locked, as
ext4_iomap_recover_zeroed_eof() does, would close this window.

[ ... ]

> +		} else {
> +			ret =3D iomap_zero_range(inode, pstart, plen, &did_zero,
> +					       ext4_iomap_recover_zero_next,
> +					       &ext4_iomap_recover_zero_write_ops,
> +					       NULL);
> +			need_writeback =3D did_zero;
> +		}

[Severity: Medium]
Does iomap_zero_range() here expose unzeroed stale tail bytes to concurrent
buffered readers?

ext4_iomap_recover_zero_write_ops does not provide .read_folio_range, so
when the failed EOF folio was evicted, __iomap_write_begin() reads the full
on-disk block and marks it PG_uptodate before iomap_zero_iter() zeroes
[pstart, block_end):

CPU0 (recover)                    CPU1 (buffered read)
iomap_zero_range(pstart, plen)
  __iomap_write_begin()
    read full block from disk
    iomap_set_range_uptodate()
                                  filemap_read() -> filemap_get_pages()
                                    folio_test_uptodate() =3D=3D true
                                    copy_folio_to_iter() <-- stale tail
  iomap_zero_iter()
    folio_zero_range()

Unlike ext4_block_zero_eof() where pstart =3D=3D i_size, recovery runs with
pstart =3D=3D i_disksize < i_size, so lockless filemap_read() bypasses
ext4_iomap_buffered_read_begin() and copies stale bytes in
[i_disksize, block_end) to userspace.

[ ... ]

> @@ -7018,12 +7553,21 @@ static inline void ext4_set_inode_size(struct ino=
de *inode, loff_t newsize)
>  	up_write(&EXT4_I(inode)->i_data_sem);
>  }
> =20
> -static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t =
newsize)
> +static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t =
newsize,
> +			    bool dio_waited)
>  {
>  	ext4_lblk_t old_lblk, new_lblk;
>  	handle_t *handle;
>  	int ret;
> =20
> +	if (ext4_state_disksize_failed(inode)) {
> +		if (!dio_waited)
> +			return -EAGAIN;
> +		ret =3D ext4_iomap_recover_zeroed_eof(inode);
> +		if (ret)
> +			return ret;
> +	}

[Severity: High]
Will returning recovery errors from ext4_truncate_up() and
ext4_truncate_down() escalate them into filesystem-wide errors in
ext4_setattr()?

ext4_setattr() passes any non-zero error from ext4_truncate_up() or
ext4_truncate_down() to ext4_std_error(inode->i_sb, error) at err_out.  If
ext4_iomap_recover_zeroed_eof() fails with -EIO (persistent data writeback
error) or -EINTR (SIGKILL caught in iomap_write_begin()), __ext4_std_error()
reports a metadata error and invokes ext4_handle_error(), remounting the
filesystem read-only or panicking the kernel instead of returning the error
to userspace as the other recovery call sites do.

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..030f8c38c9471 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c

[ ... ]

> +	if (unlikely(rollback_disksize ||
> +		     (!ioend->io_bio.bi_status && is_disksize_grow &&
> +		      ret < 0))) {
> +		struct ext4_inode_info *ei =3D EXT4_I(inode);
> +		unsigned int blocksize =3D i_blocksize(inode);
> +
> +		down_write(&ei->i_data_sem);
> +		if (rollback_disksize && ei->i_disksize =3D=3D new_disksize &&
> +		    !ext4_state_disksize_grow_blocked(inode))
> +			WRITE_ONCE(ei->i_disksize, old_disksize);

[Severity: Medium]
Can rolling back ei->i_disksize here race with a concurrent non-extending
direct I/O write?

ext4_iomap_wb_update_disksize() publishes the advanced ei->i_disksize and
drops i_data_sem before ext4_mark_iloc_dirty() and ext4_journal_stop()
succeed.  If either fails, ext4_iomap_finish_ioend() shrinks ei->i_disksize
from rsv_conversion_wq without holding i_rwsem or draining in-flight DIO:

rsv_conversion_wq                 CPU1 (aligned DIO write)
ext4_iomap_wb_update_disksize()
  ei->i_disksize =3D new_disksize
  up_write(&ei->i_data_sem)
                                  inode_lock_shared(inode)
                                  ext4_extending_io() =3D=3D false
                                  submit DIO bio
                                  inode_unlock_shared(inode)
ext4_mark_iloc_dirty() fails
  ei->i_disksize =3D old_disksize
                                  iomap_dio_complete()
                                    ext4_dio_write_end_io()
                                      pos + size > ei->i_disksize
                                      ext4_handle_inode_extension()
                                        <-- lockdep assert, no i_rwsem

ext4_handle_inode_extension() then hits
lockdep_assert_held_write(&inode->i_rwsem) and updates inode and orphan
state without i_rwsem exclusion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224075359.5712=
2-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
