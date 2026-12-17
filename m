Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516185;
	b=ACG87rsl6RLoVgKmeWSKTtQGVNAJloeXbJYFVx+jMJybYXKgeQiwIFUGr08I6PNyyQMn
	 4+QZugCVz7uSagUCgdBqLd1Q3Yd/94sAJqWSUSciquQQMDypoxGpfGXJ7gNsPjaMVhoDW
	 pxx01v8PfLaWTceqbdDNkGTZSIGxVm2PEjMOLkjQYbe46pYtWaChQ3bQslhefWtnJ6/GD
	 Q9fgsgRyf+2vm7CVftRgMxYD2AlX9Lwl49q0eazrtuLX0JEQ2vpSQ0EjKIf4lrxvGr8qU
	 r7aA9uP0b8lMmNyYQamR2PRFNwbPQCwVMFd1XGN0mJkHqHLehEnGs4udLeqhKDBnzLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516185;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=h9VyXTzpZc/PEyZIQWMT2uXnefevClYes6KpUPyIy2k=;
	b=ZPCHZ1ijJv9USPVwj5FvviEqAkj076GMk81JGk7VhxrYqbkGStzEQ74bnyBfIqwXBnJ9
	 dwZu6lrCfrofDitpfXymqc0HLTGNf77PwVLvGBxWamHonil6/3Yf2GHP/NEcfSmg6XbJ6
	 XDbb+DK6L16vDZWTHBHrkXDRzXFvZ8SBcnCEq34ODRaEag7Y0unIqEBSax3JtLvealHmN
	 Yv1YXfsgpjminWMc4CfgoOeMfqXJuyg7aMqU4HnVPKkksQMdZPh5TfkZzSJLv+U0yXjmJ
	 ojA1voy5ynU9u6A7LFqI2ZUon/P9WGecQN++sob8mRPVIlVbcqkWG4P/HtaxTsyHpvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1Offd49s;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QAu+rSdp;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uGhYlctW;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9tv6uHv2;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F008A606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 14:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F008A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1Offd49s;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QAu+rSdp;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uGhYlctW;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9tv6uHv2
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 931F11F44E;
	Thu, 17 Dec 2026 14:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797516181; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h9VyXTzpZc/PEyZIQWMT2uXnefevClYes6KpUPyIy2k=;
	b=1Offd49shxr75BqwfuG3ISs/Vg2apllzipRmrBpPshAcXYIq4u/24hXnuMKQ0nsbRU/mjs
	V3OT7yBvqkTbq1gwRtqzzZuwUdysAbpvwRRTwGzZRHJPS9QAGdU+M0zSEp+L/14fw0oAOG
	GoCvW2UxCKiBcyLACIQ0O6gq0SKUsJM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797516181;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h9VyXTzpZc/PEyZIQWMT2uXnefevClYes6KpUPyIy2k=;
	b=QAu+rSdp9Dk0uY32LJONLQDR/uD+yUClFMrdHVCJRQzUVmW/LQVpr38YAVpx9Mcor/pJJL
	ZTQKO8C3Rtc8wWDQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=uGhYlctW;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9tv6uHv2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797516180; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h9VyXTzpZc/PEyZIQWMT2uXnefevClYes6KpUPyIy2k=;
	b=uGhYlctWmtLsDt4u01nsssxQP159ILJ/48Ty46HjZDZHIFScGWC8A/Ua76+ohnMxhkQ9dC
	3eZrUbtXZXNJUByTNK2Me/cokSQmG3ZUX8FRsJKQc37ESSFOBdy2NB1M+shWAG5sERyz7p
	FAaFB9V3qQtPyiD/1wYKF/0j9mbsPh8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797516180;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h9VyXTzpZc/PEyZIQWMT2uXnefevClYes6KpUPyIy2k=;
	b=9tv6uHv2YPhS3oC/FSPrsnFxwEZA4EPOUXsI9DUHQg/0bb0GXNhYFM1pOR93wTSoeHopGF
	8WiMrSfZY3+j64DA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7B03413408;
	Thu, 17 Dec 2026 14:03:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Lx0wGZTrI2s4AQAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 14:03:00 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 1CD7F190949; Thu, 17 Dec 2026 15:03:00 +0100 (CET)
Date: Thu, 17 Dec 2026 15:03:00 +0100
From: Jan Kara <jack@suse.cz>
To: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH v2 2/8] ext4: drop KUnit checks tied to how inline data
 conversion fails
Message-ID: <vn3zwwth3uzw2lskgakntvkbpmhty7qx2ofwudrywsyx52bh6f@col4oekicxug>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-3-petr.vanek@e2b.dev>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214130526.1892040-3-petr.vanek@e2b.dev>
X-Rspamd-Queue-Id: 931F11F44E
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[12];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.cz:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -11.51

On Mon 14-12-26 14:05:20, Petr Vaněk wrote:
> Two KUnit tests check details of how inline data is converted that the
> next patches change:
> 
>  - test_convert_inline_data_and_rollback() checks that a regular file's
>    inline data is written into the block device's buffer for the new
>    block, and that failures to get or dirty that buffer restore the
>    inline data.  Regular files will be converted through the page
>    cache, where there is no such buffer.
>  - test_write_triggers_inline_to_extent_conversion() checks that the
>    inline data is gone after ext4_convert_inline_data_to_extent() fails
>    with -ENOSPC.  It will be restored instead.
> 
> Drop those checks, and keep the ones that hold either way: the
> conversion clears the inline data and sets the extents flag, errors are
> propagated, no orphan is left behind, and an ext4_map_blocks() failure
> in ext4_convert_inline_data() restores the inline data.
> 
> Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>

Fine by me. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inline-test.c | 41 +++--------------------------------------
>  1 file changed, 3 insertions(+), 38 deletions(-)
> 
> diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
> index b3d7c51ad216..6566617f5ef7 100644
> --- a/fs/ext4/inline-test.c
> +++ b/fs/ext4/inline-test.c
> @@ -1149,7 +1149,6 @@ static void test_convert_inline_data_and_rollback(struct kunit *test)
>  	ret = ext4_convert_inline_data(inode);
>  	KUNIT_EXPECT_EQ(test, ret, 0);
>  	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
> -	KUNIT_EXPECT_MEMEQ(test, ctx->data_block_buf, buf, sizeof(buf));
>  
>  	/*
>  	 * 3. Error rollback when ext4_map_blocks fails (-ENOSPC):
> @@ -1171,46 +1170,13 @@ static void test_convert_inline_data_and_rollback(struct kunit *test)
>  	ctx->map_blocks_ret = 1;
>  
>  	/*
> -	 * 4. Error rollback when ext4_map_blocks returns unmapped block -> -EIO
> +	 * 4. Successful conversion via ext4_convert_inline_data():
> +	 * destroys inline data, initializes extent tree.
>  	 */
> -	ctx->map_flags = 0;
> -	ret = ext4_convert_inline_data(inode);
> -	KUNIT_EXPECT_EQ(test, ret, -EIO);
> -	KUNIT_EXPECT_TRUE(test, ext4_has_inline_data(inode));
> -	ctx->map_flags = EXT4_MAP_MAPPED;
> -
> -	/*
> -	 * 5. Error rollback when ext4_inline_getblk returns NULL -> -ENOMEM
> -	 */
> -	ctx->getblk_fail = true;
> -	ret = ext4_convert_inline_data(inode);
> -	KUNIT_EXPECT_EQ(test, ret, -ENOMEM);
> -	KUNIT_EXPECT_TRUE(test, ext4_has_inline_data(inode));
> -	ctx->getblk_fail = false;
> -
> -	/*
> -	 * 6. Error rollback when ext4_handle_dirty_metadata fails on data_bh
> -	 */
> -	ctx->dirty_metadata_err = -EIO;
> -	ctx->dirty_metadata_fail_on_call = 1;
> -	ctx->dirty_metadata_calls = 0;
> -	ret = ext4_convert_inline_data(inode);
> -	KUNIT_EXPECT_EQ(test, ret, -EIO);
> -	KUNIT_EXPECT_TRUE(test, ext4_has_inline_data(inode));
> -	ctx->dirty_metadata_err = 0;
> -	ctx->dirty_metadata_fail_on_call = 0;
> -
> -	/*
> -	 * 7. Successful conversion via ext4_convert_inline_data():
> -	 * copies 80 bytes into data_bh, destroys inline data, initializes
> -	 * extent tree.
> -	 */
> -	memset(ctx->data_block_buf, 0, sizeof(ctx->data_block_buf));
>  	ret = ext4_convert_inline_data(inode);
>  	KUNIT_EXPECT_EQ(test, ret, 0);
>  	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
>  	KUNIT_EXPECT_TRUE(test, ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
> -	KUNIT_EXPECT_MEMEQ(test, ctx->data_block_buf, buf, sizeof(buf));
>  }
>  
>  static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
> @@ -1284,7 +1250,7 @@ static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
>  	/*
>  	 * 3. Error paths in ext4_convert_inline_data_to_extent when
>  	 * ext4_get_block fails during ext4_block_write_begin (-EIO and -ENOSPC):
> -	 * cleans up orphan and propagates error.
> +	 * propagates the error and leaves no orphan.
>  	 */
>  	reset_inode_state(ctx, S_IFREG | 0644);
>  	ret = create_inline_file(inode, buf, sizeof(buf));
> @@ -1311,7 +1277,6 @@ static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
>  					    &folio);
>  	inode_unlock(inode);
>  	KUNIT_EXPECT_EQ(test, ret, -ENOSPC);
> -	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
>  	KUNIT_EXPECT_TRUE(test, list_empty(&ctx->ei.i_orphan));
>  	ctx->map_blocks_ret = 1;
>  
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
