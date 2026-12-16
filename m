Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420221;
	b=hiMD0JiqVborJNabFD2rjTu6hVVBndPWGYii9lV8o9Iqsqq5BMH6kRJT168DEnxHl7o5
	 pwjgqtdGTA7zMVEGT3Cdxs+92xJNRrZCsxm8ZdyBc6HIoUEepDsC4+dNVFVaL2n8XJTjd
	 G88dYdIOaFQ/HqhzW+zkcGv8YmUKEgig/jaBBkAjiL2Ohael2fEbua7avohMkAep+BGXX
	 t7hcRKn/13It11ak8WYuk8AMvaPc6CXrB9/LnfC0Vx/AFf/gyjpUKOwE6U88dWOGmBZNm
	 FqyGKBNo2jEKaOuA6wvbVOQzFIPTB3HI8T8HOrvMHH/yyj9OINm2Qq64HA6xwCX1CLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420221;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=cUSBUTO4Cr+knvQXQwzRnoL4FJ8XjUg9duB6XBsCFZI=;
	b=kERLpYme7vJu+FJDfgZCJRgO2ttVnGrihIZXTPUCsjBqmfbJwO3vdeNCF8A7H1tSwtGV
	 Y2vsi71rCMlkGcT8eECzl6vsI/CbDCdorQS4EiJtehaDJK0CtWIdBWYxy6THZgeqm/Z7C
	 +DqxQnf8AnQz1PPmDpU1NGWGVuOkO/H7kJ/B7DjIpp9DRlhL7cEWzQbv9fT7N9g+Sy7B+
	 uqZCtMmy5ANK0RKIkZ3lBCs31BID6iXQR4eKD287oiHiTpHPe/dqPBrnKDvuydYBF280t
	 r1/ODMZmP31G9b+gELLhN0NBHLCU0kv3/XJPvX01Zv+4eDVw0lBrg24fjnxZrWJaJ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yQ+jiu6j;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ayGWyDFO;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1mbbYHnU;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=U+AjvIRy;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4FC606A31D;
	Wed, 16 Dec 2026 11:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yQ+jiu6j;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ayGWyDFO;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1mbbYHnU;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=U+AjvIRy
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E0C07224C2;
	Wed, 16 Dec 2026 11:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797420217; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cUSBUTO4Cr+knvQXQwzRnoL4FJ8XjUg9duB6XBsCFZI=;
	b=yQ+jiu6jbLPRxiVr70ecBfAReVAkhhpKVEKUr7kUG64O2EHd4/Gyzb5Ku7MFb0cabAMovh
	uo5tkgmuvDg94ZD4Pf9YOyepUvUpBvfmyCh3Jp6BjV2kIQsjcjhbWxHU41AWuUVmJOwD2x
	6UZxsE2vH/yocCKTw54cpYwSAdUET8c=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797420217;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cUSBUTO4Cr+knvQXQwzRnoL4FJ8XjUg9duB6XBsCFZI=;
	b=ayGWyDFO9rYoSo3O+l5eyDo8ykjkXbuqGDSzVkMkH9vHcSI2xv3zfzblUloVuJ5Dfijrcd
	DMXbZ7QGgW42oTCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797420216; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cUSBUTO4Cr+knvQXQwzRnoL4FJ8XjUg9duB6XBsCFZI=;
	b=1mbbYHnU2r0QPMO+hHPUnAc4fq2iiu8oHhVbLtir5ogOlzB9m84ugb6S6p1+CQhdknZeYM
	I1p6Q94QHhgEPYxpM4mVWKYRjLegoXnWYwZ8xE/UI1kDOVPLa+uWPfIKLvZ/HcO/RVWUtY
	wLXs1GhAr9iDvGKsF4oZJzxTVHN/wJc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797420216;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cUSBUTO4Cr+knvQXQwzRnoL4FJ8XjUg9duB6XBsCFZI=;
	b=U+AjvIRyStO15UuuApW4efB8BJK8lNH8xx2zugD3wkSlS5gmlGJNQvQD0aGgvA18evToFQ
	ZxbLINnpkK5E8XBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A591C13408;
	Wed, 16 Dec 2026 11:23:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RIOVJ7h0ImsqYwAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 11:23:36 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 6E5C611EB64; Wed, 16 Dec 2026 12:23:21 +0100 (CET)
Date: Wed, 16 Dec 2026 12:23:21 +0100
From: Jan Kara <jack@suse.cz>
To: Diangang Li <diangangli@gmail.com>
Cc: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	tytso@mit.edu, linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Diangang Li <lidiangang@bytedance.com>
Subject: Re: [PATCH 2/2] ext4: use wakeup_flusher_threads_bdi() in
 ext4_nonda_switch()
Message-ID: <qztnupsjzodrprbi32ycrxsdylhs6d2mzc3altyrk5cqbjrawo@r4s3sb2enhrn>
References: <20261207141250.120253-1-diangangli@gmail.com>
 <20261207141250.120253-3-diangangli@gmail.com>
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
In-Reply-To: <20261207141250.120253-3-diangangli@gmail.com>
X-Spamd-Result: default: False [-9.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.cz:email,bytedance.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -9.30
X-Spam-Flag: NO
X-Spam-Level: 

On Mon 07-12-26 22:12:50, Diangang Li wrote:
> From: Diangang Li <lidiangang@bytedance.com>
> 
> On nearly full ext4 filesystems, buffered writers can block for minutes
> (300s to >3000s) in ext4_nonda_switch() while holding inode->i_rwsem,
> which also blocks unlink() on the same file:
> 
>   INFO: task Executor task l:4184830 blocked for more than 327 seconds.
>   Call Trace:
>    <TASK>
>    __schedule+0x9f9/0x10e0
>    schedule+0x51/0xd0
>    wb_wait_for_completion+0x52/0x80
>    __writeback_inodes_sb_nr+0xa1/0xc0
>    try_to_writeback_inodes_sb+0x4d/0x70
>    ext4_nonda_switch+0x7b/0x80 [ext4]
>    ext4_da_write_begin+0x6f/0x2f0 [ext4]
>    generic_perform_write+0xfe/0x1d0
>    ext4_buffered_write_iter+0x73/0xf0 [ext4]
>    ext4_file_write_iter+0x6e/0x6a0 [ext4]
>    new_sync_write+0x119/0x1a0
>    vfs_write+0x181/0x260
>    ksys_write+0x59/0xd0
>    </TASK>
> 
>   INFO: task Thread-2:96674 blocked for more than 327 seconds.
>   Call Trace:
>    <TASK>
>    __schedule+0x9f9/0x10e0
>    schedule+0x51/0xd0
>    rwsem_down_write_slowpath+0x293/0x520
>    vfs_unlink+0x48/0x280
>    do_unlinkat+0x22e/0x2d0
>    __x64_sys_unlink+0x1f/0x30
>    </TASK>
> 
> Commit c8afb44682fc ("ext4: flush delalloc blocks when space is low")
> originally added writeback_inodes_sb_if_idle() to kick async writeback
> when free space got low.  Later commit 3c4d716538f3
> ("writeback: queue work on stack in writeback_inodes_sb") and
> commit 6e6938b6d313 ("writeback: introduce .tagged_writepages for the
> WB_SYNC_NONE sync stage") made writeback_inodes_sb() wait synchronously
> with tagged_writepages=1.
> 
> With tagged_writepages=1, writeback_sb_inodes() sets write_chunk to
> LONG_MAX, so flushing a single large dirty file on a nearly full disk
> can keep writepages() busy for minutes before waking waiters.  Since
> commit 71d4f7d03214 ("ext4: remove metadata reservation checks") already
> dropped per-extent metadata over-reservation, and ext4_nonda_switch()
> still switches callers to non-delalloc mode below the watermark, there
> is no need to wait synchronously here.
> 
> Switch ext4_nonda_switch() to wakeup_flusher_threads_bdi() so it only
> kicks async writeback without blocking writers or taking s_umount.
> 
> Fixes: 3c4d716538f3 ("writeback: queue work on stack in writeback_inodes_sb")
> Signed-off-by: Diangang Li <lidiangang@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inode.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d3..76822cb159b9 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3323,7 +3323,7 @@ int ext4_nonda_switch(struct super_block *sb)
>  	 * Start pushing delalloc when 1/2 of free blocks are dirty.
>  	 */
>  	if (dirty_clusters && (free_clusters < 2 * dirty_clusters))
> -		try_to_writeback_inodes_sb(sb, WB_REASON_FS_FREE_SPACE);
> +		wakeup_flusher_threads_bdi(sb->s_bdi, WB_REASON_FS_FREE_SPACE);
>  
>  	if (2 * free_clusters < 3 * dirty_clusters ||
>  	    free_clusters < (dirty_clusters + EXT4_FREECLUSTERS_WATERMARK)) {
> -- 
> 2.39.5
> 
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
