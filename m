Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345423;
	b=SHBtVeZN/0IUavyK9Ho8JTZeLW1lAFtV/Hds2tvbl6xVAr1D9VyRc2wzkl8BJPOljcZU
	 6cbA0jwm2uSiZ/Z475+kKgodcKuvjrUmfOgxrnjDvq1Iy+DRVRpKj+N6uOSftczluTJ/p
	 JITL4qT6vjtJfs/YneN/IiWCQN4ZoRTXS5azwpftEWYDvugITM4USU0BXYlptnj5Hc9wz
	 x2yvsctBqqaYwZxJgPcgO0WTOaHYTcTzyjyf+4Ilq6DhEmtGCEyHpat0YgD3roDt97ZFB
	 q5wnL9KmsGIV+2rs1lT88ISxmM9MBPACo1qC0GHdeEGunqitf62RaPb6t+mXV4JtmgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345423;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=Km3O7Vt8S/w5GX4Bf46CqxAuup0zcfWY1xfZIzR2iUs=;
	b=tZUvot07/VsOqRfZSKuena53S0KXl38sQ2MTbrn+L6Vf4OCXmICRaJFrR643WGCXJU+q
	 u3v9cVhZYItglzCJYyLSHRstYU0P6LBdRFLXf8VpyD39gi3/kVemQHkD48Ji+3oJAehN9
	 jie4Wazrr8BgVi13VJ/47+QBh0bmSg1pXlteAZNfhN5aPQbxfbUi29Ia5TCC6DfZNFS2D
	 qp7lzGDJ5RbGkHUZH3/BcD1x+3YkU2N4jzV07CrvXTRLPgoH6DOEdGzFrgDRTQz3bjE1d
	 15TE+4tagJUcKrT+qRY6OeYE1o67ldNJwNLUnnaSL570uxr0NrO1CAXS01GkzEqe/HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=j80yIU5S;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VLvKt5z6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=j80yIU5S;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VLvKt5z6;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31772606A689
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 14:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31772606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=j80yIU5S;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VLvKt5z6;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=j80yIU5S;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VLvKt5z6
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C22B722404;
	Tue, 15 Dec 2026 14:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797345419; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Km3O7Vt8S/w5GX4Bf46CqxAuup0zcfWY1xfZIzR2iUs=;
	b=j80yIU5S7dW8ckPR1VsguQa/9LVXqgenZdqAY1DUHzM/igT9p+akb0+v5jBMdQ9QAk7CnZ
	6iRioCtBxPV8IQ4tNmBAYsNYpVc9GGZc6v4b00vaX3Y8L2ibwSW00sNW9dYfF6C3Ban5h7
	74u9Byuk4uCpR1kubrwx1tta2wX2Dhk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797345419;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Km3O7Vt8S/w5GX4Bf46CqxAuup0zcfWY1xfZIzR2iUs=;
	b=VLvKt5z66pMk6y+YoEbf9UlAiA6Y9B01s9K6mzm9d3BKADqIR7unyTUG4zjqTWPjvcxV/M
	8HerGp7Myp+x61Dg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797345419; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Km3O7Vt8S/w5GX4Bf46CqxAuup0zcfWY1xfZIzR2iUs=;
	b=j80yIU5S7dW8ckPR1VsguQa/9LVXqgenZdqAY1DUHzM/igT9p+akb0+v5jBMdQ9QAk7CnZ
	6iRioCtBxPV8IQ4tNmBAYsNYpVc9GGZc6v4b00vaX3Y8L2ibwSW00sNW9dYfF6C3Ban5h7
	74u9Byuk4uCpR1kubrwx1tta2wX2Dhk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797345419;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Km3O7Vt8S/w5GX4Bf46CqxAuup0zcfWY1xfZIzR2iUs=;
	b=VLvKt5z66pMk6y+YoEbf9UlAiA6Y9B01s9K6mzm9d3BKADqIR7unyTUG4zjqTWPjvcxV/M
	8HerGp7Myp+x61Dg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5147813408;
	Tue, 15 Dec 2026 14:36:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id TRr9EItQIWt7ZgAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 14:36:59 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id DC80511EA2A; Tue, 15 Dec 2026 15:36:58 +0100 (CET)
Date: Tue, 15 Dec 2026 15:36:58 +0100
From: Jan Kara <jack@suse.cz>
To: Zizhen Liu <pointerliu@126.com>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Tahsin Erdogan <tahsin@google.com>, 
	Zhao Gongyi <zhaogongyi@bytedance.com>, linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: reject removal of a missing xattr entry in
 ext4_xattr_set_entry
Message-ID: <rqlqyj75537qe4m7pq7pl22mxlr4bmbrnqxrzpwyuhlt4mzqrm@52hgg6nnm7ph>
References: <20261212133057.1514128-1-pointerliu@126.com>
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
In-Reply-To: <20261212133057.1514128-1-pointerliu@126.com>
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
	FREEMAIL_TO(0.00)[126.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	FREEMAIL_ENVRCPT(0.00)[126.com,gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,google.com,bytedance.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30
X-Spam-Flag: NO
X-Spam-Level: 

On Sat 12-12-26 21:30:57, Zizhen Liu wrote:
> When removing an extended attribute (!i->value), ext4_xattr_set_entry()
> should only shift the entry list when s->here points to a valid found
> entry that ends at or before the list terminator.
> 
> Commit e290c77088e6 ("ext4: fix OOB memmove in ext4_xattr_set_entry")
> currently validates the value offset before the value-removal memmove()
> when !s->not_found && here->e_value_size && !here->e_value_inum, but
> leaves the subsequent name-removal memmove() unguarded. When
> ext4_xattr_ibody_find() skips searching the in-inode xattr space because
> EXT4_STATE_XATTR is clear, it returns 0 and leaves is->s.not_found at
> the caller's initializer (0 in ext4_destroy_inline_data_nolock()), so
> ext4_xattr_set_entry() treats the insertion point s->here == last as a
> found entry. If the bytes at s->here carry e_value_size == 0 or a
> non-zero e_value_inum, the value-removal guard is bypassed and execution
> reaches the name-removal memmove().

This feels like you're fixing a wrong thing in a wrong place. How can it
happen that we get to ext4_destroy_inline_data_nolock() without
EXT4_STATE_XATTR set? Generally getting into a situation we think we have
inline data without EXT4_STATE_XATTR is the place where things are wrong
and we need to fix them there.

								Honza

> 
> Subtracting EXT4_XATTR_LEN(name_len) from last then underflows the
> (void *)last - (void *)here + sizeof(__u32) length calculation in
> size_t, causing memmove() to overrun the buffer and crash the kernel on
> a crafted or corrupted inline-data ext4 filesystem image.
> 
> Require every removal to be backed by a found entry (!s->not_found) that
> ends at or before last before executing either removal memmove(), and
> otherwise report EXT4_ERROR_INODE() and return -EFSCORRUPTED.
> 
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified in QEMU on mainline v7.4-rc6.
> 
> Fixes: dec214d00e0d ("ext4: xattr inode deduplication")
> Fixes: e290c77088e6 ("ext4: fix OOB memmove in ext4_xattr_set_entry")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>
> ---
>  fs/ext4/xattr.c | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> 
> diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> index 277731c424a0..14524181f03d 100644
> --- a/fs/ext4/xattr.c
> +++ b/fs/ext4/xattr.c
> @@ -1741,6 +1741,25 @@ static int ext4_xattr_set_entry(struct ext4_xattr_info *i,
>  		}
>  	}
>  
> +	/*
> +	 * Removing an entry shifts the tail of the entry list left by
> +	 * EXT4_XATTR_LEN(name_len), starting at s->here.  That is only
> +	 * well defined when s->here is a real entry that ends at or
> +	 * before the list terminator.  A stale search state (see
> +	 * ext4_xattr_ibody_find() returning without searching when
> +	 * EXT4_STATE_XATTR is clear) can leave s->here at the insertion
> +	 * point, which makes the subtraction in the removal path wrap to
> +	 * a huge size_t and memmove() run out of bounds.
> +	 */
> +	if (!i->value &&
> +	    (s->not_found ||
> +	     (void *)last < (void *)here + EXT4_XATTR_LEN(name_len))) {
> +		EXT4_ERROR_INODE(inode,
> +				 "corrupted xattr: invalid entry removal");
> +		ret = -EFSCORRUPTED;
> +		goto out;
> +	}
> +
>  	/*
>  	 * Getting access to old and new ea inodes is subject to failures.
>  	 * Finish that work before doing any modifications to the xattr data.
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
