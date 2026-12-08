Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740918;
	b=1ugWSdmUPxaMxXbeNqdjoNaCJDkxRnEU1+VYEEqt/zWlCz9kgplVazDDuVeC27glIdkE
	 nfqtEjhQO/ryRZ3RQcE+GMNVPJ/7YIf4YhomcYPMu730u/rnA6aCm2ZaV57y61LUfIm4f
	 TuIVD3qKk1xRpLPRNh7WcS3LuAXDqAAIWVH3T6UsAalVhvCbKGCyeNz4CPlDe1rYXhcr2
	 PVEosBlzg92lX+Az82xSHAXdHVxCr3tXcen49mnupCpOhB4phWVjktJl0owhJ+37a5ljS
	 R3BFtRG4EsXGZy+ZfumSodxF9IvGhs6F9IUURSuBf2m359q9nqHAhaahf7GcYboficg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740918;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=jV7TKr1TfuIl768fkTO6d6MAIO5E562TZTUx+Vvizd8=;
	b=KA4UkgaFRM7XkyCAeKSYOb2nLRv6oxldoejKSmtWfb4PnJgPXNYXS9zOsu9RenlJ/gid
	 RTMeiHobDrSK/+oxLHVTobw30B0cfRH/u1pFWkuG+lVZCpMQgEYgHq/cSZ7+vceb7t8yP
	 eT+YqjYil6V7abTLotzCNMWQ4wYGNjXb13Hz/ZKciAAR1gH3eaYT7NsyK0NFsn+TwvUf9
	 +NF5rOM9Z5Y2O+IeKf0UuCSomb2bzn8WlTp4O+Y6XXxYQSYYccGdt2U1ZywsUrSBT4Chn
	 SeIK8b54QD8SXlwJsJTbzuuJUHs17kAS/bnCH90nkQI4KcvubMG4fmUPcBTxHGJup8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=UdblvysG;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CFG8kwkn;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Oyt+uADG;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0H11wqJi;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D835606A31D;
	Tue,  8 Dec 2026 14:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D835606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=UdblvysG;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CFG8kwkn;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Oyt+uADG;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0H11wqJi
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id EBADB22414;
	Tue,  8 Dec 2026 14:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796740916; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jV7TKr1TfuIl768fkTO6d6MAIO5E562TZTUx+Vvizd8=;
	b=UdblvysGSYNTx/3kMjZLtQJmoemxJyDuFkGdVBPGQnB9O/line5wuyS8VxwmxHmHtBOgzr
	VC1jSBZO5+C4CQBQ+HVP+PmMSWCk0MrL3L1JXoIxuydoKcqH5dyMbZIr/sNaWn43i+QExg
	3TEsK4ciWMXd5gcfdf7Y9VPp36Jr04Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796740916;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jV7TKr1TfuIl768fkTO6d6MAIO5E562TZTUx+Vvizd8=;
	b=CFG8kwkn3Z2Az/qupDOWg/WHJxlH0354IOzclt94SmRVhFbq/jMzkIukdg/F5s26w4sraj
	nUwPaWHhWhrAjADA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796740914; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jV7TKr1TfuIl768fkTO6d6MAIO5E562TZTUx+Vvizd8=;
	b=Oyt+uADGBfOTwTuiXzJmLlrnXA3OYeZPdOHeIIGuo4DNGLYEXJjMz6rF0QGIIzQr+8m+h/
	lk5y6C1AGa0oCUr1gxuSzdkPrzbdVgWxJPfT/qScVYzMuv1bdgjkugGdNh/jqRzKaU+/3E
	IwvzheAWCb2aiwrNRtmGcwenVi6TFj8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796740914;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jV7TKr1TfuIl768fkTO6d6MAIO5E562TZTUx+Vvizd8=;
	b=0H11wqJisfT10swK16IdwdaW97XFlS8+FmLrbObXKfOgRBgi8iJNKXIA7S2BnzZPh/FjsU
	fmC+zT+vHY+eB4Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C1084134C6;
	Tue,  8 Dec 2026 14:41:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id O9fhJjIXGGvGMQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 08 Dec 2026 14:41:54 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 5270CC9E25; Tue, 08 Dec 2026 15:41:54 +0100 (CET)
Date: Tue, 8 Dec 2026 15:41:54 +0100
From: Jan Kara <jack@suse.cz>
To: Lingxing Guo <lingxing.guo@linux.dev>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Tao Ma <boyu.mt@taobao.com>, linux-ext4@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ext4: fix fdatasync(2) after in-place overwrite of
 inline data
Message-ID: <xdhlnspk6jjqhnyuha74pd6xwhncyeztqd3vgw6lzlkdcjng4x@pakmnugdh5kz>
References: <20261207100902.702076-1-lingxing.guo@linux.dev>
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
In-Reply-To: <20261207100902.702076-1-lingxing.guo@linux.dev>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	URIBL_BLOCKED(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,suse.cz:email,linux.dev:email];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,taobao.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,linux.dev:email,suse.cz:email,suse.com:email]
X-Spam-Score: -11.30

On Mon 07-12-26 10:09:02, Lingxing Guo wrote:
> For a file with inline data, a buffered write stores the new contents
> in the inode's raw buffer, which is journaled metadata;
> ext4_write_inline_data_end() clears the folio dirty flag and relies on
> mark_inode_dirty() to get the new contents into the running
> transaction.
> 
> However, when the write only overwrites existing bytes and does not
> change i_size, ext4_do_update_inode() computes need_datasync = 0 and
> only advances i_sync_tid, leaving i_datasync_tid pointing at an older
> transaction that has already been committed.  fdatasync(2) then picks
> that stale tid as its commit target, jbd2_complete_transaction()
> considers the tid already committed and returns success immediately,
> while the transaction carrying the new inline data is still running.
> A crash in that window can revert the file to its old contents even
> though fdatasync(2) reported success.
> 
> Fix it by recording the transaction that carries the inline data in
> i_datasync_tid, mirroring what ext4_journalled_write_end() has always
> done for data=journal writes, where file contents equally live in
> journaled metadata.
> 
> The issue was reproduced on ext4 with inline_data enabled and
> fast_commit disabled. After an in-place overwrite, fdatasync(2)
> returned success, but the original contents were restored after
> a simulated crash and journal replay.
> 
> The failure reproduced in all three trials. In comparison,
> fsync(2) preserved the new contents, and fdatasync(2) did so
> after applying this fix.
> 
> Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>

Ah, very good catch! Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inline.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index acdc65ce47960..bc7825f454eae 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -875,8 +875,16 @@ int ext4_write_inline_data_end(struct inode *inode, loff_t pos, unsigned len,
>  	 * ordering of folio lock and transaction start for journaling
>  	 * filesystems.
>  	 */
> -	if (likely(copied))
> +	if (likely(copied)) {
> +		/*
> +		 * Inline data lives in the journaled inode buffer, so
> +		 * fdatasync(2) has to wait for the transaction carrying
> +		 * it, in the same way as for data=journal writes (see
> +		 * ext4_journalled_write_end()).
> +		 */
> +		ext4_update_inode_fsync_trans(handle, inode, 1);
>  		mark_inode_dirty(inode);
> +	}
>  out:
>  	/*
>  	 * If we didn't copy as much data as expected, we need to trim back
> -- 
> 2.34.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
