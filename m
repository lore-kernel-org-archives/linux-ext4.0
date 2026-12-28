Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462348;
	b=zR/1C6/4RLJFiH7FLF7g6oYaGhWvni5fjGuzU/HFt5zACGoFnPHrnZD//wurlOG78SmW
	 E5UMEecbsVGSKh0eNGuAiTS6qPoBWCfXCwrXPDRaC90EydTlOzS0L3c76XqTAoC8P954m
	 EQNqo5gDKmkYq1SUn0c+5lGIfTyqFkBsDLEeTTLs4lVknpqZTcET6EYaE8s4xZCY996Ge
	 LVs930cK2W9v+gIAdSxXedD5ZyW27c46q1g4KsOXNhAHsstvd1+qHOputQFZN0niXibPr
	 3JhH2+tl612c/FaMEkOELGuZcOMzanWOVfSubWdlRVQ+yMeCAtUty1/1raJVOPrxHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462348;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1xOgzIKKoRNweZh7gRmhMBJR9hvmrrTmXe4u3LbOJkM=;
	b=3gBVGrZP2Nj4jVhEpNzpKWsMAFHM6hdUSSqdkqmPgPw0J3iPAC0O75I+F89HLRfpDX/M
	 pHkoj+edbvGz/gnl1kSZA+qewmecTT+LQDs6uKbA9l/l+e0NRs4Zjy+or+n2aTNuiUzaf
	 ODIYO5lSv4SLpA2qK1AKDWwKJUno3yL5XzEUncrrot+mlLEeoTXR8LSsmpkYQudUzhU57
	 5dGZKJtU+iwoz3p9dFpSjxHiUVRaW44YMCBrxUOLMyQovgdH24bXA2v0m8Pl9pypjtoup
	 AS1tm6K/9qasSzKWNPmKKgHbWrs6kfljf84xpuvvN/yYwq9uaZIBi1cJLOAjqKlA9Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7201C606A68E
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 12:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7201C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jybp92SHSz1c0yl
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 20:52:17 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id CE2854056B
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 20:52:20 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgB3YZiDWzJrMwlvCw--.43675S3;
	Mon, 28 Dec 2026 20:52:20 +0800 (CST)
Message-ID: <500158dd-ef68-408f-b34b-72f4a3d1829f@huaweicloud.com>
Date: Mon, 28 Dec 2026 20:52:19 +0800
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
Subject: Re: [PATCH v3 09/14] ext4: add tracking for unwritten to-be-converted
 ranges in non iomap buffered path
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>, sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-9-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280195@kernel.org>
 <ay0AfFXb1HJMbpCH@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <ay0AfFXb1HJMbpCH@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgB3YZiDWzJrMwlvCw--.43675S3
X-Coremail-Antispam: 1UD129KBjvJXoW3WFyDXFyDGrykXr4DWr17Jrb_yoW3AF4xpF
	yjkFWUCF4UJwn5C392vF1DXF1vq348Gr47GF43GFWUZFyDZF97KF1UWa4Y9FWjkr4xJa12
	qF4FkrykX3Z8JFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUgvb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUzsqWUUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/24/2026 7:22 PM, Ojaswin Mujoo wrote:
> On Sun, Dec 20, 2026 at 09:05:27AM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 5 potential
>> issues to consider:
>> - [High] ext4: ext4_io_end_clear_convert_pending() clears overlapping
>>   DIO state
>> - [High] ext4: ext4_io_end_clear_convert_pending() can delete live
>>   delalloc extents
>> - [High] ext4: ext4_io_end_clear_convert_pending() risks FS reclaim
>>   deadlock
>> - [Medium] ext4: ext4_io_end_clear_convert_pending() can drop concurrent
>>   delalloc extents
>> - [Medium] ext4: hot-path i_data_sem contention and ES tree splitting on
>>   unwritten writes
>> --
>>
>> commit f61627acfc98b5be0ad52a3e30578efc628f0df1
>> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
>>
>> ext4: add tracking for unwritten to-be-converted ranges in non iomap buffered path
>>
>> This commit passes EXT4_GET_BLOCKS_CONVERT_PENDING in mpage_map_one_extent()
>> when dioread_nolock is active, and adds ext4_io_end_clear_convert_pending()
>> to remove cached extent status entries across io_end->list_vec when
>> ext4_end_io_end() fails.
>>
>>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>>> index ac4ee98fb6e4b..7650c02cba67f 100644
>>> --- a/fs/ext4/inode.c
>>> +++ b/fs/ext4/inode.c
>>> @@ -2580,7 +2580,8 @@ static int mpage_map_one_extent(handle_t *handle, struct mpage_da_data *mpd)
>>>  
>>>  	dioread_nolock = ext4_should_dioread_nolock(inode);
>>>  	if (dioread_nolock)
>>> -		get_blocks_flags |= EXT4_GET_BLOCKS_UNWRIT_EXT;
>>> +		get_blocks_flags |= EXT4_GET_BLOCKS_UNWRIT_EXT |
>>> +				    EXT4_GET_BLOCKS_CONVERT_PENDING;
>>>  
>>>  	err = ext4_map_blocks(handle, inode, map, get_blocks_flags);
>>>  	if (err < 0)
>>
>> [Severity: Medium]
>> Can passing EXT4_GET_BLOCKS_CONVERT_PENDING unconditionally here regress
>> writeback performance on preallocated unwritten extents?
>>
>> Previously, an extent status cache hit in ext4_map_blocks() only took
>> read_lock(&i_es_lock) and returned without touching i_data_sem or mutating
>> the extent status tree.  With EXT4_GET_BLOCKS_CONVERT_PENDING set, every
>> buffered writeback into preallocated unwritten blocks takes
>> down_read(&i_data_sem) and write_lock(&i_es_lock) in
>> ext4_es_mark_convert_pending() to split cached unwritten extent nodes.
>>
>> That contends directly with concurrent rsv_conversion_wq workers taking
>> down_write(&i_data_sem) in ext4_convert_unwritten_extents() and bumping
>> i_es_seq, which forces ext4_map_blocks() to retry.  On an extent status
>> cache miss, ext4_map_blocks() also acquires down_read(&i_data_sem) and
>> write_lock(&i_es_lock) twice: once in ext4_map_query_blocks() and again
>> immediately afterward in ext4_es_mark_convert_pending().
> 
> Yes, I'll try to performance test to see how much is the penalty in
> realistic scenarios.
> 
>>
>>> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
>>> index 059827b961ec8..1d1cd1362c464 100644
>>> --- a/fs/ext4/page-io.c
>>> +++ b/fs/ext4/page-io.c
>>> @@ -158,6 +158,29 @@ static void ext4_release_io_end(ext4_io_end_t *io_end)
>>>  	kmem_cache_free(io_end_cachep, io_end);
>>>  }
>>>  
>>> +/*
>>> + * The unwritten ranges of a failed io_end were marked convert pending in
>>> + * mpage_map_one_extent() before the IO was submitted but will not be
>>> + * converted, so drop the cached state. For simplicity, we just drop every
>>> + * extent status entry in the range rather than hand picking only the convert
>>> + * pending ones. This is safe because no delalloc extent can exist here since
>>> + * the range is under folio writeback.
>>> + */
>>> +static void ext4_io_end_clear_convert_pending(ext4_io_end_t *io_end)
>>> +{
>>> +	struct inode *inode = io_end->inode;
>>> +	u8 blkbits = inode->i_blkbits;
>>> +	struct ext4_io_end_vec *io_end_vec;
>>> +
>>> +	list_for_each_entry(io_end_vec, &io_end->list_vec, list) {
>>> +		down_read(&EXT4_I(inode)->i_data_sem);
>>> +		ext4_es_remove_extent(inode, io_end_vec->offset >> blkbits,
>>> +				EXT4_MAX_BLOCKS(io_end_vec->size,
>>> +						io_end_vec->offset, blkbits));
>>> +		up_read(&EXT4_I(inode)->i_data_sem);
>>> +	}
>>> +}
>>> +
>>
>> [Severity: High]
>> Can ext4_io_end_clear_convert_pending() wipe EXTENT_STATUS_CONVERT_PENDING
>> markers that are still needed by an overlapping direct I/O write?
>>
>> Buffered writeback does not exclude concurrent direct I/O on the same
>> unwritten extent.  An aligned, non-extending DIO write in
>> ext4_dio_write_iter() takes only inode_lock_shared(inode) (and drops it on
>> -EIOCBQUEUED for async DIO), while ext4_page_mkwrite() and
>> ext4_do_writepages() take neither i_rwsem nor inode_dio_wait():
>>
>> CPU0                              CPU1
>> ext4_dio_write_iter()
>>   inode_lock_shared(inode)
>>   ext4_iomap_begin()
>>     mark CONVERT_PENDING
>>   submit DIO bio
>>                                   ext4_page_mkwrite()
>>                                     dirty folio over same extent
>>                                   ext4_do_writepages()
>>                                     mpage_map_one_extent()
>>                                     submit buffered bio
>>                                   ext4_end_io_end() (ret < 0)
>>                                     ext4_io_end_clear_convert_pending()
>>                                       ext4_es_remove_extent()
>>                                         <-- clears DIO CONVERT_PENDING
>>
>> Because CONVERT_PENDING is not refcounted per writer, removing the extent
>> status entry leaves the still-in-flight DIO write unprotected.  An adjacent
>> unwritten extent conversion falling back to zeroout can then overwrite valid
>> DIO data on disk.
> 
> Yes this is unfortunate but the actual window to hit the bug is
> miniscule:
> 
> 1. We first need to have dio and buffered IO going on on the same extent
> 2. Then, the buffered IO writeback should fail which clears teh
> COVNERT_PENDING
> 3. Then some other write on the same extent adjacent to the ongoing dio
> should also fail during endio after  the ongoing dio has written to disk 
> but before its endio.
> 
> I think this can be safely ignored for now. 
> 
>>
>> [Severity: High]
>> Is it always true that every range in io_end->list_vec is under folio
>> writeback and cannot hold a delalloc extent?
>>
>> In a multi-folio io_end, mpage_process_folio() adds folio 1 to
>> io_end_vec->size before mpage_submit_folio() checks i_size.  If a concurrent
>> truncate lowers i_size before mpage_submit_folio() samples it,
>> ext4_bio_write_folio() sees !nr_to_submit and immediately ends folio
>> writeback without attaching folio 1 to a bio:
>>
>> CPU0                              CPU1
>> mpage_process_folio() (folio 1)
>>   io_end_vec->size += ...
>>                                   ext4_truncate_down()
>>                                     i_size_write()
>>                                     truncate_pagecache() (waits on folio 1)
>> mpage_submit_folio() (len == 0)
>>   ext4_bio_write_folio()
>>     __folio_start_writeback()
>>     folio_end_writeback()
>> mpage_folio_done() (unlocks folio 1)
>>                                     evicts folio 1, frees block 1
>>                                   buffered write creates delayed extent
>> ext4_end_io_end() (ret < 0)
>>   ext4_io_end_clear_convert_pending()
>>     ext4_es_remove_extent()  <-- removes live delalloc extent
>>
>> ext4_es_remove_extent() deletes the live EXTENT_STATUS_DELAYED entry and
>> calls ext4_da_release_space() while dirty BH_Delay buffers remain in the
>> page cache, corrupting delalloc space accounting and risking data loss on
>> later writeback.
> 
> Hmm, this does seem like a valid case. I dont see anything preventing
> the i_size change between mpage_process_folio() and mpage_submit_folio()
> which means the io_end could end up covering a range larger than what we
> submit.
> 
> I think the simplest would be to rewind back to the previous version's
> approach of just punching convert_pending blocks on failure. It's a bit
> clunky but hopefully should not be an issue on the error path.
> 

Yeah, agreed. That looks like the simplest way to go.

Thanks,
Yi.

