Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290324;
	b=0NpRH5HGUOAXFLyatHs6Omtl8Mf9VGH7qUNuN3JqGQGi7zNsKZ0Zzp4uzCK+clOG0vdV
	 Sm2SAJ0afFMgjpmK8wapUpefovCLbkox1g36jCYKrpUTQOiYlMmi9nvaqnNgr2ANfiZtF
	 XICBUIr63CeCUR/oDXWznfKFM8HZmXwBQt26JOoQTh7iEKPmsuwSMrhcna45HYhdHtx8c
	 nT30Q6n79JzcIcRHAYtmyef10ntp3r3B25wV0KNegNAkss8rOeCSXkNjOFnLf/1BWVgQn
	 mcsAWlu99l6rKs5fvDoMSKt9/ijC8XvAspErDqO3v/JenG5h3DqbWoS+X6nYKCJoNgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290324;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Qq35euVrcSM3NYdNQxob1o9YToSncvi8R7PZk+/pz34=;
	b=26UcpLUuoj9fnGqJujI5UQoeW0ik9y/QzdRpGTcG7vF4s2Hi7t0xMjIgLEb/O79ttpX9
	 EiyvjV5eossyOJv/WM+ukbmPYUzgMUJdf+wpnBlbXzw1B8w+c1epZQTTi3SJM3Yqh/g+8
	 0Y2jMx6KXSiusF17VN9VWzvX5u9N+fXWab1rGncPjnoUGkJ4SQsdScxUylCMQaAuvXwjR
	 MLq2hdx+CWGHL86QYOUdk8Q5vpDZ7n4deIioVuVBRjeu/pb1jLP4xS2OVyjITDtxXbgfL
	 EduwvOoORY3Cuprbr9mjCx/T3kWC5DcWPAYt8Goo05dif8FQd5zFJD0so8NqoOSntmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665F4606A330;
	Thu,  3 Dec 2026 09:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665F4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jg8XF36dSz1rqbQ;
	Thu,  3 Dec 2026 17:31:41 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id E2F6140561;
	Thu,  3 Dec 2026 17:31:58 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgAXSukNNxFrPjIaGw--.12660S3;
	Thu, 03 Dec 2026 17:31:58 +0800 (CST)
Message-ID: <27dc0f03-f986-4157-aa5f-c26b418255a7@huaweicloud.com>
Date: Thu, 3 Dec 2026 17:31:56 +0800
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
Subject: Re: [PATCH v2 11/13] ext4: update extent status cache when zeroing
 extents
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-11-4106968e4d15@linux.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261127-ext4-endio-zero-bug-v2-11-4106968e4d15@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgAXSukNNxFrPjIaGw--.12660S3
X-Coremail-Antispam: 1UD129KBjvJXoWxAr4kGFWDuF4UWFWkCr45Wrg_yoW5Zr13p3
	92krn5Cr4jq342gwnavF1jgF1a93yrKrWUWry3tr1a9a4Ygr1vgry8K34FgF1Fgrs5W3WY
	vF4Iy3s8Ka17CrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7Cj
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

On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> In case of zeroout fallback, make sure to mark the zeroed ranges as written
> in the extent status tree. Be careful of only doing so once we are sure the
> zeroout has succeeded and we have converted the extent to written.
> 

I don't think this is correct, because it violates the EXT4_EX_NOCACHE
rule. In the writeback context, we do not hold i_rwsem or
invalidate_lock, so we must not load or insert any extent cache outside
the range being mapped or converted. Otherwise, this would resurrect the
issue fixed by 402e38e6b71f. The comment in
ext4_convert_unwritten_extents() before calling ext4_map_blocks()
already explains this.

In the non-EXT4_EX_NOCACHE case, I think the range inserted by
ext4_split_convert_extents() should already cover the zeroed part. As I
understand it, there should be no need to insert it separately, right?

Thanks,
Yi.

> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> ---
>  fs/ext4/extents.c | 26 +++++++++++++++++++++++++-
>  1 file changed, 25 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 0f5d9f3c42a9..e8ebc518e58b 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3341,8 +3341,15 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  	ext4_lblk_t ee_block;
>  	uint64_t lblk, pblk, len;
>  	int is_unwrit;
> -	int err = 0;
> +	int err = 0, i, nr_zeroed = 0;
>  	loff_t map_end, ex_end;
> +	/*
> +	 * zeroed[] is used to record ranges successfully zeroed so only these
> +	 * can be added to the cache
> +	 */
> +	struct {
> +		uint64_t lblk, len, pblk;
> +	} zeroed[2];
>  
>  	depth = ext_depth(inode);
>  	ex = path[depth].p_ext;
> @@ -3397,6 +3404,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  			if (err)
>  				/* ZEROOUT failed, just return original error */
>  				return err;
> +
> +			zeroed[nr_zeroed].lblk = lblk;
> +			zeroed[nr_zeroed].len = len;
> +			zeroed[nr_zeroed++].pblk = pblk;
>  		}
>  
>  		/* zeroout right */
> @@ -3413,6 +3424,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  			if (err)
>  				/* ZEROOUT failed, just return original error */
>  				return err;
> +
> +			zeroed[nr_zeroed].lblk = lblk;
> +			zeroed[nr_zeroed].len = len;
> +			zeroed[nr_zeroed++].pblk = pblk;
>  		}
>  	} else if (flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN) {
>  		/*
> @@ -3435,6 +3450,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  		if (err)
>  			/* ZEROOUT failed, just return original error */
>  			return err;
> +
> +		zeroed[nr_zeroed].lblk = lblk;
> +		zeroed[nr_zeroed].len = len;
> +		zeroed[nr_zeroed++].pblk = pblk;
>  	} else {
>  		/*
>  		 * We no longer perform unwritten to unwritten splits in IO paths.
> @@ -3450,6 +3469,11 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  
>  	ext4_ext_mark_initialized(ex);
>  
> +	for (i = 0; i < nr_zeroed; i++)
> +		ext4_es_insert_extent(inode, zeroed[i].lblk, zeroed[i].len,
> +				      zeroed[i].pblk, EXTENT_STATUS_WRITTEN,
> +				      false);
> +
>  	err = ext4_ext_dirty(handle, inode, path + depth);
>  	if (err)
>  		return err;
> 

