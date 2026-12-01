Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128401;
	b=euKp9BJl5kq1XBIfPcVj7GEDL61bXB8G0QCpGjjGbTkcdkQ9glflw1NVq8b1WS97famL
	 ByEscOFQbq8oLSCZtRJcZiDlYLIondKEmBzUN6Z/Pv8K7zAro5A15cSAeRN1ou+2lQoki
	 gtfGziu6jDu+aRHu/KqhsDin/z8u0z02yQ4vHrFpkyt1lGosRI+lWtt28MdqGiaBxuztU
	 xTkt79LODiJK4KUPmatDByqJcFdSCNXRZ1m0BZvvVzMKueDkJ7YNIowfKNV2CZpxCvX0E
	 YLIXfvVvzufbDN8AX/TnxX36bsp1buvxrv17n3I28TPTCFXRWKFqV+DL2JNIu9LFOHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128401;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=NwCq9s/Z/SNYeIrGp9QKwgM2ZZOZcvNmDL9Mf70Vtog=;
	b=S5kcoj0aQl1nu8RxpzWcyPR9TfYoyoYaK6BuMskh5ipIDXaB8JVlTAc7RonePIuglzxY
	 e7PPmoVJVY53LIoQd6KIs+97npZosfbQaEEAQnN38DUcqtOQF/WCMh17LLkWmQ8mb/oUG
	 wkN8FI+7gT1y0lfWBTpuJ0uyzjs6O1VN3eSGMaar2tZ89lgehW2BBr6G0NDijqQeIOZW8
	 vK6yS9XFy2yP/5YHTetNmlZElWRgURYX5e822h6AJBg9SEaPLf+2mPYNUxwcHppOqqYeM
	 AgbHGtUxqGHPjLBdXXtvzpV7IYMXD81JqGti/ynqF6VDA27LfwE1SI/lUxW8uB/B/Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zSqUiTec;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vtBDxKTm;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vYFx4pfH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gRgkbMSH;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D889606A31A;
	Tue,  1 Dec 2026 12:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D889606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zSqUiTec;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vtBDxKTm;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vYFx4pfH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gRgkbMSH
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 48EA622303;
	Tue,  1 Dec 2026 12:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796128398; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NwCq9s/Z/SNYeIrGp9QKwgM2ZZOZcvNmDL9Mf70Vtog=;
	b=zSqUiTectVREwXLLpNOBUhDoSy9IuZ4Py0pkO7h7bfozj7LsloSh8kv6U2I+Dqra7sJiuF
	d1bldmTVJOcOo/xHmAHXMnCeJoCWjslcH/oJMdLcRI8x9eKxR7XcNpO1Ho6tJBt0vSRc39
	0j4ze3Js9Y0icmvwXxTQulyAl4mZVsM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796128398;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NwCq9s/Z/SNYeIrGp9QKwgM2ZZOZcvNmDL9Mf70Vtog=;
	b=vtBDxKTmJSRLk56D4w3SGhWA0o4yKKa2yOqRwivFt2KcgrNsyDwJvZXCVqaA41RySF51QZ
	JfR6vsGshXzNx2DQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=vYFx4pfH;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=gRgkbMSH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796128397; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NwCq9s/Z/SNYeIrGp9QKwgM2ZZOZcvNmDL9Mf70Vtog=;
	b=vYFx4pfHGN5ogVbDFA90He0gP9vW4cbRd/eSJxMGECC4LLFxPjPY2xijDR09KpIazNa/SI
	rB6zVa5pEzdWbhm6FMUlmOV92Dt+dI14yh8KcfgsSqCvD6zUCtrhz2yFq8LHIjP8Vgo+Jq
	EWhwdUvzpGMj1q0uM8S2xSmY6hsHlF4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796128397;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NwCq9s/Z/SNYeIrGp9QKwgM2ZZOZcvNmDL9Mf70Vtog=;
	b=gRgkbMSHzqWYgQ0eETQJgcz+SJtW+/jxyCR/O9LaGsEZd8jEwiJ+7oQBXcaOBCTJlBUSQE
	9KEZuASAJ7E2jECw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1C1E7134E9;
	Tue,  1 Dec 2026 12:33:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id leTfOYy+DmvnUgAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 12:33:17 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9CDCB514F8; Tue, 01 Dec 2026 13:33:16 +0100 (CET)
Date: Tue, 1 Dec 2026 13:33:16 +0100
From: Jan Kara <jack@suse.cz>
To: Xing Ma <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Harshad Shirwadkar <harshadshirwadkar@gmail.com>, 
	Xin Yin <yinxin.x@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/3] ext4: do not skip fast commit for updates queued
 during ongoing commit
Message-ID: <ifatcce7huzlrw7w7vh4vzsoerk62goslngtec6gylumil7pex@wxi7e6mt6db2>
References: <20261201013742.1562967-1-maxing.lan@bytedance.com>
 <20261201013742.1562967-3-maxing.lan@bytedance.com>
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
In-Reply-To: <20261201013742.1562967-3-maxing.lan@bytedance.com>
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
	RCVD_TLS_LAST(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,suse.cz,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,bytedance.com];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim,bytedance.com:email,suse.com:email]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 48EA622303

On Tue 01-12-26 01:37:44, Xing Ma wrote:
> When ext4_fc_commit() waits on an already-ongoing fast commit (T1) and
> jbd2_fc_begin_commit() returns -EALREADY, it currently skips restarting
> whenever sbi->s_fc_subtid has incremented past the value read at entry.
> 
> However, once T1 sets JBD2_FAST_COMMIT_ONGOING, any concurrent update
> made by another thread (T2) is placed on FC_Q_STAGING or marked
> EXT4_STATE_FC_REQUEUE and will NOT be written by T1.  When T2 then
> calls fsync() while T1 is still running:
> 
>   1. T2 reads s_fc_subtid == N and waits in jbd2_fc_begin_commit().
>   2. T1 finishes committing its own earlier snapshot, increments
>      s_fc_subtid to N + 1, moves T2's updates from FC_Q_STAGING to
>      FC_Q_MAIN in ext4_fc_cleanup(), and wakes T2.
>   3. T2 sees s_fc_subtid (N + 1) > subtid (N), skips committing
>      (EXT4_FC_STATUS_SKIPPED), and returns 0 from fsync().
> 
> T2's fsync() thus returns success even though its updates are still
> uncommitted in memory, causing silent data loss or stale file size
> after a crash.  This is readily reproduced by concurrent fsx writers
> in xfstests generic/455 with -O fast_commit.
> 
> Sample s_fc_subtid and JBD2_FAST_COMMIT_ONGOING under j_state_lock at
> entry to ext4_fc_commit().  If a fast commit is already ongoing,
> require target_subtid = s_fc_subtid + 2 (a subsequent fast commit
> started after the ongoing one finishes) or a full commit of commit_tid
> before skipping.  Increment s_fc_subtid in ext4_fc_cleanup() under the
> same write_lock(&journal->j_state_lock) that clears
> JBD2_FAST_COMMIT_ONGOING so readers never observe the incremented
> subtid while the old ongoing flag is still set.
> 
> Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xing Ma <maxing.lan@bytedance.com>

Thanks for the fix. It is correct but I consider it too ugly. I'd rather
move the fastcommit tid tracking into jbd2 (stored in struct journal) and
have there something like j_fc_running_tid and j_fc_committed_tid.
j_fc_running_tid is incremented as soon as any of the JBD2_*_COMMIT_ONGOING
flags are set (and so we start queueing into the staging list),
j_fc_committed_tid is incremented once we are clearing these flags. And
ext4_fc_commit() can just sample j_fc_running_tid on entry, pass it to
jbd2_fc_begin_commit() which can now return -EALREADY only if proper fast
commit transaction is committed (i.e., we get rid of the ugly looping in
ext4_fc_commit() as well.

								Honza

> ---
>  fs/ext4/ext4.h        |  1 +
>  fs/ext4/fast_commit.c | 28 +++++++++++++++++++++++-----
>  2 files changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index dc2c181337a16..fb595277f2c1c 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h
> @@ -1860,6 +1860,7 @@ struct ext4_sb_info {
>  
>  	/* Ext4 fast commit sub transaction ID */
>  	atomic_t s_fc_subtid;
> +	bool s_fc_commit_succeeded;
>  
>  	/*
>  	 * After commit starts, the main queue gets locked, and the further
> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index ecc5fee9f6b54..f02dca2c9a3a1 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c
> @@ -1597,7 +1597,7 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
>  	struct super_block *sb = journal->j_private;
>  	struct ext4_sb_info *sbi = EXT4_SB(sb);
>  	int nblks = 0, ret, bsize = journal->j_blocksize;
> -	int subtid = atomic_read(&sbi->s_fc_subtid);
> +	int target_subtid;
>  	int status = EXT4_FC_STATUS_OK, fc_bufs_before = 0;
>  	ktime_t start_time, commit_time;
>  	int old_ioprio, journal_ioprio;
> @@ -1610,11 +1610,24 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
>  	start_time = ktime_get();
>  	old_ioprio = get_current_ioprio();
>  
> +	/*
> +	 * If a fast commit is already ongoing when we enter ext4_fc_commit(),
> +	 * updates made by this caller may have been queued on FC_Q_STAGING or
> +	 * marked EXT4_STATE_FC_REQUEUE and will not be included in that
> +	 * ongoing fast commit. Require a subsequent fast commit (or a full
> +	 * commit of commit_tid) before skipping.
> +	 */
> +	read_lock(&journal->j_state_lock);
> +	target_subtid = atomic_read(&sbi->s_fc_subtid) + 1;
> +	if (journal->j_flags & JBD2_FAST_COMMIT_ONGOING)
> +		target_subtid++;
> +	read_unlock(&journal->j_state_lock);
> +
>  restart_fc:
>  	ret = jbd2_fc_begin_commit(journal, commit_tid);
>  	if (ret == -EALREADY) {
>  		/* There was an ongoing commit, check if we need to restart */
> -		if (atomic_read(&sbi->s_fc_subtid) <= subtid &&
> +		if ((int)(atomic_read(&sbi->s_fc_subtid) - target_subtid) < 0 &&
>  		    tid_gt(commit_tid, journal->j_commit_sequence))
>  			goto restart_fc;
>  		ext4_fc_update_stats(sb, EXT4_FC_STATUS_SKIPPED, 0, 0,
> @@ -1663,7 +1676,7 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
>  		status = EXT4_FC_STATUS_FAILED;
>  		goto fallback;
>  	}
> -	atomic_inc(&sbi->s_fc_subtid);
> +	sbi->s_fc_commit_succeeded = true;
>  	ret = jbd2_fc_end_commit(journal);
>  	set_task_ioprio(current, old_ioprio);
>  	/*
> @@ -1786,10 +1799,15 @@ static void ext4_fc_cleanup(journal_t *journal, int full, tid_t tid)
>  	 * FC_Q_STAGING after the splice above has already drained it.
>  	 */
>  	write_lock(&journal->j_state_lock);
> -	if (full)
> +	if (full) {
>  		journal->j_flags &= ~JBD2_FULL_COMMIT_ONGOING;
> -	else
> +	} else {
> +		if (sbi->s_fc_commit_succeeded) {
> +			sbi->s_fc_commit_succeeded = false;
> +			atomic_inc(&sbi->s_fc_subtid);
> +		}
>  		journal->j_flags &= ~JBD2_FAST_COMMIT_ONGOING;
> +	}
>  	write_unlock(&journal->j_state_lock);
>  
>  	ext4_fc_unlock(sb, alloc_ctx);
> -- 
> 2.39.5
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
