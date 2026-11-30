Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046160;
	b=1vxEt9O2lG3CN4To8JajY61mbNAIpGFRKC8DPgY81BqZalugkUzPX3XwgeSAfm6GrMpH
	 8Uv7pdk1e3sFWUBzBgrIm+opFgvaTK6Ft/MLKvjyT8k6XihVJrc5QNvhjuXKVKlS9kKxy
	 KNQfXi+zTQK6Yn2922F/IG2pdDwGVCXdK2p3zVqzTwk6jqvz5Ss4JQoBZPkwMLRfhla9+
	 PFKcvAm1ZpVZGPHX26Yd4dATVlpnnSkwUKCxL9IPcSBbJktngOljGbJgVymyQlPeMSqbn
	 nVz0jskul+s+Ka+IxvfmFRJNIHy+WWBWtU+TUnROJn033TIwYZnxHjvi/V0q9Vxd9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046160;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=GWz73mdJcVLaFxWn9sZ6xDiviA/nQghnFlXZUtNBC1k=;
	b=AVI/To4Fcnd/3/rxaNlqJG9WWkJDvpMf1+lAgjRUvOYNnsxCnGMQleyTc0Hbrde6t8/c
	 CzzEaDp/ykirhNDfpniiHqw5KRV1EM7jGJTahbKAESvWaSiRkL4M+BS4m2TmFQdMuMBln
	 akA+qFPj2tw+sxmOA/yoZlIf6Nq5qGdP1YRwjWf198bdJniVL9IM0G2rHuGN2ZyB/btQo
	 YAPLqlZhFje0eGmbnMn9fsceNoykYDhnDCuEd8IRXPiNJgP69L4NNR8Wi5lkA0JLXq/Y1
	 Gc6NSh4ypH/joYOeJ2tsFUhD5q2+CZi3GwbdWy27lvw5EZuBBw0wcxeGoJzkzj4dwQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=OKBHzW9v;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UGXosl4J;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="Dm2lZ/uz";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6bNM1WBI;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F33606A325;
	Mon, 30 Nov 2026 13:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F33606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=OKBHzW9v;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UGXosl4J;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Dm2lZ/uz;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6bNM1WBI
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3ABB11F458;
	Mon, 30 Nov 2026 13:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046158; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GWz73mdJcVLaFxWn9sZ6xDiviA/nQghnFlXZUtNBC1k=;
	b=OKBHzW9vK+8h5d3gq2ydDvfZ/4RxRKr2LCSQiqSIE2+gCQEOdvPrhJ919lAE/S3t3zxyIE
	I64s/99i7orjxPQIaQAdEXYXJ9e0WaKYS1cTeewDMJ7pBok56s0gTeCv5HP5UYsKlQVaxd
	2hwscE83FZ7lgnZcAQD+b0D2BcO7xeg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046158;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GWz73mdJcVLaFxWn9sZ6xDiviA/nQghnFlXZUtNBC1k=;
	b=UGXosl4JH+7L4xQhapNXZ6xAP5SIcy2FmQIJJyCoAf3WK4FTTJhMy+dgHtAcqNBsPr1HDs
	/SfIB6FcGFDK3/CQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046157; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GWz73mdJcVLaFxWn9sZ6xDiviA/nQghnFlXZUtNBC1k=;
	b=Dm2lZ/uzAls7YAiYjyccdaconO+tRCeWHUg/4kZavb3JSjMvhJNEFpTOCTI0BnpH8eqMVB
	FaUxkPYRo0yBadi7iKtQ1PHht/kNqH4jPBVLn5Xe+xR8VwT2YHLOUzpzDQJ7kPhqvz8OOj
	VtARGk0V1Y0j8GtdK5T4JMhovhsQ+VI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046157;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GWz73mdJcVLaFxWn9sZ6xDiviA/nQghnFlXZUtNBC1k=;
	b=6bNM1WBIuGj8ZI+XfyrXLqoa9YEfFO098G01ShTF3PtH76Gy9oTbCJ+x5H+X454n8gy+rI
	WIS7csyI10ZzC/AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 97A8B13408;
	Mon, 30 Nov 2026 13:42:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id u+NPGUx9DWv0YAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:42:36 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 57C5251383; Mon, 30 Nov 2026 14:42:34 +0100 (CET)
Date: Mon, 30 Nov 2026 14:42:34 +0100
From: Jan Kara <jack@suse.cz>
To: Wesley Atwell <atwellwea@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Jan Kara <jack@suse.cz>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Harshad Shirwadkar <harshadshirwadkar@gmail.com>, Baokun Li <libaokun@linux.alibaba.com>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] ext4: force a full commit when quota data is modified
Message-ID: <pfsq7staajdpgqgrta4dfbaw6qfqetzyoxhrq2gtmv7zd7xeey@ljmnolscjklw>
References: <kernel-7f509bcdfe16388c-v1.atwellwea@gmail.com>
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
In-Reply-To: <kernel-7f509bcdfe16388c-v1.atwellwea@gmail.com>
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.ibm.com,huawei.com,suse.cz,gmail.com,goodmis.org,linux.alibaba.com,efficios.com,kernel.org,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30

On Sat 28-11-26 14:19:25, Wesley Atwell wrote:
> Fast commits record regular inode and extent changes, but not the
> contents of ext4's internal quota file. With journalled user quotas
> and fast commits, an fsynced file can survive a crash while its quota
> charge does not. Recovery can then let the user exceed a hard limit.
> 
> On the unmodified ext4 dev tree, a QEMU guest wrote and fsynced an 8 MiB
> file as UID 1000 under a 16 MiB hard limit. After an abrupt stop,
> recovery kept the file and its hash but reported zero quota usage; the
> user then wrote another 10 MiB successfully. Full-commit controls kept
> the charge and stopped that write at the limit.

I agree there's a bug but your fix isn't really acceptable as it will
effectively disable fastcommit with quotas enabled. A proper fix is to make
ext4_mb_new_blocks_simple() account allocated blocks to the inode's owner
as ext4_mb_new_blocks() does it. We might only need to mark the filesystem
as fast-commit ineligible when allocating space for new quota structure in
ext4_acquire_dquot().

								Honza

> 
> Mark the current transaction fast-commit-ineligible when
> ext4_quota_write() modifies a quota buffer. The first eligibility check
> alone is insufficient: an active handle can write quota after that
> check but before jbd2_journal_lock_updates() drains handles. Recheck
> under the update barrier before writing the fast-commit log. Another
> quota-changing handle can join after the barrier and share the running
> transaction. If its fsync waits behind a fast commit, an advanced
> fast-commit sub-TID does not make its quota update durable. Snapshot
> ineligibility before reading the sub-TID and wait for a full JBD2 commit
> when that fsync receives -EALREADY and its TID is still uncommitted.
> Name the new QUOTA reason in the ext4 trace output as well.
> 
> With the fix, the crash/recovery workload retained 8,392,704 quota
> bytes and two inodes, and the 10 MiB follow-up stopped with EDQUOT.
> Test-only timing pauses also exercised normal UID 1000 fallocate and
> fsync operations before and after the update barrier. The changed
> kernel preserved a 12 MiB file with 12,587,008 charged bytes in the first
> case; in the second, fsync waited for the full commit and recovery kept
> the extended file and matching quota charge. The pauses only scheduled
> those operations; they did not create quota writes. Quota-changing
> transactions pay the full-commit cost. No latency benchmark was run.
> 
> OpenAI Codex identified the quota durability gap, drafted the fix and
> changelog, and prepared the QEMU crash recovery and concurrency tests.
> The changed kernel retained the quota charge after recovery, returned
> EDQUOT on the over-limit write, and preserved quota accounting in both
> controlled overlaps.
> 
> Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
> ---
>  fs/ext4/fast_commit.c       | 28 +++++++++++++++++++++++++++-
>  fs/ext4/fast_commit.h       |  1 +
>  fs/ext4/super.c             |  2 ++
>  include/trace/events/ext4.h |  4 +++-
>  4 files changed, 33 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 9beb423b208f..5e7c9b4b0c2b 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c
> @@ -1414,6 +1414,16 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
>  	 * doing logical-to-physical mapping.
>  	 */
>  	alloc_ctx = ext4_fc_lock(sb);
> +	/*
> +	 * An active handle may have marked this transaction ineligible
> +	 * since the first check in ext4_fc_commit(). Recheck after draining
> +	 * those handles and before writing a fast commit.
> +	 */
> +	if (ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE)) {
> +		ext4_fc_unlock(sb, alloc_ctx);
> +		ret = -EAGAIN;
> +		goto out_unlock_updates;
> +	}
>  	list_for_each_entry(iter, &sbi->s_fc_q[FC_Q_MAIN], i_fc_list) {
>  		ext4_set_inode_state(&iter->vfs_inode,
>  				     EXT4_STATE_FC_COMMITTING);
> @@ -1422,6 +1432,7 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
>  
>  	ret = ext4_fc_snapshot_inodes(journal, inodes, inodes_size,
>  				      &snap_inodes, &snap_ranges, &snap_err);
> +out_unlock_updates:
>  	jbd2_journal_unlock_updates(journal);
>  	locked_ns = ktime_to_ns(ktime_sub(ktime_get(), lock_start));
>  	atomic64_add(locked_ns, &snap_stats->lock_updates_ns_total);
> @@ -1588,10 +1599,11 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
>  	struct super_block *sb = journal->j_private;
>  	struct ext4_sb_info *sbi = EXT4_SB(sb);
>  	int nblks = 0, ret, bsize = journal->j_blocksize;
> -	int subtid = atomic_read(&sbi->s_fc_subtid);
> +	int subtid, alloc_ctx;
>  	int status = EXT4_FC_STATUS_OK, fc_bufs_before = 0;
>  	ktime_t start_time, commit_time;
>  	int old_ioprio, journal_ioprio;
> +	bool ineligible_on_entry;
>  
>  	if (!test_opt2(sb, JOURNAL_FAST_COMMIT))
>  		return jbd2_complete_transaction(journal, commit_tid);
> @@ -1601,6 +1613,12 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
>  	start_time = ktime_get();
>  	old_ioprio = get_current_ioprio();
>  
> +	/* Keep ineligibility observed before waiting for another fast commit. */
> +	alloc_ctx = ext4_fc_lock(sb);
> +	ineligible_on_entry = ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE);
> +	subtid = atomic_read(&sbi->s_fc_subtid);
> +	ext4_fc_unlock(sb, alloc_ctx);
> +
>  restart_fc:
>  	ret = jbd2_fc_begin_commit(journal, commit_tid);
>  	if (ret == -EALREADY) {
> @@ -1608,6 +1626,13 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
>  		if (atomic_read(&sbi->s_fc_subtid) <= subtid &&
>  		    tid_gt(commit_tid, journal->j_commit_sequence))
>  			goto restart_fc;
> +		if (tid_gt(commit_tid, journal->j_commit_sequence) &&
> +		    (ineligible_on_entry ||
> +		     ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE))) {
> +			ext4_fc_update_stats(sb, EXT4_FC_STATUS_INELIGIBLE,
> +					0, 0, commit_tid);
> +			return jbd2_complete_transaction(journal, commit_tid);
> +		}
>  		ext4_fc_update_stats(sb, EXT4_FC_STATUS_SKIPPED, 0, 0,
>  				commit_tid);
>  		return 0;
> @@ -2726,6 +2751,7 @@ static const char * const fc_ineligible_reasons[] = {
>  	[EXT4_FC_REASON_MIGRATE] = "Inode format migration",
>  	[EXT4_FC_REASON_VERITY] = "fs-verity enable",
>  	[EXT4_FC_REASON_MOVE_EXT] = "Move extents",
> +	[EXT4_FC_REASON_QUOTA] = "Quota data modified",
>  };
>  
>  int ext4_fc_info_show(struct seq_file *seq, void *v)
> diff --git a/fs/ext4/fast_commit.h b/fs/ext4/fast_commit.h
> index 2f77a37fb101..1a3294fad6c6 100644
> --- a/fs/ext4/fast_commit.h
> +++ b/fs/ext4/fast_commit.h
> @@ -100,6 +100,7 @@ enum {
>  	EXT4_FC_REASON_MIGRATE,
>  	EXT4_FC_REASON_VERITY,
>  	EXT4_FC_REASON_MOVE_EXT,
> +	EXT4_FC_REASON_QUOTA,
>  	EXT4_FC_REASON_MAX
>  };
>  
> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04..8f3c1de720be 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -7560,6 +7560,8 @@ static ssize_t ext4_quota_write(struct super_block *sb, int type,
>  	memcpy(bh->b_data+offset, data, len);
>  	flush_dcache_folio(bh->b_folio);
>  	unlock_buffer(bh);
> +	/* Fast commit does not track quota file updates. */
> +	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_QUOTA, handle);
>  	err = ext4_handle_dirty_metadata(handle, NULL, bh);
>  	brelse(bh);
>  out:
> diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
> index 92048da9dae4..56edde70dbac 100644
> --- a/include/trace/events/ext4.h
> +++ b/include/trace/events/ext4.h
> @@ -105,6 +105,7 @@ TRACE_DEFINE_ENUM(EXT4_FC_REASON_ENCRYPTED_FILENAME);
>  TRACE_DEFINE_ENUM(EXT4_FC_REASON_MIGRATE);
>  TRACE_DEFINE_ENUM(EXT4_FC_REASON_VERITY);
>  TRACE_DEFINE_ENUM(EXT4_FC_REASON_MOVE_EXT);
> +TRACE_DEFINE_ENUM(EXT4_FC_REASON_QUOTA);
>  TRACE_DEFINE_ENUM(EXT4_FC_REASON_MAX);
>  
>  #undef EM
> @@ -141,7 +142,8 @@ TRACE_SNAP_ERR
>  		{ EXT4_FC_REASON_ENCRYPTED_FILENAME,	"ENCRYPTED_FILENAME"}, \
>  		{ EXT4_FC_REASON_MIGRATE,		"MIGRATE"},	\
>  		{ EXT4_FC_REASON_VERITY,		"VERITY"},	\
> -		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"})
> +		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"},	\
> +		{ EXT4_FC_REASON_QUOTA,		"QUOTA"})
>  
>  TRACE_DEFINE_ENUM(CR_POWER2_ALIGNED);
>  TRACE_DEFINE_ENUM(CR_GOAL_LEN_FAST);
> 
> base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
