Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119830;
	b=2/jAgV11UuY2c/DY8kFN0DycMJT8rt7CI5FzNaPwxymeD3vjvkUxoF21QOGcihxWLJT0
	 6jm9ehixarDafH5JJTEE6e9D9jG1E/4zRK+U9QaHT9SGBkwEvt6qzmmLdMJ412tJcTpkS
	 zyP2i6HcM2rIHncODISBByhAS285v+J3rzw5kC6si0OVgHvcbxPOwU5Z9COC5D52UlVIC
	 l0hQ04Jl/RpJtVceRWPnYTHYHbdt4XNFrcuKfzdyA2BELQkq/Ewi2yovD91/8TIyAUkPG
	 Q8AKhSA+FRDclRAbQAluRc38Z1MnVMfFZ4MqoNTfclyc8CQilSdOodcLVY47TonBt/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119830;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=AVI8ZAF1zehaxng1KUNsuyOi3SaF3sgNHHOqXTxvXYw=;
	b=Kr26iO4HAtFmmdDdLqAi76h7ksCJttYPw5RkJJE9d7Haud9kFHKddVn6hwp+oPAtkv2c
	 PWE8leuszk1Y/WQk2ZKK7SXNiV8eyIs0QcQC9zVGCQE/0ptFImOpNtxxlpO1QxwvhHK8U
	 BIFBiJ/dISF77nPjyNQZzPNkJPEwcclRA6mczQr38cH+UmnSgizrmhQvvQZB09VBV/rV8
	 VobCeiXfCPRlyBlTMrOFCrZaHrZ6DgTmSXYVpJhp+54kHU7tXB4QFnd16T+GpQ57mtYGL
	 RAgF/How5OsK0J2v69iQmNxXtTWkgdpetr+5r9hKtE32qEkKWf74cTYfWaCMTNoJxyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kxxgeQ9X;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dYiDBoV0;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kxxgeQ9X;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dYiDBoV0;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC66606A31A
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 10:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kxxgeQ9X;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dYiDBoV0;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kxxgeQ9X;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dYiDBoV0
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AEA831F38C;
	Tue,  1 Dec 2026 10:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796119827; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AVI8ZAF1zehaxng1KUNsuyOi3SaF3sgNHHOqXTxvXYw=;
	b=kxxgeQ9XpdZILeBZnDQHn1Dr9nAAmV8hsS3SddsTfJ7ac8G/8LdZa9fBwRbRjd/zJGLBGT
	CGpmzbu9Gnh/Lzijte+ncVtln5HX5ZKoGdl0IHN3/pXuJ7ZcFi17rq6Z4Y3NaunTSZqxFf
	rRxMGb6mrUd7xRhIf/serF3/eR/+Ar4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796119827;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AVI8ZAF1zehaxng1KUNsuyOi3SaF3sgNHHOqXTxvXYw=;
	b=dYiDBoV0wQyi0fE3c/A2dSVIRzRs+BMGnEbIqIMfZXgxu5Cro3iJ9iP2//WNwVlKfd/9bn
	wL2mIVOovFY8iEAw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=kxxgeQ9X;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=dYiDBoV0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796119827; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AVI8ZAF1zehaxng1KUNsuyOi3SaF3sgNHHOqXTxvXYw=;
	b=kxxgeQ9XpdZILeBZnDQHn1Dr9nAAmV8hsS3SddsTfJ7ac8G/8LdZa9fBwRbRjd/zJGLBGT
	CGpmzbu9Gnh/Lzijte+ncVtln5HX5ZKoGdl0IHN3/pXuJ7ZcFi17rq6Z4Y3NaunTSZqxFf
	rRxMGb6mrUd7xRhIf/serF3/eR/+Ar4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796119827;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AVI8ZAF1zehaxng1KUNsuyOi3SaF3sgNHHOqXTxvXYw=;
	b=dYiDBoV0wQyi0fE3c/A2dSVIRzRs+BMGnEbIqIMfZXgxu5Cro3iJ9iP2//WNwVlKfd/9bn
	wL2mIVOovFY8iEAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8384A134E9;
	Tue,  1 Dec 2026 10:10:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id XrOtFhOdDmtzPAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 10:10:27 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 0E75A514A5; Tue, 01 Dec 2026 11:10:23 +0100 (CET)
Date: Tue, 1 Dec 2026 11:10:23 +0100
From: Jan Kara <jack@suse.cz>
To: Arnd Bergmann <arnd@kernel.org>
Cc: Theodore Ts'o <tytso@mit.edu>, Arnd Bergmann <arnd@arndb.de>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: kunit: reduce stack usage
Message-ID: <r6hkawbquf6acxrmrhzhlgsw3xao4s2tpjex3tnxjmvtv2lj4r@rmxclkx4a6qo>
References: <20261201091507.876226-1-arnd@kernel.org>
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
In-Reply-To: <20261201091507.876226-1-arnd@kernel.org>
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[mit.edu,arndb.de,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.cz:+];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: AEA831F38C

On Tue 01-12-26 10:14:25, Arnd Bergmann wrote:
> From: Arnd Bergmann <arnd@arndb.de>
> 
> The new kunit tests trip my build bot testing with a slighly reduced
> stack frame warning size, as there are some very large structures
> on the stack:
> 
> arm-soc/fs/ext4/namei-test.c: In function 'test_namei_inline_dir_lifecycle':
> arm-soc/fs/ext4/namei-test.c:1870:1: error: the frame size of 1616 bytes is larger than 1536 bytes [-Werror=frame-larger-than=]
>  1870 | }
>       | ^
> fs/ext4/namei-test.c: In function 'test_namei_dx_index_level_growth_and_fallback':
> fs/ext4/namei-test.c:1807:1: error: the frame size of 1616 bytes is larger than 1536 bytes [-Werror=frame-larger-than=]
> 
> Change the largest ones to be dynamically allocated, as they
> are in a lot of the other functions.
> 
> Fixes: b82144c319f9 ("ext4: add KUnit tests for fs/ext4/namei.c")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/namei-test.c | 46 ++++++++++++++++++++++++++------------------
>  1 file changed, 27 insertions(+), 19 deletions(-)
> 
> diff --git a/fs/ext4/namei-test.c b/fs/ext4/namei-test.c
> index f0192135fcf2..07a0e4b73d94 100644
> --- a/fs/ext4/namei-test.c
> +++ b/fs/ext4/namei-test.c
> @@ -1603,18 +1603,23 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
>  	struct inode *root_dir = get_mock_inode(ctx, TEST_ROOT_INO);
>  	struct inode *dir = get_mock_inode(ctx, TEST_DIR_INO);
>  	struct inode *file1 = get_mock_inode(ctx, TEST_FILE1_INO);
> -	struct dentry parent_dentry, child_dentry;
> +	struct dentry *parent_dentry, *child_dentry;
>  	struct buffer_head *bh0, *bh1, *found_bh;
>  	struct dx_root *root;
>  	struct ext4_dir_entry_2 *de = NULL;
>  	unsigned int root_limit;
>  	int i, err;
>  
> +	parent_dentry = kunit_kzalloc(test, sizeof(*parent_dentry), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, parent_dentry);
> +	child_dentry = kunit_kzalloc(test, sizeof(*child_dentry), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, child_dentry);
> +
>  	ctx->es.s_feature_ro_compat |=
>  		cpu_to_le32(EXT4_FEATURE_RO_COMPAT_METADATA_CSUM);
>  
>  	KUNIT_ASSERT_EQ(test, ext4_init_new_dir(NULL, root_dir, dir), 0);
> -	init_mock_dentry(&parent_dentry, NULL, "dir", dir, &ctx->sb);
> +	init_mock_dentry(parent_dentry, NULL, "dir", dir, &ctx->sb);
>  
>  	/* Set up a 1-level HTree where root->entries is completely full */
>  	ext4_set_inode_flag(dir, EXT4_INODE_INDEX);
> @@ -1668,15 +1673,15 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
>  	 * full (count == limit), triggering the add_level branch in
>  	 * ext4_dx_add_entry (indirect_levels: 0 -> 1).
>  	 */
> -	init_mock_dentry(&child_dentry, &parent_dentry, "trigger_split_entry",
> +	init_mock_dentry(child_dentry, parent_dentry, "trigger_split_entry",
>  			 file1, &ctx->sb);
> -	err = ext4_add_entry_test(NULL, &child_dentry, file1);
> +	err = ext4_add_entry_test(NULL, child_dentry, file1);
>  	KUNIT_ASSERT_EQ(test, err, 0);
>  	KUNIT_EXPECT_EQ(test, root->info.indirect_levels, 1);
>  	KUNIT_EXPECT_EQ(test, dx_get_count(root->entries), 1U);
>  
>  	/* Verify the newly inserted entry can be found in the 2-level tree */
> -	found_bh = ext4_find_entry_test(dir, &child_dentry.d_name, &de, NULL);
> +	found_bh = ext4_find_entry_test(dir, &child_dentry->d_name, &de, NULL);
>  	KUNIT_ASSERT_FALSE(test, IS_ERR_OR_NULL(found_bh));
>  	brelse(found_bh);
>  
> @@ -1745,10 +1750,10 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
>  		}
>  		ext4_dx_csum_set_test(dir,
>  				      (struct ext4_dir_entry *)bh0->b_data);
> -		init_mock_dentry(&child_dentry, &parent_dentry,
> +		init_mock_dentry(child_dentry, parent_dentry,
>  				 "max_level_enospc", file1, &ctx->sb);
>  		KUNIT_EXPECT_EQ(test,
> -				ext4_add_entry_test(NULL, &child_dentry, file1),
> +				ext4_add_entry_test(NULL, child_dentry, file1),
>  				-ENOSPC);
>  
>  		/*
> @@ -1760,10 +1765,10 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
>  		dx_set_block(root->entries + 0, 2);
>  		ext4_dx_csum_set_test(dir,
>  				      (struct ext4_dir_entry *)bh0->b_data);
> -		init_mock_dentry(&child_dentry, &parent_dentry,
> +		init_mock_dentry(child_dentry, parent_dentry,
>  				 "interior_node_split", file1, &ctx->sb);
>  		KUNIT_ASSERT_EQ(test,
> -				ext4_add_entry_test(NULL, &child_dentry, file1),
> +				ext4_add_entry_test(NULL, child_dentry, file1),
>  				0);
>  		KUNIT_EXPECT_EQ(test, root->info.indirect_levels, 1);
>  		KUNIT_EXPECT_EQ(test, dx_get_count(root->entries), 2U);
> @@ -1776,19 +1781,19 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
>  	 */
>  	root->info.hash_version = 99;
>  	ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)bh0->b_data);
> -	init_mock_dentry(&child_dentry, &parent_dentry, "after_corrupt",
> +	init_mock_dentry(child_dentry, parent_dentry, "after_corrupt",
>  			 file1, &ctx->sb);
>  	KUNIT_EXPECT_EQ(test,
> -			ext4_add_entry_test(NULL, &child_dentry, file1),
> +			ext4_add_entry_test(NULL, child_dentry, file1),
>  			-EFSCORRUPTED);
>  
>  	/*
>  	 * 2) __ext4_find_entry falls back to linear block scan on
>  	 *    ERR_BAD_DX_DIR and still finds "leaf_00000" in block 1!
>  	 */
> -	init_mock_dentry(&child_dentry, &parent_dentry, "leaf_00000",
> +	init_mock_dentry(child_dentry, parent_dentry, "leaf_00000",
>  			 file1, &ctx->sb);
> -	found_bh = ext4_find_entry_test(dir, &child_dentry.d_name, &de, NULL);
> +	found_bh = ext4_find_entry_test(dir, &child_dentry->d_name, &de, NULL);
>  	KUNIT_ASSERT_FALSE(test, IS_ERR_OR_NULL(found_bh));
>  	KUNIT_EXPECT_EQ(test, le32_to_cpu(de->inode), TEST_FILE1_INO);
>  	brelse(found_bh);
> @@ -1799,10 +1804,10 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
>  	 */
>  	ctx->es.s_feature_ro_compat &=
>  		~cpu_to_le32(EXT4_FEATURE_RO_COMPAT_METADATA_CSUM);
> -	init_mock_dentry(&child_dentry, &parent_dentry, "fallback_new_entry",
> +	init_mock_dentry(child_dentry, parent_dentry, "fallback_new_entry",
>  			 file1, &ctx->sb);
>  	KUNIT_EXPECT_EQ(test,
> -			ext4_add_entry_test(NULL, &child_dentry, file1), 0);
> +			ext4_add_entry_test(NULL, child_dentry, file1), 0);
>  	KUNIT_EXPECT_FALSE(test, ext4_test_inode_flag(dir, EXT4_INODE_INDEX));
>  }
>  
> @@ -1821,10 +1826,13 @@ static void test_namei_inline_dir_lifecycle(struct kunit *test)
>  	struct buffer_head *bh;
>  	struct ext4_dir_entry_2 *de = NULL;
>  	struct dir_private_info *dir_info;
> -	struct file dir_file = {};
> +	struct file *dir_file;
>  	__u32 next_hash = 0;
>  	int inlined = 0;
>  
> +	dir_file = kunit_kzalloc(test, sizeof(*dir_file), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, dir_file);
> +
>  	ctx->es.s_feature_incompat |=
>  		cpu_to_le32(EXT4_FEATURE_INCOMPAT_INLINE_DATA);
>  	ext4_set_inode_state(dir, EXT4_STATE_MAY_INLINE_DATA);
> @@ -1854,10 +1862,10 @@ static void test_namei_inline_dir_lifecycle(struct kunit *test)
>  	/* Load inline directory into rb-tree via ext4_htree_fill_tree */
>  	dir_info = kzalloc_obj(*dir_info);
>  	KUNIT_ASSERT_NOT_NULL(test, dir_info);
> -	dir_file.f_inode = dir;
> -	dir_file.private_data = dir_info;
> +	dir_file->f_inode = dir;
> +	dir_file->private_data = dir_info;
>  	KUNIT_EXPECT_EQ(test,
> -			ext4_htree_fill_tree(&dir_file, 0, 0, &next_hash), 3);
> +			ext4_htree_fill_tree(dir_file, 0, 0, &next_hash), 3);
>  	KUNIT_EXPECT_EQ(test, next_hash, ~0U);
>  	ext4_htree_free_dir_info(dir_info);
>  
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
