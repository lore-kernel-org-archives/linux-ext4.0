Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869117;
	b=OnOWBMuH+sG+DxHdtHDQ8OvZo7cP6wCJkHkXy3y7xYmjRg1AB3rx/ozu9JGY5X+k5j/r
	 /nI5rsAlDJn6mgV8KvdnUvkCMHp1PpjXbLsDifQ5giXxD2/ercpGyd0qlJ5vbQk3Z+ZQ3
	 5zYlIKCvhGjROMbzkWjFU1pCHhebSrWOwWz65ck4O6ctsa54cTAZ+mPewgLF6GVWUm0rb
	 ApW+kVNXG2xs7kIHzDG/7KmBkZfpLo+AFOfqG5a74+TqkhOdkg2m1T2POsl+/DlO/Usn4
	 js0mQnKMn/Nu3849h0WZjwqxCEgWHSgi1ykHJwlZaQZE8tvPlRzRRuvkHOjgS42aBNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869117;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UXzeNME9gIWdVbkUjXef7jz0yFlppMA4O8FNxpkVWmI=;
	b=C1qi8BLANDdKvlMF0FYx641trrZ5aqlXqSzGiYhxkkO6Z/mSnIod/DcnfLFsW3VoUcsr
	 8fJdop/ipl3MUKRjl+gVZ4tZfWFZ5WFhqqNPGtyKoEQ20YTR6plLWzuVClcWtqAeh3zcr
	 hMmlkWTnwhlyBrD8YOacUCYDC0sx3M2WD7WLVAmUOK39o4kRb67fB6lmuYLK87w/7gNQQ
	 GsdAG27NPMw3aexkFZj/ygR6UiZkOp6igMkqK33Ew51XM+8rR7dgZjwDyUyAM59VelM0c
	 /2GW6V5l3djjKrRXwmOiEC6yH9jPZVM6oi5PQF9gVboJKEytXfCf4v9NEcdAChD8aNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEF6606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 02:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jlGZW1BbDz1yhM
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 10:17:55 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 1118B40574
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 10:18:25 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgCXzZTaCxprScLsAQ--.6839S3;
	Thu, 10 Dec 2026 10:18:24 +0800 (CST)
Message-ID: <d8263c1e-ef72-49ac-8f2f-32d0e61a806d@huaweicloud.com>
Date: Thu, 10 Dec 2026 10:18:02 +0800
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
Subject: Re: [PATCH] ext4: add missing REQ_META flags for metadata I/O
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca,
 libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com,
 ritesh.list@gmail.com, harshadshirwadkar@gmail.com, yinxin.x@bytedance.com
References: <20261208072710.684977-1-sunjunchao@bytedance.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261208072710.684977-1-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgCXzZTaCxprScLsAQ--.6839S3
X-Coremail-Antispam: 1UD129KBjvJXoWxGF4xZFWxCr47Wryktw13urg_yoW5tr15pF
	Z0kasYyrykZF1q9Fs3uF1UXr1xWw43Ka1DWFs3G345urWYqFnagF13Ka4xCF4UXr4fWF4a
	qF4Ut34xCw48WrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkEb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07UAwI
	DUUUUU=
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/8/2026 3:27 PM, Julian Sun wrote:
> Several ext4 metadata I/O paths still submit reads or writes without
> REQ_META. Under a low cgroup I/O limit, blk-throttle can queue these
> requests and stall journal commits or filesystem-wide updates:
> 
> - ext4_sb_breadahead_unmovable(): __ext4_get_inode_loc() locks
>   neighboring inode table buffers before submitting readahead. If
>   blk-throttle queues them, another task calling
>   ext4_reserve_inode_write() while holding a journal handle will block
>   on lock_buffer(), stalling journal commit.
>   ext4_read_block_bitmap_nowait() already uses REQ_META | REQ_RAHEAD
>   for bitmap prefetch.
> - ext4_get_branch(): reads indirect blocks under i_data_sem, or
>   directly while holding a journal handle on write/truncate paths,
>   leaving journal commit waiting on throttled reads.
> - ext4_get_bitmap(): reads new group bitmaps during online resize
>   while holding a journal handle from ext4_flex_group_add().
> - ext4_commit_super(): writes the primary superblock directly without
>   REQ_META if sbh was not dirtied through ext4_handle_dirty_metadata().
>   In ext4_freeze(), this runs under jbd2_journal_lock_updates(),
>   blocking all filesystem updates.
> 
> Mark these I/Os with REQ_META so blk-throttle dispatches them promptly
> while still charging them to the issuing cgroup.
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>  fs/ext4/indirect.c | 2 +-
>  fs/ext4/resize.c   | 2 +-
>  fs/ext4/super.c    | 5 +++--
>  3 files changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ext4/indirect.c b/fs/ext4/indirect.c
> index fd6d60f0323d..7865cacc1968 100644
> --- a/fs/ext4/indirect.c
> +++ b/fs/ext4/indirect.c
> @@ -170,7 +170,7 @@ static Indirect *ext4_get_branch(struct inode *inode, int depth,
>  		}
>  
>  		if (!bh_uptodate_or_lock(bh)) {
> -			if (ext4_read_bh(bh, 0, NULL, false) < 0) {
> +			if (ext4_read_bh(bh, REQ_META, NULL, false) < 0) {
>  				put_bh(bh);
>  				goto failure;
>  			}
> diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
> index 8bc79819ef16..41f7f3bcd6c3 100644
> --- a/fs/ext4/resize.c
> +++ b/fs/ext4/resize.c
> @@ -1297,7 +1297,7 @@ static struct buffer_head *ext4_get_bitmap(struct super_block *sb, __u64 block)
>  	if (unlikely(!bh))
>  		return NULL;
>  	if (!bh_uptodate_or_lock(bh)) {
> -		if (ext4_read_bh(bh, 0, NULL, false) < 0) {
> +		if (ext4_read_bh(bh, REQ_META, NULL, false) < 0) {
>  			brelse(bh);
>  			return NULL;
>  		}
> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04..c5036ae57d56 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -317,7 +317,8 @@ void ext4_sb_breadahead_unmovable(struct super_block *sb, sector_t block)
>  
>  	if (likely(bh)) {
>  		if (trylock_buffer(bh))
> -			ext4_read_bh_nowait(bh, REQ_RAHEAD, NULL, false);
> +			ext4_read_bh_nowait(bh, REQ_META | REQ_RAHEAD, NULL,
> +					    false);
>  		brelse(bh);
>  	}
>  }
> @@ -6472,7 +6473,7 @@ static int ext4_commit_super(struct super_block *sb)
>  	}
>  	/* Clear potential dirty bit if it was journalled update */
>  	clear_buffer_dirty(sbh);
> -	bh_submit(sbh, REQ_OP_WRITE | REQ_SYNC |
> +	bh_submit(sbh, REQ_OP_WRITE | REQ_SYNC | REQ_META |
>  		  (test_opt(sb, BARRIER) ? REQ_FUA : 0), bh_end_write);
>  	wait_on_buffer(sbh);
>  	if (buffer_write_io_error(sbh)) {

