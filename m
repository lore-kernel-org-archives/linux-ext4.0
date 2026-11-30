Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057335;
	b=X2t9e0L3y49xqNDxp4zYIzpMqHp9xoSSesQItapBvB9wPnu3tJb8gC1ctMYD/k3HQ293
	 /WWVXeFJR8O9X2rbUv8RTqu/3uiYH1S8g2Zbj2YIHVOushbcDFUC/bR4xa9sYTtl1GzP2
	 qdQl7QYxwlQMYc4lNbpUo85ntOMdyRHO0BUsc+4qYhzyfpv9L6qCLtbafbn02LV5DGHZq
	 r4htOyjlA/nDjbyce5akTU5ySj+YqyjIvNWUDoScH4qxO1/ABwni12tvEaEl2S4pAwKad
	 1v+9fOR56dX5NnhJrScPxENmcOk+Qh1fbgZrgy/qF6pz3ykT9Q7HBuxfmcZSZzGo+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057335;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=zZd45WkQtMbFrojDK+F5AReuRMje7TiAFXpUYLsuFQY=;
	b=mKfv0zuEcgj61XN6BYsmWjXjpYEtIObK+WJryw7JLa6053cIUA6KQUco1HnsguJmI9Wt
	 ZYU2+QcM2G3zezH1YRP6P72wBxtFXw8l85IqJd8vuO304U9fELuayuRJDhiF8wUAR2H12
	 XDmDfjY8xMbdmHqkKwc0fu3iQeU5p276NyEy+wQXXYQnYckom4wdYAhBVzB6ZfKzwFAQo
	 hKa7tLHUZcgULKzWjXDQKe9VpSm9UH3UvLEQY+MDLlwEZH7rLjdMZSNdYt/NposL9PnU2
	 E8e1dVYgroHFbURQMsWt6zkW0QEBzbZNMJVVK+KxGJV03cKAo5BsafFdEzn7uRs+Nug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=UAqYwhLc;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qF2WuP8s;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wviBjkMT;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qL+nECRG;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73963606A31C;
	Mon, 30 Nov 2026 16:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73963606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=UAqYwhLc;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qF2WuP8s;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wviBjkMT;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qL+nECRG
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B06B01FCD6;
	Mon, 30 Nov 2026 16:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796057332; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zZd45WkQtMbFrojDK+F5AReuRMje7TiAFXpUYLsuFQY=;
	b=UAqYwhLc5y4pZ4EV4Off7fF8SXOkKnObO8PyjhVJWcD+fUBnwYw9tz5QGBumlah62LyFx2
	oUW7qZPAPmgaHbGkiLC76LqaRrHPr9zE4WToojBC1kyyki+dPO2WMTcW1Lsf/Mi0K6MBIA
	tF0HavrlsIEc8PJhIxYm9c+1pY948vw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796057332;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zZd45WkQtMbFrojDK+F5AReuRMje7TiAFXpUYLsuFQY=;
	b=qF2WuP8sD88SJnq/kPrI0KlhQCX5NkgijEn4t3hrUYvbxPRe0XC/j0sWcx8Pju7NDfH5cS
	0RugmE9s8VNJIdAQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=wviBjkMT;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=qL+nECRG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796057330; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zZd45WkQtMbFrojDK+F5AReuRMje7TiAFXpUYLsuFQY=;
	b=wviBjkMTkUurVVkX9c/zSJ7KEBhQqQuhUDCTnirP2fC8CFepaMCgdKonEJZ3MRAe5kGEYE
	AHCjyUrxa9da/GgsFhm2D1aUodP6jtMaB4mvTgZ4qSd3XxY5L8d/CCiYyDFOr/PglPEvst
	NEqZ5RA7KqGJSNnDagUtGBUnInUL/zo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796057330;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zZd45WkQtMbFrojDK+F5AReuRMje7TiAFXpUYLsuFQY=;
	b=qL+nECRGJNiT+y8gh5WkYUKtMmjKqN+4C/kOZHuOO5H3G2KhEn4Ek/ABFhjwJoDQqvNG0Y
	FP8nOkXrYb5BY4Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 45B0513326;
	Mon, 30 Nov 2026 16:48:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yBuBOvGoDWvPJQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 16:48:50 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 328D0513D3; Mon, 30 Nov 2026 17:48:27 +0100 (CET)
Date: Mon, 30 Nov 2026 17:48:27 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
	linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 2/4] ext4: don't fail FS_IOC_SETFLAGS after applying it
Message-ID: <zkwbdh5uuvljibxtmd4z325eawccwzn633kiydogzz3oa2iucv@ldjdqw7heeq2>
References: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
 <20261130-work-ext4-setflags_migrate-v1-2-80f1875cfadc@kernel.org>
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
In-Reply-To: <20261130-work-ext4-setflags_migrate-v1-2-80f1875cfadc@kernel.org>
X-Rspamd-Queue-Id: B06B01FCD6
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Score: -13.01

On Mon 30-11-26 14:22:14, Christian Brauner wrote:
> ext4_ioctl_setflags() writes all flags except the extent and the journal
> data flag together with a new ctime in its own handle. Only after that
> does it switch the journaling mode and convert the block mapping. If
> either is refused the call fails but the other flags and the ctime are
> already on disk.
> 
> That's easy to hit. Callers that don't start from FS_IOC_GETFLAGS leave
> EXT4_EXTENTS_FL out and so ask ext4_ind_migrate() to convert the inode
> to block mapping. It refuses anything but a single extent within the
> first twelve blocks. So on a file with two extents chattr =dA fails with
> EOPNOTSUPP but d and A stick, and a plain chattr -e that fails still
> bumps the ctime. Setting the extent flag without the extents feature has
> the same problem with EINVAL and so does switching the journaling mode
> on a DAX inode with EBUSY.
> 
> So do everything that can be refused before anything is written. Move
> the IS_DAX() check up to the other checks and convert to extents before
> the flags are written. Split ext4_ind_migrate() into
> ext4_ind_migrate_prepare(), which refuses bigalloc and buffered iomap
> inodes and forces out delayed allocations, and ext4_ind_migrate(), which
> checks the extent tree and rewrites the block map in the same handle as
> the flags under the writepages lock.
> 
> A cleared extent flag that can't be honored is now treated like the
> other visible but unsettable flags if the caller asked for anything
> else. The rest is applied and the call succeeds. If clearing the extent
> flag is all that was asked for the call still fails and nothing changes,
> not even the ctime.
> 
> Setting the extent flag and switching the journaling mode still use
> their own handles. ext4_ext_migrate() builds the new tree in a temporary
> inode across several handles and the mode switch flushes the journal.
> Both run before the flags are written now.
> 
> Fixes: 996bb9fddd5b ("ext4: support simple conversion of extent-mapped inodes to use i_blocks")
> Fixes: 4db46fc266b8 ("ext4: hook the ext3 migration interface to the EXT4_IOC_SETFLAGS ioctl")
> Fixes: e9072d859df3 ("ext4: prevent data corruption with journaling + DAX")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Yeah, this looks like a more consistent error handling. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/ext4.h    |  3 +-
>  fs/ext4/ioctl.c   | 96 ++++++++++++++++++++++++++++++++++++-------------------
>  fs/ext4/migrate.c | 60 ++++++++++++++++------------------
>  3 files changed, 92 insertions(+), 67 deletions(-)
> 
> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index bf0325ecbec7a..de3ce16bacd09 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h
> @@ -3279,7 +3279,8 @@ int ext4_force_shutdown(struct super_block *sb, u32 flags);
>  
>  /* migrate.c */
>  extern int ext4_ext_migrate(struct inode *);
> -extern int ext4_ind_migrate(struct inode *inode);
> +extern int ext4_ind_migrate_prepare(struct inode *inode);
> +extern int ext4_ind_migrate(handle_t *handle, struct inode *inode);
>  
>  /* namei.c */
>  extern int ext4_init_new_dir(handle_t *handle, struct inode *dir,
> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index e8e579498c990..a541f67c274e9 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c
> @@ -592,10 +592,11 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  {
>  	struct ext4_inode_info *ei = EXT4_I(inode);
>  	handle_t *handle = NULL;
> -	int err = -EPERM, migrate = 0;
> +	int err = -EPERM, rc, alloc_ctx = 0;
>  	struct ext4_iloc iloc;
>  	unsigned int oldflags, mask, i;
>  	struct super_block *sb = inode->i_sb;
> +	bool others, to_ind = false;
>  
>  	/* Is it quota file? Do not allow user to mess with it */
>  	if (ext4_is_quota_file(inode))
> @@ -616,9 +617,6 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  		goto flags_out;
>  	}
>  
> -	if ((flags ^ oldflags) & EXT4_EXTENTS_FL)
> -		migrate = 1;
> -
>  	if ((flags ^ oldflags) & EXT4_CASEFOLD_FL) {
>  		if (!ext4_has_feature_casefold(sb)) {
>  			err = -EOPNOTSUPP;
> @@ -636,6 +634,47 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  		}
>  	}
>  
> +	/*
> +	 * Changes to the journaling mode can cause unsafe changes to
> +	 * S_DAX if the inode is DAX
> +	 */
> +	if (((flags ^ oldflags) & EXT4_JOURNAL_DATA_FL) && IS_DAX(inode)) {
> +		err = -EBUSY;
> +		goto flags_out;
> +	}
> +
> +	/*
> +	 * Callers that don't start from GETFLAGS leave the extent flag out, so
> +	 * a refused conversion to block mapping only fails the call if nothing
> +	 * else was asked for.
> +	 */
> +	others = (flags ^ oldflags) & EXT4_FL_USER_MODIFIABLE &
> +		 ~EXT4_EXTENTS_FL;
> +
> +	/* Convert to extents first so that a refusal changes nothing. */
> +	if (!(oldflags & EXT4_EXTENTS_FL) && (flags & EXT4_EXTENTS_FL)) {
> +		err = ext4_ext_migrate(inode);
> +		if (err)
> +			goto flags_out;
> +	}
> +
> +	if ((flags ^ oldflags) & (EXT4_JOURNAL_DATA_FL)) {
> +		err = ext4_change_inode_journal_flag(inode,
> +						     flags & EXT4_JOURNAL_DATA_FL);
> +		if (err)
> +			goto flags_out;
> +	}
> +
> +	/* The conversion to block mapping shares the handle with the flags. */
> +	if ((oldflags & EXT4_EXTENTS_FL) && !(flags & EXT4_EXTENTS_FL)) {
> +		err = ext4_ind_migrate_prepare(inode);
> +		to_ind = !err;
> +		if (err == -EOPNOTSUPP && others)
> +			err = 0;
> +		if (err)
> +			goto flags_out;
> +	}
> +
>  	/*
>  	 * Wait for all pending directio and then flush all the dirty pages
>  	 * for this file.  The flush marks all the pages readonly, so any
> @@ -650,10 +689,13 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  			goto flags_out;
>  	}
>  
> +	if (to_ind)
> +		alloc_ctx = ext4_writepages_down_write(sb);
> +
>  	handle = ext4_journal_start(inode, EXT4_HT_INODE, 1);
>  	if (IS_ERR(handle)) {
>  		err = PTR_ERR(handle);
> -		goto flags_out;
> +		goto out_unlock;
>  	}
>  	if (IS_SYNC(inode))
>  		ext4_handle_sync(handle);
> @@ -661,12 +703,20 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  	if (err)
>  		goto flags_err;
>  
> +	if (to_ind) {
> +		err = ext4_ind_migrate(handle, inode);
> +		if (err == -EOPNOTSUPP && others)
> +			err = 0;
> +		if (err)
> +			goto out_dirty;
> +	}
> +
>  	ext4_dax_dontcache(inode, flags);
>  
>  	for (i = 0, mask = 1; i < 32; i++, mask <<= 1) {
>  		if (!(mask & EXT4_FL_USER_MODIFIABLE))
>  			continue;
> -		/* These flags get special treatment later */
> +		/* These flags got special treatment above */
>  		if (mask == EXT4_JOURNAL_DATA_FL || mask == EXT4_EXTENTS_FL)
>  			continue;
>  		if (mask & flags)
> @@ -679,35 +729,15 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  
>  	inode_set_ctime_current(inode);
>  	inode_inc_iversion(inode);
> -
> -	err = ext4_mark_iloc_dirty(handle, inode, &iloc);
> +out_dirty:
> +	rc = ext4_mark_iloc_dirty(handle, inode, &iloc);
> +	if (!err)
> +		err = rc;
>  flags_err:
>  	ext4_journal_stop(handle);
> -	if (err)
> -		goto flags_out;
> -
> -	if ((flags ^ oldflags) & (EXT4_JOURNAL_DATA_FL)) {
> -		/*
> -		 * Changes to the journaling mode can cause unsafe changes to
> -		 * S_DAX if the inode is DAX
> -		 */
> -		if (IS_DAX(inode)) {
> -			err = -EBUSY;
> -			goto flags_out;
> -		}
> -
> -		err = ext4_change_inode_journal_flag(inode,
> -						     flags & EXT4_JOURNAL_DATA_FL);
> -		if (err)
> -			goto flags_out;
> -	}
> -	if (migrate) {
> -		if (flags & EXT4_EXTENTS_FL)
> -			err = ext4_ext_migrate(inode);
> -		else
> -			err = ext4_ind_migrate(inode);
> -	}
> -
> +out_unlock:
> +	if (to_ind)
> +		ext4_writepages_up_write(sb, alloc_ctx);
>  flags_out:
>  	return err;
>  }
> diff --git a/fs/ext4/migrate.c b/fs/ext4/migrate.c
> index be48456fa76f3..856b30586b7a1 100644
> --- a/fs/ext4/migrate.c
> +++ b/fs/ext4/migrate.c
> @@ -602,22 +602,11 @@ int ext4_ext_migrate(struct inode *inode)
>  }
>  
>  /*
> - * Migrate a simple extent-based inode to use the i_blocks[] array
> + * Refuse bigalloc and buffered iomap inodes and force out delayed allocations
> + * so that ext4_ind_migrate() can check the whole extent tree.
>   */
> -int ext4_ind_migrate(struct inode *inode)
> +int ext4_ind_migrate_prepare(struct inode *inode)
>  {
> -	struct ext4_extent_header	*eh;
> -	struct ext4_sb_info		*sbi = EXT4_SB(inode->i_sb);
> -	struct ext4_super_block		*es = sbi->s_es;
> -	struct ext4_inode_info		*ei = EXT4_I(inode);
> -	struct ext4_extent		*ex;
> -	unsigned int			i, len;
> -	ext4_lblk_t			start, end;
> -	ext4_fsblk_t			blk;
> -	handle_t			*handle;
> -	int				ret, ret2 = 0;
> -	int				alloc_ctx;
> -
>  	if (!ext4_has_feature_extents(inode->i_sb) ||
>  	    (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)))
>  		return -EINVAL;
> @@ -634,20 +623,24 @@ int ext4_ind_migrate(struct inode *inode)
>  	 */
>  	if (test_opt(inode->i_sb, DELALLOC))
>  		ext4_alloc_da_blocks(inode);
> +	return 0;
> +}
>  
> -	alloc_ctx = ext4_writepages_down_write(inode->i_sb);
> -
> -	handle = ext4_journal_start(inode, EXT4_HT_MIGRATE, 1);
> -	if (IS_ERR(handle)) {
> -		ret = PTR_ERR(handle);
> -		goto out_unlock;
> -	}
> -	/*
> -	 * This operation rewrites the inode's block mapping layout
> -	 * (extents to indirect blocks) and is not tracked in the fast
> -	 * commit log, so disable fast commits for this transaction.
> -	 */
> -	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_MIGRATE, handle);
> +/*
> + * Migrate a simple extent-based inode to use the i_blocks[] array. The caller
> + * holds the writepages lock, reserved the inode in @handle and marks it dirty.
> + */
> +int ext4_ind_migrate(handle_t *handle, struct inode *inode)
> +{
> +	struct ext4_extent_header	*eh;
> +	struct ext4_sb_info		*sbi = EXT4_SB(inode->i_sb);
> +	struct ext4_super_block		*es = sbi->s_es;
> +	struct ext4_inode_info		*ei = EXT4_I(inode);
> +	struct ext4_extent		*ex;
> +	unsigned int			i, len;
> +	ext4_lblk_t			start, end;
> +	ext4_fsblk_t			blk;
> +	int				ret;
>  
>  	down_write(&EXT4_I(inode)->i_data_sem);
>  	ret = ext4_ext_check_inode(inode);
> @@ -674,17 +667,18 @@ int ext4_ind_migrate(struct inode *inode)
>  		}
>  	}
>  
> +	/*
> +	 * This operation rewrites the inode's block mapping layout
> +	 * (extents to indirect blocks) and is not tracked in the fast
> +	 * commit log, so disable fast commits for this transaction.
> +	 */
> +	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_MIGRATE, handle);
> +
>  	ext4_clear_inode_flag(inode, EXT4_INODE_EXTENTS);
>  	memset(ei->i_data, 0, sizeof(ei->i_data));
>  	for (i = start; i <= end; i++)
>  		ei->i_data[i] = cpu_to_le32(blk++);
> -	ret2 = ext4_mark_inode_dirty(handle, inode);
> -	if (unlikely(ret2 && !ret))
> -		ret = ret2;
>  errout:
>  	up_write(&EXT4_I(inode)->i_data_sem);
> -	ext4_journal_stop(handle);
> -out_unlock:
> -	ext4_writepages_up_write(inode->i_sb, alloc_ctx);
>  	return ret;
>  }
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
