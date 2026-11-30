Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044489;
	b=ysduMJBnSaJfNib6V7rl6hY/5y0AktOF+GZWWdwRiN+NkLW74C7CllsMTjslJvHL3sWa
	 FKYdl8qdaPuyrSEieVZufb+LMaUpCgxIA+jlXpfjW23+o99xi5EoRkQBplwmCIkaW1+6O
	 bggD1kRMaG8wOeEPJanAyMy3MFgYFY9KjJO3DTWlfHmLWdMVXSn/j+J+M6csOdi7MRu5I
	 +BuOiFYXz/ZZ3K4+XoXMJ233B50BP3W8TlkR/wJ/LdHAk1l40iQt+aEpFTwSgewuLdD8U
	 qD9loZj0ovQCrrxw18cKlvEG4r3XEVD1vy3yVG0r1HSglytMng5rHpT63OTfeNqROUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044489;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=THhjzpHo0IAoMRKNB4x6Zf1Vqr6P7GGlKcSOgHouL3U=;
	b=dJYN+62W0XJPi5DDfoMazbg4aFqTNbbwLHWcFFAQBk5sJS/7FTyw7Di3rx7bWWwO+2ao
	 Gae6WjMjf67Fx/uTw3R0aN3OVetyXL1UAjYIqyTRlAF/x1J2XrdHesBtK3FWLK9/GW/9K
	 iGt+hBTsOER6Meq0yhhLIfe0YqL/oosypGJedIilxoakJN8GTolHNFKsCNV3zeUf/r8tU
	 CHzhf/8qIcmOg6SnKTAO2jxNB2SnqlQooM2Xf/1eU4y7jc2LXW36qX839kKC5DEvTGGiQ
	 WZqfMQ90rKhB6eemA7EaiNNj5OjoZK91U7u6HgB5ns4xyPCm9KXNAYqO6ySBM+kUEbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iqC33jVo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YIKhdL5g;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iqC33jVo;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YIKhdL5g;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EAC606A32A
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 13:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72EAC606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iqC33jVo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YIKhdL5g;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iqC33jVo;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YIKhdL5g
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A127E1F766;
	Mon, 30 Nov 2026 13:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796044486; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=THhjzpHo0IAoMRKNB4x6Zf1Vqr6P7GGlKcSOgHouL3U=;
	b=iqC33jVo0UrhBMR5/mou+tlFn1aLMXmOh/t+l651u7+7BIv4R24jg1n70yWGTiBVXTqEj+
	mit2c7iqGrmpa4y5advbNlZW2fzWbZ6GKOrSn3GWhq5krVIK5kRj7RpxT3iKT1bbPRqDvO
	RCPQOH5jnYY1hiuv9FAL58Ow3J+cuOI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796044486;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=THhjzpHo0IAoMRKNB4x6Zf1Vqr6P7GGlKcSOgHouL3U=;
	b=YIKhdL5gpK3zG2GyrGSibLTGNtnT7rbYf1z1Ago/VLz6ThRK8IiNx8XjFiSeQcSzeTe2SY
	H6b6ETKkMd/WlYCQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796044486; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=THhjzpHo0IAoMRKNB4x6Zf1Vqr6P7GGlKcSOgHouL3U=;
	b=iqC33jVo0UrhBMR5/mou+tlFn1aLMXmOh/t+l651u7+7BIv4R24jg1n70yWGTiBVXTqEj+
	mit2c7iqGrmpa4y5advbNlZW2fzWbZ6GKOrSn3GWhq5krVIK5kRj7RpxT3iKT1bbPRqDvO
	RCPQOH5jnYY1hiuv9FAL58Ow3J+cuOI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796044486;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=THhjzpHo0IAoMRKNB4x6Zf1Vqr6P7GGlKcSOgHouL3U=;
	b=YIKhdL5gpK3zG2GyrGSibLTGNtnT7rbYf1z1Ago/VLz6ThRK8IiNx8XjFiSeQcSzeTe2SY
	H6b6ETKkMd/WlYCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5483E13326;
	Mon, 30 Nov 2026 13:14:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RXIEDMZ2DWu3QwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:14:46 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9AE195136D; Mon, 30 Nov 2026 14:14:45 +0100 (CET)
Date: Mon, 30 Nov 2026 14:14:45 +0100
From: Jan Kara <jack@suse.cz>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Jan Kara <jack@suse.cz>, 
	Ext4 Developers List <linux-ext4@vger.kernel.org>, linuxquota-devel@lists.sourceforge.net
Subject: Re: [PATCH] quotasys: silence errors caused by vanishing mounts in
 the mount table
Message-ID: <nwo2g5ii3jc6kmljeba62hpyfo7fddqla2clcmvhafai3ir4bz@uvj7pxqh7yiw>
References: <20261128192248.148122-1-tytso@mit.edu>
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
In-Reply-To: <20261128192248.148122-1-tytso@mit.edu>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Level: 
X-Spam-Flag: NO

On Sat 28-11-26 14:22:45, Theodore Ts'o wrote:
> Even when setquota is given a single explicit mountpoint (such as
> /xt-vdc), it walks the entire mount table and opens mountpoints three
> times (once each for user, group. and project quotas), before
> filtering out the user-specified mountpoint.  Unfortunately (as is the
> case with xfstests's generic/234), if setquota is racing with systemd
> creating and removing the tmpfs mount /run/user/31415 when commands
> are run under "su fsgqa", this can cause a spurious error messages
> resulting in generic/234 failing intermittently.
> 
> Fix this by suppressing the error message while scanning the mount
> table; since we take a snapshot of the mounts and then iterate over
> them, it is quite normal that we might have some mounts that might
> appear or disappear while we populate the in-memory mount information.
> 
> Signed-off-by: Theodore Ts'o <tytso@mit.edu>

Thanks! Added to quota-tools.

								Honza

> ---
>  quotasys.c | 19 ++++++++++++++++---
>  1 file changed, 16 insertions(+), 3 deletions(-)
> 
> diff --git a/quotasys.c b/quotasys.c
> index 7cbc864..6ee920a 100644
> --- a/quotasys.c
> +++ b/quotasys.c
> @@ -440,7 +440,17 @@ int do_quotactl(int cmd, const char *dev, const char *mnt, int id, caddr_t addr)
>  		int fd = open(mnt, O_DIRECTORY | O_PATH);
>  
>  		if (fd < 0) {
> -			errstr(_("Unable to get a filedescriptor from mountpoint: %s\n"), mnt);
> +			/*
> +			 * The mount table we scan is only a snapshot; a
> +			 * mount point which has been removed in the mean
> +			 * time (e.g. /run/user/<uid>) is not worth a message.
> +			 *
> +			 * Besides, if quotactl_fd(2) is not available, the
> +			 * fallback where we call quotactl(2) doesn't print
> +			 * any error messages, but just returns -1 and sets errno.
> +			 */
> +			if (errno != ENOENT)
> +				errstr(_("Unable to get a filedescriptor from mountpoint: %s: %s\n"), mnt, strerror(errno));
>  			return fd;
>  		}
>  
> @@ -1090,13 +1100,16 @@ alloc:
>  		}
>  			
>  		if (!realpath(mnt->mnt_dir, mntpointbuf)) {
> -			errstr(_("Cannot resolve mountpoint path %s: %s\n"), mnt->mnt_dir, strerror(errno));
> +			/* Unmounted and removed since we read the mount table? */
> +			if (errno != ENOENT)
> +				errstr(_("Cannot resolve mountpoint path %s: %s\n"), mnt->mnt_dir, strerror(errno));
>  			free((char *)devname);
>  			continue;
>  		}
>  		
>  		if (statfs(mntpointbuf, &fsstat) != 0) {
> -			errstr(_("Cannot statfs() %s: %s\n"), mntpointbuf, strerror(errno));
> +			if (errno != ENOENT)
> +				errstr(_("Cannot statfs() %s: %s\n"), mntpointbuf, strerror(errno));
>  			free((char *)devname);
>  			continue;
>  		}
> -- 
> 2.56.1.839.g22a8290db9-goog
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
