Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998381;
	b=a2soIFt+ILEhAkUYKaOfo4If6NmoGVQJ/obP3aUS8yYmjwOPAGW2a3MaIHbGK86DnOv7
	 gDSa4dU5+KX7cv7CSBQdrkc7IBJl7CUOSpSEgGvTYs3hkz5tsmtFJfW7naTKy+9a8G12B
	 XI3opXmQ5UYnA+uTj0t5ywlRGOsbD5gLEt23kxlBQJm3h7bURqwi2oYAG9mOttVV7cxa6
	 Tux0aPCDitWIN0Ely+zlMmITykz+zZv4agu+OL/claSCatIDzueGAN/jadsdvNrNyWXdp
	 c5fdXSBGk2+ASxUThwoaAyIDAXy41hLoYrNB2ZI6xliKVsKqWG55nn9P0fURnI3w7aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998381;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=ig5Nab/KvEg669qVcAVOYIPq0txyzwlpb4z7Nk/2ECU=;
	b=xw7F1xTJBMAECf9l+7mRFi7HFTKEFGJ6XOb8iw26XswLAwtrEgel+JaWRsYgQEQ/jdp7
	 ov+5dg992ANOPvgpj4sH1ZwiohVT+HXuxYwSvf2e5WxYtzm6p69PQcNFWL5YMSNKe6iua
	 eWopPRUtb3LFD12+pTTO5JcLz3jFPfULFJ4axAZoU9CXxOtejsg/f+9PGcqs9Fn/2YrDR
	 UAaZ1ludCZHd/cZxdpg11hfX/I+SuTLSbvZ89TVIDSHrrklemzrxVKjsHW9ResyfRpCZs
	 gZUn33bmNXnsG2QQk8t936SkXbTsP29iSqYP6EWwAXIuBVIeA2RdLHvKUBOIvE6Ezhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b4J+BNQu;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+7CkgBC0;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DV2Bkg4T;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oDsQZRf3;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796B7606A32F;
	Fri, 11 Dec 2026 14:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 796B7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b4J+BNQu;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+7CkgBC0;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DV2Bkg4T;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oDsQZRf3
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1D7A41F78F;
	Fri, 11 Dec 2026 14:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796998378; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ig5Nab/KvEg669qVcAVOYIPq0txyzwlpb4z7Nk/2ECU=;
	b=b4J+BNQus+Lign8//Y4D9dI+GrteeM5a/EJzBLFKBCjm7aSgcastivAcSPcLI0oFVxrkWl
	+dScgUgJjuwijBJ9NkZM65OraeAOFJJHWlJ3Oxs5UyLeUvYs042gKkorqAXoA9YEhlGxtI
	wv7jUx+oIbtYlATL+zLJ/wyL4uk6DIk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796998378;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ig5Nab/KvEg669qVcAVOYIPq0txyzwlpb4z7Nk/2ECU=;
	b=+7CkgBC0ey8LhSliRKJsdrdjajUUhEzzAYfT+BiGNdSsoa4AfLt2QH+UbKdyhPgVUoO5T5
	ZFcWKbGaXoS3FgBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796998377; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ig5Nab/KvEg669qVcAVOYIPq0txyzwlpb4z7Nk/2ECU=;
	b=DV2Bkg4T+ckv7tVRAt3bW21BAhZZYGax5N1ar+7mPh0+vhf35D8z8JsgjFELx55DL9K/vL
	XTpdQQWPfTkG/U91N7wUYyzQ3w3M/Bh0xWzhugJyljHVKeJOG/rXfStEJX7YU5hIU+FZ68
	Jm0jTBDdX7xZpyD2j7mc+i0B9sSZbZU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796998377;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ig5Nab/KvEg669qVcAVOYIPq0txyzwlpb4z7Nk/2ECU=;
	b=oDsQZRf3tDQEeDS3N1+Q2luI/Gg6PvhXmH5DiC8pjYhXj/mRy7ZqRYJ+y6N2YOVm/nD1OM
	rcN0XM0nGs38e1DA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D5C331344D;
	Fri, 11 Dec 2026 14:12:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hFo3K+gEHGuEdAAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 11 Dec 2026 14:12:56 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 61234CA1FC; Fri, 11 Dec 2026 15:12:56 +0100 (CET)
Date: Fri, 11 Dec 2026 15:12:56 +0100
From: Jan Kara <jack@suse.cz>
To: Xingyuan Mo <hdthky0@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, "open list:EXT4 FILE SYSTEM" <linux-ext4@vger.kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ext4: set DQUOT_NOLIST_DIRTY at mount and remount
Message-ID: <wxt6blfyoocppx43k4ljyep7kmc24a6mll4yulvswabyql6ag6@tx66qzfbu4ib>
References: <20261211080303.2732824-1-hdthky0@gmail.com>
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
In-Reply-To: <20261211080303.2732824-1-hdthky0@gmail.com>
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30
X-Spam-Flag: NO
X-Spam-Level: 

On Fri 11-12-26 16:03:07, Xingyuan Mo wrote:
> ext4_quota_on() sets or clears the per-superblock DQUOT_NOLIST_DIRTY
> flag from s_qf_names[type] before dquot_quota_on() runs, so a Q_QUOTAON
> that fails afterwards (-EACCES for a directory, -EBUSY for a type that
> is already loaded) still flips the flag. With usrjquota= mounted and
> user quota active, root can therefore toggle the flag at will by
> alternating Q_QUOTAON(USRQUOTA) and Q_QUOTAON(GRPQUOTA).
> 
> The quota core reads that flag without any locking in
> dquot_mark_dquot_dirty() and clear_dquot_dirty(). If the flag changes
> between a dquot's mark and its clear, which are separated by the
> sleeping ext4_journal_start() in ext4_write_dquot(), the clear takes
> the bit-only path and leaves the dquot linked on dqi_dirty_list with
> DQ_MOD_B clear. dquot_writeback_dquots() then spins forever on it, and
> once the dquot drops to refcount 0 and is moved to free_dquots,
> dqcache_shrink_scan() frees it while it is still linked. The next
> list_add() of any other dquot then reads and writes the freed object.
> 
> The flag has to match ext4_is_quota_journalled(), which is what
> ext4_mark_dquot_dirty() tests, and that only changes with the quota
> options. ext4_check_quota_consistency() does not allow those to change
> while any quota is loaded, so the value is stable whenever a dquot can
> be dirty. Set it from the options at mount and remount time, next to
> where quotas get enabled, and leave ext4_quota_on() alone.
> 

The KASAN report below isn't IMHO very useful and just makes the changelog
very long. Otherwise the fix looks good so feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> KASAN report:
> 
> BUG: KASAN: slab-use-after-free in __list_add_valid_or_report+0x2f/0x110
> Read of size 8 at addr ffff88801c1dfdf8 by task poc-q1/343
> 
> CPU: 0 UID: 0 PID: 343 Comm: poc-q1 Tainted: G W
> 7.4.0-rc4-00571-g9437ee8b6cf6 #1 PREEMPT(lazy)
> Tainted: [W]=WARN
> Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS
> 1.13.0-1ubuntu1.1 04/01/2014
> Call Trace:
> <TASK>
> dump_stack_lvl+0x74/0xb0
> print_report+0xce/0x5f0
> ? __list_add_valid_or_report+0x2f/0x110
> ? kasan_complete_mode_report_info+0x80/0x200
> ? __list_add_valid_or_report+0x2f/0x110
> kasan_report+0xd6/0x110
> ? __list_add_valid_or_report+0x2f/0x110
> __asan_load8+0x82/0xb0
> __list_add_valid_or_report+0x2f/0x110
> dquot_mark_dquot_dirty+0x15d/0x1a0
> ext4_mark_dquot_dirty+0x77/0xc0
> dquot_set_dqblk+0x306/0x830
> quota_setquota+0x305/0x390
> ? __pfx_quota_setquota+0x10/0x10
> ? avc_has_perm_noaudit+0xda/0x290
> ? __pfx_avc_has_perm+0x10/0x10
> ? selinux_quotactl+0xcf/0x190
> do_quotactl+0x750/0xb60
> ? __pfx_do_quotactl+0x10/0x10
> ? __kasan_slab_free+0x6d/0x80
> ? kmem_cache_free+0x22a/0x530
> ? putname+0x5b/0x90
> ? putname+0x5b/0x90
> ? quotactl_block+0x361/0x3f0
> ? __pfx_quotactl_block+0x10/0x10
> ? mntput_no_expire+0x92/0x130
> __x64_sys_quotactl+0x113/0x280
> ? __pfx___x64_sys_quotactl+0x10/0x10
> ? __pfx_fput_close_sync+0x10/0x10
> ? do_raw_spin_unlock+0x9f/0x100
> ? rcu_is_watching+0x25/0x60
> x64_sys_call+0x183a/0x21d0
> do_syscall_64+0x11a/0x620
> entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f1c6a63809a
> Code: 73 01 c3 48 8b 0d 66 8d 0c 00 f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f
> 1f 84 00 00 00 00 00 66 90 49 89 ca b8 b3 00 00 00 0f 05 <48> 3d 01 f0 ff
> ff 73 01 c3 48 8b 0d 36 8d 0c 00 f7 d8 64 89 01 48
> RSP: 002b:00007ffeff832798 EFLAGS: 00000206 ORIG_RAX: 00000000000000b3
> RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 00007f1c6a63809a
> RDX: 0000000000001388 RSI: 00007ffeff833ebe RDI: 0000000080000800
> RBP: 00007ffeff8328c0 R08: 0000000000000007 R09: 00005583316653d0
> R10: 00007ffeff8327c0 R11: 0000000000000206 R12: 0000000000000001
> R13: 0000000000001388 R14: 0000000000000004 R15: 00007f1c6a52b6c0
> </TASK>
> 
> Allocated by task 348:
> kasan_save_stack+0x2c/0x60
> kasan_save_track+0x18/0x50
> kasan_save_alloc_info+0x3a/0x50
> __kasan_slab_alloc+0x62/0x80
> kmem_cache_alloc_noprof+0x1ed/0x5d0
> dquot_alloc+0x1e/0x30
> dqget+0x3db/0x6e0
> __dquot_initialize+0x24c/0x6d0
> dquot_initialize+0x17/0x20
> __ext4_new_inode+0x41d/0x28c0
> ext4_create+0x1f5/0x300
> lookup_open+0x708/0xba0
> path_openat+0x698/0xfb0
> do_file_open+0x188/0x2c0
> do_sys_openat2+0x110/0x170
> __x64_sys_openat+0xea/0x170
> x64_sys_call+0x1eac/0x21d0
> do_syscall_64+0x11a/0x620
> entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> Freed by task 343:
> kasan_save_stack+0x2c/0x60
> kasan_save_track+0x18/0x50
> kasan_save_free_info+0x3e/0x60
> __kasan_slab_free+0x5c/0x80
> kmem_cache_free+0x22a/0x530
> dquot_destroy+0x1c/0x30
> dqcache_shrink_scan+0x17a/0x320
> shrink_slab+0x3fc/0xa70
> drop_slab+0x91/0x130
> drop_caches_sysctl_handler+0x8a/0xf0
> proc_sys_call_handler+0x27e/0x390
> proc_sys_write+0x17/0x20
> vfs_write+0x609/0x7f0
> ksys_write+0xd9/0x180
> __x64_sys_write+0x47/0x60
> x64_sys_call+0x16f5/0x21d0
> do_syscall_64+0x11a/0x620
> entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> The buggy address belongs to the object at ffff88801c1dfdc0
> which belongs to the cache dquot of size 376
> The buggy address is located 56 bytes inside of
> freed 376-byte region [ffff88801c1dfdc0, ffff88801c1dff38)
> 
> The buggy address belongs to the physical page:
> page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x1c1de
> head: order:1 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
> flags: 0x100000000000040(head|node=0|zone=1)
> page_type: f5(slab)
> raw: 0100000000000040 ffff888007f188c0 dead000000000122 0000000000000000
> raw: 0000000000000000 0000000000120012 00000000f5000000 0000000000000000
> head: 0100000000000040 ffff888007f188c0 dead000000000122 0000000000000000
> head: 0000000000000000 0000000000120012 00000000f5000000 0000000000000000
> head: 0100000000000001 ffffffffffffff81 00000000ffffffff 00000000ffffffff
> head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000000
> page dumped because: kasan: bad access detected
> 
> Memory state around the buggy address:
> ffff88801c1dfc80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> ffff88801c1dfd00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
> >ffff88801c1dfd80: fc fc fc fc fc fc fc fc fa fb fb fb fb fb fb fb
> ^
> ffff88801c1dfe00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
> ffff88801c1dfe80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
> ==================================================================
> 
> Fixes: 91389240a252 ("ext4: Disable dirty list tracking of dquots when journalling quotas")
> Cc: stable@vger.kernel.org
> Suggested-by: Jan Kara <jack@suse.cz>
> Signed-off-by: Xingyuan Mo <hdthky0@gmail.com>
> ---
> v2: https://lore.kernel.org/linux-ext4/20261203173240.2282734-1-hdthky0@gmail.com/
> - Set DQUOT_NOLIST_DIRTY in ext4_fill_super() and ext4_remount() instead of
>   ext4_quota_on(), as suggested by Jan Kara, and drop the flag handling from
>   ext4_quota_on() entirely so a failing Q_QUOTAON cannot flip it.
> - Use ext4_is_quota_journalled(sb) instead of s_qf_names[type] so the order in
>   which quota types are enabled cannot leave the flag clear, as pointed out by
>   Sashiko. Quota options cannot change while quotas are loaded, so the value
>   set at mount and remount stays valid for as long as dquots are live.
> 
>  fs/ext4/super.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..0dd8d0be57229 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -5803,6 +5803,8 @@ static int __ext4_fill_super(struct fs_context *fc, struct super_block *sb)
>  		goto failed_mount7;
>  #ifdef CONFIG_QUOTA
>  	/* Enable quota usage during mount. */
> +	if (ext4_is_quota_journalled(sb))
> +		sb_dqopt(sb)->flags |= DQUOT_NOLIST_DIRTY;
>  	if (ext4_has_feature_quota(sb) && !sb_rdonly(sb)) {
>  		err = ext4_enable_quotas(sb);
>  		if (err)
> @@ -6943,6 +6945,10 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
>  	}
>  
>  #ifdef CONFIG_QUOTA
> +	if (ext4_is_quota_journalled(sb))
> +		sb_dqopt(sb)->flags |= DQUOT_NOLIST_DIRTY;
> +	else
> +		sb_dqopt(sb)->flags &= ~DQUOT_NOLIST_DIRTY;
>  	if (enable_quota) {
>  		if (sb_any_quota_suspended(sb))
>  			dquot_resume(sb, -1);
> @@ -7292,13 +7298,6 @@ static int ext4_quota_on(struct super_block *sb, int type, int format_id,
>  			ext4_msg(sb, KERN_WARNING,
>  				"Quota file not on filesystem root. "
>  				"Journaled quota will not work");
> -		sb_dqopt(sb)->flags |= DQUOT_NOLIST_DIRTY;
> -	} else {
> -		/*
> -		 * Clear the flag just in case mount options changed since
> -		 * last time.
> -		 */
> -		sb_dqopt(sb)->flags &= ~DQUOT_NOLIST_DIRTY;
>  	}
>  
>  	lockdep_set_quota_inode(path->dentry->d_inode, I_DATA_SEM_QUOTA);
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
