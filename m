Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126487;
	b=OboW8R1/tEUxpK7j8Z59qkWz4+KJ5EbiQoquO4SsnIZYLF0jAPPsMg3ZBM263mtmqAaR
	 yoCmIkQ7c1e5RcDWrfgqD4ObzaDvTS1+fHV8KdCTajxWz0M1lWG3p9bTF+ZqIvtF/BiK1
	 FbBno09gHb8j/ZY7QMoVY8/8Dj+ATxzaVx+mLEYx4ShSAzz7Hjma8p/64+MUB16jABjM3
	 4gIggkNqRAo7R/nxGn7oS3G/JFKXSb4yFBT5eouiWtnACLS7MXowSnRv0linw44qITFqw
	 cG4WET9px9K+sUTuIgyvb36Jz1anbpOGJYb6EyhcSOR+FygL3BpVpVCfGEKCaqYZONg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126487;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=Mgepj8NfUBSLQOlkVfv6kvAFA/eqDYzDChF6h4h9B0s=;
	b=tBpXV4XiRG3LFp+jxoDLsrtDZFD+bUenSYOgGjyQLC0gFyaugcTXFZye2I4BzQ7ukA8g
	 dmtIkabsnkq+xrkN0dDyhI35Rh25Y6DRz0Sq3UNvEAgYHom53SNX7pdDjwGlRdNjJ6/GV
	 ba3aN8ttFVBcAan02CV/jjZWpusJLs7DGFq9l/zKGJq4bHUw4qEJj1EoJ/dUwzUjspfSJ
	 8j+TJqWAU9CT0Ja1vPBFaJGa2j3+Uy7uCPFdt40mN/gZu1rl43eR5xy/byKdXtXQf9p7w
	 qUch11TyOI+AnEWvBrFVSlvBQpAgptxe8nudyHk86o1rRu5xWZt7otsl2w5gSU4Jjrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Mxche0oA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KJMorXig;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=c+XPigse;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eshqn7UQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761DF606A327;
	Tue,  1 Dec 2026 12:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761DF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Mxche0oA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KJMorXig;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=c+XPigse;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eshqn7UQ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B19D0222A0;
	Tue,  1 Dec 2026 12:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796126484; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mgepj8NfUBSLQOlkVfv6kvAFA/eqDYzDChF6h4h9B0s=;
	b=Mxche0oABRvdvFFUmcRzC8hqnq4/Btf62DeWOunsl6xXQjgZWsxpFL1mGOyVS2u2FqoIYE
	5o040SuEGlrJBKjLrA9pdj0g+fd60Nl8gZrFuemb9v2SsOx0eCcDWGgscgAMgRizbcHwhH
	2XlScW8cdrx5LsYr5qWhXg/3zkLcewY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796126484;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mgepj8NfUBSLQOlkVfv6kvAFA/eqDYzDChF6h4h9B0s=;
	b=KJMorXigYdbQGmmyu3/Wevr9+RXPb59jd7NwyLr9yIe/0uai2F5hY2WLRKIRH87xO1dEc3
	FVymwuIW6yfiwOCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796126482; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mgepj8NfUBSLQOlkVfv6kvAFA/eqDYzDChF6h4h9B0s=;
	b=c+XPigseo9jB466jLqcvUUxUp5AfR22lJzDulnIEJ/X7YsJrz2x8Y8eK2GROZP/cgLR2hW
	bAAQZfqjI3jmR43DvP+Lu9GL0tc6JE2J6RhZQ0GLhUb6/vCOct+wgCiUUL6oN9XrAeGgr5
	8Ai2YEMlZagcsaileVsvT9as7rG5+G8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796126482;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mgepj8NfUBSLQOlkVfv6kvAFA/eqDYzDChF6h4h9B0s=;
	b=eshqn7UQmoMKYBXIeQFdf/z5++SURrwK5NDtB5FLSMYifVdZPEqCrfoMekzYLJrFBh5E0y
	YMhAvi9BVXt+zRAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8B050134E9;
	Tue,  1 Dec 2026 12:01:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id v59CGxK3Dms7MQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 12:01:22 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 1C38A514E4; Tue, 01 Dec 2026 13:01:22 +0100 (CET)
Date: Tue, 1 Dec 2026 13:01:22 +0100
From: Jan Kara <jack@suse.cz>
To: Xing Ma <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Harshad Shirwadkar <harshadshirwadkar@gmail.com>, 
	Xin Yin <yinxin.x@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] jbd2, ext4: clear commit ongoing flags under
 s_fc_lock in ext4_fc_cleanup()
Message-ID: <zi42hjqbruws5wie4u2zcpky37u2raksfksci4nv2euuqfod7i@4vgj6k3jkkhj>
References: <20261201013742.1562967-1-maxing.lan@bytedance.com>
 <20261201013742.1562967-2-maxing.lan@bytedance.com>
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
In-Reply-To: <20261201013742.1562967-2-maxing.lan@bytedance.com>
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
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,suse.cz,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,bytedance.com];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.cz:email,imap1.dmz-prg2.suse.org:helo,bytedance.com:email]
X-Spam-Score: -11.30
X-Spam-Level: 
X-Spam-Flag: NO

On Tue 01-12-26 01:37:43, Xing Ma wrote:
> In both __jbd2_fc_end_commit() and jbd2_journal_commit_transaction(),
> j_fc_cleanup_callback (ext4_fc_cleanup()) splices FC_Q_STAGING into
> FC_Q_MAIN and releases s_fc_lock BEFORE JBD2_FAST_COMMIT_ONGOING /
> JBD2_FULL_COMMIT_ONGOING is cleared under j_state_lock.
> 
> If a concurrent writer calls ext4_fc_track_template() or
> __track_dentry_update() in that window, it still observes the ONGOING
> flag set and inserts its inode or dentry update onto FC_Q_STAGING after
> ext4_fc_cleanup() has already drained it.  That update then stays
> stranded on FC_Q_STAGING across the next fast commit, silently losing
> fsync()'d changes after a crash.
> 
> Clear JBD2_FULL_COMMIT_ONGOING / JBD2_FAST_COMMIT_ONGOING under
> journal->j_state_lock inside ext4_fc_cleanup() while still holding
> s_fc_lock (the lock order s_fc_lock -> j_state_lock is safe because
> s_fc_lock is a mutex and j_state_lock is an rwlock).  In
> __jbd2_fc_end_commit(), set JBD2_FULL_COMMIT_ONGOING before invoking
> j_fc_cleanup_callback() on fallback so writers keep routing to
> FC_Q_STAGING without a gap.  In jbd2_journal_commit_transaction(),
> finish dropping commit_transaction before calling
> j_fc_cleanup_callback() and leave flag clearing to the callback when
> registered.  Also read j_flags under j_state_lock in
> ext4_fc_track_template() and __track_dentry_update() so queue selection
> synchronizes with the flag update.
> 
> Fixes: bdc8a53a6f2f ("ext4: fast commit may miss file actions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xing Ma <maxing.lan@bytedance.com>

The fix looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

Just two nits below:

> +static bool ext4_fc_commit_ongoing(journal_t *journal)
> +{
> +	bool ongoing;
> +
> +	read_lock(&journal->j_state_lock);
> +	ongoing = journal->j_flags &
> +		(JBD2_FULL_COMMIT_ONGOING | JBD2_FAST_COMMIT_ONGOING);
> +	read_unlock(&journal->j_state_lock);
> +	return ongoing;
> +}

This should be jbd2 helper rather than ext4 since the flags belong to the
journal.

> @@ -1770,6 +1779,19 @@ static void ext4_fc_cleanup(journal_t *journal, int full, tid_t tid)
>  
>  	if (full)
>  		sbi->s_fc_bytes = 0;
> +
> +	/*
> +	 * Clear the ongoing commit flag while still holding s_fc_lock so no
> +	 * concurrent tracking call can observe the flag set and land on
> +	 * FC_Q_STAGING after the splice above has already drained it.
> +	 */
> +	write_lock(&journal->j_state_lock);
> +	if (full)
> +		journal->j_flags &= ~JBD2_FULL_COMMIT_ONGOING;
> +	else
> +		journal->j_flags &= ~JBD2_FAST_COMMIT_ONGOING;
> +	write_unlock(&journal->j_state_lock);

And this belongs into some jdb2 helper as well to maintain proper layering.
Ext4 should not directly modify jbd2 flags...

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
