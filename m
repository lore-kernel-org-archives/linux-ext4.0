Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588545;
	b=rXwzLOVL2wISAMeHiwrJdracEYdsUy7fHUkbxkyxZi+5SVuSR8UFDZzofpbIR4Nz0NWj
	 +fjUIOuz2rlO7nUcj8eSdBqt/Df9V/rIgrY5otXccvw3DVb+LjgkdHLE7ttvMTv4Nrr4b
	 BfHZzdAzpE378Zrnql/s+jWbB50UFLDDMjFmDchJ3Utwnuu12nqaeTOHe7aJ3+fMtvjw4
	 vQRgPzg3KCJ+G6X9/wLAoyFirk+WIO3tWBcg6KDxiL8dI0VHoetyNPNp3i16mCLjFah3m
	 KrEBQGlZbTl2H0iQveCt/3rpufqvOLPmlPos6SUv3bBTAH0Jm8pnOJU1ByUVOmmJ2jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588545;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=Th1xr0zCmZbKqut5WhMCNWPVAonb1LTvrnzap+qHcHQ=;
	b=Af6AiC8knhiKCuA5em9ks/wZJaXOT8bI6X1ciQNdQoBJecav2jhEa3E5J0QYbraCzJc5
	 n4w1SiDk78fqXfodTjbIuuH2uw3QQIATW5ryAZfy4zOYV6WK7ouurwRa5ohHMmLuLxd/H
	 oPSIC1cRMnX7NHGvAxLR0e1Hce+VgNoJkh2oPJ2KWHveXVYwo1roDDhfO0PnTUV+ucJer
	 vHWCiJCdheFlVa6QqPPLz8bI4ll/x1y3EB2pJsgMZFVt+GT33Nxnhz6FGWN+JdRSbHPbb
	 sPTuowO2RLrS/9Hzmx4OObUcKC1/V6KtqwkMLESjYmQog7c84/u18hBLn/1Wjpe7krA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iXNxi+Q0;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=acNwLMRe;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iXNxi+Q0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=acNwLMRe;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D624606A32D;
	Fri, 18 Dec 2026 10:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D624606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iXNxi+Q0;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=acNwLMRe;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iXNxi+Q0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=acNwLMRe
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 86E0C1F460;
	Fri, 18 Dec 2026 10:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797588543; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Th1xr0zCmZbKqut5WhMCNWPVAonb1LTvrnzap+qHcHQ=;
	b=iXNxi+Q0NFnBDchIczkekKGqlMy88fBXQWJOvktqeUDoMWrCZMuMPgELcudw+Td9qPrE05
	Edcv6096tpsCHwutWcHKCYqem+QSA/443F4MtVmPFj4G80jcUmYPGWyNgKsbRK4n2KYD7z
	7Kq4SaJWb+b5ONecAK9pEutP2EBPqgA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797588543;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Th1xr0zCmZbKqut5WhMCNWPVAonb1LTvrnzap+qHcHQ=;
	b=acNwLMRe7pOYb7/+5er3rBF1W68sewEhoupVO5YBkwCuWZCQaEh9ftIh0aji2ZHp/52I1J
	TKvwJQuHAHdlpGDg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=iXNxi+Q0;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=acNwLMRe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797588543; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Th1xr0zCmZbKqut5WhMCNWPVAonb1LTvrnzap+qHcHQ=;
	b=iXNxi+Q0NFnBDchIczkekKGqlMy88fBXQWJOvktqeUDoMWrCZMuMPgELcudw+Td9qPrE05
	Edcv6096tpsCHwutWcHKCYqem+QSA/443F4MtVmPFj4G80jcUmYPGWyNgKsbRK4n2KYD7z
	7Kq4SaJWb+b5ONecAK9pEutP2EBPqgA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797588543;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Th1xr0zCmZbKqut5WhMCNWPVAonb1LTvrnzap+qHcHQ=;
	b=acNwLMRe7pOYb7/+5er3rBF1W68sewEhoupVO5YBkwCuWZCQaEh9ftIh0aji2ZHp/52I1J
	TKvwJQuHAHdlpGDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6F3191348F;
	Fri, 18 Dec 2026 10:09:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +/xaFj8GJWsmeAAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 10:09:03 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id EF5E5192206; Fri, 18 Dec 2026 11:08:54 +0100 (CET)
Date: Fri, 18 Dec 2026 11:08:54 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH v2 07/12] ext4: use fiemap_ioctl() for
 EXT4_IOC_GET_ES_CACHE
Message-ID: <eitz47rdk65lgzxzivmhqpcu3kfw3772unnoh4oh6feocnogkc@tt72iuownaqw>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-7-2ee947d01c84@kernel.org>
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
In-Reply-To: <20261217-work-fiemap-kbuf-v2-7-2ee947d01c84@kernel.org>
X-Rspamd-Queue-Id: 86E0C1F460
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
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_SEVEN(0.00)[11];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Spam-Level: 
X-Spam-Score: -13.01

On Thu 17-12-26 11:12:41, Christian Brauner wrote:
> ext4_ioctl_get_es_cache() is a copy of ioctl_fiemap() that calls
> ext4_get_es_cache() instead of ->fiemap(). Just use fiemap_ioctl().
> 
> No functional changes.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/ioctl.c | 29 ++---------------------------
>  1 file changed, 2 insertions(+), 27 deletions(-)
> 
> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712..94eb4125668b 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c
> @@ -1050,35 +1050,10 @@ int ext4_fileattr_set(const struct mnt_idmap *idmap,
>  }
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fileattr_set);
>  
> -/* So that the fiemap access checks can't overflow on 32 bit machines. */
> -#define FIEMAP_MAX_EXTENTS	(UINT_MAX / sizeof(struct fiemap_extent))
> -
>  static int ext4_ioctl_get_es_cache(struct file *filp, unsigned long arg)
>  {
> -	struct fiemap fiemap;
> -	struct fiemap __user *ufiemap = (struct fiemap __user *) arg;
> -	struct fiemap_extent_info fieinfo = { 0, };
> -	struct inode *inode = file_inode(filp);
> -	int error;
> -
> -	if (copy_from_user(&fiemap, ufiemap, sizeof(fiemap)))
> -		return -EFAULT;
> -
> -	if (fiemap.fm_extent_count > FIEMAP_MAX_EXTENTS)
> -		return -EINVAL;
> -
> -	fieinfo.fi_flags = fiemap.fm_flags;
> -	fieinfo.fi_extents_max = fiemap.fm_extent_count;
> -	fieinfo.fi_extents_start = ufiemap->fm_extents;
> -
> -	error = ext4_get_es_cache(inode, &fieinfo, fiemap.fm_start,
> -			fiemap.fm_length);
> -	fiemap.fm_flags = fieinfo.fi_flags;
> -	fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
> -	if (copy_to_user(ufiemap, &fiemap, sizeof(fiemap)))
> -		error = -EFAULT;
> -
> -	return error;
> +	return fiemap_ioctl(file_inode(filp), (struct fiemap __user *)arg,
> +			    ext4_get_es_cache);
>  }
>  
>  static int ext4_ioctl_checkpoint(struct file *filp, unsigned long arg)
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
