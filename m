Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221066;
	b=F3/QGsTYVPlPmmJ/qG3xk6lSn5MxyownUJIqalyQEbk56xxbnxcdYitspxyIBb0R6iCe
	 LENsVmvbvXi3t+QikLLLK61T8l002sXchG8eA+8AW2y8zzJM7cVPfRuLoSYQYOHMNV795
	 f2+hL+VFARwIDISJ80o+HhKoaL2OTz6kLCGwYOcRQIUUMRzujpujclDCnot7iC0xlpwRf
	 FzE2OXRCv5Uow1sz7olQzBGYZFq+FO0ehrOp6YPDAhY3D3xahe5boRGsdJlP4LfoGy0Nd
	 eigJsKC8XSc8bhlFQut7Q/YMT9Uh+8jWSaFdYFJYAckUA0miUd1o1N2xuA440BOA3Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221066;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=D+KOl7JzE4gHyBddDryctOBYKhNjGcc7Nl1QROyK+Rk=;
	b=FQO2AlMG9kuvlEyGiC6MlrMC8SkqxX8JaDmMfxfO4JLm+27e6iaLxKoqbeZjOmnEJqWR
	 zi/gvcxbrlJKZp1Hi67RCb7gnXnqoFfgRxjVP9TrX822qiT3nCjCHPWgw07o1F03mfU7o
	 RKrLaGzHFTT0c7IJoEOfz929ZOhtKLiz/IcO9CVyQPSzGM0HFyGhyA4Zpkg7IFjfkGExk
	 6LhM1pf9fWoM4lcBHYdIHFZYmIFHm2vSZ6a2qI23px3XT06WK/pemk6CqbJRwISq+DMX4
	 QVmH39Ximvm1A3pHX1qQuHk9GHHHTBRI1FMvxJKzHPndSNAVLEPbhefwm7eDTaMMMDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=AzbmvhD7;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kYsCAfq5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rvWUWi6K;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8O4QAIAT;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4292606A32D;
	Wed,  2 Dec 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4292606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=AzbmvhD7;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kYsCAfq5;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rvWUWi6K;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8O4QAIAT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 628A422220;
	Wed,  2 Dec 2026 14:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796221063; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D+KOl7JzE4gHyBddDryctOBYKhNjGcc7Nl1QROyK+Rk=;
	b=AzbmvhD75pgAQFsS9EPgU7k079a61zSI4Mo7cDueNyqrVT5hbAZj60cSgazXhxzz1KGacY
	+0rgOJmXUwZ5U8sldlX4VuzoY0AXPPeYu0VQ6K0d+8eSbVg+bjlMOGBZ9NoG+jnNr+jsFW
	uVeNTezKvjERaRvVjDANE5I0w01ahFQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796221063;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D+KOl7JzE4gHyBddDryctOBYKhNjGcc7Nl1QROyK+Rk=;
	b=kYsCAfq56ANFxos99BZT2NY7xGaKMhDB3cdlMHuNM2uxOyU9e8FDxUqKx4TPcyyoDtHKqr
	aBklqnvxz2zlA2Cw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=rvWUWi6K;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=8O4QAIAT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796221062; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D+KOl7JzE4gHyBddDryctOBYKhNjGcc7Nl1QROyK+Rk=;
	b=rvWUWi6KBHAUpyMrtLWiRC8HeNha9stovbNWZ+9/Rm+eQPW55kwPeWOx74VHjG1+rmOgOR
	sM/x8cQGA82Wp0lNUutadcqjaWQleI8QHv9g2ic4g6mv+zar51t5w57L2LhM6iAF6yWUnq
	AWQGJiDGVa4QB0zwca+eE0dVb+7ScIU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796221062;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D+KOl7JzE4gHyBddDryctOBYKhNjGcc7Nl1QROyK+Rk=;
	b=8O4QAIATKX0ExkPP8BbLS3wHQevkVJUu3ZmjK6E0nHLSrtF3lB3q99XPbLCv/8MP6XjYFN
	fGA39vqprsmLfdAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3834C1348F;
	Wed,  2 Dec 2026 14:17:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6a6kBYYoEGtUVQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 14:17:42 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id CFF0D8D3B8; Wed, 02 Dec 2026 15:17:41 +0100 (CET)
Date: Wed, 2 Dec 2026 15:17:41 +0100
From: Jan Kara <jack@suse.cz>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>, 
	Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH v2 10/22] ext2: Test PAGE_SIZE at run time in the
 rec_len conversions
Message-ID: <mgm3ubpd53wti5mob57bwgxwmx5mchtizqozhxkhu2w7wjwykm@q7ov347bhuwq>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
 <20261202031533.1665444-11-ericcurtin17@gmail.com>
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
In-Reply-To: <20261202031533.1665444-11-ericcurtin17@gmail.com>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,docker.com:email,suse.com:email]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 628A422220

On Wed 02-12-26 03:15:13, Eric Curtin wrote:
> From: Eric Curtin <eric.curtin@docker.com>
> 
> With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
> constant, so it cannot be used in #if.
> 
> Replace the #if (PAGE_SIZE >= 65536) blocks in ext2_rec_len_from_disk()
> and ext2_rec_len_to_disk() with ordinary C conditions. The compiler
> still removes the dead code when PAGE_SIZE is constant.
> 
> No functional change for compile-time page sizes.
> 
> Signed-off-by: Eric Curtin <eric.curtin@docker.com>

Looks good. Feel free to add:

Acked-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext2/dir.c | 16 +++++++---------
>  1 file changed, 7 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
> index 5de32c221a83..267f071188b4 100644
> --- a/fs/ext2/dir.c
> +++ b/fs/ext2/dir.c
> @@ -40,21 +40,19 @@ static inline unsigned ext2_rec_len_from_disk(__le16 dlen)
>  {
>  	unsigned len = le16_to_cpu(dlen);
>  
> -#if (PAGE_SIZE >= 65536)
> -	if (len == EXT2_MAX_REC_LEN)
> +	if (PAGE_SIZE >= 65536 && len == EXT2_MAX_REC_LEN)
>  		return 1 << 16;
> -#endif
>  	return len;
>  }
>  
>  static inline __le16 ext2_rec_len_to_disk(unsigned len)
>  {
> -#if (PAGE_SIZE >= 65536)
> -	if (len == (1 << 16))
> -		return cpu_to_le16(EXT2_MAX_REC_LEN);
> -	else
> -		BUG_ON(len > (1 << 16));
> -#endif
> +	if (PAGE_SIZE >= 65536) {
> +		if (len == (1 << 16))
> +			return cpu_to_le16(EXT2_MAX_REC_LEN);
> +		else
> +			BUG_ON(len > (1 << 16));
> +	}
>  	return cpu_to_le16(len);
>  }
>  
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
