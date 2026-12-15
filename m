Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349176;
	b=QmmiFVwIqOIw7h0wHwmVHMZLv2kG43qsluQxXbMaDVOV+badcDfWAIFaBMEaLmwf5oc+
	 y/LCPHk7SliSXb47eFhoFTeeb/0Nw/uML/UDmS6VpXn4djhQHQbjKWJeqn7lRQQpvBndg
	 Z12AC9z6pZFa2qyGNp9VH/iEht8BvisN7au0q9zke37Bs2ET88kNFdYhXQ79s/OF2ZFnn
	 EoV6+q4IQHHiQsoNZPcqm0PXIsn+1ULpR7fNle8w9CJXDUKcPfvVxvVcGxLuIG3ukfw+a
	 Fi0rGMQvgCXuTqa9nIcQ3dP8mLNpfwp7np1egXbWyXRdn2WKAl7eI9ORPB68XuK6ccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349176;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=pt+xTTISKNX/fX/i+kCyvKgHhoXF8sHZqnkH3CCO9zI=;
	b=1qh7GT/7NtutU486pQSmbw9izRsb0/vZdz7KjooZQcGCrnpQ4+y6Bc6Bip4R1FZwjWKx
	 s1Zme6O0Z37mCNP0TCpdTOlpJUemZubPI7Zn4TCaplAkKZsICyPb2DkE56p0EBStJexB4
	 9mjnXS11zGyJ6FSPaIAm6HwcMObSicqxKVghnlERof2qmZU1ESqLGOEJw/0QZJ5WYLZut
	 KZ7joMV/cYczhP9Fnbg/kp2Igp2krzImIU9Bvv9UlRIJN49zFHgcaG3CJIuG/tKGYcZum
	 iP5SAdrNnw2JepPP/c1ZSQDqxGcKvRjpXmTgNuUJe8IK3Nfr0gs7tVkFmmqZGhu6RTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rzDCQyXF;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O1ppdd4P;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rzDCQyXF;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O1ppdd4P;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83050606A326;
	Tue, 15 Dec 2026 15:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83050606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rzDCQyXF;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O1ppdd4P;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rzDCQyXF;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O1ppdd4P
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 9F64B1F453;
	Tue, 15 Dec 2026 15:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797349173; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pt+xTTISKNX/fX/i+kCyvKgHhoXF8sHZqnkH3CCO9zI=;
	b=rzDCQyXFK9pWiDZIlLDVZLnTU1FiYYD1iBzR86iSGcc7A4Q62SXe2elJjnwk0rFDKAIbhR
	vbmJAYcrMu5/esSqSaeFg7Qzy0YAWDzY9/sQU11R02Malnny0Gc/HK2tOOQAVjTmY8kctS
	36v7cgTT3Bjx1dNJgOzdGkAFf5paP+0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797349173;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pt+xTTISKNX/fX/i+kCyvKgHhoXF8sHZqnkH3CCO9zI=;
	b=O1ppdd4PBcao2ziZcGPL/vh0ED/2QTBgeNHHuLdBI/fItqN2URyWlOXqn/LqBN1QUhCb+D
	wpZNhyzmC17K7cCg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797349173; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pt+xTTISKNX/fX/i+kCyvKgHhoXF8sHZqnkH3CCO9zI=;
	b=rzDCQyXFK9pWiDZIlLDVZLnTU1FiYYD1iBzR86iSGcc7A4Q62SXe2elJjnwk0rFDKAIbhR
	vbmJAYcrMu5/esSqSaeFg7Qzy0YAWDzY9/sQU11R02Malnny0Gc/HK2tOOQAVjTmY8kctS
	36v7cgTT3Bjx1dNJgOzdGkAFf5paP+0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797349173;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pt+xTTISKNX/fX/i+kCyvKgHhoXF8sHZqnkH3CCO9zI=;
	b=O1ppdd4PBcao2ziZcGPL/vh0ED/2QTBgeNHHuLdBI/fItqN2URyWlOXqn/LqBN1QUhCb+D
	wpZNhyzmC17K7cCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8B19513518;
	Tue, 15 Dec 2026 15:39:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id uwZKHzVfIWs3JwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 15:39:33 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 2D43811EA4E; Tue, 15 Dec 2026 16:39:29 +0100 (CET)
Date: Tue, 15 Dec 2026 16:39:29 +0100
From: Jan Kara <jack@suse.cz>
To: Diangang Li <diangangli@gmail.com>
Cc: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	tytso@mit.edu, linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Diangang Li <lidiangang@bytedance.com>
Subject: Re: [PATCH 0/2] ext4: avoid synchronous writeback wait in
 ext4_nonda_switch()
Message-ID: <7vhdc53wisqb4bqivjkrns4vklbzgy2xcdisemcx3xcf7ax6kq@hq7vscgczdnz>
References: <20261207141250.120253-1-diangangli@gmail.com>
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
In-Reply-To: <20261207141250.120253-1-diangangli@gmail.com>
X-Spamd-Result: default: False [-9.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -9.30
X-Spam-Flag: NO
X-Spam-Level: 

On Mon 07-12-26 22:12:48, Diangang Li wrote:
> From: Diangang Li <lidiangang@bytedance.com>
> 
> On nearly full ext4 filesystems, ext4_nonda_switch() calls
> try_to_writeback_inodes_sb(), which waits synchronously on a
> tagged_writepages=1 (LONG_MAX chunk) writeback work item while callers
> hold inode->i_rwsem or mmap_lock.  With a large dirty file on a nearly
> full disk, writers can stall for minutes and block unlink() trying to
> free space.
> 
> This series exports wakeup_flusher_threads_bdi() and switches
> ext4_nonda_switch() to use it for async writeback instead.

No, this is going to result in hitting ENOSPC too early in quite some
cases. In particular there's no guarantee any writeback will happen with
wakeup_flusher_threads_bdi() - that depends solely on dirty limits etc.,
not on amount of free space vs dirty data on the fs.

But I agree that try_to_writeback_inodes_sb() could be stalling one process
for too long, in particular if there's some cgroup IO throttling involved.
Maybe we could just do a variant of try_to_writeback_inodes_sb() that
submits only some amount (say 64M) of data so that the submission time is
reasonably limited. Would that fix your issue?

								Honza

> Tested with CONFIG_EXT4_FS=m build, ext4 KUnit (562/562 passed,
> including ext4_nonda_switch_test), xfstests ENOSPC/delalloc cases
> (generic/015, 083, 102, 127, 224, 231, 273, 274, 275, 324 and ext4/033
> on 4k ext4; ENOSPC/delalloc subset on bigalloc), and a 20 GiB 40 MB/s
> QEMU reproducer:
> 
>   unpatched: writer hung >92s at 50% full (6737 MiB dirty) in
>              ext4_nonda_switch() -> wb_wait_for_completion();
>              small write in another cgroup and unlink() both timed out
>              (>45s).
>   patched:   writer filled to 99.92% (18666 MiB dirty) and hit ENOSPC
>              in 12.1s; small write in another cgroup returned ENOSPC in
>              0.1 ms; unlink() finished in 25.4s; no hung tasks.
> 
> Diangang Li (2):
>   writeback: export wakeup_flusher_threads_bdi()
>   ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
> 
>  fs/ext4/inode.c   | 2 +-
>  fs/fs-writeback.c | 1 +
>  2 files changed, 2 insertions(+), 1 deletion(-)
> 
> -- 
> 2.39.5
> 
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
