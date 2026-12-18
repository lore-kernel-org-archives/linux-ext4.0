Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619450;
	b=DSKPmWXnRRGGhfihdUGhuN6i8R08GjhGY9I0CwrQPohZCPE5vwSnQThgKgWG54f5AYdW
	 RC8QVcEa6F3/J2ZU1A87JOcgTamQcOJAJdApLEKS8ZG+P0sTu5qffvTLdTN3214S6zpFN
	 bFVwQXkjwPmmn9EhZT8pNvUbNjUDAI+AtW6wfhsUnAV7XIwsBlNVFVirCgMKhJBxdvmQ3
	 oxXSDqRuqmNKzxsQ6lqCOUJXQXfU60L2F/xDefYs6OxxKvhU6rEjw9l19tvpZYWA1+ZRS
	 SRtzNfk8T6TfW1Qkz5kz74iF0Klo20YaDaW6N8Xvrok9Is26M8WfK0He47COuJkh2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619450;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=e+HXxtkrkaAN1jmzZz58qPqf8mLJtSEU4UuXv+KulSIqMRG1anQlNOROp+GaFD1uPYHh
	 gqguPKaVHeTqrIuzONHzIDfzsb/QZm5RXqa9V5Z6NeU2/IARPeISMnwxpDYuaNZfHLG5o
	 l+PhIBLG0qjAAyquPgldbk5wwL+8PUGwlJgc0U54fnvbq3vTD4n3F0K0904NsnQNXFtoD
	 VGCJDUtGT73hRE8ZtHYBGi7CO/Sc/w6rR21C4TfswNe2ka4A8eC85QmQ7ISGSLPNkjaaa
	 XXFaMn03QxOrG6mFe+SCWW3u7e+m+JssxdG5lchxJ5dT6C0wCUxpXuZeS2n+BhRbvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9LHXVPNA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9LHXVPNA;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2397606A32E;
	Fri, 18 Dec 2026 18:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2397606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9LHXVPNA;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9LHXVPNA
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 203B41F390;
	Fri, 18 Dec 2026 18:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619442; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=yo9kFZWn0OX7JolC+sy1DNnlkNsLo9KnWjToMxai526f6z4X21A2cs6kwUYgG7oIa2MK+1
	y0XDw3jlJgicxiGGGLfmV4JjwJt32KQlpV7X3C1SiSbfsZWbEDlPmQh1uos+UlL8s5l+pt
	skBcxPCLvfo9B1xzyRi3wL75/CnnRdc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619442;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=9LHXVPNASLjJ7lnfY5tazdf5z2XttklM/hAxzwbN7xUj4Wgd0V6SwIHo2vHzD68+YNDoVh
	ERZ6f3H0ieNbDZAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9LHXVPNA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619442; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=yo9kFZWn0OX7JolC+sy1DNnlkNsLo9KnWjToMxai526f6z4X21A2cs6kwUYgG7oIa2MK+1
	y0XDw3jlJgicxiGGGLfmV4JjwJt32KQlpV7X3C1SiSbfsZWbEDlPmQh1uos+UlL8s5l+pt
	skBcxPCLvfo9B1xzyRi3wL75/CnnRdc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619442;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=9LHXVPNASLjJ7lnfY5tazdf5z2XttklM/hAxzwbN7xUj4Wgd0V6SwIHo2vHzD68+YNDoVh
	ERZ6f3H0ieNbDZAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0191C134F4;
	Fri, 18 Dec 2026 18:44:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id NM2LN/F+JWsPdgAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 18:44:02 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 84B5019246B; Fri, 18 Dec 2026 19:43:57 +0100 (CET)
Date: Fri, 18 Dec 2026 19:43:57 +0100
From: Jan Kara <jack@suse.cz>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Ryusuke Konishi <konishi.ryusuke@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, Al Viro <viro@zeniv.linux.org.uk>, 
	Matthew Wilcox <willy@infradead.org>, linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Message-ID: <qv3n7jgpfl7h2ezehku6jgcnorydcnxbep5rh6xc3dbifgrhit@wv24euy6fo5a>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-4-ndokutovich@gmail.com>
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
In-Reply-To: <20261218180946.77-4-ndokutovich@gmail.com>
X-Rspamd-Queue-Id: 203B41F390
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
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
	ARC_NA(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	RCPT_COUNT_TWELVE(0.00)[12];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,kernel.org,zeniv.linux.org.uk,infradead.org,vger.kernel.org,kvack.org];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Spam-Level: 
X-Spam-Score: -11.51

On Fri 18-12-26 21:09:43, Nikolai Dokutovich wrote:
> ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
> page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
> at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
> (n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
> page indices at or above 2^(32 - PAGE_SHIFT).
> 
> Use loff_t for the last-byte calculation with a 64-bit page offset and
> use folio_pos(folio) + offset for the readdir position.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  fs/ext2/dir.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
> index 5de32c221a83..7bb97035a895 100644
> --- a/fs/ext2/dir.c
> +++ b/fs/ext2/dir.c
> @@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
>  static unsigned
>  ext2_last_byte(struct inode *inode, unsigned long page_nr)
>  {
> -	unsigned last_byte = inode->i_size;
> +	loff_t last_byte = inode->i_size;
>  
> -	last_byte -= page_nr << PAGE_SHIFT;
> +	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
> +	if (last_byte <= 0)
> +		return 0;

How could last_byte be < 0 here?

>  	if (last_byte > PAGE_SIZE)
>  		last_byte = PAGE_SIZE;
>  	return last_byte;
> @@ -289,7 +291,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
>  		if (unlikely(need_revalidate)) {
>  			if (offset) {
>  				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
> -				ctx->pos = (n<<PAGE_SHIFT) + offset;
> +				ctx->pos = folio_pos(folio) + offset;

folio_pos() looks really awkward here. Please just use ((loff_t)n <<
PAGE_SHIFT.

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
