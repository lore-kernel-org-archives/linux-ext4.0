Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641695;
	b=Pa+4V/wTXEccbvSmxS2kBsyQ+Lf7SLVg3tUHlHok6sarRWBHvMM4c+irLhVyn9MTg6Rr
	 7iNuL3hgb6AhBPkj6xjkMIZcjipbu2OLCI/4MvHWziAIYJzuDTQjLfIJ4C1cr5mieTtDD
	 i7+qdqyET9DO+24JEpieTcIKW5XaFNCHVg1Lh+PzSgXb+M+/UC+i1NJEQPorettLTHRrS
	 sRP9m20HkDfogaf6sZK4UG8eP+yugo1Qs9dPAVcLyK8CQOA6UFIiv6n3uaHmG1lw0ddrh
	 bvgHQz/kp1Szvu16LtRWy6h/r5XRRvTq9YUaadfHf5vGNzv6xWtCz0Uoc+Ta9KDjXDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641695;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=CKYbQcAJzygpUbqug9zEwIiBljfVa8NtHiR7433Ra2I=;
	b=D1RYnJyjwkahvoZGQm/OQnq4cdmNl1CH6LyHamiaYBSwfW2PUoaGFo6kAgtO8O2E1DyA
	 9QnKYlqvxuT9YVytyM0cvcglx5ylRxm+CThjJ74+nBrZvRajMylHN/BfzSU/MHbVfmV+X
	 SeuqG3d/cPgjnCBwN5k1oq452ohex7vB5z0VD7IFN7CsOcOqnN2Lqkp6mypBa3c+jKwZP
	 LE0ks+7X/76e8Iamjwmc+BFMnNUwv5U1FZidMV5jvRDnY6wKQvbsGhGzw6Cvy2ZqaaYVQ
	 oKjz/fpfENGw4rzfgyunLSC+TFuR5wvTYRVhCeUln91XGC1rO/BpjfCgSMoopcGg7pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=G4jGO3is;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pvLyrdCn;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=G4jGO3is;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pvLyrdCn;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFBA606A31D;
	Mon,  7 Dec 2026 11:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=G4jGO3is;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pvLyrdCn;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=G4jGO3is;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pvLyrdCn
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A969637453;
	Mon,  7 Dec 2026 11:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796641686; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CKYbQcAJzygpUbqug9zEwIiBljfVa8NtHiR7433Ra2I=;
	b=G4jGO3is/gVughBCdZ1gkavAP2ccDGP1sliCi/17uvcZBzNjkwkb3u1wxWBwHjSEzN0+mh
	/+D3qBGq9xLyYo0N1XhkTXpglGEpzGmHemZ0H+vf2L3e+Xsm0JCLclm8ObLmcR8UAr/cl0
	9FX8SjnwH9lM11vB8330UFjHUHHy9EM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796641686;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CKYbQcAJzygpUbqug9zEwIiBljfVa8NtHiR7433Ra2I=;
	b=pvLyrdCnwhrEXod2YEy0DlSE2PEZ/qroG8zM5ahulZ3ZqXnPWjgRZM5kkORi2sL1GUTc3P
	X0NC+Pu4L5aPw8Bg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=G4jGO3is;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=pvLyrdCn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796641686; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CKYbQcAJzygpUbqug9zEwIiBljfVa8NtHiR7433Ra2I=;
	b=G4jGO3is/gVughBCdZ1gkavAP2ccDGP1sliCi/17uvcZBzNjkwkb3u1wxWBwHjSEzN0+mh
	/+D3qBGq9xLyYo0N1XhkTXpglGEpzGmHemZ0H+vf2L3e+Xsm0JCLclm8ObLmcR8UAr/cl0
	9FX8SjnwH9lM11vB8330UFjHUHHy9EM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796641686;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CKYbQcAJzygpUbqug9zEwIiBljfVa8NtHiR7433Ra2I=;
	b=pvLyrdCnwhrEXod2YEy0DlSE2PEZ/qroG8zM5ahulZ3ZqXnPWjgRZM5kkORi2sL1GUTc3P
	X0NC+Pu4L5aPw8Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7C6C31352B;
	Mon,  7 Dec 2026 11:08:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fFJ8FZaTFmu8GgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 11:08:06 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 0985CB036D; Mon, 07 Dec 2026 12:08:02 +0100 (CET)
Date: Mon, 7 Dec 2026 12:08:01 +0100
From: Jan Kara <jack@suse.cz>
To: Ding Feng <dingf3ng@gmail.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, jack@suse.cz, 
	libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, hughd@google.com, david@fromorbit.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] ext4: fix the fast commit range of a punched hole
Message-ID: <rrym7l5cw37ikcp47j67th3pn4xmproffr3l4ky57zkjcnkn45@i47kshm3vnin>
References: <20261203141536.52700-1-dingf3ng@gmail.com>
 <20261203141536.52700-2-dingf3ng@gmail.com>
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
In-Reply-To: <20261203141536.52700-2-dingf3ng@gmail.com>
X-Rspamd-Queue-Id: A969637453
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,suse.cz,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,google.com,fromorbit.com,vger.kernel.org];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[]
X-Spam-Score: -11.51

On Thu 03-12-26 22:15:35, Ding Feng wrote:
> ext4_fc_track_range() takes an inclusive end block: __track_range()
> records end - start + 1 blocks. ext4_punch_hole() passes end_lblk, the
> first block after the hole, so fast commit tracks one block more than
> the punch removed, and it is called even when the hole covers no whole
> block.
> 
> The extra block also wraps the length: with huge_file, s_maxbytes is
> 0xffffffff blocks, so a hole from block 0 to s_maxbytes records a
> length of 0, which ext4_fc_snapshot_inode_data() reads as no change to
> the file's blocks. Today the hole stops at the block that holds i_size,
> so only a file that large gets there; the next patch lets the hole run
> to s_maxbytes on any file.
> 
> Track [start_lblk, end_lblk - 1], and only when blocks were removed.
> 
> Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inode.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d856..866c1d92d 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -5450,8 +5450,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>  		ext4_es_insert_extent(inode, start_lblk, hole_len, ~0,
>  				      EXTENT_STATUS_HOLE, 0);
>  		up_write(&EXT4_I(inode)->i_data_sem);
> +		ext4_fc_track_range(handle, inode, start_lblk, end_lblk - 1);
>  	}
> -	ext4_fc_track_range(handle, inode, start_lblk, end_lblk);
>  
>  	ret = ext4_mark_inode_dirty(handle, inode);
>  	if (unlikely(ret))
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
