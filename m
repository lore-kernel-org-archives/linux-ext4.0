Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269044;
	b=XhVKWNGbpQFV0vpuCAASTFUKoyptRnQn48lj1BEa181NlTFfnR6rE0rUtOcwluqnCXIZ
	 9ysiePjOV0jiZtRxRBzUdXCDaFDjMpJ++48j3O8PLp5PKaSanMq6A+uL0Eta9uGeE8anm
	 Th50gF6rI1iJc1r+vDnVIl/JryNpw/PoxvjHHL0cF6gbrR123nU3RMGTX3SoyAC41BPaE
	 VVy1WPm/a1kloFQtx4A+VtpcssGqzHI59E2vT8imJxXjW5OXQHadeiFG1TsQP/YezXNLO
	 0GckOCsSnPGgWCqJ6Bu1sfAHs5ZXBVGan2MRbZ6KmgZZCNBF1NDmKS8SpAAo8AzXchA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269044;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/GeqXvt7iS/71H1uzbcFhjf9TgEY4sUr6328Z/xBOwM=;
	b=OAt9d1L/iAMhw9JZaB6x276vVIj+WtkXGnikMCGoLg7cxPTpd1TQKi5XePuXgmSuUBoD
	 eDAz+LT2cnM/s2WuKX6Om6vNQwbQnx00a4Kjfl8PKBwWYNSGP5732n62pVPB9D8+E+Nrf
	 rIXTaRHvo60mu6EOynDiccE61d9cnM76wAhnwohYusLg03byyQaqFqFwB2GFhe5toynGe
	 1hn19H05bQz84yf878CNPzEK5RuTDK7EKNMi1VMY128Plbi6kQXniFggsu/ULGUj6zbr1
	 iHNZh8XrS415r9Bp0AnRQ0zjcPWCoypNnL6+qD9iVdc3Db8HD3tYhf95R/iAE+nSJnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926F2606A322;
	Thu,  3 Dec 2026 03:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926F2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jg0g24pQXz1rqv7;
	Thu,  3 Dec 2026 11:37:02 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id B17CF40561;
	Thu,  3 Dec 2026 11:37:19 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgAnZPPu4xBrgHn5Gg--.49857S3;
	Thu, 03 Dec 2026 11:37:19 +0800 (CST)
Message-ID: <6bf4e431-c240-4842-ad63-2fcf4689cf8c@huaweicloud.com>
Date: Thu, 3 Dec 2026 11:37:17 +0800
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
Subject: Re: [PATCH v2 06/13] ext4: add tracking for unwritten to-be-converted
 ranges in dio write path
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-6-4106968e4d15@linux.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261127-ext4-endio-zero-bug-v2-6-4106968e4d15@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgAnZPPu4xBrgHn5Gg--.49857S3
X-Coremail-Antispam: 1UD129KBjvJXoWxtF1xtF48AF1kAF15Cw1UAwb_yoW7Wr1fpa
	yDAF1rCr45X397uw4fC3WUXr95K3WrGFWUZr93W34rCFWYqryxtF1FyFya9F1SgrW8Xw4j
	qF4YkryUCa1qvrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
> Make sure dio write paths pass the EXT4_GET_BLOCKS_CONVERT_PENDING flag to
> track unwritten ranges that are about to be converted. This enables
> tracking such ranges in extent status. This avoid data corruption by
> allowing endio extent zeroout code to avoid zeroing over such ranges.
> 
> Error note:
> 
> Ideally, on an IO error we should clear the CONVERT_PENDING bits since they
> will not be converted, however, this is not straigh forward in dio. This is
> because nothing stops parallel overlapping dios to mark the same range as
> CONVERT_PENDING. If one of those fails, clearing CONVERT_PENDING would be
> wrong because the other dio is still depending on it.
> 
> For simplicitly, we just don't clear it at all on dio errors because:
> 
> 1. Clearing unconditionally exposes the range for zeroout corruption that
> CONVERT_PENDING was designed to solve. Not clearning it is much more
> forgiving because it just disables zeroout fallback on such ranges.
> 
> 2. One sideeffect is that we would end up leaving these stale unreclaimable
> CONVERT_PENDING es entries but this would be rare and hopefully future IOs
> would consume the stale CONVERT_PENDING ranges if this happens.
> 
> 3. Solving it would require much more intrusive changes to refcount track
> each CONVERT_PENDING extent status.


Agreed, this is indeed tricky. Maybe we need to find a steady state to
clean up these stale pending extents.


> 
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> ---
>  fs/ext4/ext4.h  |  2 ++
>  fs/ext4/inode.c | 39 +++++++++++++++++++++++++++++++++++++--
>  2 files changed, 39 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index 8cce99d68978..72de06efb4b2 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h
> @@ -4221,6 +4221,8 @@ extern int ext4_map_blocks(handle_t *handle, struct inode *inode,
>  			   struct ext4_map_blocks *map, int flags);
>  extern int ext4_map_query_blocks(handle_t *handle, struct inode *inode,
>  				  struct ext4_map_blocks *map, int flags);
> +extern void ext4_clear_convert_pending(struct inode *inode, ext4_lblk_t lblk,
> +				       ext4_lblk_t len);
>  extern int ext4_map_create_blocks(handle_t *handle, struct inode *inode,
>  				  struct ext4_map_blocks *map, int flags);
>  extern int ext4_ext_calc_credits_for_single_extent(struct inode *inode,
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 3e4c0e1396ab..4aafd0aaea69 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -783,6 +783,37 @@ static bool ext4_map_mark_convert_pending(struct inode *inode,
>  	return ok;
>  }
>  
> +/*
> + * Drop the convert pending extents in the given range from the extent status
> + * tree. Convert pending is set when we map an unwritten extent which is
> + * expected to be converted to written for endio soon. If the IO fails, nobody
> + * will do that, so just drop the cache.
> + */
> +void ext4_clear_convert_pending(struct inode *inode, ext4_lblk_t lblk,
> +				ext4_lblk_t len)
> +{
> +	ext4_lblk_t end = lblk + len - 1;
> +	struct extent_status es;
> +
> +	if (!len)
> +		return;
> +
> +	while (lblk <= end) {
> +		ext4_lblk_t start, stop;
> +
> +		ext4_es_find_extent_range(inode, ext4_es_is_convert_pending,
> +					  lblk, end, &es);
> +		if (!es.es_len || es.es_lblk > end)
> +			break;
> +		start = max(lblk, es.es_lblk);
> +		stop = min(end, es.es_lblk + es.es_len - 1);
> +		ext4_es_remove_extent(inode, start, stop - start + 1);
> +		if (stop == end)
> +			break;
> +		lblk = stop + 1;
> +	}
> +}
> +

This helper is only used in the error paths in patches 7 and 8, and I'd
prefer to just remove the extents. Although the extents within this
writeback range may be concurrently marked as U or W due to concurrent
fallocate, in theory they should not be in delalloc state, so removing
them directly should not cause problems. Therefore, I think we may not
need to be this precise. After all, this is just cleanup on an error
path, so being a bit coarse should be acceptable, which would make the
code simpler. What do you think?

Thanks,
Yi.

>  /*
>   * The ext4_map_blocks() function tries to look up the requested blocks,
>   * and returns if the blocks are already mapped.
> @@ -4012,7 +4043,8 @@ static int ext4_iomap_alloc(struct inode *inode, struct ext4_map_blocks *map,
>  	else if (EXT4_LBLK_TO_B(inode, map->m_lblk) >= i_size_read(inode))
>  		m_flags = EXT4_GET_BLOCKS_CREATE;
>  	else if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
> -		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT;
> +		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT |
> +			  EXT4_GET_BLOCKS_CONVERT_PENDING;
>  
>  	if (flags & IOMAP_ATOMIC)
>  		ret = ext4_map_blocks_atomic_write(handle, inode, map, m_flags,
> @@ -4082,7 +4114,10 @@ int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
>  		 * especially in multi-threaded overwrite requests.
>  		 */
>  		if (offset + length <= i_size_read(inode)) {
> -			ret = ext4_map_blocks(NULL, inode, &map, 0);
> +			ret = ext4_map_blocks(NULL, inode, &map,
> +					      (flags & IOMAP_DAX) ?
> +					      0 :
> +					      EXT4_GET_BLOCKS_CONVERT_PENDING);
>  			/*
>  			 * For DAX we convert extents to initialized ones before
>  			 * copying the data, otherwise we do it after I/O so
> 

