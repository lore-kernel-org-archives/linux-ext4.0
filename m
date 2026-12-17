Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514479;
	b=e851HNrbG3GK0fcnYzYtJIWCP2sQNE+WXTDutvFOR1WMfO/D3OEaWGAG0YJ45KtXBSmJ
	 9jsEb9SvvxKI6WMf06XKTPqFHV92yHIFwXrrUZm9fBl9b5VeK/xvO/12GnQs9tve2B5KJ
	 OF6UrEIdyr/rHwuL0U1VTY5vymnZ5KBzTv3vrIJ2umnQ3YHMax1A3qhd/J6/FekC2xxlw
	 BtGGqim8mV3yY4raSrxOWlfJUEbaUzYfWymk+sXxumf3AzVGjgDRgo2K/fZarr0wDUAlI
	 lKkW7YTebVNXfl9kONo/8ythQwHXjumDvSgRE8LLrcS+FF8nGvUIrWCDWdJ26kOSRuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514479;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=Si3BXgo7NrLSHkqAHp3n0vFyGtmMJp/sk7ztGCBuxts=;
	b=NJdYbYLbHwQDO0AOe5ht1/TlXOp8W7Nsg6OahBkfNuOFfApZbKfzDGaO1iBs/a+/Q5nc
	 DHCGFFKtxRAyvpYOxL4fcTXC28EAnFZRqXTutUtv8Wc0mOnIHAyxHN6o6l0zalXBePgmm
	 pPWY3M92UnrCwdQVDcpUBmOHPNiaMhP2H9uBf5GthxvzeR8JKht2aWHiWU928Fg+Y0k6D
	 EZicnIgIHBR+MGYyaIbM5KVd1GuIOfrwav3qeVnS4pYJ23GLnkI6wydBGhv0t4IWUgru4
	 NjoM3VtjZVRr7mrjvSX7B+HmYXVrPbf2wi6F6PZ0GIiHA2Y+PyeX/B5HP6PGq4pkf2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b6fkB4rC;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Pix9GYgc;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b6fkB4rC;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Pix9GYgc;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF74D606A31D;
	Thu, 17 Dec 2026 13:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF74D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b6fkB4rC;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Pix9GYgc;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b6fkB4rC;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Pix9GYgc
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 30AF71F45E;
	Thu, 17 Dec 2026 13:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797514477; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Si3BXgo7NrLSHkqAHp3n0vFyGtmMJp/sk7ztGCBuxts=;
	b=b6fkB4rCK3AjcpRQJSBhJPDu+kEn0g+CpqDypYEXZ9mP5doPLVP+WV3IPerbkObVZ7yula
	bYJZqAlVCkvcz99ael2SZJ/ggMjmKk3Ef0lUjShJoqlg7b7m20fZIMS0xVqfz6z6DFcJ1x
	gj7di75ZfKuAhGH7Sg/pLItl8DLybAk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797514477;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Si3BXgo7NrLSHkqAHp3n0vFyGtmMJp/sk7ztGCBuxts=;
	b=Pix9GYgc0/25OD4WsLWkmEf+WhljjEFeLzUvftrbEN0cP3CGgVgZ3Sh0gd3IG8bg7IYli8
	MicEZdt2Eh224UDw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797514477; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Si3BXgo7NrLSHkqAHp3n0vFyGtmMJp/sk7ztGCBuxts=;
	b=b6fkB4rCK3AjcpRQJSBhJPDu+kEn0g+CpqDypYEXZ9mP5doPLVP+WV3IPerbkObVZ7yula
	bYJZqAlVCkvcz99ael2SZJ/ggMjmKk3Ef0lUjShJoqlg7b7m20fZIMS0xVqfz6z6DFcJ1x
	gj7di75ZfKuAhGH7Sg/pLItl8DLybAk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797514477;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Si3BXgo7NrLSHkqAHp3n0vFyGtmMJp/sk7ztGCBuxts=;
	b=Pix9GYgc0/25OD4WsLWkmEf+WhljjEFeLzUvftrbEN0cP3CGgVgZ3Sh0gd3IG8bg7IYli8
	MicEZdt2Eh224UDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 142C513408;
	Thu, 17 Dec 2026 13:34:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4Kt3Au3kI2v1YgAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 13:34:37 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id B03B919092D; Thu, 17 Dec 2026 14:34:36 +0100 (CET)
Date: Thu, 17 Dec 2026 14:34:36 +0100
From: Jan Kara <jack@suse.cz>
To: Lingxing Guo <lingxing.guo@linux.dev>
Cc: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Harshad Shirwadkar <harshadshirwadkar@gmail.com>, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
Message-ID: <giai3gde5sovtjwhc3dmf7ywxyfhpus54b63zdz42inyqlalqb@m3f4fo4s5tye>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
 <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
 <179748683266.1226721.93140235968984963@linux.dev>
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
In-Reply-To: <179748683266.1226721.93140235968984963@linux.dev>
X-Spam-Flag: NO
X-Spam-Score: -11.30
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
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[16];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,mit.edu,dilger.ca,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,goodmis.org,kernel.org,efficios.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

Hi!

On Thu 17-12-26 05:58:28, Lingxing Guo wrote:
> Thanks for the review.
> 
> I agree that ext4_fc_replay_add_range() should check EXT4_INODE_EXTENTS
> and return an error if the inode doesn't use extents. I'll add that
> check and explain the restriction in the commit message. I'll also
> look at ext4_fc_replay_del_range(), which calls ext4_ext_remove_space().
> 
> For the helper, how about ext4_fc_inode_format_supported()? We also
> use it for inode and create tracking.

Sounds good!

> > Why is indirect block based inode making fs fastcommit ineligible here?
> 
> Even if the block mappings haven't changed, replaying an INODE record
> can reach ext4_find_extent() without an ADD_RANGE record.
> 
> If ext4_iget() finds the existing inode, ext4_fc_replay_inode() calls
> ext4_ext_clear_bb(). Later it calls ext4_ext_replay_set_iblocks() for
> non-inline inodes. Both paths skip inline data but assume the remaining
> inodes use extents.

Right, now I had a more detailed look and indeed ext4_fc_replay_inode()
special-cases i_blocks area of the on-disk inode and in particular
ext4_ext_replay_set_iblocks() will break on indirect block based files. 
It would be easy to fix but that's for some other time.

> That's why I'd keep the check in ext4_fc_track_inode() for indirect
> files. I'll make this explicit in the commit message.

Agreed.

> > Why indirect block based directories make fs ineligible as well?
> 
> You're right that we don't track directory block allocations directly.
> The case I had in mind is a newly created inline directory on a
> filesystem without extents. It can be queued for CREAT while still
> inline, then switch to indirect blocks before we take the snapshot.
> 
> ext4_fc_commit_dentry_updates() writes an INODE record before the CREAT
> record, even if the directory isn't on the regular inode queue. So the
> format check at create time alone doesn't cover that conversion.
> 
> I agree that forcing a full commit for every indirect directory update
> seems too broad. One option is to keep the directory early returns in
> ext4_fc_track_inode() and ext4_fc_track_range() and check the directory
> format in ext4_fc_snapshot_inode(). That also covers create-only inodes
> while journal updates are locked. We could then fall back to a full
> commit if the directory being snapshotted has switched to indirect
> blocks.
> 
> Would that be a reasonable place to handle the conversion?

So I don't think this is really about the directory is it? Why does
directory format matter at all? All the directory updates happen through
fs/ext4/namei.c so they correctly handle both formats.  EXT4_FC_TAG_CREAT
records the *created* inode and then directory entry update (but that
doesn't contain the directory inode AFAICS). Also some testing AI did for
me seems to confirm things work OK (at least in this respect) with
fastcommit and directories.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
