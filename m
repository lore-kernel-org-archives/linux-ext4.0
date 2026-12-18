Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619781;
	b=djM3giBHsIpP/+H1yxXjgZ3J7lGBEL56cZiHiAiD31PvrCwwuNfdaXjKLMo9zdjmiW14
	 KWCLbKC/S9R6PCFTeafvCjaWrroEEszRFzSuUbAr4Gq3FuKuRg/IhbF1oYygXKh3d66Kt
	 CSOpdwc+PptnjfCyucV8VdiNZEFkHyNssSXlDF7M4yiNN0FvakAA6auFu8H2sS3hZbfbV
	 40IhjXyLZzmIRW78To4YyZLP8Asl1zuRUUyeyRf63MVZXopjgtg3T4rgEVLAQLUEhsp5Z
	 aOM6OfvaNwd+z/3RYfxUhybnPuAnf8OVz1NYe1ZEMZGiFRIl58VAnIuD1IonQAsbTAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619781;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=Cf6JajeqrAUmyxXN9MRFYvM8qeCFn5kVsw3dmf455MqDJdyRpVRJglT9OK/LrCa4D6xZ
	 P+iazO1MQNVEZvNOYkGj+f3B2s9m755h8on5PXlsJpHgVyfy7SM9HSagoY7nKLUaATmyy
	 KKI9PPOoycEcLQw8nOC8Jw05a0uBLUGIovtTqiHk/RvSQN0NU9F9e41sW7XoRuob+h8Ym
	 Q4g6ea+zB/WY+PZvCbXnq6gULReR6dQ2qHRjOkOYdLgm3LyCLOrwsO6dDGXQRfHz3GFwG
	 mDVUL+y2gb+ZO3QUlIlklloZ4iqBUusY79d09qfTxQ43vy0yP0kXgyn8GBg8LkFBZ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1UFNrFgN;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1UFNrFgN;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20EE606A337;
	Fri, 18 Dec 2026 18:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20EE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1UFNrFgN;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1UFNrFgN
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 56C9E1F7CA;
	Fri, 18 Dec 2026 18:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619778; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=vMrTfVnwXMBz68ON+dsYKjAstUrWMaUSMkEAJhniCeTsw7Ck2PPZC87uannVTToaPkGri5
	J7xsONdNcd3wwzJ1lRWLlunu9oRekpR8gSYL2HCNy4WQ6rLEQlbrWWKb+ln67SGEXn3hqK
	CqC1caaNgAqyvXW17yV9Cgjd998pHwA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619778;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=1UFNrFgNc1arP3kXPv7M0S27xWJskr1dTAUUIkj9v+353smO2GetWcKMI8CuG8kqIdzRJI
	Pdjj+7R+e/rrexCw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=1UFNrFgN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619778; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=vMrTfVnwXMBz68ON+dsYKjAstUrWMaUSMkEAJhniCeTsw7Ck2PPZC87uannVTToaPkGri5
	J7xsONdNcd3wwzJ1lRWLlunu9oRekpR8gSYL2HCNy4WQ6rLEQlbrWWKb+ln67SGEXn3hqK
	CqC1caaNgAqyvXW17yV9Cgjd998pHwA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619778;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=1UFNrFgNc1arP3kXPv7M0S27xWJskr1dTAUUIkj9v+353smO2GetWcKMI8CuG8kqIdzRJI
	Pdjj+7R+e/rrexCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 42EF6134F4;
	Fri, 18 Dec 2026 18:49:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id qt7lDUKAJWsLewAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 18:49:38 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id CE9B3192470; Fri, 18 Dec 2026 19:49:37 +0100 (CET)
Date: Fri, 18 Dec 2026 19:49:37 +0100
From: Jan Kara <jack@suse.cz>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Ryusuke Konishi <konishi.ryusuke@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, Al Viro <viro@zeniv.linux.org.uk>, 
	Matthew Wilcox <willy@infradead.org>, linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Message-ID: <epdb3vfjp2tuxvyjcu75fwkomf67lkmpex2fi4mw6qgpkkplv4@af4qhwvwa5ar>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-7-ndokutovich@gmail.com>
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
In-Reply-To: <20261218180946.77-7-ndokutovich@gmail.com>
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
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,kernel.org,zeniv.linux.org.uk,infradead.org,vger.kernel.org,kvack.org];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 56C9E1F7CA
X-Spam-Flag: NO

On Fri 18-12-26 21:09:46, Nikolai Dokutovich wrote:
> dir_pages() computes the number of pages in a directory as:
> 
>     return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
>                            PAGE_SHIFT;
> 
> The cast to unsigned long is applied before the shift.  On 32-bit
> kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
> directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
> count.  On filesystems supporting large directories this can cause readdir
> and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
> directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
> the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
> ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
> qnx6 last_entry()/qnx6_readdir(), and prevent ext2 directory growth past
> its 32-bit on-disk size, so that those paths are correct end to end when
> dir_pages() starts returning the real page count.  Keep the patches
> together for stable backports so that this patch never exposes those
> shifts.
> 
> At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
> in unsigned long.
> 
> Perform the arithmetic and shift in 64 bits before converting the result
> to unsigned long.
> 
> Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  include/linux/pagemap.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
> index 73af18a37367..76e826cfcbe4 100644
> --- a/include/linux/pagemap.h
> +++ b/include/linux/pagemap.h
> @@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
>  
>  static inline unsigned long dir_pages(const struct inode *inode)
>  {
> -	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
> -			       PAGE_SHIFT;
> +	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
> +			       PAGE_SHIFT);

Let's use DIV_ROUND_UP_POW2 here and that fixes the overflow as well.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
