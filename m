Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588554;
	b=oiioqJsxCkeCxZfQenK4/MmRMZwlT+2NrSpNLFF9wJYp1hO1CDljZlUU27i7UIHcPlWf
	 Oxl/iAE6eO58IJnGG8L7112whtGZ36RGjwDyXemQqNCqvYQ68YRaRbbtP3ZcQxoDtxlD6
	 5wETwzXi7IlCpZEuJY4W0cOx3B57LKuQppSx7R2LvNp4Ae9XI97M4nGSf3fbbZAZ6PBOK
	 CE4nzS53RdwkW7nBuMvKC4Z2EL0T7neo2L65SrIcks38D0t9csHnJBUgO5Z/AOdV3WhBb
	 ENXYJG2h/5ykh4gPRqR3CVYsWEDL+khYnJrLDo3dwxsEEztnUPUGNI1YDTSHxUCF/WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588554;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=R4kKTh0fRnVsusVi1PlubvJhDj5LauDhOdZcnme7B4c=;
	b=sy87U5mq2IJtNl91GQoU8D+PFKyAscrK1f4KZuf6Ib1ds+2zzoD43br0HpEpNMyukTwJ
	 haT5Jdbon0CqKNe3kyMpq3/Okd08B2S7QnsVqzldcis5aFzp1tDye5nH/MsWW5g1iP0pX
	 4vqDC+llgyeDB2YiIPpf6+JSK+wJ24ehrf7vVSYlXfsfzVy7yqVCSfKm/CICRMOA9cD4Q
	 yXAYn2wUvHQoT96kL5NIqBlbpiJC+ghFPRy8HS5GcrSHDWDcV8c4n3LqJg5J1q+pXAkMj
	 5QTRcgzZP/EnwJy/emh6kRY1Z6xXiqyu5+1tHJipEJAjOp6AKs/6dw4kyvu3xId7LAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=w2uB6S3T;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iEE1WIvG;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=w2uB6S3T;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iEE1WIvG;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A34606A32E;
	Fri, 18 Dec 2026 10:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A34606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=w2uB6S3T;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iEE1WIvG;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=w2uB6S3T;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iEE1WIvG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 602101F86A;
	Fri, 18 Dec 2026 10:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797588552; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R4kKTh0fRnVsusVi1PlubvJhDj5LauDhOdZcnme7B4c=;
	b=w2uB6S3T9stFgqqBFzpGzjtUFGBbJP1Bjf7rZiBFCiKGWEJW0q8BGV47jAFfd9c7xYUmYS
	r3OzZHsbk8xCrL9Rtw7HS1+d0YFBO2M72AZcv6THKi208mI2cTiD26aPaLc62LIpl9q6+5
	yOwNJ/pSL1qGFc/95JjtjAZ6C7PRLsM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797588552;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R4kKTh0fRnVsusVi1PlubvJhDj5LauDhOdZcnme7B4c=;
	b=iEE1WIvGaUA+ho8GUhz6OCdKuc1sLpSR3S4UauW+fAdnlxM9KYhp1GxIwCPllBSPNbVjZz
	uB3JOwjPDUR/kYCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797588552; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R4kKTh0fRnVsusVi1PlubvJhDj5LauDhOdZcnme7B4c=;
	b=w2uB6S3T9stFgqqBFzpGzjtUFGBbJP1Bjf7rZiBFCiKGWEJW0q8BGV47jAFfd9c7xYUmYS
	r3OzZHsbk8xCrL9Rtw7HS1+d0YFBO2M72AZcv6THKi208mI2cTiD26aPaLc62LIpl9q6+5
	yOwNJ/pSL1qGFc/95JjtjAZ6C7PRLsM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797588552;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R4kKTh0fRnVsusVi1PlubvJhDj5LauDhOdZcnme7B4c=;
	b=iEE1WIvGaUA+ho8GUhz6OCdKuc1sLpSR3S4UauW+fAdnlxM9KYhp1GxIwCPllBSPNbVjZz
	uB3JOwjPDUR/kYCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 24F271348F;
	Fri, 18 Dec 2026 10:09:12 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id O16LBEgGJWsveAAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 10:09:12 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id C8A33192208; Fri, 18 Dec 2026 11:09:11 +0100 (CET)
Date: Fri, 18 Dec 2026 11:09:11 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH v2 06/12] fs: add fiemap_ioctl()
Message-ID: <sgo455zemucnads4wzbjta5zhmztogaehovm53jkhmdtkvptaa@loozxl7glxzq>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-6-2ee947d01c84@kernel.org>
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
In-Reply-To: <20261217-work-fiemap-kbuf-v2-6-2ee947d01c84@kernel.org>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,suse.cz:email]
X-Spam-Score: -12.80
X-Spam-Flag: NO
X-Spam-Level: 

On Thu 17-12-26 11:12:40, Christian Brauner wrote:
> Split fiemap_ioctl() out of ioctl_fiemap() and let the caller pass the
> function that maps the extents. ext4 has a copy of ioctl_fiemap() for
> EXT4_IOC_GET_ES_CACHE and can use the helper instead. We only export it
> for ext4.
> 
> No functional changes.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ioctl.c             | 34 +++++++++++++++++++++++++++-------
>  include/linux/fiemap.h |  4 ++++
>  2 files changed, 31 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/ioctl.c b/fs/ioctl.c
> index ecc2a4cfe610..036801b57e49 100644
> --- a/fs/ioctl.c
> +++ b/fs/ioctl.c
> @@ -197,16 +197,26 @@ int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  }
>  EXPORT_SYMBOL(fiemap_prep);
>  
> -static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
> +/**
> + * fiemap_ioctl - handle a fiemap request from userspace
> + * @inode:	Inode to operate on
> + * @ufiemap:	Fiemap request of the caller
> + * @fiemap_fn:	Function that maps the extents of @inode
> + *
> + * Read the request from @ufiemap, have @fiemap_fn map the extents and
> + * write the result back to @ufiemap. @fiemap_fn is called like ->fiemap().
> + *
> + * Return: 0 on success, or a negative error on failure.
> + */
> +int fiemap_ioctl(struct inode *inode, struct fiemap __user *ufiemap,
> +		 int (*fiemap_fn)(struct inode *inode,
> +				  struct fiemap_extent_info *fieinfo,
> +				  u64 start, u64 len))
>  {
>  	struct fiemap fiemap;
>  	struct fiemap_extent_info fieinfo = { 0, };
> -	struct inode *inode = file_inode(filp);
>  	int error;
>  
> -	if (!inode->i_op->fiemap)
> -		return -EOPNOTSUPP;
> -
>  	if (copy_from_user(&fiemap, ufiemap, sizeof(fiemap)))
>  		return -EFAULT;
>  
> @@ -217,8 +227,7 @@ static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
>  	fieinfo.fi_extents_max = fiemap.fm_extent_count;
>  	fieinfo.fi_extents_start = ufiemap->fm_extents;
>  
> -	error = inode->i_op->fiemap(inode, &fieinfo, fiemap.fm_start,
> -			fiemap.fm_length);
> +	error = fiemap_fn(inode, &fieinfo, fiemap.fm_start, fiemap.fm_length);
>  
>  	fiemap.fm_flags = fieinfo.fi_flags;
>  	fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
> @@ -227,6 +236,17 @@ static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
>  
>  	return error;
>  }
> +EXPORT_SYMBOL_FOR_MODULES(fiemap_ioctl, "ext4");
> +
> +static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
> +{
> +	struct inode *inode = file_inode(filp);
> +
> +	if (!inode->i_op->fiemap)
> +		return -EOPNOTSUPP;
> +
> +	return fiemap_ioctl(inode, ufiemap, inode->i_op->fiemap);
> +}
>  
>  static int ioctl_file_clone(struct file *dst_file, unsigned long srcfd,
>  			    u64 off, u64 olen, u64 destoff)
> diff --git a/include/linux/fiemap.h b/include/linux/fiemap.h
> index 966092ffa89a..7c19d09e953b 100644
> --- a/include/linux/fiemap.h
> +++ b/include/linux/fiemap.h
> @@ -23,5 +23,9 @@ int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  		u64 start, u64 *len, u32 supported_flags);
>  int fiemap_fill_next_extent(struct fiemap_extent_info *info, u64 logical,
>  			    u64 phys, u64 len, u32 flags);
> +int fiemap_ioctl(struct inode *inode, struct fiemap __user *ufiemap,
> +		 int (*fiemap_fn)(struct inode *inode,
> +				  struct fiemap_extent_info *fieinfo,
> +				  u64 start, u64 len));
>  
>  #endif /* _LINUX_FIEMAP_H 1 */
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
