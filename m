Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120951;
	b=E8F/A1mHnonZcpP5EJKpYfLv8f3ZG6IiE1p6EvCk67hCeCkuVaoqU45LAYrdgWduiIFK
	 sOLx8MUUU/Fg+LhHkSnBy9Xfwwf/6rHbf5TRIrfMgIFvDvnxmNpnx4toOpLvg2RORPCz+
	 CnuqdcxuRXZHEks2Z/y9mlSvYHr/ByDYHn2tWV1USSMoiQNaua4oGmLtkTzYCr1kIl7Hn
	 I5Q/9JSkcbZdRcoUOk95SprisO79XI+XDvZ/+F2dklYfWjlxiNqm+RiJM1eKvAMyVYDi8
	 t/ewniwCWd0/Kx9RId6oovIKMD7WqyleOgPGRCFxcsa7cpSd5VH8airNWRkB9Lo2OTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120951;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=Y7Ap4PmXcE4mHLFL7QaFVEYHiM11AY6R93hvJVteC3s=;
	b=iQ57Iay9IY92//R3TSimYuO9MM18cqwe7o7wZ9WF92qIhgjC9UmUpdgQ2eF9jH4/AS04
	 O00RjaJy2pGGM+3BmJVqRpPwUGfpVdw4MHzj8bJpjt2qxtlv9NcLIl+eZHNqTY49iAvUK
	 gEN/DNvw++ENlGt24s9tsAQqy+Zf02VsBv0Z2a5srYrDXdX7gZLyUtdfdLMnJUvOdh+ev
	 2ftMpLd5hog6xeP18esNdWKYqoRNDDrpt1G9ssfPqOMldCFlrHqjt0RindbZ9r/kuFb4g
	 xJ7fNYWQw746YWD/d74/Yd/U7GrsM3NxzOZP7wPQf9W1b1d8FNHp9RNiteHWrCEtI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DBQLWpcs;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5F4wlt0u;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DBQLWpcs;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5F4wlt0u;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCB4606A320;
	Tue,  1 Dec 2026 10:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCB4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DBQLWpcs;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5F4wlt0u;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DBQLWpcs;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5F4wlt0u
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8B2CA2230C;
	Tue,  1 Dec 2026 10:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796120947; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Y7Ap4PmXcE4mHLFL7QaFVEYHiM11AY6R93hvJVteC3s=;
	b=DBQLWpcswEP3m8AoO9PwXnYbJFuSjyPNVaZkFOCR0jBq7hSRKqle0oarnSU7oB8pWJV/BD
	QciatOzPyGZxNE+mETYbKkbrthKyfz/u4EDmycmA5UG8LdfLk1C3MaXCifkHHFSF+zKStJ
	vidoM5it+BKFBI5Kells+GxAORzap14=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796120947;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Y7Ap4PmXcE4mHLFL7QaFVEYHiM11AY6R93hvJVteC3s=;
	b=5F4wlt0uh/eJAI+pqlQQJYfjA+fJGto5PJWI95Q2ETdygX5KhSorHM/wVU8ibh57s86/3Y
	zdQmAifcGattxYDA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DBQLWpcs;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=5F4wlt0u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796120947; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Y7Ap4PmXcE4mHLFL7QaFVEYHiM11AY6R93hvJVteC3s=;
	b=DBQLWpcswEP3m8AoO9PwXnYbJFuSjyPNVaZkFOCR0jBq7hSRKqle0oarnSU7oB8pWJV/BD
	QciatOzPyGZxNE+mETYbKkbrthKyfz/u4EDmycmA5UG8LdfLk1C3MaXCifkHHFSF+zKStJ
	vidoM5it+BKFBI5Kells+GxAORzap14=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796120947;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Y7Ap4PmXcE4mHLFL7QaFVEYHiM11AY6R93hvJVteC3s=;
	b=5F4wlt0uh/eJAI+pqlQQJYfjA+fJGto5PJWI95Q2ETdygX5KhSorHM/wVU8ibh57s86/3Y
	zdQmAifcGattxYDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6012C134E9;
	Tue,  1 Dec 2026 10:29:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id IafzDnOhDmt8TwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 10:29:07 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id E54C1514B1; Tue, 01 Dec 2026 11:29:06 +0100 (CET)
Date: Tue, 1 Dec 2026 11:29:06 +0100
From: Jan Kara <jack@suse.cz>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Zhang Yi <yi.zhang@huaweicloud.com>, stable@vger.kernel.org
Subject: Re: [PATCH] jbd2: skip updating journal superblock on -ESHUTDOWN
 abort
Message-ID: <x2omgobxa5zl7nieqhx2bqjvreteoszuayzsb6yxlxwg7l2x6q@henicx2li65z>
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
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim,suse.com:email,bytedance.com:email];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 8B2CA2230C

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

Thanks for the fix but I think instead of this special-casing of shutdown,
we should just modify jbd2_write_superblock() to properly detect dead
device and stop doing IO to it. In fact we have there such check:

        /* Buffer got discarded which means block device got invalidated */
        if (!buffer_mapped(bh)) {
                unlock_buffer(bh);
                return -EIO;
        }

but it doesn't work for this shutdown path because invalidate_bdev() gets
called only after ->mark_dead() callback is done. So just enhance this
check to something like:

	/*
	 * If buffer got discarded or gendisk is dead, the device doesn't
	 * exist anymore.
	 */
	if (!buffer_mapped(bh) || !disk_live(bh->b_bdev->bd_disk))

								Honza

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
