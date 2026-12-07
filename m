Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662837;
	b=Kcs1fEoep2s1RFWp4gmcaWDVhdYofH5Xz+fnF1yY27/CS6EHKyveXuroZzTTZDInvEAy
	 /5JPJ0OyqYjxnR8wm+VKB9HxqITeORm9/cgjdsWpxIm9osm3bpGVU9n16RZoNZhqtmRBB
	 F+VRwilALZSNETdmS+chQXEiQ1X17oYNw9F3+N7gQ0xt/a5o4DFmjjGTb7PTxxf9sxmfA
	 U7UuJyzTMtdWQX0lo/MLBgjEDVlb7W14UPPXsF+Cz4I10AMVpLy8YAmmYv5QEX+UT1fWA
	 gDHaovVUPtMmttXB6rK+HbFGYRlu6oolBvOpCgh+S2suvxoAYnhLj/UAVxD3B+r1phg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662837;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=BwpmErGan5UAljraQ8T5S/NsXEKdVg2QSepUBqxOZmg=;
	b=M76t+eeA0y9cyBN9CdK3lfO4FeVz1mGvkdW4p/SGmmLq/c5vKCZUot99RXm+6m/SIUol
	 xeiUQpc0BlyDhMtUUQEBXGDFQ4NE/yjsaS0AqNmS+IbqATa0ZbhDHiftuyr1bV5CsWnEq
	 E1C0gGjGN3LS6feqH/hSsjv1AkEvuf3DN0WI77GJ+w3s8ZO+JKBXIdACph8EKgOOyKDwO
	 mU22ZbYjGI3T90cgpMmDJ1YCRqrTppfh4kZkrJCE/npIPL22ermATkZH8MoYXRBMXt206
	 1uoxvV9ZmAxX5nsWoZ0ViOcVi6j1fF9gWLbQZPi2eRUV32F1zZRaCghsZ5mEOM6mUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=hcuWMehe;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VeObWPju;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=hcuWMehe;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VeObWPju;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C9B606A684;
	Mon,  7 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C9B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=hcuWMehe;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VeObWPju;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=hcuWMehe;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VeObWPju
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6B11E1FB50;
	Mon,  7 Dec 2026 17:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796662834; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BwpmErGan5UAljraQ8T5S/NsXEKdVg2QSepUBqxOZmg=;
	b=hcuWMeheofqL+tgw1uGoWUWqDC24P/fVoMjKvKfcSF+UMyIkS24aVRsONovGXKFTB2Lr92
	yvCHzQYelv2p4oZGO6Mtbl4GUxgtc7Q7OTZqeJI3rj0Q5/AiwtnToWaQy8N/10DRhvNtYA
	Q9qdjXtiiiztUdQVqma3BycWy71ETwQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796662834;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BwpmErGan5UAljraQ8T5S/NsXEKdVg2QSepUBqxOZmg=;
	b=VeObWPjubAwFDSJwN5SFFriJdh/A/Pl/1onwb08xm/YpmcoGf7lNtOpn1j5Z6XVOM3lJ4H
	jckDJ8UzSQawDpBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796662834; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BwpmErGan5UAljraQ8T5S/NsXEKdVg2QSepUBqxOZmg=;
	b=hcuWMeheofqL+tgw1uGoWUWqDC24P/fVoMjKvKfcSF+UMyIkS24aVRsONovGXKFTB2Lr92
	yvCHzQYelv2p4oZGO6Mtbl4GUxgtc7Q7OTZqeJI3rj0Q5/AiwtnToWaQy8N/10DRhvNtYA
	Q9qdjXtiiiztUdQVqma3BycWy71ETwQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796662834;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BwpmErGan5UAljraQ8T5S/NsXEKdVg2QSepUBqxOZmg=;
	b=VeObWPjubAwFDSJwN5SFFriJdh/A/Pl/1onwb08xm/YpmcoGf7lNtOpn1j5Z6XVOM3lJ4H
	jckDJ8UzSQawDpBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 44DA41352B;
	Mon,  7 Dec 2026 17:00:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id uuCTBzLmFmsqBgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 17:00:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id C59F4B0430; Mon, 07 Dec 2026 18:00:33 +0100 (CET)
Date: Mon, 7 Dec 2026 18:00:33 +0100
From: Jan Kara <jack@suse.cz>
To: Jiahao Xu <xujiahao@cmss.chinamobile.com>
Cc: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Guikun Yang <yangguikun19@qq.com>
Subject: Re: [PATCH] ext4: fix out-of-bounds read in ext4_inlinedir_to_tree()
Message-ID: <gxhvx5wcberwp5txsa4lb54wp5zbxzkalbryctw2iuoqxjgx6u@6aqp52izjktj>
References: <20261112091303.723243-1-xujiahao@cmss.chinamobile.com>
 <b5ourxvmuqp3yt27gnnsd7wxsneaw5nehbqmhp3gcfxnkdphdy@nzanp7r35gkq>
 <20261204141719.18432-1-xujiahao@cmss.chinamobile.com>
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
In-Reply-To: <20261204141719.18432-1-xujiahao@cmss.chinamobile.com>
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,qq.com];
	FREEMAIL_CC(0.00)[suse.cz,mit.edu,dilger.ca,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org,qq.com];
	MISSING_XM_UA(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -11.30

On Fri 04-12-26 14:17:19, Jiahao Xu wrote:
> Hi Jan,
> 
> Thanks for looking at this, and I agree with the direction: the check belongs
> in __ext4_check_dir_entry() rather than in each reader, since dx_make_map()
> and the others reach that state precisely because the check accepts a fake
> entry where the on-disk format does not allow one.
> 
> Before reworking it, one thing worth flagging so we do not end up with two
> overlapping fixes in flight: Ted's -v2 series already takes that route.
> 
>   [PATCH -v2 21/32] ext4: don't read dirent hashes from fake directory
>   entries
>   <20261119191719.1943298-22-tytso@mit.edu>
> 
> That patch promotes is_fake_dir_entry() to ext4_is_fake_dir_entry(), adds
> ext4_dirent_has_hash(), rejects EXT4_FT_DIR_CSUM entries with a nonzero inode
> or name_len in __ext4_check_dir_entry(), and skips the hash reads on fake
> entries in dir.c, namei.c (dx_make_map(), htree_dirblock_to_tree(),
> ext4_match(), ext4_search_dir()) and inline.c. That is a superset of what my
> patch guards, so I will drop the inline.c hunk instead of adding a second
> guard for the same read.

Ok, good.

> What it does not do is validate where a fake entry is allowed to appear, which
> is the rest of your comment. I prototyped that on top of the current tree to
> see what it would reject, and ran the ext4 KUnit suite against it:
> 
>  - checksum entry: EXT4_FT_DIR_CSUM has to be the 12-byte tail at the end of a
>    full block, i.e. size == blocksize, offset == size - sizeof(struct
>    ext4_dir_entry_tail), rec_len 12, and inode and name_len zero. That covers
>    both the inline-space case and an entry carrying the tail type anywhere in
>    the block.
> 
>  - "." has to be the first entry of the block.
> 
>  - ".." has to follow it, but this one needs to be conditional: the
>    unconditional form fails test_namei_dx_map_pack_and_move(), because
>    dx_move_dirents() does move ".." into a new block at a different offset.
>    Gating it on the block actually starting with "." keeps the existing suite
>    (562 tests) green.

Right, but that is luckily just a problem with the testcase.
make_indexed_dir() takes care to leave '.' and '..' as the first two
entries in block 0 of the directory. So please just fix the test to work
only with standard directory entries.

> With Ted's change the hash reads are skipped for fake entries, so the crafted
> image from the report no longer crashes on its own; the position checks above
> then reject such metadata instead of merely not touching it.
> 
> Do you want that as a separate follow-up on top of Ted's series, or would you
> rather have it folded into his "don't read dirent hashes from fake directory
> entries"? Until you tell me which shape you prefer I will not post another
> version of my patch, so there is no duplicate traffic in the meantime.

Please add the stricter directory checking on top of Ted's changes. Once it
lands, we can discuss whether we remove the now unneeded checks.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
