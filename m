Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936779;
	b=fChTmsGuEPQPllcie/fN9xxkbl91RwzM3CT6kf6p2r0WdqnBsO0D/6CF2UptQr2dO+jj
	 ZfltNuN5XXG+s/PHWYeKubT8jK/iDvLdEXBYURPBdT/lA6q9pd5Wp0D/oVFWt/+fQXhv3
	 Otrc+19gdlSjcTmqSjY555/MfItH+dmslp9rdp9BX98Y2CiMC0Jur3V4S50XkCxqd/JBA
	 fln5DuYPhJ5z5f98+QRKTmjXekqew5QQ3B1vGwPP5bYYJhfLpvlQE4vPfea3rftUXxo6h
	 UoFVo4UV+fwb1hqojQ9GAMbW/y8cTqkbVM8uMbkSYzKl/YOzXFW3+tsIHCY7sRzsiiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936779;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=fxuBbYhEjs4E4CisyIF0/C1N1gDswqusLdThKdz95mE=;
	b=2hIUpvy6jVz/2MpER12asJwf4Iil7eDfcst2ILCWF4JumjUJgThAFDjUFy7kY1eIfWtt
	 cThGtGGcl5SZZ+JZtsSm1ILjh78+UucQduA0G1HtNqggt0KaXHapcTvDBrXGi7Pfmhrd+
	 eUtUKt5k3cvnurxT9UmqLGxcX5ivCML8j9hudVSS2fGE9RY/wAtvUOfxvHUaEOVDNYJzq
	 JLMLSZ9NzMMe+gXNMocf/LsTmMoiNhahlj3kxjRZWIj2uqg4ZN3BA4ZoqqIcZTUc0qbcG
	 uWZ2BvC+6Gwt9WwOBo25XSZfMbQgP8JiPMbIyHXuPFVYzpyJL28MTDgRkEFKFvrH0ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aLmx1wyD;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jv9lnnMo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=TDNhgZjq;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=k21I94Vu;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B5D606A31A;
	Tue, 22 Dec 2026 10:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aLmx1wyD;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jv9lnnMo;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=TDNhgZjq;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=k21I94Vu
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3DED11F455;
	Tue, 22 Dec 2026 10:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797936777; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fxuBbYhEjs4E4CisyIF0/C1N1gDswqusLdThKdz95mE=;
	b=aLmx1wyD8tpMoojL2GGL/8CwiY2KJtKOhHpM7ACpjLn/r+2WenVaIkurJUEWHe+PmtAvPv
	+AJKG9R0+jheia4gE8aSHB7vUPtR+h1ZTbCTcJHNOCZdZWFBX4V4nzyPGY+g5J123/eZfy
	XN3ZfKUyyw+Fmh5nLAsEttIgS3eYEh4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797936777;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fxuBbYhEjs4E4CisyIF0/C1N1gDswqusLdThKdz95mE=;
	b=jv9lnnMohqMK79BOzSyU28NOAiA47cdxY3G22h9iUWJJfmNaz+B/biSEfNQeS+421TaH1t
	v0xQ7Y8zaJ9NogCg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=TDNhgZjq;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=k21I94Vu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797936776; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fxuBbYhEjs4E4CisyIF0/C1N1gDswqusLdThKdz95mE=;
	b=TDNhgZjqlCfayumxwH/IwJJLfkxG39ryYCbVTmUrn/0pBUbRJPNoBz1F9UBTEdXMKbJvJc
	//gF9xE+VIiDyd96GRiAQQ+nmtvXnBw/YVEG1fzmJtvVnUxc2bQfnZPAvQswyjvYmZeUd5
	qSt13dz6g5vqQ7GZzuMjlfvCpw0yNls=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797936776;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fxuBbYhEjs4E4CisyIF0/C1N1gDswqusLdThKdz95mE=;
	b=k21I94Vu49u+MdBkr4BgTjZCdgfxC4uZyE3pcrxkxcDr0t97PWYilLlKVtJXz4DHQBJK87
	e65dEhkeaUqupGDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1D41B1363A;
	Tue, 22 Dec 2026 10:52:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbsOBohWKmvcawAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 22 Dec 2026 10:52:56 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id AF5181C0F0A; Tue, 22 Dec 2026 11:52:55 +0100 (CET)
Date: Tue, 22 Dec 2026 11:52:55 +0100
From: Jan Kara <jack@suse.cz>
To: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	Lingxing Guo <lingxing.guo@linux.dev>, linux-ext4@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/8] ext4: restore inline data when converting it to
 an extent fails
Message-ID: <5tegzfynstvpreh7zg55ejzhvqb4pijlar5x7ais4ijq5pc5ca@qftb6pmq73fs>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
 <20261222082857.734341-4-petr.vanek@e2b.dev>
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
In-Reply-To: <20261222082857.734341-4-petr.vanek@e2b.dev>
X-Rspamd-Queue-Id: 3DED11F455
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
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[15];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,linux.dev,vger.kernel.org,kernel.org];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,e2b.dev:email]
X-Spam-Level: 
X-Spam-Score: -11.51

On Tue 22-12-26 09:28:52, Petr Vaněk wrote:
> ext4_convert_inline_data_to_extent() drops the inline data before it
> maps block 0.  If mapping fails, it truncates the file, but by then the
> old bytes are only in the clean folio 0.  A write that starts past
> block 0 never maps or dirties block 0, so once the folio is reclaimed
> the file's old data is gone.
> 
> On a nodelalloc mount this happens whenever such a write fails with
> -ENOSPC on a full filesystem:
> 
>   mkfs.ext4 -O inline_data /dev/vdb 64M
>   mount -o nodelalloc /dev/vdb /mnt
>   xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
>   xfs_io -f -c "falloc 0 64m" /mnt/fill            # ENOSPC, fs is full
>   xfs_io -c "pwrite -S 0x62 4096 4096" /mnt/small  # ENOSPC
>   umount /mnt; mount -o nodelalloc /dev/vdb /mnt
>   od -c /mnt/small                                 # 42 zero bytes, not 'a'
> 
> Restore the inline data from folio 0 when mapping block 0 fails.  The
> folio is up to date and locked, and a failed mapping leaves it intact.
> The -ENOSPC retry then finds the inline data again and converts it
> properly, and the truncate that follows has no block to remove.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/
> Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inline.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index 360c06441c8f..29ddd1654d07 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -24,6 +24,9 @@
>  
>  static int ext4_da_convert_inline_data_to_extent(struct address_space *mapping,
>  						 struct inode *inode);
> +static void ext4_restore_inline_data(handle_t *handle, struct inode *inode,
> +				     struct ext4_iloc *iloc,
> +				     void *buf, int inline_size);
>  
>  static int ext4_get_inline_size(struct inode *inode)
>  {
> @@ -654,6 +657,17 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
>  	} else
>  		ret = ext4_block_write_begin(handle, folio, from, to,
>  					     ext4_get_block);
> +	/*
> +	 * Block 0 is not mapped, so put the inline data back from the folio:
> +	 * a retry would find nothing to convert, and the data would survive
> +	 * only in the clean folio.
> +	 */
> +	if (ret) {
> +		void *kaddr = kmap_local_folio(folio, 0);
> +
> +		ext4_restore_inline_data(handle, inode, &iloc, kaddr, to);
> +		kunmap_local(kaddr);
> +	}
>  	clear_buffer_new(folio_buffers(folio));
>  
>  	if (!ret && ext4_should_journal_data(inode)) {
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
