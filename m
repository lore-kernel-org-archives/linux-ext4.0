Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520279;
	b=jvRl3NAB5ODDY+Pz61r0whhod6fCC/0JU2xnLll/jry4GvB1OQRcY0Y4KKTur5s3+Bs0
	 zxpaOeju99RvHFOTDcCZKipz8RcGKbanawJezEyQfoDUfmS7wCzKAql/GIFvyM57xgKtn
	 X5iY9Vp7bcEoUUBM04Y45xrohYDcTyMv0hQ32qOPZqGoFz6u0zADzgai2jJDnO3tNmMQy
	 0yxJjE30DTLhH1zWBcviAEVblScyWIz9MCuaILTQXQAacvP1L/fNRqSmHYveBcuyr3mVA
	 z39sSuzyPrcKxEjfbSzj8ISz+dHXFF6iBhuths9rx0zHHEUGTwr2Cu5SEXnWi2UTbvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520279;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=7DwIoPajoZnfSaupFVw7/hg0Pk0RjJf1DwJyNghuk/c=;
	b=dJyUfZHG46HFJep1bPVuhnRVD8j10WxKSh1lW296kc6R1plCgrhtplAhW1Nliqf/pN+V
	 vf6xRVnuRn+KbHHohfRA6vsCzmh4antAqfisLYtZDvd0P2S7RPF3woHY8/Lf+aznhdOrl
	 YTnU3SqAyxUxQtuHpUk3IVMbpqHdFq3j/cHSzkpUbuc7gyQjWo15CuDy0wuvUiDFyHiTw
	 EiNIRvAEqksDdsEuv4vI3VM3mPaeAPXFHorygWDHElhV0knmw2mFY9fh6g2zaVf4r1IrA
	 8LnLOUZaPnZlpTqpQtuanoS5/PHCjHbNBhyB+MFZc5G2pUZh5sGjwpeBlFbWFlivWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="1Hx/hA2B";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nsCL5dJV;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1hIePlA1;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=goQuot+B;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 266EA606A33E;
	Thu, 17 Dec 2026 15:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 266EA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1Hx/hA2B;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nsCL5dJV;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1hIePlA1;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=goQuot+B
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 252F41F44E;
	Thu, 17 Dec 2026 15:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797520277; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7DwIoPajoZnfSaupFVw7/hg0Pk0RjJf1DwJyNghuk/c=;
	b=1Hx/hA2BliP2IISA53EKcekSidhZfshPFUnLZ03uwoEsYHAOn8a6UDYQX+SrLGb6ZaQS+a
	Idk8egY99t70eVTiV8jEVoHuh/BM3lN9FNh/thiYP59QLoDZtvzx3K+PWzwiDqpO7hb9af
	y3MJhVOIbxKdVUEJCd0FIkk+4Q+KYzU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797520277;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7DwIoPajoZnfSaupFVw7/hg0Pk0RjJf1DwJyNghuk/c=;
	b=nsCL5dJVc8h2IQyEjfKrLMTegYPJ4zUUl6O5uuKDE/03JBObXOrzyAxocmpPsBajXYkeAz
	Pg1w2nmPw2gJ+ABw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797520276; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7DwIoPajoZnfSaupFVw7/hg0Pk0RjJf1DwJyNghuk/c=;
	b=1hIePlA1RK0WSRkLpmKAa3M2xv1ofa3a8rYOvLk5m91xXNyGOFa7FPxdz7Vd+jVx3eTAbW
	WXV8RR8KP62GdZU7umIk4TimUYndbJRkA209VWokOTuw2HSvhcegTgIEWdtU2DbRgsF2ld
	AIkO8dBqcSMCx1grUMjgFIfdFUgylW0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797520276;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7DwIoPajoZnfSaupFVw7/hg0Pk0RjJf1DwJyNghuk/c=;
	b=goQuot+BsTJv7IJwCBfHvjPXCGcU/ofQvmHuH4WZPmhdeG0rdoIM6fF9ROsRUuO3aAe9fy
	wtDhpDXci04RpOAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F3DA21348F;
	Thu, 17 Dec 2026 15:11:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KnlyOpP7I2uSRgAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 15:11:15 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9D9EB19096E; Thu, 17 Dec 2026 16:11:15 +0100 (CET)
Date: Thu, 17 Dec 2026 16:11:15 +0100
From: Jan Kara <jack@suse.cz>
To: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	linux-ext4@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 5/8] ext4: convert regular file inline data through
 the page cache
Message-ID: <bdzj7l7jboug5vu2ggm2xlyeiezdrcnhay52u7pi5uxbdltuzy@vo6d7jij2x33>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-6-petr.vanek@e2b.dev>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214130526.1892040-6-petr.vanek@e2b.dev>
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[13];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[e2b.dev:email,imap1.dmz-prg2.suse.org:helo,suse.com:email,iloc.bh:url]
X-Spam-Score: -11.30
X-Spam-Flag: NO
X-Spam-Level: 

On Mon 14-12-26 14:05:23, Petr Vaněk wrote:
> ext4_convert_inline_data() moves a regular file's inline data to a new
> block by journalling a block device buffer for that block as metadata.
> The file's later writes reach the same block through the page cache,
> and when the journal checkpoints the stale buffer, it overwrites them.
> 
> Since commit ed9356a30e59 ("ext4: convert inline data to extents when
> truncate exceeds inline size"), every truncate that grows an inline
> file takes this path, so an ordinary sequence loses data:
> 
>   mkfs.ext4 -O inline_data /dev/vda
>   mount /dev/vda /mnt
>   xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/f
>   sync; echo 3 > /proc/sys/vm/drop_caches
>   xfs_io -c "truncate 0" -c "truncate 77" -c "pwrite -S 0x62 0 77" /mnt/f
>   sync; echo 3 > /proc/sys/vm/drop_caches
>   od -c /mnt/f    # 77 zero bytes instead of 77 'b'
> 
> fallocate, page_mkwrite and fs-verity lose data the same way.
> 
> Convert regular files with ext4_convert_inline_data_to_extent(), as a
> buffered write does: the data goes to folio 0 and reaches the disk by
> writeback, and only metadata goes through the journal.  Directories
> keep the old path, since their blocks are metadata.  The helper needs
> three changes for its new callers:
> 
>  - Don't truncate on error.  ext4_truncate_failed_write() takes
>    invalidate_lock, which page_mkwrite already holds, and since the
>    inline data is restored on failure, there is nothing to remove.
>    The orphan handling only protected the truncate.
> 
>  - Map a written extent even with dioread_nolock.  The old path
>    journalled the data so that it survived a crash before writeback.
>    The helper does not use delayed allocation: it allocates block 0 in
>    the transaction that drops the inline data, and a written extent
>    puts the block on the ordered list, so in data=ordered mode the
>    commit writes the data first.  data=writeback gives no such
>    guarantee, as for any other allocation in that mode.
> 
>  - In data=journal mode, journal the folio's buffer, since there is no
>    write_end to do it.
> 
> Fixes: ed9356a30e59 ("ext4: convert inline data to extents when truncate exceeds inline size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
> ---
>  fs/ext4/inline.c | 37 ++++++++++++++++++++-----------------
>  1 file changed, 20 insertions(+), 17 deletions(-)
> 
> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index 7a0a18efb753..66dd74eed5b9 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -661,12 +661,11 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
>  	if (ret)
>  		goto out;
>  
> -	if (ext4_should_dioread_nolock(inode)) {
> -		ret = ext4_block_write_begin(handle, folio, from, to,
> -					     ext4_get_block_unwritten);
> -	} else
> -		ret = ext4_block_write_begin(handle, folio, from, to,
> -					     ext4_get_block);
> +	/*
> +	 * A written extent goes on the ordered list, so in data=ordered mode
> +	 * the commit that drops the inline data writes block 0 first.
> +	 */
> +	ret = ext4_block_write_begin(handle, folio, from, to, ext4_get_block);

You cannot really do this. Sashiko outlined details of the race but
generally the problem is that this can race with direct IO read which would
expose uninitialized block contents. And also there's no good reason *not*
to allocate unwritten extent - it will get converted to written on
writeback completion.

Otherwise the patch looks mostly ok to me (a lot of Sashiko comments on
this patch look bogus because a file i_size == 0 should have
!ext4_has_inline_data(inode) and thus we bail early).

								Honza


> @@ -686,20 +685,10 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
>  		folio_unlock(folio);
>  		folio_put(folio);
>  		folio = NULL;
> -		ext4_orphan_add(handle, inode);
>  		ext4_write_unlock_xattr(inode, &no_expand);
>  		sem_held = 0;
>  		ext4_journal_stop(handle);
>  		handle = NULL;
> -		ext4_truncate_failed_write(inode);
> -		/*
> -		 * If truncate failed early the inode might
> -		 * still be on the orphan list; we need to
> -		 * make sure the inode is removed from the
> -		 * orphan list in that case.
> -		 */
> -		if (inode->i_nlink)
> -			ext4_orphan_del(NULL, inode);
>  		kfree(buf);
>  		buf = NULL;
>  	}
> @@ -708,8 +697,14 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
>  	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
>  		goto retry;
>  
> -	if (folio)
> +	if (folio && ext4_should_journal_data(inode)) {
> +		/* There is no write_end to journal the buffer, so do it here. */
> +		folio_mark_dirty(folio);
> +		ret = ext4_handle_dirty_metadata(handle, NULL,
> +						 folio_buffers(folio));
> +	} else if (folio) {
>  		block_commit_write(folio, from, to);
> +	}
>  out:
>  	if (folio) {
>  		folio_unlock(folio);
> @@ -2048,6 +2043,14 @@ int ext4_convert_inline_data(struct inode *inode)
>  			return 0;
>  	}
>  
> +	/*
> +	 * A regular file's data block is written through the page cache.
> +	 * Converting it as metadata would leave a journalled copy that a
> +	 * checkpoint writes over the file's later writes.
> +	 */
> +	if (S_ISREG(inode->i_mode))
> +		return ext4_convert_inline_data_to_extent(inode->i_mapping, inode);
> +
>  	needed_blocks = ext4_chunk_trans_extent(inode, 1);
>  
>  	iloc.bh = NULL;
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
