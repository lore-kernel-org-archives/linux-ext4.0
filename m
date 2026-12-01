Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129554;
	b=IjxiCD3an3gu4kuJqPnDH4GsySMYZoPt/XodvujdRM79mOCZ4agl/hbv8ocd4+TNfKOD
	 bPYaobDqi70ir3cGoq+hsBdpnewmj+U1N2+sEJnJG+QV0Z0fdRR+5ZBNIuGiV8zVAZ3DH
	 iMSvukPcjp4uaLo2LG1tMb0fwyLSDyr0Cr49kEI0X4nINcml7hHsPF9PqVMm/kRzJ11/j
	 /YEAg00zHUWrTAhh9hUfz+BORA4BCorrFhWjEaH+00fL2fdWHVZCGtCZe+2/nPxbQoiMT
	 SQL86faZiE/M6H9TxmMtrLxjaFwne7PBikE/K09Oqo/qmQYGa76h+6e1v4PhksYffsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129554;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=pbGcFOD8mS5OWs1LHsyZagNPBmoPqynrzOD0niyjw8I=;
	b=MIP+70krLRtXRm7AbKNMWss+Hgm/5LJH6O0j+iSvFqFmhS+KnsNjB42oUiH7bC5ZG45D
	 Udkklms6llDClti6M/StQfk11/yZFhkQnp38STOEsqs2SW4n4uNo5IKI3+HaJ/rGTVQXV
	 CUMmR6asAsRnJSAJ2DTS4TY4ogZ221V9p9LV5Y4ZSZ2BpvoYx/pemmMfJ0KTs/pl3R2Y/
	 /EkmpKD+q76LVDqtcmDre8wY2EFdofKVAwKPTxVEPCv6r6WYWJn3lYrHN3ooJTILyMPgr
	 Zkq76lLC/aCRfI5R8hDpc4mNlhK7jSUr+kfi3DmAtepFLCV5Nr0+EC9/eYReijbT39g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Nr5ts6wM;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pR0TQ1rZ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Nr5ts6wM;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pR0TQ1rZ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F92E606A32A;
	Tue,  1 Dec 2026 12:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F92E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Nr5ts6wM;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pR0TQ1rZ;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Nr5ts6wM;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pR0TQ1rZ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 37BB0222F0;
	Tue,  1 Dec 2026 12:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796129552; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pbGcFOD8mS5OWs1LHsyZagNPBmoPqynrzOD0niyjw8I=;
	b=Nr5ts6wMxTIlBwvDBWtIcR8RSA4U+YvAKaQYFnXpIwmE1NDdImgN8TfogK3cFFgHvB9V9g
	hAyDVl9Vt2R1OgW2cYJ5zPB4EIdqvaGLKW7wo4owK2F+8NARSMlftkkfVyK5B4FsdtjgAR
	4suz7GXfmfeZ2ixRtjcV/c975foew0Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796129552;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pbGcFOD8mS5OWs1LHsyZagNPBmoPqynrzOD0niyjw8I=;
	b=pR0TQ1rZ1bnTxRywSDXS0HN9PvhuXKtGBi3E08eVh05bs5WKY24u/IDBqGxKrJHmF2so7+
	X+0JxPoziqz0umCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796129552; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pbGcFOD8mS5OWs1LHsyZagNPBmoPqynrzOD0niyjw8I=;
	b=Nr5ts6wMxTIlBwvDBWtIcR8RSA4U+YvAKaQYFnXpIwmE1NDdImgN8TfogK3cFFgHvB9V9g
	hAyDVl9Vt2R1OgW2cYJ5zPB4EIdqvaGLKW7wo4owK2F+8NARSMlftkkfVyK5B4FsdtjgAR
	4suz7GXfmfeZ2ixRtjcV/c975foew0Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796129552;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pbGcFOD8mS5OWs1LHsyZagNPBmoPqynrzOD0niyjw8I=;
	b=pR0TQ1rZ1bnTxRywSDXS0HN9PvhuXKtGBi3E08eVh05bs5WKY24u/IDBqGxKrJHmF2so7+
	X+0JxPoziqz0umCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DD5D51352B;
	Tue,  1 Dec 2026 12:52:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +CGFIw/DDmuMZwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 12:52:31 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 434E551504; Tue, 01 Dec 2026 13:52:27 +0100 (CET)
Date: Tue, 1 Dec 2026 13:52:27 +0100
From: Jan Kara <jack@suse.cz>
To: Xing Ma <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Harshad Shirwadkar <harshadshirwadkar@gmail.com>, 
	Xin Yin <yinxin.x@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] ext4: keep tracking newer transactions while
 older tid is fc-ineligible
Message-ID: <j6gsnmmoq5nr34f5r4ruzboaoqceig3b574m3ai7rqxeyxontp@jrkgp6w235m6>
References: <20261201013742.1562967-1-maxing.lan@bytedance.com>
 <20261201013742.1562967-4-maxing.lan@bytedance.com>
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
In-Reply-To: <20261201013742.1562967-4-maxing.lan@bytedance.com>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCPT_COUNT_TWELVE(0.00)[12];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,suse.cz,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,bytedance.com];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,bytedance.com:email,suse.com:email]
X-Spam-Score: -11.30

On Tue 01-12-26 01:37:45, Xing Ma wrote:
> While an ineligible transaction T (with s_fc_ineligible_tid == T) is
> performing a full JBD2 commit, EXT4_MF_FC_INELIGIBLE remains set until
> ext4_fc_cleanup(journal, full=1, T) runs at the end of that commit.
> Meanwhile, JBD2 already allows new handles to run in transaction T + 1.
> 
> Because ext4_fc_track_{inode,range,create,link,unlink}() and
> ext4_rename() check only EXT4_MF_FC_INELIGIBLE without comparing
> handle->h_transaction->t_tid against s_fc_ineligible_tid, updates in
> T + 1 silently skip fast commit tracking.  Once T's full commit finishes
> and clears EXT4_MF_FC_INELIGIBLE, a subsequent fsync() in T + 1 proceeds
> with a fast commit that omits some or all of T + 1's updates:
> 
>   - If both range and inode tracking were skipped, fsync() writes an
>     empty fast commit and silently loses operations such as truncate.
>   - If range tracking was skipped before cleanup cleared the flag and
>     inode tracking ran afterward, fast commit replays the shrunk inode
>     without DEL_RANGE, leaving stale extents beyond EOF ("end of extent
>     exceeds allowed value" in e2fsck).
> 
> In addition, ext4_fc_cleanup() cleared EXT4_MF_FC_INELIGIBLE even when
> full == 0, which allows jbd2_fc_end_commit_fallback() to clear the flag
> before the fallback full commit has even started.
> 
> Introduce ext4_fc_handle_eligible() and use it in all fast commit
> tracking entry points (including ext4_rename()).  On the slow path when
> EXT4_MF_FC_INELIGIBLE is set, re-check under s_fc_lock (serializing
> with ext4_fc_mark_ineligible() and ext4_fc_cleanup() so a cleared
> s_fc_ineligible_tid == 0 is never passed to tid_gt()) and continue
> tracking handles whose TID is newer than s_fc_ineligible_tid.  Also
> inline ext4_fc_eligible() into ext4_fc_eligible_test() to avoid an
> unused-function warning when CONFIG_EXT4_KUNIT_TESTS=n, and only clear
> EXT4_MF_FC_INELIGIBLE in ext4_fc_cleanup() when full is set.
> 
> Fixes: e85c81ba8859 ("ext4: fast commit may not fallback for ineligible commit")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xing Ma <maxing.lan@bytedance.com>

I agree with the sentiment of the fix but I think it would be cleaner if
the ineligibility tracking moved to jbd2. As you correctly observed,
ineligibility is a property of a transaction so why not just store it there
like t_fc_ineligible? jbd2_mark_fc_ineligible(journal) would set it for the
running transaction, we never clear it from the transaction (which
simplifies matters a lot, in particular jbd2_handle_fc_eligible() can do
just a lockless check).

Also I see any case where jbd2_handle_fc_eligible() would be needed without
a handle so you can drop that checking as well.

								Honza

> ---
>  fs/ext4/ext4.h        |  1 +
>  fs/ext4/fast_commit.c | 47 ++++++++++++++++++++++++++++++++++---------
>  fs/ext4/namei.c       |  4 +---
>  3 files changed, 39 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index fb595277f2c1c..f7ecd7925e8e3 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h
> @@ -3144,6 +3144,7 @@ void ext4_fc_init(struct super_block *sb, journal_t *journal);
>  void ext4_fc_init_inode(struct inode *inode);
>  void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t start,
>  			 ext4_lblk_t end);
> +bool ext4_fc_handle_eligible(struct super_block *sb, handle_t *handle);
>  void __ext4_fc_track_unlink(handle_t *handle, struct inode *inode,
>  	struct dentry *dentry);
>  void __ext4_fc_track_link(handle_t *handle, struct inode *inode,
> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index f02dca2c9a3a1..6af6c1d37e4b4 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c
> @@ -229,10 +229,36 @@ static bool ext4_fc_disabled(struct super_block *sb)
>  		(EXT4_SB(sb)->s_mount_state & EXT4_FC_REPLAY));
>  }
>  
> -static bool ext4_fc_eligible(struct super_block *sb)
> +bool ext4_fc_handle_eligible(struct super_block *sb, handle_t *handle)
>  {
> -	return !ext4_fc_disabled(sb) &&
> -		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
> +	struct ext4_sb_info *sbi = EXT4_SB(sb);
> +	bool eligible;
> +	int alloc_ctx;
> +
> +	if (ext4_fc_disabled(sb))
> +		return false;
> +	if (!ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE))
> +		return true;
> +	if (!handle || !handle->h_transaction)
> +		return false;
> +
> +	/*
> +	 * EXT4_MF_FC_INELIGIBLE may still be set for an older committing
> +	 * transaction while new handles are already modifying the next running
> +	 * transaction. Re-check under s_fc_lock (which serializes both
> +	 * ext4_fc_mark_ineligible() and ext4_fc_cleanup()) so we never compare
> +	 * against a cleared s_fc_ineligible_tid == 0, and continue tracking
> +	 * handles whose TID is newer than s_fc_ineligible_tid.
> +	 */
> +	alloc_ctx = ext4_fc_lock(sb);
> +	if (!ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE))
> +		eligible = true;
> +	else
> +		eligible = tid_gt(handle->h_transaction->t_tid,
> +				  sbi->s_fc_ineligible_tid);
> +	ext4_fc_unlock(sb, alloc_ctx);
> +
> +	return eligible;
>  }
>  
>  /*
> @@ -522,7 +548,7 @@ void ext4_fc_track_unlink(handle_t *handle, struct dentry *dentry)
>  {
>  	struct inode *inode = d_inode(dentry);
>  
> -	if (ext4_fc_eligible(inode->i_sb))
> +	if (ext4_fc_handle_eligible(inode->i_sb, handle))
>  		__ext4_fc_track_unlink(handle, inode, dentry);
>  }
>  
> @@ -543,7 +569,7 @@ void __ext4_fc_track_link(handle_t *handle,
>  void ext4_fc_track_link(handle_t *handle, struct inode *inode,
>  			struct dentry *dentry)
>  {
> -	if (ext4_fc_eligible(inode->i_sb))
> +	if (ext4_fc_handle_eligible(inode->i_sb, handle))
>  		__ext4_fc_track_link(handle, inode, dentry);
>  }
>  
> @@ -565,7 +591,7 @@ void ext4_fc_track_create(handle_t *handle, struct dentry *dentry)
>  {
>  	struct inode *inode = d_inode(dentry);
>  
> -	if (ext4_fc_eligible(inode->i_sb))
> +	if (ext4_fc_handle_eligible(inode->i_sb, handle))
>  		__ext4_fc_track_create(handle, inode, dentry);
>  }
>  
> @@ -594,7 +620,7 @@ void ext4_fc_track_inode(handle_t *handle, struct inode *inode)
>  		return;
>  	}
>  
> -	if (!ext4_fc_eligible(inode->i_sb))
> +	if (!ext4_fc_handle_eligible(inode->i_sb, handle))
>  		return;
>  
>  	/*
> @@ -654,7 +680,7 @@ void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t star
>  	if (S_ISDIR(inode->i_mode))
>  		return;
>  
> -	if (!ext4_fc_eligible(inode->i_sb))
> +	if (!ext4_fc_handle_eligible(inode->i_sb, handle))
>  		return;
>  
>  	if (ext4_has_inline_data(inode)) {
> @@ -1785,7 +1811,7 @@ static void ext4_fc_cleanup(journal_t *journal, int full, tid_t tid)
>  	list_splice_init(&sbi->s_fc_q[FC_Q_STAGING],
>  				&sbi->s_fc_q[FC_Q_MAIN]);
>  
> -	if (tid_geq(tid, sbi->s_fc_ineligible_tid)) {
> +	if (full && tid_geq(tid, sbi->s_fc_ineligible_tid)) {
>  		sbi->s_fc_ineligible_tid = 0;
>  		ext4_clear_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
>  	}
> @@ -2860,7 +2886,8 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_disabled_test);
>  
>  bool ext4_fc_eligible_test(struct super_block *sb)
>  {
> -	return ext4_fc_eligible(sb);
> +	return !ext4_fc_disabled(sb) &&
> +		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
>  }
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fc_eligible_test);
>  
> diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
> index b2753daad49f4..85942dde3421a 100644
> --- a/fs/ext4/namei.c
> +++ b/fs/ext4/namei.c
> @@ -3865,9 +3865,7 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
>  
>  		if (new.inode)
>  			ext4_fc_track_unlink(handle, new.dentry);
> -		if (test_opt2(sb, JOURNAL_FAST_COMMIT) &&
> -		    !(EXT4_SB(sb)->s_mount_state & EXT4_FC_REPLAY) &&
> -		    !(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE))) {
> +		if (ext4_fc_handle_eligible(sb, handle)) {
>  			__ext4_fc_track_link(handle, old.inode, new.dentry);
>  			__ext4_fc_track_unlink(handle, old.inode, old.dentry);
>  			if (whiteout)
> -- 
> 2.39.5
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
