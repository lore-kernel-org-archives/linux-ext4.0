Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261605;
	b=wMqByhlfsIqUFukwtc9c6U9r4YqUvK9H51Z3l/6gEVgZAmW0DPryGcUdGudGQ0vKoWGf
	 rS89HN3jV74TbWVhdWlDmpRQ+lMwNlUZKKC9dMxJnzcQPCA/j6DBXbNHkKueIEsBr4rWR
	 HT9IggLB4LDTY74zuFpbCsFL96OSjIEfa1w+UhLiyB/2xvJShDC8ehowTNC/YYiEDs759
	 E2/HBSOy9/tAAcP8OAhvwGsJaa8TfkIiHMnMfzEQJbb4OM+T2vTNLHcqwHUC96TrtFe0v
	 2TL3uRYmV4cXiS1lFChP6Q0OtKoGbG/g5rCae6USSAvK3Y5sn7ErUZ41kTxuULVnARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261605;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=K6LKSNCMxtQ2xx6amTGLDrPTd5/bEYQjuGvhAa999uw=;
	b=aF9bx8w0SDgE5Kk8nwYXtWhtvp3ow+KWnkTrcdrlz5ppU7fBo7y4mBsoDFcuIzxfGMru
	 erd7cfssbJ5p0N7POgnHgUp/M96nlpx9sBrfrcs7Ieh9tgMaVUWvvsKNAhYpx/f4jRBNg
	 8jtNUSFSsOXT6OhaQgcvfrcHBH+LR4cgcjzyuRtZOLqX9sSCxlo9V5ai7+byrj6jt0tVV
	 GR9wHV/UvvkAjBVxtTPhO5jl5/IQUY+wG1vtLoCWBdHUR/YuI/9+kCpNfH10ZlWof5HfA
	 InAaXiUB3AnvCj6cIczzivgQui8s9M64RIbRQYxTBwy5Lnqh98qZdEwyjXOaIiQNUVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1dFoxxLY;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=soq3t3hv;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1dFoxxLY;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=soq3t3hv;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595A2606A31D;
	Mon, 14 Dec 2026 15:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1dFoxxLY;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=soq3t3hv;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1dFoxxLY;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=soq3t3hv
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 560141FCE1;
	Mon, 14 Dec 2026 15:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797261603; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=K6LKSNCMxtQ2xx6amTGLDrPTd5/bEYQjuGvhAa999uw=;
	b=1dFoxxLYBUqZTFbAx93TrTH4z4qMAS07ydFqhLWtlN/D1lGko42DFF8RyyC2EChMuNBidA
	oPcagCwy8oJ5VXoyq492ySQ7UXlPJ9hpOUZlBUA98ERYWP8o9M3Ly2lRVvejWr3vuZ2om3
	7bwSQH/s1+rIwU5mbBltxHUfkeNdX44=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797261603;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=K6LKSNCMxtQ2xx6amTGLDrPTd5/bEYQjuGvhAa999uw=;
	b=soq3t3hvo+jBYg8Z0y32W4CFcrFEkHMTgtY0gUOHcMNXMBhpWYbE0lO9DThzdGpEWfZAkc
	lz6oxI11lUEzV4DA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797261603; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=K6LKSNCMxtQ2xx6amTGLDrPTd5/bEYQjuGvhAa999uw=;
	b=1dFoxxLYBUqZTFbAx93TrTH4z4qMAS07ydFqhLWtlN/D1lGko42DFF8RyyC2EChMuNBidA
	oPcagCwy8oJ5VXoyq492ySQ7UXlPJ9hpOUZlBUA98ERYWP8o9M3Ly2lRVvejWr3vuZ2om3
	7bwSQH/s1+rIwU5mbBltxHUfkeNdX44=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797261603;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=K6LKSNCMxtQ2xx6amTGLDrPTd5/bEYQjuGvhAa999uw=;
	b=soq3t3hvo+jBYg8Z0y32W4CFcrFEkHMTgtY0gUOHcMNXMBhpWYbE0lO9DThzdGpEWfZAkc
	lz6oxI11lUEzV4DA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 27528134E6;
	Mon, 14 Dec 2026 15:20:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id d11fNyIJIGsabwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 15:20:03 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 948AE11E72A; Mon, 14 Dec 2026 16:20:02 +0100 (CET)
Date: Mon, 14 Dec 2026 16:20:02 +0100
From: Jan Kara <jack@suse.cz>
To: Zizhen Liu <pointerliu@126.com>
Cc: Jan Kara <jack@suse.cz>, Ritesh Harjani <ritesh.list@gmail.com>, 
	linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ext2: don't trace the kiocb after direct I/O was queued
Message-ID: <jx5dvs6cwu2t2ezlkk74p225oxhc7dxvw26epchm5c2whb3nj7@ys46lvpvtl2l>
References: <20261212130442.1494142-1-pointerliu@126.com>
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
In-Reply-To: <20261212130442.1494142-1-pointerliu@126.com>
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[126.com];
	FREEMAIL_ENVRCPT(0.00)[126.com,gmail.com];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30
X-Spam-Flag: NO
X-Spam-Level: 

On Sat 12-12-26 21:04:42, Zizhen Liu wrote:
> ext2_dio_read_iter() and ext2_dio_write_iter() should not dereference iocb
> after iomap_dio_rw() has queued asynchronous direct I/O and returned
> -EIOCBQUEUED.
> 
> Currently, ext2_dio_read_iter() and ext2_dio_write_iter() unconditionally
> call trace_ext2_dio_read_end(iocb, ...) and
> trace_ext2_dio_write_end(iocb, ...) even when ret == -EIOCBQUEUED. Once
> iomap_dio_rw() queues asynchronous I/O, the completion handler owns iocb
> and callers such as the LIO fileio backend may free the object embedding
> iocb inside ->ki_complete() before iomap_dio_rw() returns. When either end
> tracepoint is enabled, ext2_dio_class TP_fast_assign dereferences
> iocb->ki_filp, iocb->ki_pos, and iocb->ki_flags on freed slab memory,
> matching the bug class fixed in commit a63f17c4caca ("ext4: don't use
> the kiocb after a direct read was queued").
> 
> Skip trace_ext2_dio_read_end() and trace_ext2_dio_write_end() when
> iomap_dio_rw() returns -EIOCBQUEUED.
> 
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified in QEMU on mainline v7.4-rc6.
> 
> Fixes: 6e335cd789be ("ext2: Add direct-io trace points")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>

I believe the same as Amir [1] replied holds here and this fix is not
necessary.

								Honza

[1] https://lore.kernel.org/all/CAOQ4uxg_UtLjxHjr-sj_4J8BoLLoZfMx0dsy1Zhx-P8nTXT0ag@mail.gmail.com

> ---
>  fs/ext2/file.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext2/file.c b/fs/ext2/file.c
> index f4607a039b0b..39a5ebe17f25 100644
> --- a/fs/ext2/file.c
> +++ b/fs/ext2/file.c
> @@ -57,7 +57,8 @@ static ssize_t ext2_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
>  	inode_lock_shared(inode);
>  	ret = iomap_dio_rw(iocb, to, ext2_iomap_next, NULL, 0, NULL, 0);
>  	inode_unlock_shared(inode);
> -	trace_ext2_dio_read_end(iocb, to, ret);
> +	if (ret != -EIOCBQUEUED)
> +		trace_ext2_dio_read_end(iocb, to, ret);
>  
>  	return ret;
>  }
> @@ -169,7 +170,8 @@ out_unlock:
>  	inode_unlock(inode);
>  	if (status)
>  		trace_ext2_dio_write_buff_end(iocb, from, status);
> -	trace_ext2_dio_write_end(iocb, from, ret);
> +	if (ret != -EIOCBQUEUED)
> +		trace_ext2_dio_write_end(iocb, from, ret);
>  	return ret;
>  }
>  
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
