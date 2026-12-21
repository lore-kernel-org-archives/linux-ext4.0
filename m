Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839488;
	b=BavVlcEzoijVOnJZtZBSJXcTrVtMHl7g2bx7bILstKsNvNUuGgkjP9lYCDDGgR/Tmq+l
	 HUZArjnPN6OuiMEOddF85erIx+ggAm8TH3iss7p5SlP5be7mkop0Fq6MnY5CxI7mliWrV
	 fYwgjaMdyBAwxWig9hheg41uCf/55OVi966UFBFIshM/Hz20pk2Tt/FBdmMmQLMxG0LJU
	 8dghUBSPp0S23lXGuVYgvUYTOiAM4yGcaLkLWkLhS7iKLjyeXWgRHEzvP7Ouy+22M9+oV
	 zh88hlzYOA8ntjzOGb6xi3KrJzhPxQ2/RJHVI/mP90RY/r0YELmhYnWBRWtR6myRTfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839488;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PQcFqklBlxgJoQcHOac8EI3NvfXLjTo4eUppFpd5Uo0=;
	b=u12fM3OecELovuHGDCiKAP9X6wb60MdIEEnBX1khE8XTMxEcBKi4CxLtKLJ3OpfyTKla
	 nRki9WsUA9iTWePjcW7P+N9tBsnDdn+QH8y/f+LMGK/KO9I0gGxy61Mkkf9I/wBRJEYlA
	 Wz6gajP9gn+3sE/istTiIY4dBx0GhXj4VcGhUvVGeVcRJCGcM5bV3fsUqnFlJv5FXbteW
	 WR35PEbo1H8GQc8+37qdc5Ythkh90NCrbmxo7u6bMoJaa8YvGIi3CidKc3s79hUlT4Ky3
	 t2jHWYMffC7NxqDTgPwaZaC0N+NGFfwMMyIRXPHvS9VGFXwls8fW42cB3XITkkUHaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA98606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 07:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jt9RF0CL2z205R
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 15:50:33 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 35BFD4095F
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 15:51:23 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgD33pV52ihrg3GzBw--.36715S3;
	Mon, 21 Dec 2026 15:51:23 +0800 (CST)
Message-ID: <38787286-8a0b-4cef-a79d-6e4d8e5e0928@huaweicloud.com>
Date: Mon, 21 Dec 2026 15:51:21 +0800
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
Subject: Re: [PATCH v2 3/3] ext4: clear dirty folios in
 ext4_iomap_writepages() on shutdown
To: Julian Sun <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: ritesh.list@gmail.com, ojaswin@linux.ibm.com, jack@suse.cz,
 libaokun@linux.alibaba.com, adilger.kernel@dilger.ca, tytso@mit.edu
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
 <20261219042308.106000-4-sunjunchao@bytedance.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261219042308.106000-4-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgD33pV52ihrg3GzBw--.36715S3
X-Coremail-Antispam: 1UD129KBjvJXoWxCF45Zr17GryfKw4rCw1kuFg_yoW5GFW5pr
	Z0kF1DAr1vqr929rsava47XryY93WxCrWUGFy3Wan8Zrn8WFyFgayjk3WYvr1IkrZ3ZrW5
	XF40kFyDCa17ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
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

On 12/19/2026 12:23 PM, Julian Sun wrote:
> Like ext4_writepages(), ext4_iomap_writepages() currently returns -EIO
> immediately on EXT4_FLAGS_SHUTDOWN without clearing pre-existing dirty
> folios, bypassing iomap's standard writeback-failure cleanup.
> 
> On forced shutdown, only return early when the mapping has no dirty
> folios, letting iomap_writepages() run its standard error path to
> discard dirty state and delayed allocations (matching XFS).
> EXT4_FLAGS_EMERGENCY_RO continues to return early without discarding
> dirty folios.
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
> Reviewed-by: Jan Kara <jack@suse.cz>

Hi Julian,

This overall looks good to me. I just have one question.

> ---
>  fs/ext4/inode.c | 17 ++++++++++++++---
>  1 file changed, 14 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index d4fa1e12a8ca..f0da4c2bc399 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4648,9 +4648,18 @@ static int ext4_iomap_writepages(struct address_space *mapping,
>  		.ops = &ext4_writeback_ops,
>  	};
>  
> +	/*
> +	 * On forced shutdown, reads already return -EIO so dirty folios cannot
> +	 * be read out for backup; let iomap_writepages() discard them so they
> +	 * can be reclaimed. Under EMERGENCY_RO, keep them pinned for recovery.
> +	 */
>  	ret = ext4_emergency_state(sb);
> -	if (unlikely(ret))
> -		return ret;
> +	if (unlikely(ret)) {
> +		if (!ext4_forced_shutdown(sb) ||
> +		    !mapping->nrpages ||
> +		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
> +			return ret;
> +	}
>  
>  	/*
>  	 * Submit the pending zeroed EOF block range if the entire
> @@ -4665,11 +4674,13 @@ static int ext4_iomap_writepages(struct address_space *mapping,
>  	 */
>  	if (!ext4_inode_buffered_iomap(inode)) {
>  		ext4_writepages_up_read(sb, alloc_ctx);
> -		return 0;
> +		return ret;
>  	}
>  
>  	trace_ext4_writepages(inode, wbc);
>  	ret = iomap_writepages(&wpc);
> +	if (!ret)
> +		ret = ext4_emergency_state(sb);

Why do we need this change? As I understand it, if
ext4_iomap_writeback_range() encounters a dirty folio and the filesystem
has already been forcibly shut down, the EIO error code can be
propagated out. If iomap_writepages() does not actually process the
dirty folio for various reasons, returning 0 here should also be fine.

It seems there is no requirement that the writeback interface must
return an error code once the filesystem enters emergency mode. Am I
missing something?

Thanks,
Yi.

>  	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
>  	ext4_writepages_up_read(sb, alloc_ctx);
>  

