Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610998;
	b=cVhj2LMbLwWqmPngp+qHB0yT+i93j4RROJg61j9f3fPDL7k3rPIr3nA6oD2WUslUV/yr
	 XFA3X6pZsVR/nwRV6dLO9m/0bmXcffJjvw7zu4TGucvaE9F0hxfiidmiFpwtQHBKlZKIl
	 E2wu+HWJRAH0jtry3zY5unGWridkNnhMC7bPcxoCmIHhv7mJHOQ0n/JxTF3PlS/iHvEBj
	 ubFJmVv2AkIqEb3r5cyd+0Luw70r62ILBQ/H8xlpQ9wwotAlHwU7NEn3PxvuaDNLDePzb
	 FatYV3KVvqN/QCe0m13Iw5mzw99yr2DmaWfaxV0hKXwlf8zrotzU/Djcm3C70sX1ahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610998;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=tVpkpEA9ZG8evFS7rLCgWuXMWGwWN1itvQQXKWGm5iA=;
	b=Hcwi6jRbfK7oq4fdrJkEN8bhN0SuSIdjUrJCLC/4jpnx1/GvD3rXnVt4yQ9UCTV0AX0b
	 Utue3hbByPnqO9FRhxZZh3U25BBPsvTi1M9Bs0jLC4C9efIzq10QxoaaBuDNeXtOfjr+x
	 TVPmcW+eWxZscxlbpCzmvmZFomMBhlvdUuA4gDsXr320XmGdjGDhfpyaUXphGpyeZBNgh
	 5lg9cdkv40SNUmXICElUIDwsdxVj/htzk38wYh++rcW2e+t/E/IjI00K2wlcmfBUu5tqa
	 E0qSTwotgBx/fRPnchAZg9Y23knme9MiSD05WqTeSX7GRpDXDLQX/SekdGnrXLVdJEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oJrM0TGI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="wQdN/pgz";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WTV40khw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KTYkaAoT;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25827606A689
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 16:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25827606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oJrM0TGI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wQdN/pgz;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WTV40khw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KTYkaAoT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C11A9222C0;
	Fri, 18 Dec 2026 16:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797610993; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tVpkpEA9ZG8evFS7rLCgWuXMWGwWN1itvQQXKWGm5iA=;
	b=oJrM0TGIOTrfZecGHYDJ5qHSOrMpW6/LhCOwN9OI9eV+MhabsLgY5ICc61FZmR8EWheIZ+
	hXzPq5jWnSJhfDKJnecHtgg1Nx6h1OlKXb40X7z02A8YtBsEBJ12ORhdhm7Yr6w9vZIF/i
	79SWwl6ZjSiz5OR1v44fxT9A0VxOgOo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797610993;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tVpkpEA9ZG8evFS7rLCgWuXMWGwWN1itvQQXKWGm5iA=;
	b=wQdN/pgz6avEFnZRiBmQgtM5YBJcaz4TM/+ExIxbzAhRxwE1fy218xYjVscUV9vPwuHYVA
	y0xAqM9dJuWbIIBg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=WTV40khw;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=KTYkaAoT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797610991; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tVpkpEA9ZG8evFS7rLCgWuXMWGwWN1itvQQXKWGm5iA=;
	b=WTV40khw86l8KqGVzRhWu2nD6TPoalZNwMQ2fOop/OpsIjtiegLTDz/nG9pah/xX3sCNQW
	qeuBA0fFunZ181rB6JT7w3k1uS/Iira2gjI/CH3+nP3YI69ZYB/4zwNPOqUFtVGkwJYXuu
	38hDdHPCWr7r5MUgnVczY249OlGkjUE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797610991;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tVpkpEA9ZG8evFS7rLCgWuXMWGwWN1itvQQXKWGm5iA=;
	b=KTYkaAoTbdmcb4O2NdvmKArJh+9sA39j/fnrFopiAtQFODRJQugkYnRwCiOxkF/ZWB4IMV
	GK1lxBYg/FDmqICw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8FE13134F4;
	Fri, 18 Dec 2026 16:23:11 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id h2W/Hu9dJWtBcQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:23:11 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 227B519240E; Fri, 18 Dec 2026 17:23:03 +0100 (CET)
Date: Fri, 18 Dec 2026 17:23:03 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com
Subject: Re: [PATCH v2] ext4: reject page_mkwrite() in emergency state
Message-ID: <ig3dp3qc4whr4vvvyjzs544mec2aiiom5idg35xcn3td3tnrf2@m4l3qaeeflso>
References: <20261218075155.2338518-1-sunjunchao@bytedance.com>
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
In-Reply-To: <20261218075155.2338518-1-sunjunchao@bytedance.com>
X-Spamd-Result: default: False [-7.71 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	MX_GOOD(-0.01)[];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[bytedance.com:email,suse.cz:dkim,suse.cz:email,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -7.71
X-Spam-Level: 
X-Rspamd-Queue-Id: C11A9222C0
X-Spam-Flag: NO

On Fri 18-12-26 15:51:55, Julian Sun wrote:
> ext4_file_mmap_prepare() already rejects new writable mappings once the
> filesystem enters an emergency state (EXT4_FLAGS_SHUTDOWN or
> EXT4_FLAGS_EMERGENCY_RO), but ext4_page_mkwrite() does not check
> ext4_emergency_state().
> 
> If a process already holds a writable MAP_SHARED mapping before the
> filesystem enters an emergency state, subsequent write faults can still
> dirty folios: under delalloc, block_page_mkwrite() with
> ext4_da_get_block_prep() neither checks ext4_emergency_state() nor
> starts a journal handle; under nodelalloc, the fast path for already
> mapped buffers returns VM_FAULT_LOCKED directly without starting a
> journal handle.
> 
> Check ext4_emergency_state() right after sb_start_pagefault() in
> ext4_page_mkwrite() and return VM_FAULT_SIGBUS. Checking after
> sb_start_pagefault() also closes the race where a fault sleeps in
> sb_start_pagefault() during ext4_force_shutdown(EXT4_GOING_FLAGS_DEFAULT)
> and wakes up after EXT4_FLAGS_SHUTDOWN has been set and the filesystem
> thawed.
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Changes since v1:
> - Move the ext4_emergency_state() check after sb_start_pagefault()
>   (calling sb_end_pagefault() before returning VM_FAULT_SIGBUS) to close
>   the freeze/thaw race with ext4_force_shutdown(EXT4_GOING_FLAGS_DEFAULT).
> 
>  fs/ext4/inode.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d3..936643a8f024 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -7989,6 +7989,10 @@ vm_fault_t ext4_page_mkwrite(struct vm_fault *vmf)
>  		return VM_FAULT_SIGBUS;
>  
>  	sb_start_pagefault(inode->i_sb);
> +	if (unlikely(ext4_emergency_state(inode->i_sb))) {
> +		sb_end_pagefault(inode->i_sb);
> +		return VM_FAULT_SIGBUS;
> +	}
>  	file_update_time(vma->vm_file);
>  
>  	filemap_invalidate_lock_shared(mapping);
> -- 
> 2.39.5
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
