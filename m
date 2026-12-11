Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029449;
	b=0F6XabsFUskIQWScVL+XKrQ6hSzLNkjjYl5fgXCfwKI7ii9iSN37g5r8b6MYFespPwbD
	 PijH+pDG420IWsEzw+xaBrARsKJ2TanTMqYlLnetdaFhqF9L8qhlZpBkHOpb+BNrdi0hn
	 PEzfCTfrVkY76RXPA+fnmib45sSbXzVUQ3k9swVRNesjPhJrvfqhbtsDNfV1crCL7w4ld
	 vcgz3eFm5n47KIyOw6G5clw8v2NSArYyXgqkpZN7v8fTf81M2XY3dYCL0aFoff90ti43P
	 HYZQOjnkYrnYWMgHxR2FwIksQ04S8Bebn1qNtrIXItKd2GR95WSikwSnvpzIZD/Nybg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029449;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=3dihaospS8z0gFFbH9nm/bbLqhpm26VZNXmwaIt7Z3Q=;
	b=LrSuQpUp3zGfwFByuzXwMe3wJG5FyoVLNnuSOy5HsgDnRrBQ9rIwR6jpj8PrzHDyxXnF
	 LK1pZa644LFpAbvrTJtoHBzZzGZEzKtHjTXwKXb0UgO6Bk2F8s9i8GjP7o8IbhU55blFI
	 FaqBCtP5Hd7JiFnhzWU2AbQbYleexuUwY5fptgLN6FTYRRmYJ8uIs+WBzWDGHjoAkWa2n
	 9VhoGRnObL4GMU+7UB3OdyScKV+U3yJugPPkMtktsio96zwQrQtwxVdMenyT1hd0PmH09
	 HOU7B0VYCj/4o4CSnYbxi9jrK6A7bWLMO+6KpUuFp9YsejfcVEqgtyLFg8YY/6rDm7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=JtuPLKeQ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="b/Xy1A5O";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=CTca8FJn;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+gLz1f1Y;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D5B606A33C
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 22:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D5B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=JtuPLKeQ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=b/Xy1A5O;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=CTca8FJn;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+gLz1f1Y
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0E7552208D;
	Fri, 11 Dec 2026 22:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797029447; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3dihaospS8z0gFFbH9nm/bbLqhpm26VZNXmwaIt7Z3Q=;
	b=JtuPLKeQlTlVF/vOUKbLiAjyiX45EA6jfcmspGKhTsqa6Nsov+hvDVwDxwO07pn60K+LQO
	Oi+2aXeyJxcgj1fPaangXgyle5/gVFEgV1/6ycNIltTTMSZFu5aO9fNMEsIXTqNCpN87xU
	WSVKrcTtjFC0jROE3bOZhmUA7WEpOug=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797029447;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3dihaospS8z0gFFbH9nm/bbLqhpm26VZNXmwaIt7Z3Q=;
	b=b/Xy1A5Ogvcwko0fLUmhEnJnO+Xk2TB5cgvaW20ne7IzZf4c48CgV/jePBamOPbGfaryfy
	2rjj/yHUMRnGadDg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=CTca8FJn;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=+gLz1f1Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797029446; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3dihaospS8z0gFFbH9nm/bbLqhpm26VZNXmwaIt7Z3Q=;
	b=CTca8FJnC0SAf9lEtdXwIXF56Spclg2GSSIFVWdK/D401SZaCFrhK+OmbMqrwcLDBdFoVe
	27RTek0KI/yVVJ8B43XuWjdO+ICuXFfdLNONjTMScCcuYrflFOwzkeeFwDAwClVmf42qsa
	rodGpF4q5OQi2+6Sr0+z1POyShpUq6Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797029446;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3dihaospS8z0gFFbH9nm/bbLqhpm26VZNXmwaIt7Z3Q=;
	b=+gLz1f1Yl3mZgUGakWta8Rexe28YUh3/d8hldtlLy/ptY2rGsC4oZz3c4yGpcbsWGzHCpM
	2pBT0eYMwbliQ3Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C31D513316;
	Fri, 11 Dec 2026 22:50:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lAXgJkV+HGviRgAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 11 Dec 2026 22:50:45 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 47D6ACA459; Fri, 11 Dec 2026 23:50:41 +0100 (CET)
Date: Fri, 11 Dec 2026 23:50:41 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, harshadshirwadkar@gmail.com, yinxin.x@bytedance.com
Subject: Re: [PATCH] ext4: add missing REQ_META flags for metadata I/O
Message-ID: <dg4u2ioe7f4l42s2niuattw6o7qkjbrm4kp7ibp76pbed3tpdo@2dhqvgigkddd>
References: <20261208072710.684977-1-sunjunchao@bytedance.com>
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
In-Reply-To: <20261208072710.684977-1-sunjunchao@bytedance.com>
X-Spamd-Result: default: False [-7.71 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,bytedance.com];
	RCPT_COUNT_SEVEN(0.00)[11];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,bytedance.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -7.71
X-Spam-Level: 
X-Rspamd-Queue-Id: 0E7552208D
X-Spam-Flag: NO

On Tue 08-12-26 15:27:10, Julian Sun wrote:
> Several ext4 metadata I/O paths still submit reads or writes without
> REQ_META. Under a low cgroup I/O limit, blk-throttle can queue these
> requests and stall journal commits or filesystem-wide updates:
> 
> - ext4_sb_breadahead_unmovable(): __ext4_get_inode_loc() locks
>   neighboring inode table buffers before submitting readahead. If
>   blk-throttle queues them, another task calling
>   ext4_reserve_inode_write() while holding a journal handle will block
>   on lock_buffer(), stalling journal commit.
>   ext4_read_block_bitmap_nowait() already uses REQ_META | REQ_RAHEAD
>   for bitmap prefetch.
> - ext4_get_branch(): reads indirect blocks under i_data_sem, or
>   directly while holding a journal handle on write/truncate paths,
>   leaving journal commit waiting on throttled reads.
> - ext4_get_bitmap(): reads new group bitmaps during online resize
>   while holding a journal handle from ext4_flex_group_add().
> - ext4_commit_super(): writes the primary superblock directly without
>   REQ_META if sbh was not dirtied through ext4_handle_dirty_metadata().
>   In ext4_freeze(), this runs under jbd2_journal_lock_updates(),
>   blocking all filesystem updates.
> 
> Mark these I/Os with REQ_META so blk-throttle dispatches them promptly
> while still charging them to the issuing cgroup.
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/indirect.c | 2 +-
>  fs/ext4/resize.c   | 2 +-
>  fs/ext4/super.c    | 5 +++--
>  3 files changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ext4/indirect.c b/fs/ext4/indirect.c
> index fd6d60f0323d..7865cacc1968 100644
> --- a/fs/ext4/indirect.c
> +++ b/fs/ext4/indirect.c
> @@ -170,7 +170,7 @@ static Indirect *ext4_get_branch(struct inode *inode, int depth,
>  		}
>  
>  		if (!bh_uptodate_or_lock(bh)) {
> -			if (ext4_read_bh(bh, 0, NULL, false) < 0) {
> +			if (ext4_read_bh(bh, REQ_META, NULL, false) < 0) {
>  				put_bh(bh);
>  				goto failure;
>  			}
> diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
> index 8bc79819ef16..41f7f3bcd6c3 100644
> --- a/fs/ext4/resize.c
> +++ b/fs/ext4/resize.c
> @@ -1297,7 +1297,7 @@ static struct buffer_head *ext4_get_bitmap(struct super_block *sb, __u64 block)
>  	if (unlikely(!bh))
>  		return NULL;
>  	if (!bh_uptodate_or_lock(bh)) {
> -		if (ext4_read_bh(bh, 0, NULL, false) < 0) {
> +		if (ext4_read_bh(bh, REQ_META, NULL, false) < 0) {
>  			brelse(bh);
>  			return NULL;
>  		}
> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04..c5036ae57d56 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -317,7 +317,8 @@ void ext4_sb_breadahead_unmovable(struct super_block *sb, sector_t block)
>  
>  	if (likely(bh)) {
>  		if (trylock_buffer(bh))
> -			ext4_read_bh_nowait(bh, REQ_RAHEAD, NULL, false);
> +			ext4_read_bh_nowait(bh, REQ_META | REQ_RAHEAD, NULL,
> +					    false);
>  		brelse(bh);
>  	}
>  }
> @@ -6472,7 +6473,7 @@ static int ext4_commit_super(struct super_block *sb)
>  	}
>  	/* Clear potential dirty bit if it was journalled update */
>  	clear_buffer_dirty(sbh);
> -	bh_submit(sbh, REQ_OP_WRITE | REQ_SYNC |
> +	bh_submit(sbh, REQ_OP_WRITE | REQ_SYNC | REQ_META |
>  		  (test_opt(sb, BARRIER) ? REQ_FUA : 0), bh_end_write);
>  	wait_on_buffer(sbh);
>  	if (buffer_write_io_error(sbh)) {
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
