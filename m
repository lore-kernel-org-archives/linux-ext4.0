Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131063;
	b=r7KbjaTx0FWFKJ+Q9If2DUoutmltQZ33vAaIPdzzFgiuhE3XWsrwtcLNabsWJp0kI5V+
	 Ud5nnpE9ptTFfZiSonthPQA2zcVqmmkdg/bjeUM0r4tEq8F74g+jyeQwRAumDjVYDeTWV
	 STVHbiOssw76w/bIzni4OYlCwNmFa5BUBI/uN8KAeursZHRb1AGJTiCsNae3ZQMawCw2c
	 bs1S689+3sn57wbAmXWQBl1Y5KNxn7BeQRu7Ej1cXBZO6rRgd3Wl3+qhhZnHsM6IEg+y4
	 G+59dL3gx9CvcluT/m0y3HOJTk+lkRJaE4CRPAVOQGRG68FlA1bLZZBJerfqvUvo7zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131063;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=OI0t7HxVJBQpzUKNQzUDcp+ObbGvIxa03WZEqGYp+Vg=;
	b=w4aASiLeiP2CYj43xrNCAoBgMVthQNmxLVbopvZTD+Px+5cciYpmGA0Fb72JnKusEEyK
	 K86v3s2xBGfqL3u2IjeXZ5aFfz9tts0i2K7rGpeK3dlECbhXv5uQt1z29Tygslf8ROPEk
	 c+sJ9TK1r9jqwjBnkwzbmD8H66DkJIx/qieWlaWxp22jy0CUOhdCQbFbfPYX7RnMigNNr
	 l0bm8lg4mkSj4rxSF/NsFhKPqTBIPpa/+IWN6NDjo8hTHbg9k/RvHi7fAYyuCr8xLQ4YN
	 59+sVDgY8QNZKqQ6oUXqRmtopYDOBlOOJO0lTRh96IlLQ5FgJxy4cr55h06103yjcag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XrhCV0xo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jwc4cOJk;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XrhCV0xo;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jwc4cOJk;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14287606A31A;
	Tue,  1 Dec 2026 13:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14287606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XrhCV0xo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jwc4cOJk;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XrhCV0xo;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jwc4cOJk
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2CFB92204D;
	Tue,  1 Dec 2026 13:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796131061; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OI0t7HxVJBQpzUKNQzUDcp+ObbGvIxa03WZEqGYp+Vg=;
	b=XrhCV0xotOBt5RouLN94Lv0RyDjbj9C+5DxNSv4d4UK3EVktaLmEFgNqt5SCYfIMBq1TxZ
	CaDX10LvM+ndLlNMjihQndlcfLq4KsQxk33Z9zuMru5BmETsuP3XcqgmNNv3S0aoLlk8+y
	20K8QWCkSJpdMb6ATQB4AdqGjIMbvkk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796131061;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OI0t7HxVJBQpzUKNQzUDcp+ObbGvIxa03WZEqGYp+Vg=;
	b=jwc4cOJk9SXtH5kr57OYMVr2rxJrw/g2FDNOYWM/PSwI1FhztcBCmS+BY1woCqyr9/0THd
	m2AlH4D80utO/VDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796131061; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OI0t7HxVJBQpzUKNQzUDcp+ObbGvIxa03WZEqGYp+Vg=;
	b=XrhCV0xotOBt5RouLN94Lv0RyDjbj9C+5DxNSv4d4UK3EVktaLmEFgNqt5SCYfIMBq1TxZ
	CaDX10LvM+ndLlNMjihQndlcfLq4KsQxk33Z9zuMru5BmETsuP3XcqgmNNv3S0aoLlk8+y
	20K8QWCkSJpdMb6ATQB4AdqGjIMbvkk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796131061;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OI0t7HxVJBQpzUKNQzUDcp+ObbGvIxa03WZEqGYp+Vg=;
	b=jwc4cOJk9SXtH5kr57OYMVr2rxJrw/g2FDNOYWM/PSwI1FhztcBCmS+BY1woCqyr9/0THd
	m2AlH4D80utO/VDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E169A133F6;
	Tue,  1 Dec 2026 13:17:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yvpKLvTIDmumAwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 13:17:40 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 6BD0151510; Tue, 01 Dec 2026 14:17:40 +0100 (CET)
Date: Tue, 1 Dec 2026 14:17:40 +0100
From: Jan Kara <jack@suse.cz>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Zhang Yi <yi.zhang@huaweicloud.com>, stable@vger.kernel.org
Subject: Re: [PATCH] jbd2: skip updating journal superblock on -ESHUTDOWN
 abort
Message-ID: <ckqiugut657flnongacezhlunyz6qzjdwxuux26bufyitrqvo2@zrj552bnr2nk>
References: <20261201073538.33788-1-zhujia.zj@bytedance.com>
 <x2omgobxa5zl7nieqhx2bqjvreteoszuayzsb6yxlxwg7l2x6q@henicx2li65z>
 <20261201123234.85345-1-zhujia.zj@bytedance.com>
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
In-Reply-To: <20261201123234.85345-1-zhujia.zj@bytedance.com>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	URIBL_BLOCKED(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.80
X-Spam-Level: 
X-Spam-Flag: NO

On Tue 01-12-26 20:32:34, Jia Zhu wrote:
> On Tue, Dec 01, 2026 at 11:29:06AM +0100, Jan Kara wrote:
> > Thanks for the fix but I think instead of this special-casing of shutdown,
> > we should just modify jbd2_write_superblock() to properly detect dead
> > device and stop doing IO to it. In fact we have there such check:
> >
> >         /* Buffer got discarded which means block device got invalidated */
> >         if (!buffer_mapped(bh)) {
> >                 unlock_buffer(bh);
> >                 return -EIO;
> >         }
> >
> > but it doesn't work for this shutdown path because invalidate_bdev() gets
> > called only after ->mark_dead() callback is done. So just enhance this
> > check to something like:
> >
> >         /*
> >          * If buffer got discarded or gendisk is dead, the device doesn't
> >          * exist anymore.
> >          */
> >         if (!buffer_mapped(bh) || !disk_live(bh->b_bdev->bd_disk))
> 
> Hi Jan,
> 
> Thanks for the review!
> 
> My concern with !disk_live() in jbd2_write_superblock() is that on an
> orderly removal of a healthy disk, disk_live() becomes false before
> the final sync:
> 
>   __del_gendisk()
>     bdev_unhash(part)                      /* disk_live() is now false */
>     blk_report_disk_dead(disk, false)
>       fs_bdev_mark_dead(bdev, false)
>         sync_filesystem(sb)                /* disk can still do I/O */
>           ...
>           jbd2_journal_commit_transaction()
>             if (JBD2_FLUSHED)
>               jbd2_journal_update_sb_log_tail()  /* retval ignored */
>                 jbd2_write_superblock()          /* -EIO, no abort */
>             /* commit succeeds with on-disk s_start still 0 */
>         sb->s_op->shutdown(sb)
> 
> Recovery could then treat the journal as empty and skip that transaction.
> (GD_DEAD isn't set until after blk_report_disk_dead() either.)
> 
> Checking disk_live() also misses blk_mark_disk_dead() (which doesn't
> unhash part0) and EXT4_IOC_SHUTDOWN(EXT4_GOING_FLAGS_NOLOGFLUSH) on an
> unresponsive device that is still live.

Fair, what I've suggested doesn't work.

> Fixing this in jbd2_journal_abort() instead avoids touching
> jbd2_write_superblock() at all.  When the journal has not been aborted
> before, there is no prior error recorded in s_errno, and
> jbd2_journal_update_sb_errno() would only convert -ESHUTDOWN to 0 and
> write 0 again.  If an error abort already happened first, the existing
> JBD2_ABORT branch still writes 0 to clear that error.
> 
> Would you be OK with keeping the fix in jbd2_journal_abort()?

I'm a bit nervous with skipping the superblock write (the errno update
isn't needed, that's correct, I was more concerned about some other fields
needing to be written back as this is practically their last chance to be
written). But after some more thinking that shouldn't be an issue so I'm ok
with your fix.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
