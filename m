Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590110;
	b=hYC2B/H6/5ZsWu+GZkqg+SkCw9RKpWgglm1HtuYT1tHIrUyMVQt5R7dMe+4WxdyG//cw
	 ud5MRWHOovL5U46mSCyn71yEt7b0/PxhPbLK+EqGYVzBO7gEDUI1DhBqaxEgYhvsbfkxJ
	 LuFjdHpgfiXTnEH45+s1hOPHID7OEuDcIVuMjfZXy60MxTKV6NOMZoVupRf0VRQ5TrQ5i
	 1jm95HIEVA6ljmW0A3SIM+xgfLfimITrxe6JES/W6FuPVUJV9MFd6dVfpQWKplDLdYJUI
	 dS0FxoSCiVuwDlYlnEwOhy8l8k81EN1DgoHSlsNyKyh0D6Vg1+6Bb8MK+NOJcEVxg9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590110;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=6zqGbSFMcbT8G3027igLMowxGuqZmSbrzoJmgbVJQOM=;
	b=FEzYWOUOz3e9FhGDgPMP1nu9H67a4TJ9SmbdOskX1CCTEtk1065d3mo6JmwSngmrH7AK
	 3g9XBNQlIvJGpXvLGp4WMgd+YSZlYy/lWjSTUhXXzxn+QPEY4Z6yETJ4z3zC9Rm00VxlZ
	 OUv6By1Sq4Krb1bJmbcC1d5EvLI0cCix9NYT1/s0AQD+y4QfSsrS1l6L3etcpG760KTNx
	 TyOUhx0VINubjD7PItrRLTcBRX8LBBnpLjWEEPqsEw5vqYgygykoEHTk32f+s4w0flYkB
	 DbExvFFpDMfT5hj3WOb7e7lHR62Aa4/g+KNxzTM8DICvVBdoD7OUVauvKY0TGIIsDKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bzTMyMQc;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="iMkaZ/6I";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yBz8ZweF;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="z9f6MGm/";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DDE606A32E;
	Fri, 18 Dec 2026 10:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DDE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bzTMyMQc;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iMkaZ/6I;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yBz8ZweF;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z9f6MGm/
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C718721DAD;
	Fri, 18 Dec 2026 10:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797590108; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6zqGbSFMcbT8G3027igLMowxGuqZmSbrzoJmgbVJQOM=;
	b=bzTMyMQcXZ66J8bfN217cJa078oGDhSMZHeYEoaRKE87hDB13BqZP2dRxtas8M2HH4nwUL
	nY/BdAkdPDLFVZgmAF9eNfOJgyVe95necyu+0OS72tRvAGNCaoOyl2z2VVsZDEdSdW+t7w
	yUDP5mGo0DcW7UWUsQ4LeLYmj0GDxSQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797590108;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6zqGbSFMcbT8G3027igLMowxGuqZmSbrzoJmgbVJQOM=;
	b=iMkaZ/6IuRvVU5ryPNY62PdhpiyFKsZJ2sJsDOBy0w5H6DRkfP9oko2LD+0Yv/GFV/LXUT
	YcGIEdTRr9W+e9CQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=yBz8ZweF;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="z9f6MGm/"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797590107; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6zqGbSFMcbT8G3027igLMowxGuqZmSbrzoJmgbVJQOM=;
	b=yBz8ZweF0bIv75t87/6xh+ui8AC0oCQBt8Z+QQhFkcoIuQt25UscGoFB5UqjusrCLFXp6J
	Xkm8kE8rF7sgR1WzWQXB8yOiOqruvBd2Vfu+95644xprzFs0Q7l1gTRfHMorizo02rumFH
	vUCmP6ewkrGMzkngzxcMDb6D6wRmEIc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797590107;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6zqGbSFMcbT8G3027igLMowxGuqZmSbrzoJmgbVJQOM=;
	b=z9f6MGm/08e2Fr8ghiDTIi+mMKy0ItwuGXwpvSHXI9BdLRz/ra3msluKxxk915jabaRvSe
	b584Qr/8hb/VeKBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 75C22134F4;
	Fri, 18 Dec 2026 10:35:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZLygGFsMJWu7EwAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 10:35:07 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 29774192220; Fri, 18 Dec 2026 11:35:03 +0100 (CET)
Date: Fri, 18 Dec 2026 11:35:03 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH v2 09/12] fs: let ->fiemap() keep state across calls
Message-ID: <k7q5m3dkoul7f6bnj3vx5d3v7bcjbxhwdn64u54swpqesv3euo@jci7gyhqsuw6>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-9-2ee947d01c84@kernel.org>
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
In-Reply-To: <20261217-work-fiemap-kbuf-v2-9-2ee947d01c84@kernel.org>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: C718721DAD
X-Spam-Flag: NO

On Thu 17-12-26 11:12:43, Christian Brauner wrote:
> A request with a large extent array now calls ->fiemap() once for
> every 73 extents. So whatever a filesystem sets up in ->fiemap() is set
> up again for each call. For btrfs that's the cache it uses to figure out
> whether an extent is shared and that's expensive for a file that shares
> its extents with a snapshot.
> 
> Add fi_private and fi_release to struct fiemap_extent_info. A filesystem
> can stash state for all calls of a request in fi_private and set
> fi_release to free it. fiemap_ioctl() calls fi_release after the last
> call. The filesystem's locks are dropped between two calls so the state
> must not rely on them.
> 
> overlayfs calls into ->fiemap() of the underlying inode and after a copy
> up that can be a different inode in the next call. So release the state
> after each call there.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Makes sense. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  Documentation/filesystems/fiemap.rst |  6 ++++++
>  fs/ioctl.c                           |  2 ++
>  fs/overlayfs/inode.c                 |  7 ++++++-
>  include/linux/fiemap.h               | 15 +++++++++++++++
>  4 files changed, 29 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/filesystems/fiemap.rst b/Documentation/filesystems/fiemap.rst
> index 77ee03ca5693..f06c9804e42d 100644
> --- a/Documentation/filesystems/fiemap.rst
> +++ b/Documentation/filesystems/fiemap.rst
> @@ -228,3 +228,9 @@ error or reported an extent with FIEMAP_EXTENT_LAST, or the end of the
>  last extent is outside of the requested range or at or past the maximum
>  file size. FIEMAP_FLAG_SYNC and FIEMAP_FLAG_CACHE are only passed to
>  the first call.
> +
> +A file system that wants to keep state across all calls of a request can
> +store it in fieinfo->fi_private and set fieinfo->fi_release.
> +fiemap_ioctl() calls fi_release with fi_private after the last call. The
> +file system's locks are dropped between two calls so the state must not
> +rely on them.
> diff --git a/fs/ioctl.c b/fs/ioctl.c
> index a374fd54326b..b4c3abd31d3f 100644
> --- a/fs/ioctl.c
> +++ b/fs/ioctl.c
> @@ -314,6 +314,8 @@ int fiemap_ioctl(struct inode *inode, struct fiemap __user *ufiemap,
>  		flags &= ~(FIEMAP_FLAG_SYNC | FIEMAP_FLAG_CACHE);
>  	}
>  
> +	fiemap_release(&fieinfo);
> +
>  	if (copy_to_user(ufiemap, &fiemap, sizeof(fiemap)))
>  		error = -EFAULT;
>  
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index f1c6df39d0ae..bd7ba0e25ff7 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -596,6 +596,7 @@ static int ovl_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  		      u64 start, u64 len)
>  {
>  	struct inode *realinode = ovl_inode_realdata(inode);
> +	int ret;
>  
>  	if (!realinode)
>  		return -EIO;
> @@ -604,7 +605,11 @@ static int ovl_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  		return -EOPNOTSUPP;
>  
>  	with_ovl_creds(inode->i_sb)
> -		return realinode->i_op->fiemap(realinode, fieinfo, start, len);
> +		ret = realinode->i_op->fiemap(realinode, fieinfo, start, len);
> +
> +	/* A copy up can change the real inode before the next call. */
> +	fiemap_release(fieinfo);
> +	return ret;
>  }
>  
>  /*
> diff --git a/include/linux/fiemap.h b/include/linux/fiemap.h
> index b9044bd47a39..6f0004a7325c 100644
> --- a/include/linux/fiemap.h
> +++ b/include/linux/fiemap.h
> @@ -11,14 +11,29 @@
>   * @fi_extents_mapped:	Number of mapped extents
>   * @fi_extents_max:	Size of fiemap_extent array
>   * @fi_extents_start:	Start of fiemap_extent array, a kernel buffer
> + * @fi_private:		Filesystem state for all ->fiemap calls of one request,
> + *			NULL in the first call
> + * @fi_release:		Releases @fi_private after the last ->fiemap call of
> + *			the request
>   */
>  struct fiemap_extent_info {
>  	unsigned int fi_flags;
>  	unsigned int fi_extents_mapped;
>  	unsigned int fi_extents_max;
>  	struct fiemap_extent *fi_extents_start;
> +	void *fi_private;
> +	void (*fi_release)(void *private);
>  };
>  
> +/* Release the state the filesystem stashed in @fi_private. */
> +static inline void fiemap_release(struct fiemap_extent_info *fieinfo)
> +{
> +	if (fieinfo->fi_release)
> +		fieinfo->fi_release(fieinfo->fi_private);
> +	fieinfo->fi_private = NULL;
> +	fieinfo->fi_release = NULL;
> +}
> +
>  int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  		u64 start, u64 *len, u32 supported_flags);
>  int fiemap_fill_next_extent(struct fiemap_extent_info *info, u64 logical,
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
