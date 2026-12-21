Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867568;
	b=5dWOoRGy63C9hc+Ec+xz0JdMLyTXWwq0GGkkZMxaa4Qu2E3etw4f99MNVr7Z3VCPNwiU
	 4no5ModWaoYchoogqLzbKC5KkiedbQ07SKlEny2Wj9WRuY7PBUwNlmTpbAr6ou9212rmw
	 2clfYOLquPkhzaXlKNYhghQGOnvWg9VCnYSW6Xjzn7TZbxy54UYKqib67k16eZzqxlLbR
	 lGZeqjmp1HBHzF1qKN8ntVEchZfw+eEw1R48tQNe1FPVNA3GycKJKGQ437ryJi4zG6Mmz
	 lUz2YMy7VUpHecBD+O7JJUYlEsDxiMaOU29llMAI3XJhZx3TTVzILM4GzpgZAGOeifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867568;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=6JczSRF7Bm4mxDS4URtm3185ON5SzdBNqaPjrO81wrs=;
	b=F9PsIc3tcQlbhokkiG6YJvNKGzyiV9PAiYW4JVq9d5rzBz59j40h7PdgBpip6+YzBVxG
	 yhnObWdgdj9coR0GtRhSJDvpXh9HSOip9VzOOeaOo0P3a/bnHAsd+AnH7TvzW5NQR85Mm
	 im11xlFbhNClS2PYf15kppKA/b+fbLNkNH45lDEwWetgjClxMTS8IIOaZu6oGBAMO37un
	 eg2oROn/F2ycbEYBU6mD21G3lg/bb2T//UoOavI9WE2NN7Y8BcadIeQUK8xY9DNy9X2nf
	 2qv6hJCqUTtEx8Yxjy2kojMXBkOfmkr9Y+Puh52cuHvn419vPVXtv8sjzb1eBCCk44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fcLilbn6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="27NBFl/a";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fcLilbn6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="27NBFl/a";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656EC606A31A;
	Mon, 21 Dec 2026 15:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fcLilbn6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=27NBFl/a;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fcLilbn6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=27NBFl/a
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 76D1C1FD39;
	Mon, 21 Dec 2026 15:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797867565; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6JczSRF7Bm4mxDS4URtm3185ON5SzdBNqaPjrO81wrs=;
	b=fcLilbn63suDVh6b3fiEGaJImjegFMC0+k5M2H5LOlxjeYYDQceuBV58ZVc+h6vh3+gbyV
	K0ledza+tXzQrwCBAjrqAKlNIbPVdV4epiJDZ+RYgd/HVOzwQMvBBpYTAj6Z6gubtvjXD+
	kDTR7Eg+SP9cs4OxPKW1W9ahDoro51Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797867565;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6JczSRF7Bm4mxDS4URtm3185ON5SzdBNqaPjrO81wrs=;
	b=27NBFl/aPUs8hIHhyY1O++d7Pzp406nlu0+zwvbYR7bW1OLo5e4KUcHtU6JFbOF2NPQLdu
	WmWULD0ZK/6OiwBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797867565; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6JczSRF7Bm4mxDS4URtm3185ON5SzdBNqaPjrO81wrs=;
	b=fcLilbn63suDVh6b3fiEGaJImjegFMC0+k5M2H5LOlxjeYYDQceuBV58ZVc+h6vh3+gbyV
	K0ledza+tXzQrwCBAjrqAKlNIbPVdV4epiJDZ+RYgd/HVOzwQMvBBpYTAj6Z6gubtvjXD+
	kDTR7Eg+SP9cs4OxPKW1W9ahDoro51Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797867565;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6JczSRF7Bm4mxDS4URtm3185ON5SzdBNqaPjrO81wrs=;
	b=27NBFl/aPUs8hIHhyY1O++d7Pzp406nlu0+zwvbYR7bW1OLo5e4KUcHtU6JFbOF2NPQLdu
	WmWULD0ZK/6OiwBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5FF23134B1;
	Mon, 21 Dec 2026 15:39:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wmH7FS1IKWvgUwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 15:39:25 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id EF2C3192651; Mon, 21 Dec 2026 16:39:20 +0100 (CET)
Date: Mon, 21 Dec 2026 16:39:20 +0100
From: Jan Kara <jack@suse.cz>
To: Lingxing Guo <lingxing.guo@linux.dev>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, 
	jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, harshadshirwadkar@gmail.com, linux-ext4@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] ext4: fix mount failure after fast commit of inline data
 conversion
Message-ID: <so3t3ziyblt6azfy3hsvf6i7juxvxxeb3p2ybnixb4ps3igd44@yi4txrvg6mbj>
References: <20261207123453.915681-1-lingxing.guo@linux.dev>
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
In-Reply-To: <20261207123453.915681-1-lingxing.guo@linux.dev>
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
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30
X-Spam-Flag: NO
X-Spam-Level: 

On Mon 07-12-26 12:34:53, Lingxing Guo wrote:
> When an inline data inode is converted to block-based storage,
> ext4_destroy_inline_data_nolock() removes the inline data and clears
> EXT4_INODE_INLINE_DATA. Some conversion paths then allocate data blocks
> within the same transaction, causing ext4_fc_track_range() to record
> the new block mappings. Its inline data check cannot prevent this,
> because the inline flag has already been cleared. The removal of the
> system.data xattr also bypasses the fast commit ineligibility mark in
> ext4_xattr_set_handle(), since the conversion calls
> ext4_xattr_ibody_set() directly.
> 
> If that conversion transaction is only fast committed before a crash,
> recovery replays the ADD_RANGE record against the on-disk inode, which
> is still in inline form. ext4_fc_replay_add_range() has no inline
> check (unlike ext4_fc_replay_inode()), so it calls ext4_map_blocks()
> on the inline inode, which misinterprets the inline data as block
> mappings and fails with EFSCORRUPTED, e.g. "inode #12: block
> 1684234849" (0x64636261, the first four bytes "abcd" of a 20-byte
> inline file). The filesystem can no longer be mounted:
> 
>   JBD2: journal recovery failed
>   EXT4-fs (vda): error loading journal
> 
> This was reproduced consistently: on a 64M filesystem freshly
> created with mkfs.ext4 -O inline_data,fast_commit, creating a
> 20-byte inline file, fsyncing it, ftruncating it to 100 bytes,
> fsyncing again and then cutting power (simulated by killing the
> VM) made the next mount fail in 4 out of 4 runs; the fast commit
> area contained HEAD, ADD_RANGE, INODE, TAIL while the on-disk
> inode still carried the inline flag.  With this patch all runs
> mount cleanly and the file is recovered with its new size.
> 
> Fix this by marking the conversion transaction as fast commit
> ineligible in ext4_destroy_inline_data_nolock(), immediately after
> clearing EXT4_INODE_INLINE_DATA. This forces a full JBD2 commit,
> preserving the inode format transition and xattr removal together.
> 
> Placing the check in the common inline data destruction path covers
> all callers without depending on their individual fast commit
> tracking behavior.
> 
> Fixes: 8016e29f4362e ("ext4: fast commit recovery path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>

Makes sense. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inline.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index acdc65ce47960..1a6f0df1f35d0 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -502,6 +502,18 @@ static int ext4_destroy_inline_data_nolock(handle_t *handle,
>  	}
>  	ext4_clear_inode_flag(inode, EXT4_INODE_INLINE_DATA);
>  
> +	/*
> +	 * Converting inline data changes the interpretation of i_block
> +	 * and removes the system.data xattr. Some conversion paths then
> +	 * allocate blocks and track ADD_RANGE records after the inline flag
> +	 * has been cleared. During recovery, these records may be replayed
> +	 * against the old inline inode, interpreting file contents as block
> +	 * pointers and aborting journal recovery.
> +	 *
> +	 * Force a full commit of the conversion transaction.
> +	 */
> +	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR, handle);
> +
>  	get_bh(is.iloc.bh);
>  	error = ext4_mark_iloc_dirty(handle, inode, &is.iloc);
>  
> -- 
> 2.34.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
