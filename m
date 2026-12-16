Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440238;
	b=p23Z1NERYxBn7GRePxtKOhEzvFU8M9siadQvibJ7QMe10dxnGtEE1u13dzIuqXvc0kHL
	 6cq4ctzEef7TxqG5awnwAUH1gPIKoaygiNuuVu+8LRIYZSl8GiIhltJNiJJCrfhMSMzXN
	 Re4CWrTe7J2QhgmpgorCvBKpiMV43rjTQPc6niR83P9Bzn6W666Gop6FJ8tCNJxofRKgm
	 WRMIOtatbPPJly05rEDrBNNAdxUbaxj8g+dtCnMsaA/vdrAWBmYhZLsKIOg0JZZyY5A3b
	 XnnHbCeyFQHWrcToAVbCf1eRMAw3IVWD8Iqdz9I/x85bvzFtyL/DGIJrrAn6rXIefXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440238;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=fBWoF+8PSRJ4KZuCVSLPsszajxsN/SH1PQwKaTd6Ha8=;
	b=0d7QKRhntm+dMSE93ULueO0iEdwVxsLJ+OVLSblMW2fXSW7W+caG6mA2m90YUn6wT/Wv
	 hOOU7rzCxDh6f+z789MLhX/fl7CLgCleUnL9JorfMLc8Nt6SoepKsO1WOx6Z0yiAurv3s
	 MCNEQ8cYnx/UjSx4Vo0WTU3LPO4uDrlkQm4r167mHNwq/2gnSdI4C3fScYq8xQ3Gpg4Q7
	 wIOQYBVWc7yrRTUktihA2fWbgDdVZt+5rxzPlJEhTLguRG+DDheVsiKaQEB4sBlkfKZLS
	 YwFGtSNd00VXVic7sjHGQQru7tZLg5CEZO2hr8YbPfyomDAaFxdxzYGeDJFRJyjjWNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=EFASPaNK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=R63XtOlT;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=EFASPaNK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=R63XtOlT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427BF606A691
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 16:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 427BF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=EFASPaNK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=R63XtOlT;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=EFASPaNK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=R63XtOlT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 23EA21F822;
	Wed, 16 Dec 2026 16:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797440236; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fBWoF+8PSRJ4KZuCVSLPsszajxsN/SH1PQwKaTd6Ha8=;
	b=EFASPaNKahp9dkwq4jIYWTY6mHFWTkB2KJEWN/SD/XUfn0E6P1c07tdtV2RiIn0/VrNLHx
	UokrEaxZ3o6u1b8gMdX4L1CuUOOWtjbb28X6PgBM7Ivuup2i3SeVkx9jELa1eRDj+xBR/F
	yTkzOwVFRFQqhyRZKGuJNVjrcWgJ4dU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797440236;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fBWoF+8PSRJ4KZuCVSLPsszajxsN/SH1PQwKaTd6Ha8=;
	b=R63XtOlTNHT9p3yDcmzzcU4ZHeVdRuMojjeudw8t2SNNc6TljOuyjofRlC8ClujLZBfaZq
	JE3X936AXVgaqcCw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=EFASPaNK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=R63XtOlT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797440236; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fBWoF+8PSRJ4KZuCVSLPsszajxsN/SH1PQwKaTd6Ha8=;
	b=EFASPaNKahp9dkwq4jIYWTY6mHFWTkB2KJEWN/SD/XUfn0E6P1c07tdtV2RiIn0/VrNLHx
	UokrEaxZ3o6u1b8gMdX4L1CuUOOWtjbb28X6PgBM7Ivuup2i3SeVkx9jELa1eRDj+xBR/F
	yTkzOwVFRFQqhyRZKGuJNVjrcWgJ4dU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797440236;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fBWoF+8PSRJ4KZuCVSLPsszajxsN/SH1PQwKaTd6Ha8=;
	b=R63XtOlTNHT9p3yDcmzzcU4ZHeVdRuMojjeudw8t2SNNc6TljOuyjofRlC8ClujLZBfaZq
	JE3X936AXVgaqcCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0198813505;
	Wed, 16 Dec 2026 16:57:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DAiUOOvCImtsPQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 16:57:15 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 5847B18BA14; Wed, 16 Dec 2026 17:57:11 +0100 (CET)
Date: Wed, 16 Dec 2026 17:57:11 +0100
From: Jan Kara <jack@suse.cz>
To: Mark Brown <broonie@kernel.org>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: Never record an error time of zero
Message-ID: <md46gfhrauwpbamjaao5s5w4qvfcwdnoflreoc62q5is5hkch4@cje33zlhukqa>
References: <20261216-ext4-kunit-no-rtc-v1-1-a18bd26a055c@kernel.org>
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
In-Reply-To: <20261216-ext4-kunit-no-rtc-v1-1-a18bd26a055c@kernel.org>
X-Rspamd-Queue-Id: 23EA21F822
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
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
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.cz:+];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[kunit.py:url,suse.com:email,suse.cz:email,suse.cz:dkim]
X-Spam-Level: 
X-Spam-Score: -11.51

On Wed 16-12-26 16:13:31, Mark Brown wrote:
> save_error_info() uses a s_first_error_time of zero to mean that no
> first error has been recorded yet, and ext4_update_super() does the same
> with the on-disk s_first_error_time.  Both are set using
> ktime_get_real_seconds(), which still reads zero during the first second
> after boot on a system which has no RTC to set the clock from.  An error
> recorded then leaves the first error looking unset, so the next error
> overwrites it, and print_daily_error_info() will not report an error
> whose on-disk time is zero.
> 
> This is visible with the ext4_super_test KUnit suite on arm64, where the
> configuration used by kunit.py has no driver for the emulated RTC and
> the tests can run well within the first second:
> 
>     # test_error_recording_and_update_super: EXPECTATION FAILED at fs/ext4/super-test.c:1280
>     Expected sbi->s_first_error_code == 117, but
>         sbi->s_first_error_code == 5 (0x5)
> 
> Record a time of at least one second for any error so that a recorded
> error can always be told apart from no error.
> 
> Fixes: c92dc856848f ("ext4: defer saving error info from atomic context")
> Signed-off-by: Mark Brown <broonie@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/super.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04..ab5a9ad59ad7 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -713,7 +713,13 @@ static void save_error_info(struct super_block *sb, int error,
>  	sbi->s_last_error_ino = ino;
>  	sbi->s_last_error_block = block;
>  	sbi->s_last_error_func = func;
> -	sbi->s_last_error_time = ktime_get_real_seconds();
> +	/*
> +	 * A time of 0 means that no error has been recorded, both here
> +	 * and in the on-disk superblock, so never store it for an error.
> +	 * The clock can still read 0 early in boot on systems without an
> +	 * RTC.
> +	 */
> +	sbi->s_last_error_time = max_t(time64_t, ktime_get_real_seconds(), 1);
>  	if (!sbi->s_first_error_time) {
>  		sbi->s_first_error_code = error;
>  		sbi->s_first_error_line = line;
> 
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm master
> change-id: 20261216-ext4-kunit-no-rtc-f62cd568099c
> 
> Best regards,
> --  
> Mark Brown <broonie@kernel.org>
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
