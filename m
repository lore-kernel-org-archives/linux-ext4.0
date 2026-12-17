Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520468;
	b=bdk5mVD2CiVz0Yrc5En1kM7bODcemSPEFse4LJCb0xxy+AJWmDMZ6EJBfXhLQM1Qh84d
	 BzGEjFUT50LoySvIX2k+Q4ncqD5etT5s2xCNUS0azBXgreYM1MbnMSP4k62uBRL0GJnw+
	 YuRHUyz5hBr0QjRPYs3KYaNR979gR4lZVvPKj3lSBEpl0hlgvtLeJ7YBwkf7QIq27pyqX
	 R3PJ+RtWcOuxK6JvuIBECvjRuYTtUDaxtE5jwfbqRB+3u77Ns45W5fuGxzEYpsL4gcERD
	 J0rl6/XMqP6tzLgcLFRol49EK1eVqfYREGauUBnfrhZxQYs1IdHxiPnR56kfCkkYLZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520468;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=cmSRfc3OEKyDqPZQmb7QBnxZRz0QG+MMsqZXu5yInXM=;
	b=1UcI29cwrp1j+nYPXeOHbGR1q0hARwwgEpXEOmyGMlkiAnejP7c6OvcAZC/MhrMxK/15
	 d/NTz9dSJ2cazoYZ8KRYEWoXNi55ehAIfFfJyrHooo0QlpQS10aZCpwwf1OXVxLURa4Zu
	 pN3OZT+pANNOQ/nhvkiavzYZAp9JKzQ+H6KsATe9gFd7cbi3tioYakIhSwhfsD9TLU3hT
	 GV7d4N8+qnUG9r7MIf5HIUiUUWyNseV/HctZUcs1FqNGzHtsN/KC30VGodXJEZdQBb4we
	 6U3HOHdsMLPh/WNoQ5ZbRc8LeYNbTZSS/UPWdyXEdKtmX/mAtv8dIp2WJqUK+VcP0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=l2kLRYNy;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lHclsjwO;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=l2kLRYNy;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lHclsjwO;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F47606A31D;
	Thu, 17 Dec 2026 15:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=l2kLRYNy;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lHclsjwO;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=l2kLRYNy;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lHclsjwO
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9594821EBE;
	Thu, 17 Dec 2026 15:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797520464; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cmSRfc3OEKyDqPZQmb7QBnxZRz0QG+MMsqZXu5yInXM=;
	b=l2kLRYNyzHypYep7wgKuIPipjq455zxtbzL32imB6DsriXDazPy2/milbGOFzcYyooeq7Q
	PjyavvxOLv4yE+wd8Tor/Ayvf+a0FTD+aGUDpmlRegJqcUkEi/xm6nLEnsv2zAkUHM8B9O
	ZNXyRXaAi8Js5wr9FITeMgfiqLvdubA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797520464;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cmSRfc3OEKyDqPZQmb7QBnxZRz0QG+MMsqZXu5yInXM=;
	b=lHclsjwO2nvgI+/F/jvW/QGcr8pTPGRHzqGlMakuHOMmcBhMKGcpyM1rvXs9uScTCkOWgP
	HSic5KHecok83zCg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=l2kLRYNy;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=lHclsjwO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797520464; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cmSRfc3OEKyDqPZQmb7QBnxZRz0QG+MMsqZXu5yInXM=;
	b=l2kLRYNyzHypYep7wgKuIPipjq455zxtbzL32imB6DsriXDazPy2/milbGOFzcYyooeq7Q
	PjyavvxOLv4yE+wd8Tor/Ayvf+a0FTD+aGUDpmlRegJqcUkEi/xm6nLEnsv2zAkUHM8B9O
	ZNXyRXaAi8Js5wr9FITeMgfiqLvdubA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797520464;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cmSRfc3OEKyDqPZQmb7QBnxZRz0QG+MMsqZXu5yInXM=;
	b=lHclsjwO2nvgI+/F/jvW/QGcr8pTPGRHzqGlMakuHOMmcBhMKGcpyM1rvXs9uScTCkOWgP
	HSic5KHecok83zCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 63E461348F;
	Thu, 17 Dec 2026 15:14:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id GAEUFFD8I2vGSQAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 15:14:24 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 02F3A190975; Thu, 17 Dec 2026 16:14:15 +0100 (CET)
Date: Thu, 17 Dec 2026 16:14:15 +0100
From: Jan Kara <jack@suse.cz>
To: "YuKun.Song" <rkun422@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com
Subject: Re: [PATCH] jbd2: use proc_remove() in jbd2_stats_proc_exit()
Message-ID: <zyq67zzdfzhkihxtxduwmiwuoxubu3a3skrawprq3m6eaadloa@6e27ghzbokav>
References: <20261214133317.43869-1-rkun422@gmail.com>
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
In-Reply-To: <20261214133317.43869-1-rkun422@gmail.com>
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
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_FIVE(0.00)[6];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[c9c72dac0af06fc4c94e];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.cz:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 9594821EBE
X-Spam-Flag: NO

On Mon 14-12-26 21:33:17, YuKun.Song wrote:
> jbd2_stats_proc_init() does not check whether proc_create_data() for
> the "info" file succeeds. If that allocation fails,
> jbd2_stats_proc_exit() later calls remove_proc_entry("info", ...) for an
> entry that does not exist, which triggers the WARNING in
> remove_proc_entry():
> 
>   WARNING: fs/proc/generic.c:742 at remove_proc_entry+0x313/0x520
>   Call Trace:
>    jbd2_journal_destroy+0x4ef/0x930
>    ...
> 
> This can be reproduced by mounting an ext4 filesystem with fail-nth
> fault injection.
> 
> Use proc_remove() on the journal directory instead. It removes the
> directory together with whatever entries were created under it.
> 
> Fixes: 8e85fb3f305b ("jbd2: jbd2 stats through procfs")
> Reported-by: syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=c9c72dac0af06fc4c94e
> Signed-off-by: YuKun.Song <rkun422@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/jbd2/journal.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index ee8c916cb9..00aff705f2 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c
> @@ -1246,8 +1246,7 @@ static void jbd2_stats_proc_init(journal_t *journal)
>  
>  static void jbd2_stats_proc_exit(journal_t *journal)
>  {
> -	remove_proc_entry("info", journal->j_proc_entry);
> -	remove_proc_entry(journal->j_devname, proc_jbd2_stats);
> +	proc_remove(journal->j_proc_entry);
>  }
>  
>  /* Minimum size of descriptor tag */
> -- 
> 2.31.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
