Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347187;
	b=tLxMdxZVDw0SicmZpUj979ADBdAvzPhm5QlHs9x9pKzyhNpssd60L2lun5cwpSuWzZbl
	 LsxdtbMVkOjWxtejegPzdVr6LGMMoZoJYYpw21It6ne21fp+N78xb4Y83vXKlDHpd4k3b
	 5niJiNTuvKc+zFW7S48hjRD20qAoKCNjm4Um12ckut4+GeXQi2c3nJqQQ0kEpjZTIQavg
	 Y3+fYHxl0lA91iZKV58FESlPx/rUnOpRMGhNjV/JWiYAWmsvfgtmHJlF2dwFNicSzs21K
	 jntm5wkNA/UoRGhbMtHau7SfrIIhnuQz+S5xUVX2fL6knu1hCVQotxxQSZ3ZIj8FBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347187;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=5rkump45D9n+/AxP1tL44UumdXwDbTPKs3uONXP8Nuc=;
	b=SWgxnlUS/OsYqxNj6lAAf/UD/9tKNo9e7s64R5o0iBStm9VfesAY3PYvItlAqxOZa/Fy
	 Ogt25GS6cUrqpTec+N1ExZE5mgXBUVrDPQjrBcD3/9OJ2HolHk9baVHCEpcCRZ2z3VM5K
	 NhQBPF6HN/gS+b1UU1XbyFlELzIRFZMgEtFT5G7HS1p/5sHGGZ5n1ImDXSn0LGXAiTghD
	 Bf8lsFmh8SdeLxnDKRtBY+KCjMa1kNKJOjAs8dfCCmn1Tfu7JLkoKQAJdA9UdApOauhMl
	 4XO0INN0PmyX2+gLBjl7l3N+hsUXXI48FJ8pipi6C3uAMX/bA2jSIUSQ5+S0FK4Yw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XtpoieQO;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qN72qAzn;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fn7aZofs;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=scVIbfTt;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC5F606A339;
	Tue, 15 Dec 2026 15:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC5F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XtpoieQO;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qN72qAzn;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fn7aZofs;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=scVIbfTt
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C584A1FBED;
	Tue, 15 Dec 2026 15:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797347185; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5rkump45D9n+/AxP1tL44UumdXwDbTPKs3uONXP8Nuc=;
	b=XtpoieQOUQibS4alhqdfqSh3KXb4BdepjbeMhmOm4OzN9YP0zFn7WTF9Lnb1HhPinonXt3
	eWGSSSj6fiCnQmJaqhck4oy7IXN/lEK9flR0myNihvMVBaTxuAT4+yBxcKvBNoRWvSFwH1
	ilpA4yyJrHCOh+SxNI9m9Oo2MZmkiTk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797347185;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5rkump45D9n+/AxP1tL44UumdXwDbTPKs3uONXP8Nuc=;
	b=qN72qAznqgNLIQUuLdI/pau7R6mKPHcqN2Q4NgL5TLg27zGcOLpb6TOyWVdGS3KbJfd/RN
	JLo8nG+8BJzlAIBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797347183; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5rkump45D9n+/AxP1tL44UumdXwDbTPKs3uONXP8Nuc=;
	b=fn7aZofs57g8JfvqAkZTAWY/ZRmBm9hLxSOemVkGKkMvnVO961HFGYIiGBmbXXqybe0uwe
	xukP3PKzaq74EP7CyXaV9TzHMFEporIjPm2ntItwJJoExr8SzCO7Nknya+mQeZZrzuxPyk
	NSDUt58F5rVZFkDrHKf8juY5zZailXk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797347183;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5rkump45D9n+/AxP1tL44UumdXwDbTPKs3uONXP8Nuc=;
	b=scVIbfTtFGqX83BRE6lHeySOUpvEQzpM1tLExpz2B4Y5JyFivXz9sfO7/ukoT58uwaOVMO
	f4oNN7P23VWBUWBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AE3001344F;
	Tue, 15 Dec 2026 15:06:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id J4NqKW9XIWt0BQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 15:06:23 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 5038111EA39; Tue, 15 Dec 2026 16:06:19 +0100 (CET)
Date: Tue, 15 Dec 2026 16:06:19 +0100
From: Jan Kara <jack@suse.cz>
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH v2] ext4: check a cached xattr block before comparing it
 for sharing
Message-ID: <5fxrpffvnz7rvl5xgtklhlyp35nmcg5ay4ociovwaeodqzl3eh@7sfquwmubdug>
References: <20261207112652.2350490-1-piyus@iiitd.ac.in>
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
In-Reply-To: <20261207112652.2350490-1-piyus@iiitd.ac.in>
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[11];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,vger.kernel.org,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,presceralabs.ai];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,iiitd.ac.in:email,imap1.dmz-prg2.suse.org:helo,presceralabs.ai:email,suse.com:email]
X-Spam-Score: -11.30
X-Spam-Flag: NO
X-Spam-Level: 

On Mon 07-12-26 16:56:52, Piyus Kedia wrote:
> ext4_xattr_block_cache_find() reads each block the mbcache offers with
> ext4_sb_bread() and hands it to ext4_xattr_cmp(), which memcmp()s the
> values at the candidate's own e_value_offs.  The mbcache entry outlives
> the buffer: once the clean buffer has been reclaimed, the block is read
> from disk again and nothing checks that copy.  If the block has changed
> on disk meanwhile - on a crafted image where a file's extent points at
> it, by a write to that file - e_value_offs can be anything up to 65535:
> 
>   BUG: KASAN: use-after-free in memcmp (lib/string.c:665)
>   Read of size 8 at addr ffff888027cfa3c0 by task poc/9468
>    memcmp (lib/string.c:665)
>    ext4_xattr_cmp (fs/ext4/xattr.c:3153) [inline]
>    ext4_xattr_block_cache_find (fs/ext4/xattr.c:3199) [inline]
>    ext4_xattr_block_set (fs/ext4/xattr.c:2074)
>    ext4_xattr_set_handle (fs/ext4/xattr.c:2518)
> 
> Check the candidate with ext4_xattr_check_block() first.  If that
> fails, fail the setxattr() as the read error above does, and clear
> MBE_REUSABLE_B so that later lookups skip the block.  Mark the blocks
> that ext4_xattr_block_set() writes itself as verified, as
> ext4_ext_grow_indepth() does, so that a block still in memory only gets
> the header test.
> 
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
> 
> Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

Looks good! Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> v2: on a failed check, clear MBE_REUSABLE_B; mark the blocks ext4 writes
> itself verified, so sharing one costs no extra checksum (Sashiko review).
> v1: https://lore.kernel.org/r/20261206183029.1771074-1-piyus@iiitd.ac.in/
> 
> Tested on d70570cf8003 (xattr.c as in master and ext4/dev): KASAN in
> memcmp() in 6 of 7 boots before; none in 2 boots with v2, where the first
> setxattr() fails with EUCLEAN and the next 29 get blocks of their own (with
> v1 all 30 failed).  Reproducer available on request.
> 
>  fs/ext4/xattr.c | 19 ++++++++++++++++++-
>  1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> index 277731c424a0..5de5fd687c4f 100644
> --- a/fs/ext4/xattr.c
> +++ b/fs/ext4/xattr.c
> @@ -2218,6 +2218,7 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
>  			memcpy(new_bh->b_data, s->base, new_bh->b_size);
>  			ext4_xattr_block_csum_set(inode, new_bh);
>  			set_buffer_uptodate(new_bh);
> +			set_buffer_verified(new_bh);
>  			unlock_buffer(new_bh);
>  			ext4_xattr_block_cache_insert(ea_block_cache, new_bh);
>  			error = ext4_handle_dirty_metadata(handle, inode,
> @@ -3188,6 +3189,7 @@ ext4_xattr_block_cache_find(struct inode *inode,
>  	ce = mb_cache_entry_find_first(ea_block_cache, hash);
>  	while (ce) {
>  		struct buffer_head *bh;
> +		int error;
>  
>  		bh = ext4_sb_bread(inode->i_sb, ce->e_value, REQ_PRIO);
>  		if (IS_ERR(bh)) {
> @@ -3196,7 +3198,22 @@ ext4_xattr_block_cache_find(struct inode *inode,
>  						 (unsigned long)ce->e_value);
>  			mb_cache_entry_put(ea_block_cache, ce);
>  			return bh;
> -		} else if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
> +		}
> +		/*
> +		 * The mbcache entry outlives the buffer: if the buffer was
> +		 * dropped since the block was checked, this is a fresh read
> +		 * that nothing has checked, and ext4_xattr_cmp() trusts the
> +		 * value offsets.
> +		 */
> +		error = ext4_xattr_check_block(inode, bh);
> +		if (error) {
> +			/* Do not offer this block for sharing again. */
> +			clear_bit(MBE_REUSABLE_B, &ce->e_flags);
> +			brelse(bh);
> +			mb_cache_entry_put(ea_block_cache, ce);
> +			return ERR_PTR(error);
> +		}
> +		if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
>  			*pce = ce;
>  			return bh;
>  		}
> -- 
> 2.34.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
