Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611492;
	b=iB5/OZigLYM0Sk5Z9FfBBM4E0BWUG8MHoO50sTdjktKuFWxqGVMoEyhWXf0vomgVAGIU
	 W4APFSVPaI7l3s7wFwyKNBPqdSNQiI6dmiN73Ch9PBcmuqopKNGNEpX2h6i71o2SAbpMr
	 B4TvwPG6O25FNC74HjQlOHrtlLTjo+C0VQ+SYqXyBudx7z5eyRXnr5q4yTJPhcVakVoA5
	 49eEbnBGuZJULb+fJcwcYsbnDsKcpO8PGT8AkKTigyrpE0eatEb2q5ri1720mnLLqygQC
	 IZotj71m4u01hOVOGuo6U75pUYoTCwzU5aTYyu8QCh7ypeuH7H1xKDlTQjXNEFDKA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611492;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=gbMzgPzYL4vcNXD4EM9sHVgrKp2e6O9+9OKG817cLlU=;
	b=oa0VU8w9t3BluzBUYSMnsoLBZBwzjcCTC4678hJH0I8ilIElaCMgqsaoJOwcRcaOvyJg
	 o7TF4tnNLuQ5SST/o6YwlerluLeB3h6RhMVPRFZj5WmgHWWWV4T5GlHuW+LvnwVl7evBz
	 VWUInQR8bmMb/loR3Gq+OV1yKgCA2Fn53T2GX78WizQq+b231ofTbkz4++X1UfDJqnsO7
	 24fU81xXJviUpaeeZ6WNbBB3AvlfAo/EL8T4XfbU1gcSnN4v9jw1HKjugjcQpg2VT99uy
	 2wcn+BwCSjRYS9p4YWQ+OrkNHBwn5t+NOWX32+JB21wKNLgnTwjRM8wmXMTG0cGbssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=E++hIWCJ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rsyab8sf;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=E++hIWCJ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rsyab8sf;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A52606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 16:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=E++hIWCJ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rsyab8sf;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=E++hIWCJ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rsyab8sf
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0BFCA2225B;
	Fri, 18 Dec 2026 16:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797611489; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gbMzgPzYL4vcNXD4EM9sHVgrKp2e6O9+9OKG817cLlU=;
	b=E++hIWCJ1dPHiPiJ/TfFOSBJWBurUj90/RxAUuFjJwnjNRrApaYtis73ZvoF/3MJRfFC6M
	a/IcanAA6TtOSaGFTPXtTX7GMhkYv3fqso5w6FgwB+1agu/tXzPdZTHUWU3M3IETurQubc
	RI+zNia4tYme0j+yVvoY9WbDeqIrjcE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797611489;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gbMzgPzYL4vcNXD4EM9sHVgrKp2e6O9+9OKG817cLlU=;
	b=rsyab8sf3JUI00uZb4uxsmuD5ri4mSuLkzTT4HGH+k/4NB19ufYUDgZsrRukD3nqobYqBX
	iZBATcXtMz46bdAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797611489; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gbMzgPzYL4vcNXD4EM9sHVgrKp2e6O9+9OKG817cLlU=;
	b=E++hIWCJ1dPHiPiJ/TfFOSBJWBurUj90/RxAUuFjJwnjNRrApaYtis73ZvoF/3MJRfFC6M
	a/IcanAA6TtOSaGFTPXtTX7GMhkYv3fqso5w6FgwB+1agu/tXzPdZTHUWU3M3IETurQubc
	RI+zNia4tYme0j+yVvoY9WbDeqIrjcE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797611489;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gbMzgPzYL4vcNXD4EM9sHVgrKp2e6O9+9OKG817cLlU=;
	b=rsyab8sf3JUI00uZb4uxsmuD5ri4mSuLkzTT4HGH+k/4NB19ufYUDgZsrRukD3nqobYqBX
	iZBATcXtMz46bdAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C4FA2134F4;
	Fri, 18 Dec 2026 16:31:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mjXMK+BfJWsseQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:31:28 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 58A1E192410; Fri, 18 Dec 2026 17:31:24 +0100 (CET)
Date: Fri, 18 Dec 2026 17:31:24 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com
Subject: Re: [PATCH v2 1/2] jbd2: replace j_barrier mutex and j_barrier_count
 with j_blocked
Message-ID: <wzvrwfwir3xxdypyagdr3vqfrakseolbcv3pc6c4thavw6gpel@2h4k52lq23t5>
References: <20261218080001.2350423-1-sunjunchao@bytedance.com>
 <20261218080001.2350423-2-sunjunchao@bytedance.com>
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
In-Reply-To: <20261218080001.2350423-2-sunjunchao@bytedance.com>
X-Spamd-Result: default: False [-7.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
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
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com];
	RCPT_COUNT_SEVEN(0.00)[9];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,bytedance.com:email,imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -7.80
X-Spam-Flag: NO
X-Spam-Level: 

On Fri 18-12-26 16:00:00, Julian Sun wrote:
> jbd2_journal_lock_updates() currently uses two separate mechanisms:
> j_barrier_count (protected by j_state_lock) to block new handles, and
> the j_barrier mutex to serialize concurrent jbd2_journal_lock_updates()
> callers after draining running updates.
> 
> The only benefit of keeping both was batching concurrent barrier callers
> into a single handle-draining window: once the first caller drains
> running handles, a second waiting caller on j_barrier can run directly
> behind it without letting new handles in between. With a single boolean
> j_blocked, waking waiters on j_wait_transaction_locked lets new handles
> race in before the next barrier caller sets j_blocked again. Since
> jbd2_journal_lock_updates() is an infrequent slow path, losing this
> batching does not matter.
> 
> Remove j_barrier and replace j_barrier_count with a boolean j_blocked
> flag. This simplifies the barrier logic and makes it straightforward to
> add a shared trylock variant in the next patch.
> 
> Suggested-by: Jan Kara <jack@suse.cz>
> Cc: stable@vger.kernel.org
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks good to me. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

Bonus points for addressing the Sashiko note that it would be nice to have
lockdep tracking for the barrier. But I don't really insist.

								Honza

> ---
>  fs/ext4/fast_commit-test.c |  1 -
>  fs/jbd2/journal.c          |  1 -
>  fs/jbd2/transaction.c      | 31 ++++++++++++++-----------------
>  include/linux/jbd2.h       | 11 +++--------
>  4 files changed, 17 insertions(+), 27 deletions(-)
> 
> diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
> index 07cb9c043cd2..260b70ce4202 100644
> --- a/fs/ext4/fast_commit-test.c
> +++ b/fs/ext4/fast_commit-test.c
> @@ -975,7 +975,6 @@ static int fast_commit_test_init(struct kunit *test)
>  	/* Mock journal, running transaction, and handle setup */
>  	rwlock_init(&ctx->journal.j_state_lock);
>  	spin_lock_init(&ctx->journal.j_list_lock);
> -	mutex_init(&ctx->journal.j_barrier);
>  	lockdep_init_map(&ctx->journal.j_trans_commit_map, "jbd2_handle",
>  			 &fc_test_commit_key, 0);
>  	init_waitqueue_head(&ctx->journal.j_wait_transaction_locked);
> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index ee8c916cb922..9a037e9353bc 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c
> @@ -1576,7 +1576,6 @@ static journal_t *journal_init_common(struct block_device *bdev,
>  	init_waitqueue_head(&journal->j_wait_reserved);
>  	init_waitqueue_head(&journal->j_fc_wait);
>  	mutex_init(&journal->j_abort_mutex);
> -	mutex_init(&journal->j_barrier);
>  	mutex_init(&journal->j_checkpoint_mutex);
>  	spin_lock_init(&journal->j_revoke_lock);
>  	spin_lock_init(&journal->j_list_lock);
> diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
> index 85d84d909f78..d18101a3c39c 100644
> --- a/fs/jbd2/transaction.c
> +++ b/fs/jbd2/transaction.c
> @@ -375,10 +375,10 @@ static int start_this_handle(journal_t *journal, handle_t *handle,
>  	 * we allow reserved handles to proceed because otherwise commit could
>  	 * deadlock on page writeback not being able to complete.
>  	 */
> -	if (!handle->h_reserved && journal->j_barrier_count) {
> +	if (!handle->h_reserved && journal->j_blocked) {
>  		read_unlock(&journal->j_state_lock);
>  		wait_event(journal->j_wait_transaction_locked,
> -				journal->j_barrier_count == 0);
> +				!READ_ONCE(journal->j_blocked));
>  		goto repeat;
>  	}
>  
> @@ -388,7 +388,7 @@ static int start_this_handle(journal_t *journal, handle_t *handle,
>  			goto alloc_transaction;
>  		write_lock(&journal->j_state_lock);
>  		if (!journal->j_running_transaction &&
> -		    (handle->h_reserved || !journal->j_barrier_count)) {
> +		    (handle->h_reserved || !journal->j_blocked)) {
>  			jbd2_get_transaction(journal, new_transaction);
>  			new_transaction = NULL;
>  		}
> @@ -861,8 +861,15 @@ void jbd2_journal_lock_updates(journal_t *journal)
>  {
> +	might_sleep();
>  	jbd2_might_wait_for_commit(journal);
>  
>  	write_lock(&journal->j_state_lock);
> -	++journal->j_barrier_count;
> +	while (journal->j_blocked) {
> +		write_unlock(&journal->j_state_lock);
> +		wait_event(journal->j_wait_transaction_locked,
> +			   !READ_ONCE(journal->j_blocked));
> +		write_lock(&journal->j_state_lock);
> +	}
> +	WRITE_ONCE(journal->j_blocked, true);
>  
>  	/* Wait until there are no reserved handles */
>  	if (atomic_read(&journal->j_reserved_credits)) {
> @@ -876,14 +883,6 @@ void jbd2_journal_lock_updates(journal_t *journal)
>  	jbd2_journal_wait_updates(journal);
>  
>  	write_unlock(&journal->j_state_lock);
> -
> -	/*
> -	 * We have now established a barrier against other normal updates, but
> -	 * we also need to barrier against other jbd2_journal_lock_updates() calls
> -	 * to make sure that we serialise special journal-locked operations
> -	 * too.
> -	 */
> -	mutex_lock(&journal->j_barrier);
>  }
>  
>  /**
> @@ -894,13 +893,11 @@ void jbd2_journal_lock_updates(journal_t *journal)
>   *
>   * Should be called without the journal lock held.
>   */
> -void jbd2_journal_unlock_updates (journal_t *journal)
> +void jbd2_journal_unlock_updates(journal_t *journal)
>  {
> -	J_ASSERT(journal->j_barrier_count != 0);
> -
> -	mutex_unlock(&journal->j_barrier);
>  	write_lock(&journal->j_state_lock);
> -	--journal->j_barrier_count;
> +	J_ASSERT(journal->j_blocked);
> +	WRITE_ONCE(journal->j_blocked, false);
>  	write_unlock(&journal->j_state_lock);
>  	wake_up_all(&journal->j_wait_transaction_locked);
>  }
> diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
> index 94f71291ba1f..2f0865a27d6f 100644
> --- a/include/linux/jbd2.h
> +++ b/include/linux/jbd2.h
> @@ -799,17 +799,12 @@ struct journal_s
>  	rwlock_t		j_state_lock ____cacheline_aligned_in_smp;
>  
>  	/**
> -	 * @j_barrier_count:
> +	 * @j_blocked:
>  	 *
> -	 * Number of processes waiting to create a barrier lock [j_state_lock,
> +	 * Is the journal blocked by a transaction barrier? [j_state_lock,
>  	 * no lock for quick racy checks]
>  	 */
> -	int			j_barrier_count;
> -
> -	/**
> -	 * @j_barrier: The barrier lock itself.
> -	 */
> -	struct mutex		j_barrier;
> +	bool			j_blocked;
>  
>  	/**
>  	 * @j_running_transaction:
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
