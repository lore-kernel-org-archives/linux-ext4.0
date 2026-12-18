Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590210;
	b=z5bt1b+v8lciR0q4QLw78vclZx4K8wBrn2/xPJGRvs9tc9kX4c3ltEld5tnLfCeAsQmj
	 +a8xmJW+xWhodApG1LteRnzgV8MInCgcGJS2XVWCf96abeNt7LPzYS4PxcocsZTBopT4E
	 XgP+pWvKmYbydszCfUVC7ugGEV1GvC0AoCCj9G8WWVl2wsKVvh5wOfUXc1ZJqKhEeeY+u
	 yINDvv53NStBHEHgsf+SiuInK9fbeFjcdVU90YmwezA3AUvnk0V0qpYdWTTZBctPcruPc
	 V45rtbhgoawr8DgLVnQaDmRR/E/Ciru0DxCM9NUMHqZXVOEwY5i1zMz1crcdc2BeYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590210;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=3ZwzfFyAzTcmTY5lEbBH7e1ZEzCAclRxBACwff093Cg=;
	b=bwB/DBd7a5TyALaZmCT4cn/y+uC0+UnHcLKI3tupLOzwjuNm9kjp6BjzWNmEu6rOhH7v
	 1GD/5Nmpit24YUCICVaWNoaOlrYg7cImG0nehe1BrTtUUWylU4W4julmphg3uatkDfwzc
	 R8q6+X5nJgFkSzf7mcXqhd8fsZNUAIzJ/CktI+sRewCMahQBgXLFeV/eLQQckwxT6va/q
	 uB6lvwonciJK3UTubNTdnb5Yw2Djz2D37A0V0mqzqVbmCgR1ovCETp/kR5WV6Tq5dVJZH
	 qMXzLs1dbmxil08WEI7QHoENoXKiI8CIMJXcDkiWbhNSoKLkfriAVho+UwcUHUOs2pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zTydSLuw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="o/OPizkH";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zTydSLuw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="o/OPizkH";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBF0606A32D;
	Fri, 18 Dec 2026 10:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CBF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zTydSLuw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=o/OPizkH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zTydSLuw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=o/OPizkH
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A422C1FB23;
	Fri, 18 Dec 2026 10:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797590207; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3ZwzfFyAzTcmTY5lEbBH7e1ZEzCAclRxBACwff093Cg=;
	b=zTydSLuwMq1Rm43G5RmBVRXkF1J67ORiAR++BMKEnzEyR/RFgCbkSsX8WZq+bOtRu0py4Z
	kxPrn7ZKgG2v89hTiE5zqj0/cr9Oz+hlK6MrFXlFZBLvCKI9EXIQ6zjnovXuWb63ok54eH
	t0kNV/LsodT1rm1PRvyFZPv6mvXDG+Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797590207;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3ZwzfFyAzTcmTY5lEbBH7e1ZEzCAclRxBACwff093Cg=;
	b=o/OPizkH+mLzg3hQ5Aq8SNA0abeEwvySHvVwkii+r/iOg7Ws0w4sJiKwYVTMdhVowRP9c2
	VNUEZ9wZLsopPgCg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=zTydSLuw;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="o/OPizkH"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797590207; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3ZwzfFyAzTcmTY5lEbBH7e1ZEzCAclRxBACwff093Cg=;
	b=zTydSLuwMq1Rm43G5RmBVRXkF1J67ORiAR++BMKEnzEyR/RFgCbkSsX8WZq+bOtRu0py4Z
	kxPrn7ZKgG2v89hTiE5zqj0/cr9Oz+hlK6MrFXlFZBLvCKI9EXIQ6zjnovXuWb63ok54eH
	t0kNV/LsodT1rm1PRvyFZPv6mvXDG+Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797590207;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3ZwzfFyAzTcmTY5lEbBH7e1ZEzCAclRxBACwff093Cg=;
	b=o/OPizkH+mLzg3hQ5Aq8SNA0abeEwvySHvVwkii+r/iOg7Ws0w4sJiKwYVTMdhVowRP9c2
	VNUEZ9wZLsopPgCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 938C8134F4;
	Fri, 18 Dec 2026 10:36:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yq2aIr8MJWvAFQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 10:36:47 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 325F8192222; Fri, 18 Dec 2026 11:36:47 +0100 (CET)
Date: Fri, 18 Dec 2026 11:36:47 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH v2 12/12] ocfs2: don't drop ip_alloc_sem in ocfs2_fiemap()
Message-ID: <74lh653i6w4tyskyubeiigemxdafw3v3fbt6vfw5y6czhcux6g@gu5hsdn4ache>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-12-2ee947d01c84@kernel.org>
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
In-Reply-To: <20261217-work-fiemap-kbuf-v2-12-2ee947d01c84@kernel.org>
X-Rspamd-Queue-Id: A422C1FB23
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
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_SEVEN(0.00)[11];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:email,suse.cz:dkim,suse.com:email]
X-Spam-Level: 
X-Spam-Score: -13.01

On Thu 17-12-26 11:12:46, Christian Brauner wrote:
> Commit 04100f775c2e ("ocfs2: fix recursive semaphore deadlock in fiemap
> call") dropped ip_alloc_sem around fiemap_fill_next_extent() because a
> page fault on the extent array could end up calling ocfs2_page_mkwrite()
> which takes ip_alloc_sem as well.
> 
> Now that the extents are copied to userspace after ->fiemap() returned
> there can't be a page fault under ip_alloc_sem anymore. So hold it
> across the whole walk again.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ocfs2/extent_map.c | 6 ------
>  1 file changed, 6 deletions(-)
> 
> diff --git a/fs/ocfs2/extent_map.c b/fs/ocfs2/extent_map.c
> index eb5dcd17d437..8054663daff8 100644
> --- a/fs/ocfs2/extent_map.c
> +++ b/fs/ocfs2/extent_map.c
> @@ -735,11 +735,8 @@ static int ocfs2_fiemap_inline(struct inode *inode, struct buffer_head *di_bh,
>  			phys += offsetof(struct ocfs2_dinode,
>  					 id2.i_data.id_data);
>  
> -		/* Release the ip_alloc_sem to prevent deadlock on page fault */
> -		up_read(&OCFS2_I(inode)->ip_alloc_sem);
>  		ret = fiemap_fill_next_extent(fieinfo, 0, phys, id_count,
>  					      flags);
> -		down_read(&OCFS2_I(inode)->ip_alloc_sem);
>  		if (ret < 0)
>  			return ret;
>  	}
> @@ -808,11 +805,8 @@ int ocfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  		len_bytes = (u64)le16_to_cpu(rec.e_leaf_clusters) << osb->s_clustersize_bits;
>  		phys_bytes = le64_to_cpu(rec.e_blkno) << osb->sb->s_blocksize_bits;
>  		virt_bytes = (u64)le32_to_cpu(rec.e_cpos) << osb->s_clustersize_bits;
> -		/* Release the ip_alloc_sem to prevent deadlock on page fault */
> -		up_read(&OCFS2_I(inode)->ip_alloc_sem);
>  		ret = fiemap_fill_next_extent(fieinfo, virt_bytes, phys_bytes,
>  					      len_bytes, fe_flags);
> -		down_read(&OCFS2_I(inode)->ip_alloc_sem);
>  		if (ret)
>  			break;
>  
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
