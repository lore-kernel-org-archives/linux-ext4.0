Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043494;
	b=E9UDE75pxd/GCT25KeHQ1+Oxu33+m0+V26qIFpXZaAVaUIxpuON7naiu14hq3ih8JbVj
	 4sqiSkg49Z+8DSRh2lfE+drPZDCE0Xcmruh4cE8ku6o/w9BP1v0cNHcs7iz/3GvTmYuoQ
	 KAFf1PwbPkOF6+eVltDL/n8tFRj3QzcIDG8jjiua1H0T70wzWAfIQ6JAEwdUXLNGbG/Qc
	 BSy4peGaHBy0LS2BG29dahKiJCZVHU+rNFfo4l4aoOy3pFTIkOy16JyTbYwLFKYXIamMy
	 D/f1+cMXAjK157VwQC4EyV5rMh4wh/ftnpWvQyamJsH4TymKRMQoQ01KeRSh3Tb8IiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043494;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=Z/3BB53RQ+ThIjTf3bAK64c8z4xp8dsM7BjigY6mavI=;
	b=HL6mvHENuk78gJheH19Fl4uodiiyTNxDf63Cp4buddHvvzrY16MwMXSOQ7yanmT/oP2q
	 0rY70iow7j7mPWcN4qSA7AYgvy3qeN8l4K9C1kxDgDS0IEiVef2MszKx6rLVVd6RrdGG4
	 qG1QJtgxp5orGFKxaErIuXwYougAVvKhJaf8YJhhgp/bmN/FgT/6zsvuHRR9mG5JB1i20
	 7BVsdNompx82nhr5qMY1Ae28G8+AjYkjhiiSPcq/D2lGGnnjbNZ9tyi3lSZhDEPtWcl/N
	 ZlxBnCH8pIn5ytcizTRtbM4uY+tFnJ4tO+qBvJB97CLTjgV33frSJY6KLmgWS4df0RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=3afC2OP9;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="U+SoJMT/";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=3afC2OP9;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="U+SoJMT/";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1B8606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 12:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1B8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=3afC2OP9;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=U+SoJMT/;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=3afC2OP9;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=U+SoJMT/
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 68AD7220BC;
	Mon, 30 Nov 2026 12:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796043486; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z/3BB53RQ+ThIjTf3bAK64c8z4xp8dsM7BjigY6mavI=;
	b=3afC2OP9l0sZfP6CdN3dALcLOuMuQ45BqQAiThlS8Q7/yafgfzTK8CqtL5keXxDfCRD0q5
	Hi82tDdd4g+sk3Zs7W1/4p+uygGu+LZtPJpwc7dIA9R63256Zf1sRYRBs8VMfRx6TACnzn
	stBnJNi+FyNwUXNUF9jww0l8asXbuLE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796043486;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z/3BB53RQ+ThIjTf3bAK64c8z4xp8dsM7BjigY6mavI=;
	b=U+SoJMT/Vna+bZf2waAK8NqHyIx0oCb03HOrPb2I1pDZY/5VIdHUUDqjdsEtMsmqhdwciJ
	jXnmGDKeqtD4rrBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796043486; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z/3BB53RQ+ThIjTf3bAK64c8z4xp8dsM7BjigY6mavI=;
	b=3afC2OP9l0sZfP6CdN3dALcLOuMuQ45BqQAiThlS8Q7/yafgfzTK8CqtL5keXxDfCRD0q5
	Hi82tDdd4g+sk3Zs7W1/4p+uygGu+LZtPJpwc7dIA9R63256Zf1sRYRBs8VMfRx6TACnzn
	stBnJNi+FyNwUXNUF9jww0l8asXbuLE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796043486;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z/3BB53RQ+ThIjTf3bAK64c8z4xp8dsM7BjigY6mavI=;
	b=U+SoJMT/Vna+bZf2waAK8NqHyIx0oCb03HOrPb2I1pDZY/5VIdHUUDqjdsEtMsmqhdwciJ
	jXnmGDKeqtD4rrBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3E3EB13326;
	Mon, 30 Nov 2026 12:58:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id jCizOt1yDWugMgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 12:58:06 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 63C3E5135D; Mon, 30 Nov 2026 13:58:01 +0100 (CET)
Date: Mon, 30 Nov 2026 13:58:01 +0100
From: Jan Kara <jack@suse.cz>
To: shaos <shawnq1@163.com>
Cc: jack@suse.cz, linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext2: validate directory entries before rename
Message-ID: <4bwzyxnv3vfqbbkdrdx4bz3u2fahssmxnjvfh6t2jwc25zvd7n@utyjr2gpy7fd>
References: <20261128045214.2649994-1-shawnq1@163.com>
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
In-Reply-To: <20261128045214.2649994-1-shawnq1@163.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.80
X-Spam-Level: 
X-Spam-Flag: NO

On Sat 28-11-26 04:52:14, shaos wrote:
> Hello,
> 
> ext2_dotdot() advances from the first directory entry using its on-disk
> rec_len without checking that the resulting '..' entry fits in the
> directory block. A malformed directory can make ext2_rename() pass an
> out-of-block pointer to ext2_set_link(), which hits a kernel BUG in
> __block_write_begin_int(). The function also trusts the inode in '..'
> without checking that it still names old_dir.
> 
> Validate the '.' and '..' records before returning the pointer, and
> reject a mismatched parent before changing the directory. The malformed
> image now makes rename return -EIO; valid cross-directory rename
> controls still succeed.

Hum, rather than adding the validation to ext2_dotdot(), I'd prefer to
modify ext2_check_folio() to validate . and .. entries (if this is the
first directory folio) so that we have all the validation in one place.

								Honza

> HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
> source version: v7.3-23088-g8d7fe9885c62f (Linux 7.4.0-rc4)
> compiler:       gcc 11.4.0, GNU ld 2.38
> 
> console output:
> https://gist.githubusercontent.com/shaos26/afcee45e1ee5b8da6bbfdb8b642093a8/raw/9b9627e2a59163890b551da6521d211dc6eb5e2d/console-output.txt
> kernel config:
> https://gist.githubusercontent.com/shaos26/afcee45e1ee5b8da6bbfdb8b642093a8/raw/9b9627e2a59163890b551da6521d211dc6eb5e2d/kernel-config.txt
> reproducer:
> https://gist.githubusercontent.com/shaos26/afcee45e1ee5b8da6bbfdb8b642093a8/raw/9b9627e2a59163890b551da6521d211dc6eb5e2d/poc.c
> image builder:
> https://gist.githubusercontent.com/shaos26/afcee45e1ee5b8da6bbfdb8b642093a8/raw/9b9627e2a59163890b551da6521d211dc6eb5e2d/mkimage.py
> build script:
> https://gist.githubusercontent.com/shaos26/afcee45e1ee5b8da6bbfdb8b642093a8/raw/9b9627e2a59163890b551da6521d211dc6eb5e2d/build.sh
> QEMU runner:
> https://gist.githubusercontent.com/shaos26/afcee45e1ee5b8da6bbfdb8b642093a8/raw/9b9627e2a59163890b551da6521d211dc6eb5e2d/run.sh
> 
> Download the Gist files into one working directory:
> 
>     gist_id=afcee45e1ee5b8da6bbfdb8b642093a8
>     gist_revision=9b9627e2a59163890b551da6521d211dc6eb5e2d
>     gist_base=https://gist.githubusercontent.com/shaos26
>     gist=$gist_base/$gist_id/raw/$gist_revision
>     for file in console-output.txt kernel-config.txt poc.c build.sh \
>         mkimage.py run.sh; do
>         curl -fL "$gist/$file" -o "$file"
>     done
> 
> Clone the kernel and build the test kernel from the specified revision:
> 
>     git clone https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
>     cd linux
>     git checkout 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
>     mkdir build
>     cp ../kernel-config.txt build/.config
>     make O=build olddefconfig
>     make O=build -j"$(nproc)" bzImage
>     cd ..
> 
> From the working directory holding the downloaded scripts, run:
> 
>     ./build.sh
>     KERNEL=linux/build/arch/x86/boot/bzImage OUT=out \
>         WORK=/tmp/ext2-positive ./run.sh holenopm
>     KERNEL=linux/build/arch/x86/boot/bzImage OUT=out \
>         WORK=/tmp/ext2-control ./run.sh holenopmcontrol
> 
> The malformed image triggers the BUG in ext2_set_link() on the
> unfixed kernel. With the patch, rename returns -EIO; the valid-image
> control rename succeeds. The image and QEMU commands are included in
> the Gist scripts.
> 
> The trigger requires mounting a crafted ext2 image and renaming a
> directory across parents. Mounting the image requires CAP_SYS_ADMIN.
> This reproduces a kernel BUG; it does not demonstrate privilege
> escalation or memory disclosure.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: shaos <shawnq1@163.com>
> 
> Thanks,
> 
> shaos
> 
> ---
> diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
> index 5de32c221a83b..f0a23cbceed5e 100644
> --- a/fs/ext2/dir.c
> +++ b/fs/ext2/dir.c
> @@ -412,10 +412,36 @@ struct ext2_dir_entry_2 *ext2_find_entry (struct inode *dir,
>   */
>  struct ext2_dir_entry_2 *ext2_dotdot(struct inode *dir, struct folio **foliop)
>  {
> +	unsigned int chunk_size = ext2_chunk_size(dir);
>  	ext2_dirent *de = ext2_get_folio(dir, 0, 0, foliop);
> +	unsigned int dot_len, dotdot_len;
>  
> -	if (!IS_ERR(de))
> -		return ext2_next_entry(de);
> +	if (IS_ERR(de))
> +		return NULL;
> +
> +	if (de->name_len != 1 || de->name[0] != '.' ||
> +	    le32_to_cpu(de->inode) != dir->i_ino)
> +		goto bad;
> +
> +	dot_len = ext2_rec_len_from_disk(de->rec_len);
> +	if (dot_len < EXT2_DIR_REC_LEN(1) ||
> +	    dot_len > chunk_size - EXT2_DIR_REC_LEN(2))
> +		goto bad;
> +
> +	de = ext2_next_entry(de);
> +	dotdot_len = ext2_rec_len_from_disk(de->rec_len);
> +	if (de->name_len != 2 || de->name[0] != '.' || de->name[1] != '.' ||
> +	    !le32_to_cpu(de->inode) || dotdot_len < EXT2_DIR_REC_LEN(2) ||
> +	    dotdot_len > chunk_size - dot_len)
> +		goto bad;
> +
> +	return de;
> +
> +bad:
> +	ext2_error(dir->i_sb, __func__,
> +		   "directory #%llu has invalid '.' or '..' entry",
> +		   (unsigned long long)dir->i_ino);
> +	folio_release_kmap(*foliop, de);
>  	return NULL;
>  }
>  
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
