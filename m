Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259238;
	b=i3bRV/N480KFa00cxsKFz6TaFyqGsZTuS6y2t3TC3dUmCeItLCv9F39V/VI4GUlq8u2X
	 0uvHh8DvC3P2RaiS8IihOYUa81GOLLnPJMnPdxnhWfH4EdZTkjIBuW9mkLNxk+9Tkc59S
	 8B1AsaJgmf+Z4phtyi6RBob20tni+mvDAcAhuML/T4v/WM0a0EXhOChgu/bexLdOqgsxK
	 MjEZ+kE0vWw9BhJdCaw0IJJPw7PPIWiG/LpAG82Sl4lRsBJ9XLvmCzMg/3D01J/N+F/Vw
	 hxcocBQhVO+A7fBNBwN9CDu9BVBDT8AXQZw2QsEvjPOxguvIqarASvb2r4HWBQYmiXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259238;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=Hs56BKKt6GnG4UrUZInpeQEn5UWaIovX+z62UvgFMHk=;
	b=TDCQJ9bW8oXIUD9E/4myt0+4CVY67lCr/z7J29zC45bDHX8mrjCWGpifsiNfLIjvHciZ
	 85unIffJD5TuA4yOQ+TBf1PTNGjNWZX1DWQ93D299mAOZ0wLnuDMO7x5i6GCIp+Dg/u2f
	 LYbS1D7T7Db74l0LadTG9lekHuEst2zWG8x0cJfUUXexgxeDLhrQGb5iauNI6ICMwNfWl
	 j4/QbktJpX7p3AYawMPSHXvzKVFDMywc7dk/+tk8pH5lK3EmN6zkoRjdozfvj6t8DYi2H
	 Cqy3QJ9+Nc7gbcMBfql+Hs9CZfnvY/treeCs6V56DkTdvKJMNIqH/sUm3T6g0impt+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=3U+i+oUE;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ciXEsyRf;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=pzdJo07B;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pivC4Mli;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7A8606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 14:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=3U+i+oUE;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ciXEsyRf;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=pzdJo07B;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pivC4Mli
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 2B6CF1FCD7;
	Mon, 14 Dec 2026 14:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797259235; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Hs56BKKt6GnG4UrUZInpeQEn5UWaIovX+z62UvgFMHk=;
	b=3U+i+oUES+BTycTPH3pAAVQy9rLOx9KVifQV4XaJAJZ5otBPyrx1KJe88OC7Zg0QiHooFs
	bc46O/qI9FbqAMuRCvAO0sDDfhI58PczwwtGsWbtVXcLxQ7EZ05tW1Y7QRgEZqq4U0dg6s
	C7LIwpgyyZhUq+o1wIAR+cnXLT25RG0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797259235;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Hs56BKKt6GnG4UrUZInpeQEn5UWaIovX+z62UvgFMHk=;
	b=ciXEsyRfLcFd97Gc/Z54FPD4ImZLm7zpjwCjLFktM67XX2u/8jPr0XC2BNCIRqd/+4dZu/
	4oEF/xEJR8xBT8AQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797259234; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Hs56BKKt6GnG4UrUZInpeQEn5UWaIovX+z62UvgFMHk=;
	b=pzdJo07BPJOO1r4klfb3Zd9/UqBtlA7ZtD383YyRNUUDpdRyR5d7zlfLNin/3QdMC8d+pz
	EW6XikANIkTbnWdZ1d3go6uOkmrabtSuIhmtmeZhzUQO4fYB4GsEtSqoWia08ajjIbvZqK
	kpOIUpvIh/H0oMAUfcSN82WBNxOfUdY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797259234;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Hs56BKKt6GnG4UrUZInpeQEn5UWaIovX+z62UvgFMHk=;
	b=pivC4Mli+teIsaAQh2C3+os/T24BPMmLMTVgeETYtm2h3KQLVhkR2nbQ0H4Dr5MvaehHdc
	1EL9p/vz7ymcQRBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EEE661344F;
	Mon, 14 Dec 2026 14:40:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id BuSmM+H/H2sSRwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 14:40:33 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 849B411E70F; Mon, 14 Dec 2026 15:40:33 +0100 (CET)
Date: Mon, 14 Dec 2026 15:40:33 +0100
From: Jan Kara <jack@suse.cz>
To: Ding Feng <dingf3ng@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Zhang Yi <yi.zhang@huawei.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Hugh Dickins <hughd@google.com>, linux-ext4@vger.kernel.org
Subject: Re: [PATCH v5 2/2] ext4: punch hole beyond i_size
Message-ID: <n3rjskte6uun25jm247u36hardt4lxhdxd5y3cyw7xzhyxcsde@ve2p3ui65kuk>
References: <20261213152842.56121-1-dingf3ng@gmail.com>
 <20261213152842.56121-3-dingf3ng@gmail.com>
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
In-Reply-To: <20261213152842.56121-3-dingf3ng@gmail.com>
X-Spam-Flag: NO
X-Spam-Score: -11.30
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,huawei.com,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,google.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,openwall.net:url,suse.cz:email,suse.com:email]
X-Spam-Level: 

On Sun 13-12-26 23:28:42, Ding Feng wrote:
> ext4_punch_hole() returns early when the hole starts at or past i_size,
> and otherwise ends it at the block that holds i_size. Blocks that
> fallocate(FALLOC_FL_KEEP_SIZE) allocated past EOF can therefore never be
> punched out; only a truncate frees them. XFS and tmpfs remove them.
> fallocate(2) says that "within the specified range, partial filesystem
> blocks are zeroed, and whole filesystem blocks are removed
> from the file".
> 
> A 4096-byte file with 1 MiB allocated by FALLOC_FL_KEEP_SIZE, then
> PUNCH_HOLE|KEEP_SIZE over [4096, 1M), on v7.4-rc5 (x86_64, QEMU):
> 
>    ext4   st_blocks 2048 -> 2048
>    xfs    st_blocks 2048 -> 8
>    tmpfs  st_blocks 2048 -> 8
> 
> Hugh Dickins reported this in 2012 [1]. Allison Henderson's fix removed
> the early return [2], and Lukas Czerner carried it in a later series,
> but it was held back: the LSF 2012 discussion concluded to wait for range
> locks rather than take i_mutex for a punch beyond i_size [3]. Today
> ext4_punch_hole() always runs with the inode lock held.
> 
> Remove extents up to the end of the range. A hole that reaches i_size
> still extends to the end of the block that holds i_size, as before, so
> it frees that block unless it starts inside it. A hole that starts at or
> past i_size neither zeroes partial blocks nor moves i_disksize; one that
> starts below i_size zeroes partial blocks only up to the end of the
> block that holds i_size.
> 
> For i_disksize, let ext4_update_disksize_before_punch() return early for
> a range that starts at i_size, too. This also changes zero range: after a
> buffered 1 MiB append, FALLOC_FL_ZERO_RANGE|FALLOC_FL_KEEP_SIZE at 1 MiB
> moved i_disksize up to i_size ahead of writeback, and a crash then left
> 1 MiB of zeros. Now the file comes back empty, as it does without the
> zero range.
> 
> [1] https://lists.openwall.net/linux-ext4/2012/01/12/3
> [2] https://lists.openwall.net/linux-ext4/2012/01/14/7
> [3] https://lists.openwall.net/linux-ext4/2012/05/16/3
> 
> Reported-by: Hugh Dickins <hughd@google.com>
> Fixes: 2be4751b21ae ("ext4: fix 2nd xfstests 127 punch hole failure")
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inode-test.c | 36 ++++++++++++++++++++++++++++++++----
>  fs/ext4/inode.c      | 27 +++++++++++++++++----------
>  2 files changed, 49 insertions(+), 14 deletions(-)
> 
> diff --git a/fs/ext4/inode-test.c b/fs/ext4/inode-test.c
> index 529cab2..5fce788 100644
> --- a/fs/ext4/inode-test.c
> +++ b/fs/ext4/inode-test.c
> @@ -3100,6 +3100,12 @@ static void inode_test_trans_credits_and_disksize(struct kunit *test)
>  			0);
>  	KUNIT_EXPECT_EQ(test, ctx->ei.i_disksize, 4096LL);
>  
> +	/* So is a punch that starts at i_size */
> +	KUNIT_EXPECT_EQ(test,
> +			ext4_update_disksize_before_punch(inode, 12000, 4096),
> +			0);
> +	KUNIT_EXPECT_EQ(test, ctx->ei.i_disksize, 4096LL);
> +
>  	/* Punch within [0, 8192) advances i_disksize to 8192 */
>  	KUNIT_EXPECT_EQ(test,
>  			ext4_update_disksize_before_punch(inode, 4096, 4096),
> @@ -3225,7 +3231,7 @@ static void inode_test_punch_hole_and_truncate(struct kunit *test)
>  			      EXTENT_STATUS_WRITTEN, 0);
>  	up_write(&ctx->ei.i_data_sem);
>  
> -	/* 1. Punch past i_size is a no-op */
> +	/* 1. Punch past i_size frees nothing: no block is allocated there */
>  	inode_lock(inode);
>  	err = ext4_punch_hole(dummy_file, 5 * INODE_TEST_BLK_SIZE,
>  			      INODE_TEST_BLK_SIZE);
> @@ -3233,7 +3239,29 @@ static void inode_test_punch_hole_and_truncate(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, err, 0);
>  	KUNIT_EXPECT_EQ(test, ctx->total_freed_blocks, 0UL);
>  
> -	/* 2. Punch middle 2 blocks [4096, 12288) -> frees pblk 101..102 */
> +	/* 2. Punch lblk 5 of the preallocated lblk 5..6 -> frees pblk 104 */
> +	inode_test_insert_leaf_extent(inode, 5, 2, INODE_TEST_DATA_BLK0 + 4,
> +				      true);
> +	inode_lock(inode);
> +	err = ext4_punch_hole(dummy_file, 5 * INODE_TEST_BLK_SIZE,
> +			      INODE_TEST_BLK_SIZE);
> +	KUNIT_EXPECT_EQ(test, err, 0);
> +	KUNIT_EXPECT_EQ(test, ctx->total_freed_blocks, 1UL);
> +	KUNIT_EXPECT_EQ(test, ctx->last_free_pblk,
> +			(ext4_fsblk_t)(INODE_TEST_DATA_BLK0 + 4));
> +
> +	/* Punch from i_size to the end of lblk 6 -> frees pblk 105 */
> +	err = ext4_punch_hole(dummy_file, inode->i_size,
> +			      3 * INODE_TEST_BLK_SIZE);
> +	inode_unlock(inode);
> +	KUNIT_EXPECT_EQ(test, err, 0);
> +	KUNIT_EXPECT_EQ(test, ctx->total_freed_blocks, 2UL);
> +	KUNIT_EXPECT_EQ(test, ctx->last_free_pblk,
> +			(ext4_fsblk_t)(INODE_TEST_DATA_BLK0 + 5));
> +	KUNIT_EXPECT_EQ(test, inode->i_size, 4LL * INODE_TEST_BLK_SIZE);
> +	ctx->total_freed_blocks = 0;
> +
> +	/* 3. Punch middle 2 blocks [4096, 12288) -> frees pblk 101..102 */
>  	inode_lock(inode);
>  	err = ext4_punch_hole(dummy_file, INODE_TEST_BLK_SIZE,
>  			      2 * INODE_TEST_BLK_SIZE);
> @@ -3245,7 +3273,7 @@ static void inode_test_punch_hole_and_truncate(struct kunit *test)
>  	KUNIT_EXPECT_TRUE(test, ext4_es_is_hole(&es));
>  	KUNIT_EXPECT_EQ(test, es.es_len, 2U);
>  
> -	/* 3. Truncate down to 1 block (4096B) -> frees trailing pblk 103 */
> +	/* 4. Truncate down to 1 block (4096B) -> frees trailing pblk 103 */
>  	ctx->total_freed_blocks = 0;
>  	ctx->orphan_add_calls = 0;
>  	ctx->orphan_del_calls = 0;
> @@ -3260,7 +3288,7 @@ static void inode_test_punch_hole_and_truncate(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, ctx->last_free_pblk,
>  			(ext4_fsblk_t)(INODE_TEST_DATA_BLK0 + 3));
>  
> -	/* 4. Truncate to 0 sets EXT4_STATE_DA_ALLOC_CLOSE & frees pblk 100 */
> +	/* 5. Truncate to 0 sets EXT4_STATE_DA_ALLOC_CLOSE & frees pblk 100 */
>  	ctx->total_freed_blocks = 0;
>  	inode->i_size = 0;
>  	inode_lock(inode);
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 866c1d9..c042e38 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -5232,7 +5232,7 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
>  	loff_t size = i_size_read(inode);
>  
>  	WARN_ON(!inode_is_locked(inode));
> -	if (offset > size)
> +	if (offset >= size)
>  		return 0;
>  
>  	/*
> @@ -5356,6 +5356,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>  	ext4_lblk_t start_lblk, end_lblk;
>  	loff_t max_end = sb->s_maxbytes;
>  	loff_t end = offset + length;
> +	loff_t zero_end;
>  	handle_t *handle;
>  	unsigned int credits;
>  	unsigned int partial_zeroed = 0;
> @@ -5371,19 +5372,22 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>  	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
>  		max_end = EXT4_SB(sb)->s_bitmap_maxbytes - sb->s_blocksize;
>  
> -	/* No need to punch hole beyond i_size */
> -	if (offset >= inode->i_size || offset >= max_end)
> +	if (offset >= max_end)
>  		return 0;
> -
>  	/*
> -	 * If the hole extends beyond i_size, set the hole to end after
> -	 * the block that contains i_size to save pointless tail block zeroing.
> +	 * A hole that reaches i_size also covers the rest of the block that
> +	 * holds i_size, so it frees that block unless it starts inside it.
>  	 */
>  	if (end >= inode->i_size)
> -		end = round_up(inode->i_size, sb->s_blocksize);
> +		end = max_t(loff_t, end, round_up(inode->i_size, sb->s_blocksize));
>  	if (end > max_end)
>  		end = max_end;
>  	length = end - offset;
> +	/*
> +	 * Blocks past i_size (from FALLOC_FL_KEEP_SIZE) are removed too, but
> +	 * nothing after the block that contains i_size needs zeroing.
> +	 */
> +	zero_end = min_t(loff_t, end, round_up(inode->i_size, sb->s_blocksize));
>  
>  	ret = ext4_update_disksize_before_punch(inode, offset, length);
>  	if (ret)
> @@ -5394,9 +5398,12 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>  	if (ret)
>  		return ret;
>  
> -	ret = ext4_zero_partial_blocks(inode, offset, length, &partial_zeroed);
> -	if (ret)
> -		return ret;
> +	if (offset < inode->i_size) {
> +		ret = ext4_zero_partial_blocks(inode, offset, zero_end - offset,
> +					       &partial_zeroed);
> +		if (ret)
> +			return ret;
> +	}
>  	/*
>  	 * On the iomap path, partial invalidate of a folio without an ifs
>  	 * leaves sub-block dirty bits uncleared.  Drain writeback before
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
