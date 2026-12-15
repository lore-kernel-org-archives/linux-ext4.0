Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343257;
	b=2H14/GnEFHt8CJtckW/j6Q6dw2YB8ZSCLpDsnqvdwXD63Q6OlQMAHce+7RHxio3Co6/o
	 8Rpjva3jsLOcHsiF+bSYiRwp7pwuvSBk6i3sBhXA5S3F7VIDmL7VMuLjzvKPhQyHArJFQ
	 yARn75mWOaFZcngIlp4KmVSezEikvJGxgC31DyzOoWMsypPmG6+xB/9mvmfmBHG45xT2B
	 dBltaBTkCnIxfp0LxN3t+slJo8RWNKyU97JQzO8As850ElLCdMS8VFYjiG9OVkQNToUNa
	 8JtwD0ywHGiZKOD+CweQ8YsmW/z6Q6WOPavjUAPJmynW2DxxpFM37g0an2pr4+JiAJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343257;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=v3mU2FRmdPSZXRTP92EZbZlLfurGdQteL9WYOgM8P2E=;
	b=WYLT1xJka0DKbrK/q/cK0/SmaqHRjsZ2spSAfHL+ufg3HuysmSmlu8qfok+FPnTg3YyV
	 0y9yscGqP8aXsdN2lihZbInhrCbiEh3MWlQw063E3F1q3fBbxguCGTa+vxCXv0AZ32TPc
	 hxTtP/IKIq0sMnRDQQl7I4+bWZj6b63GVqYJmAT6OSsbxVuITqnD//VCxGgxak35zP0Kb
	 jdds/XNH6Dd1PPV6veZI4AJEo48HG5hex9X1656cLu5W1y44NJey2quksf+CdT4iwdoW/
	 qvvTIV4EpfnuNEM4Niqd07YwgHGrCDdccPqSyPJqlGURCZMtuAK6mNEaTHTGe7nUCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dJj708P5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=U14TyaAz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dJj708P5;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=U14TyaAz;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DBB606A31D;
	Tue, 15 Dec 2026 14:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dJj708P5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=U14TyaAz;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dJj708P5;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=U14TyaAz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 9E76A1F770;
	Tue, 15 Dec 2026 14:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797343253; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v3mU2FRmdPSZXRTP92EZbZlLfurGdQteL9WYOgM8P2E=;
	b=dJj708P52rk1sBDNgIUF2wDXgLTFO8QKFrzMZZHn+whNsde4kSs4DqJykTUQCcbDAJs4Ef
	PQItB2GnTIP4ALPgiPYxnscdovBi4amb028GdCgFkuX7Hn0OL4PTlPLdR377P7tkUa/89C
	xEes3kD0AR7RvnVVPm/xtdGDlIC7CaU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797343253;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v3mU2FRmdPSZXRTP92EZbZlLfurGdQteL9WYOgM8P2E=;
	b=U14TyaAz6q8NdlC6PcIoPQ4EOw7/0Oku29aIidz7ws6viCfQjN0nDYA52L2/lDLg3sgwWd
	z0LOnDlpGMQfSLCg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=dJj708P5;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=U14TyaAz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797343253; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v3mU2FRmdPSZXRTP92EZbZlLfurGdQteL9WYOgM8P2E=;
	b=dJj708P52rk1sBDNgIUF2wDXgLTFO8QKFrzMZZHn+whNsde4kSs4DqJykTUQCcbDAJs4Ef
	PQItB2GnTIP4ALPgiPYxnscdovBi4amb028GdCgFkuX7Hn0OL4PTlPLdR377P7tkUa/89C
	xEes3kD0AR7RvnVVPm/xtdGDlIC7CaU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797343253;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v3mU2FRmdPSZXRTP92EZbZlLfurGdQteL9WYOgM8P2E=;
	b=U14TyaAz6q8NdlC6PcIoPQ4EOw7/0Oku29aIidz7ws6viCfQjN0nDYA52L2/lDLg3sgwWd
	z0LOnDlpGMQfSLCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7344113408;
	Tue, 15 Dec 2026 14:00:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lk6xGRVIIWt/QQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 14:00:53 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id E69C211E9DF; Tue, 15 Dec 2026 15:00:52 +0100 (CET)
Date: Tue, 15 Dec 2026 15:00:52 +0100
From: Jan Kara <jack@suse.cz>
To: Lingxing Guo <lingxing.guo@linux.dev>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Harshad Shirwadkar <harshadshirwadkar@gmail.com>, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
Message-ID: <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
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
In-Reply-To: <20261210085302.1836366-1-lingxing.guo@linux.dev>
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
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWELVE(0.00)[16];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,goodmis.org,kernel.org,efficios.com,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[linux.dev:email,suse.cz:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 9E76A1F770
X-Spam-Flag: NO

On Thu 10-12-26 08:53:02, Lingxing Guo wrote:
> Fast commit replay assumes that block mappings use extents. On a
> filesystem created with -O ^extent,^64bit,fast_commit, replay can
> misinterpret indirect block pointers in i_block and fail journal
> recovery after a successful fsync().

Perhaps you should explain here that ext4_fc_replay_add_range() is able to
handle only extent based inode format. Also I think
ext4_fc_replay_add_range() should verify that the inode has extent based
format (there's inode flag for that) and bail with error instead of
corrupting the fs.

> Require a full JBD2 commit for unsupported non-extent inodes in the
> inode, range and create tracking paths. Check the format before testing
> global eligibility so that a newer non-extent update can advance
> s_fc_ineligible_tid even when an older transaction is ineligible.
> 
> When deciding whether a mapped overwrite needs datasync, an empty fast
> commit list is meaningful only for a tracked inode format while fast
> commit is eligible. Otherwise use the JBD2 commit sequence to determine
> whether metadata required by the write still needs to be committed.
> 
> Check directories before skipping inode and range tracking. On a
> filesystem without extents, a directory that outgrows its inline
> storage switches to indirect blocks. Preserve the existing handling
> of inodes that still use inline data.
> 
> Validate the inode passed to __ext4_fc_track_create() directly. During
> RENAME_WHITEOUT, ext4_rename() passes the whiteout inode along with
> the old dentry, which still refers to the file being renamed.
> 
> Add the NON_EXTENT reason and report the missing counters in the fast
> commit statistics tracepoint. Extend KUnit coverage for directory
> formats, create-only updates, whiteouts and ineligible TID tracking.

Adding tests is good but:
1) The functionality that's easy to test from shell / with xfs_io etc.
should go to fstests.

2) Tests should be a separate commit not to clutter this patch with kernel
functional changes.

> 
> Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>

...

> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 9beb423b208f..1f1a2f0a365f 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c
> @@ -235,6 +235,16 @@ static bool ext4_fc_eligible(struct super_block *sb)
>  		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
>  }
>  
> +/*
> + * Fast commit replay requires extent-based block mappings, except for
> + * inline-data inodes, which have dedicated replay handling.
> + */
> +static bool ext4_fc_is_non_extent_inode(struct inode *inode)
> +{
> +	return !ext4_has_inline_data(inode) &&
> +		!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS);
> +}
> +

I'd call the function something like ext4_fc_range_tracking_supported() to
express what the function decides, not how it is implemented.

>  /*
>   * Wait for an inode fast-commit state bit to clear while dropping the
>   * fast-commit lock around schedule().
> @@ -544,6 +554,15 @@ void __ext4_fc_track_create(handle_t *handle, struct inode *inode,
>  	struct __track_dentry_update_args args;
>  	int ret;
>  
> +	if (ext4_fc_is_non_extent_inode(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
> +		return;
> +	}
> +
> +	if (!ext4_fc_eligible(inode->i_sb))
> +		return;
> +
>  	args.dentry = dentry;
>  	args.op = EXT4_FC_TAG_CREAT;
>  
> @@ -554,10 +573,7 @@ void __ext4_fc_track_create(handle_t *handle, struct inode *inode,
>  
>  void ext4_fc_track_create(handle_t *handle, struct dentry *dentry)
>  {
> -	struct inode *inode = d_inode(dentry);
> -
> -	if (ext4_fc_eligible(inode->i_sb))
> -		__ext4_fc_track_create(handle, inode, dentry);
> +	__ext4_fc_track_create(handle, d_inode(dentry), dentry);
>  }
>  
>  /* __track_fn for inode tracking */
> @@ -576,12 +592,24 @@ void ext4_fc_track_inode(handle_t *handle, struct inode *inode)
>  {
>  	int ret;
>  
> -	if (S_ISDIR(inode->i_mode))
> +	if (S_ISDIR(inode->i_mode)) {
> +		if (ext4_fc_is_non_extent_inode(inode))
> +			ext4_fc_mark_ineligible(inode->i_sb,
> +						EXT4_FC_REASON_NON_EXTENT,
> +						handle);
>  		return;
> +	}
>  
>  	if (ext4_should_journal_data(inode)) {
>  		ext4_fc_mark_ineligible(inode->i_sb,
> -					EXT4_FC_REASON_INODE_JOURNAL_DATA, handle);
> +					EXT4_FC_REASON_INODE_JOURNAL_DATA,
> +					handle);
> +		return;
> +	}
> +
> +	if (ext4_fc_is_non_extent_inode(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
>  		return;
>  	}

Why is indirect block based inode making fs fastcommit ineligible here? Is
there anything that would break when inode itself with indirect blocks is in
fastcommit although no data blocks change?

>  
> @@ -642,10 +670,13 @@ void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t star
>  	struct __track_range_args args;
>  	int ret;
>  
> -	if (S_ISDIR(inode->i_mode))
> +	if (ext4_fc_is_non_extent_inode(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
>  		return;
> +	}
>  
> -	if (!ext4_fc_eligible(inode->i_sb))
> +	if (S_ISDIR(inode->i_mode))
>  		return;

Why indirect block based directories make fs ineligible as well? AFAICS
fastcommit does not track block allocations to directories as such, they
are done only implicitly when __ext4_link() -> __ext4_add_entry() allocates
block for the directory. Am I missing something?

>  
>  	if (ext4_has_inline_data(inode)) {
> @@ -654,6 +685,9 @@ void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t star
>  		return;
>  	}
>  
> +	if (!ext4_fc_eligible(inode->i_sb))
> +		return;
> +
>  	args.start = start;
>  	args.end = end;
>  

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
