Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718314;
	b=BNWHW2bqrgcdInNligMZ515r3wqDbFVq4Qikxu6lz9GCvJxrd2po+oHaJnysBcv0zLRy
	 YJQUXpoNUfwi7FC2ddV1t2LZ9l/fKJ6Op/Ra9f22tauQLxiD01NYkNF/A3UPhy8KvJqSe
	 3DH5NaortLOdvH3VL5W61ebEitqcpaXWhqJsd1ZWb+HtPLgV+4j4muBH0VFgp5jDwi24M
	 aLMbsEkzCYxEfLyoYstj2QvY9oQSAoqWLQdp76ptM+a/ypogUPgjQWhP4R7MchZv1s4oy
	 ZL4mwE+k9vgx7lwv84EaoApQG//ySoT7Wa4CI/6cV/aZ0RYAjEUNlqkMEsGA170jprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718314;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jCFIS6pQd4lJWxHPFUc2XRnitM6sVsN0P/fzmQTDAEA=;
	b=G+z0gvou5jtT4RY5kC0RwEsx8EvxE2iK91+w/s371fiyVZcKxguv1+5P7Lu2mi0Pp/dS
	 u7W2du+QWSZ6vH3TrvSWOmAm2TQIhJ2zEUYoEcX1RGUgj9VFSdksTveI4fN0IuSH5FzOH
	 JsOpKrxiaeP72uYwFQazTSJG3uU6+fq5i2RrYih8DlljdplCasIcI8gsU8KZp9dCT8QjP
	 iOIIlvjcvQ+GZSCU7aq57ACN6vvjLac/hNQqQMIbvz/qwLWSDsMV67U/3Zkq4w+cSt+FV
	 VGO/qHsAAK4lI5uVfrO7rQsJdgV8wx6z5GypnFOefc5mydmsF+A6AvJdJHlP6KDnoLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C8C606A32D;
	Tue,  8 Dec 2026 08:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C8C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jkBpd5v5kz1yQT;
	Tue,  8 Dec 2026 16:24:41 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 8B7824056D;
	Tue,  8 Dec 2026 16:25:08 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpXdvhdrkscHAQ--.45536S3;
	Tue, 08 Dec 2026 16:25:08 +0800 (CST)
Message-ID: <254b1a8f-dc3b-4aa7-9f64-4c53611842f1@huaweicloud.com>
Date: Tue, 8 Dec 2026 16:25:00 +0800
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
Subject: Re: [PATCH v2 05/13] ext4: add support to track convert pending
 ranges in ext4_map_blocks()
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-5-4106968e4d15@linux.ibm.com>
 <3e5119b7-38d0-4ed7-a3d6-64fd8fccc468@huaweicloud.com>
 <axe4RN8zVHrPnuYs@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <axe4RN8zVHrPnuYs@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgDnzpXdvhdrkscHAQ--.45536S3
X-Coremail-Antispam: 1UD129KBjvJXoWxJw45tw1DZr4rtry7Jr4UXFb_yoWrCr47pF
	WvyF1ruF4jqry3urWIvF1jqr1Fqa4fKr4Duw4xW3y5Cr9Iyr1ftF1rKF1rCFy7tr48Aw4Y
	qF15W34fCw4rG37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vI
	r41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUwxhLUUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/8/2026 3:56 PM, Ojaswin Mujoo wrote:
> On Wed, Dec 02, 2026 at 07:03:03PM +0800, Zhang Yi wrote:
>> On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
>>> Introduce a new get block flag to indicate that the caller is about to
>>> issue IO over unwritten ranges and hence wants them to be marked as
>>> convert pending. This allows upcoming changes to query such ranges before
>>> trying to zero them out in endio.
>>>
>>> We need to be careful to always add the CONVERT_PENDING extent status entry
>>> under i_data_sem because the upcoming changes will use that sem to
>>> serialize with the endio zeroout path.
>>>
>>> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
>>> ---
>>>  fs/ext4/ext4.h              |  9 ++++++++-
>>>  fs/ext4/inode.c             | 23 +++++++++++++++++++++--
>>>  include/trace/events/ext4.h |  1 +
>>>  3 files changed, 30 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
>>> index 646c017dda1c..8cce99d68978 100644
>>> --- a/fs/ext4/ext4.h
>>> +++ b/fs/ext4/ext4.h
>>> @@ -748,6 +748,12 @@ struct ext4_new_flex_group_data {
>>>   */
>>>  #define EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF	0x1000
>>>  
>>> +/*
>>> + * This range will get converted from unwritten to written soon due to endio
>>> + * conversion.
>>> + */
>>> +#define EXT4_GET_BLOCKS_CONVERT_PENDING	0x2000
>>> +
>>>  /*
>>>   * The bit position of these flags must not overlap with any of the
>>>   * EXT4_GET_BLOCKS_*.  They are used by ext4_find_extent(),
>>> @@ -766,7 +772,8 @@ struct ext4_new_flex_group_data {
>>>   */
>>>  #define EXT4_EX_QUERY_FILTER	(EXT4_EX_NOCACHE | EXT4_EX_FORCE_CACHE |\
>>>  				 EXT4_EX_NOFAIL |\
>>> -				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF)
>>> +				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF |\
>>> +				 EXT4_GET_BLOCKS_CONVERT_PENDING)
>>>  
>>>  /*
>>>   * Flags used by ext4_free_blocks
>>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>>> index f7fc5fb7e819..3e4c0e1396ab 100644
>>> --- a/fs/ext4/inode.c
>>> +++ b/fs/ext4/inode.c
>>> @@ -750,6 +750,9 @@ int ext4_map_create_blocks(handle_t *handle, struct inode *inode,
>>>  
>>>  	status = map->m_flags & EXT4_MAP_UNWRITTEN ?
>>>  			EXTENT_STATUS_UNWRITTEN : EXTENT_STATUS_WRITTEN;
>>> +	if (status == EXTENT_STATUS_UNWRITTEN &&
>>> +	    flags & EXT4_GET_BLOCKS_CONVERT_PENDING)
>>> +		status = EXTENT_STATUS_CONVERT_PENDING;
>>>  	ext4_es_insert_extent(inode, map->m_lblk, map->m_len, map->m_pblk,
>>>  			      status, flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE);
>>>  	map->m_seq = READ_ONCE(EXT4_I(inode)->i_es_seq);
>>> @@ -911,8 +914,17 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>>>  	}
>>>  
>>>  	/* If it is only a block(s) look up */
>>> -	if ((flags & EXT4_GET_BLOCKS_CREATE) == 0)
>>> +	if ((flags & EXT4_GET_BLOCKS_CREATE) == 0) {
>>> +		if (map->m_flags & EXT4_MAP_UNWRITTEN &&
>>> +		    flags & EXT4_GET_BLOCKS_CONVERT_PENDING &&
>>> +		    !ext4_map_mark_convert_pending(inode, map)) {
>>> +			map->m_flags = 0;
>>> +			map->m_len = orig_mlen;
>>> +			goto create_retry;
>>> +		}
>>> +
>>>  		return retval;
>>> +	}
>>>  
>>>  	/*
>>>  	 * Returns if the blocks have already allocated
>>> @@ -934,8 +946,15 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>>>  		    !(flags & EXT4_GET_BLOCKS_CONVERT)) {
>>>  			/* Contains EXT4_GET_BLOCKS_CREATE - mark mapped. */
>>>  			ret = check_block_validity(inode, map);
>>> -			if (!ret)
>>> +			if (!ret) {
>>> +				if (flags & EXT4_GET_BLOCKS_CONVERT_PENDING &&
>>> +				    !ext4_map_mark_convert_pending(inode, map)) {
>>> +					map->m_flags = 0;
>>> +					map->m_len = orig_mlen;
>>> +					goto create_retry;
>>> +				}
>>>  				map->m_flags |= EXT4_MAP_MAPPED;
>>> +			}
>>>  			goto out;
>>>  		}
>>>  	} else if (retval == 0) {
>>
>> Hi Ojaswin,
>>
>> Regarding the change in ext4_map_blocks(), maybe we can clean it up a
>> bit further. The current logic feels a little convoluted. For example,
>> something like the following, it would also let us drop the
>> ext4_map_mark_convert_pending() helper added in patch 4. What do you
>> think?
> 
> Hey Zhang,
> 
> Sure this consolidates the marking of convert pending to a single site.
> If you don't mind, I can pick this patch up with your co-developed-by in
> the next revision. Will that be okay?
> 

Of course, please feel free to use these codes.

Best Regards,
Yi.



