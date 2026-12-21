Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862704;
	b=Efs3G5Fl7MhGuKH7B9LPMSJCROGWM3UYAunej+SxPWq/reUyWX7JsOyp+IaQO17wtQLs
	 uq0wn0KBuMi1bpxHUhAmawSfp7NPaasDKVON9o0zxcFzqDTxPmaYVuhPgggQM5Gj8dLob
	 6PWbDH5l4DXLpBlkGdXjnrYSiRUjqxTJYNoUr6OWcpuKeI06g55ESAA8c/Zl9V0A9egE3
	 3Yx/CdMsvoIAWmdNFvJguTKWfdG77fQsCWShfamKyiySinNKGLljbq3Potgm3IiI57UnA
	 jElvohLTTMcKLUDL3TguK142Ug/VEfD2luYKEoP0coI7gRwzuQAD65lmNW9DQDCIP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862704;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=Bb1CUih46e1n/XclRb1muw/OF+e1t10g8p23H0SHHWA=;
	b=hV+5sVV27qtyu8XJUOkdulflwukaKnVPQ5jio5mhwXlLKyQpAINvM1lZ5UAUV4627EH6
	 ZMOsXp/G6XXAQ4+zZoiRDMbyT1MGczgNcpcnmGz3yoxXQgC+Twd49YF1YRrbpdY+TbKcA
	 pO/zhN4/4R6KP6wiOyCvhizzpii6uXOhvv2BQID24DEW0kZmry7EWtHz8gjT/v/hZ+KKD
	 gXeLgW8uHM2EvRW2aEsodl2CSvWrsdSFOfWpqp4IVm+ULwaqoK7UKev5wprYU1QXdc/S8
	 jvaYRVkOsM4dexi8B6MB82fGKbLmRoo8kSK7te4dfOAzr2YvqztAfgm8tM2Xq9c0K8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WaWywxWw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yweHkda6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WaWywxWw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yweHkda6;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8D4606A31A;
	Mon, 21 Dec 2026 14:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C8D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WaWywxWw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yweHkda6;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WaWywxWw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yweHkda6
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6E99721C3C;
	Mon, 21 Dec 2026 14:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797862700; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Bb1CUih46e1n/XclRb1muw/OF+e1t10g8p23H0SHHWA=;
	b=WaWywxWweHtRp8SycNqEBfa+OPG9tKxDnk+GKG18t/V33WImplVZWTCw+kZvo4kRS0fAkM
	DmG+iyXuU2oyHJXsUcIvhgGyLJw4wDrd8GyVr6wRH56t5yfbBAGqo3+UeEJuZrTmS64n2V
	FA/NWLCkxEVGxIkQRjp+0f7VK0WcuK8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797862700;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Bb1CUih46e1n/XclRb1muw/OF+e1t10g8p23H0SHHWA=;
	b=yweHkda6rRd9JsnJDKcZ2C5BaOGW2hhgSIgcHkUF6tsJLKLKyCafiu3YRv0c8ZxoKTV2RR
	SZ3yVSTg4etzVWCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797862700; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Bb1CUih46e1n/XclRb1muw/OF+e1t10g8p23H0SHHWA=;
	b=WaWywxWweHtRp8SycNqEBfa+OPG9tKxDnk+GKG18t/V33WImplVZWTCw+kZvo4kRS0fAkM
	DmG+iyXuU2oyHJXsUcIvhgGyLJw4wDrd8GyVr6wRH56t5yfbBAGqo3+UeEJuZrTmS64n2V
	FA/NWLCkxEVGxIkQRjp+0f7VK0WcuK8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797862700;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Bb1CUih46e1n/XclRb1muw/OF+e1t10g8p23H0SHHWA=;
	b=yweHkda6rRd9JsnJDKcZ2C5BaOGW2hhgSIgcHkUF6tsJLKLKyCafiu3YRv0c8ZxoKTV2RR
	SZ3yVSTg4etzVWCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 42B051339F;
	Mon, 21 Dec 2026 14:18:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EGahDSw1KWvqCQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 14:18:20 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id CE7E0192615; Mon, 21 Dec 2026 15:18:19 +0100 (CET)
Date: Mon, 21 Dec 2026 15:18:19 +0100
From: Jan Kara <jack@suse.cz>
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>, 
	Baokun Li <libaokun@linux.alibaba.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	Ritesh Harjani <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ext4: sync pending zeroed EOF block before extending
 direct I/O
Message-ID: <l3ebd7r2xtyfoxcanreekkn76oykfl7j4riex3yazc2z2azp35@tu6ke3n3iub7>
References: <20261219031419.24008-1-fanjingbo1@gmail.com>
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
In-Reply-To: <20261219031419.24008-1-fanjingbo1@gmail.com>
X-Spam-Flag: NO
X-Spam-Score: -11.30
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,suse.cz,huawei.com,linux.alibaba.com,linux.ibm.com,gmail.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,suse.cz:email]
X-Spam-Level: 

On Sat 19-12-26 11:14:19, Jingbo Fan wrote:
> In the iomap buffered I/O path, zeroing an unaligned EOF partial block
> (e.g., during truncate or fallocate) sets
> EXT4_STATE_DISKSIZE_GROW_PENDING so that ext4_update_inode_size() and
> ext4_update_i_disksize() defer advancing i_disksize until the zeroed
> EOF block has been written back.  Operations that create or shift
> written extents past i_disksize (such as collapse_range and
> insert_range) must therefore flush and wait for the pending zeroed EOF
> block first via ext4_iomap_sync_zeroed_eof().
> 
> Extending direct I/O in ext4_dio_write_iter() currently misses this
> synchronization.  iomap_dio_rw() only writes back and waits on the DIO
> range [offset, end), so a pending zeroed EOF block outside that range
> is not awaited (even if writeback asynchronously submits it via
> ext4_iomap_wb_submit_zeroed_eof()).  The direct I/O mapping path in
> ext4_iomap_alloc() may allocate initialized extents beyond EOF, or
> ext4_dio_write_end_io() may convert unwritten extents to written.  If
> the pending EOF bio has not yet completed, ext4_handle_inode_extension()
> sees EXT4_STATE_DISKSIZE_GROW_PENDING set, leaves i_disksize unchanged,
> and still removes the inode from the orphan list.
> 
> After a journal commit and crash recovery, the inode has an initialized
> extent beyond i_size (reported by e2fsck as an i_size mismatch), and a
> subsequent extending truncate exposes those bytes instead of zeros.  For
> O_DIRECT|O_SYNC writes, the syscall also returns before i_disksize is
> updated on disk, losing the extended file size across a crash.
> 
> Fix this by calling ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX) in
> ext4_dio_write_iter() when extend is true, before starting the orphan
> transaction.  At that point exclusive inode_lock() is already held, no
> journal handle is active, and IOCB_NOWAIT has already been rejected in
> ext4_dio_write_checks().
> 
> Fixes: ee6539fc9eb0 ("ext4: defer i_disksize update while DISKSIZE_GROW_PENDING is set")
> Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/file.c  | 10 ++++++++++
>  fs/ext4/inode.c |  2 +-
>  2 files changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index fbe55721f..42809646e 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c
> @@ -661,6 +661,16 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
>  	count = ret;
>  
>  	if (extend) {
> +		/*
> +		 * Persist any pending zeroed EOF block before allocating or
> +		 * converting written extents past i_disksize, so that
> +		 * ext4_handle_inode_extension() can advance i_disksize before
> +		 * removing the inode from the orphan list.
> +		 */
> +		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
> +		if (ret)
> +			goto out;
> +
>  		handle = ext4_journal_start(inode, EXT4_HT_INODE, 2);
>  		if (IS_ERR(handle)) {
>  			ret = PTR_ERR(handle);
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d856..1e43d4177 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4973,7 +4973,7 @@ static int ext4_block_zero_range(struct inode *inode,
>   *    Defer the update. The file size will be updated to i_size by the
>   *    end_io handler once the ongoing pending I/O completes.
>   *
> - *  - Insert range and collapse range operations:
> + *  - Insert range, collapse range, and extending direct I/O operations:
>   *    Wait synchronously for the relevant I/O to complete before updating
>   *    i_disksize.
>   */
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
