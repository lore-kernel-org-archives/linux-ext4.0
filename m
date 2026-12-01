Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129701;
	b=ollfeva/dYD5HdWFI5OE4KgHlL4l0H9x6VTJ60DttFsd/AfCL+2x2aMVWqyez8lOrXH2
	 7FZKfMzY4kDxj5KEyCq4d/+jc1+EauCzugWgPxk9B83/Br2BvhHDCZjPiwInA+RYEu06O
	 j+ieD/O+IsR8uObR3Sp6CAO59kkI3+rx6doAso8thORBFVZFtLeMA1+O8tpDxS0dOjtoT
	 33D85A9VOuHKiZ/U4STryS2lemrwlwBsEhXwHZeHrgL1ZJo2K4cy884skNoYc2Q/Sq02m
	 hHfYonsTUZ5ZufRLnxVFl6J551wLIaHP3DoRYA1iEl3FrVCIAs1vDGLWTS9fhhX4f3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129701;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cv+/0Qqw6J7+e5SQ8nQkrIbIt3M0vV1fFN6bmLBRIsw=;
	b=do9ZTmuum5XZ5YD6+Las5uKLFdut6NkpZHYg2t2Ce2a+ltbPQjy9yrZy5cMB0mYbmj3W
	 xu02SgV9hNZQ3+GccoqknNXd9K3qCFRqM85UDCmnkmEBipGnwwPMgCyj1UZKhfzVJsv8n
	 SZvZu13TOQsnkpJulYUyfXUzJovfWAwsU9dMKl1+GaQGgeydLpPLPpx6lcqwIUUzi0pam
	 OXdXb76lWT4ytHeFU3//sFKztcSnlvQLgOMC8rbtYW+FkfxNBP/wOv4xg5x1Q/teMwCM4
	 IB4cLt42ReBPLbtUQAwk4bqnFmqhC8SZCDDUe14MkkRhLSstkPE+Mmzw5QzkGfe5fQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B62606A320;
	Tue,  1 Dec 2026 12:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B62606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jf17F3hPLz1yXV;
	Tue,  1 Dec 2026 20:54:33 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id E65EE4056B;
	Tue,  1 Dec 2026 20:54:47 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgD3L++Www5r50YjGg--.8390S3;
	Tue, 01 Dec 2026 20:54:47 +0800 (CST)
Message-ID: <7f08a6ab-8909-48a7-b2e2-b7455d23f49f@huaweicloud.com>
Date: Tue, 1 Dec 2026 20:54:46 +0800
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
Subject: Re: [PATCH v2 03/13] ext4: preserve convert pending extents when
 adding unwrit extents to es cache
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-3-4106968e4d15@linux.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261127-ext4-endio-zero-bug-v2-3-4106968e4d15@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgD3L++Www5r50YjGg--.8390S3
X-Coremail-Antispam: 1UD129KBjvJXoW3JrykKr45CF45Zw1DAr4ktFb_yoW3ZF47pa
	yUZr15Cry3X340g3yxt3WUur1Sq3W8tFW7ArZakw1SgFW5XFySgF18CFWjvFyFqrWxWan0
	qF48Kw1UCay2gFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUyvb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxG
	rwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
	vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IY
	x2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26c
	xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAF
	wI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU1veHDUUUUU==
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

Hi Ojaswin,

Thank you for this series!

On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> ext4_es_insert_extent() interfaces overwrites the old range with the new
> extent type. This can cause a CONVERT_PENDING extent type to be lost when
> it is overwritten with unwritten extent.
> 
> This is undesirable because paths like falloc will call
> ext4_es_insert_extent() which removes all extents in the range and then
> adds the new unwritten es extent.


I don't understand here. I can't imagine how this happens. A normal
fallocate() can only insert an unwritten extent entry when it reaches
ext4_map_create_blocks(), but since I already added an early-return
path for unwritten extents in ext4_map_blocks() in 7f373083b45757, the
scenario you described should not reach ext4_map_create_blocks()
anymore. Am I missing something?

Thanks,
Yi.

> To ensure this doesn't end up removing
> pending CONV_PENDING extents, we add logic in __es_remove_extent() to check
> if we are crossing any CONV_PENDING extent, in which case we don't cache
> the new unwrit extent.
> 
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> ---
>  fs/ext4/extents_status.c | 67 ++++++++++++++++++++++++++++++++++++++++--------
>  1 file changed, 57 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
> index 28528f19be1d..75dd065106e4 100644
> --- a/fs/ext4/extents_status.c
> +++ b/fs/ext4/extents_status.c
> @@ -181,7 +181,8 @@ static int __es_insert_extent(struct inode *inode, struct extent_status *newes,
>  static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
>  			      ext4_lblk_t end, unsigned int status,
>  			      int *reserved, struct extent_status *res,
> -			      struct extent_status *prealloc);
> +			      struct extent_status *prealloc,
> +			      bool *preserve_conv_pending);
>  static int es_reclaim_extents(struct ext4_inode_info *ei, int *nr_to_scan);
>  static int __es_shrink(struct ext4_sb_info *sbi, int nr_to_scan,
>  		       int *nr_scanned);
> @@ -924,6 +925,7 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
>  	struct extent_status *es2 = NULL;
>  	struct pending_reservation *pr = NULL;
>  	bool revise_pending = false;
> +	bool preserve_conv_pending;
>  
>  	if (EXT4_SB(inode->i_sb)->s_mount_state & EXT4_FC_REPLAY)
>  		return;
> @@ -946,7 +948,8 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
>  	revise_pending = sbi->s_cluster_ratio > 1 &&
>  			 test_opt(inode->i_sb, DELALLOC) &&
>  			 (status & (EXTENT_STATUS_WRITTEN |
> -				    EXTENT_STATUS_UNWRITTEN));
> +				    EXTENT_STATUS_UNWRITTEN |
> +				    EXTENT_STATUS_CONVERT_PENDING));
>  retry:
>  	if (err1 && !es1)
>  		es1 = __es_alloc_extent(true);
> @@ -956,7 +959,10 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
>  		pr = __alloc_pending(true);
>  	write_lock(&EXT4_I(inode)->i_es_lock);
>  
> -	err1 = __es_remove_extent(inode, lblk, end, 0, &resv_used, NULL, es1);
> +	preserve_conv_pending  = status & EXTENT_STATUS_UNWRITTEN;
> +
> +	err1 = __es_remove_extent(inode, lblk, end, 0, &resv_used, NULL, es1,
> +				  &preserve_conv_pending);
>  	if (err1 != 0)
>  		goto error;
>  	/* Free preallocated extent if it didn't get used. */
> @@ -966,6 +972,15 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
>  		es1 = NULL;
>  	}
>  
> +	/*
> +	 * For now, to keep things simple we don't insert an unwritten extent if
> +	 * there are conver pending extents already in the range. Hopefully they
> +	 * will be cached once we finish the endio conversoin, however this can
> +	 * be implemented later if performance issues are noticed.
> +	 */
> +	if (preserve_conv_pending)
> +		goto skip_insert;
> +
>  	err2 = __es_insert_extent(inode, &newes, es2);
>  	if (err2 == -ENOMEM && !ext4_es_must_keep(&newes))
>  		err2 = 0;
> @@ -978,6 +993,7 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
>  		es2 = NULL;
>  	}
>  
> +skip_insert:
>  	if (revise_pending) {
>  		err3 = __revise_pending(inode, lblk, len, &pr);
>  		if (err3 < 0)
> @@ -1063,7 +1079,7 @@ void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
>  		}
>  		/* Check and remove all extents in range. */
>  		err = __es_remove_extent(inode, lblk, end, status, NULL,
> -					 &chkes, NULL);
> +					 &chkes, NULL, NULL);
>  		if (err) {
>  			if (err == -EINVAL)
>  				conflict = true;
> @@ -1502,7 +1518,8 @@ static unsigned int get_rsvd(struct inode *inode, ext4_lblk_t end,
>  static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
>  			      ext4_lblk_t end, unsigned int status,
>  			      int *reserved, struct extent_status *res,
> -			      struct extent_status *prealloc)
> +			      struct extent_status *prealloc,
> +			      bool *preserve_conv_pending)
>  {
>  	struct ext4_es_tree *tree = &EXT4_I(inode)->i_es_tree;
>  	struct rb_node *node;
> @@ -1513,6 +1530,16 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
>  	int err;
>  	bool count_reserved = true;
>  	struct rsvd_count rc;
> +	bool has_conv_pending = false;
> +	bool preserve_es = preserve_conv_pending && *preserve_conv_pending;
> +
> +
> +	/*
> +	 * Reset it, we will set it again based on if the range had a convert
> +	 * pending entry
> +	 */
> +	if (preserve_es)
> +		*preserve_conv_pending = false;
>  
>  	if (reserved == NULL || !test_opt(inode->i_sb, DELALLOC))
>  		count_reserved = false;
> @@ -1540,6 +1567,12 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
>  
>  	len1 = lblk > es->es_lblk ? lblk - es->es_lblk : 0;
>  	len2 = ext4_es_end(es) > end ? ext4_es_end(es) - end : 0;
> +
> +	if (ext4_es_is_convert_pending(es) && preserve_es) {
> +		has_conv_pending = true;
> +		goto next;
> +	}
> +
>  	if (len1 > 0)
>  		es->es_len = len1;
>  	if (len2 > 0) {
> @@ -1583,6 +1616,7 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
>  		if (count_reserved)
>  			count_rsvd(inode, lblk, orig_es.es_len - len1,
>  				   &orig_es, &rc);
> +next:
>  		node = rb_next(&es->rb_node);
>  		if (node)
>  			es = rb_entry(node, struct extent_status, rb_node);
> @@ -1597,8 +1631,14 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
>  		if (count_reserved)
>  			count_rsvd(inode, es->es_lblk, es->es_len, es, &rc);
>  		node = rb_next(&es->rb_node);
> -		rb_erase(&es->rb_node, &tree->root);
> -		ext4_es_free_extent(inode, es);
> +
> +		if (ext4_es_is_convert_pending(es) && preserve_es) {
> +			has_conv_pending = true;
> +		} else {
> +			rb_erase(&es->rb_node, &tree->root);
> +			ext4_es_free_extent(inode, es);
> +		}
> +
>  		if (!node) {
>  			es = NULL;
>  			break;
> @@ -1613,19 +1653,26 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
>  		if (err)
>  			return err;
>  
> +		if (ext4_es_is_convert_pending(es) && preserve_es) {
> +			has_conv_pending = true;
> +			goto out;
> +		}
> +
>  		len1 = ext4_es_end(es) - end;
>  		if (count_reserved)
>  			count_rsvd(inode, es->es_lblk, orig_len - len1,
>  				   es, &rc);
>  		es->es_lblk = end + 1;
>  		es->es_len = len1;
> -		if (ext4_es_is_written(es) || ext4_es_is_unwritten(es)) {
> +		if (ext4_es_is_mapped(es)) {
>  			block = es->es_pblk + orig_len - len1;
>  			ext4_es_store_pblock(es, block);
>  		}
>  	}
>  
>  out:
> +	if (preserve_conv_pending && has_conv_pending)
> +		*preserve_conv_pending = true;
>  	if (count_reserved)
>  		*reserved = get_rsvd(inode, end, es, &rc);
>  	return 0;
> @@ -1670,7 +1717,7 @@ void ext4_es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
>  	 * is reclaimed.
>  	 */
>  	write_lock(&EXT4_I(inode)->i_es_lock);
> -	err = __es_remove_extent(inode, lblk, end, 0, &reserved, NULL, es);
> +	err = __es_remove_extent(inode, lblk, end, 0, &reserved, NULL, es, NULL);
>  	if (err)
>  		goto error;
>  	/* Free preallocated extent if it didn't get used. */
> @@ -2288,7 +2335,7 @@ void ext4_es_insert_delayed_extent(struct inode *inode, ext4_lblk_t lblk,
>  	}
>  	write_lock(&EXT4_I(inode)->i_es_lock);
>  
> -	err1 = __es_remove_extent(inode, lblk, end, 0, NULL, NULL, es1);
> +	err1 = __es_remove_extent(inode, lblk, end, 0, NULL, NULL, es1, NULL);
>  	if (err1 != 0)
>  		goto error;
>  	/* Free preallocated extent if it didn't get used. */
> 

