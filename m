Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131079;
	b=Bg7QOTLXCAmrrzG8ATUu7N8IjjejhROC2bXFHxeEylViJFxNhjcKp5soL0QRWf3+31Y8
	 l/HPjjruUyehYU5f6bRdPHOvwvFhtgTNb1hrxXVE8GfyZNXJKoQs2EghdOKhcWSuhUq10
	 18WA9XszDrMgAq431Ay5LpyD7BAN83Vl76PadhKsJr3mnS4EZKgopbqZPWWV7V5nSsAYk
	 IuphJWIVN2i6mjt1gyE6T/fu8aLLbfRJJ2/C5KTIPq5cbDYv5XkVrDRycEuLAyLmtjfqk
	 yr2zrPRMkcEJK3VKR3XvUuLZIf1MJc+/J+BWiNumRcOA8SyuqxquUQddYOvKEw3le4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131079;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=qTX6m6yv2gHRJi2qj45uGue6eerLP9iCsXTtXSEVmME=;
	b=3R68hgmj0FEZxSQhKfjzsJNL/eZhOmFUgljgL2wn4bDDsmgkTsFlgVJ3ukPwWCJl5Tjd
	 1i+ki97kBNoKiCxLNKS8+SXcHHxYKVsgC3O6Dn4yCfpXfKMhSldzmZhbzNb9a4sJAr316
	 hH1KttGPtKOZjwcABGOgNsFUeIuFc2Zmhl/F36Qo1+7hCLZmV9Wu/qP1AeQDtMzbe7EQY
	 Hgvz3fCg3JKjb8y9SXpkXQyAmXxdEzGDS5RR+Y0nyO2vR9cTE/mXqf53CQRINVPmOvKFn
	 pwOK9NHbrFb8wCFHGFkn9/RYsquK0gY4sJ/FW1DNgA8wkW/J+z3/7pka0vssbOsInCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ddslQrcM;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jPKiUxZL;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bToSuTjU;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nB5e8jti;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC9D606A31A;
	Tue,  1 Dec 2026 13:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ddslQrcM;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jPKiUxZL;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bToSuTjU;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nB5e8jti
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D36611F766;
	Tue,  1 Dec 2026 13:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796131077; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qTX6m6yv2gHRJi2qj45uGue6eerLP9iCsXTtXSEVmME=;
	b=ddslQrcMsfzqs8qW2JySQFpM/ZAZH8YgF9U5hLShMSnpZHZ3mhixKP8kh8PzJqLx7D5Jfu
	X+tWXRc85S8ZTbGXLLQN8KcEOu8zjNTB0ARLiRtIfBJTsYIHXLbAkE/UrCDSvqoVwnBpin
	3s0MdJVgDhQzGCqttrsIjCtGc4aAB3k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796131077;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qTX6m6yv2gHRJi2qj45uGue6eerLP9iCsXTtXSEVmME=;
	b=jPKiUxZLt+fehjfqlAnhO/T08HwYJkcJcpllExnKpX3msnFTdT7M5GmjuJ4HVXC4QLc+la
	tiew8mBtRjeYCXDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796131075; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qTX6m6yv2gHRJi2qj45uGue6eerLP9iCsXTtXSEVmME=;
	b=bToSuTjUoq7gxB5Lyoc7xvLJ6X3tOIE3fDIEgF/VsDzXywSZ3CQbayjnnid6PsfkwOR/Rv
	7AE4jXMwSzfef67YXaBeqSxoKORPkNnhTMYowA16xErmdaOpo5mEKSVx/EJNDgpw8+gZgj
	3eTO9c1E7+KJtTN3Gv2TXwQfI6hpiC8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796131075;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qTX6m6yv2gHRJi2qj45uGue6eerLP9iCsXTtXSEVmME=;
	b=nB5e8jtiME7Y/FgQYyZqvQAhGXNLYnCX5oyMAkl7wUl99zPrhEi5fh60l06rmwGGDvi3RN
	y+66Y7UFTkXTOCAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B4557133F6;
	Tue,  1 Dec 2026 13:17:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZrDwJQPJDmtBBAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 13:17:55 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 61A7C51512; Tue, 01 Dec 2026 14:17:55 +0100 (CET)
Date: Tue, 1 Dec 2026 14:17:55 +0100
From: Jan Kara <jack@suse.cz>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Zhang Yi <yi.zhang@huaweicloud.com>, stable@vger.kernel.org
Subject: Re: [PATCH] jbd2: skip updating journal superblock on -ESHUTDOWN
 abort
Message-ID: <knt266lm2fzohbf5obtsu4bfamfh5la7l5jrobzovhlof6brvc@vvfpmoqlwnjs>
References: <20261201073538.33788-1-zhujia.zj@bytedance.com>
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
In-Reply-To: <20261201073538.33788-1-zhujia.zj@bytedance.com>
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
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.com:email];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[bytedance.com:email,suse.cz:email,imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Level: 
X-Spam-Flag: NO

On Tue 01-12-26 15:35:38, Jia Zhu wrote:
> Removing a block device with a mounted ext4 filesystem can trigger a
> hung task (or hang indefinitely) in ext4_shutdown():
> 
>   EXT4-fs (nvme3n1p1): shut down requested (2)
>   Aborting journal on device nvme3n1p1-8.
>   INFO: task kworker/u456:2:885880 blocked for more than 122 seconds.
>   Workqueue: kacpi_hotplug acpi_hotplug_work_fn
>   Call Trace:
>    __wait_on_buffer
>    jbd2_write_superblock
>    jbd2_journal_update_sb_errno
>    jbd2_journal_abort
>    ext4_force_shutdown
>    ext4_shutdown
>    fs_bdev_mark_dead
>    bdev_mark_dead
>    blk_report_disk_dead
>    __del_gendisk
>    del_gendisk
>    nvme_ns_remove
>    nvme_remove_namespaces
>    nvme_remove
>    pci_device_remove
>    ...
>    acpiphp_disable_and_eject_slot
> 
> Stalling here holds sb->s_umount, device_lock, and (on ACPI/PCI hotplug)
> the ordered kacpi_hotplug workqueue and pci_rescan_remove_lock, blocking
> teardown, umount, subsequent hotplug, and device_shutdown().
> 
> Commit fb7c02445c49 ("ext4: pass -ESHUTDOWN code to jbd2 layer") switched
> shutdown aborts from 0 to -ESHUTDOWN so a racing error abort could be
> cleared back to s_errno = 0, inadvertently causing an initial -ESHUTDOWN
> abort to write 0 over an already-zero s_errno (and attempt writes on
> read-only mounts or NOLOGFLUSH shutdowns).
> 
> Skip jbd2_journal_update_sb_errno() on the initial abort path when errno
> is -ESHUTDOWN, leaving the existing JBD2_ABORT override path for racing
> error aborts unchanged.
> 
> Fixes: fb7c02445c49 ("ext4: pass -ESHUTDOWN code to jbd2 layer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Looks ok. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/jbd2/journal.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index eb8e944f1f9e6..866132fbcd8c9 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c
> @@ -2629,9 +2629,11 @@ void jbd2_journal_abort(journal_t *journal, int errno)
>  
>  	/*
>  	 * Record errno to the journal super block, so that fsck and jbd2
> -	 * layer could realise that a filesystem check is needed.
> +	 * layer could realise that a filesystem check is needed.  Skip
> +	 * -ESHUTDOWN since no error needs to be recorded on disk.
>  	 */
> -	jbd2_journal_update_sb_errno(journal);
> +	if (errno != -ESHUTDOWN)
> +		jbd2_journal_update_sb_errno(journal);
>  	mutex_unlock(&journal->j_abort_mutex);
>  }
>  
> -- 
> 2.39.5 (Apple Git-154)
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
