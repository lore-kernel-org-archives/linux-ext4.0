Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999154;
	b=igzI+GpYR3PaKMq1okGUhfqJkPUiPXenMtBnKDvnmsUhUJyYX4HX8otmnyWZBAq+d7AE
	 KXZa+zaGe6kyRkztqkLMX+G0uUQqSqVKpIBr15RhYawjYb2BuM9vP0dfYJHVnEozOyXLj
	 lFywfgcsBVQPx5gC9CGpxXzxPS0HaJzgVT39dFxsBNdQRKeQrdW144N63z74tPAayatSy
	 iUXl4kyGRXPiXGEsXoegEWliv/bzbvjsGFr5dU7Ar/5x/4NV3GaXGHLnARZ98fqGLiiMF
	 3IQl2t+Uk0XhAhlf+BeKNyq5pOy6VLRHBXncWINn7vpm36oy2JpJAfXyJcxJdDzdTYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999154;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=8JHYiwTBquzbcVJyJ6UI9nVQWyoNRm6g4etafJt1TAM=;
	b=ZZnsZx6H/3cVDwtM954/VNc6rv/6NoiWoPpdTPH5SN3yI2tQWvMbl7QLpVfuZ6rMqYhu
	 WRhD0lxarbMhH+ZlBO6uy1Th/ZbVX3u5ESvbFgL/put22EMH+ZiP+mtzBoAEbHNdTvQGM
	 7qtTtIVI7hFYKg3vAmZ9mPQ1q4YLgm/WIE/E3jUfHWozIV4eT8Uey+5oTpAM8Xr/6rkJO
	 guzhR4dWHR9Y0HI9z40xobRejGiKcpCwjFrc+9pxvZy51s3CR5rwre1BsGhS4Xc+quE+w
	 Xz9Hx8TogurCDtzQhMm83z9jsEsmtVaROg8cSHFRx7XqzKYAFP3pJhXziaAHGVAa9mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iOcRZ6HK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O6F3+eQf;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iOcRZ6HK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O6F3+eQf;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C63606A31D;
	Fri, 11 Dec 2026 14:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iOcRZ6HK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O6F3+eQf;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iOcRZ6HK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O6F3+eQf
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id BF7761F7C3;
	Fri, 11 Dec 2026 14:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796999151; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8JHYiwTBquzbcVJyJ6UI9nVQWyoNRm6g4etafJt1TAM=;
	b=iOcRZ6HKqRUpl9gmzU85z3uJ07stkOSl+rE8/zNuNxEtBllfumMfxdGkk4Rk/mGSvP9tp0
	IgVXMSfrpXWlv4BmbEZ8Ieu9lj0dq2eLtQeUyBD5Jl21zykyr0GmXqWEguM35ao/5MRSss
	IlNdRaQEOpRdo3j526osv/k7whZAk/M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796999151;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8JHYiwTBquzbcVJyJ6UI9nVQWyoNRm6g4etafJt1TAM=;
	b=O6F3+eQfkgbsvyY9jQIBBCtnnJHECTUFR1p0P+/OD1kVm8bQ7WD1UG/2nP2IZqBIdLO1BU
	MnwSbCWi4TLlx6AA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=iOcRZ6HK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=O6F3+eQf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796999151; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8JHYiwTBquzbcVJyJ6UI9nVQWyoNRm6g4etafJt1TAM=;
	b=iOcRZ6HKqRUpl9gmzU85z3uJ07stkOSl+rE8/zNuNxEtBllfumMfxdGkk4Rk/mGSvP9tp0
	IgVXMSfrpXWlv4BmbEZ8Ieu9lj0dq2eLtQeUyBD5Jl21zykyr0GmXqWEguM35ao/5MRSss
	IlNdRaQEOpRdo3j526osv/k7whZAk/M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796999151;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8JHYiwTBquzbcVJyJ6UI9nVQWyoNRm6g4etafJt1TAM=;
	b=O6F3+eQfkgbsvyY9jQIBBCtnnJHECTUFR1p0P+/OD1kVm8bQ7WD1UG/2nP2IZqBIdLO1BU
	MnwSbCWi4TLlx6AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8ABAC134B2;
	Fri, 11 Dec 2026 14:25:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id I/aBGO8HHGtyBQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 11 Dec 2026 14:25:51 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 07AEDCA207; Fri, 11 Dec 2026 15:25:51 +0100 (CET)
Date: Fri, 11 Dec 2026 15:25:50 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org, 
	Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>, 
	Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [RFC/Question] ext4: should writeback clear pre-existing dirty
 folios in emergency state?
Message-ID: <mahuzcnbhwemfi2ulajerjfsebmo7ktc57gojsaycxtcvbwsir@adwt4l4ygpji>
References: <20261210121541.1588704-1-sunjunchao@bytedance.com>
 <6a2ec228-4da0-4f46-aec9-b1205753e5d5@huaweicloud.com>
 <5eb52846-5a3a-495e-9080-299db585e74b@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5eb52846-5a3a-495e-9080-299db585e74b@bytedance.com>
X-Rspamd-Queue-Id: BF7761F7C3
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-8.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	SUBJECT_ENDS_QUESTION(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	MX_GOOD(-0.01)[];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,bytedance.com:email]
X-Spam-Level: 
X-Spam-Score: -8.21

On Fri 11-12-26 11:40:38, Julian Sun wrote:
> On 12/11/26 11:28 AM, Zhang Yi wrote:
> > On 12/10/2026 8:15 PM, Julian Sun wrote:
> >> Hi all,
> >>
> >> We recently ran into an issue in production where ext4 still allowed new
> >> dirty pages to be created after turning read-only on error, which has
> >> already been fixed upstream by Baokun Li's series [1].
> >>
> >> That led me to wonder about a related question: what should happen to
> >> *pre-existing* dirty folios that are already in the page cache when ext4
> >> enters an emergency state (EXT4_FLAGS_SHUTDOWN or EXT4_FLAGS_EMERGENCY_RO)?
> >>
> > 
> > Hi Julian,
> > 
> > IIRC, this topic was discussed before, ext4 does this intentionally,
> > because we wants users to be able to recover as much data as possible
> > when the filesystem goes into emergency state. That is, users can read
> > and back up data from the dirty pagecache, reducing the possibility of
> > data loss. Then there was a hope to have an independent switch to let
> > users choose to give up this part of the data, but it seems this has
> > never been implemented. Maybe Ted and Jan can provide more details and
> > thoughts. :)
> 
> Hi Yi,
> 
> Thanks for the explanation. That makes sense: if we cleared PG_dirty
> and only kept PG_uptodate (as XFS/iomap currently does), kswapd could
> reclaim those clean folios under mild memory pressure and subsequent
> reads would silently fall back to stale on-disk data (or zeroes for
> punched delalloc). Keeping them pinned under EXT4_FLAGS_EMERGENCY_RO
> unless explicitly opted out is reasonable.
> 
> However, what about EXT4_FLAGS_SHUTDOWN? Once the filesystem enters
> shutdown (e.g. via EXT4_IOC_SHUTDOWN or surprise device removal),
> ext4_file_open(), ext4_file_read_iter(), ext4_file_splice_read(), and
> ext4_file_mmap_prepare() all return -EIO directly, so users can no
> longer read and back up those dirty folios anyway.
> 
> In that case, would it make sense to distinguish the two states
> (similar to how F2FS drops dirty pages on shutdown but keeps them under
> errors=remount-ro): clear dirty folios on EXT4_FLAGS_SHUTDOWN, while
> keeping them pinned on EXT4_FLAGS_EMERGENCY_RO (unless an explicit
> switch is added)?

Yeah, so I have no problem with dropping dirty flags from folios when the
fs is shutdown. In fact doing that from ext4_writepages() before returning
the error would be probably the most logical and easy to implement.

								Honza


> 
> Looking forward to Ted's and Jan's thoughts as well.
> 
> > 
> > Regards,
> > Yi.
> > 
> >> Currently, both ext4_writepages() and ext4_iomap_writepages() return
> >> -EIO/-EROFS immediately when ext4_emergency_state(sb) is set, without
> >> clearing PG_dirty. As a result, pre-existing dirty folios cannot be
> >> reclaimed and remain pinned in memory until all open file descriptors
> >> are closed and the inodes are evicted. I reproduced this locally after
> >> forced shutdown / emergency RO: large amounts of pre-existing dirty
> >> pages stay pinned across background writeback and sync, and can trigger
> >> memcg or system OOM under memory pressure.
> >>
> >> Looking at how other filesystems handle this, XFS (iomap), F2FS,
> >> NILFS2, and Btrfs all clear dirty state rather than leaving dirty
> >> folios pinned indefinitely:
> >>
> >> - XFS / iomap: xfs_vm_writepages() does not short-circuit at entry. It
> >>   calls iomap_writepages() -> writeback_iter(), which clears PG_dirty
> >>   before mapping; xfs_map_blocks() then returns -EIO on
> >>   xfs_is_shutdown(), and iomap clears per-block dirty bits and calls
> >>   mapping_set_error() while keeping PG_uptodate intact (see commits
> >>   e9c3a8e820ed "iomap: don't invalidate folios after writeback errors"
> >>   and 7ea1d9b4a840 "iomap: clear the per-folio dirty bits on all
> >>   writeback failures").
> >>
> >> - F2FS: commit db198ae0f823 ("f2fs: drop page cache after fs shutdown")
> >>   clears dirty data pages on f2fs_cp_error() to "mitigate memory
> >>   pressure of whole system, in order to keep other modules working
> >>   properly", while deliberately keeping dirty data pages in
> >>   errors=remount-ro mode (commit b62e71be2110).
> >>
> >> - NILFS2: commit 8c26c4e2694a clears all dirty pages in the mapping at
> >>   nilfs_writepages() entry when sb_rdonly(), originally because leaving
> >>   dirty pages in RO mode led to the flusher spinning indefinitely
> >>   ("flush kernel thread occupies 50% - 99% of CPU time; system can't be
> >>   shutdowned without manual power switch off").
> >>
> >> - Btrfs: commit 9b2839451dfc ("btrfs: introduce a new shutdown state")
> >>   deliberately checks btrfs_is_shutdown() inside cow_file_range(),
> >>   run_delalloc_nocow(), and compress_file_range() rather than returning
> >>   early at btrfs_writepages(), "so that dirty ranges will still be
> >>   properly cleaned without being submitted". For metadata,
> >>   write_one_eb() likewise clears dirty state and fails the bio
> >>   immediately when BTRFS_FS_ERROR() is set (commit 2618849f31e7).
> >>
> >> By contrast, ext4 (similar to exfat and ntfs3) returns early at
> >> writepages() entry and leaves dirty folios pinned. Notably, on ext4's
> >> iomap writeback path, the early return in ext4_iomap_writepages() also
> >> bypasses iomap's standard writeback-failure cleanup.
> >>
> >> Before writing a formal patch series, I'd like to get your thoughts on
> >> two questions:
> >>
> >> 1. Policy:
> >>    Should ext4 clear PG_dirty (while preserving PG_uptodate and
> >>    recording the error via mapping_set_error()) for pre-existing dirty
> >>    folios in emergency state so they become reclaimable?
> >>
> >>    And should EXT4_FLAGS_EMERGENCY_RO be treated the same as
> >>    EXT4_FLAGS_SHUTDOWN, or kept distinct like F2FS? Since
> >>    EXT4_FLAGS_EMERGENCY_RO is irreversible until unmount, pre-existing
> >>    dirty pages can never be written back anyway; keeping PG_uptodate
> >>    still lets users read/salvage cached data as long as memory is not
> >>    under pressure.
> >>
> >> 2. Mechanism (legacy ext4_writepages() vs. ext4_iomap_writepages()):
> >>
> >>    a) On the iomap path, ext4_iomap_map_writeback_range() already checks
> >>       ext4_emergency_state(sb), and ext4_iomap_writeback_range() calls
> >>       ext4_iomap_discard_folio() on error (punching delalloc and
> >>       clearing DISKSIZE_GROW_PENDING). So simply letting
> >>       ext4_iomap_writepages() enter iomap_writepages() when the mapping
> >>       still has dirty folios reuses iomap's standard error path:
> >>
> >>         ret = ext4_emergency_state(sb);
> >>         if (unlikely(ret)) {
> >>                 if (!mapping->nrpages ||
> >>                     !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
> >>                         return ret;
> >>         } else {
> >>                 ext4_iomap_wb_submit_zeroed_eof(inode, wbc);
> >>         }
> >>         /* ... proceed to iomap_writepages(&wpc) ... */
> >>
> >>       One caveat with writeback_iter() here is that while WB_SYNC_ALL
> >>       clears all tagged folios in one pass, WB_SYNC_NONE breaks on the
> >>       first error and only clears one folio per writepages() call
> >>       (which XFS also hits when folios are small or below bg_thresh).
> >>
> >>    b) On the legacy ext4_writepages() path, we cannot easily fall
> >>       through into journal handle / mpage allocation, so we would need
> >>       an explicit cleanup helper at entry, roughly:
> >>
> >>         while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
> >>                 for_each_folio(folio, &fbatch) {
> >>                         folio_lock(folio);
> >>                         if (folio->mapping != mapping ||
> >>                             !folio_test_dirty(folio)) {
> >>                                 folio_unlock(folio);
> >>                                 continue;
> >>                         }
> >>                         if (folio_test_writeback(folio)) {
> >>                                 if (wbc->sync_mode == WB_SYNC_NONE) {
> >>                                         folio_unlock(folio);
> >>                                         continue;
> >>                                 }
> >>                                 folio_wait_writeback(folio);
> >>                         }
> >>                         if (!folio_clear_dirty_for_io(folio)) {
> >>                                 folio_unlock(folio);
> >>                                 continue;
> >>                         }
> >>                         /*
> >>                          * Clear BH_Dirty / BH_Delay on folio buffers
> >>                          * and release any delalloc reservations
> >>                          * (extent status tree / s_dirtyclusters_counter).
> >>                          */
> >>                         mapping_set_error(mapping, err);
> >>                         wbc->nr_to_write -= folio_nr_pages(folio);
> >>                         folio_unlock(folio);
> >>                 }
> >>                 ...
> >>         }
> >>
> >>       Here, would you prefer bounding the cleanup by wbc->nr_to_write
> >>       under WB_SYNC_NONE, clearing the whole mapping in one go (like
> >>       nilfs_clear_dirty_pages()), or something else? And should the
> >>       legacy and iomap paths behave consistently?
> >>
> >> (As a side note, while investigating this I noticed that
> >> ext4_page_mkwrite() is missing an ext4_emergency_state() check and can
> >> still dirty folios through pre-existing writable MAP_SHARED mappings;
> >> I will send a small standalone patch for that separately.)
> >>
> >> [1] https://lore.kernel.org/all/20250122114130.229709-1-libaokun@huaweicloud.com/
> >>
> >> Thanks,
> >> Julian
> >>
> >>
> > 
> 
> Thanks,
> -- 
> Julian Sun <sunjunchao@bytedance.com>
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
