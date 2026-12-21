Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817401;
	b=fUwyE4T5vtdqRX1lwy/KKXAM766fGcekmpDxpW6GieYYYVJQJXbs+eI2/qjpfYa1moPZ
	 VTTwXJVpcHMbG+mAnG2nKiaAaCEJziUPwlKLJeit/Z4u8lwlueYEqoTjW39ckQ/jO86lY
	 Kq2vyM5/jKHh6IQVEEtulKXjmuqFvmvVFOWT/cszX6Nk3UcjjKeY2SmoJUQbBSb8BaIS0
	 SUUytoHk1GvxG3UCRCTEB5Eb+wwo8jJSegEi7qNgJz0ax5bAwCv+ygDxJCGZnTXPc5A7F
	 JALhiQesgAv0KDPpt9FsXN6Zao5jjn9sUDeBZAdvXzVPqdOL96SPXEnqsspJpLo5Wkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817401;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bJ+5L2niW8SbHUDI21i31NY0q3BJXiT+zpJVux1YDBA=;
	b=3c7T/3h0hCtSO2wXAx8cNzTiwEaONXy3Xdk0LmHGcIEcLe+aJJfZh2KnNl4PxcorcgS0
	 nRj8PRVzQvhJ1bTWDliXvbcKzm0E4QhMq8m0acIqoipr6/Hus3OvTpS1t4j3/YZUXOIGS
	 l48zzANxBtyZK+mNs4LSj8yluLVnfdrHO4frM4nIO0/CertbOhgw65mf+Jpgxc852ARGu
	 ybphu4mEB0Hbw06bAdhbkYfcxoZSbO4FNhwICoeq7QABcN0vIExtepOnDNBHdaUSCZzv8
	 gl9zvgroLAtoGuCXuLwzWV3xCbtBStgfRz56gB6Kb15hO2QDRPxpOooFpGk8NEgBpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEBF606A31A;
	Mon, 21 Dec 2026 01:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jt1GL1v91z1c1Px;
	Mon, 21 Dec 2026 09:42:18 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 797CA40561;
	Mon, 21 Dec 2026 09:43:09 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgCXzZQrhChrxkKRBw--.18464S3;
	Mon, 21 Dec 2026 09:43:09 +0800 (CST)
Message-ID: <cbe3ffac-3481-48f1-8dd6-00c6203e504c@huaweicloud.com>
Date: Mon, 21 Dec 2026 09:43:07 +0800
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
Subject: Re: [PATCH] ext4: sync pending zeroed EOF block before extending
 direct I/O
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani
 <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261219031419.24008-1-fanjingbo1@gmail.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261219031419.24008-1-fanjingbo1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgCXzZQrhChrxkKRBw--.18464S3
X-Coremail-Antispam: 1UD129KBjvJXoWxXF47ZF13GFWruryUGFW8Crg_yoWrJr1xp3
	y5KF1kCryqq34vk3ykXF4UZr1j9a1rW3yUWFZ8Wryjvry5Ww1fKF1jqFy09Fy8ArZ3Xw4j
	qF4q9rZxuw1Yy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUyGb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x
	0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4
	IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0E
	wIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E74
	80Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0
	I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04
	k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7Cj
	xVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU17KsUUUUUU==
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/19/2026 11:14 AM, Jingbo Fan wrote:
> In the iomap buffered I/O path, zeroing an unaligned EOF partial block
> (e.g., during truncate or fallocate) sets
> EXT4_STATE_DISKSIZE_GROW_PENDING so that ext4_update_inode_size() and
> ext4_update_i_disksize() defer advancing i_disksize until the zeroed
> EOF block has been written back.  Operations that create or shift
> written extents past i_disksize (such as collapse_range and
> insert_range) must therefore flush and wait for the pending zeroed EOF
> block first via ext4_iomap_sync_zeroed_eof().
> 
> Extending direct I/O in ext4_dio_write_iter() currently misses this
> synchronization.  iomap_dio_rw() only writes back and waits on the DIO
> range [offset, end), so a pending zeroed EOF block outside that range
> is not awaited (even if writeback asynchronously submits it via
> ext4_iomap_wb_submit_zeroed_eof()).  The direct I/O mapping path in
> ext4_iomap_alloc() may allocate initialized extents beyond EOF, or
> ext4_dio_write_end_io() may convert unwritten extents to written.  If
> the pending EOF bio has not yet completed, ext4_handle_inode_extension()
> sees EXT4_STATE_DISKSIZE_GROW_PENDING set, leaves i_disksize unchanged,
> and still removes the inode from the orphan list.
> 
> After a journal commit and crash recovery, the inode has an initialized
> extent beyond i_size (reported by e2fsck as an i_size mismatch), and a
> subsequent extending truncate exposes those bytes instead of zeros.  For
> O_DIRECT|O_SYNC writes, the syscall also returns before i_disksize is
> updated on disk, losing the extended file size across a crash.
> 
> Fix this by calling ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX) in
> ext4_dio_write_iter() when extend is true, before starting the orphan
> transaction.  At that point exclusive inode_lock() is already held, no
> journal handle is active, and IOCB_NOWAIT has already been rejected in
> ext4_dio_write_checks().
> 
> Fixes: ee6539fc9eb0 ("ext4: defer i_disksize update while DISKSIZE_GROW_PENDING is set")
> Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>

Thank you for the fix. This makes sense to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>  fs/ext4/file.c  | 10 ++++++++++
>  fs/ext4/inode.c |  2 +-
>  2 files changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index fbe55721f..42809646e 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c
> @@ -661,6 +661,16 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
>  	count = ret;
>  
>  	if (extend) {
> +		/*
> +		 * Persist any pending zeroed EOF block before allocating or
> +		 * converting written extents past i_disksize, so that
> +		 * ext4_handle_inode_extension() can advance i_disksize before
> +		 * removing the inode from the orphan list.
> +		 */
> +		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
> +		if (ret)
> +			goto out;
> +
>  		handle = ext4_journal_start(inode, EXT4_HT_INODE, 2);
>  		if (IS_ERR(handle)) {
>  			ret = PTR_ERR(handle);
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d856..1e43d4177 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4973,7 +4973,7 @@ static int ext4_block_zero_range(struct inode *inode,
>   *    Defer the update. The file size will be updated to i_size by the
>   *    end_io handler once the ongoing pending I/O completes.
>   *
> - *  - Insert range and collapse range operations:
> + *  - Insert range, collapse range, and extending direct I/O operations:
>   *    Wait synchronously for the relevant I/O to complete before updating
>   *    i_disksize.
>   */

