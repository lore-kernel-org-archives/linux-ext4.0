Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863227;
	b=WvpPhOWmvQVvW9Y/QiutHuG170XoVwh3yt7a73M8nTDQTuQJdKr9NSFAd8t1kbQEm6SI
	 P0fj4Viv70aoZsmOT8l5k1TlIbADaIJdPv9zMFGZK1R2yk/Kjl8q/16MkgjTN1NSTd+sL
	 v9xneYHklIBhmV149vBNvzjrm1Y1a9pMaxHZ1tSddp4usV+hdO4XTt4cmnEkk4ri28NCK
	 YCcLnBUTYCtOka2kZQLG/5yWy26XVyVx2L+pALC+fU8/TFhuQVsPfJc7e2lz6ZuSCPq6x
	 VDBD5lWcw3yeqV3T7dmsSqaA4LyUtVlhMR1/Xt+nRF5kELrpBquW8dIx7v7B7Dqs3zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863227;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=/h46b2mshNRLR++t5mRYO7T+BL1P2vMwJO/JTcTHg08=;
	b=b9kiPDMoz7TANBDrjLfTOjnhA5g1GWKNeMzaiADsYEHTSyDMr+hp3H8haACCAtmoM+Cc
	 90lEtAPe16aGmnjHbI0Ujhw+VjTXHQrKrvCwyoJv9EArs0WTCyiJYqNch6d4nWjWz9xz0
	 uar96JI1JSaOm/S9SOARWvb1h/g9FwETP/H14JlLv3H1JDBcqoNDPvtSKLlRBaworJw3Q
	 bydkloft+UvJQV+DsQ6CbdoKM+BV04HPXSxNjvsZsDVx7Sg+IDu0BjJpL7HSiQRVeRyL2
	 y/6kW5Wqm9+6QIorZ3qkmrY2lQd5yrDtt/sBKrWVYM8qxEYeJsII8YB3oZcVdNSmWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YWl0NGDv;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PD8IdCiA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PwgZcbYn;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ACBK8jcq;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDCF606A333;
	Mon, 21 Dec 2026 14:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDCF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YWl0NGDv;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PD8IdCiA;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PwgZcbYn;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ACBK8jcq
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D0156220F4;
	Mon, 21 Dec 2026 14:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797863225; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/h46b2mshNRLR++t5mRYO7T+BL1P2vMwJO/JTcTHg08=;
	b=YWl0NGDvELi7Pi+jKPHJrS5FPz0IKsu3p/D+KAztWIAKHiVzGElNVKvYmKiskr1yC29X59
	qFv+LWn/GNK9aM2x24e96VUMSIfUm8Dep/HB9a12qjWKDpRv6oKq6YHvIuWYhPAUUebWMp
	h7SLwtQRH0WjCzo0FGoSY0G81TfWerM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797863225;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/h46b2mshNRLR++t5mRYO7T+BL1P2vMwJO/JTcTHg08=;
	b=PD8IdCiADt6w0vlTDvpIhnwq1g0MdBQmGvPzn5aZtwHi9r0HINYt4lRXnVqD9PYi5Y9zV2
	Z0wALcdS+QDQy8Cw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797863224; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/h46b2mshNRLR++t5mRYO7T+BL1P2vMwJO/JTcTHg08=;
	b=PwgZcbYnE8IRznRqAaqyqfrsU/PNyzgfwh3wqxeL8Tm83eqpHdTPOLdn0iai5YScVFM5KE
	MbCQWiDupuH5wSpq16J5p6eMnHHIBR4UMS6aaZH6Hskcz33xeyqRHUnvuhrHdEKT9EXftu
	BmriI5Hm2Q5BMxPsSfgpfsAq7Js+7og=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797863224;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/h46b2mshNRLR++t5mRYO7T+BL1P2vMwJO/JTcTHg08=;
	b=ACBK8jcqFmVQ+zsAtTsG/FmCVpxPDhx9L0o17ftlf4Yy0BZH9WkIF1aB8oP3JR6wab1Sc+
	38KtjX9LBSbFeBCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 483A11339F;
	Mon, 21 Dec 2026 14:27:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Piw4DTg3KWskEgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 14:27:04 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id C6D4219261E; Mon, 21 Dec 2026 15:26:59 +0100 (CET)
Date: Mon, 21 Dec 2026 15:26:59 +0100
From: Jan Kara <jack@suse.cz>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
	Andrew Morton <akpm@linux-foundation.org>, Heming Zhao <heming.zhao@suse.com>, 
	Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, linux-ext4@vger.kernel.org, 
	ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org, Kun Hu <huk23@m.fudan.edu.cn>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2] jbd2: fix NULL superblock deref and lost error on
 journal load failure
Message-ID: <ur7g5iyb7t4xncncyid4j75mikxfg5n5grb6datds5rg2fjqbd@esgioknac2bb>
References: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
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
In-Reply-To: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[fudan.edu.cn:email,suse.com:email,imap1.dmz-prg2.suse.org:helo,suse.cz:email,alibaba.com:email]
X-Spam-Level: 

On Sat 19-12-26 15:29:58, Joseph Qi wrote:
> journal_fail_superblock() clears journal->j_sb_buffer when the journal
> superblock cannot be validated or reset, so that jbd2_journal_destroy()
> will not write back a bogus superblock.  Two problems remain on that
> path.
> 
> First, jbd2_journal_destroy() calls jbd2_journal_abort() when
> jbd2_check_fs_dev_write_error() reports a writeback error, before it
> checks j_sb_buffer.  jbd2_journal_abort() -> jbd2_journal_update_sb_errno()
> dereferences j_sb_buffer unconditionally, so a NULL j_sb_buffer crashes:
> 
>   BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno
>   Write of size 8 at addr 0000000000000000
>   jbd2_journal_update_sb_errno (fs/jbd2/journal.c:2056)
>   jbd2_journal_abort (fs/jbd2/journal.c:2628)
>   jbd2_journal_destroy (fs/jbd2/journal.c:2179)
>   ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
>   ocfs2_mount_volume (fs/ocfs2/super.c:1817)
> 
> This is reachable when mounting a corrupted ocfs2 image:
> ocfs2_journal_init() marks the journal loaded, then jbd2_journal_load()
> -> journal_reset() fails with "Journal too short" and NULLs j_sb_buffer;
> the mount error path destroys the journal and aborts it on a recorded
> fs-dev writeback error.  Gating that abort on the fs-dev errseq, rather
> than the checkpoint IO error flag, is what lets it fire on mount failure.
> 
> Second, that writeback error is passed to jbd2_journal_abort() but not
> to the return value, and the only other place setting err (-EIO) is
> inside the if (journal->j_sb_buffer) block.  With j_sb_buffer NULL,
> jbd2_journal_destroy() returns 0 even though it aborted the journal.
> ocfs2_journal_shutdown() then treats the destroy as successful and calls
> ocfs2_journal_toggle_dirty(osb, 0, 0), clearing the dirty flag so the
> next mount skips recovery that should have run.
> 
> Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is
> NULL (there is no superblock buffer to update; this also covers the
> ext4 caller), and propagate the writeback error to
> jbd2_journal_destroy()'s return value so the caller does not mark the
> journal clean after a failed writeback.
> 
> Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
> Link: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
> Fixes: 62ec1707cb07 ("jbd2: replace journal state flag by checking errseq")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

Yeah, even better. Still feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

but my comment regarding BH_Verified still holds :)

								Honza


> ---
>  fs/jbd2/journal.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index a1d87655dde4..1351d6d012cc 100644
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
> @@ -2175,8 +2179,10 @@ int jbd2_journal_destroy(journal_t *journal)
>  	 */
>  	if (!is_journal_aborted(journal)) {
>  		int ret = jbd2_check_fs_dev_write_error(journal);
> -		if (ret)
> +		if (ret) {
>  			jbd2_journal_abort(journal, ret);
> +			err = ret;
> +		}
>  	}
>  
>  	if (journal->j_sb_buffer) {
> -- 
> 2.39.3
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
