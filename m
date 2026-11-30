Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112921;
	b=1wuUeNIJYimFEO3xytev8/5MmyDXgDWjoK+vVUfgeXWDmvFlRO8NUG/eWzZlw4gTp8O2
	 G4uwYPSKKtwgNrcxLCS/t+2+zZnnImm8W9JNh3mpiFHaJR9YD5y5yrNl3vEHZpkNEgnD8
	 kj5QkDx3IYzbUEQR5S2OKsjHEjyvdAkD+IajP9q2dtiT6bITir/tHxAIQSWB2SZUJEpfP
	 NhGuebZbPjTX6ZwiyAH23sCQpGQsvvjMawoCUSTTWBZt9eKktq+wwmZqCMFuSJW8FgvYT
	 ZQcfFBAX04yxxPQqFqZ89WSk0QutaeZFmaM/4VkW40p56I0KEbqKq4ZZa14PWwnBKJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112921;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=pQNbyVNBjvjPRbQ1M83ZXHGssarpGlHTfj8TBA1Y0Yk=;
	b=B01ls2J9NfReeskVzDUZyPox94Iy9LAOzdGhJ1GrAh47H4hF7aqD6+YMY9Fm2QOzXyfc
	 lo6+zgIIS+ZGx07Q07fWvyzTud+5MM1xt9FNw0Gg7P/fSv4HEEGO5/Rf8HEbjsNXkxl61
	 bUD7Cib1AYIbS3mSyRt3llAzR2tfAxsGFy6NWWI4wZw3FEr0V4X+WQeFiUWXm09hoDmh3
	 y0OeHLNRaan2hy4LhWcMEGPt6vEDv8GxkvPcSiwG09dVTQNTXLKGNw4515q4WcjY3MhmX
	 bG0YxmnEAf5HOIKdbJiCRPnrbroMMCIyPVj6+q/NZ0nYCo/XgZnyepaVi1AvsWJwLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=nUOXgDxP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aWSC7ki1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=nUOXgDxP;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aWSC7ki1;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D54D606A320
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 08:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D54D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=nUOXgDxP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aWSC7ki1;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=nUOXgDxP;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aWSC7ki1
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 9ADBB1FB72;
	Tue,  1 Dec 2026 08:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796112918; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pQNbyVNBjvjPRbQ1M83ZXHGssarpGlHTfj8TBA1Y0Yk=;
	b=nUOXgDxPlj0mpkgay5tCcAL4WEGnsVbdJq19Jnhb3fo+kOLICJZ90/R9G99DRwi20cOJMp
	PuI726pxff22+wDPuM7kYv8h8vLFbfgCXMF6PqW9ceT1xzXsYYe47A63rapv/78hdllnQ9
	9WDsLVoH44RbmiaBjdVo2pknzR85vdM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796112918;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pQNbyVNBjvjPRbQ1M83ZXHGssarpGlHTfj8TBA1Y0Yk=;
	b=aWSC7ki1v/zXGuW50JTLxhN2GUIGE6wQTGsLAboXCRbvXovq6DCsesqFpze+T4uzae8vXx
	/438QqgW/b+60iBA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=nUOXgDxP;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=aWSC7ki1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796112918; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pQNbyVNBjvjPRbQ1M83ZXHGssarpGlHTfj8TBA1Y0Yk=;
	b=nUOXgDxPlj0mpkgay5tCcAL4WEGnsVbdJq19Jnhb3fo+kOLICJZ90/R9G99DRwi20cOJMp
	PuI726pxff22+wDPuM7kYv8h8vLFbfgCXMF6PqW9ceT1xzXsYYe47A63rapv/78hdllnQ9
	9WDsLVoH44RbmiaBjdVo2pknzR85vdM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796112918;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pQNbyVNBjvjPRbQ1M83ZXHGssarpGlHTfj8TBA1Y0Yk=;
	b=aWSC7ki1v/zXGuW50JTLxhN2GUIGE6wQTGsLAboXCRbvXovq6DCsesqFpze+T4uzae8vXx
	/438QqgW/b+60iBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 367AE134E9;
	Tue,  1 Dec 2026 08:15:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id sbs+AxaCDmtuRAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 08:15:18 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 09A3B513B8; Mon, 30 Nov 2026 17:23:42 +0100 (CET)
Date: Mon, 30 Nov 2026 17:23:42 +0100
From: Jan Kara <jack@suse.cz>
To: Xin Yin <yinxin.x@bytedance.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, 
	jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: mark extent tree block reads as metadata I/O
Message-ID: <dnmqtifsmub375d7i2aeglide3fth6s3cjr3pleoukpcymre5t@zgeu56d3xvi3>
References: <20261130080420.797601-1-yinxin.x@bytedance.com>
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
In-Reply-To: <20261130080420.797601-1-yinxin.x@bytedance.com>
X-Rspamd-Queue-Id: 9ADBB1FB72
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.cz:+];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,bytedance.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -11.51

On Mon 30-11-26 16:04:20, Xin Yin wrote:
> Extent tree lookups can issue synchronous reads under i_data_sem.
> A writer holding an active journal handle can wait for that lock,
> leaving journal commit waiting on I/O queued by blk-throttle under a
> low read limit.
> 
> Submit extent tree block reads with REQ_META so blk-throttle can dispatch
> the metadata promptly while still charging it to the issuing cgroup.
> 
> Signed-off-by: Xin Yin <yinxin.x@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/extents.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c..ec1ca2b90c7c 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -578,7 +578,7 @@ __read_extent_tree_block(const char *function, unsigned int line,
>  
>  	if (!bh_uptodate_or_lock(bh)) {
>  		trace_ext4_ext_load_extent(inode, pblk, _RET_IP_);
> -		err = ext4_read_bh(bh, 0, NULL, false);
> +		err = ext4_read_bh(bh, REQ_META, NULL, false);
>  		if (err < 0)
>  			goto errout;
>  	}
> 
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
> -- 
> 2.20.1
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
