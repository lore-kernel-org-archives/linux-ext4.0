Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284939;
	b=FOmINJXa0/eYGK2Qlg8jcqyL6hn7Ju+Gbtlz6jvzCvFmWklWb//dxdhMEl8HabqbfO+e
	 jMjvLdDN/vxLBmO3hmW+Ul+SJ6Ku7CUk03mFX37MxsgLttYnNkUTaj+54CGVIWkIFP/Jc
	 FOSuMltt1qzM2xaMVq/cYQJq5vrot6NljfQDJsN0X8FUekghV5CsJGWSr6QcznadRdU5B
	 i/O/cqAwwIiciFhOZScVRohYGc8hngWmFaeOkftJn5saJs2E2FpD7ZqEOIVAs+87cXOCE
	 Gl1uQQfFvmrAW63TUflW8dHW6l4Ru7vfqMeTzLYPu+fNIYuYTTtjmvow6g2RSwY9AmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284939;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XE7VUiNtj+yxGcbG50jgGa51nxyb/xz9q9oHnt2vWhE=;
	b=GUAjmmZ9SdmPdJisy6Hf6SjKCyWRDUsdYjmqpjKKPHAVApdD9noaZ5ZaMjFG9N/5k3Br
	 8GQt5DXkEGELEKueOljGcgim70r6vFF7FX3021x43T6lL7fT0F4pvAAX5LDpnRBaqCjQT
	 2j1dBWQpf9FLW0iHdO3EV0TydXxot5nqIL4iZXXhhpb5r1U3IGgKvr1r2zQVWbtLqLzNp
	 dRztpTeN+Z0woliTXIjLddSE7rtpnGfJet37VX9a2jHhsmPHQMD0Roy6aKXLEcgTMudW/
	 sI/xP0mYCiKTNxqZyjzgc5yvJ13djtutf2eUfeYkDQcTjC2Im0t2QEAzDwvFYhIsDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC72606A33C;
	Thu,  3 Dec 2026 08:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC72606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jg6Xg3Hrnz1yRt;
	Thu,  3 Dec 2026 16:01:55 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 209A44056B;
	Thu,  3 Dec 2026 16:02:13 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgAXTu0DIhFrefERGw--.46215S3;
	Thu, 03 Dec 2026 16:02:12 +0800 (CST)
Message-ID: <a9181b5d-dcab-4bc1-a1f1-f1cd9d7146fa@huaweicloud.com>
Date: Thu, 3 Dec 2026 16:02:10 +0800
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
Subject: Re: [PATCH v2 10/13] ext4: add tracepoints for extent split and
 convert
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-10-4106968e4d15@linux.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261127-ext4-endio-zero-bug-v2-10-4106968e4d15@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgAXTu0DIhFrefERGw--.46215S3
X-Coremail-Antispam: 1UD129KBjvJXoWxAr4kJr48AFyDAw13Xr4xZwb_yoWrWr43pw
	4qkrnakr13KwnFgayxArsrZr1akas7CrWxWry3K345tay2grn3KFy8K3WFyFyrKFW8Xa45
	ZF40y345C3ZrWFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vI
	r41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUwxhLUUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> Add some useful tracepoint to track how the extent split, conversion and
> zeroout fallback behave. Also add a tracepoint to track conlicts in extent
> status cache.
> 
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> ---
>  fs/ext4/extents.c           |  29 +++++++
>  fs/ext4/extents_status.c    |   2 +
>  include/trace/events/ext4.h | 189 ++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 220 insertions(+)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b816e9edb041..0f5d9f3c42a9 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3390,6 +3390,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  			pblk = ext4_ext_pblock(ex);
>  			err = ext4_issue_zeroout(handle, inode, lblk, pblk,
>  						 len);
> +			trace_ext4_extent_zeroout(inode, ee_block, ee_len,
> +						  ext4_ext_pblock(ex),
> +						  is_unwrit, lblk, pblk, len,
> +						  err);
>  			if (err)
>  				/* ZEROOUT failed, just return original error */
>  				return err;
> @@ -3402,6 +3406,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  			pblk = ext4_ext_pblock(ex) + (map_end - ee_block);
>  			err = ext4_issue_zeroout(handle, inode, lblk, pblk,
>  						 len);
> +			trace_ext4_extent_zeroout(inode, ee_block, ee_len,
> +						  ext4_ext_pblock(ex),
> +						  is_unwrit, lblk, pblk, len,
> +						  err);
>  			if (err)
>  				/* ZEROOUT failed, just return original error */
>  				return err;
> @@ -3421,6 +3429,9 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>  		len = map->m_len;
>  		pblk = ext4_ext_pblock(ex) + (map->m_lblk - ee_block);
>  		err = ext4_issue_zeroout(handle, inode, lblk, pblk, len);
> +		trace_ext4_extent_zeroout(inode, ee_block, ee_len,
> +					  ext4_ext_pblock(ex), is_unwrit,
> +					  lblk, pblk, len, err);
>  		if (err)
>  			/* ZEROOUT failed, just return original error */
>  			return err;
> @@ -3519,6 +3530,9 @@ static struct ext4_ext_path *ext4_split_extent(handle_t *handle,
>  			goto try_zeroout;
>  	}
>  
> +	trace_ext4_extent_split(inode, map, ee_block, ee_len, flags,
> +				unwritten);
> +
>  	goto success;
>  
>  try_zeroout:
> @@ -3882,6 +3896,9 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
>  	struct ext4_extent *ex;
>  	struct ext4_extent converted_ex;
>  	unsigned int ee_len;
> +	ext4_lblk_t old_ee_block;
> +	unsigned int old_ee_len;
> +	bool old_unwrit;
>  	int split_flag = 0, depth, err = 0;
>  	bool did_zeroout = false;
>  
> @@ -3897,6 +3914,9 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
>  	ee_block = le32_to_cpu(ex->ee_block);
>  	ee_len = ext4_ext_get_actual_len(ex);
>  
> +	trace_ext4_split_convert_enter(inode, map, ee_block, ee_len, flags,
> +				       ext4_ext_is_unwritten(ex));
> +
>  	/* No split needed */
>  	if (ee_block == map->m_lblk && ee_len == map->m_len)
>  		goto convert;
> @@ -3933,6 +3953,10 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
>  		if (err)
>  			goto err;
>  
> +		old_ee_block = le32_to_cpu(ex->ee_block);
> +		old_ee_len = ext4_ext_get_actual_len(ex);
> +		old_unwrit = ext4_ext_is_unwritten(ex);
> +
>  		if (flags & EXT4_GET_BLOCKS_CONVERT)
>  			ext4_ext_mark_initialized(ex);
>  		else if (flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN)
> @@ -3952,6 +3976,11 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
>  		if (err)
>  			goto err;
>  		ex = &converted_ex;
> +
> +		trace_ext4_extent_convert(inode, map, old_ee_block, old_ee_len,
> +				old_unwrit, le32_to_cpu(ex->ee_block),
> +				ext4_ext_get_actual_len(ex),
> +				ext4_ext_is_unwritten(ex), flags);

This looks a bit odd here. You defined three temporary variables, but
old_ee_block and old_ee_len are actually the same as the values obtained
from the latest ex. I guess you probably wanted to print the extent
information before the conversion and the extent information after the
conversion and merge (if it happens), right?

Thanks,
Yi.



