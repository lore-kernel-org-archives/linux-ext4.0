Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195738;
	b=shizCBGFBMDnYid8FC7IOLMqT7Iv40eL59RinQcI0IT1juYqBiHhNkKGE1lBWsurXq/F
	 kra+IpvhWUGsPDh0azZmifvtTcbV/RFlUhgF3PPFUSt86oJ3RzbabGa9kZXsJRfKFo+zp
	 Aw4D6Ll7+I2LJwtaEib/HPkgcD0iEfo65rWOsPXTTppD5oeergsRuOsYOKg0UKri6G87t
	 5TSCazpAlJTLiinVyeW8RvM3eMzDoQM30u964AlPC1nZlPxQwJgqbz05EAmIroS+/x/oR
	 dE6GupTDTiwbjxGtbzy6/4JaVyxzMXU45dg/m2MYMXeFXBplSHTBOsOLLpvF5UblYmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195738;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DDdha4paWKijlzEsH+sBDysdC//PWzFA0u+76ykRxDU=;
	b=rWsnvRWU+NH1+4YFO9bu95ynZ8p7mXTkt+wsu5rEzGWOi7sAe5jX3FcMP3LKcZryeU/v
	 kY2mQuHpfbn5VhVQWDudocNPu0f11E6dDyvVKV4+iw1Q9xwRReDQETOb5POe1Q9daj6mG
	 jsUA+M+OSiEaKGIL/H5VxSVuPA5ylCk2ZCwML4VDhV6ZoOa6p3I7ecjl7kofM4+Tv2WRH
	 0ojOzyCy8BmE6bElSIViLA8Eac4uRIuJjGGES1K8K0qfV7PngPi08dFv08dU/C0U2s2wz
	 13RpARiQPu7/u1rSrTrLc62shX2p3bkKdt5fyfjkO3hD5p0+9Heg3CmvebBhqiN+i+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kyZ2guiV;
	arc=none smtp.remote-ip=91.218.175.41
Received: from mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2390C606A31A
	for <linux-ext4@vger.kernel.org>; Wed,  2 Dec 2026 07:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2390C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kyZ2guiV
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BYk4ajGvqyckVeuiId8i/zcSNCUXb6Beqb9/8YlR0eQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796195735; v=1; x=1796800535;
 b=kyZ2guiVsqNOC2FIsFDeCgBdRumRJIv93yexzdpz/WQDfX+bNm7q4nqy5JXM2nmFoZhBdud5
 lpeXWg5s7kY4KqgV5z0g4sjWBkxaATEwcWyvvb9W0idXvcap0fDNn+uO+tlLd+ydp1PkAf65ZPI
 S9CdgSlXte5wiIHaJquRyoxo=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e2c2f53b6f237415;
	Wed, 02 Dec 2026 07:15:34 +0000
X-Mizu-Trace-ID: e2c2f53b6f237415
X-Migadu-Flow: FLOW_OUT
Message-ID: <4b4c56b6-ce9f-47e6-9e64-708283eec59c@linux.dev>
Date: Wed, 2 Dec 2026 15:15:25 +0800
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
Subject: Re: [PATCH] ext4: mark extent tree block reads as metadata I/O
To: Xin Yin <yinxin.x@bytedance.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
 jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com,
 yi.zhang@huawei.com, linux-ext4@vger.kernel.org
References: <20261130080420.797601-1-yinxin.x@bytedance.com>
Content-Language: en-US
From: libaokun <baokun.li@linux.dev>
In-Reply-To: <20261130080420.797601-1-yinxin.x@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/30 16:04, Xin Yin wrote:
> Extent tree lookups can issue synchronous reads under i_data_sem.
> A writer holding an active journal handle can wait for that lock,
> leaving journal commit waiting on I/O queued by blk-throttle under a
> low read limit.
> 
> Submit extent tree block reads with REQ_META so blk-throttle can dispatch
> the metadata promptly while still charging it to the issuing cgroup.
> 
> Signed-off-by: Xin Yin <yinxin.x@bytedance.com>

Looks good to me.

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

> ---
>  fs/ext4/extents.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c..ec1ca2b90c7c 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -578,7 +578,7 @@ __read_extent_tree_block(const char *function, unsigned int line,
>  
>  	if (!bh_uptodate_or_lock(bh)) {
>  		trace_ext4_ext_load_extent(inode, pblk, _RET_IP_);
> -		err = ext4_read_bh(bh, 0, NULL, false);
> +		err = ext4_read_bh(bh, REQ_META, NULL, false);
>  		if (err < 0)
>  			goto errout;
>  	}
> 
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48

