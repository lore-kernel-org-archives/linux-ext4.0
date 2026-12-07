Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641220;
	b=nyZW9JrzBRQ/XxgxMXrrMWut/vwQ/iJAS1GALT/ZojnIpeD8Oaz0qERV8mxv1LDmVaIc
	 cZJTlUbfMN0Bn+hMJiId35Uvuhvzz93HElWpuVkpE2jrA+CafOoXRaCtLIhdGbHp3FEm7
	 Md14v8rieFcFWMf1tMC/FQP+Qa80LtSBcqT9LG1oFa+aZTlbn9oz4+A2FuPsKk0dKZUJ4
	 FBiA9K+HeJmOw+cn7GkcBYgx3RaEyGfpFkx4Xb2lHiyv/BihI7yyyLc+V7HLlkMzevWh2
	 FM+csgQCeHVYELnnhA8nGKtxbwWbE3RdRmepB5LiC98yDE5NR080DeSyFBkmW4ZZjTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641220;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=lPrre6fZhseWi6XbgtY4RnO7ygHXDq04it/HBsya2Rk=;
	b=Qw1iG1mrkIFmb0fQSxvF/J7yYrTLHs++V26qIUW2J/yTkmfe4sJDOEH2zQXpM9TfI2a0
	 6sG1BT/83vCOeecr69r7je6rBA6QPC7PKXw2eYRSkuDCsKOgGuAirxbwE0Poy+sieUaee
	 SBzAXlhSnfDI+VrXbXzvWPbnZ34+02rBAULMJvwHI0RTmnMef4WC6PzKC5RQ1BYoLbVmD
	 M5X5U5vjfCBrdrlQ0uhlbl7O9C2mBsuU2SIOVRZHib9nW/UIicowStvmj9tGsNx9+Rspc
	 cgHjBXjMRbSad5LFPgPdEMVjAWMY1SRnr8PVkBF1hdQxBz472aMhDZGJA6PGlHZvOSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qlNMriET;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hq3P5Z7i;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=C1HYktnZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8DwkiGpv;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF7C606A321;
	Mon,  7 Dec 2026 11:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF7C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qlNMriET;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hq3P5Z7i;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=C1HYktnZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8DwkiGpv
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id ECBEE21085;
	Mon,  7 Dec 2026 11:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796641211; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lPrre6fZhseWi6XbgtY4RnO7ygHXDq04it/HBsya2Rk=;
	b=qlNMriETH9JzYF0rlSmP20USQzkAaW1mB0aAZjXP6G25UIXvuGeYDsilo7hqpv3dgTKg6t
	GwccqMCbxMeUqohq4SU+pib1f/LFSiJ8gfZ+uDNZHyVpOrHUd/rMPnZ1xpJYUElQVIUf1D
	1s7bzGMLFyboohqHBijhwevLc+F4e98=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796641211;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lPrre6fZhseWi6XbgtY4RnO7ygHXDq04it/HBsya2Rk=;
	b=Hq3P5Z7i0WmiYHh38Rviw4vJicdGHKXhqo7EyZWBGlUQaf6nP90WAMRR8/5L90NsPUoTZy
	ngN9imKz61n2HVBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=C1HYktnZ;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=8DwkiGpv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796641210; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lPrre6fZhseWi6XbgtY4RnO7ygHXDq04it/HBsya2Rk=;
	b=C1HYktnZlDW/2yZxMjtyG+cHXlFpbM4cP0oSc1feT/OmzWUfQLEXOp5xaSKaF4IyVzNzga
	K0WoyCc7i6pMZOjy7bdiO4BCj9Wm+8jIJ57P0+9nmJJvlp7tEREb/REedCQNeJK5ShWpSW
	8/Wm+PWZr6eIh0vL98GHLhmx0/jP3HM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796641210;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lPrre6fZhseWi6XbgtY4RnO7ygHXDq04it/HBsya2Rk=;
	b=8DwkiGpvuzapNJQn3GCH/sYMehUu6HclgT7nuladzJ4RofMJNo5IfVymxeGhBIKKmzLXiJ
	lIJ12aCvC1Noq4Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C0B561352B;
	Mon,  7 Dec 2026 11:00:10 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Fj6aJrqRFmssEgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 11:00:10 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 4A2C8B036B; Mon, 07 Dec 2026 12:00:10 +0100 (CET)
Date: Mon, 7 Dec 2026 12:00:10 +0100
From: Jan Kara <jack@suse.cz>
To: Florian Schmaus <flo@geekplace.eu>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Tao Ma <boyu.mt@taobao.com>, linux-ext4@vger.kernel.org, 
	Ulrich =?utf-8?Q?M=C3=BCller?= <ulm@gentoo.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] ext4: don't zero uptodate buffers in
 ext4_readpage_inline()
Message-ID: <6vavh2jguj6ocldw6g2364l6ifgwobhsnsubsqbafdx43c2ywg@chdm223tut6g>
References: <20261203-ext4-inline-readpage-v1-0-1dd69e69f53b@geekplace.eu>
 <20261203-ext4-inline-readpage-v1-1-1dd69e69f53b@geekplace.eu>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203-ext4-inline-readpage-v1-1-1dd69e69f53b@geekplace.eu>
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
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,taobao.com,vger.kernel.org,gentoo.org];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,geekplace.eu:email]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: ECBEE21085

On Thu 03-12-26 11:06:29, Florian Schmaus wrote:
> When a file with inline data outgrows the inode, ext4 with delayed
> allocation moves the data out of the inode in two steps, and the second
> step only happens at writeback. If the block size is smaller than the
> page size, such as 1 KiB blocks on x86, reading the file between the two
> steps can replace freshly written data with zeroes, which writeback then
> puts on disk.
> 
> The first step, ext4_da_convert_inline_data_to_extent(), copies the
> inline data into the first folio and clears EXT4_STATE_MAY_INLINE_DATA.
> The inline data itself and EXT4_INODE_INLINE_DATA stay in place until
> the second step, when writeback calls ext4_destroy_inline_data(). Until
> then, ext4_read_folio() hands every folio to ext4_readpage_inline(),
> which assumes that only the first folio can hold data and zero-fills any
> other folio that is not uptodate.
> 
> If the block size is smaller than the folio size, buffered writes that
> fill a folio only partially leave the written buffers uptodate, but not
> the folio. The last folio of a file written with small appending writes
> is a typical example. Reading such a folio through ->read_folio() before
> writeback replaces the written data with zeroes and marks the folio
> uptodate. The folio is still dirty, so writeback then puts the zeroes on
> disk as well.
> 
> Whether a read hits this depends on how it accesses the folio. read(2)
> copies a range that lies within uptodate buffers directly, see
> ->is_partially_uptodate(), but calls ->read_folio() if the requested
> range reaches into a buffer that is not uptodate, even one past EOF.
> Page faults and splice, e.g. sendfile(2), always call ->read_folio() for
> a folio that is not uptodate. With 1 KiB blocks and inline_data, a file
> created with a few small writes and read back in one go loses its tail.
> This prints 904 instead of 0:
> 
>   # mkfs.ext4 -b 1024 -O inline_data /dev/vdX && mount /dev/vdX /mnt
>   # python3 -c '
>   import os
>   fd = os.open("/mnt/f", os.O_WRONLY | os.O_CREAT | os.O_TRUNC)
>   for i in range(50):
>       os.write(fd, b"x" * 100)
>   os.close(fd)
>   fd = os.open("/mnt/f", os.O_RDONLY)
>   print(os.read(fd, 65536).count(0))'
>   904
> 
> Gentoo's portage hit this once Python 3.14 started to read stdin with a
> 128 KiB buffer (Gentoo bug #987733): bash had written the ebuild
> environment with many small writes, Python read it back with a tail of
> NUL bytes, causing bash to refuse to source the result.
> 
> Fix this by zeroing only the buffers that are not uptodate and marking
> them uptodate, leaving the others alone. As long as the inode has inline
> data, no data blocks are allocated to the file, so a buffer that is not
> uptodate is a hole. Folios without buffers are zeroed as before.
> 
> Fixes: 9c3569b50f12 ("ext4: add delalloc support for inline data")
> Reported-by: Ulrich Müller <ulm@gentoo.org>
> Closes: https://lore.kernel.org/ucxrjwzcv@gentoo.org
> Closes: https://bugs.gentoo.org/987733
> Cc: stable@vger.kernel.org
> Signed-off-by: Florian Schmaus <flo@geekplace.eu>

This looks like a nasty data corruption. Thanks for debugging that! The fix
looks as a good stop-gap solution so feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

Longer term I've already suggested to someone to reconcile various ways
ext4 uses to convert inline data to out-of-line but let's fix the data
corruption first.

								Honza

> ---
>  fs/ext4/inline.c | 40 +++++++++++++++++++++++++++++++++++++---
>  1 file changed, 37 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index acdc65ce4796..d5d42b288c64 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -558,6 +558,39 @@ static int ext4_read_inline_folio(struct inode *inode, struct folio *folio)
>  	return ret;
>  }
>  
> +/*
> + * Zero the parts of a folio beyond the inline data that are not uptodate.
> + *
> + * ext4_da_convert_inline_data_to_extent() leaves the inline data in place
> + * until writeback, so buffered writes may already have put data into this
> + * folio. With a block size smaller than the folio size, a folio that was
> + * only partially written is not uptodate, but the buffers that were written
> + * are, and they hold the only copy of that data, so keep them. All other
> + * blocks of the folio are holes: as long as the inode has inline data, no
> + * blocks are allocated for it, so they read as zeroes.
> + */
> +static void ext4_inline_zero_folio(struct folio *folio)
> +{
> +	struct buffer_head *head = folio_buffers(folio);
> +	struct buffer_head *bh;
> +	size_t offset = 0;
> +
> +	if (!head) {
> +		folio_zero_segment(folio, 0, folio_size(folio));
> +		return;
> +	}
> +
> +	bh = head;
> +	do {
> +		if (!buffer_uptodate(bh)) {
> +			folio_zero_range(folio, offset, bh->b_size);
> +			set_buffer_uptodate(bh);
> +		}
> +		offset += bh->b_size;
> +		bh = bh->b_this_page;
> +	} while (bh != head);
> +}
> +
>  int ext4_readpage_inline(struct inode *inode, struct folio *folio)
>  {
>  	int ret = 0;
> @@ -569,13 +602,14 @@ int ext4_readpage_inline(struct inode *inode, struct folio *folio)
>  	}
>  
>  	/*
> -	 * Current inline data can only exist in the 1st page,
> -	 * So for all the other pages, just set them uptodate.
> +	 * Current inline data can only exist in the 1st page. The other
> +	 * pages hold either nothing or data written after a delalloc
> +	 * conversion that has not been written back yet.
>  	 */
>  	if (!folio->index)
>  		ret = ext4_read_inline_folio(inode, folio);
>  	else if (!folio_test_uptodate(folio)) {
> -		folio_zero_segment(folio, 0, folio_size(folio));
> +		ext4_inline_zero_folio(folio);
>  		folio_mark_uptodate(folio);
>  	}
>  
> 
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
