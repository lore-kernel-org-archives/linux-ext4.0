Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218357;
	b=0d1ggIni74n0fkiUNjJQh9hYwQq0qnBOLiaBnBfkcesZgu/70lIm4bKOZc6q3sHpprI4
	 tdt7i7MFZyCXS8ByrKFIdy6UH507PE5ZN7wRezfLTrxlSa7Kd/G+h1AkQdhjm1Qloz0wH
	 4IZuNjInR62ip9Ft5Xgv9sKrzQJCojXottm8GNTKWemxKE2H2yA5xzid1pFOS1pGa5xYN
	 vkJ8gllbrsy3iuMAiYy8NyCs+jSSdGSl1lcr+E5/bEMb0g7LFyWQRG8CdxHveSRMoSZUk
	 5ZS8pbzY4MlASfYJaq/BxbqBAYJ20mA0hawHMbWR+FvISwDfUKXXFswn6UXmoYQF9tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218357;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VRcmnXoJU2y/NqDFEKVnzEX4X9YOtiLGPLquP74hS7c=;
	b=2axBx3xMzGhx+yQJuRyH9gDc/WLLOXlp7Y8Q8mpGHdh8/+UX/KVeRtZD1gtnDIfvJ6kH
	 2mYfwk5JQK0yihpZE3+beyjIbsirP9OxFhSM2WaPjM8Uxh1AQe/5hVlkFhk8E/iphtU6P
	 VHN5V6RV03cg3IsW+cj4stHw1wPdiQcFP6uFMPw1I5PKHPaSCNx2aWkyyn+clKRmjHG+V
	 J128xQRtKObaPxWTkMITgr+yg11OetiXDmeVHsLhLX5LH2usnzUtjIpqK/ziFGEj1m4nt
	 SVq77wijHrp/wp57LAkiTIiUScFPQ3xNCDIk0eW/H/h3gCJFYlolygl3jQ0yt2cktGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9A7606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 03:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jnlkj1Xypz1yWH
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 11:18:37 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 664824056E
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 11:19:14 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgC3npUuYB9r4PD+Aw--.25002S3;
	Mon, 14 Dec 2026 11:19:12 +0800 (CST)
Message-ID: <90aa2e7f-ee61-4e87-9944-d436af4c5cee@huaweicloud.com>
Date: Mon, 14 Dec 2026 11:19:10 +0800
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] ext4: punch hole beyond i_size
To: Ding Feng <dingf3ng@gmail.com>, Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Hugh Dickins <hughd@google.com>, linux-ext4@vger.kernel.org
References: <20261213152842.56121-1-dingf3ng@gmail.com>
 <20261213152842.56121-3-dingf3ng@gmail.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261213152842.56121-3-dingf3ng@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgC3npUuYB9r4PD+Aw--.25002S3
X-Coremail-Antispam: 1UD129KBjvJXoWxKr4fJF15Cr4DCrW7XFy7Wrg_yoW3uw48pr
	y3CF1rKr4jgryUuF4ftr1UXr1Fyw4fuw4UWrWDWr4fZr98A3Z2qF1Dtr18ua1jyrs7ur4F
	vayDtrZrWw15AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUymb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vI
	r41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E
	14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07UAwIDUUUUU=
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/13/2026 11:28 PM, Ding Feng wrote:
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

Thank you for the update. Looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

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

