Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350567;
	b=YzpAMZD1sO8y6BzCea1KwJzk+3+l9VpqKfHD5LJT3sd/9OZTMM1fdMnZwHHrD1/OJcD6
	 7qQ1gKgGG6A8KO6NPczsUdi/tPbkt928GkZ4E4PMkGQzHnM9sYFUYMTilaIj/LORwXqlz
	 eVk2IkpRyrNO9TFAysYzS5i1XvbddNR5bhcsjtAdSKLCtOCup6Bh4JWCc3i8RhjIBWoSL
	 +htRXLqYmVIqawH2Tfuj9zChMfrg1a9W+CqEdSe1Qjo4e1uu+/WXMjLZBbvrny9qhbN8l
	 ezITXkGe4Yneaw5deYo8EX11y2jzM89swLdMJ5P/J9jaXyk4bEjRcOAG8wtSO/vt0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350567;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=vrsLjIVrRa+fvQ5d7B4f1EICTEPWVdmlvOhc+DjYx/o=;
	b=PiwHPlgPODRjFxGwlqyswlHpPbphbEUErVc3ka3CkYuGDnPp4O2XPc+Z/zmdf4xq6C35
	 4OFICf8F2qmKsGx+dw+WH/T0cqQc/1oAK9N2Ayi9FeCkQYXpVVEy95ikUW9GFnZM9omqv
	 qnk3tJt9/PJvpFhx5zycwh7sTjqnhGe40tsvABlh0PSGfWLe8yvLa9VGDpnaE2iEwQteK
	 Z1kcms8dX/U6WQPc58eSfXwKhQGjOY9L+Z0gZMiBXo3oo76+jWEb0HfCNpGcSeMG9nZCU
	 G4S7rKsfJEDvI/+SraUi6dYizLEf/HcDA8quP3slUX89TMzcPA66L9jaWQkYHz7g5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Cfq9ZHma;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zCg1X4LV;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tiELRPbr;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r32gdWcq;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0022606A31D
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 16:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0022606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Cfq9ZHma;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zCg1X4LV;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tiELRPbr;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r32gdWcq
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8E08A2234A;
	Tue, 15 Dec 2026 16:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797350563; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vrsLjIVrRa+fvQ5d7B4f1EICTEPWVdmlvOhc+DjYx/o=;
	b=Cfq9ZHma1AdnwZVJTJP8lRVtm8jXgEXFk5t7Wbwh4wlCR5/3VQzUJZBDHfj/lCgLRXILTk
	H2NCjVyS8a5Lz2KwP7Sue8uRR+j3S13bwBr4zhGelxROzpuc6HymShx4NHTStPOCPBSEpb
	2dydLGiYSI3CSbh0CYzI8SL54ZSbQOU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797350563;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vrsLjIVrRa+fvQ5d7B4f1EICTEPWVdmlvOhc+DjYx/o=;
	b=zCg1X4LVdDSVMOMOfEWTHQ0MJs5N+FM4q1sPjWvwMX+R55hAEsTGJzg243VYSOTEqbhjWn
	X3swNRjJX9+iJ/AQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=tiELRPbr;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=r32gdWcq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797350562; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vrsLjIVrRa+fvQ5d7B4f1EICTEPWVdmlvOhc+DjYx/o=;
	b=tiELRPbrKDTHcB9K8AgI7w/cBQ+jDVWOX3d9321sirqi1Rht39hm+dHoSJ8OB6EC4xzJ4D
	AhFI0WvafvkfNR8Z+J7WOofFwo/isr0NMIOmql+lhh2yGvbyq9hwtlBAiIr9Ae+Tto460N
	zamm8HRHn16NfOWf5dJ8kdV3SexTW60=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797350562;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vrsLjIVrRa+fvQ5d7B4f1EICTEPWVdmlvOhc+DjYx/o=;
	b=r32gdWcqgMw99xKfrja5wAOj23taFjwR3DRiPocAhUTxgkIVt64epK27uK/SG4XZ8aYhuE
	DzN/8YYHOFxY0RCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 42F6F13505;
	Tue, 15 Dec 2026 16:02:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AeiTDKJkIWupQgAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 16:02:42 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9BC5B11EA60; Tue, 15 Dec 2026 17:02:41 +0100 (CET)
Date: Tue, 15 Dec 2026 17:02:41 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, harshadshirwadkar@gmail.com
Subject: Re: [PATCH] ext4, jbd2: avoid fast commit deadlock with
 jbd2_journal_lock_updates()
Message-ID: <ugx2rwowgoiizvdvf2crpndcwypqlvz6d7b7a4aho3jgipdyvz@z2a6ehosr236>
References: <20261207124324.3081886-1-sunjunchao@bytedance.com>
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
In-Reply-To: <20261207124324.3081886-1-sunjunchao@bytedance.com>
X-Spamd-Result: default: False [-7.71 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com];
	RCPT_COUNT_SEVEN(0.00)[10];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,appspotmail.com:email,bytedance.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -7.71
X-Spam-Level: 
X-Rspamd-Queue-Id: 8E08A2234A
X-Spam-Flag: NO

On Mon 07-12-26 20:43:24, Julian Sun wrote:
> On an ext4 filesystem with fast_commit enabled, running fast commit (e.g.
> fsync() or O_SYNC fallocate()) together with operations that flush the
> journal under jbd2_journal_lock_updates() (e.g. EXT4_IOC_GROUP_EXTEND,
> EXT4_IOC_RESIZE_FS, ext4_freeze(), remount, or EXT4_IOC_CHECKPOINT) can
> hang the filesystem permanently.
> 
> This happens because of a three-way deadlock between
> JBD2_FAST_COMMIT_ONGOING (FC_ONGOING below), journal->j_barrier, and
> kjournald2:
> 
>   Task A (fast commit)     Task B (resize/flush)    kjournald2
>   ====================     =====================    ==========
>   jbd2_fc_begin_commit()
>     set FC_ONGOING
>   ext4_fc_flush_data()
>                            jbd2_journal_lock_updates()
>                              mutex_lock(j_barrier)
>                            jbd2_journal_flush()
>                              start commit --------> commit_transaction()
>                              jbd2_log_wait_commit()   wait on j_fc_wait
>                              (waits for kjournald2)   (waits for A to
>                                                        clear FC_ONGOING)
>   jbd2_journal_lock_updates()
>     mutex_lock(j_barrier)
>     (waits for B to
>      unlock j_barrier)
> 
> To break the deadlock, add jbd2_journal_trylock_updates() and use it in
> Step 4 of ext4_fc_perform_commit(). On -EAGAIN, ext4_fc_commit() takes its
> existing fallback path to a full commit.

Good spotting and I agree with the trylock solution in principle...

> Fast commit is a best-effort optimization that can always fall back to a
> full commit when a journal barrier is active. Letting fast commit back off
> leaves jbd2_journal_lock_updates() unchanged for all other callers
> (including ocfs2). By contrast, making jbd2_journal_lock_updates() wait
> for ongoing fast commits would add a new lock dependency under outer locks
> like s_writepages_rwsem (e.g. ext4_change_inode_journal_flag()) and could
> starve barrier callers under heavy fsync() load.
> 
> Along with the fix, make three small related improvements:
> 
> - In jbd2_journal_trylock_updates(), take j_barrier before incrementing
>   j_barrier_count so a failed trylock does not briefly block new handles,
>   and return -EAGAIN if j_barrier_count is already non-zero.
> - In jbd2_fc_begin_commit(), after checking ongoing commits, return
>   -EAGAIN if j_barrier_count is non-zero. Doing this check afterwards lets
>   concurrent fsync() callers keep waiting on j_fc_wait during an active
>   fast commit's own barrier, while still falling back early when an
>   external barrier is active.
> - In ext4_fc_commit(), count -EAGAIN from jbd2_fc_begin_commit() as
>   EXT4_FC_STATUS_INELIGIBLE instead of EXT4_FC_STATUS_FAILED.
> 
> Before this patch, both the syzbot reproducer and a concurrent
> fallocate(O_SYNC) + EXT4_IOC_GROUP_EXTEND test reliably triggered the
> hang; with this patch applied, it no longer occurs.

But jbd2_journal_lock_updates() is odd with its mix of a counter and a
mutex for no good reason and adding a subtly different behavior in
jbd2_journal_trylock_updates() makes it even worse. So please, let's just
remove j_barrier mutex and let jbd2_journal_lock_updates() block
immediately when the j_barrier_count > 0 - maybe even rename
j_barrier_count to j_blocked since it's going to be just a 0/1 flag. Yes,
this will change the batching behavior of jbd2_journal_lock_updates() but I
don't think it hugely matters.

Then jbd2_journal_trylock_updates() will just check j_blocked and bail if
set. And please share the code between jbd2_journal_lock_updates() and the
new jbd2_journal_trylock_updates(). At least the waiting bits will be the
same... Thanks!

								Honza

> Reported-by: syzbot+4ee057e61dec17f56dd3@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/linux-ext4/6b158edb.fe9f304b.d2479.0118.GAE@google.com/
> Fixes: 857d32f26181 ("ext4: rework fast commit commit path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
> ---
>  fs/ext4/fast_commit.c | 23 ++++++++++++++------
>  fs/jbd2/journal.c     | 19 ++++++++++++++--
>  fs/jbd2/transaction.c | 50 +++++++++++++++++++++++++++++++++++++++++++
>  include/linux/jbd2.h  |  1 +
>  4 files changed, 85 insertions(+), 8 deletions(-)
> 
> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 0cac890cf370..9f20956489fa 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c
> @@ -56,8 +56,9 @@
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
> @@ -1389,8 +1390,16 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
>  		return ret;
>  	}
>  
> -	/* Step 4: Mark all inodes as being committed. */
> -	jbd2_journal_lock_updates(journal);
> +	/*
> +	 * Step 4: Mark all inodes as being committed. Use trylock here because
> +	 * JBD2_FAST_COMMIT_ONGOING blocks kjournald2; waiting on j_barrier
> +	 * would deadlock with a barrier holder waiting in jbd2_journal_flush().
> +	 */
> +	ret = jbd2_journal_trylock_updates(journal);
> +	if (ret) {
> +		kvfree(inodes);
> +		return ret;
> +	}
>  	lock_start = ktime_get();
>  	/*
>  	 * The journal is now locked. No more handles can start and all the
> @@ -1597,8 +1606,10 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
>  		 * Commit couldn't start. Just update stats and perform a
>  		 * full commit.
>  		 */
> -		ext4_fc_update_stats(sb, EXT4_FC_STATUS_FAILED, 0, 0,
> -				commit_tid);
> +		ext4_fc_update_stats(sb,
> +				ret == -EAGAIN ? EXT4_FC_STATUS_INELIGIBLE :
> +						 EXT4_FC_STATUS_FAILED,
> +				0, 0, commit_tid);
>  		return jbd2_complete_transaction(journal, commit_tid);
>  	}
>  
> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index 3a4f3f613ead..c786e9dfa6c4 100644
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
> @@ -699,8 +700,9 @@ int jbd2_log_wait_commit(journal_t *journal, tid_t tid)
>   * Start a fast commit. If there's an ongoing fast or full commit wait for
>   * it to complete. Returns 0 if a new fast commit was started. Returns -EALREADY
>   * if a fast commit is not needed, either because there's an already a commit
> - * going on or this tid has already been committed. Returns -EINVAL if no jbd2
> - * commit has yet been performed.
> + * going on or this tid has already been committed. Returns -EAGAIN if an
> + * external journal update barrier is active. Returns -EINVAL if no jbd2 commit
> + * has yet been performed.
>   */
>  int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
>  {
> @@ -730,6 +732,19 @@ int jbd2_fc_begin_commit(journal_t *journal, tid_t tid)
>  		finish_wait(&journal->j_fc_wait, &wait);
>  		return -EALREADY;
>  	}
> +
> +	/*
> +	 * Check j_barrier_count after checking for ongoing commits, so other
> +	 * fast commit callers still wait on j_fc_wait while an active fast
> +	 * commit holds its own barrier. If j_barrier_count is still non-zero,
> +	 * it belongs to an external caller (e.g. resize, freeze, remount), so
> +	 * return early instead of setting JBD2_FAST_COMMIT_ONGOING.
> +	 */
> +	if (journal->j_barrier_count) {
> +		write_unlock(&journal->j_state_lock);
> +		return -EAGAIN;
> +	}
> +
>  	journal->j_flags |= JBD2_FAST_COMMIT_ONGOING;
>  	write_unlock(&journal->j_state_lock);
>  
> diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
> index 85d84d909f78..8437c3ab11b2 100644
> --- a/fs/jbd2/transaction.c
> +++ b/fs/jbd2/transaction.c
> @@ -886,6 +886,56 @@ void jbd2_journal_lock_updates(journal_t *journal)
>  	mutex_lock(&journal->j_barrier);
>  }
>  
> +/**
> + * jbd2_journal_trylock_updates() - try to lock journal updates.
> + * @journal:  Journal to lock.
> + *
> + * Try to take the journal barrier without waiting on another barrier holder.
> + * Fast commit uses this instead of jbd2_journal_lock_updates() because
> + * JBD2_FAST_COMMIT_ONGOING blocks kjournald2; waiting on j_barrier would
> + * deadlock with a barrier holder waiting in jbd2_journal_flush().
> + *
> + * Takes j_barrier before incrementing j_barrier_count so a failed trylock
> + * does not briefly block new handles in start_this_handle(). Once j_barrier
> + * is acquired, this still sleeps until running handles finish.
> + *
> + * Returns 0 on success, or -EAGAIN if another barrier is already active.
> + */
> +int jbd2_journal_trylock_updates(journal_t *journal)
> +{
> +	jbd2_might_wait_for_commit(journal);
> +
> +	if (!mutex_trylock(&journal->j_barrier))
> +		return -EAGAIN;
> +
> +	write_lock(&journal->j_state_lock);
> +	/*
> +	 * Back off if another jbd2_journal_lock_updates() caller has already
> +	 * incremented j_barrier_count and is waiting for running handles to
> +	 * finish before taking j_barrier.
> +	 */
> +	if (journal->j_barrier_count) {
> +		write_unlock(&journal->j_state_lock);
> +		mutex_unlock(&journal->j_barrier);
> +		return -EAGAIN;
> +	}
> +	++journal->j_barrier_count;
> +
> +	/* Wait until there are no reserved handles */
> +	if (atomic_read(&journal->j_reserved_credits)) {
> +		write_unlock(&journal->j_state_lock);
> +		wait_event(journal->j_wait_reserved,
> +			   atomic_read(&journal->j_reserved_credits) == 0);
> +		write_lock(&journal->j_state_lock);
> +	}
> +
> +	/* Wait until there are no running t_updates */
> +	jbd2_journal_wait_updates(journal);
> +
> +	write_unlock(&journal->j_state_lock);
> +	return 0;
> +}
> +
>  /**
>   * jbd2_journal_unlock_updates () - release barrier
>   * @journal:  Journal to release the barrier on.
> diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
> index e3886963ba00..773754e8955f 100644
> --- a/include/linux/jbd2.h
> +++ b/include/linux/jbd2.h
> @@ -1547,6 +1547,7 @@ bool jbd2_journal_try_to_free_buffers(journal_t *journal, struct folio *folio);
>  extern int	 jbd2_journal_stop(handle_t *);
>  extern int	 jbd2_journal_flush(journal_t *journal, unsigned int flags);
>  extern void	 jbd2_journal_lock_updates (journal_t *);
> +extern int	 jbd2_journal_trylock_updates(journal_t *journal);
>  extern void	 jbd2_journal_unlock_updates (journal_t *);
>  
>  void jbd2_journal_wait_updates(journal_t *);
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
