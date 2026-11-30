Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112921;
	b=4NQB4bsvkb+pWYwajZuno5igkTyGZiobCFkYtve0JIpGDhcHU4XkoI6lu689zpkr0Krk
	 1ClZxqVWyrXJynRUacqPfP9l/DTH4I+R9Ah3YxRzULmV5nofgP/P6G6IaBaLpBef7d8zT
	 s4ieo5LUJuesFjUvZB+27qzLW6C8H1lgVuNifs8FoymQy269vXC7pO7zQh3Li5vYcDSq+
	 qynEc3Ejo63AgvlnCfDyKVgI8hE0QO9PJ8cGsfKFDTHNNWH8/ocVSI6MGetgDcJLCXjoZ
	 l07DxBdL4mTXfNuxmO3lDccvDc8sdYPILSO0h3HHJLyWVlB/8zDnfe2EXncfp/1XGWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112921;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=qytl4h/+Xaew7Qo7cS9YX41MqipGrgmxDcEi6BFrA1I=;
	b=dbWJXjhg4FRzQ1GcDMIy4KiEUu56DP3w7I1tg4FlL8+apD5B/HHxX3L1U/npOrio4B/c
	 I/+3yytj4hfZbRBFtoS9X7XPrI24tAyLHZHwya3gmw6Rowa+sLZrMeEa/LM/7ygmc0UG7
	 lGoekJNA43svJVth2N38t0hDINm6spyrf6HDtQQi46NS9llTH+mMSVEHWhxc9SxRJvAQ0
	 5LLf4C/rDdd8N4MnMdgHakvnclapqDmvZ+gxi8BipIh9S8FZn5LA1X7eYMVKtjggix5ka
	 gB7JNNYzGITmNScvbIkgn/kYN484FlcErbF+4E269PGMyyOzw/xnzRdpEEOHNhAogag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=JTddIA4K;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C0Ai3huH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=JTddIA4K;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C0Ai3huH;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D441606A31A;
	Tue,  1 Dec 2026 08:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D441606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=JTddIA4K;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C0Ai3huH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=JTddIA4K;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C0Ai3huH
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 322291FB62;
	Tue,  1 Dec 2026 08:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796112919; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qytl4h/+Xaew7Qo7cS9YX41MqipGrgmxDcEi6BFrA1I=;
	b=JTddIA4KHFr/8mx/nX3jB9ck9AUUhU3tXI5wDQ53pwpwQJECzT6Nlf+M1/y3ybXkwsKup0
	CZrmW151VsohwENrI5tce4o71GJ6C0/L/ABWWKSaEAgHBEeBx7E5tQs7TPnfGScWRB3MgB
	pRzx2mfX5HnvpR7c8yKW656L86zZChc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796112919;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qytl4h/+Xaew7Qo7cS9YX41MqipGrgmxDcEi6BFrA1I=;
	b=C0Ai3huHUkAqsqrppQubPyVHUTkEZlzwdukaRYy5+qsrhHgTIAJwslaurvUm+aGYD9t0jK
	inql1Eixrxjo49AA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796112919; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qytl4h/+Xaew7Qo7cS9YX41MqipGrgmxDcEi6BFrA1I=;
	b=JTddIA4KHFr/8mx/nX3jB9ck9AUUhU3tXI5wDQ53pwpwQJECzT6Nlf+M1/y3ybXkwsKup0
	CZrmW151VsohwENrI5tce4o71GJ6C0/L/ABWWKSaEAgHBEeBx7E5tQs7TPnfGScWRB3MgB
	pRzx2mfX5HnvpR7c8yKW656L86zZChc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796112919;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qytl4h/+Xaew7Qo7cS9YX41MqipGrgmxDcEi6BFrA1I=;
	b=C0Ai3huHUkAqsqrppQubPyVHUTkEZlzwdukaRYy5+qsrhHgTIAJwslaurvUm+aGYD9t0jK
	inql1Eixrxjo49AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8DF5C136AF;
	Tue,  1 Dec 2026 08:15:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1kmwCRaCDmt2RAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 08:15:18 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id C8ED0513E2; Mon, 30 Nov 2026 17:58:22 +0100 (CET)
Date: Mon, 30 Nov 2026 17:58:22 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
	linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 4/4] ext4: don't fail FS_IOC_FSSETXATTR after applying it
Message-ID: <asgtbcbz5amajfrf2ydz44u5kza66m3iv6bxsipyhyogwyuwfy@qnnkd44etu3t>
References: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
 <20261130-work-ext4-setflags_migrate-v1-4-80f1875cfadc@kernel.org>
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
In-Reply-To: <20261130-work-ext4-setflags_migrate-v1-4-80f1875cfadc@kernel.org>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80

On Mon 30-11-26 14:22:16, Christian Brauner wrote:
> ext4_fileattr_set() writes the flags and the ctime in
> ext4_ioctl_setflags() and only afterwards calls ext4_ioctl_setproject()
> which can still refuse the new project ID. It returns EOPNOTSUPP if the
> filesystem doesn't have the project feature and __dquot_transfer()
> returns EDQUOT if the inode doesn't fit under the hard limit of the new
> project. In both cases FS_IOC_FSSETXATTR fails with the flags and the
> ctime already changed. Asking for a new project ID alone still bumps the
> ctime before failing.
> 
> Check the project ID together with the flags before anything is written
> and change it in the same handle as the flags. dquot_initialize() and
> making room for i_projid in the inode still happen before the handle is
> started. The quota transfer runs first in the handle so a refused
> transfer leaves the inode alone. The project ID and the flags are now
> written in a single handle instead of two.
> 
> A project ID change never comes together with a conversion or a journal
> mode switch. FS_IOC_FSSETXATTR can't ask for either because the vfs
> fills in the flags it doesn't know about from the inode and
> FS_IOC_SETFLAGS passes the current project ID.
> 
> Note that the quota file check in ext4_ioctl_setproject() goes away
> because ext4_ioctl_check_setflags() already refuses any change to a
> quota file. The check for 128 byte inodes now only applies if the
> project ID actually changes. Without CONFIG_QUOTA nothing changes in
> practice because ext4 doesn't mount a filesystem with the quota or
> project feature read-write there.
> 
> Fixes: 9b7365fc1c82 ("ext4: add FS_IOC_FSSETXATTR/FS_IOC_FSGETXATTR interface support")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/ioctl.c | 209 ++++++++++++++++++++++++++++----------------------------
>  1 file changed, 106 insertions(+), 103 deletions(-)
> 
> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index d341e5dbda108..552ae3505971c 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c
> @@ -629,12 +629,94 @@ static int ext4_ioctl_check_setflags(struct inode *inode, unsigned int flags)
>  	return 0;
>  }
>  
> -static int ext4_ioctl_setflags(struct inode *inode,
> -			       unsigned int flags)
> +#ifdef CONFIG_QUOTA
> +/* Make room for the project ID before the handle is started. */
> +static int ext4_ioctl_prepare_setproject(struct inode *inode)
> +{
> +	struct super_block *sb = inode->i_sb;
> +	struct ext4_inode_info *ei = EXT4_I(inode);
> +	struct ext4_inode *raw_inode;
> +	struct ext4_iloc iloc;
> +	int err;
> +
> +	err = dquot_initialize(inode);
> +	if (err)
> +		return err;
> +
> +	err = ext4_get_inode_loc(inode, &iloc);
> +	if (err)
> +		return err;
> +
> +	raw_inode = ext4_raw_inode(&iloc);
> +	if (!EXT4_FITS_IN_INODE(raw_inode, ei, i_projid))
> +		return ext4_expand_extra_isize(inode,
> +					       EXT4_SB(sb)->s_want_extra_isize,
> +					       &iloc);
> +	brelse(iloc.bh);
> +	return 0;
> +}
> +
> +/* Move the inode reserved in the running handle into the project @kprojid. */
> +static int ext4_ioctl_setproject(struct inode *inode, kprojid_t kprojid)
> +{
> +	struct dquot *transfer_to[MAXQUOTAS] = { };
> +	int err;
> +
> +	transfer_to[PRJQUOTA] = dqget(inode->i_sb, make_kqid_projid(kprojid));
> +	if (!IS_ERR(transfer_to[PRJQUOTA])) {
> +
> +		/* __dquot_transfer() calls back ext4_get_inode_usage() which
> +		 * counts xattr inode references.
> +		 */
> +		down_read(&EXT4_I(inode)->xattr_sem);
> +		err = __dquot_transfer(inode, transfer_to);
> +		up_read(&EXT4_I(inode)->xattr_sem);
> +		dqput(transfer_to[PRJQUOTA]);
> +		if (err)
> +			return err;
> +	}
> +
> +	EXT4_I(inode)->i_projid = kprojid;
> +	return 0;
> +}
> +#else
> +static int ext4_ioctl_prepare_setproject(struct inode *inode)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static int ext4_ioctl_setproject(struct inode *inode, kprojid_t kprojid)
> +{
> +	return -EOPNOTSUPP;
> +}
> +#endif
> +
> +/* Refuse a project ID change before anything is written. */
> +static int ext4_ioctl_check_setproject(struct inode *inode, __u32 projid)
> +{
> +	struct super_block *sb = inode->i_sb;
> +
> +	if (projid_eq(make_kprojid(&init_user_ns, (projid_t)projid),
> +		      EXT4_I(inode)->i_projid))
> +		return 0;
> +
> +	if (!IS_ENABLED(CONFIG_QUOTA) || !ext4_has_feature_project(sb))
> +		return -EOPNOTSUPP;
> +
> +	if (EXT4_INODE_SIZE(sb) <= EXT4_GOOD_OLD_INODE_SIZE)
> +		return -EOPNOTSUPP;
> +
> +	return 0;
> +}
> +
> +static int ext4_ioctl_setflags(struct inode *inode, unsigned int flags,
> +			       __u32 projid)
>  {
>  	struct ext4_inode_info *ei = EXT4_I(inode);
> +	kprojid_t kprojid = make_kprojid(&init_user_ns, (projid_t)projid);
> +	bool set_prj = !projid_eq(kprojid, ei->i_projid);
>  	handle_t *handle = NULL;
> -	int err, rc, alloc_ctx = 0;
> +	int err, rc, credits = 1, alloc_ctx = 0;
>  	struct ext4_iloc iloc;
>  	unsigned int oldflags = ei->i_flags, mask, i;
>  	struct super_block *sb = inode->i_sb;
> @@ -645,8 +727,9 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  	 * a refused conversion to block mapping only fails the call if nothing
>  	 * else was asked for.
>  	 */
> -	others = (flags ^ oldflags) & EXT4_FL_USER_MODIFIABLE &
> -		 ~EXT4_EXTENTS_FL;
> +	others = set_prj ||
> +		 ((flags ^ oldflags) & EXT4_FL_USER_MODIFIABLE &
> +		  ~EXT4_EXTENTS_FL);
>  
>  	/* Convert to extents first so that a refusal changes nothing. */
>  	if (!(oldflags & EXT4_EXTENTS_FL) && (flags & EXT4_EXTENTS_FL)) {
> @@ -672,6 +755,15 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  			goto flags_out;
>  	}
>  
> +	/* The project ID changes in the same handle as the flags. */
> +	if (set_prj) {
> +		err = ext4_ioctl_prepare_setproject(inode);
> +		if (err)
> +			goto flags_out;
> +		credits = EXT4_QUOTA_INIT_BLOCKS(sb) +
> +			  EXT4_QUOTA_DEL_BLOCKS(sb) + 3;
> +	}
> +
>  	/*
>  	 * Wait for all pending directio and then flush all the dirty pages
>  	 * for this file.  The flush marks all the pages readonly, so any
> @@ -689,7 +781,7 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  	if (to_ind)
>  		alloc_ctx = ext4_writepages_down_write(sb);
>  
> -	handle = ext4_journal_start(inode, EXT4_HT_INODE, 1);
> +	handle = ext4_journal_start(inode, EXT4_HT_INODE, credits);
>  	if (IS_ERR(handle)) {
>  		err = PTR_ERR(handle);
>  		goto out_unlock;
> @@ -700,6 +792,12 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  	if (err)
>  		goto flags_err;
>  
> +	if (set_prj) {
> +		err = ext4_ioctl_setproject(inode, kprojid);
> +		if (err)
> +			goto out_dirty;
> +	}
> +
>  	if (to_ind) {
>  		err = ext4_ind_migrate(handle, inode);
>  		if (err == -EOPNOTSUPP && others)
> @@ -739,101 +837,6 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  	return err;
>  }
>  
> -#ifdef CONFIG_QUOTA
> -static int ext4_ioctl_setproject(struct inode *inode, __u32 projid)
> -{
> -	struct super_block *sb = inode->i_sb;
> -	struct ext4_inode_info *ei = EXT4_I(inode);
> -	int err, rc;
> -	handle_t *handle;
> -	kprojid_t kprojid;
> -	struct ext4_iloc iloc;
> -	struct ext4_inode *raw_inode;
> -	struct dquot *transfer_to[MAXQUOTAS] = { };
> -
> -	if (!ext4_has_feature_project(sb)) {
> -		if (projid != EXT4_DEF_PROJID)
> -			return -EOPNOTSUPP;
> -		else
> -			return 0;
> -	}
> -
> -	if (EXT4_INODE_SIZE(sb) <= EXT4_GOOD_OLD_INODE_SIZE)
> -		return -EOPNOTSUPP;
> -
> -	kprojid = make_kprojid(&init_user_ns, (projid_t)projid);
> -
> -	if (projid_eq(kprojid, EXT4_I(inode)->i_projid))
> -		return 0;
> -
> -	err = -EPERM;
> -	/* Is it quota file? Do not allow user to mess with it */
> -	if (ext4_is_quota_file(inode))
> -		return err;
> -
> -	err = dquot_initialize(inode);
> -	if (err)
> -		return err;
> -
> -	err = ext4_get_inode_loc(inode, &iloc);
> -	if (err)
> -		return err;
> -
> -	raw_inode = ext4_raw_inode(&iloc);
> -	if (!EXT4_FITS_IN_INODE(raw_inode, ei, i_projid)) {
> -		err = ext4_expand_extra_isize(inode,
> -					      EXT4_SB(sb)->s_want_extra_isize,
> -					      &iloc);
> -		if (err)
> -			return err;
> -	} else {
> -		brelse(iloc.bh);
> -	}
> -
> -	handle = ext4_journal_start(inode, EXT4_HT_QUOTA,
> -		EXT4_QUOTA_INIT_BLOCKS(sb) +
> -		EXT4_QUOTA_DEL_BLOCKS(sb) + 3);
> -	if (IS_ERR(handle))
> -		return PTR_ERR(handle);
> -
> -	err = ext4_reserve_inode_write(handle, inode, &iloc);
> -	if (err)
> -		goto out_stop;
> -
> -	transfer_to[PRJQUOTA] = dqget(sb, make_kqid_projid(kprojid));
> -	if (!IS_ERR(transfer_to[PRJQUOTA])) {
> -
> -		/* __dquot_transfer() calls back ext4_get_inode_usage() which
> -		 * counts xattr inode references.
> -		 */
> -		down_read(&EXT4_I(inode)->xattr_sem);
> -		err = __dquot_transfer(inode, transfer_to);
> -		up_read(&EXT4_I(inode)->xattr_sem);
> -		dqput(transfer_to[PRJQUOTA]);
> -		if (err)
> -			goto out_dirty;
> -	}
> -
> -	EXT4_I(inode)->i_projid = kprojid;
> -	inode_set_ctime_current(inode);
> -	inode_inc_iversion(inode);
> -out_dirty:
> -	rc = ext4_mark_iloc_dirty(handle, inode, &iloc);
> -	if (!err)
> -		err = rc;
> -out_stop:
> -	ext4_journal_stop(handle);
> -	return err;
> -}
> -#else
> -static int ext4_ioctl_setproject(struct inode *inode, __u32 projid)
> -{
> -	if (projid != EXT4_DEF_PROJID)
> -		return -EOPNOTSUPP;
> -	return 0;
> -}
> -#endif
> -
>  int ext4_force_shutdown(struct super_block *sb, u32 flags)
>  {
>  	struct ext4_sb_info *sbi = EXT4_SB(sb);
> @@ -1060,10 +1063,10 @@ int ext4_fileattr_set(const struct mnt_idmap *idmap,
>  	err = ext4_ioctl_check_setflags(inode, flags);
>  	if (err)
>  		goto out;
> -	err = ext4_ioctl_setflags(inode, flags);
> +	err = ext4_ioctl_check_setproject(inode, fa->fsx_projid);
>  	if (err)
>  		goto out;
> -	err = ext4_ioctl_setproject(inode, fa->fsx_projid);
> +	err = ext4_ioctl_setflags(inode, flags, fa->fsx_projid);
>  out:
>  	return err;
>  }
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
