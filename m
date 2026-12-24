Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111216;
	b=bFSBIlb936X2CRqy1Q6GII3s7YpIMYzRDk95Fmgg9kRKDmwOxiWtlWPK0p66hOfmfsgn
	 vTl9hmLNnOxlUnota+PbPpZ8OvsPQbf4KQRCidFSdefb/hQ/nE+BINvfWfSBDKjq5ixk3
	 BO2wBri5IVC0hcV6SzZ/QdMda0OhEafPw20owoalQbVDGX1KaEa4h9oZzXOt59gPzibnG
	 pL3K7LgiGDQvUbxGY4PVg3hACtOVbXJjOeWpVUQSM8cpLLGyn0GuQ/BW+LWXVS2QYIX9N
	 gW7G4QPAoq2oTqgHUwzcIghC/k59KVBOdcpwkbEyFEpgAJikW+slzP+X6dx1BcTuO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Rvsbipgbv1XkXbrNBISbfDTeH3h48uIEGE+UXd5yho=;
	b=1mty5Km2ahGQaKGRnePONYye2N4GWQQlhR7zfmgb/ocefekLMeR9anYEhfz9iWJFjHow
	 fBHz3IvMa7vm9iarA8A+FEzyC5QpIJcgGh4NckF6xQEkKyAfywyqHWLsQzzMcwtQ2xuXq
	 0qraLIQOXS/Zzb9xXOgoT8TOlo1uGWPP3XXMe+idB5VjRG4LoPlDQKNalWr1klaZ74cvE
	 6j1PpJV2ZTFq8U+zF9ayfalKXPezccHm7DP1q7VxIaoS7AMkkk0tlD3dF9fj9D4tx3XRd
	 0InHgsdvTW+TCSwFUHzJWYqjwFPslQSUx4byMEuJSZOrHCBvIHRTLnTDKe98uqksYiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVacp0oY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13ED8606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 11:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVacp0oY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 893A61F000D9;
	Thu, 24 Dec 2026 11:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111215;
	bh=6Rvsbipgbv1XkXbrNBISbfDTeH3h48uIEGE+UXd5yho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PVacp0oYsSTLM2+FgcSNuUpV6Y2nw4oyWkqQvlyoC2bHfuEQ3voXamgEY7zXMP8kZ
	 4a6jfp2ZZ31g8KI3QWiZjq+hKU5FLfFpuFAPsECeB+pumci8kQFEzwxdo0ySyZfOts
	 tPuXpwMLmtCJfBXC/IzWEiIE19gjS8PxPygEEYaqRuPBzyB5SGBMj81DHAP87Y9xYj
	 eajkxXrAUFsqlU9Wo8Dt0n6nr4LRebMvoNQx/97jRdRhJeNoSwBanLk28NyNdf7vNv
	 o7e14V55Ml2xi9UpC4N2TdZQ48FJNBq4AytJcpW5+08DP4M1fWSkQBOmce6JPgt5Mh
	 SDSygk5yoLqqA==
Message-ID: <sashiko-outbox-287227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10] ext4: keep disksize grow blocked on failed zeroed
 EOF writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224105354.33877-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224105354.33877-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 11:20:13 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ext4: ext4_iomap_recover_zeroed_eof() races with in-flight
  writeback
- [Medium] ext4: __ext4_remount() ignores FAILED inodes on read-only
  remount
- [Medium] ext4: ext4_setattr() checks !orphan instead of !shrink on
  nojournal mounts
- [Medium] ext4: leaked s_disksize_failed_inodes entry on
  ext4_journal_stop() error
- [Medium] ext4: global xarray lock contention and slab churn on healthy
  EOF zeroing
- [Medium] ext4: TOCTOU races and transient flag clear when disabling
  buffered_iomap
- [Medium] ext4: unbounded s_inode_list_lock hold in
  ext4_has_disksize_failed_inodes()
--

commit e0e1f1035dcbbd0b01c8aace3fe41ee65dc48ed6
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow blocked on failed zeroed EOF writeback

This commit adds an EXT4_STATE_DISKSIZE_GROW_FAILED inode state and
recovery path so that a failed zeroed EOF writeback keeps i_disksize
growth blocked instead of clearing the pending state.  It also tracks
evicted failed inodes in a per-superblock xarray and prevents disabling
buffered_iomap while EOF zeroing is active or failed.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..e7699657ac6ab 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
[ ... ]
> @@ -192,6 +296,208 @@ unsigned int ext4_iomap_get_disksize_pending_range(=
struct inode *inode,
[ ... ]
> +	/*
> +	 * Set EXT4_STATE_DISKSIZE_ZEROING under xa_lock before reserving so a
> +	 * concurrent ext4_iomap_finish_ioend() cannot release the slot before
> +	 * PENDING or FAILED is armed.
> +	 */
> +	xa_lock(&sbi->s_disksize_failed_inodes);
> +	ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_ZEROING);
> +	xa_unlock(&sbi->s_disksize_failed_inodes);
> +
> +	ret =3D xa_reserve(&sbi->s_disksize_failed_inodes, inode->i_ino,
> +			 GFP_NOFS);
[ ... ]
> +static void ext4_disksize_failed_clear(struct inode *inode)
> +{
> +	struct ext4_sb_info *sbi =3D EXT4_SB(inode->i_sb);
> +	void *old;
> +
> +	if (likely(xa_empty(&sbi->s_disksize_failed_inodes)))
> +		return;
> +	old =3D xa_erase(&sbi->s_disksize_failed_inodes, inode->i_ino);
> +	if (old)
> +		atomic_dec(&sbi->s_disksize_failed_count);
> +}

[Severity: Medium]
Will pre-reserving slots in sbi->s_disksize_failed_inodes on healthy EOF
zeroing and unaligned shrinks serialize inode evictions across the whole
superblock?

ext4_block_iomap_zero_range() and ext4_truncate_down() call
ext4_disksize_failed_reserve() on every healthy unaligned operation, even
when the EOF block is a hole or unwritten extent.  Each call acquires the
global xa_lock multiple times and allocates xa_node objects for
XA_ZERO_ENTRY, which makes xa_empty(&sbi->s_disksize_failed_inodes) false
until the pending EOF writeback finishes.  While that entry exists, every
ext4_evict_inode() on the superblock falls through xa_empty() in
ext4_disksize_failed_clear() and contends on xa_lock via xa_erase().

In addition, ext4_truncate_down() calls ext4_disksize_failed_try_release()
right after ext4_disksize_failed_unreserve(), taking xa_lock redundantly
whenever another inode holds an entry in the xarray.

[ ... ]

> @@ -4579,6 +5005,18 @@ static int ext4_iomap_writepages(struct address_sp=
ace *mapping,
>  	if (unlikely(ret))
>  		return ret;
> =20
> +	/*
> +	 * While EXT4_STATE_DISKSIZE_GROW_FAILED is set, do not flush dirty
> +	 * folios so periodic writeback or sync(2) cannot clear PG_dirty and
> +	 * leave unwritten extents unconverted above the blocked i_disksize.
> +	 * Record the error on the mapping so syncfs(2) and RO remount observe
> +	 * the failure.
> +	 */
> +	if (unlikely(ext4_state_disksize_failed(inode))) {
> +		mapping_set_error(mapping, -EIO);
> +		return -EIO;
> +	}

[Severity: Medium]
Does mapping_set_error() actually make a read-only remount observe the
failure?

In __ext4_remount(), the SB_RDONLY path calls sync_filesystem(sb) and then
sets SB_RDONLY and marks the filesystem clean via
ext4_mark_recovery_complete() without checking
ext4_has_disksize_failed_inodes(sb) or sb->s_wb_err.  sync_filesystem()
discards per-inode writepages errors from writeback_inodes_sb() and
sync_inodes_sb(), and ext4_sync_fs() does not check sb->s_wb_err either.
A mount -o remount,ro therefore succeeds while failed inodes still have
unflushed dirty folios and remain permanently unreadable across the failed
EOF block on the read-only mount.

[ ... ]

> @@ -4956,122 +5431,337 @@ static int ext4_block_zero_range(struct inode *=
inode,
[ ... ]
> +			ext4_copy_folio_block(tmp_folio, folio,
> +					      offset_in_folio(folio,
> +							      block_start),
> +					      blocksize);
> +			if (isize < block_end) {
> +				loff_t zero_from =3D max(pstart, isize);
> +
> +				folio_zero_range(tmp_folio,
> +						 zero_from - block_start,
> +						 block_end - zero_from);
> +			}
> +			cached =3D true;
> +		}
> +		folio_unlock(folio);
> +		folio_put(folio);
> +	}
> +
> +	if (!cached) {
> +		ret =3D ext4_iomap_recover_bio(inode, map.m_pblk, tmp_folio,
> +					     blocksize, REQ_OP_READ);
> +		if (ret) {
> +			folio_put(tmp_folio);
> +			return ret;
> +		}
> +		folio_zero_range(tmp_folio, pstart - block_start, plen);
> +	}
> +
> +	ret =3D ext4_iomap_recover_bio(inode, map.m_pblk, tmp_folio, blocksize,
> +				     REQ_OP_WRITE | REQ_SYNC);

[Severity: High]
Can ext4_iomap_recover_bio() race with an in-flight ext4_iomap_writepages()
and overwrite newer mmap data on disk with stale contents?

ext4_iomap_writepages() checks ext4_state_disksize_failed(inode) only before
entering iomap_writepages(), and ext4_iomap_recover_zeroed_eof() unlocks the
cached folio without taking ext4_writepages_down_write(sb) or
write-protecting PTEs before submitting the recovery bio:

CPU0                                  CPU1
ext4_iomap_writepages()
  ext4_state_disksize_failed() =3D=3D 0
  iomap_writepages()
                                      ext4_truncate_down() fails
                                        ext4_iomap_mark_disksize_failed()
                                      ext4_iomap_recover_zeroed_eof()
                                        copy old data from folio to tmp_fol=
io
                                        folio_unlock(folio)
                                      mmap writes new data into folio
  lock folio, clear PG_dirty
  submit writeback bio (new data)
                                      ext4_iomap_recover_bio() (old data)
                                        <-- overwrites new data on disk

If the recovery bio completes after the writeback bio, old data overwrites
the newer data on disk while PG_dirty is already cleared, causing silent
data loss.

Similarly, if the proactive pending EOF flush in ext4_iomap_writepages()
fails asynchronously after iomap_writepages() has started, the writeback
loop keeps clearing PG_dirty and submitting unwritten-extent folios above
the blocked i_disksize whose ioends then fail extent conversion with -EIO.

[ ... ]

> +	ret =3D ext4_iomap_clear_failed_and_update_disksize(inode);
> +	if (!ret)
> +		ext4_disksize_failed_try_release(inode);
> +	return ret;
> +}

[Severity: Medium]
Can this leak the inode's s_disksize_failed_inodes entry and
s_disksize_failed_count when ext4_journal_stop() fails?

ext4_iomap_clear_failed_and_update_disksize() clears
EXT4_STATE_DISKSIZE_GROW_FAILED as soon as ext4_mark_iloc_dirty() succeeds
(or when isize <=3D ei->i_disksize), before calling ext4_journal_stop().  If
ext4_journal_stop() returns an error, both call sites in
ext4_iomap_recover_zeroed_eof() skip ext4_disksize_failed_try_release()
because ret is non-zero.  Since the failed state is already clear, later
recovery or sync calls return early and the xarray entry stays leaked for
the cached lifetime of the inode, blocking remount with nobuffered_iomap.

Calling ext4_disksize_failed_try_release() unconditionally after
ext4_iomap_clear_failed_and_update_disksize() avoids the leak because it
rechecks active state under xa_lock.

[ ... ]

> @@ -7265,15 +8044,75 @@ int ext4_setattr(const struct mnt_idmap *idmap, s=
truct dentry *dentry,
[ ... ]
> +		if (error && eof_zero_err && !orphan) {
> +			if (!retried_failed &&
> +			    ext4_state_disksize_failed(inode)) {
> +				retried_failed =3D true;
> +				if (!dio_waited) {
> +					inode_dio_wait(inode);
> +					dio_waited =3D true;
> +				}
> +				goto retry_truncate;
> +			}
> +			return error;
> +		}

[Severity: Medium]
Should this check !shrink instead of !orphan so shrinking truncates on
nojournal mounts do not take the retry path?

On a nojournal mount, ext4_truncate_down() never sets *orphan =3D 1 because
ext4_handle_valid(handle) is false, even after shrinking i_size and
i_disksize and marking the inode dirty.  If __ext4_truncate() then fails
EOF zeroing with EXT4_STATE_DISKSIZE_GROW_FAILED set, ext4_setattr() jumps
to retry_truncate with stale oldsize and shrink still set, skips recovery
because attr->ia_size > ei->i_disksize is false, and on a second failure
returns error directly without calling ext4_std_error().  That leaves the
filesystem with shrunk on-disk i_size and unfreed blocks beyond EOF without
marking EXT4_ERROR_FS.

[ ... ]

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..86b9dc3ed85c5 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
[ ... ]
> @@ -6701,6 +6708,28 @@ struct ext4_mount_options {
>  #endif
>  };
> =20
> +static bool ext4_has_disksize_failed_inodes(struct super_block *sb)
> +{
> +	struct ext4_sb_info *sbi =3D EXT4_SB(sb);
> +	struct inode *inode;
> +	bool busy =3D false;
> +
> +	if (atomic_read(&sbi->s_disksize_failed_count) > 0 ||
> +	    !xa_empty(&sbi->s_disksize_failed_inodes))
> +		return true;
> +
> +	spin_lock(&sb->s_inode_list_lock);
> +	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
> +		if (ext4_inode_iomap_disksize_tracking(inode) &&
> +		    ext4_state_disksize_grow_active(inode)) {
> +			busy =3D true;
> +			break;
> +		}
> +	}
> +	spin_unlock(&sb->s_inode_list_lock);
> +	return busy;
> +}

[Severity: Medium]
Can this unbounded walk of sb->s_inodes under sb->s_inode_list_lock trigger
softlockups or stall inode allocations and evictions?

On any healthy mount where s_disksize_failed_inodes is empty, disabling
buffered_iomap walks every cached inode on the superblock without checking
need_resched() or dropping sb->s_inode_list_lock, unlike VFS walkers such as
evict_inodes().  With millions of cached inodes, holding this global
spinlock for the full scan blocks concurrent inode_sb_list_add() and
inode_sb_list_del() across all CPUs.

[ ... ]

> @@ -6806,6 +6835,15 @@ static int __ext4_remount(struct fs_context *fc, s=
truct super_block *sb)
>  		goto restore_opts;
>  	}
> =20
> +	if ((old_opts.s_mount_opt2 & EXT4_MOUNT2_BUFFERED_IOMAP) &&
> +	    !test_opt2(sb, BUFFERED_IOMAP) &&
> +	    ext4_has_disksize_failed_inodes(sb)) {
> +		ext4_msg(sb, KERN_ERR,
> +			 "can't disable buffered_iomap with active or failed EOF zeroing");
> +		err =3D -EBUSY;
> +		goto restore_opts;
> +	}

[Severity: Medium]
Can concurrent EOF zeroing or eviction slip past
ext4_has_disksize_failed_inodes(), and can concurrent inode lookups observe
EXT4_MOUNT2_BUFFERED_IOMAP transiently cleared when remount returns -EBUSY?

Remount holds sb->s_umount, which does not exclude concurrent writes,
truncates, or eviction.  ext4_has_disksize_failed_inodes() checks
s_disksize_failed_inodes before walking sb->s_inodes, so an inode can fail
and be removed from sb->s_inodes in evict() before ext4_evict_inode()
records it in the xarray:

CPU0                                  CPU1
ext4_has_disksize_failed_inodes()
  xa_empty(s_disksize_failed_inodes)
                                      evict()
                                        inode_sb_list_del(inode)
  walk sb->s_inodes (misses inode)
                                        ext4_evict_inode()
                                          ext4_disksize_failed_record()
  return false  <-- remount succeeds with failed inode

The walk also ignores EXT4_STATE_DISKSIZE_ZEROING and misses inodes that
start EOF zeroing after being scanned.  Finally, __ext4_remount() runs
ext4_apply_options() and drops s_writepages_rwsem before calling
ext4_has_disksize_failed_inodes(), so concurrent __ext4_iget() calls during
the scan instantiate inodes without EXT4_STATE_BUFFERED_IOMAP even if
remount fails with -EBUSY and jumps to restore_opts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224105354.3387=
7-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
