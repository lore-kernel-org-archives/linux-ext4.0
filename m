Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057388;
	b=v3X7NzR2C4++SxLiKe0yHsegGthPMPFjVSu8fw0vfc+39W4dBBqkZl3qdHi1tvH/pxQw
	 1mc4iazkPwOOd0htIWPDp9k1PNF8WVZWJ1YrRWXG3Yb6cT2Aj5U7cq390Ku6mB7Ms81Re
	 vBEjkWBKiNvhI9xKFzraqp2HCHpNAfQ8GfU2yruiFMNABa8GQdxRWcrKc+/MH4TRgZ8g5
	 Q3Jv87OtF7xg9ey9d63yZ/GLvedWbvz4oNS0Y0247qPggn9KJBid7rE/wYLwpDIjpyY+r
	 AQA7d/oG338eblRW/9VovVSCZNl/jut9fRa/6k8gsznwtIq8uT2gValwsp9m43OEUXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057388;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=KtjCYO9pwfBoZusY+Ep30J6bSPXXRqlrgKyR6JgZ7tU=;
	b=IJG5Tn8MMxd9sMNV4D2f6YxNWu4p/UbjpHAF8XokUfTGvJxHW3Jw57scuYlhqG6Dqnlp
	 Cj46cSwSaeI9dvr7cSXw+x1/ctbk2OQ8iUgt220ChwW0gOUuQQpcJFBjdvnV4NyfimAff
	 LhwwNbrSZDzh2UfwEzd+5U4yWNr3SPyX5KIJV5ZDyGFsEf/AP5P4iagmXH6o9JgKYDcQK
	 IKjhnsQBgMjd839d5LGI4gkDn3Sawwrm5hbWJz6sOFsMFjKVSSEPdZqN1JCP6MnBw4R3Q
	 lSDp7edzSPNeX9/ekGZDWtP/LoIRioYQ5cQSVJ1svjM/CpQtngM0VwNzww4SSyBzUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=X9MFUEwz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bRCEBIgx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=juNXPcwV;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sty0lrKd;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA13D606A31C;
	Mon, 30 Nov 2026 16:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA13D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=X9MFUEwz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bRCEBIgx;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=juNXPcwV;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sty0lrKd
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E9E4F2299D;
	Mon, 30 Nov 2026 16:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796057386; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KtjCYO9pwfBoZusY+Ep30J6bSPXXRqlrgKyR6JgZ7tU=;
	b=X9MFUEwzsr6KY2/bgcR3DavvUHi/l9f16HRcc90IA+XI4Mjk5uWCt4NHaZ+6o100/h4uIf
	JYCnXo0wmSITAXnTtEKbLl/wDbf2mib18sRdC1/0JdcsCid35fCcZX/YEx6FY/2bd93RnR
	DLyib1TaiMrHAcUiQtdsUhsyXjbPv/I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796057386;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KtjCYO9pwfBoZusY+Ep30J6bSPXXRqlrgKyR6JgZ7tU=;
	b=bRCEBIgxAEV/UOEvilzQ1H72rxoO+7pozx4ItOlXoCM9NINE71SYJpGa9znpAWnKQs+SXN
	205BEVb+g8jkDCAA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=juNXPcwV;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Sty0lrKd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796057385; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KtjCYO9pwfBoZusY+Ep30J6bSPXXRqlrgKyR6JgZ7tU=;
	b=juNXPcwVOH2VrTH6IkO2Wst5D0f1PJzd7HtWqolenE0+BXLe5mZFjkE5eNoCJqJ8kKNSUv
	SWp+Qfyl8bMZdywoxmRbmw9SiPCoqgAAwxwi2IxuiATq5GFVPCO/R3wBPZk/yGH9Nw3z3s
	ZR1HfEP1Czsc1mhlMM4ec8PW/H+ZFWk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796057385;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KtjCYO9pwfBoZusY+Ep30J6bSPXXRqlrgKyR6JgZ7tU=;
	b=Sty0lrKddktYdIifVon2UkLtmenckG7J9GGEoo4siPBO4qtA+3QRJp+4TYhJi37nyVB41L
	ER8kkJaaPO/M7rDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8ACA413326;
	Mon, 30 Nov 2026 16:49:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id jObAGSmpDWukJgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 16:49:45 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7026C513D5; Mon, 30 Nov 2026 17:49:39 +0100 (CET)
Date: Mon, 30 Nov 2026 17:49:39 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
	linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 3/4] ext4: split the flag checks out of
 ext4_ioctl_setflags()
Message-ID: <o6menwwwuklhbni5qxzyl7ih6hgarunigustznn55nuibh3rgv@32whlfk4f5ex>
References: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
 <20261130-work-ext4-setflags_migrate-v1-3-80f1875cfadc@kernel.org>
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
In-Reply-To: <20261130-work-ext4-setflags_migrate-v1-3-80f1875cfadc@kernel.org>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.cz:dkim];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: E9E4F2299D

On Mon 30-11-26 14:22:15, Christian Brauner wrote:
> Move the checks that refuse a flags change into
> ext4_ioctl_check_setflags() and call it from ext4_fileattr_set() before
> ext4_ioctl_setflags(). The next patch needs them to run before the
> project ID is changed. No functional changes.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/ioctl.c | 62 ++++++++++++++++++++++++++++-----------------------------
>  1 file changed, 31 insertions(+), 31 deletions(-)
> 
> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index a541f67c274e9..d341e5dbda108 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c
> @@ -587,61 +587,58 @@ static bool dax_compatible(struct inode *inode, unsigned int oldflags,
>  	return true;
>  }
>  
> -static int ext4_ioctl_setflags(struct inode *inode,
> -			       unsigned int flags)
> +static int ext4_ioctl_check_setflags(struct inode *inode, unsigned int flags)
>  {
> -	struct ext4_inode_info *ei = EXT4_I(inode);
> -	handle_t *handle = NULL;
> -	int err = -EPERM, rc, alloc_ctx = 0;
> -	struct ext4_iloc iloc;
> -	unsigned int oldflags, mask, i;
> +	unsigned int oldflags = EXT4_I(inode)->i_flags;
>  	struct super_block *sb = inode->i_sb;
> -	bool others, to_ind = false;
>  
>  	/* Is it quota file? Do not allow user to mess with it */
>  	if (ext4_is_quota_file(inode))
> -		goto flags_out;
> +		return -EPERM;
>  
> -	oldflags = ei->i_flags;
>  	/*
>  	 * The JOURNAL_DATA flag can only be changed by
>  	 * the relevant capability.
>  	 */
>  	if ((flags ^ oldflags) & (EXT4_JOURNAL_DATA_FL)) {
>  		if (!capable(CAP_SYS_RESOURCE))
> -			goto flags_out;
> +			return -EPERM;
>  	}
>  
> -	if (!dax_compatible(inode, oldflags, flags)) {
> -		err = -EOPNOTSUPP;
> -		goto flags_out;
> -	}
> +	if (!dax_compatible(inode, oldflags, flags))
> +		return -EOPNOTSUPP;
>  
>  	if ((flags ^ oldflags) & EXT4_CASEFOLD_FL) {
> -		if (!ext4_has_feature_casefold(sb)) {
> -			err = -EOPNOTSUPP;
> -			goto flags_out;
> -		}
> +		if (!ext4_has_feature_casefold(sb))
> +			return -EOPNOTSUPP;
>  
> -		if (!S_ISDIR(inode->i_mode)) {
> -			err = -ENOTDIR;
> -			goto flags_out;
> -		}
> +		if (!S_ISDIR(inode->i_mode))
> +			return -ENOTDIR;
>  
> -		if (!ext4_empty_dir(inode)) {
> -			err = -ENOTEMPTY;
> -			goto flags_out;
> -		}
> +		if (!ext4_empty_dir(inode))
> +			return -ENOTEMPTY;
>  	}
>  
>  	/*
>  	 * Changes to the journaling mode can cause unsafe changes to
>  	 * S_DAX if the inode is DAX
>  	 */
> -	if (((flags ^ oldflags) & EXT4_JOURNAL_DATA_FL) && IS_DAX(inode)) {
> -		err = -EBUSY;
> -		goto flags_out;
> -	}
> +	if (((flags ^ oldflags) & EXT4_JOURNAL_DATA_FL) && IS_DAX(inode))
> +		return -EBUSY;
> +
> +	return 0;
> +}
> +
> +static int ext4_ioctl_setflags(struct inode *inode,
> +			       unsigned int flags)
> +{
> +	struct ext4_inode_info *ei = EXT4_I(inode);
> +	handle_t *handle = NULL;
> +	int err, rc, alloc_ctx = 0;
> +	struct ext4_iloc iloc;
> +	unsigned int oldflags = ei->i_flags, mask, i;
> +	struct super_block *sb = inode->i_sb;
> +	bool others, to_ind = false;
>  
>  	/*
>  	 * Callers that don't start from GETFLAGS leave the extent flag out, so
> @@ -1058,6 +1055,9 @@ int ext4_fileattr_set(const struct mnt_idmap *idmap,
>  	if (ext4_mask_flags(inode->i_mode, flags) != flags)
>  		goto out;
>  	err = ext4_ioctl_check_immutable(inode, fa->fsx_projid, flags);
> +	if (err)
> +		goto out;
> +	err = ext4_ioctl_check_setflags(inode, flags);
>  	if (err)
>  		goto out;
>  	err = ext4_ioctl_setflags(inode, flags);
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
