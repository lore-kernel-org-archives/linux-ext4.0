Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862775;
	b=kULO4wQAPriUFzwlc03+DiPxPM4gka0bjjN2zZmLLGlczv3KnPGIMh0/7t/lQFVFRomJ
	 XW1ZmGuqhMa6l2TbbKNT9uY12j56XqqaIs7cpIW8hsg7rINQdIQbcKFQAoiHoxys3M6NS
	 bpGpzjvvENnkwRl3/f1kMN92piG3ZFbKWcetWT3J7eE8GogytFmm3wYnawPcJUEybbJOA
	 V+1Ost8/jXzW0t1zyIx+PZ6SubRJlwa3Td4tG4ReESNuASEgwX6A8qYLchSx1FexLYAv9
	 9Zt1bPvvP8dHFBcMUoooBrKr5FCfez+MJBb6WfqEUfww0m17Z+oxZa+WiwLQlRXmR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862775;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=cZ0SBV/+K7UYkgR1nY+Qmbj4ttlpGTDzXIDKGCy0F4w=;
	b=fzcbK3+o6sXFWXArxkZ69YcX5+QB1AVOepHx32d2UWGUDRCvoLq8lwQyQ2ezwrLNy/LT
	 As1h/WDyfsHnHkzVkGdUZAweVko73hHQL155OX48FV/aYT+HMLuLTctHpBfWRjR5uSpVb
	 T79tg0FscIGsJu/twJ5TpcqDwLuVbZ23pkLoh41U+PwyJfkryr+Z3ymMy/URWGzYCFYEQ
	 FArR2SyoarCPrlTYPLrqZpe2K041PRaAjv3+5eavkZDWpxzdUAOrminzqdBcJHULgguiC
	 gyDx/3YT61sAq+YIxtDYzTUDQUi6DLoss9Q5Kvv+lID7xOTDEQ2dkbCVVgk2KCjNbIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=hvbYOU2n;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XbLabQeD;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=F+Z0LaBu;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KXJTZ43V;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788DD606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 14:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=hvbYOU2n;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XbLabQeD;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=F+Z0LaBu;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KXJTZ43V
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 308331F804;
	Mon, 21 Dec 2026 14:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797862772; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cZ0SBV/+K7UYkgR1nY+Qmbj4ttlpGTDzXIDKGCy0F4w=;
	b=hvbYOU2nu3RQypdyOq59hkfX1adzM8hUZDPrywYXGFlJjT55cNLNnbnaBDAJRotjrqPBzC
	rsqSWWFFDMcJViWgI9AMLcYgDz2y9coXdmN7ZPV9KRhPkso5ukbvzm7lQIjx9TmtGuo0Dp
	t3WPOt1Dl/vErjvjQVJYTGYJPijxARk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797862772;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cZ0SBV/+K7UYkgR1nY+Qmbj4ttlpGTDzXIDKGCy0F4w=;
	b=XbLabQeDDbeXzXlP+tr1ahH+NVtCUZfl3Tlg4eELiJCM2egzop96b5re9tR9OYUMyI1QmS
	Sq8l/H1OYF0L7eBQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=F+Z0LaBu;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=KXJTZ43V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797862771; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cZ0SBV/+K7UYkgR1nY+Qmbj4ttlpGTDzXIDKGCy0F4w=;
	b=F+Z0LaBus2zTvvSryXcLXaTerCOJxRC/tSpJyCmrHnBTHpfBapTcveGv5RPH6u5xNLpueU
	b+OBkM2zRr9G0iYpR5tlVJGr5OZFmRBWKcWYP4MrlQs3gqBP/ER+qK6/O6GvS+sO08IX0q
	r+r1CJirW9nbB7bd0IJaop59MXy9yAc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797862771;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cZ0SBV/+K7UYkgR1nY+Qmbj4ttlpGTDzXIDKGCy0F4w=;
	b=KXJTZ43VWeoILLxrDhYGBIhjQvh9TGJ/dpusz+ykFjK8ZblLr059Ulmdx+ZsvrU5OrAJnH
	VAfxN6yiqclA0eCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1AC781339F;
	Mon, 21 Dec 2026 14:19:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id jU6pA3M1KWtICwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 14:19:31 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id C4318192617; Mon, 21 Dec 2026 15:19:30 +0100 (CET)
Date: Mon, 21 Dec 2026 15:19:30 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, yi.zhang@huawei.com, ritesh.list@gmail.com, 
	ojaswin@linux.ibm.com, jack@suse.cz, libaokun@linux.alibaba.com, 
	adilger.kernel@dilger.ca, tytso@mit.edu
Subject: Re: [PATCH v2 2/3] ext4: clear dirty folios in ext4_writepages() on
 shutdown
Message-ID: <v4jiytezlowqr4ohmpuawvpnvkvcifvpobyba5yvit6q2mbojy@b77j6fggqtzn>
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
 <20261219042308.106000-3-sunjunchao@bytedance.com>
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
In-Reply-To: <20261219042308.106000-3-sunjunchao@bytedance.com>
X-Spamd-Result: default: False [-7.71 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,huawei.com,gmail.com,linux.ibm.com,suse.cz,linux.alibaba.com,dilger.ca,mit.edu];
	RCPT_COUNT_SEVEN(0.00)[9];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.cz:email,suse.com:email,bytedance.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -7.71
X-Spam-Level: 
X-Rspamd-Queue-Id: 308331F804
X-Spam-Flag: NO

On Sat 19-12-26 12:23:07, Julian Sun wrote:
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

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Changes in v2:
> - Call folio_unlock() before folio_end_writeback() in
>   ext4_shutdown_writepages() (Jan Kara).
> 
>  fs/ext4/inode.c | 77 +++++++++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 75 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d3..d4fa1e12a8ca 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3227,6 +3227,64 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
>  	return ret;
>  }
>  
> +/*
> + * Discard dirty folios on forced shutdown so they become reclaimable.
> + * Called from ext4_writepages() with s_writepages_rwsem held.
> + */
> +static void ext4_shutdown_writepages(struct address_space *mapping,
> +				     struct writeback_control *wbc)
> +{
> +	struct inode *inode = mapping->host;
> +	struct folio *folio = NULL;
> +	int iter_err = 0;
> +
> +	while ((folio = writeback_iter(mapping, wbc, folio, &iter_err))) {
> +		struct buffer_head *head = folio_buffers(folio);
> +		bool has_delalloc = false;
> +
> +		/* Clear data=journal flag so ext4_release_folio() can free it. */
> +		if (folio_test_checked(folio))
> +			folio_clear_checked(folio);
> +
> +		if (head) {
> +			struct buffer_head *bh = head;
> +
> +			do {
> +				clear_buffer_dirty(bh);
> +				if (buffer_delay(bh)) {
> +					clear_buffer_delay(bh);
> +					clear_buffer_mapped(bh);
> +					has_delalloc = true;
> +				}
> +				bh = bh->b_this_page;
> +			} while (bh != head);
> +		}
> +
> +		if (has_delalloc) {
> +			ext4_lblk_t lblk = folio_pos(folio) >> inode->i_blkbits;
> +			ext4_lblk_t len = folio_size(folio) >> inode->i_blkbits;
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
> +
>  static int ext4_writepages(struct address_space *mapping,
>  			   struct writeback_control *wbc)
>  {
> @@ -3239,9 +3297,24 @@ static int ext4_writepages(struct address_space *mapping,
>  	int ret;
>  	int alloc_ctx;
>  
> +	/*
> +	 * On forced shutdown, reads already return -EIO so dirty folios cannot
> +	 * be read out for backup; proceed to discard them so they can be
> +	 * reclaimed. Under EMERGENCY_RO, keep them pinned for user recovery.
> +	 */
>  	ret = ext4_emergency_state(sb);
> -	if (unlikely(ret))
> -		return ret;
> +	if (unlikely(ret)) {
> +		if (!ext4_forced_shutdown(sb) ||
> +		    !mapping->nrpages ||
> +		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
> +			return ret;
> +
> +		alloc_ctx = ext4_writepages_down_read(sb);
> +		if (!ext4_inode_buffered_iomap(mapping->host))
> +			ext4_shutdown_writepages(mapping, wbc);
> +		ext4_writepages_up_read(sb, alloc_ctx);
> +		return -EIO;
> +	}
>  
>  	alloc_ctx = ext4_writepages_down_read(sb);
>  	ret = ext4_do_writepages(&mpd);
> -- 
> 2.47.3
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
