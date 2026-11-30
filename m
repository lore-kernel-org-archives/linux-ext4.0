Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045012;
	b=XJydm/8BW3JZVaCj2PTc/E7slSeC2T6pKITIIM2XMpdnC7GBAEW3NU44wDFwtxWZEhXm
	 G96r9QwzVulPYjTHIal85Gj6PqOOc4YjbhJHNOUYTA77KdrX2GCTeHUM5FS9M2O7PW7Lp
	 xkGcwTRydP9QBrVaELFp5knbNWx9MW33eqH1JgdG85qx/tzFK5nunxPiHh5WzKwNdqkdi
	 A4pIL8+Ostqj9m77cQeJIRvcdP4VseTyD5KPVMqWNSyttiL2W/ntQlyIZTM4SH/AFcUpx
	 QvYpmsMIkBOh+vI9rArnrUf9tlamBcLmEsBL6zGrjcqcSASP082tPmT3gyGirTap1sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045012;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=xFmMuAjtQUpJH756Vv0XS7oSca8lp1Zwyixs/bw4NWo=;
	b=aWxAUDsyHn7TlJnUDoksW7IU69UhCW032Q6Lm/aYS+afBkTxvthwIzuf/hvds+WmnJyB
	 CPfsu1W/yzilJDsEK8Q6gcCAydwK5oC1RnG0bilr9Hs+YULbGCFLJMd3g1b7wPw0/x699
	 2AfeWwfngs9iKW98H1nBCsyWlsa4WRVlZfnPlslaKYycYTLKwhfG7e12ychONEPBHjnAu
	 NX7xviLaBm/RMy1F4/ixKkQf2Go8LxOczv/8j37KHQdjW02IKKQlse47PMFWt/51Lubxn
	 Z5B5GC0q/MwLYt62Zh0NPJ+Ohm7ApW+5aCqZ6vFtXM1DanU8IdnDwssNeckUoQoXkHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=arVjw1eX;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lMsLhshg;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VccrpguC;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LHd9VfmP;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD5B606A32D;
	Mon, 30 Nov 2026 13:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=arVjw1eX;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lMsLhshg;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VccrpguC;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LHd9VfmP
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 80C7D22075;
	Mon, 30 Nov 2026 13:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796045009; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xFmMuAjtQUpJH756Vv0XS7oSca8lp1Zwyixs/bw4NWo=;
	b=arVjw1eXrc4DdQkRY4TZxxMAzgXbjXjF7k84EYGHlCMDjCc7s18pntZb2p41fkH3WImKSD
	+5MH1ps1BTDGVZaxfmlRApYXirh0t+R1dGfU3CIgFNC4I+hs9yYcUP5Fh1xonoEb6g2J5W
	MkCUDPy726P9Mc6qqXWPQkSJXz6ThP8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796045009;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xFmMuAjtQUpJH756Vv0XS7oSca8lp1Zwyixs/bw4NWo=;
	b=lMsLhshgyURtZ46lq4BQB/u3oITi2CpuHhclDqNMc2CtPCVue1VYRlnDg1Y4WMyhxZHR5G
	ekjwrdu1ByxM0RCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796045008; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xFmMuAjtQUpJH756Vv0XS7oSca8lp1Zwyixs/bw4NWo=;
	b=VccrpguCj8OVH/dPRWBMcqlSK8SOu/CkAoYjB98sYggV7SYybf8Oz3oRoO/Csun8CGHBuA
	c8SRg9hkiP2BhHn8nM4ZIPDL8X05C/c8sLgmxBZCzOb+FCUIDOLbmwML5hKCeoGgtb8UPT
	7uCp/vR8oClyLhW0lcMefwztsk8/9KU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796045008;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xFmMuAjtQUpJH756Vv0XS7oSca8lp1Zwyixs/bw4NWo=;
	b=LHd9VfmPlN2JPqXVONkRizWLwPNhYveiKK2aqgVCAgizCZvqEI6GTzNxtjXuwCdGDCio1c
	/BTswY4+sTDE1AAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3323F13408;
	Mon, 30 Nov 2026 13:23:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gvYVBNB4DWuiTAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:23:28 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7ABAB51377; Mon, 30 Nov 2026 14:23:23 +0100 (CET)
Date: Mon, 30 Nov 2026 14:23:23 +0100
From: Jan Kara <jack@suse.cz>
To: Wesley Atwell <atwellwea@gmail.com>
Cc: Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ext2: report failed synchronous inode writes during
 truncate
Message-ID: <nmapzrm7fe5mkbuw57uxjsnzrljl7jtxw2hos2fuszhnf2ph43@ewdyuvofzxay>
References: <kernel-5e344791e4b04a67-v1.atwellwea@gmail.com>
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
In-Reply-To: <kernel-5e344791e4b04a67-v1.atwellwea@gmail.com>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.80
X-Spam-Level: 
X-Spam-Flag: NO

On Sat 28-11-26 14:19:22, Wesley Atwell wrote:
> For a file marked synchronous with chattr +S, ext2_setsize() writes the
> changed inode metadata before returning from truncate. It currently
> ignores the result of sync_inode_metadata(). If the inode-table write
> fails, a caller can receive success even though the new size was not
> persisted.
> 
> On an unmodified kernel from the ext2 for_next tree, a QEMU guest used
> GNU truncate to clear an 8 KiB ext2 file marked +S. A targeted write
> error on that file's inode-table block was reported by ext2, but
> ftruncate() returned 0. After an abrupt guest stop and a fault-free
> read-only mount, the original file and its hash remained. Two separate
> fault runs reproduced this result; the healthy control truncated the
> file durably.
> 
> Return the synchronous metadata-write result through ext2_setsize() and
> its existing ext2_setattr() caller. With the same fault, GNU truncate
> now receives EIO in two runs; the healthy control still succeeds. This
> reports failed persistence to userspace. It does not roll back changes
> already made in memory or repair the filesystem after a device error.
> 
> OpenAI Codex identified the ignored write result, drafted the fix and
> changelog, and prepared the QEMU truncate tests. Both fault runs on the
> changed kernel returned EIO. The healthy controls persisted the new
> file size on both kernels.
> 
> Signed-off-by: Wesley Atwell <atwellwea@gmail.com>

Thanks. Added to my tree.

								Honza

> ---
>  fs/ext2/inode.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
> index 1989258aef8a..43d155bb09b6 100644
> --- a/fs/ext2/inode.c
> +++ b/fs/ext2/inode.c
> @@ -1266,9 +1266,9 @@ static int ext2_setsize(struct inode *inode, loff_t newsize)
>  	inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
>  	mark_inode_dirty(inode);
>  	if (inode_needs_sync(inode))
> -		sync_inode_metadata(inode, 1);
> +		error = sync_inode_metadata(inode, 1);
>  
> -	return 0;
> +	return error;
>  }
>  
>  static struct ext2_inode *ext2_get_inode(struct super_block *sb, ino_t ino,
> 
> base-commit: cc226183b2c07b301f21af709b2f95c8c7050393
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
