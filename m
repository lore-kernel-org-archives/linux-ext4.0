Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862403;
	b=vHEMxpW4iuaG1R/glsKOCF+TtP07TE7jbfotQq5+fNoYmYDE7bFwQ4N9YyvFokkeF+bp
	 ED7zUGCOx+01Bw61e4OxPzP7kibVMZhVMEKfL2dxoTkxgWax7taVynUNOsmU9C7PXFtPU
	 IpIHBTEilWrDlORs1FAAMFGlM+yIIiVKCh7mY87Edh1Dsv09mDg8FnOKw+ltzhGGv87SQ
	 O704FudkIEbAIj2cWp9JQUgoNJwnPlzi/1cIWfMKo2Dr5jbALOUMonV73ZaYZKg7wEoKR
	 VR8a6tAj0zS24Yv7u4lm2oaRCxBCw+Leml5RQ5qJtJjhA0UGhqLA4fxXsGH/d8EVv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862403;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=9PfHzkpcAfY5zD+yn0VcbXARx1N+QByeV5dbZvq2vAA=;
	b=0Tu9rZGrEVH2TcwZN20QmXne/RCdKCGlCcNhDm2NlXY0Cz4B9QbaN+LFyj6gAHdebps9
	 XY4DSwU2vgzPctUM0VVzJZ4B/+gi5k+ILqo2smoj/JFtuZ1B9c+H1h/h3sBVdTkR0U5Cq
	 HdsC3nGbGVhuIaZ4UbjIffZvz39UYVwV65x/WoD5LcHJD9sAPD8ufx+BCS2l2rS0Dm2th
	 /Tbn9yyqTOFZbNj4v9G8+YhsaDAzufgZU6Y5QW5me9R16BtojIbK8rV7+QdgByWNOc8gb
	 B6IEpwft/jBisDbH09YSM9FKDx3uluYMXSDThwj0kbbZE1VAFdRv4VfWBRv103IQFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=BpCuOaT8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Bj1DhNxv;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=To4PFIOZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=J4ihR6ek;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81319606A31A;
	Mon, 21 Dec 2026 14:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81319606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=BpCuOaT8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Bj1DhNxv;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=To4PFIOZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=J4ihR6ek
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 292C8224D8;
	Mon, 21 Dec 2026 14:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797862400; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9PfHzkpcAfY5zD+yn0VcbXARx1N+QByeV5dbZvq2vAA=;
	b=BpCuOaT8w+xETZkFl+pW6znyRcM2iHD08ehSXurGVcyWigtCLapGpAf3BLscSqElYc3Duk
	lCqSXoeGiifYFYdtDlIJVXHFrkE8SuaKb+A48Hu3J6RN5pw1EDmSDtLgdn22ykjBT7H8F6
	alavCOtSpmO7OQOwRjmIOllzz0IOQkY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797862400;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9PfHzkpcAfY5zD+yn0VcbXARx1N+QByeV5dbZvq2vAA=;
	b=Bj1DhNxv5lldi9uHYitEfyE4S2+sYEnpq+qSzG7DLwt+u/F/SheGuNgQtnliFQv01AmoBn
	GjM/kJ9fAkcbPaCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797862399; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9PfHzkpcAfY5zD+yn0VcbXARx1N+QByeV5dbZvq2vAA=;
	b=To4PFIOZnI81Tf9Gna5YQkLMjKB1a/Kvgzn10xtcje8qz9oVKajdmAgns49xkvKVZ9G2W3
	DIeDd4ZfXiMZuS12/h6aFiF/IYoe7ri3CzWEc2HfIsiD4ieCheoWqelgogsmEhx+rLE6nB
	grautzC49WclkyJ9bIlqFyBivkSx4hM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797862399;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9PfHzkpcAfY5zD+yn0VcbXARx1N+QByeV5dbZvq2vAA=;
	b=J4ihR6ekUyPDF/gCPz/mEjTU868dJCyG7Irux0aCGDRRTXk/YjHzpOh5AF8RF5soFIdjpo
	mLlv4F+tG1rPuoCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B46161339F;
	Mon, 21 Dec 2026 14:13:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xfVuJ/4zKWtxBQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 14:13:18 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 445F9192613; Mon, 21 Dec 2026 15:13:18 +0100 (CET)
Date: Mon, 21 Dec 2026 15:13:18 +0100
From: Jan Kara <jack@suse.cz>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
	Andrew Morton <akpm@linux-foundation.org>, Heming Zhao <heming.zhao@suse.com>, 
	Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, linux-ext4@vger.kernel.org, 
	ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org, Kun Hu <huk23@m.fudan.edu.cn>, 
	stable@vger.kernel.org
Subject: Re: [PATCH] jbd2: guard j_sb_buffer in jbd2_journal_update_sb_errno()
Message-ID: <a7iwna3c5e55ym45huocja3ppkirkxb7norybk2uhloak7mxyd@l3e4353savv5>
References: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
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
In-Reply-To: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
X-Spam-Flag: NO
X-Spam-Score: -12.80
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,fudan.edu.cn:email,imap1.dmz-prg2.suse.org:helo,alibaba.com:email,suse.cz:email]
X-Spam-Level: 

On Sat 19-12-26 10:42:56, Joseph Qi wrote:
> journal_fail_superblock() clears journal->j_sb_buffer when the journal
> superblock cannot be validated or reset, so that jbd2_journal_destroy()
> will not write back a bogus superblock.  jbd2_journal_destroy() guards
> j_sb_buffer before writing the superblock, but it first calls
> jbd2_journal_abort() when jbd2_check_fs_dev_write_error() reports a
> writeback error, and jbd2_journal_abort() -> jbd2_journal_update_sb_errno()
> dereferences j_sb_buffer unconditionally:
> 
>   BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno
>   Write of size 8 at addr 0000000000000000
>   jbd2_journal_update_sb_errno (fs/jbd2/journal.c:2056)
>   jbd2_journal_abort (fs/jbd2/journal.c:2628)
>   jbd2_journal_destroy (fs/jbd2/journal.c:2179)
>   ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
>   ocfs2_mount_volume (fs/ocfs2/super.c:1817)
> 
> This is reachable when mounting a corrupted ocfs2 image: ocfs2_journal_init()
> marks the journal loaded, then jbd2_journal_load() -> journal_reset() fails
> with "Journal too short" and NULLs j_sb_buffer; the mount error path destroys
> the journal and, if a fs-dev writeback error is recorded, aborts it and
> dereferences the NULL j_sb_buffer.
> 
> Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is NULL;
> there is no superblock buffer to update in that case.  This also covers the
> ext4 caller.
> 
> Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
> Link: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
> Fixes: f6f50e28f0cb ("jbd2: Fail to load a journal if it is too short")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

This is OK as a quick fix for stable so feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

Just as a suggestion, instead of setting j_sb_buffer to NULL, we could use
BH_Verified bit to indicate whether the buffer is valid and if
jbd2_write_superblock() would and jbd2_journal_destroy() would just avoid
writing the sb if BH_Verified is not set. That would IMHO be overall
cleaner and more robust approach.

								Honza

> ---
>  fs/jbd2/journal.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index a1d87655dde4..9d4efa824793 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c
> @@ -2053,6 +2053,10 @@ void jbd2_journal_update_sb_errno(journal_t *journal)
>  	journal_superblock_t *sb = journal->j_superblock;
>  	int errcode;
>  
> +	/* j_sb_buffer is NULL after journal_fail_superblock(); nothing to write */
> +	if (!journal->j_sb_buffer)
> +		return;
> +
>  	lock_buffer(journal->j_sb_buffer);
>  	errcode = journal->j_errno;
>  	if (errcode == -ESHUTDOWN)
> -- 
> 2.39.3
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
