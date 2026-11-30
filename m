Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057216;
	b=MQ1Obd9VVz13pQ46ibyflXvUw7mifrq7FC9zCIXfQmCyZncqn1uCU5fm7dggnhK7cJnE
	 HQN5wjF/zWUMqZC8M498HJAibkYSV/RVbPXktb0t0ewfU68fm2d1SYcMzsFiEvId1vGmO
	 XfTo5m/iFgDZRdmvJdjtq8aPM/rFs67sLGEdz1rHaL/BGI7hJRhyp2ow6HQ448bkOUYqR
	 tR0uvt40Q6m2ASAseCCQIREY7pwwI5uQ1IskgBIIWfoEVVVgCqFoef5VpeKubuCyIM0kj
	 U5FreIhqahACOf5TNwoTjW1dUJHSh+aqEs8mnt2ImhMw/oc2B/RzvpUlz6X0gnhVsFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057216;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=ryLUUdtZHP1470+amR1nsw4D2sarT8IjPzDaoXvE9kw=;
	b=rg0cB8eh6gp3vRHAUpgVVFJsaeEScyeVhWYbeNPK1oCxCVo7x4uI+C85ppemAtRqqmSx
	 Kh3GRd17NC/xrmleCyCL4MZ1fXJW40iAcvfAJp4079UDl2mpKFmTNlAYqzOctSxtt+Kui
	 9V7FqhDWHvSM+pcFgo0TYOy+/5Wg0VNtfC06h1/+p2GhqDICuKgLz6MgwNRbgijHRYyQO
	 AndwPoXP5o/d5B+ETik/1pVdUUpV7ji2nIEonrINb7irh+DZEfiZFhBCOiiXcfpm2rH1M
	 bfrlTEwyf5uJLnJIVYKAZLuPOvakRKLOiT/Thv5pB2SBR3f5JBKeAfRDa3m/Cn7rOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vKa8+K6t;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/y6Tsi5f";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vKa8+K6t;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/y6Tsi5f";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31541606A320;
	Mon, 30 Nov 2026 16:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31541606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vKa8+K6t;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/y6Tsi5f;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vKa8+K6t;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/y6Tsi5f
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0E18F2298B;
	Mon, 30 Nov 2026 16:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796057214; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ryLUUdtZHP1470+amR1nsw4D2sarT8IjPzDaoXvE9kw=;
	b=vKa8+K6tRaKkSqmIs+8z1p2P7uuNcoHe9YfLMuOrz4ato/hyN0XvRkBKaM9E9NTV8B0xSh
	JN/TwK7ji+FFHb3dYwgZZdjHA34nD9NfTNtoMZU1n0lwfb+fQHpdu9L8JtEnRZ0T1RapdP
	AVL7SgyuGJ4c9SdQWGTBj6pBxmBdIrM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796057214;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ryLUUdtZHP1470+amR1nsw4D2sarT8IjPzDaoXvE9kw=;
	b=/y6Tsi5ftWB3JD3G2yvHvVTizHW0jymiwUD0FN2EDohp2Xd6TGUqt/wJu1MzSz7P3Z3bvK
	/6r/KUd6Bl+1SrBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=vKa8+K6t;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="/y6Tsi5f"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796057214; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ryLUUdtZHP1470+amR1nsw4D2sarT8IjPzDaoXvE9kw=;
	b=vKa8+K6tRaKkSqmIs+8z1p2P7uuNcoHe9YfLMuOrz4ato/hyN0XvRkBKaM9E9NTV8B0xSh
	JN/TwK7ji+FFHb3dYwgZZdjHA34nD9NfTNtoMZU1n0lwfb+fQHpdu9L8JtEnRZ0T1RapdP
	AVL7SgyuGJ4c9SdQWGTBj6pBxmBdIrM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796057214;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ryLUUdtZHP1470+amR1nsw4D2sarT8IjPzDaoXvE9kw=;
	b=/y6Tsi5ftWB3JD3G2yvHvVTizHW0jymiwUD0FN2EDohp2Xd6TGUqt/wJu1MzSz7P3Z3bvK
	/6r/KUd6Bl+1SrBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1944813326;
	Mon, 30 Nov 2026 16:46:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id nAQ+LWuoDWsoIwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 16:46:53 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 0D0FC513BE; Mon, 30 Nov 2026 17:31:00 +0100 (CET)
Date: Mon, 30 Nov 2026 17:31:00 +0100
From: Jan Kara <jack@suse.cz>
To: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: retry inline data conversion on -EAGAIN
Message-ID: <wyclcekhy4uoqsd4htwgg2xnoruedkqq6odmimazjufd223xxg@xcnqiojheqsu>
References: <20261130094048.1869586-1-petr.vanek@e2b.dev>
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
In-Reply-To: <20261130094048.1869586-1-petr.vanek@e2b.dev>
X-Rspamd-Queue-Id: 0E18F2298B
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email,suse.cz:dkim,suse.cz:email];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,kernel.org,vger.kernel.org];
	RCPT_COUNT_SEVEN(0.00)[11];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -11.51

On Mon 30-11-26 10:40:48, Petr Vaněk wrote:
> Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
> during allocating blocks") made ext4_block_write_begin() return -EAGAIN
> when it cannot extend the handle, and taught its callers in inode.c to
> retry.  ext4_convert_inline_data_to_extent() was missed and passes the
> error to write(2).  It always needs the extension, because its handle is
> sized before the inode has an extent tree, so with nodelalloc a write
> that converts inline data fails with EAGAIN when a commit starts.
> 
> Retry on -EAGAIN like the other callers.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
> Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
> Cc: stable@vger.kernel.org

Thanks. The patch looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Found while checking a review comment on "ext4: convert regular file
> inline data through the page cache", which has the same gap.
> 
> Reproduced in QEMU (x86_64, 4 CPUs) on a 1k-block filesystem with a
> 1 MiB journal, mounted with nodelalloc: 8 threads create a file, write
> 42 bytes and then 300 bytes at offset 100, while another thread loops on
> sync().  In each of three 20-second runs, write() failed with EAGAIN
> about 300 times on e2c4c49dee64 and never on its parent.  With this
> patch it never failed, and every file read back intact.  The ext4 KUnit
> suite passes.
> 
> After a failed attempt the error path has already dropped the inline
> data, so the retry continues from the data in folio 0, as the existing
> ENOSPC retry does.
> 
> This patch was developed with the help of an AI coding assistant
> (Claude Opus via OpenCode).  It analysed the bug, wrote the fix, the
> changelog and the reproducer; I reviewed the change and the test
> results.
> 
>  fs/ext4/inline.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index acdc65ce4796..274cc96daec7 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -682,7 +682,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
>  			ext4_orphan_del(NULL, inode);
>  	}
>  
> -	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
> +	if (ret == -EAGAIN ||
> +	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
>  		goto retry;
>  
>  	if (folio)
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
