Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597725;
	b=F9O9iLYEXtUxSIUDYRJNs2uZA06O6s1FiTPY+icrv8P6PrPvW8Q6RHSL1B6sR3zJdlNH
	 +rlOSXLIIhnU9nftkj4y+OUpZuHqHt4+kq8XlDeVKu141CjLO4VPwHLlzZLxFJC5G2D9C
	 +tQE0NWdeBN1wSTaGm6JwMLEMlp9hfqC5BoCAubAYYqMlD7d13lQMWH58eMGAmkGMy/LX
	 NCL6QIZHasHIwyZcvh9nRtnfNqME57SmUrH3EzI7yxy1cmvmqb+9Or5DkPx1Ii9qZwRmz
	 u0UPvDsrbXMxRaEtm4KJAqXiU/5AFzTs+toy5VNsp4ZDzYnrAaMfxuJpg2istD3ricQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597725;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mXgva56Olt1YR+I8ZTQyH4pOLfQgEyx5P6aHqAWqk4Q=;
	b=c4fL+uKfhqA0ytnXfqDmHNs3PlkFgPVsHkFUbvcd4pXZE8spiizT+vKbrVrPNERkWCrI
	 LSZCemqeJ7hM7uFEqPBacA7uzevb753VQzNtYuo2bDcAF1YdPPvukhYzEN3BiuJkxV6Vu
	 ECSxlZ+ZrNm4bA9rvqCZ/+gg4dcMoLSeGADmBc5tHtaLfItnAf7A0STAwtWIhXMUW5QW5
	 98JuSe7CkDAtzTMXddDjjSRdZ6HJ0O/nTBdG9f+XvV373KwU6u0HWPqYfvSvj934+6W/i
	 4/St9jIp2QXS24x3Jqpfy7xs8cNIF5VWKg/gWTfyPooCnRKK9wJz8hl/Yy9+xWQfnGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QdL0AgjN;
	arc=none smtp.remote-ip=95.215.58.157
Received: from out-157.mta1.migadu.com (out-157.mta1.migadu.com [95.215.58.157])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851F4606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 02:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QdL0AgjN
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aKspFu8YeiDE3e/+iRIcdN2zK8tRy0zFNwlTZHjGnL0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798597721; v=1; x=1799202521;
 b=QdL0AgjN8qmOmM0aE+EkQKGoeHZUcK2wbj0d+5+piZmQ00lql+Ly4c+53Vq0r8Vo7pTFR4hV
 VH+0E5nFiasJ0blNvuvfEvs51Bg1rF6mo+vqfNqBrlFzLb822KCePMT1kc5O+HzU2MLiJ19j+9k
 YsVVjQVCbAHFjfHDrWO+J8b0=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d2ec382b4048c3f6;
	Wed, 30 Dec 2026 02:28:41 +0000
X-Mizu-Trace-ID: d2ec382b4048c3f6
X-Migadu-Flow: FLOW_OUT
Message-ID: <9800f994-6ce1-4420-a60c-0934a4add2ff@linux.dev>
Date: Wed, 30 Dec 2026 10:28:33 +0800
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
Subject: Re: [PATCH] ext4: account buddy cache as kernel file
To: Julian Sun <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, jack@suse.cz,
 ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com,
 harshadshirwadkar@gmail.com, libaokun@linux.alibaba.com
References: <20261208072545.672340-1-sunjunchao@bytedance.com>
Content-Language: en-US
From: libaokun <baokun.li@linux.dev>
In-Reply-To: <20261208072545.672340-1-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/8 15:25, Julian Sun wrote:
> ext4 stores its multiblock allocator's buddy bitmaps in a per-superblock
> internal inode (sbi->s_buddy_cache). This cache is shared across the
> filesystem, bounded by two blocks per block group, and consists of clean,
> reclaimable folios.
> 
> Currently its folios are charged to whichever memcg happens to load a
> block group first, inflating that cgroup's memory usage and risking
> unnecessary memcg reclaim or -ENOMEM under a tight memory.max limit.
> 
> Mark sbi->s_buddy_cache->i_mapping with AS_KERNEL_FILE when creating it
> in ext4_mb_init_backend() so its folios are charged to root_mem_cgroup
> and accounted in NR_KERNEL_FILE_PAGES.
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

> ---
>  fs/ext4/mballoc.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
> index 81a4f45906d3..d91c122e587b 100644
> --- a/fs/ext4/mballoc.c
> +++ b/fs/ext4/mballoc.c
> @@ -3526,6 +3526,7 @@ static int ext4_mb_init_backend(struct super_block *sb)
>  	sbi->s_buddy_cache->i_ino = EXT4_BAD_INO;
>  	EXT4_I(sbi->s_buddy_cache)->i_disksize = 0;
>  	ext4_set_inode_mapping_order(sbi->s_buddy_cache);
> +	set_bit(AS_KERNEL_FILE, &sbi->s_buddy_cache->i_mapping->flags);
>  
>  	for (i = 0; i < ngroups; i++) {
>  		cond_resched();

