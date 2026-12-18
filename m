Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611504;
	b=WuM3D6GiznNZxpLK/2RQJVYcZp1DQbm0JkEGpJIbQ6Pd6Vwuz+0YvJ7wkqnf6chrqoXG
	 ohGandAuOsx7lowq3Qon/zpgoFdmB50wAWclZOY0brwu0yNys7Jrxr9VtQcfURcri5jgl
	 QvB29Y5jezOLNs8N8Y+76bVIzPEzvWPIY4G3+jBnrF+sDv6UHc/R4lhu05ljtCWah5ueK
	 n9NdXakMqwQSiQas6DdGgymvDg+YNSJG5HokNbYxuLR/qzUtJPS58u3wgYxey3/v6p2Jd
	 +1E2sONU7jYeC6qZWYlestZEEz+tqc5oBQJueVhnnMWD+QnqDlz9IVjNnMUAHyYaBiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611504;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=AIEULCM0bxF1u7ATtrLdA7KL9gH9SyOqsHyd66QgFx4=;
	b=5bCLbwyaHlsMo6lJQRfZxhV0mVOwHlPEHC78aEYZZ33F8BkE46pSRIQCLTHU5dw1qIUG
	 XfDBpRSP88upu5Atdad34p7xfdbpCYXi72dxY/F5gIyzTuxKs48HPNnpYS/7ZQGzgn0M/
	 v4jgSzYl+hbwXGOJYN7seOlEdzjl9ETbrkeKlgpmoQC0jFR7qggj6mOf2YHxwUmbhSvfR
	 PQzzRk0YJk8/LZR2BLmg3KhJ2mFHuSYAqLJOng6XsK7uquCA7gqjSck4lOWBzSSEAFtz3
	 Ntg3UNyuhfwzU3cTs9j6T62rNgZ6ejWYAQ4jnCDQg+HBFfiNGESPOSNkcMTXuNXaUBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PdBW+ofh;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/2ofkJxk";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=RXrFfsk8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Fvpq+OXy;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DA9606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 16:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DA9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PdBW+ofh;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/2ofkJxk;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=RXrFfsk8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Fvpq+OXy
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 602D8222A8;
	Fri, 18 Dec 2026 16:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797611501; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AIEULCM0bxF1u7ATtrLdA7KL9gH9SyOqsHyd66QgFx4=;
	b=PdBW+ofh8ksyD0+51jtovXx/MVptQywIJRuwtTGvbazUjRWn0Ha7iJ2tjvMuGttuWI6EsR
	d4gCbM0eCGN9fOGF30bAgGo2aRta+VdS7rneeQ3d6vCCaGK/QWKHhB2TJc/1fNQk+KOUlx
	QLPJ+Mf5Oqn+rHhduUFuC2nx3H2IXBU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797611501;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AIEULCM0bxF1u7ATtrLdA7KL9gH9SyOqsHyd66QgFx4=;
	b=/2ofkJxk+X/PJqYlIAjssJG6QgHO2dVYfuJ4VnlbLrrxGuvNe8GnD8ZD9YbmDbQqvIFVN5
	w+JUCR/Cwg3N5EAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797611500; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AIEULCM0bxF1u7ATtrLdA7KL9gH9SyOqsHyd66QgFx4=;
	b=RXrFfsk85Ck7x6PQBurZqcD/8VPN0yJXIWuwU8ocAGAR6jSuFgLFnD+Pefdil2Zxe36wEG
	ooIzateeSccB+/Iss4nF1u4rHkplRIIF4btBvAW1h8N/3dbtFyZO6N53k+Sosyin6pmq7Z
	IlLfZFjzz0MNZQYU89ezypLVGze+5og=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797611500;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AIEULCM0bxF1u7ATtrLdA7KL9gH9SyOqsHyd66QgFx4=;
	b=Fvpq+OXykiFMi5BFRp6c95gCH2WwyX5x9clD6PNnMoApk4tffXFpidJAmpzOpP1wITHlnl
	Qy1P6bjnRXay/OCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DD00A134F4;
	Fri, 18 Dec 2026 16:31:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id QQhhM+tfJWtAeQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:31:39 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 8BFB3192412; Fri, 18 Dec 2026 17:31:35 +0100 (CET)
Date: Fri, 18 Dec 2026 17:31:35 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com
Subject: Re: [PATCH v2 2/2] ext4, jbd2: avoid fast commit deadlock with
 jbd2_journal_lock_updates()
Message-ID: <d6jxmu4e7s22zfgmxupibq2lz4rloxufs2s47c7q7x5zq2u2vj@pw7sn4vsfmxz>
References: <20261218080001.2350423-1-sunjunchao@bytedance.com>
 <20261218080001.2350423-3-sunjunchao@bytedance.com>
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
In-Reply-To: <20261218080001.2350423-3-sunjunchao@bytedance.com>
X-Spamd-Result: default: False [-7.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_SEVEN(0.00)[9];
	FROM_EQ_ENVFROM(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com];
	TAGGED_RCPT(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,bytedance.com:email,imap1.dmz-prg2.suse.org:helo,suse.cz:email]
X-Spam-Score: -7.80
X-Spam-Flag: NO
X-Spam-Level: 

On Fri 18-12-26 16:00:01, Julian Sun wrote:
> On an ext4 filesystem with fast_commit enabled, running fast commit (e.g.
> fsync() or O_SYNC fallocate()) together with operations that flush the
> journal under jbd2_journal_lock_updates() (e.g. EXT4_IOC_GROUP_EXTEND,
> EXT4_IOC_RESIZE_FS, ext4_freeze(), remount, or EXT4_IOC_CHECKPOINT) can
> hang the filesystem permanently.
> 
> This happens because of a three-way deadlock between
> JBD2_FAST_COMMIT_ONGOING (FC_ONGOING below), journal->j_blocked, and
> kjournald2:
> 
>   Task A (fast commit)     Task B (resize/flush)    kjournald2
>   ====================     =====================    ==========
>   jbd2_fc_begin_commit()
>     set FC_ONGOING
>   ext4_fc_flush_data()
>                            jbd2_journal_lock_updates()
>                              j_blocked = true
>                            jbd2_journal_flush()
>                              start commit --------> commit_transaction()
>                              jbd2_log_wait_commit()   wait on j_fc_wait
>                              (waits for kjournald2)   (waits for A to
>                                                        clear FC_ONGOING)
>   jbd2_journal_lock_updates()
>     wait on !j_blocked
>     (waits for B to
>      unlock updates)
> 
> To break the deadlock, share __jbd2_journal_lock_updates() between
> jbd2_journal_lock_updates() and a new jbd2_journal_trylock_updates()
> that returns -EAGAIN if j_blocked is already set, and use it in Step 4
> of ext4_fc_perform_commit(). On -EAGAIN, ext4_fc_commit() takes its
> existing fallback path to a full commit.
> 
> Fast commit is a best-effort optimization that can always fall back to a
> full commit when a journal barrier is active. Letting fast commit back off
> keeps jbd2_journal_lock_updates() free of fast-commit dependencies for
> all other callers (including ocfs2). By contrast, making
> jbd2_journal_lock_updates() wait for ongoing fast commits would add a new
> lock dependency under outer locks like s_writepages_rwsem (e.g.
> ext4_change_inode_journal_flag()) and could starve barrier callers under
> heavy fsync() load.
> 
> Also return -EAGAIN from jbd2_fc_begin_commit() when j_blocked is set so
> fast commit backs off early under an external barrier. Checking j_blocked
> after ongoing commits still lets concurrent fsync() callers wait on
> j_fc_wait during an active fast commit's own barrier. In
> ext4_fc_commit(), count -EAGAIN as EXT4_FC_STATUS_INELIGIBLE instead of
> EXT4_FC_STATUS_FAILED.
> 
> Verified with concurrent fast commit writers against EXT4_IOC_CHECKPOINT,
> online resize2fs, and fsfreeze in KVM; the hang no longer reproduces.
> 
> Reported-by: syzbot+4ee057e61dec17f56dd3@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/linux-ext4/6b158edb.fe9f304b.d2479.0118.GAE@google.com/
> Fixes: 857d32f26181 ("ext4: rework fast commit commit path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/fast_commit.c | 24 +++++++++++++++++------
>  fs/jbd2/journal.c     | 17 +++++++++++++++-
>  fs/jbd2/transaction.c | 45 ++++++++++++++++++++++++++++++++-----------
>  include/linux/jbd2.h  |  1 +
>  4 files changed, 69 insertions(+), 18 deletions(-)
> 
> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 9beb423b208f..f385ce60b6a3 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c
> @@ -57,8 +57,9 @@
>   *     deleted while it is being flushed.
>   * [2] Flush data buffers to disk and clear "EXT4_STATE_FC_FLUSHING_DATA"
>   *     state.
> - * [3] Lock the journal by calling jbd2_journal_lock_updates(). This ensures
> - *     that all the existing handles finish and no new handles can start.
> + * [3] Try to lock the journal by calling jbd2_journal_trylock_updates(). This
> + *     ensures that all the existing handles finish and no new handles can
> + *     start, falling back to a full commit if another barrier is active.
>   * [4] Mark all the fast commit eligible inodes as undergoing fast commit by
>   *     setting "EXT4_STATE_FC_COMMITTING" state, and snapshot the inode state
>   *     needed for log writing.
> @@ -1404,8 +1405,17 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
>  		return ret;
>  	}
>  
> -	/* Step 4: Mark all inodes as being committed. */
> -	jbd2_journal_lock_updates(journal);
> +	/*
> +	 * Step 4: Mark all inodes as being committed. Use trylock here because
> +	 * JBD2_FAST_COMMIT_ONGOING blocks kjournald2; waiting for an active
> +	 * journal update barrier would deadlock with a barrier holder waiting
> +	 * in jbd2_journal_flush().
> +	 */
> +	ret = jbd2_journal_trylock_updates(journal);
> +	if (ret) {
> +		kvfree(inodes);
> +		return ret;
> +	}
>  	lock_start = ktime_get();
>  	/*
>  	 * The journal is now locked. No more handles can start and all the
> @@ -1616,8 +1626,10 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
>  		 * Commit couldn't start. Just update stats and perform a
>  		 * full commit.
>  		 */
> -		ext4_fc_update_stats(sb, EXT4_FC_STATUS_FAILED, 0, 0,
> -				commit_tid);
> +		ext4_fc_update_stats(sb,
> +				     ret == -EAGAIN ? EXT4_FC_STATUS_INELIGIBLE :
> +						      EXT4_FC_STATUS_FAILED,
> +				     0, 0, commit_tid);
>  		return jbd2_complete_transaction(journal, commit_tid);
>  	}
>  
> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index 9a037e9353bc..c49e813da6b6 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c
> @@ -58,6 +58,7 @@ MODULE_PARM_DESC(jbd2_debug, "Debugging level for jbd2");
>  EXPORT_SYMBOL(jbd2_journal_extend);
>  EXPORT_SYMBOL(jbd2_journal_stop);
>  EXPORT_SYMBOL(jbd2_journal_lock_updates);
> +EXPORT_SYMBOL(jbd2_journal_trylock_updates);
>  EXPORT_SYMBOL(jbd2_journal_unlock_updates);
>  EXPORT_SYMBOL(jbd2_journal_get_write_access);
>  EXPORT_SYMBOL(jbd2_journal_get_create_access);
> @@ -700,7 +701,8 @@ int jbd2_log_wait_commit(journal_t *journal, tid_t tid)
>   * Start a fast commit. If there's an ongoing fast or full commit wait for
>   * it to complete. Returns 0 if a new fast commit was started. Returns -EALREADY
>   * if a fast commit is not needed, either because there's an already a commit
> - * going on or this tid has already been committed. Returns -EINVAL if no jbd2
> + * going on or this tid has already been committed. Returns -EAGAIN if a
> + * journal update barrier is active. Returns -EINVAL if no jbd2
>   * commit has yet been performed, or none since the journal was last marked
>   * empty.
>   */
> @@ -742,6 +744,19 @@ int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
>  		finish_wait(&journal->j_fc_wait, &wait);
>  		return -EALREADY;
>  	}
> +
> +	/*
> +	 * Check j_blocked after ongoing commits so concurrent fast commits
> +	 * still wait on j_fc_wait while an active fast commit holds the
> +	 * barrier. Otherwise someone else holds jbd2_journal_lock_updates();
> +	 * bail out before setting JBD2_FAST_COMMIT_ONGOING to avoid
> +	 * deadlocking with it.
> +	 */
> +	if (journal->j_blocked) {
> +		write_unlock(&journal->j_state_lock);
> +		return -EAGAIN;
> +	}
> +
>  	journal->j_flags |= JBD2_FAST_COMMIT_ONGOING;
>  	write_unlock(&journal->j_state_lock);
>  
> diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
> index d18101a3c39c..401211f69b37 100644
> --- a/fs/jbd2/transaction.c
> +++ b/fs/jbd2/transaction.c
> @@ -847,24 +847,16 @@ void jbd2_journal_wait_updates(journal_t *journal)
>  	}
>  }
>  
> -/**
> - * jbd2_journal_lock_updates () - establish a transaction barrier.
> - * @journal:  Journal to establish a barrier on.
> - *
> - * This locks out any further updates from being started, and blocks
> - * until all existing updates have completed, returning only once the
> - * journal is in a quiescent state with no updates running.
> - *
> - * The journal lock should not be held on entry.
> - */
> -void jbd2_journal_lock_updates(journal_t *journal)
> +static int __jbd2_journal_lock_updates(journal_t *journal, bool trylock)
>  {
>  	might_sleep();
>  	jbd2_might_wait_for_commit(journal);
>  
>  	write_lock(&journal->j_state_lock);
>  	while (journal->j_blocked) {
>  		write_unlock(&journal->j_state_lock);
> +		if (trylock)
> +			return -EAGAIN;
>  		wait_event(journal->j_wait_transaction_locked,
>  			   !READ_ONCE(journal->j_blocked));
>  		write_lock(&journal->j_state_lock);
> @@ -883,6 +875,37 @@ void jbd2_journal_lock_updates(journal_t *journal)
>  	jbd2_journal_wait_updates(journal);
>  
>  	write_unlock(&journal->j_state_lock);
> +	return 0;
> +}
> +
> +/**
> + * jbd2_journal_lock_updates () - establish a transaction barrier.
> + * @journal:  Journal to establish a barrier on.
> + *
> + * This locks out any further updates from being started, and blocks
> + * until all existing updates have completed, returning only once the
> + * journal is in a quiescent state with no updates running.
> + *
> + * The journal lock should not be held on entry.
> + */
> +void jbd2_journal_lock_updates(journal_t *journal)
> +{
> +	__jbd2_journal_lock_updates(journal, false);
> +}
> +
> +/**
> + * jbd2_journal_trylock_updates() - try to establish a transaction barrier.
> + * @journal:  Journal to establish a barrier on.
> + *
> + * Like jbd2_journal_lock_updates(), but returns -EAGAIN immediately if
> + * another transaction barrier is already active. Once the barrier is
> + * acquired, this still sleeps until existing updates complete.
> + *
> + * Return: 0 on success, or -EAGAIN if the journal is already blocked.
> + */
> +int jbd2_journal_trylock_updates(journal_t *journal)
> +{
> +	return __jbd2_journal_lock_updates(journal, true);
>  }
>  
>  /**
> diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
> index 2f0865a27d6f..6bd077d51547 100644
> --- a/include/linux/jbd2.h
> +++ b/include/linux/jbd2.h
> @@ -1543,6 +1543,7 @@ bool jbd2_journal_try_to_free_buffers(journal_t *journal, struct folio *folio);
>  extern int	 jbd2_journal_stop(handle_t *);
>  extern int	 jbd2_journal_flush(journal_t *journal, unsigned int flags);
>  extern void	 jbd2_journal_lock_updates (journal_t *);
> +int		 jbd2_journal_trylock_updates(journal_t *journal);
>  extern void	 jbd2_journal_unlock_updates (journal_t *);
>  
>  void jbd2_journal_wait_updates(journal_t *);
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
