Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447018;
	b=oEgegoNr9aykcQ8JEw23CSjE8QWkl5Pzy6RUiuXDyeqGUC444ZZ2sK81jFYXCQtIeHps
	 WMJ1tHkgW4eTgumequFZIBNGUhu4cEfZP8fUJhAUKHusq7EAKXVM+83mzd7AWqJ50m3+X
	 qBQieSQNB4qArcfu+fSl/ix5ygSWk+VOIYqzjsa92VHVqb4rAAZkJyGd5iAtAMKV+DKWX
	 FaTJyzfI7lYG6I183NRy7ETqt1KXHB6R2WvUQTDmyO1xwMSwM5SRSfTdB8T44AOCoT6sE
	 0uhJqv2UptZ91QPqngpDVnJQFBF9FzqncwLSQMwM8zn3LnNgg8FCrRyJaaKtll51tEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447018;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=61ZzSLYBSC5vOELMtze+Y2+26wF7E6S1TZmJCWEuTkg=;
	b=WL/RKbpAT9p4ppWe9LW54k/5dZZ70bp1R4naa76MGZA+1oKqQqN+7uCFHIZqKl3P1aeG
	 zqpczHdFSfWMe5PebqlJlMfElZqID3KDj4PhRKjknaVFJ73vfezayWAVZT6ByIxgk38mj
	 CJaipdnh5K+HZs3RyRIsYgV7B8aUtvo06oRXiQmQDA/mGR+EAcLEg8QQ+A0noYKeSB6Ar
	 zqlZoP/sV7uM1Ylwk/OpNsX+fDwD5PTuMwZUHx2ukHdehvE1Zx/r2+q2S3X4DjTVl1hKC
	 PEU4Vbn7VuvFIZ021bZLd38HE9rx7mpSDiqwBxJ4Cu2k5gH2d8BuOZGGoo9zSjnejXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B5D606A31F
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 08:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jyV7L5zyRz20C1
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 16:36:46 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 8FBF340576
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 16:36:48 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgA3IZifHzJr0otXCw--.39940S3;
	Mon, 28 Dec 2026 16:36:48 +0800 (CST)
Message-ID: <9ce3293c-447d-490f-90ad-f33057c6d3c0@huaweicloud.com>
Date: Mon, 28 Dec 2026 16:36:46 +0800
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
Subject: Re: [PATCH v3 08/14] ext4: add tracking for unwritten to-be-converted
 ranges in dio write path
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>, sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-8-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280194@kernel.org>
 <aykTJ6biXsgxzTjt@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <aykTJ6biXsgxzTjt@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgA3IZifHzJr0otXCw--.39940S3
X-Coremail-Antispam: 1UD129KBjvJXoWxtr4DKF48tw4kCF18AFyUAwb_yoWDGFyfpF
	ZxAF13Ar48Jwn5urn2y3WUWFy09w1xKrW7JF9xWrW8uFyqyF1xtF4IkFyruFy0vrWxA3WY
	qr4F9ry8u3WUArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUgvb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUzsqWUUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/21/2026 7:53 PM, Ojaswin Mujoo wrote:
> On Sun, Dec 20, 2026 at 09:05:00AM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 7 potential
>> issues to consider:
>> - [High] ext4: unprivileged CONVERT_PENDING slab pinning on failing DIO
>>   writes
>> - [High] ext4: unmerged CONVERT_PENDING ES entries break multi-block
>>   atomic DIO writes
>> - [High] ext4: i_data_sem to GFP_KERNEL fs_reclaim lock inversion in
>>   ext4_iomap_begin()
>> - [Medium] ext4: premature CONVERT_PENDING marking on partial
>>   IOMAP_ATOMIC writes
>> - [Medium] ext4: post-marking fscrypt_limit_io_blocks() leaves stale
>>   CONVERT_PENDING
>> - [Medium] ext4: IOMAP_NOWAIT DIO writes block in ext4_iomap_begin() on
>>   unwritten extents
>> - [Medium] ext4: lock contention and ES fragmentation on unwritten DIO
>>   overwrites
>> --
>>
>> commit 4a14c3fd55300a3b8c66b19a98dde3953b12bd69
>> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
>>
>> ext4: add tracking for unwritten to-be-converted ranges in dio write path
>>
>> This commit passes EXT4_GET_BLOCKS_CONVERT_PENDING from ext4_iomap_alloc()
>> and ext4_iomap_begin() on direct I/O writes so that unwritten extents about
>> to be converted are tracked in the extent status tree.
>>
>>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>>> index 52ac425b2cffe..ac4ee98fb6e4b 100644
>>> --- a/fs/ext4/inode.c
>>> +++ b/fs/ext4/inode.c
>>> @@ -3990,7 +3990,8 @@ static int ext4_iomap_alloc(struct inode *inode, struct ext4_map_blocks *map,
>>>  	else if (EXT4_LBLK_TO_B(inode, map->m_lblk) >= i_size_read(inode))
>>>  		m_flags = EXT4_GET_BLOCKS_CREATE;
>>>  	else if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
>>> -		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT;
>>> +		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT |
>>> +			  EXT4_GET_BLOCKS_CONVERT_PENDING;
>>>  
>>>  	if (flags & IOMAP_ATOMIC)
>>>  		ret = ext4_map_blocks_atomic_write(handle, inode, map, m_flags,
>>
>> [Severity: Medium]
>> Can passing EXT4_GET_BLOCKS_CONVERT_PENDING on IOMAP_ATOMIC writes pin
>> unreclaimable EXTENT_STATUS_CONVERT_PENDING entries on partial prefixes
>> when no deferred end_io conversion will happen?
>>
>> In ext4_map_blocks_atomic_write(), ext4_map_blocks() marks a partial
>> unwritten prefix as CONVERT_PENDING before checking ret == m_len and
>> falling back to ext4_map_blocks_atomic_write_slow(), which converts
>> synchronously with EXT4_GET_BLOCKS_CREATE_ZERO.  If the slow path or
>> ext4_force_commit() fails, that prefix stays pinned as CONVERT_PENDING.
>>
>> The same happens in ext4_iomap_begin() before checking ret == orig_mlen:
>> on a mixed mapping starting with an unwritten extent, an RWF_ATOMIC |
>> RWF_NOWAIT write marks the leading prefix CONVERT_PENDING and then
>> immediately returns -EAGAIN from ext4_iomap_alloc() without submitting I/O.
> 
> Yes this can happen but it falls under the same "cant drop convert
> pending under dio" issue that is a known trade-off.
> 
>>
>>> @@ -4060,7 +4061,10 @@ int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
>>>  		 * especially in multi-threaded overwrite requests.
>>>  		 */
>>>  		if (offset + length <= i_size_read(inode)) {
>>> -			ret = ext4_map_blocks(NULL, inode, &map, 0);
>>> +			ret = ext4_map_blocks(NULL, inode, &map,
>>> +					      (flags & IOMAP_DAX) ?
>>> +					      0 :
>>> +					      EXT4_GET_BLOCKS_CONVERT_PENDING);
>>>  			/*
>>>  			 * For DAX we convert extents to initialized ones before
>>>  			 * copying the data, otherwise we do it after I/O so
>>
>> [Severity: High]
>> Does marking CONVERT_PENDING before DIO validation allow an unprivileged
>> user to pin unbounded, non-reclaimable struct extent_status slab memory
>> without doing any disk I/O?
>>
>> The commit message assumes stale CONVERT_PENDING entries only occur on rare
>> I/O errors, but __iomap_dio_rw() calls ext4_iomap_begin() (and
>> ext4_iomap_alloc()) before iomap_dio_bio_iter() checks DIO alignment or
>> bio_iov_iter_get_pages() pins user pages.  A block-aligned O_DIRECT write
>> with a PROT_NONE buffer (or a misaligned write, since ext4_should_use_dio()
>> permits dio_align == 1) marks the range CONVERT_PENDING and then fails with
>> -EFAULT or -EINVAL without submitting a BIO or running end_io.
>>
>> Issuing failing 1-block writes on alternating blocks of a preallocated
>> unwritten extent prevents merging in ext4_es_can_be_merged(), splitting it
>> into separate EXTENT_STATUS_CONVERT_PENDING nodes.  Because
>> ext4_es_must_keep() keeps them unreclaimable and ext4_es_cachep omits
>> SLAB_ACCOUNT, an unprivileged process can pin gigabytes of uncharged slab
>> memory at CPU speed and bypass container memory.max limits.
> 
> Yes this seems like a real issue which can allow a user process to craft
> IO such that again stems from the fact that we can't reliably clean up
> CONVERT_PENDING entries on dio error.
> 
> So I'm thinking a bit about my discussion with Zhang about having a
> stable state to reclaim convert pending extents left behind by dio but
> I'm not very sure how that can be achieved and even with that, an
> attacker can just make it so that stable state is never achieved.
> 
> Hmm.. one thing we can do is keep a counter on the leaked es cache entries via
> dio and if it goes beyond a large number, we can take extra measures to
> enforce a steady state all IO is drained and nothing new can start.
> After which we can clear all convert pending entries. This can be done
> in es_do_reclaim_extents and still seems simpler than a full fledged ref
> counting approach to clear stale es cache entries.
> 
> I'm open for suggestions on this.
> 
> 

Hi Ojaswin,

My original rough idea was a delayed work and an inode list per sb. When
DIO adds a pending extent, the error path adds the inode to the list and
kicks off the delayed work. The delayed work periodically checks whether
each inode is in a steady state until the list becomes empty. If the
state becomes something like "inode_dio_finished() &&
!filemap_range_has_writeback()", it clears all stale pending extents on
that inode, either converting them to unwritten or deleting them. But
that check is pretty expensive, so it can't run too often. This can only
work as a last-resort cleanup mechanism.

Given the issue sashiko reported, the delayed work clearly isn't enough.
So a simpler idea, FWIW. Maybe we can follow the iomap writeback flow
and add an ext4_dio_write_submit_io() to ext4_dio_write_ops, deferring
the pending entry marking until I/O submission instead of marking in
ext4_iomap_begin() and ext4_iomap_alloc(), and only marking the length
of each I/O. That should avoid stale pending extents except on I/O write
failure. However, one side effect I can think of is an extra extent
entry lookup in the I/O path, which seems okay but needs testing.

Besides, I can't think of any simple and efficient solution for now.

>>
>> [Severity: High]
>> Could calling ext4_map_blocks() with handle == NULL and
>> EXT4_GET_BLOCKS_CONVERT_PENDING trigger an ABBA deadlock between
>> i_data_sem and fs_reclaim?
>>
>> Because ext4_iomap_begin() has no active journal handle and does not enter
>> a NOFS scope, ext4_map_blocks() acquires down_read(&EXT4_I(inode)->i_data_sem)
>> and calls ext4_es_mark_convert_pending() -> __ext4_es_insert_extent().  If
>> the initial GFP_ATOMIC allocation fails under memory pressure, the retry
>> path calls __es_alloc_extent(true) and __alloc_pending(true) with
>> GFP_KERNEL | __GFP_NOFAIL, entering direct fs_reclaim while holding
>> i_data_sem and inverting ext4's transaction-start -> i_data_sem lock order:
>>
>> CPU0                              CPU1
>> ----                              ----
>> down_read(&inode1->i_data_sem)
>>                                   ext4_journal_start() (txn T)
>> fs_reclaim -> ext4_journal_start()
>>   (waits for txn T)
>>                                   down_write(&inode1->i_data_sem)
>>
>>  *** DEADLOCK ***
> 
> Yes this deadlock might be real, althought it seems to be a pre-existing
> issue that can occur anytime we want to allocate a must_keep extent
> (like delalloc or convert pending) under i_data_sem and not withing a
> journal handle (which gives NOFS scope).
> 
> For example, a quick go trhough of code tells the following can also
> deadlock in buffered iomap delalloc es allocation:
> 
>   CPU0 (iomap buffered write)               CPU1 (dio/truncate/writeback)
>   ----------------------------               ----------------------------
>   down_write(i_data_sem)
>                                              ext4_journal_start()
>                                              down_write(i_data_sem)  // waits for CPU0
> 
>   ext4_es_insert_delayed_extent()
>     // retry path after first allocation fails
>     __es_alloc_extent(true) // GFP_NOFAIL
>       <fs_reclaim>
>         super_cache_scan()
>           ext4_evict_inode(inode2)
>             ext4_journal_start()
>                 // Journal full, wait for commit
>                 // which is blocked by CPU1
> 
>                                *** DEADLOCK ***
> 
> I can fix it using something like
> 
> modified   fs/ext4/extents_status.c
> @@ -511,7 +511,7 @@ static inline struct pending_reservation *__alloc_pending(bool nofail)
>  	if (!nofail)
>  		return kmem_cache_alloc(ext4_pending_cachep, GFP_ATOMIC);
> 
> -	return kmem_cache_zalloc(ext4_pending_cachep, GFP_KERNEL | __GFP_NOFAIL);
> +	return kmem_cache_zalloc(ext4_pending_cachep, GFP_NOFS | __GFP_NOFAIL);
>  }
> 
>  static inline void __free_pending(struct pending_reservation *pr)
> @@ -540,7 +540,7 @@ static inline struct extent_status *__es_alloc_extent(bool nofail)
>  	if (!nofail)
>  		return kmem_cache_alloc(ext4_es_cachep, GFP_ATOMIC);
> 
> -	return kmem_cache_zalloc(ext4_es_cachep, GFP_KERNEL | __GFP_NOFAIL);
> +	return kmem_cache_zalloc(ext4_es_cachep, GFP_NOFS | __GFP_NOFAIL);
>  }
> 
>  static void ext4_es_init_extent(struct inode *inode, struct extent_status *es,
> 
>  Let me know if this looks okay?
> 
> 

Yeah, this looks good to me.

Thanks,
Yi.

