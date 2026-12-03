Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269757;
	b=uciIqp9bJPo0w6CFF5Quc3Z6iJte2Ex/rs2IAjk9/50USkUd/A3X6cJPraZOEJj4Xlz8
	 ms8+2WZHh8w8Mg2WiuslAcsQjmSlzNPctqH+oDZLqRrRXG0Qj3mYtqPqcKb02rutAVPNN
	 kPW58TICZf8+eMG7fz/HEaQ1zA3jTcc6ouJ4uU8XrQdYQWHX9BQwjXzspR7eqxDlxSjRo
	 APLBzt7Phq8zxe5JOI/lL7R3eb/dTylIHbR0n7BWJAw/SH8VicK/zFWLBp/xvUBgYGczA
	 ygm+gyo9oYdbjNb5Gt0qvO4qHGs4/TwU+QJd0J3lQdBnaT+S7D1kHSH1SDxbw/HgTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269757;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sZEyLo+qZKTN3l+SJFDoxqs57i3kfe1oRcprfwutCE8=;
	b=Z1ny8n5Uh6sFj2b6ZQwP22tNZxSEFL4SovHhlDJzq9k5U7xP6h3KlRX6KMHsX8BwKSOO
	 6NOwvH6qegpSjxmUyALg2b7Z09mwV9bPHIJXZrhgBY982+27FsACnp9wD/qPLhapD9gg1
	 bEa7mX/CltIGY+8tW7rJCxiwbsgKQGvAN0I5BOS4b3JKQLl3iTPQ0osBfbTJN2FV5WptF
	 gPc3Tz+hMslBTzM5/G0nHHq/AYaXwn/uN8Vd+3jLy0fbN/RNX4IGCM3l1bWTaxAk6at4e
	 2/THj68bbHSuuCBpeXm0Pu9bhhycgalvfjsHcJsaCuBNLal7Zc9ziiwbjdvjwfAxVjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A68860A2639
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 03:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A68860A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jg0wd18fQz1c1PX
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 11:48:49 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 06E9B40890
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 11:49:08 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgD3L++y5hBr3pP6Gg--.44036S3;
	Thu, 03 Dec 2026 11:49:07 +0800 (CST)
Message-ID: <2c0a6aaa-fb7d-489e-8dee-f50b93ab2a19@huaweicloud.com>
Date: Thu, 3 Dec 2026 11:49:06 +0800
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
Subject: Re: [PATCH v2 07/13] ext4: add tracking for unwritten to-be-converted
 ranges in non iomap buffered path
To: sashiko-reviews@lists.linux.dev, Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-7-4106968e4d15@linux.ibm.com>
 <sashiko-outbox-238060@kernel.org>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <sashiko-outbox-238060@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgD3L++y5hBr3pP6Gg--.44036S3
X-Coremail-Antispam: 1UD129KBjvJXoWxurWUuFWDCw48Jw43Zr1kXwb_yoW5tw1fpF
	yqkas8CF4DGa4ay397Ca1UAr1xtw1UKrW5WFnxKayYvasIgFykKF17KFyY9rWjyr4fu3W2
	qF4rJ34kXFyxArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUglb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7
	CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4
	IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
	bVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
	IF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVF
	xhVjvjDU0xZFpf9x07UWHqcUUUUU=
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 11/28/2026 2:17 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] ext4: unsubmitted unwritten blocks converted on partial-folio
>   map error
> - [Medium] ext4: unlocked extent status removal in
>   ext4_io_end_clear_convert_pending()
> --
> 
> commit 4137f0503e7bd7e81a4925f339faf96cecacac77
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> ext4: add tracking for unwritten to-be-converted ranges in non iomap buffered path
> 
> This commit passes EXT4_GET_BLOCKS_CONVERT_PENDING in
> mpage_map_one_extent() when dioread_nolock is enabled, and clears the
> convert-pending status in ext4_end_io_end() if unwritten extent I/O or
> conversion fails.
> 
>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>> index 4aafd0aaea699..2031b1dd70694 100644
>> --- a/fs/ext4/inode.c
>> +++ b/fs/ext4/inode.c
>> @@ -2633,7 +2633,8 @@ static int mpage_map_one_extent(handle_t *handle, struct mpage_da_data *mpd)
>>  
>>  	dioread_nolock = ext4_should_dioread_nolock(inode);
>>  	if (dioread_nolock)
>> -		get_blocks_flags |= EXT4_GET_BLOCKS_UNWRIT_EXT;
>> +		get_blocks_flags |= EXT4_GET_BLOCKS_UNWRIT_EXT |
>> +				    EXT4_GET_BLOCKS_CONVERT_PENDING;
>>  
>>  	err = ext4_map_blocks(handle, inode, map, get_blocks_flags);
>>  	if (err < 0)
> 
> [Severity: High]
> Can a multi-extent folio failure after the first extent is mapped leave
> EXTENT_STATUS_CONVERT_PENDING set on an unlocked folio or convert
> unsubmitted unwritten blocks to written?
> 
> When blocksize < folio_size(folio), mpage_map_and_submit_extent() loops
> across the extents within a single folio before submitting it:
> 
> fs/ext4/inode.c:mpage_process_folio() {
>     ...
> 		if (lblk >= mpd->map.m_lblk + mpd->map.m_len) {
> 			mpd->map.m_len = 0;
> 			mpd->map.m_flags = 0;
> 			io_end_vec->size += io_end_size;
> 
> 			err = mpage_process_page_bufs(mpd, head, bh, lblk);
> 			if (err > 0)
> 				err = 0;
> 			if (!err && mpd->map.m_len && mpd->map.m_lblk > lblk) {
> 				io_end_vec = ext4_alloc_io_end_vec(io_end);
> 				if (IS_ERR(io_end_vec)) {
> 					err = PTR_ERR(io_end_vec);
> 					goto out;
> 				}
>     ...
> }
> 
> After the first unwritten extent in the folio is mapped with
> EXT4_GET_BLOCKS_CONVERT_PENDING and EXT4_IO_END_UNWRITTEN is set on
> io_end, mpage_process_folio() clears BH_Delay and BH_Unwritten on those
> buffers and adds their length to io_end_vec->size before looking for the
> next extent in the folio.
> 
> If ext4_alloc_io_end_vec() fails with -ENOMEM,
> mpage_map_and_submit_extent() jumps to update_disksize without submitting
> the folio, and mpage_release_unused_pages(mpd, false) unlocks the folio
> without starting writeback or clearing the extent status cache.  Similarly,
> if mapping the second extent in the folio hits a non-retryable error and
> jumps to invalidate_dirty_pages, the folio is never submitted for I/O while
> the first extent remains recorded in io_end_vec->size.
> 
> When ext4_do_writepages() then drops io_end, EXT4_IO_END_FAILED is not set,
> so ext4_end_io_end() runs ext4_convert_unwritten_io_end_vec() on the
> unsubmitted range, exposing stale on-disk data and marking it
> EXTENT_STATUS_WRITTEN.
> 

I suppose this issue has been covered by Julian's series "ext4: fix
buffered writeback error handling".

https://lore.kernel.org/linux-ext4/20261130073139.4183184-1-sunjunchao@bytedance.com/

Best Regards
Yi.



















