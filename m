Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221794;
	b=HZUfOF3KttgEc33ZoI1jdOSZhvaBAE3kKwwMHdNIH+sTtXyZWaBvE6QjmrZQgYHr/Tv5
	 SHS0fXIUkjnQxFvmZgpR9LuVDV7hnHd0uIjRLfI3BJRPh+3VHpovCMju4tvSb70AtGJ70
	 /lIUMz1z2jhAUQggjxOL4TFebnY1UbleRsjkzynBL6W3ZHLWHX3Z58cxDlyYk6fiW4vFe
	 74Is5dzXbjnk5I5OtfXnIkSIn6r4x80w+d/lhV2Lr4I8QjX/6T8I0xgK2haui73Frd8oz
	 j/2YRsMzuVKoyZ/A3HGIxRnidGUJmZobW2TUsv4o+191cGuo2qDUUxSO2KkoDTDpkfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221794;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=B/fTrFASzxmNZlisRLBBpdHZXSq8P/aW54p56Zk8BXs=;
	b=n8a2clpTu0fTtNdrio/GRKUo1hVfauZAUJlr8ECvXe/BrnkVJ3wa6kz+xO3qP/nLtR0t
	 0nAgTkiPsAiJ5obbvodh0BKQGkPUTWHpURp26Vq+RT9NTTcPbcjIHIHFLGPepJCr2Wfa1
	 HEj9LyBc/HEcCxnTfuR02qoEItcep97y5H5ybc5/O3AVRAqXzFa0WQxtUaFxZo5PpdLJZ
	 s9OKHGpAThD3ARUTPj5JiH7kIL1StTTR43AqdELJS6DAcL16cI5oCYz3YoFrWa4nufVwF
	 Wa6Dr8ogzQx0KMxk2j+pqkCWydKnAY1rPY2xGe8VkBxIwvnO6Og9bxt+zjy9xz0VNPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=md+USnF5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=440pyZyJ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=md+USnF5;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=440pyZyJ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4C1606A32E
	for <linux-ext4@vger.kernel.org>; Wed,  2 Dec 2026 14:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4C1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=md+USnF5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=440pyZyJ;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=md+USnF5;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=440pyZyJ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 51B121FF52;
	Wed,  2 Dec 2026 14:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796221790; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=B/fTrFASzxmNZlisRLBBpdHZXSq8P/aW54p56Zk8BXs=;
	b=md+USnF51JA7s+GSo88bk+BqXoIlpNUv9srZqlXGrUm3ElE19trQUzZeaeVej/JLx370N+
	u2ThRdymoHPBdIISsj689Ix30Eex8tt99fYBKBJzaKVL9gREd0IL1Yq7My9apRix20euU+
	mMucS3xbTULN8SrKN5g71ihJP+hcmmI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796221790;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=B/fTrFASzxmNZlisRLBBpdHZXSq8P/aW54p56Zk8BXs=;
	b=440pyZyJUSMH8uJihjObWGdD7z4B4/z60P2GI9VG6JfAWYphvc6jPmQblaekaVDxl+D+B7
	6yKxP7P6389gQ2DA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=md+USnF5;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=440pyZyJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796221790; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=B/fTrFASzxmNZlisRLBBpdHZXSq8P/aW54p56Zk8BXs=;
	b=md+USnF51JA7s+GSo88bk+BqXoIlpNUv9srZqlXGrUm3ElE19trQUzZeaeVej/JLx370N+
	u2ThRdymoHPBdIISsj689Ix30Eex8tt99fYBKBJzaKVL9gREd0IL1Yq7My9apRix20euU+
	mMucS3xbTULN8SrKN5g71ihJP+hcmmI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796221790;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=B/fTrFASzxmNZlisRLBBpdHZXSq8P/aW54p56Zk8BXs=;
	b=440pyZyJUSMH8uJihjObWGdD7z4B4/z60P2GI9VG6JfAWYphvc6jPmQblaekaVDxl+D+B7
	6yKxP7P6389gQ2DA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0A7DA13505;
	Wed,  2 Dec 2026 14:29:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id N5HQLF0rEGseYgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 14:29:50 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 505A68D3BF; Wed, 02 Dec 2026 15:29:49 +0100 (CET)
Date: Wed, 2 Dec 2026 15:29:49 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com
Subject: Re: [PATCH] ext4: submit pending IO before restarting writeback
 handle
Message-ID: <fkm5t3pa7f4ecmmyf2egtpky6wxhzjljeopccounyzn4sa5ykr@amrxgasdorda>
References: <20261202084138.3973158-1-sunjunchao@bytedance.com>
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
In-Reply-To: <20261202084138.3973158-1-sunjunchao@bytedance.com>
X-Rspamd-Queue-Id: 51B121FF52
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	RCPT_COUNT_SEVEN(0.00)[9];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim,suse.cz:email,syzkaller.appspot.com:url,appspotmail.com:email]
X-Spam-Score: -11.51

On Wed 02-12-26 16:41:38, Julian Sun wrote:
> In data=journal mode, mpage_prepare_extent_to_map() can deadlock with
> jbd2 commit when restarting the handle while holding an unsubmitted bio:
> 
>   Writeback worker            jbd2 commit thread
>   ----------------            ------------------
>   mpage_submit_folio()
>     set folio writeback
>     queue bio in io_bio
>   mpage_journal_page_buffers()
>     redirty folio
>   ext4_journal_ensure_credits()
>     jbd2__journal_restart()
>       wait for commit ------> ext4_journalled_submit_inode_data_buffers()
>                                 folio_wait_writeback()
>   <---------------------------    (blocked on unsubmitted bio)
> 
> Submitting the pending bio alone is not enough. With data_err=abort, a
> failed bio does not call folio_end_writeback() immediately; it defers
> completion until the last reference to mpd->io_submit.io_end is dropped.
> Since ext4_do_writepages() holds that reference until
> mpage_prepare_extent_to_map() returns, keeping the same io_end across a
> handle restart can still deadlock.
> 
> Fix this by using ext4_journal_ensure_credits_fn() with a callback that
> submits any pending bio, drops the current reference to the old io_end,
> and replaces it with a new one before restarting the handle. This only
> runs when a restart is actually needed, so normal bio merging is
> unaffected.
> 
> This deadlock was caught by syzbot; with this patch applied, the
> reproducer no longer hangs.
> 
> Fixes: 3f079114bf52 ("ext4: Convert data=journal writeback to use ext4_writepages()")
> Reported-by: syzbot+2cc28770f99213896a7c@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=2cc28770f99213896a7c
> Cc: stable@vger.kernel.org
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inode.c | 27 +++++++++++++++++++++++++--
>  1 file changed, 25 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index e3129353d4ed..998ff0eaba50 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -2712,6 +2712,20 @@ static int mpage_journal_page_buffers(handle_t *handle,
>  	return ext4_journal_folio_buffers(handle, folio, len);
>  }
>  
> +static int mpage_io_restart_fn(struct mpage_da_data *mpd)
> +{
> +	ext4_io_end_t *new_io_end;
> +
> +	ext4_io_submit(&mpd->io_submit);
> +	new_io_end = ext4_init_io_end(mpd->inode, GFP_KERNEL);
> +	if (!new_io_end)
> +		return -ENOMEM;
> +
> +	ext4_put_io_end_defer(mpd->io_submit.io_end);
> +	mpd->io_submit.io_end = new_io_end;
> +	return 0;
> +}
> +
>  /*
>   * mpage_prepare_extent_to_map - find & lock contiguous range of dirty pages
>   * 				 needing mapping, submit mapped pages
> @@ -2785,8 +2799,17 @@ static int mpage_prepare_extent_to_map(struct mpage_da_data *mpd)
>  				goto out;
>  
>  			if (handle) {
> -				err = ext4_journal_ensure_credits(handle, bpp,
> -								  0);
> +				/*
> +				 * Restarting the handle may wait for a commit,
> +				 * which can wait for writeback of folios in our
> +				 * pending bio or deferred io_end completion.
> +				 * Submit pending bios and rotate io_end before
> +				 * restarting so writeback can complete.
> +				 */
> +				err = ext4_journal_ensure_credits_fn(handle,
> +								     bpp, bpp,
> +								     0,
> +								     mpage_io_restart_fn(mpd));
>  				if (err < 0)
>  					goto out;
>  			}
> -- 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
