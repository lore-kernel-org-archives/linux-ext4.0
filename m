Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420172;
	b=vwPGPlBVQaW4/neTjF8X8E+KhXe7NcdlAgCjiBZ4pTaQWmtzG79Y3kwQT3CRB+wSK3gr
	 2npyT3OXvelDZOkxYwf/uLktQzH2r3Mk7kHFmN9KtJI2e7pe3ltj9U+xwlZmCJU0YZoOk
	 +f3HW8615KGO6G7Fwb4+S4EdcAOY1RZgBz+IZITX9LCiOOvj9H01TDxUg3tzUst1/49Rg
	 XCIkHkdYuUvFsUkoJ16FwKiG+X7FOjFsY5mvYlcZGb2UAmQkCWNxlzgzftVgTYQBpTNla
	 Yn8I7+wc5NgeZxJOh4QkKXFW7M2CZyoIi0mrrewGjwhlj53gcGxofj51vdlvJbs+JLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420172;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=0uHZylmg6oMLYJEpOHGB4y+hfLjiF8TV/uBzV1ZakQ0=;
	b=xrUHCxpJvhAA9PJNcJmKjRTiupwVlY29sD+GEXQzTbJOAl9pk9rCXvSLhZ5bbzbKdiDo
	 d4Wh3l1RV+SFtz0bcVv7vX4jlWe77O8ZXX+nwT/6bFRsp5mco6Ri14xFMmCjYdKvahl4N
	 mVl13ZRDyipl/+t7wkJHLpw9MWnS4rLrKWdec6e7bmoQGez4Jr7gm2Ay3T3r3PWyFuOV3
	 hQiy5svVnc5PK9T4Z3DqyXPsbTprHrAusK1tzBmR3VEzHtN3FnvS5U3FNFByiKaZZ8c0H
	 pMCtvXyNXJQmSSSQm9KvJSrSAe3lQ4kVKBNleuEUzxEfFoD+Xgig5c2PK9z+lxX8CmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cUYqpouV;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gFoyjiN2;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cUYqpouV;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gFoyjiN2;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE6A606A322;
	Wed, 16 Dec 2026 11:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE6A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cUYqpouV;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gFoyjiN2;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cUYqpouV;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gFoyjiN2
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 2C58F1F799;
	Wed, 16 Dec 2026 11:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797420170; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0uHZylmg6oMLYJEpOHGB4y+hfLjiF8TV/uBzV1ZakQ0=;
	b=cUYqpouVQOfzWf2PURbimONePb1QbaPix7vXSJHXzN+huGRb6YvFgMcX3Wd7ykrm1MI0ZT
	Y+il276PotZkvM7lST3tJN6+2vpbKFaYNa/woUUNGZybxR3jzfqX9i+RuRTEWwcdItxTf9
	7ro28LvZNLP2JGPGzC+F7h7myIlLnqg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797420170;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0uHZylmg6oMLYJEpOHGB4y+hfLjiF8TV/uBzV1ZakQ0=;
	b=gFoyjiN2LoN6JTRLbdkKQSfQcHCTHyRNdfhOPOx0sPUrvfBqaTJEWr/lWluK6IAfwGb0PM
	V2oLUPF6emmMc+Aw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=cUYqpouV;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=gFoyjiN2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797420170; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0uHZylmg6oMLYJEpOHGB4y+hfLjiF8TV/uBzV1ZakQ0=;
	b=cUYqpouVQOfzWf2PURbimONePb1QbaPix7vXSJHXzN+huGRb6YvFgMcX3Wd7ykrm1MI0ZT
	Y+il276PotZkvM7lST3tJN6+2vpbKFaYNa/woUUNGZybxR3jzfqX9i+RuRTEWwcdItxTf9
	7ro28LvZNLP2JGPGzC+F7h7myIlLnqg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797420170;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0uHZylmg6oMLYJEpOHGB4y+hfLjiF8TV/uBzV1ZakQ0=;
	b=gFoyjiN2LoN6JTRLbdkKQSfQcHCTHyRNdfhOPOx0sPUrvfBqaTJEWr/lWluK6IAfwGb0PM
	V2oLUPF6emmMc+Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1B8DC13408;
	Wed, 16 Dec 2026 11:22:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id u7DvA4p0ImvdYgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 11:22:50 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id C409611EB62; Wed, 16 Dec 2026 12:22:45 +0100 (CET)
Date: Wed, 16 Dec 2026 12:22:45 +0100
From: Jan Kara <jack@suse.cz>
To: Diangang Li <diangangli@gmail.com>
Cc: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	tytso@mit.edu, linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Diangang Li <lidiangang@bytedance.com>
Subject: Re: [PATCH 1/2] writeback: export wakeup_flusher_threads_bdi()
Message-ID: <m4b2keentheh2ef24piawe37b5imqypfwdco25wyutsvakxsjq@6ehwxsm2bws5>
References: <20261207141250.120253-1-diangangli@gmail.com>
 <20261207141250.120253-2-diangangli@gmail.com>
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
In-Reply-To: <20261207141250.120253-2-diangangli@gmail.com>
X-Rspamd-Queue-Id: 2C58F1F799
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-9.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DBL_BLOCKED_OPENRESOLVER(0.00)[bytedance.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.cz:email,suse.cz:dkim]
X-Spam-Level: 
X-Spam-Score: -9.21

On Mon 07-12-26 22:12:49, Diangang Li wrote:
> From: Diangang Li <lidiangang@bytedance.com>
> 
> Ext4 needs to kick asynchronous writeback on its backing_dev_info from
> ext4_nonda_switch() without waiting on try_to_writeback_inodes_sb().
> Export wakeup_flusher_threads_bdi() with EXPORT_SYMBOL_GPL() for it.
> 
> Signed-off-by: Diangang Li <lidiangang@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/fs-writeback.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 15260cf2a29b..4953d46e999e 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -2557,6 +2557,7 @@ void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
>  	__wakeup_flusher_threads_bdi(bdi, reason);
>  	rcu_read_unlock();
>  }
> +EXPORT_SYMBOL_GPL(wakeup_flusher_threads_bdi);
>  
>  /**
>   * filemap_dontcache_kick_writeback - kick flusher for IOCB_DONTCACHE writes
> -- 
> 2.39.5
> 
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
