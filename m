Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938526;
	b=binTUaoBhIFVQEWaB8PCAXzuqJ4mT/OvpyMw26IlJvXzV+6VmVPaSdjWSEE6md+OmJUP
	 6gTroRDoc8bUnZ93aNZWO6WRdJ49btY+/N2oAPwruurfMM7eLkamW7BIzoFdqve5Dlqlo
	 LJD5dUFp6Gj08DJDHkVOhDE6tiPIrxkyp2qzvg3IpWgRIfDMav/kTAf4qGHnaNrBtlPvj
	 CNRI26Mf7qm5izyNL9YPhFNIialPcskrf8IbwrOJ73yXQOSOa1/K+aVLKaK0BWbR0HiaF
	 aAvgE7UZ82X3UB3LtJjGYGSHVnubzqGhoetpdAeVTsas82XG8P7vaEMC6KcEDM/LRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938526;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=IZzsgq1EuasnjalJr+aPpv73zG2GHUF7cn1dOlbYtZQ=;
	b=rrTvgtyp5yKKe/nLbi37bJSvSxtFoOdp2ELAY22gtANVfBUnLRHlJtt0wO0MUIh8hSUR
	 2a3UGtPTOS9f+Lv1HzrNg1LAZdHyUnlLMv/BQFHjwLEngw1RHSGPoCydokS3u1GmticVe
	 RnRJpZ5hAsevBRLi7m+l6u/9QevC6h/Zo0XSfhoetmKN5wa0gooEN62UJ2Ndx5YObkkDb
	 +FLTDWYIBrKPDxjKtlH/7FHu9m+E4i7nkiGnqk/zKgUStAuGmerSSRKCUR/V8SDrrltfS
	 i4JwZEIA/EwWlyN3tGfXWoVcG7TcaLFrbPdl3Ey0iqrmCRNFnBTfY5ilkuGzBOugf5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=OxXARVJP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+aHERaxq;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rrIEusPD;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2YtSgyB9;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4535606A31A;
	Tue, 22 Dec 2026 11:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4535606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=OxXARVJP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+aHERaxq;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rrIEusPD;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2YtSgyB9
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8BAEA21E6B;
	Tue, 22 Dec 2026 11:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797938523; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IZzsgq1EuasnjalJr+aPpv73zG2GHUF7cn1dOlbYtZQ=;
	b=OxXARVJP170tS4O7Tr7PH3jvUEhY8t5zRs61cNrOaMRuWSios6PJH/e6m6I4kn94v4FnhX
	uDX9GsVgOLJgDJCg9TAmm/Mx6xcv+QRi0KtbbYAhJGzw19j0r3O/RrEvQJ5IsjvxNeL58A
	nlF2DtrpKwlcHy5ZTm2lPWkljlphrq8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797938523;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IZzsgq1EuasnjalJr+aPpv73zG2GHUF7cn1dOlbYtZQ=;
	b=+aHERaxqojz6xg7xd3y7KrabnYYsZJc+mrSM6A+hAqHOtBhGv4k9nUl+en9+Xy0v3f/ICx
	ff+rPIYW/GVHxpBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=rrIEusPD;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=2YtSgyB9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797938522; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IZzsgq1EuasnjalJr+aPpv73zG2GHUF7cn1dOlbYtZQ=;
	b=rrIEusPDGUbYoWmtrS3irDv8Ia0app1eJxurRR4B8q9BEv1NUFVKLBOKqUQTV67fTw60ZY
	ghwHTQrXUu01hBBuq5n55JaKrzAVZWYc/CE8uK9ye5JvNfJntSC6cvDXbkxGz4a8MWNZnP
	DMbjChfT0Sa/EI7uYNnulYs7PLjHttE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797938522;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IZzsgq1EuasnjalJr+aPpv73zG2GHUF7cn1dOlbYtZQ=;
	b=2YtSgyB9MGM3bnYDppw334gLRHUBH6WbT8wv+0NhWpcDhjRjz8uBuQdPj85JrJGYvKe517
	ZfkZun3SBWnNC/CA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 50B7213637;
	Tue, 22 Dec 2026 11:22:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0BkiD1pdKmvqCAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 22 Dec 2026 11:22:02 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id D1C271C0F17; Tue, 22 Dec 2026 12:21:57 +0100 (CET)
Date: Tue, 22 Dec 2026 12:21:57 +0100
From: Jan Kara <jack@suse.cz>
To: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	Lingxing Guo <lingxing.guo@linux.dev>, linux-ext4@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/8] ext4: restore inline data when converting it to
 an extent fails
Message-ID: <iwgz57mteyqy75xe24wa2musacr4n2k7bjrj3n7t6b6u6g7qxc@36ihw43ffvmy>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
 <20261222082857.734341-4-petr.vanek@e2b.dev>
 <5tegzfynstvpreh7zg55ejzhvqb4pijlar5x7ais4ijq5pc5ca@qftb6pmq73fs>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5tegzfynstvpreh7zg55ejzhvqb4pijlar5x7ais4ijq5pc5ca@qftb6pmq73fs>
X-Rspamd-Queue-Id: 8BAEA21E6B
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
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[15];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,linux.dev,vger.kernel.org,kernel.org];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,e2b.dev:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:email,suse.cz:dkim]
X-Spam-Level: 
X-Spam-Score: -11.51

On Tue 22-12-26 11:52:55, Jan Kara wrote:
> On Tue 22-12-26 09:28:52, Petr Vaněk wrote:
> > ext4_convert_inline_data_to_extent() drops the inline data before it
> > maps block 0.  If mapping fails, it truncates the file, but by then the
> > old bytes are only in the clean folio 0.  A write that starts past
> > block 0 never maps or dirties block 0, so once the folio is reclaimed
> > the file's old data is gone.
> > 
> > On a nodelalloc mount this happens whenever such a write fails with
> > -ENOSPC on a full filesystem:
> > 
> >   mkfs.ext4 -O inline_data /dev/vdb 64M
> >   mount -o nodelalloc /dev/vdb /mnt
> >   xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
> >   xfs_io -f -c "falloc 0 64m" /mnt/fill            # ENOSPC, fs is full
> >   xfs_io -c "pwrite -S 0x62 4096 4096" /mnt/small  # ENOSPC
> >   umount /mnt; mount -o nodelalloc /dev/vdb /mnt
> >   od -c /mnt/small                                 # 42 zero bytes, not 'a'
> > 
> > Restore the inline data from folio 0 when mapping block 0 fails.  The
> > folio is up to date and locked, and a failed mapping leaves it intact.
> > The -ENOSPC retry then finds the inline data again and converts it
> > properly, and the truncate that follows has no block to remove.
> > 
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/
> > Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
> 
> Looks good. Feel free to add:
> 
> Reviewed-by: Jan Kara <jack@suse.cz>

Hrm, but I can see Sashiko found a race with ext4_page_mkwrite(). I think
we need to properly synchronize ext4_convert_inline_data() against an
already running conversion in ext4_convert_inline_data_to_extent() so that
it rechecks & returns only once that is finished. Maybe we'll need a new
inode state for that so that we don't have to grab xattr_sem on each
ext4_page_mkwrite() call.

 								Honza
> 
> > ---
> >  fs/ext4/inline.c | 14 ++++++++++++++
> >  1 file changed, 14 insertions(+)
> > 
> > diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> > index 360c06441c8f..29ddd1654d07 100644
> > --- a/fs/ext4/inline.c
> > +++ b/fs/ext4/inline.c
> > @@ -24,6 +24,9 @@
> >  
> >  static int ext4_da_convert_inline_data_to_extent(struct address_space *mapping,
> >  						 struct inode *inode);
> > +static void ext4_restore_inline_data(handle_t *handle, struct inode *inode,
> > +				     struct ext4_iloc *iloc,
> > +				     void *buf, int inline_size);
> >  
> >  static int ext4_get_inline_size(struct inode *inode)
> >  {
> > @@ -654,6 +657,17 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
> >  	} else
> >  		ret = ext4_block_write_begin(handle, folio, from, to,
> >  					     ext4_get_block);
> > +	/*
> > +	 * Block 0 is not mapped, so put the inline data back from the folio:
> > +	 * a retry would find nothing to convert, and the data would survive
> > +	 * only in the clean folio.
> > +	 */
> > +	if (ret) {
> > +		void *kaddr = kmap_local_folio(folio, 0);
> > +
> > +		ext4_restore_inline_data(handle, inode, &iloc, kaddr, to);
> > +		kunmap_local(kaddr);
> > +	}
> >  	clear_buffer_new(folio_buffers(folio));
> >  
> >  	if (!ret && ext4_should_journal_data(inode)) {
> > -- 
> > 2.56.1
> > 
> -- 
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
