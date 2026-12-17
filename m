Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515429;
	b=Cr8Ad/25y8QRgsPqNOfDvXKgSB5pvmwhF2QpM8vcwy2y5CTefCZUcEQpz8xqX1R09PZr
	 7drqvHUcv2G9fYi52JDIHr+TE9elg+H1C8yGbrJ8iuOZTaz+HF9j12Nhc8wjpaWUMF2SQ
	 PAhSt8qb00/oQIhIVx1CmVqYFAdOAHwkohSu+elU8YWOggUiQWvaFvD+Vz+RdaBptXI2M
	 YxJ1nNUL6IivjcDFbk5tW9zhL/dzVX/DWy7IF9CySiCHp2TcTKkS73WthM6UgCULm5MXA
	 WbeFROlnbk/5Odp421kyjwMdDfxORZIiC1HQo5KACYpPe5krCrwfoC1aablFD9kWhhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515429;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=auPRn///y4JqojcgGObz/alkHE+DmIxtQOhVp6J4poA=;
	b=l3Vu0zeTSuw24KuPfFeqGtzQ5NJYN0JgDXzOfWQdPN1N7tiERnD4QeZdJjMXZwWptlOO
	 lLFF8YDN8BqMxwgKSmWTV1W3OHM5N8fvEjPnb4hb4q3LPU/FQgoOK5lpbryXs8BfXWKfq
	 4797aEGjRIx8n625DSoeNvpH3WRW4krK9e6xnnotDBJpFGQAHbVT4K7bteObmaALd25w7
	 6CZK4jY7oZm3DVYTgZpYFIj8KjXAx7X9MZDS3DizXnaxHgme7NoZPMbtljHVdxF2OlkSq
	 ydBISNgBxphbd7QUpdC3MM4Frw11UEMnL8ZWspOeNryUKji3SrWwbHhvx+uyPZ2Z6Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uoLh0pfp;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c8JDQqQS;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uoLh0pfp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c8JDQqQS;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49712606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 13:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49712606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uoLh0pfp;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c8JDQqQS;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uoLh0pfp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c8JDQqQS
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6E86222337;
	Thu, 17 Dec 2026 13:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797515425; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=auPRn///y4JqojcgGObz/alkHE+DmIxtQOhVp6J4poA=;
	b=uoLh0pfp7c2BPXqKWHUYwjm5S32dW6hh7AEoenaNtyCwZ6V0SDEpTofvHm4Qev+TTMDA58
	xFpiaf1kBWoV3htRy1tOm2DrNJGtscWFNwjQitdTADKNrBGJZb3TuKG17Mk2ho8HlyKcvA
	xAB7X2wvRimppcsWVChDOL/686/sBM4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797515425;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=auPRn///y4JqojcgGObz/alkHE+DmIxtQOhVp6J4poA=;
	b=c8JDQqQSvQxKoOh8FL7YC04LP4yrjrMdqUkCnETn7NEYOH0AZrMhqmjIsfKxBjEOTr+cJK
	h11OHVK6fihP3BAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=uoLh0pfp;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=c8JDQqQS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797515425; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=auPRn///y4JqojcgGObz/alkHE+DmIxtQOhVp6J4poA=;
	b=uoLh0pfp7c2BPXqKWHUYwjm5S32dW6hh7AEoenaNtyCwZ6V0SDEpTofvHm4Qev+TTMDA58
	xFpiaf1kBWoV3htRy1tOm2DrNJGtscWFNwjQitdTADKNrBGJZb3TuKG17Mk2ho8HlyKcvA
	xAB7X2wvRimppcsWVChDOL/686/sBM4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797515425;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=auPRn///y4JqojcgGObz/alkHE+DmIxtQOhVp6J4poA=;
	b=c8JDQqQSvQxKoOh8FL7YC04LP4yrjrMdqUkCnETn7NEYOH0AZrMhqmjIsfKxBjEOTr+cJK
	h11OHVK6fihP3BAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3722B13408;
	Thu, 17 Dec 2026 13:50:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id tNaxCqHoI2sScwAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 13:50:25 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id D1FFB190935; Thu, 17 Dec 2026 14:50:24 +0100 (CET)
Date: Thu, 17 Dec 2026 14:50:24 +0100
From: Jan Kara <jack@suse.cz>
To: Yifei Chu <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, 
	Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v5] ext4: don't lose the split error when restoring the
 extent length
Message-ID: <gggpcyqotlsv77af2exbt6ym3x3qkqs7q3z5ahwdzqiwupv32p@6rnzyqt5pgrg>
References: <20261216115507.997320-1-yifeichu24@gmail.com>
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
In-Reply-To: <20261216115507.997320-1-yifeichu24@gmail.com>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 6E86222337
X-Spam-Flag: NO

On Wed 16-12-26 11:55:07, Yifei Chu wrote:
> ext4_split_extent_at() truncates the extent and journals it before
> inserting the second half. When that first ext4_ext_dirty() fails, it
> restores the extent back and calls ext4_ext_dirty() again. Since we
> reuse err here, a successful ext4_ext_dirty() here can overwrite the
> original error and return success to the caller even though the extent was
> not split.
> 
> Fix this by using a dedicated variable for the 2nd ext4_ext_dirty()
> call.
> 
> Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

Frankly, instead of introducing yet another error variable into
ext4_split_extent_at() I'd just remove fix_extent_len: label and do:

        err = ext4_ext_dirty(handle, inode, path + depth);
-       if (err)
-               goto fix_extent_len;
+	if (err) {
+		ex->ee_len = orig_ex.ee_len;
+		ext4_ext_dirty(handle, inode, path + depth);
+		goto out;
+	}

								Honza

> ---
> Changes in v5:
>  - shorten the commit message and drop the error-precedence reasoning
>  - remove the comment added to fix_extent_len
>  - split the fix out of the series; the kunit coverage will be sent
>    separately, as suggested in review
> 
>  fs/ext4/extents.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 125f628..e31297f 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3200,6 +3200,7 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>  	struct ext4_extent *ex2 = NULL;
>  	unsigned int ee_len, depth;
>  	int err = 0, insert_err = 0, is_unwrit = 0;
> +	int restore_err;
>  
>  	/* Do not cache extents that are in the process of being modified. */
>  	flags |= EXT4_EX_NOCACHE;
> @@ -3289,7 +3290,9 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>  
>  fix_extent_len:
>  	ex->ee_len = orig_ex.ee_len;
> -	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
> +	restore_err = ext4_ext_dirty(handle, inode, path + path->p_depth);
> +	if (restore_err)
> +		err = restore_err;
>  out:
>  	if (err || insert_err) {
>  		ext4_free_ext_path(path);
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
