Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029910;
	b=QLlb1TiqBKDxOgjXR40GfKFPs92pqvaPLgOV52T/uVXUgkukRAIoVVopf17tMFAUtPzc
	 efkHF1JxcC/z+dj6gmfcX2GbZL+IO/KQfye3JRO0Tisog1xfoAnqTmMK3WbsssIuyqsLe
	 d8ec5DKpZ9petLmz3S3bBevAUumaRWqNKFFzObbOo/VLaaJXPcuSewgTW93bIhZ/zpbXd
	 iSa5TY/mzSFQmvd8+qfExlp/5zc6FEyd7CD8IXUGI/P3QO9MWiuboaKgGKLHqfg6GYp3E
	 yT+fb8Oz1kLOVjO5BiWY5PuKfJbpnu6swe7cHnUTQXeX4u6Pn/pSzm0eex4xWwUU2MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029910;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bCztSXwXxAlUD/NVOfmuZkgxr181iZ5SauK655DSya8=;
	b=nMxBtwbwF4iaXg/xe9OuI1/jLWUq4V/b0ffg8wej+uLFRSlSx3mB/0+XFNgwBWFwz/By
	 DktgxgH5P3BeOiDyA2fagsmuWwbaiRt0s/ltwwSxP2wYrrtZRphE95yBMFOg14Gn2QrKp
	 2ZezHexY6IaTvSuInUdPwlczUUU4qwpMrjtZD155d+AWMeZRPq5mkPKuAxRA21dTXQOna
	 r+Xkh+9a9Owt5MntZ5ZhFzQNsPC3DFLGhHqBooEmNbGC9dK/a50WVzSSrL8GpubiUNq/c
	 MRGUYuVQxY8LZk/gQhShLOp8Z5IW/qJXN53ER/Zlp7ePDTDA29UKN5jc7EcmA/ALvGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA494606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 09:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA494606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jdJDH1cGlz20L5
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 17:11:27 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 8A5C140561
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 17:11:39 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgCn5fTJPQ1rrmCJGQ--.44580S3;
	Mon, 30 Nov 2026 17:11:39 +0800 (CST)
Message-ID: <ec9bad83-b9a7-447a-9716-852dd6f1b686@huaweicloud.com>
Date: Mon, 30 Nov 2026 17:11:37 +0800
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
Subject: Re: [PATCH v4 1/3] ext4: fix a race between partial writeback and
 truncation
To: Julian Sun <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: jack@suse.cz, tytso@mit.edu, adilger.kernel@dilger.ca,
 libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, riteshh@linux.ibm.com
References: <20261130073139.4183184-1-sunjunchao@bytedance.com>
 <20261130073139.4183184-2-sunjunchao@bytedance.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261130073139.4183184-2-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgCn5fTJPQ1rrmCJGQ--.44580S3
X-Coremail-Antispam: 1UD129KBjvJXoW3Gry7WFW5Ww4fCw47XFWxtFb_yoW3JF4UpF
	W7K39xuF4DJw4a9rn3CF4DZwn2v3s3Jr4UJF47GasxJFn8KF18KF1jgas0vF45Xr97AFW8
	ZF4jyryDWF18AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUyvb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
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

On 11/30/2026 3:31 PM, Julian Sun wrote:
> After a retryable mapping error, mpage_submit_partial_folio() submits the
> mapped buffers, advances start_pos into the folio and unlocks it.
> mpage_release_unused_pages() subsequently looks up the remaining range
> and skips the partial folio by comparing its position with start_pos.
> 
> Once unlocked, the folio can be truncated and replaced by smaller folios.
> A replacement at or beyond start_pos passes the position check even
> though writeback does not own its lock. Cleanup can then hit the locked
> folio assertion or unlock a folio held by another task.
> 
> The race was reproduced reliably using local code instrumentation to
> widen the race window, triggering BUG_ON(!folio_test_locked(folio)) in
> mpage_release_unused_pages().
> The issue could no longer be reproduced after applying this patch.
> 
> On this retryable error path, cleanup only needs to unlock unused folios.
> The partial folio has already been unlocked. Its buffers still needing
> mapping remain dirty, and ext4_bio_write_folio() redirties the folio for a
> later writeback attempt. The existing code therefore intends to leave
> it alone. Any new folios inserted into the same range were not locked by
> this writeback operation and must also be excluded. The following unused
> folios still need their locks released.
> 
> Record the end of the partially submitted folio before unlocking it,
> and start cleanup at that offset.
> 
> Fixes: ded2d726a304 ("ext4: fix stale data if it bail out of the extents mapping loop")
> Cc: stable@vger.kernel.org
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Thank you for the update. This looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>  fs/ext4/inode.c |   50 +++++++++++++++++++++++++++++++++++++-------------
>  1 file changed, 37 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index e3129353d4ed..407a60ac6b85 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -1824,23 +1824,34 @@
>  	unsigned int journalled_more_data:1;
>  };
>  
>  static void mpage_release_unused_pages(struct mpage_da_data *mpd,
> -				       bool invalidate)
> +				       bool invalidate,
> +				       loff_t partial_folio_end)
>  {
>  	unsigned nr, i;
>  	pgoff_t index, end;
>  	struct folio_batch fbatch;
>  	struct inode *inode = mpd->inode;
>  	struct address_space *mapping = inode->i_mapping;
> +	/*
> +	 * Cleanup can race with truncation after mpage_submit_partial_folio()
> +	 * unlocks the folio. Skip its entire range to avoid touching replacement
> +	 * folios whose locks we do not own.
> +	 */
> +	loff_t release_start = max(mpd->start_pos, partial_folio_end);
>  
>  	/* This is necessary when next_pos == 0. */
>  	if (mpd->start_pos >= mpd->next_pos)
>  		return;
>  
> +	/* A partially submitted folio may need another writeback pass. */
>  	mpd->scanned_until_end = 0;
> +	if (release_start >= mpd->next_pos)
> +		return;
> +
>  	if (invalidate) {
>  		ext4_lblk_t start, last;
> -		start = EXT4_B_TO_LBLK(inode, mpd->start_pos);
> +		start = EXT4_B_TO_LBLK(inode, release_start);
>  		last = mpd->next_pos >> inode->i_blkbits;
>  
>  		/*
> @@ -1853,7 +1864,7 @@
>  	}
>  
>  	folio_batch_init(&fbatch);
> -	index = mpd->start_pos >> PAGE_SHIFT;
> +	index = release_start >> PAGE_SHIFT;
>  	end = mpd->next_pos >> PAGE_SHIFT;
>  	while (index < end) {
>  		nr = filemap_get_folios(mapping, &index, end - 1, &fbatch);
> @@ -1862,7 +1873,7 @@
>  		for (i = 0; i < nr; i++) {
>  			struct folio *folio = fbatch.folios[i];
>  
> -			if (folio_pos(folio) < mpd->start_pos)
> +			if (folio_pos(folio) < release_start)
>  				continue;
>  			if (folio_next_index(folio) > end)
>  				continue;
> @@ -2523,7 +2534,8 @@
>   * This is used to submit mapped buffers in a single folio that is not fully
>   * mapped for various reasons, such as insufficient space or journal credits.
>   */
> -static int mpage_submit_partial_folio(struct mpage_da_data *mpd)
> +static int mpage_submit_partial_folio(struct mpage_da_data *mpd,
> +				      loff_t *partial_folio_end)
>  {
>  	struct inode *inode = mpd->inode;
>  	struct folio *folio;
> @@ -2544,13 +2556,17 @@
>  
>  	mpage_submit_folio(mpd, folio);
>  	/*
> -	 * Update start_pos to prevent this folio from being released in
> -	 * mpage_release_unused_pages(), it will be reset to the aligned folio
> -	 * pos when this folio is written again in the next round. Additionally,
> +	 * Update start_pos to the mapped boundary. It will be reset to the aligned
> +	 * folio pos when this folio is written again in the next round. Additionally,
>  	 * do not update wbc->nr_to_write here, as it will be updated once the
>  	 * entire folio has finished processing.
> +	 *
> +	 * Once unlocked, the folio can be removed from the page cache and
> +	 * replaced. Record partial_folio_end before unlocking it so that
> +	 * mpage_release_unused_pages() skips its entire range.
>  	 */
>  	mpd->start_pos = pos;
> +	*partial_folio_end = folio_next_pos(folio);
>  	folio_unlock(folio);
>  	folio_put(folio);
>  	return 0;
> @@ -2565,6 +2581,9 @@
>   * @give_up_on_write - we set this to true iff there is a fatal error and there
>   *                     is no hope of writing the data. The caller should discard
>   *                     dirty pages to avoid infinite loops.
> + * @partial_folio_end - byte offset just past the submitted partial folio.
> + *                      The caller must initialize it to zero; it remains zero
> + *                      if no partial folio is submitted.
>   *
>   * The function maps extent starting at mpd->lblk of length mpd->len. If it is
>   * delayed, blocks are allocated, if it is unwritten, we may need to convert
> @@ -2578,7 +2597,8 @@
>   */
>  static int mpage_map_and_submit_extent(handle_t *handle,
>  				       struct mpage_da_data *mpd,
> -				       bool *give_up_on_write)
> +				       bool *give_up_on_write,
> +				       loff_t *partial_folio_end)
>  {
>  	struct inode *inode = mpd->inode;
>  	struct ext4_map_blocks *map = &mpd->map;
> @@ -2612,7 +2632,8 @@
>  				 * corresponding data to prevent stale data.
>  				 */
>  				if (progress) {
> -					if (mpage_submit_partial_folio(mpd))
> +					if (mpage_submit_partial_folio(mpd,
> +								       partial_folio_end))
>  						goto invalidate_dirty_pages;
>  					goto update_disksize;
>  				}
> @@ -3017,7 +3038,7 @@
>  	}
>  	ret = mpage_prepare_extent_to_map(mpd);
>  	/* Unlock pages we didn't use */
> -	mpage_release_unused_pages(mpd, false);
> +	mpage_release_unused_pages(mpd, false, 0);
>  	/* Submit prepared bio */
>  	ext4_io_submit(&mpd->io_submit);
>  	ext4_put_io_end_defer(mpd->io_submit.io_end);
> @@ -3026,6 +3047,8 @@
>  		goto unplug;
>  
>  	while (!mpd->scanned_until_end && wbc->nr_to_write > 0) {
> +		loff_t partial_folio_end = 0;
> +
>  		/* For each extent of pages we use new io_end */
>  		mpd->io_submit.io_end = ext4_init_io_end(inode, GFP_KERNEL);
>  		if (!mpd->io_submit.io_end) {
> @@ -3070,7 +3093,7 @@
>  		ret = mpage_prepare_extent_to_map(mpd);
>  		if (!ret && mpd->map.m_len)
>  			ret = mpage_map_and_submit_extent(handle, mpd,
> -					&give_up_on_write);
> +					&give_up_on_write, &partial_folio_end);
>  		/*
>  		 * Caution: If the handle is synchronous,
>  		 * ext4_journal_stop() can wait for transaction commit
> @@ -3087,7 +3110,8 @@
>  			mpd->do_map = 0;
>  		}
>  		/* Unlock pages we didn't use */
> -		mpage_release_unused_pages(mpd, give_up_on_write);
> +		mpage_release_unused_pages(mpd, give_up_on_write,
> +					   partial_folio_end);
>  		/* Submit prepared bio */
>  		ext4_io_submit(&mpd->io_submit);
>  

