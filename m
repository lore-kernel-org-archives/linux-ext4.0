Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368687;
	b=Vch69bdnhXVfYb9dgDgGMQh4Tmtt9p8VxOVJUv2Apw0YF1bK0+uqRbvig1yekAkJoldh
	 m3z63u/98sLuy/4rUK845oHsuJPpi355ZsoPN5xuFnjV6jQqUYkqIEKGb6YKaYihEB86V
	 sunwuTL5e3G2L9vjLCtkMQo00KnVuLB8O8dKY/R9gzI/Z2r9LYft3ulYlHCwpBA81SBZ2
	 GZjxP8lKNqOLfWdzUvgDG75bJ92Twh4HK22L6cb5a156Twu6PEJrY3vqFcqnxiLU7Leet
	 jGVC1n4vX5XmE+QQ4NGL+9W7fUdsmx6rpySACFc+Aj/a86akdkX8Xvl9sOeP2GOt6dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368687;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gkrz9TsnrNCRS+mG+w7robrhpYFw7MAZAUlNKcnyuSM=;
	b=zX2bxsF7sX2Gag7n4c0gbHp01XALXcjACsFQGmxTYGX56Bb4a25VT5FF4SRYpfmnz7+8
	 kyig9hfKkO2fO00nN9TT2Cs/9csixiu9vgZstfooe4VggoOShAwFOI0374ITYAVaGTkCK
	 hdcDrcE+XkIxiv6/4pdGS4w+4OHQbgKTqWwc+e8B1jxJEAGP4rDQa3L43mrRLMSXM2KwY
	 iBovuQC0QSXUVsGiE9+23tS6Qx3GM3Bb5hYcjqMcGsg/j8wnm5M0K9qL7UO0fvoDQmOPV
	 TWlrxYf3G00VRK3j50IshDyuriyTNWkVbQnsKlBQxLFvneuLgFfhX0qrCIs0Hg7KBnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED0D606A322;
	Fri,  4 Dec 2026 07:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED0D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jgjW33fBwz1yHN;
	Fri,  4 Dec 2026 15:17:35 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id E5DD640561;
	Fri,  4 Dec 2026 15:17:54 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgCn5fQeaRJrdV2SGw--.64118S3;
	Fri, 04 Dec 2026 15:17:51 +0800 (CST)
Message-ID: <29b0a318-2f29-4c02-ba30-7c92c9130c76@huaweicloud.com>
Date: Fri, 4 Dec 2026 15:17:49 +0800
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
Subject: Re: [PATCH v4 2/2] ext4: punch hole beyond i_size
To: Ding Feng <dingf3ng@gmail.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, jack@suse.cz,
 libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, ritesh.list@gmail.com,
 hughd@google.com, david@fromorbit.com, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203141536.52700-1-dingf3ng@gmail.com>
 <20261203141536.52700-3-dingf3ng@gmail.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261203141536.52700-3-dingf3ng@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgCn5fQeaRJrdV2SGw--.64118S3
X-Coremail-Antispam: 1UD129KBjvJXoWxKr4fJF18uF1xAF1UJF1DZFb_yoW7Wr45p3
	9xAF1FkFs29ry8uF4fKw15Xr1Fyws3ur4UWrWj9r15Ar98A3Z2vF1DKFy8uan2krs3CF10
	vFZ0qr9ruw1UAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUF1
	v3UUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/3/2026 10:15 PM, Ding Feng wrote:
> ext4_punch_hole() returns early when the hole starts at or past i_size,
> and otherwise ends it at the block that holds i_size. Blocks that
> fallocate(FALLOC_FL_KEEP_SIZE) allocated past EOF can therefore never be
> punched out; only a truncate frees them. XFS and tmpfs remove them.
> fallocate(2) says that "within the specified range, partial filesystem
> blocks are zeroed, and whole filesystem blocks are removed
> from the file".
> 
> A 4096-byte file with 1 MiB allocated by FALLOC_FL_KEEP_SIZE, then
> PUNCH_HOLE|KEEP_SIZE over [4096, 1M), on v7.4-rc5 (x86_64, QEMU):
> 
>    ext4   st_blocks 2048 -> 2048
>    xfs    st_blocks 2048 -> 8
>    tmpfs  st_blocks 2048 -> 8
> 
> Hugh Dickins reported this in 2012 [1]. Allison Henderson's fix removed
> the early return [2], and Lukas Czerner carried it in a later series,
> but it was held back: the LSF 2012 discussion concluded to wait for range
> locks rather than take i_mutex for a punch beyond i_size [3]. Today
> ext4_punch_hole() always runs with the inode lock held.
> 
> Remove extents up to the end of the range. A hole that reaches i_size
> still extends to the end of the block that holds i_size, as before, so
> it frees that block unless it starts inside it. A hole that starts at or
> past i_size neither zeroes partial blocks nor moves i_disksize; one that
> starts below i_size zeroes partial blocks only up to the end of the
> block that holds i_size.
> 
> [1] https://lists.openwall.net/linux-ext4/2012/01/12/3
> [2] https://lists.openwall.net/linux-ext4/2012/01/14/7
> [3] https://lists.openwall.net/linux-ext4/2012/05/16/3
> 
> Reported-by: Hugh Dickins <hughd@google.com>
> Fixes: 2be4751b21ae ("ext4: fix 2nd xfstests 127 punch hole failure")
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Hi Ding Feng,

Thank you for the fix. This overall looks good to me. Two nits below.


> ---
>  fs/ext4/inode-test.c |  2 +-
>  fs/ext4/inode.c      | 33 +++++++++++++++++++++------------
>  2 files changed, 22 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/ext4/inode-test.c b/fs/ext4/inode-test.c
> index 529cab24d..da2b9e7b0 100644
> --- a/fs/ext4/inode-test.c
> +++ b/fs/ext4/inode-test.c
> @@ -3225,7 +3225,7 @@ static void inode_test_punch_hole_and_truncate(struct kunit *test)
>  			      EXTENT_STATUS_WRITTEN, 0);
>  	up_write(&ctx->ei.i_data_sem);
>  
> -	/* 1. Punch past i_size is a no-op */
> +	/* 1. Punch past i_size frees nothing: no block is allocated there */
>  	inode_lock(inode);
>  	err = ext4_punch_hole(dummy_file, 5 * INODE_TEST_BLK_SIZE,
>  			      INODE_TEST_BLK_SIZE);

Could you also add a test case here while you're at it?


> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 866c1d92d..6c7f58083 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -5356,6 +5356,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>  	ext4_lblk_t start_lblk, end_lblk;
>  	loff_t max_end = sb->s_maxbytes;
>  	loff_t end = offset + length;
> +	loff_t zero_end;
>  	handle_t *handle;
>  	unsigned int credits;
>  	unsigned int partial_zeroed = 0;
> @@ -5371,32 +5372,40 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>  	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
>  		max_end = EXT4_SB(sb)->s_bitmap_maxbytes - sb->s_blocksize;
>  
> -	/* No need to punch hole beyond i_size */
> -	if (offset >= inode->i_size || offset >= max_end)
> +	if (offset >= max_end)
>  		return 0;
> -
>  	/*
> -	 * If the hole extends beyond i_size, set the hole to end after
> -	 * the block that contains i_size to save pointless tail block zeroing.
> +	 * A hole that reaches i_size also covers the rest of the block that
> +	 * holds i_size, so it frees that block unless it starts inside it.
>  	 */
>  	if (end >= inode->i_size)
> -		end = round_up(inode->i_size, sb->s_blocksize);
> +		end = max_t(loff_t, end, round_up(inode->i_size, sb->s_blocksize));
>  	if (end > max_end)
>  		end = max_end;
>  	length = end - offset;
> +	/*
> +	 * Blocks past i_size (from FALLOC_FL_KEEP_SIZE) are removed too, but
> +	 * nothing after the block that contains i_size needs zeroing.
> +	 */
> +	zero_end = min_t(loff_t, end, round_up(inode->i_size, sb->s_blocksize));
>  
> -	ret = ext4_update_disksize_before_punch(inode, offset, length);
> -	if (ret)
> -		return ret;
> +	if (offset < inode->i_size) {
> +		ret = ext4_update_disksize_before_punch(inode, offset, length);


Here I'd prefer to just change the if (offset > size) return check in
ext4_update_disksize_before_punch() to if (offset >= size), which looks
like it would also benefit the other caller, zero range.

Thanks,
Yi.

> +		if (ret)
> +			return ret;
> +	}
>  
>  	/* Now release the pages and zero block aligned part of pages*/
>  	ret = ext4_truncate_page_cache_block_range(inode, offset, end);
>  	if (ret)
>  		return ret;
>  
> -	ret = ext4_zero_partial_blocks(inode, offset, length, &partial_zeroed);
> -	if (ret)
> -		return ret;
> +	if (offset < inode->i_size) {
> +		ret = ext4_zero_partial_blocks(inode, offset, zero_end - offset,
> +					       &partial_zeroed);
> +		if (ret)
> +			return ret;
> +	}
>  	/*
>  	 * On the iomap path, partial invalidate of a folio without an ifs
>  	 * leaves sub-block dirty bits uncleared.  Drain writeback before

