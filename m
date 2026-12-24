Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107981;
	b=Fe3WTuZRPkooUXp5WRKGUBYZ8Y+9wk7Q3X2KiDDb3BfUNwjJt9Rcilsu007riCSTomm7
	 cnOWCmziddfR5UNjN3IJg56qG5vRsGzZFPKwzqHUnVEQBMZQHBL+Whd1Gw99cMNYtc0ll
	 YY/5JWnFtKanwJT/YVTB9P6cfK7vk6LsHy1idfOel+S36cM0n0srTEfhCRga+2rEdxIej
	 fyz9gl02uCTMrq08ZM2a9ah5U5F7NkVl0qqAqyc/jUIk8u8NIRkeBLcVQ1L1URpNxlaM6
	 mtind3iHjc0cX/4FWbD8m3XLWJlZsVjqpeCAeseuR+cNstvaOsowk43EhQ1EohRDHcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rbBHeJ0ZDcjJaJS7TpNYw8efyhM9ULaM4ZyW5H/NL7w=;
	b=GE7DP3f17K5KFBhB3iE1BGOE/OJfTivqIqwUNUgYhZ4jgPdmvhnjlLtDDPhKbLA4RQ2w
	 /A+e+pMqjxqC/Wd+fsxHRNwCTcIuuC/JdSiRs7RFgGiE9eaHb8NKHj9mZrBRxz0y+cqjj
	 1svZ8tyP9auzEL9EPmOEMscNBjnBpHnPG73TmYj/yEo1bse0ITnTw7WEAm8d6edjUQAlx
	 w3WZK7Q7ClOz4iykGCzwzNn1UI+d3XHtyPYhtsjAKDLAX7OfITMfRiUJVh7K06hb7PxsC
	 Gd6MBJkWuXLu2FxFFe/5YQx/5bdZnLX05ncuI3EZS7qtbCuLRxuGO+//ISNYVfOvRaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ip/DPt6i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAD3606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 10:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ip/DPt6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC101F000D9;
	Thu, 24 Dec 2026 10:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107980;
	bh=rbBHeJ0ZDcjJaJS7TpNYw8efyhM9ULaM4ZyW5H/NL7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ip/DPt6i9FLNIog+vccEu+qG2JgZII57zDFQAOpP7Jzw2C2Z46pSZTSP10hokq43R
	 n9YPsiq3Vqixciydrrz0lv7tQ9T12zK0nanCXTvEzLoipY6yw80NgwaTtt3BHNagYz
	 5+1mNPNRrnD2jz9M/pjGsPrfiCzh3q8tmudoHsNfd9+xgqP+MWqCsiiBsuWixKK+0D
	 k2E8vzHoUCEI4thPhoZk/OIMF133AuqxgCcKDxxwEl0z53SloB6QFWh9jsKmwGEpFw
	 7DZfiG+BWJploVpP4lwhsdhRO21hLNXJfKLkoan8wy3ZauNFERm0TwCUg6ljYOwnmo
	 yuX3VRgUBmUbw==
Message-ID: <sashiko-outbox-287190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9] ext4: keep disksize grow blocked on failed zeroed
 EOF writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224100229.79923-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224100229.79923-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 10:26:20 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] ext4: __ext4_iget() clears failed EOF tracking after DAX flag
  or remount
- [High] ext4: recovery writeback clears dirty state of unconverted
  sibling blocks
- [High] ext4: failed __ext4_iget() bad-inode eviction clears
  s_disksize_failed_inodes
- [High] ext4: unreleased s_disksize_failed_inodes reservations pin slab
  and xa_lock
- [Medium] ext4: ext4_iomap_writepages() skips mapping_set_error() on
  FAILED -EIO
- [Medium] ext4: mutating paths miss concurrent FAILED re-arm during EOF
  zeroing
- [Medium] ext4: false sharing between s_disksize_failed_inodes and
  count
- [Medium] ext4: stale bio completion in ext4_iomap_end_bio() clears
  FAILED state
- [Medium] ext4: hold i_data_sem across ext4_mark_iloc_dirty() on all
  extending ioends
--

commit b9c884937842c4a4f4d7f22ebc13c2c4da0dc424
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow blocked on failed zeroed EOF writeback

This commit adds EXT4_STATE_DISKSIZE_GROW_FAILED and a per-superblock
s_disksize_failed_inodes xarray to keep i_disksize growth blocked when
zeroed EOF block writeback fails, along with recovery paths in mutating
operations.

> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index dc2c181337a16..69c85bc1fabf3 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h
[ ... ]
> @@ -1794,6 +1795,10 @@ struct ext4_sb_info {
>  	struct llist_head s_ea_inode_to_free;
>  	struct delayed_work s_ea_inode_work;
> =20
> +	/* Inode numbers evicted while disksize grow remained blocked */
> +	struct xarray s_disksize_failed_inodes;
> +	atomic_t s_disksize_failed_count;
> +
>  	spinlock_t s_es_lock ____cacheline_aligned_in_smp;

[Severity: Medium]
Does placing s_disksize_failed_count right after s_disksize_failed_inodes
cause false sharing with s_disksize_failed_inodes.xa_lock?

On healthy buffered_iomap workloads, ext4_disksize_failed_reserve() and
ext4_disksize_failed_clear() acquire and dirty xa_lock, while concurrent
__ext4_iget() calls on other CPUs read s_disksize_failed_count on every
inode load.  Separating the read-mostly counter into its own cacheline
would avoid bouncing the cacheline between inode loads and evictions.

[ ... ]

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..cf71ba2ed4a00 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
[ ... ]
> @@ -262,6 +506,19 @@ void ext4_evict_inode(struct inode *inode)
>  			ext4_warning_inode(inode, "data will be lost");
> =20
>  		truncate_inode_pages_final(&inode->i_data);
> +		if (ext4_inode_iomap_disksize_tracking(inode) &&
> +		    ext4_state_disksize_grow_blocked(inode)) {
> +			if (!ext4_emergency_state(inode->i_sb)) {
> +				ext4_warning_inode(inode,
> +						   "evicting inode with failed zeroed EOF writeback");
> +				ext4_disksize_failed_record(inode);
> +			} else {
> +				ext4_disksize_failed_clear(inode);
> +			}
> +			ext4_iomap_clear_disksize_pending(inode);
> +		} else {
> +			ext4_disksize_failed_clear(inode);
> +		}
>  		goto no_delete;
>  	}

[Severity: High]
Can a failed __ext4_iget() erase the inode's entry from
s_disksize_failed_inodes via this else branch?

When an evicted failed inode is looked up again and __ext4_iget() fails
before restoring EXT4_STATE_DISKSIZE_GROW_FAILED (for example on a
transient -EIO in __ext4_get_inode_loc_noinmem()), iget_failed() calls
make_bad_inode() and iput() without clearing i_nlink (initialized to 1
by inode_init_always_gfp()).  Because ext4_evict_inode() only checks
is_bad_inode() after the if (inode->i_nlink) block, the bad inode hits
ext4_disksize_failed_clear() and wipes the persisted failed record.

A subsequent successful reload then sees the inode as healthy, allowing
extending I/O to advance i_disksize over the unzeroed EOF tail.
Skipping ext4_disksize_failed_clear() when is_bad_inode(inode) is true
would preserve the entry.

[ ... ]

> @@ -4351,7 +4626,187 @@ static int ext4_iomap_zero_begin(struct inode *in=
ode,
[ ... ]
> +static void ext4_iomap_zero_eof_put_folio(struct inode *inode, loff_t po=
s,
> +					  unsigned int copied,
> +					  struct folio *folio)
> +{
> +	/*
> +	 * Arm EXT4_STATE_DISKSIZE_GROW_PENDING while holding the locked,
> +	 * writeback-free, dirty EOF folio so concurrent writeback cannot
> +	 * submit and fail an untagged bio in an unlock/relock gap and leave
> +	 * the inode IDLE instead of FAILED.
> +	 */
> +	if (copied > 0 && folio_test_dirty(folio)) {
> +		unsigned int blocksize =3D i_blocksize(inode);
> +		loff_t disksize;
> +
> +		folio_wait_writeback(folio);
> +		down_read(&EXT4_I(inode)->i_data_sem);
> +		disksize =3D EXT4_I(inode)->i_disksize;
> +		if (pos < round_up(disksize, blocksize) &&
> +		    !IS_ALIGNED(disksize, blocksize)) {
> +			if (ext4_iomap_set_disksize_pending(inode))
> +				trace_ext4_iomap_mark_disksize_pending(inode);
> +		}
> +		up_read(&EXT4_I(inode)->i_data_sem);
> +	}
> +	folio_unlock(folio);
> +	folio_put(folio);
> +}

[Severity: Medium]
Can ext4_iomap_zero_eof_put_folio() silently drop a concurrent
EXT4_STATE_DISKSIZE_GROW_FAILED transition and let ext4_truncate_up() or
ext4_alloc_file_blocks() succeed with a newly dirtied EOF folio?

ext4_setattr() (on non-shrinking truncate) and ext4_alloc_file_blocks()
only check ext4_state_disksize_failed() rather than waiting for
i_disksize_grow_io to drain.  If a grow bio has completed data I/O
(clearing the pending bit) and metadata completion then fails:

CPU0 (ftruncate up)               kworker (rsv_conversion_wq)
ext4_setattr()
  ext4_state_disksize_failed()=3D=3D0
  ext4_block_zero_eof()
    ext4_iomap_zero_wait_get_folio()
      folio_wait_writeback()
                                  ext4_iomap_finish_ioend()
                                    /* metadata update fails */
                                    ext4_iomap_mark_disksize_failed()
                                    iomap_finish_ioends()
    /* wakes up, zeroes & dirties folio */
    ext4_iomap_zero_eof_put_folio()
      ext4_iomap_set_disksize_pending() -> false  <-- ignored
  ext4_truncate_up() raises i_size and returns 0

Waiting for i_disksize_grow_io to drain before zeroing would close this
window.

[ ... ]

> @@ -4579,6 +5071,16 @@ static int ext4_iomap_writepages(struct address_sp=
ace *mapping,
>  	if (unlikely(ret))
>  		return ret;
> =20
> +	/*
> +	 * While EXT4_STATE_DISKSIZE_GROW_FAILED is set, reject writeback
> +	 * outside recovery of the failed EOF block itself so periodic
> +	 * writeback or sync(2) cannot clear PG_dirty and leave unwritten
> +	 * extents unconverted above the blocked i_disksize.
> +	 */
> +	ret =3D ext4_iomap_writepages_check_failed(inode, wbc);
> +	if (unlikely(ret))
> +		return ret;
> +
>  	/*
>  	 * Submit the pending zeroed EOF block range if the entire
>  	 * writeback range lies beyond it.
> @@ -4595,6 +5097,12 @@ static int ext4_iomap_writepages(struct address_sp=
ace *mapping,
>  		return 0;
>  	}
> =20
> +	ret =3D ext4_iomap_writepages_check_failed(inode, wbc);
> +	if (unlikely(ret)) {
> +		ext4_writepages_up_read(sb, alloc_ctx);
> +		return ret;
> +	}

[Severity: Medium]
Should these early -EIO returns call mapping_set_error(mapping, ret)
before returning?

writeback_sb_inodes() discards the return value of
__writeback_single_inode() and relies on mapping->wb_err / sb->s_wb_err
to report writeback failures.  Without mapping_set_error(), syncfs(2)
can return 0 even though dirty pages on a failed inode were skipped, and
__ext4_remount() sees sync_filesystem() succeed and remounts the
filesystem SB_RDONLY with unwritten dirty pages on an unrecoverable
inode.

[ ... ]

> @@ -4904,12 +5412,23 @@ static int ext4_block_iomap_zero_range(struct ino=
de *inode, loff_t from,
>  		WARN_ON_ONCE(!inode_is_locked(inode) &&
>  			!rwsem_is_locked(&inode->i_mapping->invalidate_lock));
> =20
> +	if (zero_written) {
> +		ret =3D ext4_disksize_failed_reserve(inode);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	ret =3D iomap_zero_range(inode, from, length, did_zero,
> -			       ext4_iomap_zero_next, &ext4_iomap_write_ops,
> +			       ext4_iomap_zero_next,
> +			       zero_written ? &ext4_iomap_zero_eof_write_ops :
> +					      &ext4_iomap_write_ops,
>  			       NULL);
>  	if (ret)
>  		return ret;
> =20
> +	if (zero_written && !ext4_state_disksize_grow_active(inode))
> +		ext4_disksize_failed_clear(inode);

[Severity: High]
Does this leak XA_ZERO_ENTRY reservations in s_disksize_failed_inodes on
both healthy writeback completions and iomap_zero_range() errors?

When ext4_iomap_zero_eof_put_folio() arms the pending state, this path
keeps the reservation (ext4_truncate_down() does the same), and neither
ext4_iomap_end_bio() nor ext4_iomap_finish_ioend() releases it after
healthy writeback completes.  The early return on iomap_zero_range()
error also skips releasing the slot.

Because xa_empty() returns false whenever any XA_ZERO_ENTRY remains,
even a single cached inode that completed one healthy unaligned EOF
zeroing pins radix_tree_node slab memory until eviction and forces every
ext4_evict_inode() across the superblock into xa_erase() on the global
xa_lock.  Releasing the reservation on iomap_zero_range() failure and on
healthy grow ioend completion would avoid both the slab retention and
the lock contention.

[ ... ]

> +		/*
> +		 * Always wait for writeback on the failed block even if
> +		 * filemap_fdatawrite_range() returns an error after
> +		 * submitting the DISKSIZE_GROW_IO bio (e.g. a sibling block
> +		 * error in a multi-block folio), before clearing PENDING.
> +		 */
> +		ret =3D filemap_fdatawrite_range(inode->i_mapping,
> +					       block_start, block_end - 1);
> +		err =3D filemap_fdatawait_range(inode->i_mapping,
> +					      block_start, block_end - 1);

[Severity: High]
Can this recovery writeback silently lose dirty sibling blocks in a
multi-block folio if the recovery bio fails again?

ext4_iomap_writepages_check_failed() permits writeback because wbc is
scoped to [block_start, block_end - 1], but iomap_writeback_folio()
ignores wbc->range_end within a locked folio: it submits every dirty
block in the folio up to EOF and then calls
iomap_clear_range_dirty(folio, 0, folio_size(folio)).

If the folio contains the failed written EOF block and a dirty sibling
block backed by an unwritten extent above block_end, iomap puts them in
separate ioends.  When the EOF block's grow bio fails again while the
sibling bio succeeds, ext4_iomap_wb_check_disksize_blocked() rejects
unwritten extent conversion for the sibling ioend with -EIO.  Because
dirty bits for the whole folio were already cleared and later recovery
only re-dirties [block_start, block_end), the sibling block stays clean
in cache with an unconverted unwritten extent on disk and reads back as
zeroes after reclaim.

[ ... ]

> @@ -6703,6 +7412,17 @@ struct inode *__ext4_iget(struct super_block *sb, =
unsigned long ino,
>  	/* Initialize the "no ACL's" state for the simple cases */
>  	if (!ext4_test_inode_state(inode, EXT4_STATE_XATTR) && !ei->i_file_acl)
>  		cache_no_acl(inode);
> +	if (unlikely(atomic_read(&EXT4_SB(sb)->s_disksize_failed_count) > 0)) {
> +		struct ext4_sb_info *sbi =3D EXT4_SB(sb);
> +
> +		if (xa_load(&sbi->s_disksize_failed_inodes, inode->i_ino)) {
> +			if (ext4_inode_iomap_disksize_tracking(inode) &&
> +			    !IS_ALIGNED(ei->i_disksize, i_blocksize(inode)))
> +				ext4_iomap_mark_disksize_failed(inode);
> +			else
> +				ext4_disksize_failed_clear(inode);
> +		}
> +	}
>  	unlock_new_inode(inode);

[Severity: High]
Can this else branch permanently discard a failed EOF record without
zeroing the stale on-disk tail?

ext4_ioctl_setflags() does not sync or recover a failed EOF block when
setting EXT4_DAX_FL, and calls ext4_dax_dontcache() so closing the file
evicts the inode and records it in s_disksize_failed_inodes.  On reload
with S_DAX enabled (or similarly after remounting with
-o nobuffered_iomap), ext4_inode_iomap_disksize_tracking() returns false
and __ext4_iget() calls ext4_disksize_failed_clear(), erasing the record.

Subsequent DAX access or extending direct I/O can then advance
i_disksize past the unzeroed EOF tail and expose stale on-disk data.
Syncing/recovering failed EOF blocks before enabling EXT4_DAX_FL (and
before clearing buffered_iomap on remount) would prevent dropping the
state while stale tail bytes remain on disk.

[ ... ]

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..ebe07b0f035b1 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c
[ ... ]
> @@ -632,14 +681,21 @@ static int ext4_iomap_wb_update_disksize(handle_t *=
handle, struct inode *inode,
>  	 * This is because the extent is only converted to written state
>  	 * after the data has been persisted.
>  	 */
> -	new_disksize =3D is_disksize_grow ? i_size : min(end, i_size);
> -	if (new_disksize > ei->i_disksize) {
> +	target_disksize =3D is_disksize_grow ? i_size : min(end, i_size);
> +	if (target_disksize > ei->i_disksize) {
> +		old_disksize =3D ei->i_disksize;
>  		trace_ext4_iomap_wb_update_disksize(inode, end, i_size,
> -				ei->i_disksize, new_disksize, is_disksize_grow);
> -		WRITE_ONCE(ei->i_disksize, new_disksize);
> +				old_disksize, target_disksize,
> +				is_disksize_grow);
> +		WRITE_ONCE(ei->i_disksize, target_disksize);
> +		ret =3D ext4_mark_iloc_dirty(handle, inode, &iloc);
> +		if (ret)
> +			WRITE_ONCE(ei->i_disksize, old_disksize);
> +	} else {
> +		brelse(iloc.bh);
>  	}
>  	up_write(&ei->i_data_sem);

[Severity: Medium]
Does holding exclusive i_data_sem across ext4_mark_iloc_dirty() on all
extending ioends regress append write concurrency?

Previously i_data_sem was dropped before dirtying the inode.  Now even
normal healthy !is_disksize_grow completions hold exclusive i_data_sem
across inode checksum computation, SB_LAZYTIME sibling inode updates,
jbd2_journal_dirty_metadata(), and (when crossing 2 GiB) locking the
superblock buffer in ext4_do_update_inode(), stalling concurrent
buffered append writers taking down_write(&ei->i_data_sem) in
ext4_da_map_blocks().

[ ... ]

> @@ -751,8 +846,12 @@ void ext4_iomap_end_bio(struct bio *bio)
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
Can a stale pre-truncate grow bio completing with bi_status =3D=3D 0 clear a
newly installed EXT4_STATE_DISKSIZE_GROW_FAILED state?

Unlike ext4_iomap_fail_disksize_pending(), which returns early when the
pending bit is already clear, ext4_iomap_clear_disksize_pending() clears
both bits even when only the failed bit is set:

CPU0 (truncate down)              <softirq> (stale grow bio)
/* in-flight grow bio for old EOF */
ext4_setattr()
  /* newsize <=3D i_disksize: skips sync */
  ext4_truncate_down()
    ext4_iomap_clear_disksize_pending()
    /* mark_inode_dirty/journal_stop fails */
    ext4_iomap_mark_disksize_failed()
                                  ext4_iomap_end_bio()
                                    ext4_iomap_clear_disksize_pending()
                                      <-- clears failed bit

That leaves the inode unblocked while unzeroed bytes remain in the
truncated tail block on disk, allowing subsequent extending direct I/O
to expose stale data.  Having bio completion require the pending bit to
be set before clearing both bits, mirroring
ext4_iomap_fail_disksize_pending(), would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224100229.7992=
3-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
