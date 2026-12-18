Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587800;
	b=Owemm82PoiQFGfvXZ8MJJMww+tvk1F+wZzt4IbWuHR0wufYx+Kh5Tg8DQjxP/hENLPUk
	 8ADa5ENLsa0CkTzP3KcOpC2m87V8vtQXNpbUOs59xie76oZvxkWdf/zbxo1Rs2IOYZENu
	 qxTwnyEjCXhLgwS651Zt7nGdr9L8lUUTphtcs9RyUSiDYY/FUZTPNLvX7FZfD+qJ+3Akq
	 aUHMu7LvbfGl3cuvlb1K56dJ840eYMiKmxRU3cFWt7uNg2W4euOGS9p3MJlWqhil3boPW
	 5TBQkHgHRiQ6gTB9QHCZihZ5oNLNN+DvmzyLzmswASdg3PauqurlhpOR4QsiDLtBjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587800;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=2mwCRHHwJawJCDlRzr5oqX6x1hZ5UTvopVtXnTLM1n4=;
	b=HH1dotwC5x08G5K3oqw5j93PH8Kh0uZht3HY4eEeQb5ogicL4nLDFs8MqoNCxVy5hNbe
	 wuyJ+04loHlLGdh/iZS5u+asHNqfdXbM6MbFqU9906GD5dL1iE4VLHhx8uoX3Cr7q7twa
	 /JgyQzuTxAiG4apYuyMy/sh7cy63gYxhw7KHAqdu9yDgeYKVNU+q8Ka3Tv4gfvsZiTV0r
	 zBMkcwdi4pabUfPWgW1nv9jmtJKBKOskDcNUZK2Xvr5LcPy/XUwfRf/kZS956oYkh9j8j
	 npKrRMTaYxh54JEOIwRskg4U+T+2tCz6RlsGPTE5GC3/z/DpBUgI6NhdQb03WdTv5jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=KYKmBraZ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6u0jP5+X;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=KYKmBraZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6u0jP5+X;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66F9606A331;
	Fri, 18 Dec 2026 09:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A66F9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=KYKmBraZ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6u0jP5+X;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=KYKmBraZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6u0jP5+X
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 8E8861F460;
	Fri, 18 Dec 2026 09:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797587796; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2mwCRHHwJawJCDlRzr5oqX6x1hZ5UTvopVtXnTLM1n4=;
	b=KYKmBraZ35+4WAqiF6iqtnYPEdt+6QUAehgNqG+oCQ+/UO19ZvDn+TKP22N+/i2tW12ZTD
	jAGTojg9eZ4swDLtCO46jlz8fDWOkTW1Cw8reSET/Ya9Xpw83sdqqj538d0mfHKU2XTsuf
	ieYiTAIzksdUgR1+n9woW9wkyLJlEYE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797587796;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2mwCRHHwJawJCDlRzr5oqX6x1hZ5UTvopVtXnTLM1n4=;
	b=6u0jP5+XINgO3zcVh6RARTjHqBW6XxCkA/q7PUUX6gJBmEatcjPwv5jERf0ZO4j5er2O8b
	83B4dkFPa7HLcUDw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=KYKmBraZ;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=6u0jP5+X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797587796; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2mwCRHHwJawJCDlRzr5oqX6x1hZ5UTvopVtXnTLM1n4=;
	b=KYKmBraZ35+4WAqiF6iqtnYPEdt+6QUAehgNqG+oCQ+/UO19ZvDn+TKP22N+/i2tW12ZTD
	jAGTojg9eZ4swDLtCO46jlz8fDWOkTW1Cw8reSET/Ya9Xpw83sdqqj538d0mfHKU2XTsuf
	ieYiTAIzksdUgR1+n9woW9wkyLJlEYE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797587796;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2mwCRHHwJawJCDlRzr5oqX6x1hZ5UTvopVtXnTLM1n4=;
	b=6u0jP5+XINgO3zcVh6RARTjHqBW6XxCkA/q7PUUX6gJBmEatcjPwv5jERf0ZO4j5er2O8b
	83B4dkFPa7HLcUDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 84FC11348F;
	Fri, 18 Dec 2026 09:56:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id W1IxH1QDJWsHbAAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 09:56:36 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 1A4821921FD; Fri, 18 Dec 2026 10:56:36 +0100 (CET)
Date: Fri, 18 Dec 2026 10:56:36 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH v2 02/12] ext4: continue EXT4_IOC_GET_ES_CACHE after a gap
Message-ID: <ujkyclojmvbzm5ywxjclix5av7ufceixvxzb4mb2pk6xeoed7o@lt5qp2tpuava>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-2-2ee947d01c84@kernel.org>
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
In-Reply-To: <20261217-work-fiemap-kbuf-v2-2-2ee947d01c84@kernel.org>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.com:email];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 8E8861F460
X-Spam-Flag: NO

On Thu 17-12-26 11:12:36, Christian Brauner wrote:
> ext4_fill_es_cache_info() skips the gaps between cached extents but
> reports nothing if the block it starts at isn't cached. So callers such
> as filefrag -E that continue after the last extent they got never see
> anything after the first gap that follows the last extent of a call.
> 
> Let ext4_es_lookup_extent() also return the start of the next cached
> extent when the lookup misses and continue there. We do that under the
> same lock as the lookup so the walk can't go backwards even if the
> extent status tree changes concurrently.
> 
> Fixes: bb5835edcdf8 ("ext4: add new ioctl EXT4_IOC_GET_ES_CACHE")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

...

> @@ -1157,6 +1160,10 @@ int ext4_es_lookup_extent(struct inode *inode, ext4_lblk_t lblk,
>  			*pseq = EXT4_I(inode)->i_es_seq;
>  	} else {
>  		percpu_counter_inc(&stats->es_stats_cache_misses);
> +		if (next_lblk) {
> +			es1 = __es_tree_search(&tree->root, lblk);
> +			*next_lblk = es1 ? es1->es_lblk : 0;
> +		}
>  	}

This will end up walking the tree twice if the block isn't found in the
tree. I'd just use __es_tree_search() for the lookup in
ext4_es_lookup_extent() (which nicely deduplicates the code) and then you
don't have to lookup for the second time just to fill in next_lblk...

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
