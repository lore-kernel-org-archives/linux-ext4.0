Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029560;
	b=p8gSPzwJB3Np1W4102qfpgS+AGCVMS5H1zM/XZvJ/BfREyIgb6qbGR4CofNiMasgVEy1
	 cxK71YYBe29lGXc/RpUZh0Qwm/p73tDxVcalT3KeBf7BuyUnK9Kw4ZYyl+NxZl8dVFDTa
	 INDAZgSkDnjeypDsDImmS+NGG99kfthDcsbGXNTnfWPLmxlImRIHaZ1/4jyo4Xspofgyl
	 +lKXel+7jpgKgDARi5kjaqJzfQuubTATX9xfeQl2O8Yi8yoktyRq9Dif7Ftv6uZUUvVS1
	 iM53um/en56iFORUsIQiRvPY4HdfKtsiWm0jroQc0I6GNZrCwBPqt1EGEP1r1hWXVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029560;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=cP63IRYW0JMxREkLDxrHmUQ5f/v55vDH+vO8K71j/aA=;
	b=iNiG365lYI7GZAPTzX6KEhT+RrWACixiGbg6lbqx02UOSt7ep29eU+bz9d5BjIfufkcN
	 JIydH42JjdP1LIhUyDSe9jFu30TmsRihvfHSM5Mkz8L5kFoxOTV/04SyNul4qq1T8a8Xi
	 onfyIDPnkIbfLG5HDcx3katsuETu7aySXDyWsPbZzf3gAnRTzmRyW0sVkQy4vc5pQ0jlg
	 hDXuxjQTfkceuqRXE12n4iIT+Xe3w7tFYEn1FmYjLLPr2p6+kt+ktF/NzVFr77Aq43OQP
	 6L7hKuySjtraTcJQMi4DkYAzgKlgwbsf5LqdLW9s16IewnaxNI4gfRFOoOZNTe0911w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vuqNp6rU;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8TPE2H7n;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vuqNp6rU;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8TPE2H7n;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAB9606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 22:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vuqNp6rU;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8TPE2H7n;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vuqNp6rU;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8TPE2H7n
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 911A71FB35;
	Fri, 11 Dec 2026 22:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797029557; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cP63IRYW0JMxREkLDxrHmUQ5f/v55vDH+vO8K71j/aA=;
	b=vuqNp6rUfelmoTVoZtP/BtXwKNcHNSrtFjHTyrIPwAzW7OhF9w5rqfHROHb0zqKmQlbJpC
	cMuBEUwPZFtsA1UiQXHRhxjp2zbfI4Wj/Q5pIk6hfZ8Ycsg7Vsnsb0pE2iVRh2TMrtuVDI
	JusxOcnGefUEPj852sbYtopTVJO8rmY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797029557;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cP63IRYW0JMxREkLDxrHmUQ5f/v55vDH+vO8K71j/aA=;
	b=8TPE2H7nvFCF0LWW6kDupl3LPeoqsD1EVu/6zEQjiUzWQgXLqd4x+vVW31HO7yWsOXrXjm
	0haZTUT/QEGSaxCA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=vuqNp6rU;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=8TPE2H7n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797029557; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cP63IRYW0JMxREkLDxrHmUQ5f/v55vDH+vO8K71j/aA=;
	b=vuqNp6rUfelmoTVoZtP/BtXwKNcHNSrtFjHTyrIPwAzW7OhF9w5rqfHROHb0zqKmQlbJpC
	cMuBEUwPZFtsA1UiQXHRhxjp2zbfI4Wj/Q5pIk6hfZ8Ycsg7Vsnsb0pE2iVRh2TMrtuVDI
	JusxOcnGefUEPj852sbYtopTVJO8rmY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797029557;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cP63IRYW0JMxREkLDxrHmUQ5f/v55vDH+vO8K71j/aA=;
	b=8TPE2H7nvFCF0LWW6kDupl3LPeoqsD1EVu/6zEQjiUzWQgXLqd4x+vVW31HO7yWsOXrXjm
	0haZTUT/QEGSaxCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 693E913316;
	Fri, 11 Dec 2026 22:52:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3y+SELV+HGsHSQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 11 Dec 2026 22:52:37 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 08F81CA45D; Fri, 11 Dec 2026 23:52:37 +0100 (CET)
Date: Fri, 11 Dec 2026 23:52:37 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, harshadshirwadkar@gmail.com
Subject: Re: [PATCH] ext4: account buddy cache as kernel file
Message-ID: <iyh6ofzfeprylfpuoigm55ntf5qngkjlognkbbxllouf6353kr@xfnocxqz2q4g>
References: <20261208072545.672340-1-sunjunchao@bytedance.com>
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
In-Reply-To: <20261208072545.672340-1-sunjunchao@bytedance.com>
X-Rspamd-Queue-Id: 911A71FB35
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-7.71 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	TO_DN_SOME(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.com:email,bytedance.com:email]
X-Spam-Level: 
X-Spam-Score: -7.71

On Tue 08-12-26 15:25:45, Julian Sun wrote:
> ext4 stores its multiblock allocator's buddy bitmaps in a per-superblock
> internal inode (sbi->s_buddy_cache). This cache is shared across the
> filesystem, bounded by two blocks per block group, and consists of clean,
> reclaimable folios.
> 
> Currently its folios are charged to whichever memcg happens to load a
> block group first, inflating that cgroup's memory usage and risking
> unnecessary memcg reclaim or -ENOMEM under a tight memory.max limit.
> 
> Mark sbi->s_buddy_cache->i_mapping with AS_KERNEL_FILE when creating it
> in ext4_mb_init_backend() so its folios are charged to root_mem_cgroup
> and accounted in NR_KERNEL_FILE_PAGES.
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Makes sense.

								Honza

> ---
>  fs/ext4/mballoc.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
> index 81a4f45906d3..d91c122e587b 100644
> --- a/fs/ext4/mballoc.c
> +++ b/fs/ext4/mballoc.c
> @@ -3526,6 +3526,7 @@ static int ext4_mb_init_backend(struct super_block *sb)
>  	sbi->s_buddy_cache->i_ino = EXT4_BAD_INO;
>  	EXT4_I(sbi->s_buddy_cache)->i_disksize = 0;
>  	ext4_set_inode_mapping_order(sbi->s_buddy_cache);
> +	set_bit(AS_KERNEL_FILE, &sbi->s_buddy_cache->i_mapping->flags);
>  
>  	for (i = 0; i < ngroups; i++) {
>  		cond_resched();
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
