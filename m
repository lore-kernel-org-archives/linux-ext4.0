Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289732;
	b=oYyAOg1o+vVqoGtzqtfgaRscFE0La/nkuqLskpJ3cALoI6CW4TZ/sH+HHCTwbbla4gJK
	 rBDtyxK3LPOUFgmVhNv8h7gdCFlYzenitv5AhUCiq8idR32VU60wHh82HmtiA9z1lII1I
	 Pq4XxfGDb7KRwfCpz1YtJv62PxAfKsbV2Ji57wvK0qlkQ8ZLVYYq9rDnbJYhyueHOxWOP
	 6boa7sQfO92+dZPlOO3wzTndYHtA7HpCdv/HKLcYEdFVgKTxmQSlc53sRuLDYaQj4N+Yo
	 LZZvVnQWWb5K80l4Eqj8byWVvtr3oWHO/5XFMrcpMfue9rTxgyZ7JhP8qKeZC1NDjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289732;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=9WG8ztvVWC7HtkUVjFP0aR4nqiva5KMqx/jHMH67jko=;
	b=LSb3QawLF4PIM6ySlHe9sHpdmtxlVzYE6sdh/RMij4tidtK1Zebx/FEsy5foA9kFblZ2
	 Cu9EYnJ6Wu02KdcG6Q660yqty+WwTE450IZgO5AnxPLnkmhN71EDBR464nEcews7xmye8
	 E0yXwhq+qut6wmd0TEFV8ftNPdJx5AEEy0A1/zf7bq+HOPq8XfRMeE8H+HuoBlA0a2N3C
	 M8t5rUNoPVqniCz1wvdqQToUmZJa0r02yP2AOhXBy+isYImc74juGQfBEC+R8itUTocwe
	 I07gtZvN4cuLcI2xSfGPukuXidnB2HLYsaDWLQrYOJDGWCBUUwVRMp9/FOzY6nro/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=X25nUGXL;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3i8kGSbq;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=c35Wd77i;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s5bNpP56;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63888606A33D;
	Thu,  3 Dec 2026 09:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63888606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=X25nUGXL;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3i8kGSbq;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=c35Wd77i;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s5bNpP56
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 64A5B22051;
	Thu,  3 Dec 2026 09:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796289729; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9WG8ztvVWC7HtkUVjFP0aR4nqiva5KMqx/jHMH67jko=;
	b=X25nUGXL8rgXUX3Ki0rYVu96GhRPSDLlexx2EdQ4pjPCr28aeVbCd6EAG93//eWyeeRg4V
	OKlkUQBeR0Uwutoa6K8sruSOo87CbWbd0YWhj0xLLk4q9YizfveOcs358jIBgvnHdsr4SN
	5UIUaiwEXXJAxNVVWaC4dHumVSQh5Gw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796289729;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9WG8ztvVWC7HtkUVjFP0aR4nqiva5KMqx/jHMH67jko=;
	b=3i8kGSbqipBPyyJwQgEPvj4GAjmKLvAK1EKWvLnDjEvemIV6JK6zeDCeVuRstYqgdkueZO
	dJzC16gvRJBhLdCg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=c35Wd77i;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=s5bNpP56
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796289727; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9WG8ztvVWC7HtkUVjFP0aR4nqiva5KMqx/jHMH67jko=;
	b=c35Wd77iXosrVqp3Rx8rrp19F7yFdNpFhPVEPaVUrw/Ru2F79srSYikSU2BGBoVXUAl4ml
	D+pcsaKr0h4RxMA6WJRxzhzcZEddmG/0vUopa5p4H9hvjybnMv+4LWN+FSmPwxsrM4gkQ7
	GNoZ4IMuSlvSVxoYnJntCFDnB88xQno=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796289727;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9WG8ztvVWC7HtkUVjFP0aR4nqiva5KMqx/jHMH67jko=;
	b=s5bNpP56h24/yyJSWYmOKfEg0e1AxA4SJTQzt4c9BSIDk6oLskUkkYUvrMg+OuTOBf439z
	GZbhL9E96CztqkCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 36C001348F;
	Thu,  3 Dec 2026 09:22:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ENw0Bb80EWtiWQAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 03 Dec 2026 09:22:07 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id B53858D7C9; Thu, 03 Dec 2026 10:22:06 +0100 (CET)
Date: Thu, 3 Dec 2026 10:22:06 +0100
From: Jan Kara <jack@suse.cz>
To: Alan <3164729207@qq.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, 
	jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] ext4: restore group extend counters when the bitmap
 update fails
Message-ID: <ri4ltv2vfpwtbss2iqiwc4ynzcvdcmbc533zpcka7xzhqd4cb2@lcqjlf3ddoct>
References: <tencent_D418BD3910B101F7FD61B0E136A583DE8C0A@qq.com>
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
In-Reply-To: <tencent_D418BD3910B101F7FD61B0E136A583DE8C0A@qq.com>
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
	FREEMAIL_ENVRCPT(0.00)[gmail.com,qq.com];
	RCVD_COUNT_THREE(0.00)[3];
	FREEMAIL_TO(0.00)[qq.com];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.cz:+];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 64A5B22051

On Wed 02-12-26 22:32:50, Alan wrote:
> ext4_group_extend_no_check() publishes the new block and free block counts
> in the superblock before ext4_group_add_blocks() has marked the new blocks
> free in the block bitmap.  If that call fails (for example, because the
> block bitmap cannot be read), the error path returns without restoring the
> counts.  The modified in-memory superblock is written by
> ext4_commit_super() on unmount, so the filesystem ends up claiming
> capacity that the bitmap does not have; e2fsck reports block bitmap
> differences for the new blocks.
> 
> The new block count still has to be published before
> ext4_group_add_blocks() because ext4_sb_block_valid() validates the new
> range against it.  Restore the original block and free block counts if
> ext4_group_add_blocks() or ext4_handle_dirty_metadata() fails, so a failed
> resize leaves the filesystem at its old capacity.
> 
> Tested on Linux 7.4-rc3 (d135ab453a7400) with QEMU blkdebug: a
> guest-visible EIO on the group 1 block bitmap made
> EXT4_IOC_GROUP_EXTEND return EIO.  Before the change, a normal unmount
> left a superblock block count of 16000 and e2fsck reported block bitmap
> differences for the new blocks.  After the change, the block count is
> restored to 12000 and e2fsck -fn returns 0 with no block bitmap
> differences.  The no-fault control extends the filesystem to 16000 and
> passes e2fsck -fn.
> 
> Fixes: 18e3143848f1 ("ext4: add a function which extends a group without checking parameters")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alan <3164729207@qq.com>

For this to fail, the filesystem already has to be corrupted or there has
to be hardware error (such as EIO) after which we mark the filesystem as
having errors. Getting sb couters wrong in these cases is the least of our
troubles so we won't complicate code for it. Please think whether your
changes are actually useful before sending them...

								Honza

> ---
>  fs/ext4/resize.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
> index 5e3ad8393cf833..0a99ce4d1c2baf 100644
> --- a/fs/ext4/resize.c
> +++ b/fs/ext4/resize.c
> @@ -1774,6 +1774,7 @@ static int ext4_group_extend_no_check(struct super_block *sb,
>  				      ext4_fsblk_t o_blocks_count, ext4_grpblk_t add)
>  {
>  	struct ext4_super_block *es = EXT4_SB(sb)->s_es;
> +	ext4_fsblk_t o_free_blocks_count = ext4_free_blocks_count(es);
>  	handle_t *handle;
>  	int err = 0, err2;
>  
> @@ -1805,10 +1806,20 @@ static int ext4_group_extend_no_check(struct super_block *sb,
>  	/* We add the blocks to the bitmap and set the group need init bit */
>  	err = ext4_group_add_blocks(handle, sb, o_blocks_count, add);
>  	if (err)
> -		goto errout;
> -	ext4_handle_dirty_metadata(handle, NULL, EXT4_SB(sb)->s_sbh);
> +		goto rollback;
> +	err = ext4_handle_dirty_metadata(handle, NULL, EXT4_SB(sb)->s_sbh);
> +	if (err)
> +		goto rollback;
>  	ext4_debug("freed blocks %llu through %llu\n", o_blocks_count,
>  		   o_blocks_count + add);
> +	goto errout;
> +
> +rollback:
> +	lock_buffer(EXT4_SB(sb)->s_sbh);
> +	ext4_blocks_count_set(es, o_blocks_count);
> +	ext4_free_blocks_count_set(es, o_free_blocks_count);
> +	ext4_superblock_csum_set(sb);
> +	unlock_buffer(EXT4_SB(sb)->s_sbh);
>  errout:
>  	err2 = ext4_journal_stop(handle);
>  	if (err2 && !err)
> 
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
