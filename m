Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523045;
	b=sE8KS8e2z8c4cqrPHN1TqUklVZJnscka55stzfIDPJz3XIcsCqATk9CtuVD3AQNC6Cxg
	 kE/JFYBBOVwwVnIrvWdhvgUd0M/y1Aopb0kmY2akwLmatMOsLcs5j27SNwiMFm6vi3wbG
	 yQZlaIOh2xrQBq9ian6i0yVkJ3weiY27FPdkLetweQ/LNYEB2kUV6RbR0u86WEZQVDBHP
	 zQAqpqrI9U0f3v9OMAlV0FSoefPs44z/Iq0XHuH+UxtReG+KfFPO/J8YkBmdexAgZZWv/
	 ZDbf9im7cnUGkH4GaEEk3f8942ThGwVXhXM7ybccu5j3Y1pYYKcFDPHQw9UPGqINh3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523045;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=DftcQlAMtZ2UQjdNG37TmYVeRUgD8ggM8BV1LmDi4Vs=;
	b=gz16eu0B2Zxnk/8gy0yP5rr9TK9RcXBDr9unJzngsPwP20c9LpzlzgghQlhz9zDufPNf
	 12C43VjZpj/SvyLIJHOcf7ARc3YlQzKkw5d2cOp2iT77R7C0Ivw6AivPUmczy7FSXphX7
	 WXjqx4/+2/6pI/4JXPZ8/6wivDdpXFzc3Cvmc+9UtX0qowu5FArGC5JvB8T/sLXEIpMNu
	 ErZmROyfZqbqNEispkweWKhtuBFfScG4/dpoDE6UOR3B0j7gfxrkXQzOAyPRyS9fO9lJv
	 ppdiYqmVmmsAW2yCf4QVv7su5aAersULoL0VkiBQrFp2MByA7fJ/6WQlOfm+CpAj4mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XxtdJDr4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OzO3VP48;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XxtdJDr4;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OzO3VP48;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6196606A32C
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 15:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6196606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XxtdJDr4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OzO3VP48;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XxtdJDr4;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OzO3VP48
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B6CC11F74B;
	Thu, 17 Dec 2026 15:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797523042; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DftcQlAMtZ2UQjdNG37TmYVeRUgD8ggM8BV1LmDi4Vs=;
	b=XxtdJDr4tySnRiKs4t3euIR417K9NfXzqi1D7NLDQnm9Qzvu+M3B5wfgyzdILRnjVBn5eM
	z4nlbmXiTU52UGja9XJVWQIsx0/9W7Yb3DJy82NuR844/ArRLpxl0gff3FzRFAAddteh1B
	TeTn/GlqW4L9eQheIj23t0pp8rWwGCw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797523042;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DftcQlAMtZ2UQjdNG37TmYVeRUgD8ggM8BV1LmDi4Vs=;
	b=OzO3VP485493XnpA/nHWy1JYjNoMucwUsi6764nT9S0lf0j/CkXadY6CbHiyqF959H88QP
	AOyBUJnLPCTnNJCQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=XxtdJDr4;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=OzO3VP48
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797523042; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DftcQlAMtZ2UQjdNG37TmYVeRUgD8ggM8BV1LmDi4Vs=;
	b=XxtdJDr4tySnRiKs4t3euIR417K9NfXzqi1D7NLDQnm9Qzvu+M3B5wfgyzdILRnjVBn5eM
	z4nlbmXiTU52UGja9XJVWQIsx0/9W7Yb3DJy82NuR844/ArRLpxl0gff3FzRFAAddteh1B
	TeTn/GlqW4L9eQheIj23t0pp8rWwGCw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797523042;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DftcQlAMtZ2UQjdNG37TmYVeRUgD8ggM8BV1LmDi4Vs=;
	b=OzO3VP485493XnpA/nHWy1JYjNoMucwUsi6764nT9S0lf0j/CkXadY6CbHiyqF959H88QP
	AOyBUJnLPCTnNJCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9D2CD13408;
	Thu, 17 Dec 2026 15:57:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +AlEI2IGJGtXdQAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 15:57:22 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 4207D19098E; Thu, 17 Dec 2026 16:57:22 +0100 (CET)
Date: Thu, 17 Dec 2026 16:57:22 +0100
From: Jan Kara <jack@suse.cz>
To: "yebin (H)" <yebin10@huawei.com>
Cc: Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 2/2] ext4: protect ext4_acquire_dquot against freezing
Message-ID: <d66pesgzkp6osqyapcokrp5y4opgabquepsh7nxvsyu3w6jm72@x3dpyjmlrfdr>
References: <20261126123611.2517017-1-yebin@huaweicloud.com>
 <20261126123611.2517017-3-yebin@huaweicloud.com>
 <sashiko-outbox-235531@kernel.org>
 <6B1A21E7.8030701@huawei.com>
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
In-Reply-To: <6B1A21E7.8030701@huawei.com>
X-Rspamd-Queue-Id: B6CC11F74B
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.01

On Thu 10-12-26 11:52:07, yebin (H) wrote:
> Hi Jan
> After thinking about the ustat system call deadlock issue, it seems there isn't
> a good solution other than handling it at the VFS layer. However, this would
> affect other file systems. As you mentioned earlier, providing a dqget_readonly()
> interface, which is called for the query paths Q_GETQUOTA/Q_GETNEXTQUOTA/Q_XGETQUOTA/
> Q_XGETNEXTQUOTA and the ext4_statfs_project()/f2fs_statfs_project() paths. I
> wonder if there are any better solutions or suggestions?

After thinking about it for some time, I agree, let's provide dqget_ro()
which will not create on disk structure if it does not exist. We will have
to provide a parameter 'ro' to .acquire_dquot and pass it down to
dquot_acquire(), I expect we could get away with dquot_acquire() just
stopping after setting DQ_READ_B. We should never set DQ_ACTIVE_B for such
dquots as that would then break things when racing with non-ro dget()s.

Also such dquots should never get pointed to from inode's i_dquot arrays
but if we restrict usage of dqget_ro() to Q_GETQUOTA/Q_GETNEXTQUOTA/... and
places like statfs(), it should be fine.

In ext4 we still need to acquire the freeze protection & start transaction
but only when this is non-ro acquisition. So overall this should work fine.
Thanks for looking into this!

								Honza

> 
> Thanks.
> Ye Bin
> 
> On 2026/11/26 20:50, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] ext4: s_umount vs SB_FREEZE_FS deadlock in ext4_acquire_dquot()
> >    via vfs_ustat()
> > --
> > 
> > commit 5d68ea2752fdd861a0ff07e25a26ec6f31917f7a
> > Author: Ye Bin <yebin10@huawei.com>
> > 
> > ext4: protect ext4_acquire_dquot against freezing
> > 
> > This commit takes sb_start_intwrite() in ext4_acquire_dquot() when no
> > transaction is running so that quota acquisition during file open does not
> > start a transaction on a frozen filesystem.
> > 
> > > diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> > > index 880f664d6c04b..af965cab32e7f 100644
> > > --- a/fs/ext4/super.c
> > > +++ b/fs/ext4/super.c
> > > @@ -7168,11 +7168,25 @@ static int ext4_acquire_dquot(struct dquot *dquot)
> > >   {
> > >   	int ret, err;
> > >   	handle_t *handle;
> > > +	bool freeze_protected = false;
> > > +
> > > +	/*
> > > +	 * Trying to sb_start_intwrite() in a running transaction
> > > +	 * can result in a deadlock. Further, running transactions
> > > +	 * are already protected from freezing.
> > > +	 */
> > > +	if (!ext4_journal_current_handle()) {
> > > +		sb_start_intwrite(dquot->dq_sb);
> > > +		freeze_protected = true;
> > > +	}
> > 
> > [Severity: High]
> > Can this cause an ABBA deadlock between sb->s_umount and SB_FREEZE_FS when
> > ustat(2) runs on a frozen filesystem?
> > 
> > Commit "quota: Forbid Q_XGETQUOTA and Q_XGETNEXTQUOTA for frozen filesystem"
> > blocks quotactl from reaching ext4_acquire_dquot() on a frozen superblock,
> > but vfs_ustat() also acquires s_umount for reading via user_get_super()
> > without checking whether the filesystem is frozen:
> > 
> > fs/statfs.c:vfs_ustat() {
> > 	struct super_block *s = user_get_super(dev, false);
> > 	int err;
> > 	if (!s)
> > 		return -EINVAL;
> > 
> > 	err = statfs_by_dentry(s->s_root, sbuf);
> > 	drop_super(s);
> > 	return err;
> > }
> > 
> > When project quota limits are enabled and the root directory inode has
> > EXT4_INODE_PROJINHERIT set, ext4_statfs() calls ext4_statfs_project() ->
> > dqget().  Because the root inode is a directory, its project dquot is not
> > kept attached in i_dquot[PRJQUOTA], so if no other inode holds an active
> > reference to that project dquot when the filesystem is frozen, dqget()
> > invokes ext4_acquire_dquot() with no running transaction:
> > 
> > CPU0                              CPU1
> > ----                              ----
> >                                    freeze_super()
> >                                      /* freezes at SB_FREEZE_COMPLETE */
> > vfs_ustat()
> >    user_get_super()
> >      down_read(&sb->s_umount)
> >    ...
> >    ext4_acquire_dquot()
> >      sb_start_intwrite(sb)
> >                                    thaw_super()
> >                                      super_lock_excl(sb)
> >                                        down_write(&sb->s_umount)
> > 
> >   *** DEADLOCK ***
> > 
> > CPU0: vfs_ustat() -> statfs_by_dentry() -> ext4_statfs() ->
> >        ext4_statfs_project() -> dqget() -> ext4_acquire_dquot()
> > CPU1: thaw_super() -> super_lock_excl()
> > 
> > CPU0 blocks in sb_start_intwrite() waiting for SB_FREEZE_FS while holding
> > s_umount for reading, and thaw_super() cannot unlock SB_FREEZE_FS until it
> > acquires s_umount exclusively, leaving the filesystem permanently frozen.
> > 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
