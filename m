Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029992;
	b=eVB9q2anI1JEfpQ9I5RzN6Yo7ikgOx/dzSbSKM2naqe5CCfBmqRUSdoQgVea5BCp6WAW
	 HBhldsBNKtpd3DtHWhoFIRDI6g0qfYE8KjczTDS+C7GTUQ8TXjgAMNxULSukt5yYkwifz
	 v6iRVCTYX0HFdDqdF6fZuiimlk1mP+xOyFj/mrCLNBuikZUGn9fIqnEGVFfozI3c1EAR6
	 V5ASDXg2USFqpGepg6z8vbpa/nbH0ZnAmXo5Bm9O0VMITsardZCvDsBoPeC4xhHzBalAm
	 NZgnqaj/rBe7cjeu9HAXRv4Mj+2YEo7leJ70nTFHLRL/zZKNzxggUOpT8WSQjYTyF7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029992;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=InP0gawFa4Es14FuyKFwRacG9W2i69aFSEOzwRJJrys=;
	b=bX1vovKFnfyqpSkqdiGXEZ75mDR4lKCM44KPQ2JFV0mMiAe4EYiT7QuuxsCb59mJw614
	 BtEQ8pcOxGuwraY8CWC9l6989j5LIwx5wCuCozJhgZqkwFX6blff2EhSYIjxs75PsnjQP
	 i1bruBpLlLvOtakmVwfaD5pp4sBBp0vUmo00/ydm6ZQbyWws96qWSmdxxrRhzlsvar92R
	 PVN1Tt4znr035u7gisB7Vcogv31G/iVyVFqnX0u3YqV+U+Ty15TkrZuasX3xAU4OYCG1y
	 uO3vU+zmNTRuBGD9+FOTKP1ZRM6HUVD4EWzLZiHckbD8/FOQvNVAArhOzmdfOr04Z3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84325606A33A
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 09:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84325606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jdJFt5nVnz20nK
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 17:12:50 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 274CA40561
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 17:13:03 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgCn5fQePg1rRoKJGQ--.44599S3;
	Mon, 30 Nov 2026 17:13:02 +0800 (CST)
Message-ID: <6fcf49e6-7e04-4fa6-b5c0-d89866548fb1@huaweicloud.com>
Date: Mon, 30 Nov 2026 17:13:01 +0800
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
Subject: Re: [PATCH v4 2/3] ext4: submit mapped buffers after fatal mapping
 errors
To: Julian Sun <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: jack@suse.cz, tytso@mit.edu, adilger.kernel@dilger.ca,
 libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, riteshh@linux.ibm.com
References: <20261130073139.4183184-1-sunjunchao@bytedance.com>
 <20261130073139.4183184-3-sunjunchao@bytedance.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261130073139.4183184-3-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgCn5fQePg1rRoKJGQ--.44599S3
X-Coremail-Antispam: 1UD129KBjvJXoWxXrWfZFWxAF4xXrWkWw1DGFg_yoWrXryDpF
	ZIka43tFWDX3W7Crn7Gw4kCry8Gw4rXr4UuFy3J3W2vF9xGFnYgr4jk3yru3yIyrZ3Ja40
	qF40kr9F9ry7AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUymb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxG
	rwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
	vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IY
	x2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26c
	xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAF
	wI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UpyxiUUUUU=
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 11/30/2026 3:31 PM, Julian Sun wrote:
> When the block size is smaller than the folio size, mapping an earlier
> extent in a folio can succeed before mapping a later extent fails.
> mpage_map_and_submit_extent() submits the mapped buffers after retryable
> mapping errors, but discards them along with the rest of the folio after
> fatal errors. Mapped buffers are also left unsubmitted if allocating an
> io_end_vec for a later extent fails.
> 
> Besides losing dirty data that could still be submitted, this can expose
> stale data with dioread_nolock: the mapped ranges remain in io_end's
> unwritten conversion list and can be converted without their data having
> been submitted.
> 
> A failure to map a later extent does not invalidate the mappings already
> established for earlier buffers. Submit those buffers after a fatal
> mapping error when the filesystem is not in an emergency state. Also
> submit them if allocating an io_end_vec for a later extent fails.
> 
> Buffers still needing mapping remain dirty for a later writeback attempt.
> Preserve their extent status entries and delayed allocation reservations,
> and invalidate only the unused folios after the partially submitted folio
> on fatal errors. If a later attempt encounters a fatal mapping error
> before making progress, the existing invalidation path can discard the
> folio.
> 
> Suggested-by: Zhang Yi <yi.zhang@huaweicloud.com>
> Fixes: c8cc88163f40 ("ext4: Add support for blocksize < pagesize in dioread_nolock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>  fs/ext4/inode.c |   43 ++++++++++++++++++++++++-------------------
>  1 file changed, 24 insertions(+), 19 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 407a60ac6b85..ee51b12e31af 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -2607,6 +2607,7 @@
>  	int progress = 0;
>  	ext4_io_end_t *io_end = mpd->io_submit.io_end;
>  	struct ext4_io_end_vec *io_end_vec;
> +	bool fatal = false;
>  
>  	io_end_vec = ext4_alloc_io_end_vec(io_end);
>  	if (IS_ERR(io_end_vec))
> @@ -2617,8 +2618,10 @@
>  		if (err < 0) {
>  			struct super_block *sb = inode->i_sb;
>  
> -			if (ext4_emergency_state(sb))
> -				goto invalidate_dirty_pages;
> +			if (ext4_emergency_state(sb)) {
> +				*give_up_on_write = true;
> +				return err;
> +			}
>  			/*
>  			 * Let the uper layers retry transient errors.
>  			 * In the case of ENOSPC, if ext4_count_free_blocks()
> @@ -2626,18 +2629,7 @@
>  			 */
>  			if ((err == -ENOMEM) || (err == -EAGAIN) ||
>  			    (err == -ENOSPC && ext4_count_free_clusters(sb))) {
> -				/*
> -				 * We may have already allocated extents for
> -				 * some bhs inside the folio, issue the
> -				 * corresponding data to prevent stale data.
> -				 */
> -				if (progress) {
> -					if (mpage_submit_partial_folio(mpd,
> -								       partial_folio_end))
> -						goto invalidate_dirty_pages;
> -					goto update_disksize;
> -				}
> -				return err;
> +				break;
>  			}
>  			ext4_msg(sb, KERN_CRIT,
>  				 "Delayed block allocation failed for "
> @@ -2651,9 +2643,8 @@
>  				 "be lost\n");
>  			if (err == -ENOSPC)
>  				ext4_print_free_blocks(inode);
> -		invalidate_dirty_pages:
> -			*give_up_on_write = true;
> -			return err;
> +			fatal = true;
> +			break;
>  		}
>  		progress = 1;
>  		/*
> @@ -2662,10 +2653,24 @@
>  		 */
>  		err = mpage_map_and_submit_buffers(mpd);
>  		if (err < 0)
> -			goto update_disksize;
> +			break;
>  	} while (map->m_len);
>  
> -update_disksize:
> +	if (err < 0) {
> +		/*
> +		 * We may have already allocated extents for some bhs inside
> +		 * the folio, issue the corresponding data to prevent stale
> +		 * data.
> +		 */
> +		if (progress && mpage_submit_partial_folio(mpd, partial_folio_end))
> +			fatal = true;
> +
> +		if (fatal)
> +			*give_up_on_write = true;
> +		if (!progress)
> +			return err;
> +	}
> +
>  	/*
>  	 * Update on-disk size after IO is submitted.  Races with
>  	 * truncate are avoided by checking i_size under i_data_sem.

