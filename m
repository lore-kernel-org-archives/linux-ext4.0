Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619665;
	b=q60mgENzTrp7UXAvJGhT8B5y83+ph1LEpnul2SK4lfwpRKhoB2t/tpRColNDZxfLXJmO
	 Jvo++jOnMw4CPF8QcPWZSUsNhF3WGqKFCPao+I346ktb3/Knw0faSZaE5rRG+pnJchbIr
	 ckNWfSE5SsjcsWkb12QlKlZGiq1qB4Ju1MZ60fkNPbsNDRaBqS+hq3iMkBsouLSnNzxhX
	 txKddT2qqPvjpg/TTwSWgwuvcj3ouDie7vQnUZTTf8ow2MfjfXYRzsWokH0lRrnXSIW9r
	 M40/D7rKjPcK4iT4IHBCSATq6oqzUMwIApQHVPMGwNlU038ahzdM/5yyMvygtvN6PzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619665;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=imuOvC21rUvbJrQn1KaZtdfE5XqG9pSS5SMujWtNGpsKIuHv1fsM9uHgdTC48mvBB81A
	 EQN9Qc4dkNa//2TgF4XbnLO+sg6xrNR10n9bH9JGdjN2JFKLh0ls4VIi8Q3C3OmB8s5Vi
	 q3yLwHT6neRdn7voZHIFLBayLuLNhjaKYEnw27BMXA9NN1zq+uv+Hl7QfBRjZVd19nsq5
	 9jCHwjA43XZAOICkw8kaVyd3x6lLv+v0huWH/3WX3228GiB+KermW9MzU3o/cMCpvj5As
	 eM/1L3PaQBvdECwz7mL5qbmM2/57xaMtwNEv47BdHhWTbJY7R03Bgr48DJt6PUwsL5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PiNdPTQE;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PiNdPTQE;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3252B606A32D;
	Fri, 18 Dec 2026 18:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3252B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PiNdPTQE;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PiNdPTQE
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 403401F74B;
	Fri, 18 Dec 2026 18:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619662; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=oHMQA5LMepHwzybD8iI6UHaiWw0104V9TDII8KKgYn2rbRFiXtYT/6fwWy7vzINrdiBO62
	0cs+M+HWyga0C8U2bPS7NelLhpbwsa4dwpr8wXF+6pc/S4KFsea3KpxXCRbZrxc9hz/SPc
	bygrbJi+gRh+chpeNPrEB9p5S+ME/1o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619662;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=PiNdPTQESXXn10ppFmhvCSu3Me32GLH0LJJNFbFRDGX0j01dlYdADw4n2AmmlsnhOWERn7
	SYgY+RxPXaP9X6Dw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=PiNdPTQE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619662; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=oHMQA5LMepHwzybD8iI6UHaiWw0104V9TDII8KKgYn2rbRFiXtYT/6fwWy7vzINrdiBO62
	0cs+M+HWyga0C8U2bPS7NelLhpbwsa4dwpr8wXF+6pc/S4KFsea3KpxXCRbZrxc9hz/SPc
	bygrbJi+gRh+chpeNPrEB9p5S+ME/1o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619662;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=PiNdPTQESXXn10ppFmhvCSu3Me32GLH0LJJNFbFRDGX0j01dlYdADw4n2AmmlsnhOWERn7
	SYgY+RxPXaP9X6Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1B971134F4;
	Fri, 18 Dec 2026 18:47:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id P5PTA85/JWsceQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 18:47:42 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9C44A19246D; Fri, 18 Dec 2026 19:47:41 +0100 (CET)
Date: Fri, 18 Dec 2026 19:47:41 +0100
From: Jan Kara <jack@suse.cz>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Ryusuke Konishi <konishi.ryusuke@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, Al Viro <viro@zeniv.linux.org.uk>, 
	Matthew Wilcox <willy@infradead.org>, linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 4/6] ext2: reject directory growth beyond 32-bit size
 limit
Message-ID: <bgyy35oc5sjwlmhpwcqxfscfjbrwl2a6summzkdllqr5z5ceyv@5ickhijfd66g>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-5-ndokutovich@gmail.com>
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
In-Reply-To: <20261218180946.77-5-ndokutovich@gmail.com>
X-Rspamd-Queue-Id: 403401F74B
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Spam-Level: 
X-Spam-Score: -11.51

On Fri 18-12-26 21:09:44, Nikolai Dokutovich wrote:
> ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
> field; the high 32 bits (i_size_high) are only used for regular files.
> Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
> writing the inode back stores zero and the directory appears empty after
> eviction or remount.
> 
> This is already reachable on 64-bit kernels, and on 32-bit kernels with
> page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
> kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
> append a new chunk when it would make the directory size exceed U32_MAX
> and return -ENOSPC.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org

No need to CC stable. This is purely theoretical problem.

> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Otherwise looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext2/dir.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
> index 7bb97035a895..a20522ade0b3 100644
> --- a/fs/ext2/dir.c
> +++ b/fs/ext2/dir.c
> @@ -511,6 +511,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
>  		kaddr += folio_size(folio) - reclen;
>  		while ((char *)de <= kaddr) {
>  			if ((char *)de == dir_end) {
> +				if (dir->i_size + chunk_size > U32_MAX) {
> +					err = -ENOSPC;
> +					goto out_unlock;
> +				}
>  				/* We hit i_size */
>  				name_len = 0;
>  				rec_len = chunk_size;
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
