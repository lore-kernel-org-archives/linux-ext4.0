Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610715;
	b=FvkwNioGy3HS+zCcs3nQmsbc0+6VKisU4C18srh2Wc03H5+jOLrouybtugGIjh2+VxY3
	 3TUZsvmW4/QHpMZRpz/Cn0SKWZno9ptsvULBZ9xZJRP19tCjKI1kt10et88Cej1JZUktW
	 /L8a69Q8bW8CLcoDgUKWnKZp/qgrt1tu6w4Sr3XyMiVfwD24eip251ppAQCOs7zUJ9Y4h
	 4jyoPGcUIYvUjq2bVo9T5i1WduBD4rwMaAOahbttEPLbUS6/psJ29YmMEYze0FKELGqef
	 U0BuXZp1YZJlYx0HoJqTEB+G75TejnU+swac+n3m4ueKG2N1f3OSrUNWuAki+Jn/E5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610715;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=2T7aXuge6E4n5STczr1ZKhxX5eHO1fgf3ufIdYnlE0M=;
	b=Wx3HQm7hBtnY0Sa8T/yKw9jHBzMmdonto+flpoK1rxBu4YAmHenAn+s9W4UWuZB7O6sx
	 CjAnuBcaMU4437FN2WHiV9crlDLRxUPSMN3T5sQwGbfM6l5DvLopygHsbDRdhNdM5epio
	 AESAgPQ1F31xvU35H5vVkElJWvAmXFy+NOU2PlrHk0gvOdRzLywAGn77uKhmZjYHlkSK0
	 lhu97vaVqBTXXtt0xk9WZCGK3+aCtMIUWgLTveMp9BMj0pF/T6dx41McdgNcLRf9ms7OJ
	 uDkBDC5VeRRBjkI5k0mNyca/dBAxMNfNbTAzokXeWgWXUsyW2bM3JRlUAcF7UH58dBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ORGF9woZ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="ot/9uJQi";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ORGF9woZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="ot/9uJQi";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C8C606A32D;
	Fri, 18 Dec 2026 16:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C8C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ORGF9woZ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ot/9uJQi;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ORGF9woZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ot/9uJQi
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8DF88222BB;
	Fri, 18 Dec 2026 16:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797610711; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2T7aXuge6E4n5STczr1ZKhxX5eHO1fgf3ufIdYnlE0M=;
	b=ORGF9woZg83uteVGyOAnM/ix9R3r6P97fQJyUtBZYyPDT6ZBcc+B09mR66j390VP1nRQ9e
	oRFiPf/onQ+cbvej8zzhi7TOt/DhC7astI3ppxAse3wcBxLXQ8W9Ch7Nj3CBd6ulP6VrGE
	/dsyyOnp6kvNbADHWrAn7nSzN4gu4lM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797610711;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2T7aXuge6E4n5STczr1ZKhxX5eHO1fgf3ufIdYnlE0M=;
	b=ot/9uJQi5xPCKHupW8HKLvGQkgbGi+mWxKzgyK9MtNGTTokzmAUQoHoRt4JO1s/IDQd7mu
	TWq7XsuY4bbn0kCw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=ORGF9woZ;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="ot/9uJQi"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797610711; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2T7aXuge6E4n5STczr1ZKhxX5eHO1fgf3ufIdYnlE0M=;
	b=ORGF9woZg83uteVGyOAnM/ix9R3r6P97fQJyUtBZYyPDT6ZBcc+B09mR66j390VP1nRQ9e
	oRFiPf/onQ+cbvej8zzhi7TOt/DhC7astI3ppxAse3wcBxLXQ8W9Ch7Nj3CBd6ulP6VrGE
	/dsyyOnp6kvNbADHWrAn7nSzN4gu4lM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797610711;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2T7aXuge6E4n5STczr1ZKhxX5eHO1fgf3ufIdYnlE0M=;
	b=ot/9uJQi5xPCKHupW8HKLvGQkgbGi+mWxKzgyK9MtNGTTokzmAUQoHoRt4JO1s/IDQd7mu
	TWq7XsuY4bbn0kCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 59B1B1348F;
	Fri, 18 Dec 2026 16:18:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id tE+AE9dcJWtpbAAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:18:31 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 135D7192405; Fri, 18 Dec 2026 17:18:31 +0100 (CET)
Date: Fri, 18 Dec 2026 17:18:31 +0100
From: Jan Kara <jack@suse.cz>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
	Keith Busch <kbusch@kernel.org>, David Sterba <dsterba@suse.com>, 
	Namjae Jeon <linkinjeon@kernel.org>, Sungjong Seo <sj1557.seo@samsung.com>, 
	Yuezhang Mo <yuezhang.mo@sony.com>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
	Yangtao Li <frank.li@vivo.com>, Dave Kleikamp <shaggy@kernel.org>, 
	Ryusuke Konishi <konishi.ryusuke@gmail.com>, Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	linux-fsdevel@vger.kernel.org, exfat@lists.linux.dev, linux-ext4@vger.kernel.org, 
	jfs-discussion@lists.sourceforge.net, linux-nilfs@vger.kernel.org, ntfs3@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/11] ext2: report the direct I/O alignment
Message-ID: <rq6ysjm6h53gh4y65unhjxez6beudpoabl3dhxnuz7ol56vpu7@cuk7nvpm7cad>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
 <20261218101202.241119-5-zwwe1f@gmail.com>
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
In-Reply-To: <20261218101202.241119-5-zwwe1f@gmail.com>
X-Rspamd-Queue-Id: 8DF88222BB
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[24];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[kernel.org,zeniv.linux.org.uk,suse.cz,lst.de,suse.com,samsung.com,sony.com,mail.parknet.co.jp,dubeyko.com,physik.fu-berlin.de,vivo.com,gmail.com,paragon-software.com,vger.kernel.org,lists.linux.dev,lists.sourceforge.net];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from]
X-Spam-Level: 
X-Spam-Score: -11.51

On Fri 18-12-26 18:11:55, Chung-Wei Lan wrote:
> ext2 does direct I/O with iomap to the block device it is mounted on.
> Report the alignment that needs with generic_fill_statx_dioalign(): the
> DMA alignment of the device for memory, and its logical block size for
> file offsets.
> 
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext2/inode.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
> index 9a5416fcd8ab..7db0d4f90837 100644
> --- a/fs/ext2/inode.c
> +++ b/fs/ext2/inode.c
> @@ -1628,6 +1628,7 @@ int ext2_getattr(const struct mnt_idmap *idmap, const struct path *path,
>  			STATX_ATTR_NODUMP);
>  
>  	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);
>  	return 0;
>  }
>  
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
