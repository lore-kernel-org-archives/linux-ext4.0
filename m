Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593488;
	b=5l3PaXtz9QdkVlXL+vuR+S5LtA2Bn9Cq3Wp6KF4a4xlDtMM3EtTQmSDLJ20seU/CYs97
	 UciKnGOlkUIo12ALZi4PTF5Hdhriecr8slF1EkjqmcgiZnrH2YDwDfryfxSPIHuEn/mR8
	 PY9AflFLZ3xq5RgYOyHHEDd13UwXbdQ0tzeWrdgsf/bcFU0oVMPejotY3pm77F8ksBp/D
	 9hzjTrs/rnCeV5dtKvWue77vZ8PI6x1/NO1CJYceWBxNrpUdhkpy3heiEQaRwQ5ny+TO3
	 IAXiSWOAK5iKkVn4Ok5dJxJX/5VfBfmV8p7M0WjsawWqfuFJ3zwZHDmxjfmsMpZf+OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593488;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=dueJ/pzBum8LisjtKX9ywMwe0fov7EL9cXIeJpe8LO0=;
	b=v2kquaVaXrrBA5kFNp/2K1/FQ+NpsFcABSQvFugyi6CR8+1HkQgEZe6sEeCzEJ9Wawe9
	 89PCONdJ/IIYDTr9vvWUo1TR8LTpB3OjdhctIbBXhcDN2iLAORf/+XDmBjdyMnO3IGJwY
	 UZGjfdtWetFiTbM/tl0Ze1+CZ0cbIaJeTJ63yUaktjIzr6b9P54sKVTcPfCXBnFEFuw5n
	 E83eHow7Vl7tzQEOMgnXazQC9LqR5lGVSK9lgjSI2KQa0RnAIFdESH4A+jV9gQSyuHcIP
	 aRq8gvFGaAuAgWCjtvmVdQR8FJz0HTb4wWH3Wd/XuZ2zPb/6551t+4Tx/Wl+TNVHa2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FXW+Ayo6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KSPZd3qC;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vj6awPnG;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lbMzQrxL;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB60606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 11:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB60606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FXW+Ayo6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KSPZd3qC;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vj6awPnG;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lbMzQrxL
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 22A6722164;
	Fri, 18 Dec 2026 11:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797593484; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dueJ/pzBum8LisjtKX9ywMwe0fov7EL9cXIeJpe8LO0=;
	b=FXW+Ayo6aegXTzSmWo49q38CjIjIEgVgGm81ZpzQmlrFtujlwDfEZDg1FFE2+7Gbogapam
	bbP+ihajjDyqdz1DH/+b8ODJLflBjw1REFbXNMZ9pYt2aoJGE0TlQfGh2/XmiWw9l9Zz0e
	wbDXMtIwsIs7UE6Nmiu8RRn6UZYk1IY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797593484;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dueJ/pzBum8LisjtKX9ywMwe0fov7EL9cXIeJpe8LO0=;
	b=KSPZd3qCXr8uQ5LenGRFDLjhwat6wFJdKK8QBKXuCMNjLy5nnhxuAFIRotAps6bOQIoAHD
	O+o2qTd3b6Um4gAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797593483; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dueJ/pzBum8LisjtKX9ywMwe0fov7EL9cXIeJpe8LO0=;
	b=vj6awPnGPhQFy7Iugz6vKluLyzPo3xeooDokwydYjkueHkLtbNJT2TtNMY9AwgvwN+Y0gh
	JXr8E2cBchBINBanQFhKczAfoulNKyATKdUI7TB0sJRmG92+SgqgQM0/qf6gGLhRhhe+tE
	wKfoGdDrcMSXSkZlaSCsaf1KVlU72gE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797593483;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dueJ/pzBum8LisjtKX9ywMwe0fov7EL9cXIeJpe8LO0=;
	b=lbMzQrxLxdQVPIJaN3GSrewdJfxGkwFOZfJyUbAkJy6cT8EtX041a8T004fDYwyf8C83Gi
	bh+N0eHKN85clKAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CFC2A1348F;
	Fri, 18 Dec 2026 11:31:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /6NfLooZJWsXSwAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 11:31:22 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 5D4DA192246; Fri, 18 Dec 2026 12:31:22 +0100 (CET)
Date: Fri, 18 Dec 2026 12:31:22 +0100
From: Jan Kara <jack@suse.cz>
To: Yifei Chu <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, 
	Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v7] ext4: don't lose the split error when restoring the
 extent length
Message-ID: <jyzpogoatdlns5ml7em5wmpo24yljk2vtjp46nxrn5z4oaw3p7@mjsovr2kevlk>
References: <20261218012016.1086664-1-yifeichu24@gmail.com>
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
In-Reply-To: <20261218012016.1086664-1-yifeichu24@gmail.com>
X-Spam-Flag: NO
X-Spam-Score: -12.80
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.cz:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Fri 18-12-26 01:20:16, Yifei Chu wrote:
> ext4_split_extent_at() truncates the extent and journals it before
> inserting the second half.  When that first ext4_ext_dirty() fails, it
> restores the extent back and calls ext4_ext_dirty() again.  Since we
> reuse err here, a successful ext4_ext_dirty() here can overwrite the
> original error and return success to the caller even though the extent was
> not split.
> 
> Fix this by restoring the extent length inline when the first
> ext4_ext_dirty() fails.  This keeps the original error instead of
> overwriting it with the result of the second ext4_ext_dirty().
> 
> Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Changes in v7:
>  - keep the extent length restore for the insert-error fall-through path;
>    only remove the fix_extent_len label, fixing the regression in v6
> 
>  fs/ext4/extents.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 125f628..73dcf58 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3238,8 +3238,11 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>  	 * after ext4_ext_insert_extent() returns,
>  	 */
>  	err = ext4_ext_dirty(handle, inode, path + depth);
> -	if (err)
> -		goto fix_extent_len;
> +	if (err) {
> +		ex->ee_len = orig_ex.ee_len;
> +		ext4_ext_dirty(handle, inode, path + depth);
> +		goto out;
> +	}
>  
>  	ex2 = &newex;
>  	ex2->ee_block = cpu_to_le32(split);
> @@ -3287,7 +3290,6 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>  	if (err)
>  		goto out;
>  
> -fix_extent_len:
>  	ex->ee_len = orig_ex.ee_len;
>  	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
>  out:
> -- 
> 2.34.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
