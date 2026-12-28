Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439132;
	b=siDBTe1njACvmH+7fcZZrQt0TaG77AL9AGM9OQY0pvULyF6lM54ilC3Eri7C+/cNV4CU
	 /dpaxwkqVIOxSvS5Qyxkwkv87cFlqu7Ip3bJoKGAZdj8lC6vsl6qwkmAS+mr1K2XzbPte
	 7k0yOe8thzGZTljria/+rWL+o9/aNEcWlvAklAsLMKAKMdH3ZzNqB/K9kXqjcjK+9p5Dl
	 BxiWmbTr+FqlY2rPxalW+c1+b9i+yGqgY8/Ahqvl0MR+/MCVfQ/ZGImuiVGW6wyWBvtn3
	 j4FBgAUWe5olQHcjhUIp5nGR3HhJR84u2bHg0TaiVIDlfEgcmCct0GUZyxNdwFzUcsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439132;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=djPKM28ve80vj/6EaCFn8AUWQecMw5/zjfddGf8hcPg=;
	b=kK0g7eusx/smcy8TOjmiMYStk8hmILoT/tlbeUK1mGhWJjR+8EFpWdk6FEYaFxsBtPdt
	 sOHh2hoMXgJY3+AH1XUVqeoek1OYC24o7MzG9t1YDCXCPfXtnd755VFLVQRtlIqKjaxkQ
	 7jCKiJw3HNlpa2tVSriG4T+4E188FVvpDYfE2ll5MuKzyk8h2sHKjZXNgSkr6AWamQt2+
	 clzpOy/jqicdvL2MSew+r9w0xJZN6sO9BEvWcMKH0AEHoJ9ZmC8fa41pBRUqowdX4zges
	 BgRpPUxZ4CfUFTY9pkkHALvhvb7zRzucdkIP2LPRV2Z6EXKIc4nufcC3u2gznE6K3zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F186E606A31F;
	Mon, 28 Dec 2026 06:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F186E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jyRCf0TgFz1c01f;
	Mon, 28 Dec 2026 14:25:18 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 139FE4056D;
	Mon, 28 Dec 2026 14:25:21 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnUZjPADJroWxLCw--.40271S3;
	Mon, 28 Dec 2026 14:25:20 +0800 (CST)
Message-ID: <32f4015c-307f-42a8-9815-69b22174cb3a@huaweicloud.com>
Date: Mon, 28 Dec 2026 14:25:19 +0800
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
Subject: Re: [PATCH] ext4: sync pending zeroed EOF block before WRITE_ZEROES
 extent conversion
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261226054328.55281-1-fanjingbo1@gmail.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261226054328.55281-1-fanjingbo1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgBnUZjPADJroWxLCw--.40271S3
X-Coremail-Antispam: 1UD129KBjvJXoWxXF47ur1fJr48WryDuFyUWrg_yoW5trWDp3
	yjkr15Grn7Ga40k3s7XF18KF18u3WrXw4UCrW2gr18ZFZ8Xr1xKF12qFy8uFyvvrs5Ga1j
	qF4UK393C3W8ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAK
	I48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7
	xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xII
	jxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw2
	0EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x02
	67AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUF1v3UUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/26/2026 1:43 PM, Jingbo Fan wrote:
> In the iomap buffered I/O path, zeroing an unaligned EOF partial block
> (e.g., via ext4_block_zero_eof() during truncate, fallocate, or zero
> range) can set EXT4_STATE_DISKSIZE_GROW_PENDING so that
> ext4_update_inode_size() defers advancing i_disksize until the zeroed
> EOF block is written back.  Operations that place written extents beyond
> i_disksize must therefore sync the pending zeroed EOF block first via
> ext4_iomap_sync_zeroed_eof().
> 
> ext4_alloc_file_blocks() misses this synchronization when called with
> EXT4_GET_BLOCKS_CREATE_ZERO (FALLOC_FL_WRITE_ZEROES) and a non-zero
> new_size.  In that path, ext4_alloc_file_blocks() zeroes newly allocated
> (or existing unwritten) blocks beyond i_disksize via
> ext4_issue_zeroout(), adds the inode to the orphan list, converts those
> blocks to written extents, calls ext4_update_inode_size(), and then
> removes a linked inode from the orphan list.  If
> EXT4_STATE_DISKSIZE_GROW_PENDING is set (either by ext4_block_zero_eof()
> in the same call, by a prior extending truncate/fallocate, or by the
> unaligned preallocation pass in ext4_zero_range()),
> ext4_update_inode_size() leaves i_disksize unchanged (whether or not
> i_size already covers the range), and ext4_orphan_del() still drops the
> orphan entry.
> 
> If the journal commits before the pending EOF folio writes back and the
> system crashes, recovery leaves written extents beyond on-disk i_size
> with no orphan entry, causing e2fsck to report an i_size mismatch.
> 
> Sync any pending zeroed EOF block via ext4_iomap_sync_zeroed_eof() in
> ext4_alloc_file_blocks() when alloc_zero && new_size before entering
> the allocation and extent-conversion loop.  At that point inode_lock()
> is held and no journal handle is active.  Writeback-failure recovery of
> the pending EOF block is outside the scope of this fix.
> 
> Discovered and verified with a KVM NVMe Write Zeroes power-cut harness
> on mainline (e2fsck -fn exit 4 -> exit 0 across 3 trials
> after kernel journal replay) and GCC/Clang W=1 (=y and =m) builds.
> 
> Fixes: ee6539fc9eb0 ("ext4: defer i_disksize update while DISKSIZE_GROW_PENDING is set")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>

Thanks for the fix! I think ext4_iomap_sync_zeroed_eof() should be moved
into the outer caller along with the preceding ext4_block_zero_eof(),
but as a standalone fix, this is good enough.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>


> ---
>  fs/ext4/extents.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261e..ccc92fa71 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -4685,6 +4685,19 @@ static int ext4_alloc_file_blocks(struct file *file, loff_t offset, loff_t len,
>  			return ret;
>  	}
>  
> +	/*
> +	 * When zeroing and converting blocks to written extents beyond
> +	 * i_disksize, ext4_update_inode_size() must be able to advance
> +	 * i_disksize before removing the inode from the orphan list.
> +	 * Sync any pending zeroed EOF block first so that
> +	 * EXT4_STATE_DISKSIZE_GROW_PENDING does not defer the update.
> +	 */
> +	if (alloc_zero && new_size) {
> +		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
> +		if (ret)
> +			return ret;
> +	}
> +
>  retry:
>  	while (len_lblk) {
>  		/*

