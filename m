Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867953;
	b=0/tZEawbYyZ/CRjUvgo+AuRiJxfz5h/HNoJJ4XMZhGUxHyl7+s1JaC3W3xlfjhHxjluW
	 Pt+DAC3Se94NPrUYBjpDFSzxE1HeJSNzbNkiwPS/YBFU1xg93oX8MybngSAU1iVjiLbn7
	 sn+duz3dm1yNulKG2dLVJmgF1sAoijl3DOkdXtiTdGfz+GcB8p6RLKmFT6qd8e3z/nBiq
	 SQj6z+gVBCbv7lGekSIG/ut9ncstLH2Ag5Q6tiFomDFwIb2bGn4hGsGjm2TwLR5NCoqI8
	 /MabrqQyjMJWLLT601rCCEyZhcMdFNO9mias+xWAiB602mLmCX8jhcH94TTPMOsTmKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867953;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=aUDcxuAemO+1/76yCvziJ3is8HDuBmE2DEZhX1Ax5UA=;
	b=rws+BjfT98uEBD7siMPMoLivrrKFUeLoNsINyRJT1d4hn+hAOhBuonkmyLgkKVNlQrh8
	 MkZzwTy8J3tXoOd80iYeZl1SX1G7AZkg3L0lr48l4mtDjgG7M/AzMc+qQNoRjBdVw78FP
	 WEtbmEDdeNvPz8fjtbOF0z1L5TLn/Fc5OeBYv9XpEOz2atgluy1bGfxSpmnMLGb+x9r3x
	 ia513BjVmg+K2kgfOJE/W5fKnArSJg20b06PrbtJfHcV8kDsJr6ySihvfpz3WNUkd3Fij
	 NeBUuJjtshwzPvaa81nAzlbh5ffEu1oqreUZkNKHz1cY6UnL2W4JOtqVaUdJKApm61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QVJXpyBF;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ShnTHach;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QVJXpyBF;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ShnTHach;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825F6606A31A;
	Mon, 21 Dec 2026 15:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QVJXpyBF;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ShnTHach;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QVJXpyBF;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ShnTHach
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 8397E1FD6B;
	Mon, 21 Dec 2026 15:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797867950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aUDcxuAemO+1/76yCvziJ3is8HDuBmE2DEZhX1Ax5UA=;
	b=QVJXpyBF1MpP9QeSYXcaLixfyFldz3h3vrcaTb5CsMt9WjWdwmf2oipZBNcZIEVN/1i/mr
	o1GJkE7g8P6Qn61pg07asLaaS4DzOgHE7LkiilWnX3Hqezg8j0r6OLfKoZslMy2lOwW6Xx
	PWGf/txDVUhypWQu+D+YD7fgEZr87ZQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797867950;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aUDcxuAemO+1/76yCvziJ3is8HDuBmE2DEZhX1Ax5UA=;
	b=ShnTHachZFxinTuxumJfhs0Fh2j41ekhjbGpJ7QojyGo6oVdjR7N/Cd6mh2RtUw2R8B3FB
	3NyCBbocIm9VGKCQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=QVJXpyBF;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=ShnTHach
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797867950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aUDcxuAemO+1/76yCvziJ3is8HDuBmE2DEZhX1Ax5UA=;
	b=QVJXpyBF1MpP9QeSYXcaLixfyFldz3h3vrcaTb5CsMt9WjWdwmf2oipZBNcZIEVN/1i/mr
	o1GJkE7g8P6Qn61pg07asLaaS4DzOgHE7LkiilWnX3Hqezg8j0r6OLfKoZslMy2lOwW6Xx
	PWGf/txDVUhypWQu+D+YD7fgEZr87ZQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797867950;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aUDcxuAemO+1/76yCvziJ3is8HDuBmE2DEZhX1Ax5UA=;
	b=ShnTHachZFxinTuxumJfhs0Fh2j41ekhjbGpJ7QojyGo6oVdjR7N/Cd6mh2RtUw2R8B3FB
	3NyCBbocIm9VGKCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5F6401363A;
	Mon, 21 Dec 2026 15:45:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id aUswFq5JKWtuWgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 15:45:50 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id EE23D192659; Mon, 21 Dec 2026 16:45:45 +0100 (CET)
Date: Mon, 21 Dec 2026 16:45:45 +0100
From: Jan Kara <jack@suse.cz>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, yizhang089@gmail.com, chengzhihao1@huawei.com, 
	yangerkun@huawei.com, yukuai@fnnas.com
Subject: Re: [PATCH] ext4: clear DISKSIZE_GROW_PENDING on memory failure
 folio punch
Message-ID: <37f7rk7fu7zfp5tixwhzlc72lk4cclz7i7vbrocix3g2k6psxt@dhzm2yg4ydqg>
References: <20261208032531.923720-1-yi.zhang@huaweicloud.com>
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
In-Reply-To: <20261208032531.923720-1-yi.zhang@huaweicloud.com>
X-Rspamd-Queue-Id: 8397E1FD6B
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWELVE(0.00)[15];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,fnnas.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Spam-Level: 
X-Spam-Score: -11.51

On Tue 08-12-26 11:25:31, Zhang Yi wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
> 
> ext4_iomap_mark_disksize_pending() sets EXT4_STATE_DISKSIZE_GROW_PENDING
> for the zeroed EOF block which straddles i_disksize. The state is
> normally cleared when an ioend covering that block completes, or when
> the block is discarded through ext4_iomap_discard_folio(), truncate or
> unlink.
> 
> A dirty folio containing the pending block can also be removed from the
> page cache without writeback by the memory failure handling
> (generic_error_remove_folio() -> truncate_inode_folio()), which does not
> go through any of these paths. The bit then stays set forever, since no
> ioend will ever cover the pending block and later writeback of data
> beyond it waits for the bit indefinitely, hanging umount in
> ext4_sync_fs().
> 
> Implement ->error_remove_folio for the iomap address space operations
> and clear the state when the removed folio covers the pending range.
> Clear it before the folio is removed, while it is still attached to the
> mapping and locked, so a concurrent
> ext4_iomap_mark_disksize_pending() cannot re-arm the state for this
> folio.
> 
> Note that the trade-off is that once we clear the pending state,
> i_disksize may move forward without the zeroed data being written back.
> This could expose stale data on disk. However, this is consistent with
> the old buffer_head data=ordered path. Since this is a hardware-level
> error, only best-effort handling is attempted. If necessary, it can
> later be handled the same way as DATA_ERR_ABORT, because the mapping
> has already been marked with -EIO.
> 
> Reported-by: syzbot+dff60cf055441c35f817@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/linux-ext4/6b15c535.5bcce40b.3b9993.0091.GAE@google.com/
> Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")
> Signed-off-by: Zhang Yi <yi.zhang@huawei.com>

Looks ok to me. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inode.c | 37 ++++++++++++++++++++++++++++++++-----
>  1 file changed, 32 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..c477ffa6a16cb 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4445,11 +4445,26 @@ static int ext4_iomap_map_writeback_range(struct iomap_writepage_ctx *wpc,
>  	return 0;
>  }
>  
> +/*
> + * Clear the disksize-grow-pending state if the discarded part of @folio,
> + * i.e. [@pos, folio_next_pos(folio)), covers the zeroed EOF block which
> + * straddles i_disksize.  The pending block is going away without being
> + * written back, so no ioend can cover it anymore.
> + */
> +static void ext4_iomap_clear_disksize_pending_folio(struct inode *inode,
> +		struct folio *folio, loff_t pos)
> +{
> +	loff_t pstart, plen;
> +
> +	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
> +	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
> +		ext4_iomap_clear_disksize_pending(inode);
> +}
> +
>  static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
>  {
>  	struct inode *inode = folio->mapping->host;
>  	loff_t length = folio_pos(folio) + folio_size(folio) - pos;
> -	loff_t pstart, plen;
>  
>  	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
>  
> @@ -4457,9 +4472,21 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
>  	 * Clear the disksize-grow-pending state if the zeroed EOF block
>  	 * fails to write back and is discarded.
>  	 */
> -	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
> -	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
> -		ext4_iomap_clear_disksize_pending(inode);
> +	ext4_iomap_clear_disksize_pending_folio(inode, folio, pos);
> +}
> +
> +static int ext4_iomap_error_remove_folio(struct address_space *mapping,
> +					 struct folio *folio)
> +{
> +	/*
> +	 * The zeroed EOF block that straddles i_disksize can also be
> +	 * removed from the page cache without writeback.  Clear the
> +	 * pending i_disksize state here, in case no ioend covering the
> +	 * pending range is ever submitted.
> +	 */
> +	ext4_iomap_clear_disksize_pending_folio(mapping->host, folio,
> +						folio_pos(folio));
> +	return generic_error_remove_folio(mapping, folio);
>  }
>  
>  static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
> @@ -4699,7 +4726,7 @@ static const struct address_space_operations ext4_iomap_aops = {
>  	.release_folio		= iomap_release_folio,
>  	.migrate_folio		= filemap_migrate_folio,
>  	.is_partially_uptodate  = iomap_is_partially_uptodate,
> -	.error_remove_folio	= generic_error_remove_folio,
> +	.error_remove_folio	= ext4_iomap_error_remove_folio,
>  	.swap_activate		= ext4_iomap_swap_activate,
>  };
>  
> -- 
> 2.52.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
