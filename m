Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296996;
	b=vQESAiCQF4elE0JAU1MRvvE92zVz/hfrJ3L5euHbRFDjtupRpSzxPdmFrylJw+eb76Tg
	 +CSBW8RiqjM5hBG8xYUiK4DnheyvkTM8zG7cOuKoEfTap6iB1EL3PkzDg01JHTo4m4JwS
	 h+5BmUGdHphayO1Ei6vVcWFMZ9UMLOzCAF0gNNyVA2EpEyGnc/rrV0uOBBqy+Ew3Rhwj/
	 muhdJjflhMpTwBD7xpXMn/asOIn1ut56E+4waM7k+HjnJBG00xMho713UUFg9/15NAPne
	 XJClT4GFU3YfsDJgFeqbSsgfr2mGkUKcOviQnukSUjvOVr9YH89g37CDjwCBsk/25Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296996;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=PaqEO3B0OEFRwQj43iZM4+jBjJMBzrfbjPr5J2pEEiA=;
	b=aZRoM7FjAm0XU7uFJeRz+1pFgEDWhpjqcoNul5/DADRp1ytgTFtemKwJ9p9M8CRS5M1l
	 YxypjkNE356oFbSaYzDOoFMnyYwVeKOuQD2DL/c4xtezMBJ/WRp0NJZtGXlopvYn0kaIw
	 xPKduKDXEuDHYxBbSYDEg1n2thU6VDGlCp/MfNES7r2LbVRLwJ/qAGKpkDzFBltjR0o+L
	 4x/zqe3CswiCXYvfIA5idVFjq1CeFq38t/Xz1jkn66FAwBbuGgimNDDu4mA8YvimK+OxZ
	 kP93RoymfCVNXl8B1r4Sp4bkKq6ZTLFVCofwSlrytFhilkaR6oUIw5F4DGw7c+MsY3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1wdkz3PH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vw9FCepP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1wdkz3PH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vw9FCepP;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0ED606A330;
	Thu,  3 Dec 2026 11:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A0ED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1wdkz3PH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vw9FCepP;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1wdkz3PH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vw9FCepP
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 8821D20CAB;
	Thu,  3 Dec 2026 11:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796296993; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PaqEO3B0OEFRwQj43iZM4+jBjJMBzrfbjPr5J2pEEiA=;
	b=1wdkz3PHG79qV+pR884ANiewLE0X8mHdSE8V6yhJeb/yM0wsW5PYOB8ku9pfgOFW3dEHGD
	gY2Kkq7FAv7u+U4qpS/7NllM7eUB4SGeMh2owL9kz0mX1v0WFYAPQIGIM+T+mjneo1SUH3
	aDY1IdTTBzVtZB7/jiRSPu2xzjI4p0I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796296993;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PaqEO3B0OEFRwQj43iZM4+jBjJMBzrfbjPr5J2pEEiA=;
	b=Vw9FCepPv3hYUAR54LnSshV7OswlsTg9Mzz6H7qE7qQwe0yTso7MoPzFHLoU8x6SZvqvVK
	sKuej/+l9zsV/yBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796296993; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PaqEO3B0OEFRwQj43iZM4+jBjJMBzrfbjPr5J2pEEiA=;
	b=1wdkz3PHG79qV+pR884ANiewLE0X8mHdSE8V6yhJeb/yM0wsW5PYOB8ku9pfgOFW3dEHGD
	gY2Kkq7FAv7u+U4qpS/7NllM7eUB4SGeMh2owL9kz0mX1v0WFYAPQIGIM+T+mjneo1SUH3
	aDY1IdTTBzVtZB7/jiRSPu2xzjI4p0I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796296993;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PaqEO3B0OEFRwQj43iZM4+jBjJMBzrfbjPr5J2pEEiA=;
	b=Vw9FCepPv3hYUAR54LnSshV7OswlsTg9Mzz6H7qE7qQwe0yTso7MoPzFHLoU8x6SZvqvVK
	sKuej/+l9zsV/yBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3B0EA1348F;
	Thu,  3 Dec 2026 11:23:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0fPLBCFREWswWQAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 03 Dec 2026 11:23:13 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id BD71F8D816; Thu, 03 Dec 2026 12:23:12 +0100 (CET)
Date: Thu, 3 Dec 2026 12:23:12 +0100
From: Jan Kara <jack@suse.cz>
To: Jiahao Xu <xujiahao@cmss.chinamobile.com>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Guikun Yang <yangguikun19@qq.com>
Subject: Re: [PATCH] ext4: fix out-of-bounds read in ext4_inlinedir_to_tree()
Message-ID: <b5ourxvmuqp3yt27gnnsd7wxsneaw5nehbqmhp3gcfxnkdphdy@nzanp7r35gkq>
References: <tencent_4F47889D184C7FA2287DC2A33A52F3BE9F09@qq.com>
 <20261112091303.723243-1-xujiahao@cmss.chinamobile.com>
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
In-Reply-To: <20261112091303.723243-1-xujiahao@cmss.chinamobile.com>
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[11];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,qq.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org,qq.com];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,qq.com:email]
X-Spam-Score: -11.30

On Thu 12-11-26 09:13:03, Jiahao Xu wrote:
> ext4_inlinedir_to_tree() reads the on-disk dirent hash trailer without
> checking that it lies inside the inline directory payload:
> 
> 	if (ext4_hash_in_dirent(dir)) {
> 		hinfo->hash = EXT4_DIRENT_HASH(de);
> 		hinfo->minor_hash = EXT4_DIRENT_MINOR_HASH(de);
> 	}
> 
> EXT4_DIRENT_HASHES() derives the offset of the trailer from
> de->name_len alone, so for an entry whose rec_len ends exactly at
> inline_size the read starts past the kmalloc(inline_size) buffer that
> holds the payload.  Listing such an image with getdents64() gives:
> 
> 	BUG: KASAN: slab-out-of-bounds in ext4_inlinedir_to_tree+0xb6c/0xc00
> 	Read of size 4 at addr ffff8880052496bc by task init/1
> 	...
> 	The address is at offset 0x3c of a kmalloc(60) object
> 
> A 12-byte entry only gets that far because __ext4_check_dir_entry()
> classifies it as fake and then validates rec_len against
> ext4_dir_rec_len(de->name_len, fake ? NULL : dir), a length that does
> not account for the 8-byte trailer:
> 
> 	else if (unlikely(rlen < ext4_dir_rec_len(de->name_len,
> 							fake ? NULL : dir)))
> 
> is_fake_dir_entry() is true for a "."/".." name or for
> file_type == EXT4_FT_DIR_CSUM (0xDE); the crafted entry in the report
> uses the latter.  An ordinary entry with the same rec_len is rejected
> by "rec_len is smaller than minimal" instead, because for it
> ext4_dir_rec_len() does include the trailer.  Reaching the read also
> needs ext4_hash_in_dirent(), i.e. S_CASEFOLD and S_ENCRYPTED on the
> directory.
> 
> Guard the read where the entry is known to be a real one, right after
> ext4_check_dir_entry() in the entry loop, by requiring that the entry
> including its rounded trailer fits in the payload.  This is the same
> bound ext4_check_dir_entry() enforces for non-fake entries, so no
> well-formed entry is rejected, and it is the shape of c7e6b863d298
> ("ext4: check dir entry fits before reading the hash trailer in
> ext4_search_dir()") and 9333cc809f ("ext4: fix out-of-bounds read in
> ext4_read_inline_dir()"), which fixed the lookup path and the plain
> inline readdir path.
> 
> The check is deliberately not added to the shared
> "if (ext4_hash_in_dirent(dir))" block in front of both reads.  That
> block is also reached by the synthesized "." and ".." entries, for
> which de points at the on-stack fake buffer instead of into dir_buf,
> and whose fake.rec_len is ext4_dir_rec_len(name_len, NULL) = 12 while
> the trailer bound is ext4_dir_rec_len(name_len, dir) = 20.  A bound
> written as "rec_len does not cover the trailer" fires on the first loop
> iteration, and a bound against dir_buf + inline_size compares unrelated
> addresses.  Either way ext4_inlinedir_to_tree() would return 0 for
> every casefolded and encrypted inline directory, and ext4_dx_readdir()
> takes a 0 return as end-of-directory, so getdents64() would silently
> report the directory as empty.
> 
> Only this read is guarded here.  The hash of the synthesized entries
> above is taken from uninitialized stack bytes, which is a separate
> issue, and the remaining trailer readers that bypass
> ext4_check_dir_entry() are left for their own fixes.
> 
> Fixes: 471fbbea7ff7 ("ext4: handle casefolding with encryption")
> Reported-by: Guikun Yang <yangguikun19@qq.com>
> Closes: https://lore.kernel.org/all/tencent_4F47889D184C7FA2287DC2A33A52F3BE9F09@qq.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiahao Xu <xujiahao@cmss.chinamobile.com>

Thanks for the patch. One comment below:

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index ceee69a66..a48db32f9 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -1342,6 +1342,18 @@ int ext4_inlinedir_to_tree(struct file *dir_file,
>  				ret = count;
>  				goto out;
>  			}
> +			/*
> +			 * ext4_check_dir_entry() accepts an entry it treats as
> +			 * fake (file_type == EXT4_FT_DIR_CSUM, or "."/"..")
> +			 * without room for the hash trailer, so make sure the
> +			 * trailer is inside the inline payload.
> +			 */
> +			if (ext4_hash_in_dirent(dir) &&
> +			    (char *)de + ext4_dir_rec_len(de->name_len, dir) >
> +			    (char *)dir_buf + inline_size) {
> +				ret = count;
> +				goto out;
> +			}

Hum, I think we rather need to tighten up the checks
__ext4_check_dir_entry() makes to not accept fake entries where we don't
expect them. There are other places (e.g. dx_make_map()) that will crash
the same way because ext4_check_dir_entry() will unexpectedly accept entry
without a hash. So __ext4_check_dir_entry() should validate that checksum
entry (EXT4_FT_DIR_CSUM) is at the end of block (not inline space), . and
.. entries are at appropriate offsets in the first block of a directory.

								Honza

>  		}
>  
>  		if (ext4_hash_in_dirent(dir)) {
> -- 
> 2.43.0
> 
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
