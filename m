Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626591;
	b=B14X9HD8zyNK7IPVVFNVPTGAFzZ3Q+HSSV5O59NNMXtxmY5ik0Xf41ni591tuwglJ0Bj
	 COBMQy80M6wOJRHk7QMCB98RqCOa14PTLC2efeByfWB09uE49OgDoXQ13E6CBhB7Obv9i
	 4ega3fgBVsdZkG7UB6YGzOrhGzigAb0FhpwNMTqJGy/Eu39wG8gbDN8nxqyedtbbGCnNP
	 yXi6lihb765u/L1RN52+2OzpxBSfV8MXRlZAifeXWUSVbjwkJQfrvVq+2plScy5+jWkc4
	 fYp45GHl/BooSf4UZNVv9MX5FpQvgAY1qdBZ7orPQ0hoMouXSjn4ZZyCO3ezKrcXACw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626591;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eapyEz24vfmcvxgIxT0L99+AV8gVbfP8gdyeuOkO/SY=;
	b=u2ZOVMCo4XrZrbCHiwIwz0yW6myI8xH5Pqa5IumKUaZh0dxLQ16AMKWIbq1Gss9a0ckA
	 p8EKkmt55+hvPZrNPdlFJB1LNhUuvGlCTIuWi0xsJu+NX1UMg4Xzd0l0Dg/EycXIXpr3k
	 kOMySelUu0AztktYvf9j0h7WxDw2tCAxOUXHvgMUH2yJLbbIvimZaeaZS8H8JExcuSAwY
	 MOXRs1VKlKoB3J48xjIeCsIRVxTiVLLO6nCS4Tb+9Xz6Izp/N1ngebTE+yirCb/eUGMsY
	 szt29/OBn54rXljYCYsdOZP0GEogfBOE8iL9mcD2joYAaiuACvQiUgyco+fbHteu/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62C6606A31F;
	Mon,  7 Dec 2026 06:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jjXtn037nz1rqf3;
	Mon,  7 Dec 2026 14:56:01 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 833B440561;
	Mon,  7 Dec 2026 14:56:25 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpWXWBZro0R8AA--.20928S3;
	Mon, 07 Dec 2026 14:56:25 +0800 (CST)
Message-ID: <28738cbc-fed9-4637-88aa-64ec9467ef7c@huaweicloud.com>
Date: Mon, 7 Dec 2026 14:56:23 +0800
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
Subject: Re: [PATCH v2 09/13] ext4: don't zeroout if conv pending ranges are
 present
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-9-4106968e4d15@linux.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261127-ext4-endio-zero-bug-v2-9-4106968e4d15@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgDnzpWXWBZro0R8AA--.20928S3
X-Coremail-Antispam: 1UD129KBjvJXoWxAryUCFW5tFy7CF18uw4DArb_yoWrXF1xpa
	sIkr1rGr48t34IgrWfJF1DXr1Y93Z3GFWxWry3Kw13XFy5WrySgr1rtFW0vFWjgrs7ZF1Y
	qF4Yq34Ykwnxua7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxAIw28IcxkI7VAK
	I48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7
	xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xII
	jxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw2
	0EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x02
	67AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUwxhLUUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> Currently, if ext4 is unable to perform a split due an error in endio, we
> have a zeroout fallback which zeroes the neighboring ranges if they are
> unwritten and converts the whole extent to written without splitting.
> This is helpful to offset any transient endio errors, preventing data loss.
> 
> However, there exists a race which was causing us to zeroout valid data.
> This was as follows:
> 
> 1. Make an FS with no reserved to root reserved blocks and fill it
>    completely.
> 2. Delete a file so that ext4_sb_info thinks there is free space but
>    mballoc doesn't have any (until txn is committed).
> 3. Now when endio kicks in it eventually reaches:
> 
> ext4_handle_unwritten_extents
>   ext4_split_convert_extents
>     ext4_split_extent
>       ext4_split_extent_at
>         ext4_ext_insert_extent
>           ext4_new_meta_blocks  // extent tree split/grow needs a block
>             ext4_mb_new_blocks
>               ext4_claim_free_clusters  // thinks we have free space but
> 	                                   mballoc has none until txn
> 					   commit frees it
>               ext4_mb_regular_allocator
>                 // return -ENOSPC
>     // ext4_split_extent fallsback to zeroout
>     ext4_split_extent_zeroout
>       // We try to zeroout surrounding unwritten ranges. This code has a
>       bug where we zero an unwritten extent which could have valid data on
>       disk whose endio has not yet converted it
> 
> The main issue is that zeroout assumes any unwritten extent is valid to
> zeroout but it could actually be a soon-to-be-converted extent holding
> valid data. Patches leading up to this patch have added a new extent status
> cache entry that can indicate such soon to be converted extents.
> 
> This patch modfies the zeroout path to query these extents before taking
> the decision to zeroout or not, hence allowing us to prevent the data
> corruption.

Hi Ojaswin,

This patch looks good, but it seems ext4_ext_convert_to_initialized()
also needs similar handling, since it may likewise zero the data range
that is in flight.

Thanks,
Yi.

> 
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> ---
>  fs/ext4/extents.c | 28 ++++++++++++++++++++++++----
>  1 file changed, 24 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 48c36322bbc8..b816e9edb041 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3342,6 +3342,7 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  	uint64_t lblk, pblk, len;
>  	int is_unwrit;
>  	int err = 0;
> +	loff_t map_end, ex_end;
>  
>  	depth = ext_depth(inode);
>  	ex = path[depth].p_ext;
> @@ -3349,16 +3350,35 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  	ee_len = ext4_ext_get_actual_len(ex);
>  	is_unwrit = ext4_ext_is_unwritten(ex);
>  
> +	map_end = (loff_t) map->m_lblk + map->m_len;
> +	ex_end = (loff_t) ee_block + ee_len;
> +
> +	/*
> +	 * zeroout is only possible if we don't have range in the extent that is
> +	 * pending conversion (ie IO is complete and endio conversion is
> +	 * remaining) This is so that we don't accidentally zeroout a valid data
> +	 * range we have not yet converted.
> +	 */
> +	/* Check left side */
> +	lblk = ee_block;
> +	len = map->m_lblk > ee_block ? map->m_lblk - ee_block : 0;
> +	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
> +					  lblk, lblk + len - 1))
> +		return -EINVAL;
> +
> +	/* Check right side */
> +	lblk = map_end;
> +	len = ex_end > map_end ? ex_end - map_end : 0;
> +	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
> +					  lblk, lblk + len - 1))
> +		return -EINVAL;
> +
>  	if (flags & EXT4_GET_BLOCKS_CONVERT) {
>  		/*
>  		 * EXT4_GET_BLOCKS_CONVERT: Caller wants the range specified by
>  		 * map to be initialized. Zeroout everything except the map
>  		 * range.
>  		 */
> -
> -		loff_t map_end = (loff_t) map->m_lblk + map->m_len;
> -		loff_t ex_end = (loff_t) ee_block + ee_len;
> -
>  		if (!is_unwrit)
>  			/* Shouldn't happen. Just exit */
>  			return -EINVAL;
> 

