Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610680;
	b=LzltByP9aCoV2H4lFCC3PrDRBsKKkWz2tsYfSVeKs9O4kewk592BrpQoX6Fsco2+DmSl
	 J8a1EIMK4pKzwmt2EBtFHL3oQxtlagxyM40ZjuUe5AG3CFiah5ZdVR0OegW7AR0HJY6cr
	 A8w+wHTdmmiCcFiKF1bfCar0YhtYa3iybSC7oytE1ESxhEw95PcQL+QVGBqnlGYt97ZJA
	 0Musx7BNNb2tXJ+fZPyTVjgjyjievnIzNcYmfWrEl4DgSxppKJVR1clKi+tjlV0vtIDfs
	 b9xkGfsFSuQnOg8KLEPSu2gnXBqoIIfb7blGkO4tFbF/2aNVxBcf7pWt8r4YO/aP5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610680;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=nilF1iH2l3J1z4v7c5hlYH16ET/OfGOShFQ1NsupBiI=;
	b=EJ475gyNIb9n4erfaPxpvF2JTjtiVm+IY/m4bprpo3rFPb2Ok7jUsSaveYY2PAsc/pvm
	 oWaXj3Ri1nqpS+j931uZPHVcr1eM3NR7c7s0yJH5THFieDF9MggcWX1KT73m6ZTQ+gLCv
	 uHVAJh81xq0YHdyzMZy5vlmAxlhpW8yAV9hibd+6yiHabYiyQ0JY42V8qeyyc7aA8K/LQ
	 L7rKakAwXaB9O1SQWdi7uoG4xlF2r8ue/jic11Ez+OGhWEQVQLiSD5TlBZY2TRvj1p5lF
	 D0Z+pVuAVku9kDTwIP1wUiwemWP9Y0kR2fQp4SZiz96jF9Cp+P3pfGMR87nnpljywwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ACtsOnqx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1wm+37Tz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=gpVZP1Qb;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MmgZh57C;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01309606A32E;
	Fri, 18 Dec 2026 16:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01309606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ACtsOnqx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1wm+37Tz;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=gpVZP1Qb;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MmgZh57C
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 76FFC222B8;
	Fri, 18 Dec 2026 16:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797610675; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nilF1iH2l3J1z4v7c5hlYH16ET/OfGOShFQ1NsupBiI=;
	b=ACtsOnqxIhUsR41F8kCMmkKZA6RKuJvZdXhO0u/FbgA11WyBHntsICa5WYQ+tXv5mONTE7
	5N95QSGH/Mi6+7fa5cfMh0OCpAPYCklAi3qGztBhPuPgm7dKAoZz/qCJmEBENWYMz2oab0
	x95V0rl0Kqn2WVY/Pm+SzyXijB49id0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797610675;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nilF1iH2l3J1z4v7c5hlYH16ET/OfGOShFQ1NsupBiI=;
	b=1wm+37TzWqnrZuuZMsHP4SOHVAsY+gcgsXh2x2eg0Tvrx++GvnfCFNl5gbpBZMXi+P4bbc
	1JnHDGwINdROo/Cg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797610674; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nilF1iH2l3J1z4v7c5hlYH16ET/OfGOShFQ1NsupBiI=;
	b=gpVZP1QbSjjISy97X9ijwRh0h23RTApc+6ZFbO+FtAL68xhyjCZIhvT2PCQY15LNds+BJF
	F3s1icX50iT9kK8ZQERZbVhuRolfUpVsgfET+9JT+2vHaLIJixrf1OmeNtgKizsWIIvDIs
	i2Q2u87jAxgfd/U2lIstr2xNkKiqMFA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797610674;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nilF1iH2l3J1z4v7c5hlYH16ET/OfGOShFQ1NsupBiI=;
	b=MmgZh57CwtQL/wFa2+mMYWTsPuDhTMEIfQrgpauq3Zmw3ZSu1oTlqzlEMeCIUSTsVUyede
	n1xzTYMXoXBbKACw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 36AAC1348F;
	Fri, 18 Dec 2026 16:17:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id tQaaCrJcJWsvbAAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:17:54 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id B3C47192403; Fri, 18 Dec 2026 17:17:49 +0100 (CET)
Date: Fri, 18 Dec 2026 17:17:49 +0100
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
Subject: Re: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Message-ID: <pd2ebnsbpgtx525hfioovujcma6pj43sd2ffzmvgz6zeityppt@53fpdpchmrdb>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
 <20261218101202.241119-2-zwwe1f@gmail.com>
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
In-Reply-To: <20261218101202.241119-2-zwwe1f@gmail.com>
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[24];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,zeniv.linux.org.uk,suse.cz,lst.de,suse.com,samsung.com,sony.com,mail.parknet.co.jp,dubeyko.com,physik.fu-berlin.de,vivo.com,gmail.com,paragon-software.com,vger.kernel.org,lists.linux.dev,lists.sourceforge.net];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.com:email,imap1.dmz-prg2.suse.org:helo,lst.de:email]
X-Spam-Score: -11.30
X-Spam-Flag: NO
X-Spam-Level: 

On Fri 18-12-26 18:11:52, Chung-Wei Lan wrote:
> Kernel users that do direct I/O to a file need its alignment: loop and
> zloop set their dma_alignment from it, and the NVMe target needs it to
> use direct I/O only for commands that meet it.  Only a few file systems
> report STATX_DIOALIGN, so loop and zloop fall back to the limits of
> sb->s_bdev for the others.
> 
> Add a helper that reports the alignment for a file system that does
> direct I/O straight to the block device it is mounted on.
> iomap_dio_rw() needs memory aligned to the DMA alignment of the device,
> and file offsets and lengths aligned to its logical block size.
> __blockdev_direct_IO(), which file systems call from ->direct_IO, also
> checks memory against the logical block size, so report that for files
> with ->direct_IO.
> 
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/stat.c          | 30 ++++++++++++++++++++++++++++++
>  include/linux/fs.h |  2 ++
>  2 files changed, 32 insertions(+)
> 
> diff --git a/fs/stat.c b/fs/stat.c
> index 8662eac8375e..4427b3967ace 100644
> --- a/fs/stat.c
> +++ b/fs/stat.c
> @@ -165,6 +165,36 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
>  }
>  EXPORT_SYMBOL_GPL(generic_fill_statx_atomic_writes);
>  
> +/**
> + * generic_fill_statx_dioalign - Fill in the direct I/O alignment of a file
> + * @inode:		Inode of the file
> + * @stat:		Where to fill in the alignment
> + * @request_mask:	STATX_xxx flags requested
> + *
> + * Fill in STATX_DIOALIGN for a regular file on a file system that does direct
> + * I/O straight to the block device it is mounted on, with no constraints of
> + * its own.  iomap_dio_rw() needs memory aligned to the DMA alignment of the
> + * device, and file offsets and lengths aligned to its logical block size.
> + * File systems that do direct I/O through ->direct_IO use
> + * __blockdev_direct_IO(), which needs the logical block size for memory too.
> + */
> +void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
> +				 u32 request_mask)
> +{
> +	struct block_device *bdev = inode->i_sb->s_bdev;
> +
> +	if (!(request_mask & STATX_DIOALIGN) || !S_ISREG(inode->i_mode))
> +		return;
> +
> +	stat->result_mask |= STATX_DIOALIGN;
> +	stat->dio_offset_align = bdev_logical_block_size(bdev);
> +	stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
> +	if (inode->i_mapping->a_ops->direct_IO)
> +		stat->dio_mem_align = max(stat->dio_mem_align,
> +					  stat->dio_offset_align);
> +}
> +EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
> +
>  /**
>   * vfs_getattr_nosec - getattr without security checks
>   * @path: file to get attributes from
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 016eeea5da5b..7dbffcabc963 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -3224,6 +3224,8 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
>  				      unsigned int unit_min,
>  				      unsigned int unit_max,
>  				      unsigned int unit_max_opt);
> +void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
> +				 u32 request_mask);
>  extern int vfs_getattr_nosec(const struct path *, struct kstat *, u32, unsigned int);
>  extern int vfs_getattr(const struct path *, struct kstat *, u32, unsigned int);
>  void __inode_add_bytes(struct inode *inode, loff_t bytes);
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
