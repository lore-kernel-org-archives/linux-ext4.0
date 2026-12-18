Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592950;
	b=TvUVNfc0FFkqUkoVkqf/+HjZuViH2hIkbnnL+A5UOXeFIms75JMDRga+H6ZV4LTNrFas
	 GTN44LwY9ELPb8tvf6vPvJHOhPy4mnjWfjgHlIaHEj4gBf+OHTv9tzSlwRNcuKKqp799A
	 mGnMxRDUm6vy5/HZ/saau+HnsF3nY9dpTrxLz3M94E/VbKJuukma08WoeiX2QANm7rcA+
	 w/HiduGA/K32Wwy+lGeJik0VXrvN2tRWWA+0JOYGxpkAvl0Z28RX1VtqllwyuFW61pGaq
	 VXxy7d18xF+ZQf22aQN23DnweELbAhLzSG799FWdzFEZdepA6glh00XvHkQ9bep8TTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592950;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=+wHrfxZ3jxBxZ0mFvjtzEk1wnJe0LiSv5H7uKMMOyZU=;
	b=FBUKfgLyWIhkM5ynt9gVpW0bLVmlj6ST2jA7rgFx0LkUCBVp8GL4r7gBsqoIZ1JTIHtf
	 GATw3ZXtJyOvUX9pctEPBAcxT5blY77sdid2H7cR+vslZVM4t2/KTSCH1yrIRF+mRGkjD
	 LTBXDoWBXBv2sHs4RqKVlcGtf0SXEKjrfPf63FonwG2XZYdAk9tNrYMdfbAjBWVCUBJQb
	 PjjkOPR983jbgfqT5cmhxwz5NUL6rhwfngYQhjsEfdakxfwYZPf4iFAIEYsM8kOfQUmHf
	 E2J3jCoY9EF5ySozO4gcFIZKNOiW2eqQjL+/EkpMH2rpQ0cL+yMuUer/j891Y5IPtSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DoVK44Hp;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LHMdlFVg;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DoVK44Hp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LHMdlFVg;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B54606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 11:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B54606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DoVK44Hp;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LHMdlFVg;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DoVK44Hp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LHMdlFVg
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4A7F91F74D;
	Fri, 18 Dec 2026 11:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797592947; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+wHrfxZ3jxBxZ0mFvjtzEk1wnJe0LiSv5H7uKMMOyZU=;
	b=DoVK44HppGmxgTJdAUJJS844nTjRgd2tANMYiYFpoTmxwEmUTSQcPa87SLrnLSLreHTEAE
	g4x5dC7rgSdXAyKbkv+mkF4UrtV6+kPaRAp+/R3Le/09cqLc4V2CI5zolEVXRYvblaVIRS
	gUuMU9quzQ62MDrbJ6bXZKjKZvL//qI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797592947;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+wHrfxZ3jxBxZ0mFvjtzEk1wnJe0LiSv5H7uKMMOyZU=;
	b=LHMdlFVgCC3pRJqj7Cu1EQQzy0QoX3fpxzEYIO8MUomnLJSGVF9QkzApnnaSzFAyy59hYx
	W+dtC2HbNXNOxgAw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DoVK44Hp;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=LHMdlFVg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797592947; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+wHrfxZ3jxBxZ0mFvjtzEk1wnJe0LiSv5H7uKMMOyZU=;
	b=DoVK44HppGmxgTJdAUJJS844nTjRgd2tANMYiYFpoTmxwEmUTSQcPa87SLrnLSLreHTEAE
	g4x5dC7rgSdXAyKbkv+mkF4UrtV6+kPaRAp+/R3Le/09cqLc4V2CI5zolEVXRYvblaVIRS
	gUuMU9quzQ62MDrbJ6bXZKjKZvL//qI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797592947;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+wHrfxZ3jxBxZ0mFvjtzEk1wnJe0LiSv5H7uKMMOyZU=;
	b=LHMdlFVgCC3pRJqj7Cu1EQQzy0QoX3fpxzEYIO8MUomnLJSGVF9QkzApnnaSzFAyy59hYx
	W+dtC2HbNXNOxgAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4291F1348F;
	Fri, 18 Dec 2026 11:22:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id GVw7D3MXJWvuQQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 11:22:27 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id D67E519223E; Fri, 18 Dec 2026 12:22:26 +0100 (CET)
Date: Fri, 18 Dec 2026 12:22:26 +0100
From: Jan Kara <jack@suse.cz>
To: Yifei Chu <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, 
	Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v6] ext4: don't lose the split error when restoring the
 extent length
Message-ID: <7uc4qdozckfkeetfghvnhszm3kuk2vgcn7zzkv5l7gmbvl5q5y@ejon7axkiauv>
References: <20261217174334.1082289-1-yifeichu24@gmail.com>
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
In-Reply-To: <20261217174334.1082289-1-yifeichu24@gmail.com>
X-Rspamd-Queue-Id: 4A7F91F74D
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.01

On Thu 17-12-26 17:43:34, Yifei Chu wrote:
> ext4_split_extent_at() truncates the extent and journals it before
> inserting the second half.  When that first ext4_ext_dirty() fails, it
> restores the extent back and calls ext4_ext_dirty() again.  Since we
> reuse err here, a successful ext4_ext_dirty() here can overwrite the
> original error and return success to the caller even though the extent was
> not split.
> 
> Fix this by restoring the extent length inline when the first
> ext4_ext_dirty() fails.  This keeps the original error instead of
> overwriting it with the result of the second ext4_ext_dirty().
> 
> Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
> ---
> Changes in v6:
>  - drop the fix_extent_len label and restore the extent length inline,
>    as suggested by Jan Kara
...

> @@ -3287,9 +3290,6 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>  	if (err)
>  		goto out;
>  
> -fix_extent_len:
> -	ex->ee_len = orig_ex.ee_len;
> -	err = ext4_ext_dirty(handle, inode, path + path->p_depth);

Err, you should have dropped the label but the code should stay. The
above code needs it...

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
