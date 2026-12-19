Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655323;
	b=TFQxT+uk2XIT1uTLNspUedR5MA9L2ep9SDvDEfbWO50lsVEjN97scfO/ZDG7mnseeiqI
	 I2LHSvqPCMn8X1lpcvxmWU7m+bEJYDOSj/VH8ci46HbaaJZDjciwHK7G0/PINjMPirkom
	 OiP6wylzfsDSmCuBcFdAPM9yZWkk8VexzSqxmSEgnO4RIi+ob314+oKrYd+rq/CB664od
	 BvBQkFbSk+14m+YqwdzxAP8eRNKJi+7RcouDRJT4EWtd0kLov0O/wnKk7IX2sd2HwEDwx
	 8H8/y+lNnTFbtZ/Cqx9qQmsf0GPPdKnJxZ2y4L7DW0kA6NNsUiNgrEhh5ANIce1INOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GIOued/hFkPfv+6YJl4J1PKQSzfSSZGhL4L7JcK24vQ=;
	b=4BLMUN6GPd517hECACfZZL9HMHSnUQgNxYdhy2M1O19K4RNuPnqfd8HPOTEjGiZPdjRI
	 mP6id7KI8mCb0GzXQp2Jx3k28SF+JHrbm3b3vT+V97njlaynNAWjxcCQsmfBJ2mz/674q
	 Mmk5heE3gWlRUDVvrzoEYgqIFeFlHByR6kKec5aor2pKlw6pkh+xfAsnqqXcyMiM9E8ah
	 3pVdehwguMifqATXgb1q3PoGnp4f0h9FIJ2tC4VKq2nt7r59liQVT4U77qTXqeLMoUs2L
	 fexS2/Wvot/IKgSdcd0hivbIYdsJbsjm8OXyZnlrPA9y4DowXE3rxXRIGS4Qd9tqdag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bxxo7j7l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4BE606A32D
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 04:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bxxo7j7l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E71B1F000D9;
	Sat, 19 Dec 2026 04:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655323;
	bh=GIOued/hFkPfv+6YJl4J1PKQSzfSSZGhL4L7JcK24vQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bxxo7j7lcZx7N4AKRJZvpl4sYA//O8JeimPZ7gijxzwDK3drBneSZZ/MAebHVWudd
	 RGSP/jYLstcQHqPFTY+buKHBDusMdwooe6bQuBrC0sOpNhu3H+0Y1Rv0RBl09+QaWw
	 SGS8d/YhWQ59l+AJMzJWX4qqBf6NPe/dGd2XMDakWQ6B0Na5Uy2yk2hzsKcixkbf7X
	 gHGUmp0eIAf+On9uIRARA8hEmowX7MOH/LlSz4TmleAXblPOLOknRdmPYT/XKp5jCj
	 e5jtOoghLuddfuhlktZZGJ11irt6I5cB7nnWohKmsGOIPQzVCShYTG/8hWS9hpCS9E
	 AQl6BURA5nGSw==
Message-ID: <sashiko-outbox-278996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] ext4: clear dirty folios in ext4_writepages() on
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261219042308.106000-3-sunjunchao@bytedance.com>
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
 <20261219042308.106000-3-sunjunchao@bytedance.com>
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
Date: Sat, 19 Dec 2026 04:42:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ext4: mmap read faults return zeroes or stale data after
  shutdown discard
- [Medium] ext4: per-folio writeback cycling in
  ext4_shutdown_writepages()
- [Medium] ext4: ext4_shutdown_writepages() clears BH_Dirty before
  JBD2_ABORT is set
- [Low] ext4: unbatched per-folio ext4_es_remove_extent() on shutdown
  writepages
- [Low] ext4: missing Fixes trailer for shutdown writepages dirty folio
  bug fix
--

commit 16024a5308d00fefe68ddfa7f81144fa0402b2b3
Author: Julian Sun <sunjunchao@bytedance.com>

> ext4: clear dirty folios in ext4_writepages() on shutdown
>
> When an ext4 filesystem is shut down (EXT4_FLAGS_SHUTDOWN), read entry
> points already return -EIO, so pre-existing dirty folios can neither be
> written back nor read out for backup. Currently ext4_writepages()
> returns -EIO immediately without clearing dirty state, leaving those
> folios pinned and unreclaimable until all open file descriptors are
> closed and the inodes are evicted, which can trigger memory pressure or
> OOM for other workloads.
>
> On forced shutdown, discard dirty folios in ext4_writepages() under
> s_writepages_rwsem before returning -EIO, clearing folio/buffer dirty
> state and delayed allocation reservations so the folios can be
> reclaimed cleanly. Handling this in ext4_writepages() rather than
> ext4_do_writepages() keeps the normal writeback path and the jbd2
> commit path (ext4_normal_submit_inode_data_buffers()) untouched.
>
> EXT4_FLAGS_EMERGENCY_RO is intentionally left unchanged so users can
> still read and back up dirty pagecache without kswapd reclaiming it.
>
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

[Severity: Low]
This looks like a bug fix for dirty folios staying pinned after forced
shutdown.  Should this include:

  Fixes: 0db1ff222d40 ("ext4: add shutdown bit and check for it")

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..d4fa1e12a8ca9 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3227,6 +3227,64 @@ static int ext4_do_writepages(struct mpage_da_data=
 *mpd)

[ ... ]

> +		if (head) {
> +			struct buffer_head *bh =3D head;
> +
> +			do {
> +				clear_buffer_dirty(bh);
> +				if (buffer_delay(bh)) {
> +					clear_buffer_delay(bh);
> +					clear_buffer_mapped(bh);
> +					has_delalloc =3D true;
> +				}
> +				bh =3D bh->b_this_page;
> +			} while (bh !=3D head);
> +		}

[Severity: Medium]
Can clear_buffer_dirty(bh) race with JBD2 checkpointing in data=3Djournal m=
ode
and drop committed file data from the journal before it is written to disk?

ext4_force_shutdown() sets EXT4_FLAGS_SHUTDOWN before calling
jbd2_journal_abort(), which only sets JBD2_ABORT after taking j_abort_mutex
and j_state_lock.  In that window, newly committed data=3Djournal buffers s=
it
on t_checkpoint_list with BH_Dirty set, and checkpointing inspects them
without folio_lock:

CPU0                 CPU1                 CPU2
ext4_force_shutdown()
  ext4_force_commit()
  set_bit(SHUTDOWN)
                     ext4_writepages()
                       clear_buffer_dirty(bh)
                                          jbd2_log_do_checkpoint()
                                            !buffer_dirty(bh)
                                            __jbd2_journal_remove_checkpoin=
t()
                                            jbd2_cleanup_journal_tail()
                                            <-- advances log tail on disk
  jbd2_journal_abort()
    j_flags |=3D JBD2_ABORT

Because jbd2_journal_update_sb_log_tail() checks only is_journal_aborted(),
the advanced journal superblock tail is written with REQ_FUA, permanently
losing committed data=3Djournal blocks that were never written to their home
locations.  Skipping buffer_jbd() buffers until is_journal_aborted() is true
(or locking the buffer and checking journal state) would close this window.

> +
> +		if (has_delalloc) {
> +			ext4_lblk_t lblk =3D folio_pos(folio) >> inode->i_blkbits;
> +			ext4_lblk_t len =3D folio_size(folio) >> inode->i_blkbits;
> +
> +			/*
> +			 * Drop non-shrinkable EXT4_ES_DELAYED extents and
> +			 * release delayed space reservations while the fd
> +			 * remains open.
> +			 */
> +			down_write(&EXT4_I(inode)->i_data_sem);
> +			ext4_es_remove_extent(inode, lblk, len);
> +			up_write(&EXT4_I(inode)->i_data_sem);
> +		}

[Severity: Low]
Can this coalesce contiguous delayed ranges instead of taking i_data_sem and
calling ext4_es_remove_extent() once per folio?

Each call acquires i_data_sem, i_es_lock, i_block_reservation_lock,
inode->i_lock, and dquot->dq_dqb_lock, and invalidates tree->cache_es while
holding s_writepages_rwsem for read.  Since writeback_iter() yields folios =
in
ascending index order, tracking a contiguous [lblk, lblk + len) run and
flushing it on discontinuities and after the loop would match
mpage_release_unused_pages().

> +
> +		/*
> +		 * Record -EIO before ending writeback so concurrent waiters
> +		 * see the error; cycle writeback state to clear xarray tags.
> +		 */
> +		mapping_set_error(mapping, -EIO);
> +		__folio_start_writeback(folio, false);
> +		folio_unlock(folio);
> +		folio_end_writeback(folio);
> +	}
> +}

[Severity: Medium]
Does cycling writeback per folio cause unnecessary lock contention on the
superblock and backing bdi?

Ending writeback before starting the next folio transitions
PAGECACHE_TAG_WRITEBACK from 0 to 1 and back to 0 on every iteration.  On
each folio, __folio_start_writeback() and __folio_end_writeback() acquire
sb->s_inode_wblist_lock twice, acquire wb->work_lock with IRQs disabled,
call queue_delayed_work(), and credit discarded folios to
__wb_writeout_add().

Because sibling partitions on the same disk share bdev->bd_disk->bdi,
discarding a large dirty pagecache contends on wb->work_lock and skews
writeout bandwidth estimates for healthy partitions, while also calling
mapping_set_error() on every folio.  Deferring folio_end_writeback() by one
trailing folio (holding a reference until the next folio starts writeback)
and hoisting mapping_set_error() out of the loop would keep the writeback
tag set across the scan.

[ ... ]

> @@ -3239,9 +3297,24 @@ static int ext4_writepages(struct address_space *m=
apping,

[ ... ]

> +	/*
> +	 * On forced shutdown, reads already return -EIO so dirty folios cannot
> +	 * be read out for backup; proceed to discard them so they can be
> +	 * reclaimed. Under EMERGENCY_RO, keep them pinned for user recovery.
> +	 */
>  	ret =3D ext4_emergency_state(sb);
> -	if (unlikely(ret))
> -		return ret;
> +	if (unlikely(ret)) {
> +		if (!ext4_forced_shutdown(sb) ||
> +		    !mapping->nrpages ||
> +		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
> +			return ret;
> +
> +		alloc_ctx =3D ext4_writepages_down_read(sb);
> +		if (!ext4_inode_buffered_iomap(mapping->host))
> +			ext4_shutdown_writepages(mapping, wbc);
> +		ext4_writepages_up_read(sb, alloc_ctx);
> +		return -EIO;
> +	}

[Severity: Medium]
Can pre-existing mmap() read faults silently return zeroes or stale data
after ext4_shutdown_writepages() discards dirty folios?

Already-established mappings on buffer-head inodes use ext4_file_vm_ops
(filemap_fault and filemap_map_pages), and neither ext4_read_folio(),
ext4_readahead(), nor ext4_mpage_readpages() checks ext4_forced_shutdown().
Once memory reclaim evicts a discarded folio, a subsequent read fault
through that mapping enters ext4_mpage_readpages(), which zero-fills a
discarded delayed-allocation hole and marks it uptodate instead of failing
with -EIO/SIGBUS, or reads stale pre-write disk blocks when the device is
still readable (as with EXT4_IOC_SHUTDOWN).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219042308.1060=
00-1-sunjunchao@bytedance.com?part=3D2
