Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610856;
	b=uYOZVw4oP1Kl5GM8udnA9aRZLbmuRrEQXPodfBu4JDwMKeKaI6Xev902t774wPVZSYRr
	 Sm9kQX9mXOroMTNetQNqJkVBtUL/HxD2q1KvtbbMrgh6PzQTpABk46WgoKuyvcZ5ZfqO+
	 s6PMOVcYQe5dhxZqZ0KPzzwAaxZj2E31079lubrjxnmQUC8cRwb2/7hCGB7R2BrDxB3uc
	 EAD2Ikx+sJdX4v/EaJ1mnCjWom7g34+3cTJNsXfLnbm3Phz//WHYfGdePgLdEwV0SKw8C
	 5eNa1VZjZxqpkzlN7PWR7xztjk+XDAfeh1CV2WTsgmFuiJPBlEFuGG6qZSeTVqM9LKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610856;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=Yr//PIRLWcURTmDT3nE4i1zU69N9DTJ5RgFoGik+O1Y=;
	b=i9onPgmobmSYPh+AOBrZbZ58viIjFn9/2n5WX6GJGIU44G90IJteMJ8Z2JDoCGPf5pko
	 dWU66qaIkiRJ988de0Ezkz/z6SqKT5rnOCk51VhWr21blD+mhImFP6vj0lql3nl4TmUso
	 o8D+mWlO9OU5R9e4QkVCj4dzXt3DpadPu8fJXhWQtcn9iuTuS7qUg6Lige2tgWHRTmObH
	 FPAWG7rqZkT/vP3HPoUWLe16IjkvTSALKea5kgo/6SQfx3fhVKTQR0ZO5xQjAglMqbtWQ
	 4J4/5Ec2wDC/LQiNu4tU4rsN3sK0/i1iL1MIlDeIAK6zONVYUQFY7cBdDZztdNVoEnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rUG0IGYI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rNQgDCyS;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rUG0IGYI;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rNQgDCyS;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A77A606A691;
	Fri, 18 Dec 2026 16:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A77A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rUG0IGYI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rNQgDCyS;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rUG0IGYI;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rNQgDCyS
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0B17B1F7E8;
	Fri, 18 Dec 2026 16:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797610853; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Yr//PIRLWcURTmDT3nE4i1zU69N9DTJ5RgFoGik+O1Y=;
	b=rUG0IGYIwKLa7pMJHKdarnljoxqEKeXThJo+y2l6spaHMHBP6EJqoG89GKZuwZZBWR0yiu
	/khSA2E41rPZnFGrHedWEYEoFhEcSh6Wy8C3SB+qvPYtOTNIzsTC7Bg88+PHCghQKFtqAU
	/j6BMR3MFCMgYAwoczrH5UbGDIicOhM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797610853;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Yr//PIRLWcURTmDT3nE4i1zU69N9DTJ5RgFoGik+O1Y=;
	b=rNQgDCyS0tb2lganNREOdcuupXxhkUwyc3Cws8Xn0MXDvfYS6kHel0juYJVuxUwz3XKjcB
	zKyvRhJRSSYxSPBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797610853; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Yr//PIRLWcURTmDT3nE4i1zU69N9DTJ5RgFoGik+O1Y=;
	b=rUG0IGYIwKLa7pMJHKdarnljoxqEKeXThJo+y2l6spaHMHBP6EJqoG89GKZuwZZBWR0yiu
	/khSA2E41rPZnFGrHedWEYEoFhEcSh6Wy8C3SB+qvPYtOTNIzsTC7Bg88+PHCghQKFtqAU
	/j6BMR3MFCMgYAwoczrH5UbGDIicOhM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797610853;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Yr//PIRLWcURTmDT3nE4i1zU69N9DTJ5RgFoGik+O1Y=;
	b=rNQgDCyS0tb2lganNREOdcuupXxhkUwyc3Cws8Xn0MXDvfYS6kHel0juYJVuxUwz3XKjcB
	zKyvRhJRSSYxSPBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F34FA1348F;
	Fri, 18 Dec 2026 16:20:52 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id paC8OGRdJWsibwAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:20:52 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 8D410192407; Fri, 18 Dec 2026 17:20:52 +0100 (CET)
Date: Fri, 18 Dec 2026 17:20:52 +0100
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
Subject: Re: [PATCH 11/11] udf: report the direct I/O alignment
Message-ID: <t237e2owj6fmj3s4weshmozsyn6wwht5ond5jlzawrdzp2pxdv@pnassfbuw4n7>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
 <20261218101202.241119-12-zwwe1f@gmail.com>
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
In-Reply-To: <20261218101202.241119-12-zwwe1f@gmail.com>
X-Spam-Flag: NO
X-Spam-Score: -11.30
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWELVE(0.00)[24];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,zeniv.linux.org.uk,suse.cz,lst.de,suse.com,samsung.com,sony.com,mail.parknet.co.jp,dubeyko.com,physik.fu-berlin.de,vivo.com,gmail.com,paragon-software.com,vger.kernel.org,lists.linux.dev,lists.sourceforge.net];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Fri 18-12-26 18:12:02, Chung-Wei Lan wrote:
> udf does direct I/O with __blockdev_direct_IO() to the block device it
> is mounted on.  Add a ->getattr for regular files that reports the
> alignment that needs with generic_fill_statx_dioalign(): the logical
> block size of the device, for memory and for file offsets.
> 
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/udf/file.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/fs/udf/file.c b/fs/udf/file.c
> index 02e9314818dc..a55569997f8d 100644
> --- a/fs/udf/file.c
> +++ b/fs/udf/file.c
> @@ -251,6 +251,18 @@ static int udf_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
>  	return 0;
>  }
>  
> +static int udf_getattr(const struct mnt_idmap *idmap, const struct path *path,
> +		       struct kstat *stat, u32 request_mask,
> +		       unsigned int query_flags)
> +{
> +	struct inode *inode = d_inode(path->dentry);
> +
> +	generic_fillattr(idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);
> +	return 0;
> +}
> +
>  const struct inode_operations udf_file_inode_operations = {
>  	.setattr		= udf_setattr,
> +	.getattr		= udf_getattr,
>  };
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
