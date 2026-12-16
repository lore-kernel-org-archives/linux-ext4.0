Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420114;
	b=OvZ+lB2zIr54YYQFgu4OgYuxzE0HhtxxQyjluIajjtbebh/gneeDGaGt3wlXEzYzxyfI
	 bycu6AkE81bWE4VTontkWVGpeT7Fx+aKDbEJb6UIVLAxEczKfMgpm22r86ijvpNnULOq2
	 cxxiM7QqVGZC/LarNYVMYrRbGVlwj251ZSB0mTx7/ZQ7v+J5OA5GHHcpXxGPKfctVcDws
	 yYoOW53qrV8DrFoKt+OZEjjsXIlQrVl6OyAanf2UapIi0r6v7dznCxSs+ow2hvpwbHn3S
	 xmeEvgt5qvjnyU7TJ9Cq7MEufzt4HdY+7uuLBj9Tlxxd5KiDWgWU2eQ30w/ZEtO7x7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420114;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=xNs4gGu0IwOdoYLzS87c6xg5mzaM0B72QHezzNxHDMQ=;
	b=MsepVhz8BfE6bo6uOpQihhJEWzqciJ+RONQpqjsAHW1OxaaW8dnL7x6dfTfgSSf0CYxr
	 7JdFPB6/EbsU+QUXJBdJY4+2NJRVzkK1i9nXeho9oWWQYELtQu3eBSrLP+oTZhTBGoYEy
	 7b0liI9OOrkv8xHObZjGOLODnwUy3pJdDsgDZfkEbyP4+6qoVir71OtsA7NC/V9nOwf/a
	 j0hSEvLNOuTiw8yvoyLXvY+kw7EDSnpfcKE9lPKumzPruHONSo7O3FiwmkH5wL5lC6Bgg
	 cpDPhhaXdJuieM7sNbqq0ZnizpzAwagIFaU8nsdQZY0YFri9TF0ILDUE2YCngWtAt/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XoqJRjBG;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yfRhY1Ef;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Pe1yueVK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+VK4h4qR;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF18606A31D;
	Wed, 16 Dec 2026 11:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XoqJRjBG;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yfRhY1Ef;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Pe1yueVK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+VK4h4qR
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D8FDC1F7A4;
	Wed, 16 Dec 2026 11:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797420111; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xNs4gGu0IwOdoYLzS87c6xg5mzaM0B72QHezzNxHDMQ=;
	b=XoqJRjBGbV4mLuykXp4LpGfphISRsoCNWJjjnYE4K/4AWHYT7FwK8BoIeY42wLKTgiCoV2
	2wKML+o2EEZTXrJ+OKdulAtauwZCV6QOJXadq3EGcFZr5nLtUeF8068Ks8WW7nIblEzQjv
	ue5+X4wLvEleD4kbk+a7uzomD/7oywY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797420111;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xNs4gGu0IwOdoYLzS87c6xg5mzaM0B72QHezzNxHDMQ=;
	b=yfRhY1EfZDanJx5FWtulvy3N0C5gxgc2/oT/Z9ekBhyIe6/CRIM9aQf+U9pkTkWukkXqAH
	Z5vsTokXC21J07Dw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Pe1yueVK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=+VK4h4qR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797420109; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xNs4gGu0IwOdoYLzS87c6xg5mzaM0B72QHezzNxHDMQ=;
	b=Pe1yueVKQ9d4tGuYsirO5E1BC0c1M+RjFXs7pvMLoDI+K0ZH+MWara2iHwyz38NM1uUpl3
	GrE5bFhy+pmbo/HuVmLwFEfDegppDk5aAuYLTanKNFVD7hzU/G46L96U6QB5Tqgy2JUmc6
	P5l5WcE9EWtmxZG82+qKyuuK3u5hHMg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797420109;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xNs4gGu0IwOdoYLzS87c6xg5mzaM0B72QHezzNxHDMQ=;
	b=+VK4h4qRGAhSxGwfFkaOIPA5lgWLdwLpLUfdGp5kpk3FSin+5NIPnoGQACbHyx7n1PMmP0
	zT2IgICnEMD9SABA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B4C2713408;
	Wed, 16 Dec 2026 11:21:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id kAN+KU10ImsWYgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 11:21:49 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 4D0F511EB60; Wed, 16 Dec 2026 12:21:49 +0100 (CET)
Date: Wed, 16 Dec 2026 12:21:49 +0100
From: Jan Kara <jack@suse.cz>
To: Diangang Li <lidiangang@bytedance.com>
Cc: Jan Kara <jack@suse.cz>, Diangang Li <diangangli@gmail.com>, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, tytso@mit.edu, linux-fsdevel@vger.kernel.org, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH 0/2] ext4: avoid synchronous writeback wait in
 ext4_nonda_switch()
Message-ID: <izbp5kykybeik75wgxbuv3obwraxnmbvaxca3bbaham54v6foy@hi7jkt3p52gj>
References: <20261207141250.120253-1-diangangli@gmail.com>
 <7vhdc53wisqb4bqivjkrns4vklbzgy2xcdisemcx3xcf7ax6kq@hq7vscgczdnz>
 <3326e364-547d-4992-bd2d-8c6341995420@bytedance.com>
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
In-Reply-To: <3326e364-547d-4992-bd2d-8c6341995420@bytedance.com>
X-Rspamd-Queue-Id: D8FDC1F7A4
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-9.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	MX_GOOD(-0.01)[];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,zeniv.linux.org.uk,kernel.org,mit.edu,vger.kernel.org];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,bytedance.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Spam-Level: 
X-Spam-Score: -9.21

On Wed 16-12-26 15:58:39, Diangang Li wrote:
> On 2026/12/15 23:39, Jan Kara wrote:
> > On Mon 07-12-26 22:12:48, Diangang Li wrote:
> >> From: Diangang Li <lidiangang@bytedance.com>
> >>
> >> On nearly full ext4 filesystems, ext4_nonda_switch() calls
> >> try_to_writeback_inodes_sb(), which waits synchronously on a
> >> tagged_writepages=1 (LONG_MAX chunk) writeback work item while callers
> >> hold inode->i_rwsem or mmap_lock.  With a large dirty file on a nearly
> >> full disk, writers can stall for minutes and block unlink() trying to
> >> free space.
> >>
> >> This series exports wakeup_flusher_threads_bdi() and switches
> >> ext4_nonda_switch() to use it for async writeback instead.
> > 
> > No, this is going to result in hitting ENOSPC too early in quite some
> > cases. In particular there's no guarantee any writeback will happen with
> > wakeup_flusher_threads_bdi() - that depends solely on dirty limits etc.,
> > not on amount of free space vs dirty data on the fs.
> 
> Hi Jan,
> 
> Thanks for your review.
> 
> wakeup_flusher_threads_bdi() actually goes through wb_start_writeback()
> and sets WB_start_all rather than starting background writeback. In
> wb_check_start_all(), the work item has for_background = 0 and
> for_kupdate = 0, so wb_writeback() does not check wb_over_bg_thresh()
> and flushes dirty pages regardless of dirty limits.

Oh, right. Thanks for correcting me, I forgot we've added this style of
writeback. OK, then your approach makes sense. Let me look again.

								Honza

> 
> Commit c8afb44682fc ("ext4: flush delalloc blocks when space is low")
> also originally intended an async kick when writeback_inodes_sb() was
> still async, before commit 3c4d716538f3 ("writeback: queue work on
> stack in writeback_inodes_sb") made it wait on stack. And since commit
> 71d4f7d03214 ("ext4: remove metadata reservation checks"), delalloc
> reserves data clusters 1:1 while metadata uses s_resv_clusters, so
> flushing delalloc moves clusters from dirty to allocated without
> freeing extra data space.
> 
> Without synchronous throttling, the main difference I see is that a
> fast writer outrunning the flusher hits 2 * free_clusters < 3 *
> dirty_clusters earlier (e.g. at 2/3 full) and falls back to
> non-delalloc sooner, where fragmented writes lose delalloc coalescing
> and allocate extra extent blocks from non-reserved space. Is that the
> early -ENOSPC case you had in mind, or is there another scenario?
> 
> > 
> > But I agree that try_to_writeback_inodes_sb() could be stalling one process
> > for too long, in particular if there's some cgroup IO throttling involved.
> > Maybe we could just do a variant of try_to_writeback_inodes_sb() that
> > submits only some amount (say 64M) of data so that the submission time is
> > reasonably limited. Would that fix your issue?
> > 
> 
> On nearly full ext4 disks in production (2 TiB-RAM hosts where 24-174
> GiB dirty on a full disk is still below dirty_background_ratio, and
> near-full writeback drops to ~30-50 MB/s), we hit two stalls:
> 
> 1) A writer holding inode->i_rwsem stalls for 5-54 minutes in
> wb_wait_for_completion(), blocking unlink() trying to free space.
> 
> 2) An unrelated small writer (e.g. an agent writing a few hundred
> bytes) gets tied via bdi_split_work_to_wbs() to another cgroup's idle
> dirty wb and sleeps in D state for >300s.
> 
> A 64M variant of try_to_writeback_inodes_sb() would bound a single folio 
> wait to ~2s and help with small writes, but two issues remain in our
> production case:
> 
> 1) On the default buffer_head path, generic_perform_write() calls
> ext4_da_write_begin() -> ext4_nonda_switch() for every folio while
> holding inode->i_rwsem. Below dirty_background_ratio, 
> WB_writeback_running clears right after each 64M (~2s) chunk, so a large 
> write spanning many folios still waits ~2s per folio back-to-back under 
> inode->i_rwsem and blocks unlink() for tens of seconds to minutes.
> 
> 2) With rq_qos cgroup throttling (blk-iocost / blk-iolatency), if a
> heavily throttled wb is the only dirty wb on the bdi,
> bdi_split_work_to_wbs() still assigns the full 64M to it and stalls an
> unrelated writer under i_rwsem/mmap_lock while the flusher sleeps in
> rq_qos_throttle().
> 
> wakeup_flusher_threads_bdi() avoids both stalls completely while still 
> starting writeback via WB_start_all regardless of dirty limits. Given 
> that WB_start_all does not depend on dirty limits, does keeping 
> wakeup_flusher_threads_bdi() make sense to you?
> 
> Best Regards,
> Diangang
> 
> > 								Honza
> > 
> >> Tested with CONFIG_EXT4_FS=m build, ext4 KUnit (562/562 passed,
> >> including ext4_nonda_switch_test), xfstests ENOSPC/delalloc cases
> >> (generic/015, 083, 102, 127, 224, 231, 273, 274, 275, 324 and ext4/033
> >> on 4k ext4; ENOSPC/delalloc subset on bigalloc), and a 20 GiB 40 MB/s
> >> QEMU reproducer:
> >>
> >>    unpatched: writer hung >92s at 50% full (6737 MiB dirty) in
> >>               ext4_nonda_switch() -> wb_wait_for_completion();
> >>               small write in another cgroup and unlink() both timed out
> >>               (>45s).
> >>    patched:   writer filled to 99.92% (18666 MiB dirty) and hit ENOSPC
> >>               in 12.1s; small write in another cgroup returned ENOSPC in
> >>               0.1 ms; unlink() finished in 25.4s; no hung tasks.
> >>
> >> Diangang Li (2):
> >>    writeback: export wakeup_flusher_threads_bdi()
> >>    ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
> >>
> >>   fs/ext4/inode.c   | 2 +-
> >>   fs/fs-writeback.c | 1 +
> >>   2 files changed, 2 insertions(+), 1 deletion(-)
> >>
> >> -- 
> >> 2.39.5
> >>
> >>
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
