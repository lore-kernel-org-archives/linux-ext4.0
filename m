Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757528;
	b=mR+ecxGRJvq2kR8KFG1H2GyMpvyA0btTYLEHxsAkjZUDBYs12wNm8pPG0Nv9IRat6JFn
	 Xi/LDE9HnFXZA8DMxpFxmV8BWNcmnBdfBpNgmJnX+MmM6tHA6dT+MO1DZqRciL8aDsXUX
	 ZjJB3mm6Z1VBb9vsaYw0vFPaqMi+hw4BWm9rpcMpxx97GjYoSPCsKjduOkE+/eOiTUpPY
	 I2xH1FrYOde5Xf0K+MYJRCboiLpZEoWdue+NB5VBi0nkJcknBJSVZdjCupCFarlhzS9PD
	 CrfREqJBbAp1X+c36zPgKa2LeU3fCyMth/gWxeyjpVPfI1+ctinyGRUP+cKWOSMG+Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fdQ5R5zBnqb3017G6/FgUNc1QqQaaRJnoKP5Xgmt19c=;
	b=2X0CJGDl2bmo52JSB+NVruw86AN5kteXgmhdLGlvcxq4hqRiNlw81nTDxGEqiCMJm7MK
	 vIiUOitc0zUX1qbQbTROvNqcljr195FI6eJKtPAvh39ouE4BuphyirVvaMZ5l4HdUZxNa
	 X13jYxwRJMTvM2k7EP7DvQv+GoLDtOV2vdU15dQY8+ADzxf9VpFxDDD/wNe7RUyya7af1
	 QSyLoO8Q6ZnV+No8ZPCXBjQ1XuR0cDl8UkXEUEKKUo8YxNLBzzV4fVwFq1Mrm5LmHxSQW
	 2Ir0NK2QhbLHjPXGfYwj3lziu6lr2puZm8PfiqnZcdyG8dCeMtdBxGXGYTZiWMDCfHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBPp39A6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71527606A33D
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBPp39A6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A59C1F00ACA;
	Sun, 20 Dec 2026 09:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757528;
	bh=fdQ5R5zBnqb3017G6/FgUNc1QqQaaRJnoKP5Xgmt19c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBPp39A60lJW7HBM992lbmuJFJZrYHficv15g8H5RHtb4Ih/RB85I1r7JaCiRXugA
	 aqmhI0eMEM0GQ70jjD+poc0UCUqeVG0vQ1QToJngMhDPuTI9uPTABcvD24qdufSqlQ
	 weGWHg7BtAj+1th8+bR5cq44PLQ1T+zkQ0JB2zEppEt/KdvIYvLGtEpU1Sig1EALH3
	 3zRKXJnEl91c3jJ4KB3894uoSe2cz66wCkGPhHdRiy3s3UekLFOquia5JekftDtM5n
	 wDcO888q3yl9Ca76sIrVBXErPJxaZ68FW5jKSwr8V30W73XndLUlFwjFBxtkFFpnXT
	 Sm9AfFyFacPAw==
Message-ID: <sashiko-outbox-280195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/14] ext4: add tracking for unwritten
 to-be-converted ranges in non iomap buffered path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-9-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-9-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:05:27 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ext4: ext4_io_end_clear_convert_pending() clears overlapping
  DIO state
- [High] ext4: ext4_io_end_clear_convert_pending() can delete live
  delalloc extents
- [High] ext4: ext4_io_end_clear_convert_pending() risks FS reclaim
  deadlock
- [Medium] ext4: ext4_io_end_clear_convert_pending() can drop concurrent
  delalloc extents
- [Medium] ext4: hot-path i_data_sem contention and ES tree splitting on
  unwritten writes
--

commit f61627acfc98b5be0ad52a3e30578efc628f0df1
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: add tracking for unwritten to-be-converted ranges in non iomap buffer=
ed path

This commit passes EXT4_GET_BLOCKS_CONVERT_PENDING in mpage_map_one_extent()
when dioread_nolock is active, and adds ext4_io_end_clear_convert_pending()
to remove cached extent status entries across io_end->list_vec when
ext4_end_io_end() fails.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index ac4ee98fb6e4b..7650c02cba67f 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -2580,7 +2580,8 @@ static int mpage_map_one_extent(handle_t *handle, s=
truct mpage_da_data *mpd)
> =20
>  	dioread_nolock =3D ext4_should_dioread_nolock(inode);
>  	if (dioread_nolock)
> -		get_blocks_flags |=3D EXT4_GET_BLOCKS_UNWRIT_EXT;
> +		get_blocks_flags |=3D EXT4_GET_BLOCKS_UNWRIT_EXT |
> +				    EXT4_GET_BLOCKS_CONVERT_PENDING;
> =20
>  	err =3D ext4_map_blocks(handle, inode, map, get_blocks_flags);
>  	if (err < 0)

[Severity: Medium]
Can passing EXT4_GET_BLOCKS_CONVERT_PENDING unconditionally here regress
writeback performance on preallocated unwritten extents?

Previously, an extent status cache hit in ext4_map_blocks() only took
read_lock(&i_es_lock) and returned without touching i_data_sem or mutating
the extent status tree.  With EXT4_GET_BLOCKS_CONVERT_PENDING set, every
buffered writeback into preallocated unwritten blocks takes
down_read(&i_data_sem) and write_lock(&i_es_lock) in
ext4_es_mark_convert_pending() to split cached unwritten extent nodes.

That contends directly with concurrent rsv_conversion_wq workers taking
down_write(&i_data_sem) in ext4_convert_unwritten_extents() and bumping
i_es_seq, which forces ext4_map_blocks() to retry.  On an extent status
cache miss, ext4_map_blocks() also acquires down_read(&i_data_sem) and
write_lock(&i_es_lock) twice: once in ext4_map_query_blocks() and again
immediately afterward in ext4_es_mark_convert_pending().

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..1d1cd1362c464 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c
> @@ -158,6 +158,29 @@ static void ext4_release_io_end(ext4_io_end_t *io_en=
d)
>  	kmem_cache_free(io_end_cachep, io_end);
>  }
> =20
> +/*
> + * The unwritten ranges of a failed io_end were marked convert pending in
> + * mpage_map_one_extent() before the IO was submitted but will not be
> + * converted, so drop the cached state. For simplicity, we just drop eve=
ry
> + * extent status entry in the range rather than hand picking only the co=
nvert
> + * pending ones. This is safe because no delalloc extent can exist here =
since
> + * the range is under folio writeback.
> + */
> +static void ext4_io_end_clear_convert_pending(ext4_io_end_t *io_end)
> +{
> +	struct inode *inode =3D io_end->inode;
> +	u8 blkbits =3D inode->i_blkbits;
> +	struct ext4_io_end_vec *io_end_vec;
> +
> +	list_for_each_entry(io_end_vec, &io_end->list_vec, list) {
> +		down_read(&EXT4_I(inode)->i_data_sem);
> +		ext4_es_remove_extent(inode, io_end_vec->offset >> blkbits,
> +				EXT4_MAX_BLOCKS(io_end_vec->size,
> +						io_end_vec->offset, blkbits));
> +		up_read(&EXT4_I(inode)->i_data_sem);
> +	}
> +}
> +

[Severity: High]
Can ext4_io_end_clear_convert_pending() wipe EXTENT_STATUS_CONVERT_PENDING
markers that are still needed by an overlapping direct I/O write?

Buffered writeback does not exclude concurrent direct I/O on the same
unwritten extent.  An aligned, non-extending DIO write in
ext4_dio_write_iter() takes only inode_lock_shared(inode) (and drops it on
-EIOCBQUEUED for async DIO), while ext4_page_mkwrite() and
ext4_do_writepages() take neither i_rwsem nor inode_dio_wait():

CPU0                              CPU1
ext4_dio_write_iter()
  inode_lock_shared(inode)
  ext4_iomap_begin()
    mark CONVERT_PENDING
  submit DIO bio
                                  ext4_page_mkwrite()
                                    dirty folio over same extent
                                  ext4_do_writepages()
                                    mpage_map_one_extent()
                                    submit buffered bio
                                  ext4_end_io_end() (ret < 0)
                                    ext4_io_end_clear_convert_pending()
                                      ext4_es_remove_extent()
                                        <-- clears DIO CONVERT_PENDING

Because CONVERT_PENDING is not refcounted per writer, removing the extent
status entry leaves the still-in-flight DIO write unprotected.  An adjacent
unwritten extent conversion falling back to zeroout can then overwrite valid
DIO data on disk.

[Severity: High]
Is it always true that every range in io_end->list_vec is under folio
writeback and cannot hold a delalloc extent?

In a multi-folio io_end, mpage_process_folio() adds folio 1 to
io_end_vec->size before mpage_submit_folio() checks i_size.  If a concurrent
truncate lowers i_size before mpage_submit_folio() samples it,
ext4_bio_write_folio() sees !nr_to_submit and immediately ends folio
writeback without attaching folio 1 to a bio:

CPU0                              CPU1
mpage_process_folio() (folio 1)
  io_end_vec->size +=3D ...
                                  ext4_truncate_down()
                                    i_size_write()
                                    truncate_pagecache() (waits on folio 1)
mpage_submit_folio() (len =3D=3D 0)
  ext4_bio_write_folio()
    __folio_start_writeback()
    folio_end_writeback()
mpage_folio_done() (unlocks folio 1)
                                    evicts folio 1, frees block 1
                                  buffered write creates delayed extent
ext4_end_io_end() (ret < 0)
  ext4_io_end_clear_convert_pending()
    ext4_es_remove_extent()  <-- removes live delalloc extent

ext4_es_remove_extent() deletes the live EXTENT_STATUS_DELAYED entry and
calls ext4_da_release_space() while dirty BH_Delay buffers remain in the
page cache, corrupting delalloc space accounting and risking data loss on
later writeback.

[Severity: Medium]
What happens if mpage_process_folio() fails partway through a multi-extent
folio (for example when blocksize < folio_size(folio) or with large folios)?

After mpage_map_one_extent() marks the first extent CONVERT_PENDING and
mpage_process_folio() appends it to io_end_vec->size, ext4_alloc_io_end_vec=
()
can fail with -ENOMEM.  mpage_release_unused_pages() then unlocks the folio
without starting writeback or clearing CONVERT_PENDING, breaking the
invariant that CONVERT_PENDING and folio writeback always coexist.

While an earlier folio's bio keeps io_end alive, a concurrent
fallocate(FALLOC_FL_PUNCH_HOLE) and buffered write can insert a new delayed
extent in that unlocked range.  If io_end then fails,
ext4_io_end_clear_convert_pending() removes that live delalloc extent and
prematurely releases its space reservation via ext4_da_release_space().

> @@ -195,6 +218,8 @@ static int ext4_end_io_end(ext4_io_end_t *io_end)
>  		if (ret < 0)
>  			mapping_set_error(inode->i_mapping, ret);
>  	}
> +	if (ret < 0 && io_end->flag & EXT4_IO_END_UNWRITTEN)
> +		ext4_io_end_clear_convert_pending(io_end);
>  	if (ret < 0 && !ext4_emergency_state(sb) &&
>  	    io_end->flag & EXT4_IO_END_UNWRITTEN) {
>  		ext4_msg(sb, KERN_EMERG,

[Severity: High]
Does calling ext4_io_end_clear_convert_pending() here without
memalloc_nofs_save() risk a direct-reclaim deadlock?

ext4_end_io_end() runs on sbi->rsv_conversion_wq (allocated with
WQ_MEM_RECLAIM and max_active =3D 1), with no active JBD2 handle and before
ext4_release_io_end() clears PG_writeback on the io_end's folios.  Inside
ext4_io_end_clear_convert_pending(), ext4_es_remove_extent() runs under
down_read(&i_data_sem).

Because contiguous CONVERT_PENDING entries can be merged in the extent
status tree, removing a sub-range can split a node.  If the initial
GFP_ATOMIC allocation fails under memory pressure, ext4_es_remove_extent()
retries via __es_alloc_extent(true) using GFP_KERNEL | __GFP_NOFAIL with
__GFP_FS enabled, since ext4_es_must_keep() is true for CONVERT_PENDING.

This creates an i_data_sem -> fs_reclaim lockdep inversion against
ext4_evict_inode() -> ext4_truncate() and can deadlock reclaim waiting on
PG_writeback or JBD2 commits that depend on rsv_conversion_wq.  Wrapping
the call in memalloc_nofs_save()/memalloc_nofs_restore() would avoid
entering filesystem reclaim here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D9
