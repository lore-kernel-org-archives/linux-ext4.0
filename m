Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057199;
	b=tHwzW3hZsnY98hyQvELNH6uoSA17lhyNVdmez7uXon242oU4E1YRh3lcPKSazG1egtTV
	 hby7O1CnSU+DFBCVuGZjC9JaNFbfvjEXhP/7eK9xyTcHK/+7aPg0x4kmAVZaabkQSl1EP
	 UyPLiFPGgrWyA4cU/rMvrOCQ+Vs736Vx2MEPg6DupC3E9P9nRLBKb7n9Uk1tR4r9fSYax
	 SGttArrI2AUf+cmBTMsyU9cRZ5RTLC+cn7NtQWvQXmW5Vv0YgDQgGK/3G4u7ww82CYWJ+
	 7PkOGijxE0SJsZeJieFSPoYAQkEP/m5yQQlaNF4N5LaVbLFk2I7BeDkkKFTJe/ZQDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057199;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=pgwuIRzG0IMUn5wMseAgHuyRD6H0NE7W8m8mOnitkow=;
	b=ouwQBTZbk15FpFdOFgpeXSxWnH5ZnqloPL7GDg9ZDePCa6YTn1QsAxCByy7gPt1hqEzR
	 QV6PJ28qWmmDz8qr2cseG3ilNd/Ph2x3x24LTwGhLLJt2J5/wPj5+YQrDTkvdfkZvQ+we
	 FlrbTdhw20sNxZV91LD4l8sfSNs8sWaj7lA1KKvaK1nBcuF0qCRhNh59sR4ZNifbs20YT
	 KZyAKAn67y4IGsjL4JZ0l+pKq7E3h3zE+khqdiNvP3LfvS7T0aL57duDCPC5eD+R/UKzU
	 iPL2ySwWKQI/v6XRwXtClljbHI3z2kEMpr/hK1Prr55GwClCmVjtDn300/xfRm6HxTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=T9KR5PLR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UHeVInw4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bDeTdYRf;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2frM3z39;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDF0606A320;
	Mon, 30 Nov 2026 16:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDF0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=T9KR5PLR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UHeVInw4;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bDeTdYRf;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2frM3z39
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A203D1FB72;
	Mon, 30 Nov 2026 16:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796057196; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pgwuIRzG0IMUn5wMseAgHuyRD6H0NE7W8m8mOnitkow=;
	b=T9KR5PLRUVa42hAbdtJazjcLlSqyySmhE1lwwKhoCZqSTBGR0eUk9LWA/rECxC47AMDZdY
	NA6LHcpnpTQPcqU3TopZvht8iDW3YyHYuTnz6tDrkTYbhuQ5IKKP6mJniO7xvlAMT6LhGf
	WGtI4jmGhvu+xBq6c3h8r6SduUDtGWY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796057196;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pgwuIRzG0IMUn5wMseAgHuyRD6H0NE7W8m8mOnitkow=;
	b=UHeVInw4rr6mjJ33y1sWJI02HLlAcTTI8sVm7U3XxWyvccyKxiRO9yYety1x4D1njfeDWy
	2JGSVIp5KiL9LhDQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=bDeTdYRf;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=2frM3z39
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796057195; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pgwuIRzG0IMUn5wMseAgHuyRD6H0NE7W8m8mOnitkow=;
	b=bDeTdYRf3Y89Et7RpOTrJmPYEuzpNlQKTNk/GAT2iauK7XUApHqn8dIfactshRKZWKTw60
	PSl4UmG7SRDj5Gayl4S8FWZP8NnNuQmzHLnrMDn0g43SpLnYiUxM+a/Hk3+Dqlg8tvkX9/
	EjU6cP+GI1bhSyIzv2+XO6TyDusHZyo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796057195;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pgwuIRzG0IMUn5wMseAgHuyRD6H0NE7W8m8mOnitkow=;
	b=2frM3z39im+9m6DqvGtuoZ+CVT55MpYUVgbc8Z3PnIlltFE9cO8mCXT49W1fO2VZYHfHUp
	S57N7/cmvW4A+vBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DD48013326;
	Mon, 30 Nov 2026 16:46:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xrQfKmaoDWsVIwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 16:46:33 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id E3EB0513C9; Mon, 30 Nov 2026 17:40:11 +0100 (CET)
Date: Mon, 30 Nov 2026 17:40:11 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
	linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 1/4] ext4: don't lose the result of ext4_ext_migrate()
Message-ID: <wghc5wxhtznco7yu6ukivgxcpkrhrguyh5f664dzsudcxrumla@2odzbwvtoart>
References: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
 <20261130-work-ext4-setflags_migrate-v1-1-80f1875cfadc@kernel.org>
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
In-Reply-To: <20261130-work-ext4-setflags_migrate-v1-1-80f1875cfadc@kernel.org>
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: A203D1FB72

On Mon 30-11-26 14:22:13, Christian Brauner wrote:
> Since commit a413036791d0 ("ext4: Provide function to handle transaction
> restarts") ext4_ext_migrate() overwrites its result with the return
> value of the final ext4_journal_ensure_credits(). So if building the
> extent tree fails, e.g., with ENOSPC, or ext4_ext_swap_inode_data()
> returns EAGAIN because a block got allocated in the meantime, we report
> success and the inode stays block mapped. And if the handle had to be
> restarted we return 1 to FS_IOC_SETFLAGS and EXT4_IOC_MIGRATE.
> 
> Keep the result of the migration and only return the error of the
> credit check if nothing else failed.
> 
> Fixes: a413036791d0 ("ext4: Provide function to handle transaction restarts")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Good catch. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/migrate.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ext4/migrate.c b/fs/ext4/migrate.c
> index 09931d3ba2c6a..be48456fa76f3 100644
> --- a/fs/ext4/migrate.c
> +++ b/fs/ext4/migrate.c
> @@ -410,7 +410,7 @@ static int free_ext_block(handle_t *handle, struct inode *inode)
>  int ext4_ext_migrate(struct inode *inode)
>  {
>  	handle_t *handle;
> -	int retval = 0, i;
> +	int retval = 0, err, i;
>  	__le32 *i_data;
>  	struct ext4_inode_info *ei;
>  	struct inode *tmp_inode = NULL;
> @@ -567,9 +567,12 @@ int ext4_ext_migrate(struct inode *inode)
>  	}
>  
>  	/* We mark the tmp_inode dirty via ext4_ext_tree_init. */
> -	retval = ext4_journal_ensure_credits(handle, 1, 0);
> -	if (retval < 0)
> +	err = ext4_journal_ensure_credits(handle, 1, 0);
> +	if (err < 0) {
> +		if (!retval)
> +			retval = err;
>  		goto out_stop;
> +	}
>  	/*
>  	 * Mark the tmp_inode as of size zero
>  	 */
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
