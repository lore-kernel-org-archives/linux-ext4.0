Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517320;
	b=rUo8uKwc72Un6n4+/+pBuT8LKB8fDA6CfE6F4h7IcQ/fQASkLrYWWD+ICwG9wrg2f0oF
	 oC77odvjrugL/dmGO4Su7GIgaYStYVGXj2FsL+w4Kz0HUUAZj5/7DA6J1WcSqKA/vSOv6
	 ZV5Qy/+e7KZOyFAGQuTZnzyHWws8S/kaTUpuQPVc09sZQt+kPaHP7YxrIHrfREVDelmHg
	 rcfPMxQZVuWXH3g9cRxqPyPG9KqE1EWsaUGijjmljeMeVFxWTDGHUS/zot+N4wz6vtAc0
	 8Yh1Jmp0w3gKHJELF2JyCgNNSvtx00SpGBXrAMZW2nBXZa7FnFGsWzfvR1Nza0hz8XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517320;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=4+L7pFS15ggS1Tng1KgbKpZGPrimu4LW8yhb2yEr194=;
	b=ybXAyycPREwQcCiDPBLpDFqlifqLN4sWgzY9zwe1iL4HpRgvjtmBWlGNpILmoRjeEYE5
	 JDrQEszQQ4t3FPNyW1hn65RdCENh64AsrWbS7btGiS3+YuB9dcZGdtMIJIHCUj5FtY4OV
	 PhlHHrxmaDDqrG0pQFtbG2q0NDEM8IJ94JqRlCLVhQPPKCA+Ssm8xzitL2jfRhHaA5hrU
	 kzqp+neOMt+EGwSw36kARRluzHVwuTSi3HCBzP5PjCnhWY3+C2tsWK3Jg+aMxKBpiosKY
	 yKTxndN5dhWMNyx4TKLBUYHFdElR5Zm7Brd/PlGaWK8Ck8Bt6jcJY9P/c6JUNO3TnAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ytGUGstt;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AdktD3ce;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=KqWnpcVs;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AsSQs0Vl;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC39F606A331;
	Thu, 17 Dec 2026 14:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC39F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ytGUGstt;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AdktD3ce;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=KqWnpcVs;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AsSQs0Vl
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8713B22232;
	Thu, 17 Dec 2026 14:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797517317; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4+L7pFS15ggS1Tng1KgbKpZGPrimu4LW8yhb2yEr194=;
	b=ytGUGstt//DibHdsZVKZ2YvH+mEc3DV3NEZRqb5UyPYD5javD1xuX5dhCfuZc2u6aJ521e
	0a7DfoM+x01FAXJJRKLAMXVKxDktVfyCpSHE2IXwv+SIaBhW6raMmtAtsbbgiUbamypTAN
	pAeXqYmXH5MEY/R/Nm7J2duEma0+gCQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797517317;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4+L7pFS15ggS1Tng1KgbKpZGPrimu4LW8yhb2yEr194=;
	b=AdktD3cee7vzr+NZUUnN6PeW8ztlFrGDW0ntoOveuLDTl8oVEbQfyFna83lPL2CL+M/V8S
	Q2pzAzaOi0Ves+DA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797517316; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4+L7pFS15ggS1Tng1KgbKpZGPrimu4LW8yhb2yEr194=;
	b=KqWnpcVsr0rqI5oAgoGppOMXc1aH9OtFDUqB5CABW0XiYOTeXwXDdis2ACyO/4auqLtjHf
	3t9tE/DKCf/R8MgKO1M/iZazBrePWqM/FzKBe3ylFYznseMwc/WHXOaM6vWOyHx8eIywFq
	9AWCDqV9fSDuePWdwOiTRWY7alv1R/8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797517316;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4+L7pFS15ggS1Tng1KgbKpZGPrimu4LW8yhb2yEr194=;
	b=AsSQs0VlkDzxkXBvyJJ1n5mfVhDaB//DEAc9RY+1lrx0oLpl09xainzx5flOKttWX2zVz8
	qBso4UVeGo12eTAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4DB7213408;
	Thu, 17 Dec 2026 14:21:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VkJACgTwI2sgFQAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 14:21:56 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id D03FB190950; Thu, 17 Dec 2026 15:21:55 +0100 (CET)
Date: Thu, 17 Dec 2026 15:21:55 +0100
From: Jan Kara <jack@suse.cz>
To: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	linux-ext4@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/8] ext4: restore inline data when converting it to
 an extent fails
Message-ID: <luya2yvdrutop57j7zhfwocdat3kospqgwj6i6gpf6s2lkv7nu@hr4sru63apli>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-4-petr.vanek@e2b.dev>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214130526.1892040-4-petr.vanek@e2b.dev>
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org,kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,iloc.bh:url,imap1.dmz-prg2.suse.org:helo,e2b.dev:email]
X-Spam-Level: 

On Mon 14-12-26 14:05:21, Petr Vaněk wrote:
> ext4_convert_inline_data_to_extent() drops the inline data before it
> maps block 0.  If mapping fails, it truncates the file, but by then the
> old bytes are only in the clean folio 0.  A write that starts past
> block 0 never maps or dirties block 0, so once the folio is reclaimed
> the file's old data is gone.
> 
> On a nodelalloc mount this happens whenever such a write fails with
> -ENOSPC on a full filesystem:
> 
>   mkfs.ext4 -O inline_data /dev/vdb 64M
>   mount -o nodelalloc /dev/vdb /mnt
>   xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
>   xfs_io -f -c "falloc 0 64m" /mnt/fill            # ENOSPC, fs is full
>   xfs_io -c "pwrite -S 0x62 4096 4096" /mnt/small  # ENOSPC
>   umount /mnt; mount -o nodelalloc /dev/vdb /mnt
>   od -c /mnt/small                                 # 42 zero bytes, not 'a'
> 
> Keep a copy of the inline data and restore it when mapping block 0
> fails, as ext4_convert_inline_data_nolock() does.  The -ENOSPC retry
> then finds the inline data again and converts it properly, and the
> truncate that follows has no block to remove.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/
> Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>

...

> @@ -643,6 +647,15 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
>  			goto out;
>  	}
>  
> +	buf = kmalloc(to, GFP_NOFS);
> +	if (!buf) {
> +		ret = -ENOMEM;
> +		goto out;
> +	}

Why do you allocated and fill a separate buffer when you have the data in
the folio? You can just restore the data from the folio...

								Honza

> +	ret = ext4_read_inline_data(inode, buf, to, &iloc);
> +	if (ret < 0)
> +		goto out;
> +
>  	ext4_fc_track_inode(handle, inode);
>  	ret = ext4_destroy_inline_data_nolock(handle, inode);
>  	if (ret)
> @@ -654,6 +667,13 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
>  	} else
>  		ret = ext4_block_write_begin(handle, folio, from, to,
>  					     ext4_get_block);
> +	/*
> +	 * Block 0 is not mapped, so put the inline data back: a retry would
> +	 * find nothing to convert, and the data would survive only in the
> +	 * clean folio.
> +	 */
> +	if (ret)
> +		ext4_restore_inline_data(handle, inode, &iloc, buf, to);
>  	clear_buffer_new(folio_buffers(folio));
>  
>  	if (!ret && ext4_should_journal_data(inode)) {
> @@ -680,6 +700,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
>  		 */
>  		if (inode->i_nlink)
>  			ext4_orphan_del(NULL, inode);
> +		kfree(buf);
> +		buf = NULL;
>  	}
>  
>  	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
> @@ -697,6 +719,7 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
>  		ext4_write_unlock_xattr(inode, &no_expand);
>  	if (handle)
>  		ext4_journal_stop(handle);
> +	kfree(buf);
>  	brelse(iloc.bh);
>  	return ret;
>  }
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
