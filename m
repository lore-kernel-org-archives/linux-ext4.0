Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661973;
	b=DUXEb+VBaF7ty/cPv0CRGp01DbCRRFGN01Ei/DXJyr0vQWB4F9pTpl/XxCIUahrL7czj
	 P3qXZWxuxp4qe+BhujMoD+MckMLU3OAg1+FoBsoS2gjq/kpVKQUj84nUKmXWFUDNj28GJ
	 eauCcoOXiswqIxZJ6Xo2pKniz6DvT6L/lNNFyTggaASo1IR7GGKEPDsxf92jO9LjtU9QZ
	 5oyclU4VEe/nz8aMFCznFx3tNcLcbFgjxau2Rb8BYFxGotk9cv9F+ekyCLAOjDfINnQI3
	 YFjTA0IkcI03Qz2EdZYDeYOeW7wZvQYBlxEqE0rCmsjhg4G4t2fXInmshxWj9pH1LPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661973;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=zvXgwivA4HmWDRwmxJfxmCoUHveKvnPbQpZ8uvA7nj8=;
	b=HVRph9ZHQ6WOllDEy6qIbsE5IAMEaz23uGXJfphzPlmUFPSx9tw1Lgyi6pBsBJbYLS0C
	 Hme3aXtiCMM8qeFh2A2m0hAJ8AfRDSDtATZYk25XoVRz6WCFNH1p9Lcgk/XwQBLHNg3xI
	 8tc/nck/g5/i7/ReiEJZDAgp66/8HfHH6ynhc5pJeNTHiVJxviuVzFSOhz1nbBp2JOJqF
	 1cPWnM40hUFDnG7mzkpDf6DnVYqBbxEG9fe/ytS4JKSewO91YOdFG2GuVpHfG4EJFRo+c
	 ZK1Dfq/58EvRb8/wCJlJqUY8th3WU5bOMOASuXjj8miJTH0qSq09xgCMFvQbZ8jUyTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0OpcDmeA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KmVFX+Uo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0eZmmJpf;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mIfcgzgC;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA3D606A31D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 16:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0OpcDmeA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KmVFX+Uo;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0eZmmJpf;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mIfcgzgC
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id EC44A336E3;
	Mon,  7 Dec 2026 16:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796661970; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zvXgwivA4HmWDRwmxJfxmCoUHveKvnPbQpZ8uvA7nj8=;
	b=0OpcDmeAh/u5CxLyvMv9gMZHdzlbk4JMNFYot1wxzTRlcUDKLN5MTUA/Qqx2TfywzYuY98
	ymbBRl9bsHV4POzY6FvQPZobIP5KFZ0qSt899gGI3fEy3SnxR5v67u+/elLmPqGBFgiTW/
	PRwATWL6QIZu4U3XaBEeoaTSjZ6P0SA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796661970;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zvXgwivA4HmWDRwmxJfxmCoUHveKvnPbQpZ8uvA7nj8=;
	b=KmVFX+UoNEheM9vMYwJ9I6nwEeYCo2CauQX7lDMaNS+hUW7gmLVQnwIvULi3a3+fvjHAOJ
	V1OjTcIoq0YgkhAw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=0eZmmJpf;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=mIfcgzgC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796661968; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zvXgwivA4HmWDRwmxJfxmCoUHveKvnPbQpZ8uvA7nj8=;
	b=0eZmmJpf5X+917QcSUnkhpzSbl5uMQmvEZ6OyoYtQfATtgY/pXLUYdSzgEQOFJYrsX1DHS
	3h+P4JiJ5Zv4bWO+aQBNJFlGwpki9WJ1FQlBcZ0hZdztb0jbKd6tBatOwKsGG52IvnVPCl
	cN0NREMW7Exjl3GgnV9U2reQSGpODOw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796661968;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zvXgwivA4HmWDRwmxJfxmCoUHveKvnPbQpZ8uvA7nj8=;
	b=mIfcgzgCZvLhYCXCX1DXBnhw49yXiZL7EEfFX4ZXsZLnu2hkKkocLs/18p78PxNNsok1q9
	75E05c7Xzvi67RCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BFB481352B;
	Mon,  7 Dec 2026 16:46:08 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Wb9AJdDiFmuZdgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 16:46:08 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 48C51B0429; Mon, 07 Dec 2026 17:46:04 +0100 (CET)
Date: Mon, 7 Dec 2026 17:46:04 +0100
From: Jan Kara <jack@suse.cz>
To: Wesley Atwell <atwellwea@gmail.com>
Cc: tytso@mit.edu, jack@suse.cz, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, linux-ext4@vger.kernel.org
Subject: Re: [PATCH v2] ext4: require a quota check after unclean fast-commit
 mounts
Message-ID: <7au65tq2o4ppv4udtphm3rwxaecspmppuees7mdw6kwgdw3szh@dabojkvellhc>
References: <kernel-ext4-fc-quota-recovery-v2-d1a77368f2d9e49c0f709e35e6b6637186fa2908@gmail.com>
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
In-Reply-To: <kernel-ext4-fc-quota-recovery-v2-d1a77368f2d9e49c0f709e35e6b6637186fa2908@gmail.com>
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
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,suse.cz,dilger.ca,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.cz:+];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email,suse.cz:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: EC44A336E3

On Wed 02-12-26 19:54:45, Wesley Atwell wrote:
> Fast-commit replay can restore an fsynced file's extents without replaying
> the matching internal quota-file updates. The file then survives a crash
> with too little quota charged, allowing its owner to exceed a hard limit.
> 
> For filesystems with the quota and fast-commit features, keep the
> superblock marked unclean during a writable mount. Refuse recovery on a
> writable mount until e2fsck replays the journal and reconciles quota
> usage. A read-only mount may replay when the repair marker is already
> durable; it leaves that marker set until e2fsck completes. Restore the
> clean state only after a successful journal shutdown. Ordinary
> quota-accounted writes can continue to use fast commits; the full-check
> cost moves to recovery of unclean mounts.
> 
> Writable mounts using an alternate superblock are refused because the
> repair marker must be recorded on the primary superblock. Read-only
> alternate-superblock mounts remain available. The barrier requirement
> applies only when fast commits are enabled at runtime.
> 
> Write the marker with its checksum under the superblock buffer lock,
> including when a clean filesystem is mounted writable, so a concurrent
> MMP error writer cannot submit a mismatched checksum. Journal replay can
> restore an older superblock image with the clean bit set. Reassert the
> marker after replay, before read-only recovery clears the journal's
> recovery flag.

Sorry, but this is just too broken. Quotas should work with fastcommit. The
real problem seems to be that ext4_mb_new_blocks_simple() doesn't properly
account blocks into quota. That needs to be fixed.

								Honza

> 
> Existing quota and fast-commit filesystems need one forced e2fsck check
> before their first writable mount with this change. The marker cannot
> detect an undercharge left on a clean-looking image by older recovery.
> 
> On the ext4 dev kernel, a QEMU guest fsynced an 8 MiB file and lost power.
> Direct kernel recovery kept the file but charged only its previous 4 MiB
> and allowed a further 10 MiB write under a 16 MiB hard limit. With this
> change, direct recovery was refused, stock e2fsck -p restored the
> 8,392,704-byte charge, and the follow-up write stopped at the limit.
> Read-only recovery of an old crash image with a clean superblock logged
> in the journal kept the repair marker set. The next writable mount still
> required e2fsck, which restored the quota charge and hard-limit check.
> 
> This contribution was developed with AI assistance.
> 
> Fixes: aa75f4d3daaeb ("ext4: main fast-commit commit path")
> Link: https://lore.kernel.org/linux-ext4/kernel-7f509bcdfe16388c-v1.atwellwea@gmail.com/
> Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
> ---
> Changes since v1:
> - Keep routine quota writes eligible for fast commits and require a full
>   quota check only after an unclean shutdown.
> - Preserve the repair marker through read-only replay, including older logs.
> 
>  fs/ext4/super.c | 134 +++++++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 122 insertions(+), 12 deletions(-)
> 
> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..00d4150ba9ad1 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -71,6 +71,7 @@ static int ext4_load_journal(struct super_block *, struct ext4_super_block *,
>  static int ext4_show_options(struct seq_file *seq, struct dentry *root);
>  static void ext4_update_super(struct super_block *sb);
>  static int ext4_commit_super(struct super_block *sb);
> +static int ext4_commit_super_invalid(struct super_block *sb);
>  static int ext4_mark_recovery_complete(struct super_block *sb,
>  					struct ext4_super_block *es);
>  static int ext4_clear_journal_err(struct super_block *sb,
> @@ -3207,6 +3208,29 @@ int ext4_seq_options_show(struct seq_file *seq, void *offset)
>  }
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_seq_options_show);
>  
> +static bool ext4_fc_quota_guard(struct super_block *sb)
> +{
> +	return ext4_has_feature_quota(sb) &&
> +		ext4_has_feature_fast_commit(sb);
> +}
> +
> +static int ext4_fc_quota_mark_repair_needed(struct super_block *sb)
> +{
> +	struct ext4_sb_info *sbi = EXT4_SB(sb);
> +	struct ext4_super_block *es = sbi->s_es;
> +	int err;
> +
> +	if (!(le16_to_cpu(es->s_state) & EXT4_VALID_FS) ||
> +	    sbi->s_sb_block != 1 || bdev_read_only(sb->s_bdev))
> +		return 0;
> +
> +	/* Keep the fsck requirement through journal-only recovery. */
> +	err = ext4_commit_super_invalid(sb);
> +	if (err || test_opt(sb, BARRIER))
> +		return err;
> +	return blkdev_issue_flush(sb->s_bdev);
> +}
> +
>  static int ext4_setup_super(struct super_block *sb, struct ext4_super_block *es,
>  			    int read_only)
>  {
> @@ -3240,6 +3264,11 @@ static int ext4_setup_super(struct super_block *sb, struct ext4_super_block *es,
>  		ext4_msg(sb, KERN_WARNING,
>  			 "warning: checktime reached, "
>  			 "running e2fsck is recommended");
> +	if (ext4_fc_quota_guard(sb)) {
> +		err = ext4_fc_quota_mark_repair_needed(sb);
> +		if (err)
> +			goto done;
> +	}
>  	if (!sbi->s_journal)
>  		es->s_state &= cpu_to_le16(~EXT4_VALID_FS);
>  	if (!(__s16) le16_to_cpu(es->s_max_mnt_count))
> @@ -5618,6 +5647,37 @@ static int __ext4_fill_super(struct fs_context *fc, struct super_block *sb)
>  			goto failed_mount3a;
>  	}
>  
> +	if (ext4_fc_quota_guard(sb)) {
> +		if (sbi->s_sb_block != 1 && !sb_rdonly(sb)) {
> +			ext4_msg(sb, KERN_ERR,
> +				 "quota fast commit requires primary superblock");
> +			err = -EOPNOTSUPP;
> +			goto failed_mount3a;
> +		}
> +		/* RO replay is safe when the repair marker is already durable. */
> +		if ((needs_recovery || !(sbi->s_mount_state & EXT4_VALID_FS)) &&
> +		    (!sb_rdonly(sb) ||
> +		     (!test_opt(sb, NOLOAD) &&
> +		      (sbi->s_mount_state & EXT4_VALID_FS)))) {
> +			if (needs_recovery && !sb_rdonly(sb)) {
> +				err = ext4_fc_quota_mark_repair_needed(sb);
> +				if (err)
> +					goto failed_mount3a;
> +			}
> +			ext4_msg(sb, KERN_ERR,
> +				 "run e2fsck before quota fast-commit recovery");
> +			err = -EUCLEAN;
> +			goto failed_mount3a;
> +		}
> +		if (!sb_rdonly(sb) && !test_opt(sb, BARRIER) &&
> +		    test_opt2(sb, JOURNAL_FAST_COMMIT)) {
> +			ext4_msg(sb, KERN_ERR,
> +				 "quota fast commit requires barriers");
> +			err = -EINVAL;
> +			goto failed_mount3a;
> +		}
> +	}
> +
>  	err = -EINVAL;
>  	/*
>  	 * The first inode we look at is the journal inode.  Don't try
> @@ -6314,6 +6374,13 @@ static int ext4_load_journal(struct super_block *sb,
>  		err = jbd2_journal_load(journal);
>  		if (enable_write)
>  			sb->s_flags |= SB_RDONLY;
> +		/* Replay can restore an older, clean superblock image. */
> +		if (ext4_fc_quota_guard(sb) &&
> +		    !(EXT4_SB(sb)->s_mount_state & EXT4_VALID_FS)) {
> +			int err2 = ext4_fc_quota_mark_repair_needed(sb);
> +
> +			err = err ? : err2;
> +		}
>  		if (save && memcmp(((char *) es) + EXT4_S_ERR_START,
>  				   save, EXT4_S_ERR_LEN)) {
>  			memcpy(((char *) es) + EXT4_S_ERR_START,
> @@ -6440,16 +6507,23 @@ static void ext4_update_super(struct super_block *sb)
>  	unlock_buffer(sbh);
>  }
>  
> -static int ext4_commit_super(struct super_block *sb)
> +static int ext4_write_super(struct super_block *sb, bool invalidate)
>  {
>  	struct buffer_head *sbh = EXT4_SB(sb)->s_sbh;
>  
>  	if (!sbh)
>  		return -EINVAL;
>  
> -	ext4_update_super(sb);
> +	if (!invalidate)
> +		ext4_update_super(sb);
>  
>  	lock_buffer(sbh);
> +	if (invalidate) {
> +		/* Submit the repair marker with its matching checksum. */
> +		EXT4_SB(sb)->s_es->s_state &= cpu_to_le16(~EXT4_VALID_FS);
> +		ext4_superblock_csum_set(sb);
> +	}
> +
>  	/* Buffer got discarded which means block device got invalidated */
>  	if (!buffer_mapped(sbh)) {
>  		unlock_buffer(sbh);
> @@ -6485,6 +6559,16 @@ static int ext4_commit_super(struct super_block *sb)
>  	return 0;
>  }
>  
> +static int ext4_commit_super(struct super_block *sb)
> +{
> +	return ext4_write_super(sb, false);
> +}
> +
> +static int ext4_commit_super_invalid(struct super_block *sb)
> +{
> +	return ext4_write_super(sb, true);
> +}
> +
>  /*
>   * Have we just finished recovery?  If so, and if we are mounting (or
>   * remounting) the filesystem readonly, then we will end up with a
> @@ -6711,6 +6795,7 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
>  	ext4_group_t g;
>  	int err = 0;
>  	int alloc_ctx;
> +	bool finish_fc_quota_ro = false;
>  #ifdef CONFIG_QUOTA
>  	int enable_quota = 0;
>  	int i, j;
> @@ -6811,6 +6896,15 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
>  
>  	es = sbi->s_es;
>  
> +	if (ext4_fc_quota_guard(sb) && !test_opt(sb, BARRIER) &&
> +	    test_opt2(sb, JOURNAL_FAST_COMMIT) &&
> +	    (!sb_rdonly(sb) || !(fc->sb_flags & SB_RDONLY))) {
> +		ext4_msg(sb, KERN_ERR,
> +			 "quota fast commit requires barriers");
> +		err = -EINVAL;
> +		goto restore_opts;
> +	}
> +
>  	if (sbi->s_journal) {
>  		ext4_init_journal_params(sb, sbi->s_journal);
>  		set_task_ioprio(sbi->s_journal->j_task, ctx->journal_ioprio);
> @@ -6844,18 +6938,27 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
>  			 * readonly, and if so set the rdonly flag and then
>  			 * mark the partition as valid again.
>  			 */
> -			if (!(es->s_state & cpu_to_le16(EXT4_VALID_FS)) &&
> -			    (sbi->s_mount_state & EXT4_VALID_FS))
> -				es->s_state = cpu_to_le16(sbi->s_mount_state);
> -
> -			if (sbi->s_journal) {
> -				/*
> -				 * We let remount-ro finish even if marking fs
> -				 * as clean failed...
> -				 */
> -				ext4_mark_recovery_complete(sb, es);
> +			if (ext4_fc_quota_guard(sb) && sbi->s_journal) {
> +				finish_fc_quota_ro = true;
> +			} else {
> +				if (!(es->s_state & cpu_to_le16(EXT4_VALID_FS)) &&
> +				    (sbi->s_mount_state & EXT4_VALID_FS))
> +					es->s_state = cpu_to_le16(sbi->s_mount_state);
> +				if (sbi->s_journal)
> +					ext4_mark_recovery_complete(sb, es);
>  			}
>  		} else {
> +			if (ext4_fc_quota_guard(sb) &&
> +			    (sbi->s_sb_block != 1 ||
> +			     !(le16_to_cpu(es->s_state) & EXT4_VALID_FS) ||
> +			     es->s_last_orphan ||
> +			     ext4_has_feature_orphan_present(sb) ||
> +			     ext4_has_feature_journal_needs_recovery(sb))) {
> +				ext4_msg(sb, KERN_ERR,
> +					 "run e2fsck before writable quota fast-commit remount");
> +				err = -EUCLEAN;
> +				goto restore_opts;
> +			}
>  			/* Make sure we can mount this feature set readwrite */
>  			if (ext4_has_feature_readonly(sb) ||
>  			    !ext4_feature_set_ok(sb, 0)) {
> @@ -6981,6 +7084,13 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
>  	 */
>  	if (test_opt2(sb, ABORT))
>  		ext4_abort(sb, ESHUTDOWN, "Abort forced by user");
> +	if (finish_fc_quota_ro && !ext4_emergency_state(sb) &&
> +	    !ext4_mark_recovery_complete(sb, es) &&
> +	    !(es->s_state & cpu_to_le16(EXT4_VALID_FS)) &&
> +	    (sbi->s_mount_state & EXT4_VALID_FS)) {
> +		es->s_state = cpu_to_le16(sbi->s_mount_state);
> +		ext4_commit_super(sb);
> +	}
>  
>  	return 0;
>  
> 
> base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
