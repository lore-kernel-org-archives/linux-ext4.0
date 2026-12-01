Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136148;
	b=XFUy5grLkcRPOarU7GQI/f4sGYdiBpHFSCZ7j+/qEpQUyuCxevBt7IKLTE8bxZFjosRl
	 auagSGYPg3dqETLwzEthZfHTHCJ49cC5Yh6/oGUyQ76JRQG60B6CvWhrXmWtY+a2v5Zfg
	 V5DJYh+jlvQ6i+GxovToHl9HNJ3OPsKo33Tp3y9vwAwBFkrXx6qvIFL93s/1Oa7AeQIpk
	 H0PugILO9wKH/081T3LD7WCF2uBeqN1wFZxu9+zXmu75z1EoFxAKvYSlFwX+OdibTZw3n
	 Gj+VxHsd9IZkrFfhmhI06zcfthw47suGbNdLxQwL6hbDJfyVOaiWcO77OK3CQ77da/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136148;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=FxhQRnqG1to7wgqFzmWmausvCH4YHTPMd44HfkvRiaQ=;
	b=lcrqYzlEipVEBpTDfgKzsOy2IW7xvP1cQXxsuqhshJZVfVk1+cCVN7zHwY7nIm7YQi6H
	 +0Q9QgfCWH3a6gSG2EXJbR7cPboZOEXOJ0/3ZNIdVO5jGOo3cMtTpBJd5G5kt43aimDmt
	 OnQrfK26BeeXfq0vU42RfaJ70NN8g3m51Sjg8nvyqn6FNyPx9fy9AOnYHa3mY1ztLuEHb
	 60szx0WUMH5c2HC97oHAIhxrvJa6yrdWo0u2zew4fwRvSo5RNnZJT3VPgjU4yRs8caTA5
	 ++ejZvZhYbs2cUJMUYTlCkZAi7yt2pqrQj3rEGINBbeqnXOnB0piwharPha115KuuAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QwGcWY4v;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uv3pneBu;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QwGcWY4v;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uv3pneBu;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50F2606A320
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 14:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50F2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QwGcWY4v;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uv3pneBu;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QwGcWY4v;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uv3pneBu
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 374511F766;
	Tue,  1 Dec 2026 14:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796136146; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FxhQRnqG1to7wgqFzmWmausvCH4YHTPMd44HfkvRiaQ=;
	b=QwGcWY4vsAO9j8cq+17zx2btsA4KOXlcgaLW5pw4+tcU+PD+d0meeRtQ7jtMbSeE65oODX
	QsMPIfuDKDOf2GKZO9cdEGURb39NIRe0I/71HuHknjwPV7VsvxPdSFxP7xKhH5ENvkAxdB
	T1cV0MspQTlhk6LClxm5bk7CtZvE6qY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796136146;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FxhQRnqG1to7wgqFzmWmausvCH4YHTPMd44HfkvRiaQ=;
	b=uv3pneBuM5mxf1uDcMlmFLfAy9z0FVTshJlmO3QpTuJ12jZn41foeccnEnmoMi3BTGdDfF
	gkalcRN6xaP3zpAw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796136146; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FxhQRnqG1to7wgqFzmWmausvCH4YHTPMd44HfkvRiaQ=;
	b=QwGcWY4vsAO9j8cq+17zx2btsA4KOXlcgaLW5pw4+tcU+PD+d0meeRtQ7jtMbSeE65oODX
	QsMPIfuDKDOf2GKZO9cdEGURb39NIRe0I/71HuHknjwPV7VsvxPdSFxP7xKhH5ENvkAxdB
	T1cV0MspQTlhk6LClxm5bk7CtZvE6qY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796136146;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FxhQRnqG1to7wgqFzmWmausvCH4YHTPMd44HfkvRiaQ=;
	b=uv3pneBuM5mxf1uDcMlmFLfAy9z0FVTshJlmO3QpTuJ12jZn41foeccnEnmoMi3BTGdDfF
	gkalcRN6xaP3zpAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1048C134E9;
	Tue,  1 Dec 2026 14:42:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Xn0vN9HcDmsPXAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:42:26 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9059951552; Tue, 01 Dec 2026 15:42:17 +0100 (CET)
Date: Tue, 1 Dec 2026 15:42:17 +0100
From: Jan Kara <jack@suse.cz>
To: Shawn Shao <shawnq1@163.com>
Cc: Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org
Subject: Re: [PATCH v2] ext2: validate directory entries before rename
Message-ID: <erxegy64itdmncjgj3hfzrtuk22a4g2zqlgtbh4udgavjm3bhr@pfjnbwsumgm3>
References: <20261128045214.2649994-1-shawnq1@163.com>
 <4bwzyxnv3vfqbbkdrdx4bz3u2fahssmxnjvfh6t2jwc25zvd7n@utyjr2gpy7fd>
 <179613469562.187341.6558824516172704292.1796134695.4-1-shawnq1@163.com>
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
In-Reply-To: <179613469562.187341.6558824516172704292.1796134695.4-1-shawnq1@163.com>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[163.com];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_TO(0.00)[163.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Level: 
X-Spam-Flag: NO

On Tue 01-12-26 14:18:15, Shawn Shao wrote:
> Hello Jan,
> 
> Thanks for the suggestion. I moved validation of the `.` and `..` records
> to `ext2_check_folio()` for the first directory folio, after the existing
> record-boundary checks. `ext2_get_folio()` runs this validation before a
> caller can use a directory-entry pointer. The `..` inode comparison stays
> in `ext2_rename()`, where `old_dir` is available.
> 
> The malformed image still makes cross-directory rename return `-EIO`; the
> valid-image rename control succeeds. I also rebuilt the full x86-64 kernel
> and ran both cases in QEMU.
> 
> Tested on Linux 7.4-rc4, commit
> 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046, tree
> 194227446ae61b4971eea1b7bed06856fe3cc477, with gcc 11.4.0 and QEMU 6.2.0.
> The reproducer, image builder, kernel configuration, and updated console
> logs are collected here:
> https://gist.github.com/shaos26/afcee45e1ee5b8da6bbfdb8b642093a8
> 
> Changes in v2:
> - Validate the first two directory entries in `ext2_check_folio()`.
> - Keep the expected-parent check in `ext2_rename()`.
> 
> Thanks,
> Shawn Shao
> 
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Thanks. I've merged your patch. Just the changelog wasn't really provided,
it was more a description email so I had to write one myself.

								Honza

> 
> ---
>  fs/ext2/dir.c   | 28 +++++++++++++++++++++++++++-
>  fs/ext2/namei.c |  6 ++++++
>  2 files changed, 33 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
> index 5de32c221a83b..10f33a2de0acc 100644
> --- a/fs/ext2/dir.c
> +++ b/fs/ext2/dir.c
> @@ -112,9 +112,11 @@ static bool ext2_check_folio(struct folio *folio, int quiet, char *kaddr)
>  		limit = offset_in_folio(folio, dir->i_size);
>  		if (limit & (chunk_size - 1))
>  			goto Ebadsize;
> -		if (!limit)
> +		if (!limit && folio_pos(folio))
>  			goto out;
>  	}
> +	if (!limit)
> +		goto bad_dot;
>  	for (offs = 0; offs <= limit - EXT2_DIR_REC_LEN(1); offs += rec_len) {
>  		p = (ext2_dirent *)(kaddr + offs);
>  		rec_len = ext2_rec_len_from_disk(p->rec_len);
> @@ -132,6 +134,24 @@ static bool ext2_check_folio(struct folio *folio, int quiet, char *kaddr)
>  	}
>  	if (offs != limit)
>  		goto Eend;
> +	if (!folio_pos(folio)) {
> +		unsigned int dot_len, dotdot_len;
> +
> +		p = (ext2_dirent *)kaddr;
> +		dot_len = ext2_rec_len_from_disk(p->rec_len);
> +		if (p->name_len != 1 || p->name[0] != '.' ||
> +		    le32_to_cpu(p->inode) != dir->i_ino ||
> +		    dot_len > chunk_size - EXT2_DIR_REC_LEN(2))
> +			goto bad_dot;
> +
> +		p = (ext2_dirent *)(kaddr + dot_len);
> +		dotdot_len = ext2_rec_len_from_disk(p->rec_len);
> +		if (p->name_len != 2 || p->name[0] != '.' || p->name[1] != '.' ||
> +		    !le32_to_cpu(p->inode) ||
> +		    dotdot_len < EXT2_DIR_REC_LEN(2) ||
> +		    dotdot_len > chunk_size - dot_len)
> +			goto bad_dot;
> +	}
>  out:
>  	folio_set_checked(folio);
>  	return true;
> @@ -175,6 +195,12 @@ static bool ext2_check_folio(struct folio *folio, int quiet, char *kaddr)
>  			dir->i_ino, folio_pos(folio) + offs,
>  			(unsigned long) le32_to_cpu(p->inode));
>  	}
> +	goto fail;
> +bad_dot:
> +	if (!quiet)
> +		ext2_error(sb, __func__,
> +			   "directory #%llu has invalid '.' or '..' entry",
> +			   dir->i_ino);
>  fail:
>  	return false;
>  }
> diff --git a/fs/ext2/namei.c b/fs/ext2/namei.c
> index bfb6a463a95e0..a5b5aff1cfb45 100644
> --- a/fs/ext2/namei.c
> +++ b/fs/ext2/namei.c
> @@ -350,6 +350,12 @@ static int ext2_rename (const struct mnt_idmap * idmap,
>  		dir_de = ext2_dotdot(old_inode, &dir_folio);
>  		if (!dir_de)
>  			goto out_old;
> +		if (le32_to_cpu(dir_de->inode) != old_dir->i_ino) {
> +			ext2_error(old_inode->i_sb, __func__,
> +				   "directory #%llu has incorrect '..' entry",
> +				   (unsigned long long)old_inode->i_ino);
> +			goto out_dir;
> +		}
>  	}
>  
>  	if (new_inode) {
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
