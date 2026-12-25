Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187482;
	b=1ah0lYD7w7sVjBnQSeNxsNnaYggh5XlDBAy1oARpF5TK4HuPI8VQMCPuQivAlvxE7pgt
	 y6Mnwj/82Oq7txlA0D1fopXsKZEiiWunJ9Dv0Z94M8bgs1I6Zo3Aof5i+T9LgBNQMfRtc
	 l4+dxA3GBTNokPrBOXzFqheDmm05Ka3fNJOVZcbKfepPek2zFre4u7zGIYodgoQNl3mY4
	 7r0e+7pPxHHbTYc+iOg+qO/dBz633wUu/LG8NqATiQxsFuZFk6o9xZP7BTFYAgcAEI1IE
	 vhSCSMUrEo+QmcuOoFtt2DmwBA375f2sMxL2bQQFhW3eEs0eg7JxojpVzgpuy6fRziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187482;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GZVEv9B8LarAhxYWivISQkaypW/qPV1flZbB24giGPA=;
	b=oQSk6B519KhQ2Qvi4kL6Pl4IAKWZXxDvgTX0VJH3sbxwhvIeZFBMDjGBaQ9RDS0kFRcq
	 C+42eC/we1uJm8fvl2AFPIsb20zoSddXJkQKyIETw8SE5tfkkNWV51yyyWlHWLJDy/ssa
	 WYzXuE/y+kV5XW/Qe4TkvZNmRgfQ0Hfu5zsFxQsC3DyGoEUYIpv2Go2HErGLgDdwrqouo
	 hbpjKY9lrHP/7h8Fv4M43Gy8yFHQgBQsGTy/Uf/yhc55BinGSZe787Jd9exJbRLg6bLYE
	 hOzmuEXEFouTco3zkTp6Rm9r2+T8Bg9gCNOWTDkQvM2R6KVwrv1Rz9e3mLDh/NxRxzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E6F606A31A;
	Fri, 25 Dec 2026 08:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jwf791R8dz1c1tQ;
	Fri, 25 Dec 2026 16:30:13 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 22B1F4056D;
	Fri, 25 Dec 2026 16:31:12 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnUZjOKS5rVQDKCQ--.50059S3;
	Fri, 25 Dec 2026 16:31:11 +0800 (CST)
Message-ID: <8d3ab4a6-b3ca-46a2-8fb0-c1cd35e0bc90@huaweicloud.com>
Date: Fri, 25 Dec 2026 16:31:10 +0800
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
Subject: Re: [PATCH v3 05/14] ext4: add es helper to convert unwrit to convert
 pending without changing i_es_seq
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-5-4c55cd5fb5ae@linux.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-5-4c55cd5fb5ae@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgBnUZjOKS5rVQDKCQ--.50059S3
X-Coremail-Antispam: 1UD129KBjvJXoWxWr15ZF48tFyDGryrWFWkXrb_yoWrtr48p3
	9Ikr1UGr13X3s29ayxJr4UXrnYga4xKrW7Jr9Ikw1fKFW5JFyFvF10kayYvFyftrW0qw1Y
	qFWFkw1DWa18WaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vI
	r41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUwxhLUUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/20/2026 4:20 PM, Ojaswin Mujoo wrote:
> Upcoming codepaths would often want to convert an existing unwritten extent
> to convert pending in extent status cache. This is essentially not an
> operation that needs to bump the i_es_seq because both of these types mean
> the same thing for most of the code paths that care about the sequence
> counter. Hence, introduce a new helper to change the extent status without
> having to bump i_es_seq
> 
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>

Looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>  fs/ext4/extents_status.c | 45 ++++++++++++++++++++++++++++++++++++---------
>  fs/ext4/extents_status.h |  2 ++
>  2 files changed, 38 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
> index 7b3a04db32dc..d2d08afe97e5 100644
> --- a/fs/ext4/extents_status.c
> +++ b/fs/ext4/extents_status.c
> @@ -900,14 +900,10 @@ static int __es_insert_extent(struct inode *inode, struct extent_status *newes,
>  	return 0;
>  }
>  
> -/*
> - * ext4_es_insert_extent() adds information to an inode's extent
> - * status tree. This interface is used for modifying extents. To cache
> - * on-disk extents, use ext4_es_cache_extent() instead.
> - */
> -void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
> -			   ext4_lblk_t len, ext4_fsblk_t pblk,
> -			   unsigned int status, bool delalloc_reserve_used)
> +static void __ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
> +				    ext4_lblk_t len, ext4_fsblk_t pblk,
> +				    unsigned int status,
> +				    bool delalloc_reserve_used, bool inc_seq)
>  {
>  	struct extent_status newes;
>  	ext4_lblk_t end = lblk + len - 1;
> @@ -983,7 +979,8 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
>  		}
>  		pending = err3;
>  	}
> -	ext4_es_inc_seq(inode);
> +	if (inc_seq)
> +		ext4_es_inc_seq(inode);
>  error:
>  	write_unlock(&EXT4_I(inode)->i_es_lock);
>  	/*
> @@ -1018,6 +1015,35 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
>  	return;
>  }
>  
> +/*
> + * ext4_es_insert_extent() adds information to an inode's extent
> + * status tree. This interface is used for modifying extents. To cache
> + * on-disk extents, use ext4_es_cache_extent() instead.
> + */
> +void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
> +			   ext4_lblk_t len, ext4_fsblk_t pblk,
> +			   unsigned int status, bool delalloc_reserve_used)
> +{
> +	__ext4_es_insert_extent(inode, lblk, len, pblk, status,
> +				delalloc_reserve_used, true);
> +}
> +
> +/*
> + * ext4_es_mark_convert_pending() marks an already unwritten range as
> + * CONVERT_PENDING. For most of the codepaths CONVERT_PENDING is treated as
> + * unwritten everywhere (except the endio zeroout path, which is already
> + * serialized with i_data_sem) hence we don't bump the i_es_seq here.
> + *
> + * The caller must hold i_data_sem in shared (at least) and must have made sure
> + * that the range is unwritten.
> + */
> +void ext4_es_mark_convert_pending(struct inode *inode, ext4_lblk_t lblk,
> +				  ext4_lblk_t len, ext4_fsblk_t pblk)
> +{
> +	__ext4_es_insert_extent(inode, lblk, len, pblk,
> +				EXTENT_STATUS_CONVERT_PENDING, false, false);
> +}
> +
>  /*
>   * ext4_es_cache_extent() inserts information into the extent status tree
>   * only if there is no existing information about the specified range or
> @@ -2439,6 +2465,7 @@ static int __revise_pending(struct inode *inode, ext4_lblk_t lblk,
>  #if IS_ENABLED(CONFIG_EXT4_KUNIT_TESTS)
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_init_tree);
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_insert_extent);
> +EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_mark_convert_pending);
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_cache_extent);
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_remove_extent);
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_find_extent_range);
> diff --git a/fs/ext4/extents_status.h b/fs/ext4/extents_status.h
> index 2247f811f6c3..b1bc34af786f 100644
> --- a/fs/ext4/extents_status.h
> +++ b/fs/ext4/extents_status.h
> @@ -140,6 +140,8 @@ extern void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
>  				  ext4_lblk_t len, ext4_fsblk_t pblk,
>  				  unsigned int status,
>  				  bool delalloc_reserve_used);
> +extern void ext4_es_mark_convert_pending(struct inode *inode, ext4_lblk_t lblk,
> +					 ext4_lblk_t len, ext4_fsblk_t pblk);
>  extern void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
>  				 ext4_lblk_t len, ext4_fsblk_t pblk,
>  				 unsigned int status);
> 

