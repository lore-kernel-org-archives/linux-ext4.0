Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367358;
	b=GwXiLi2nagCJZnR9s8kK9rvcPXuVPSy4iNzKNaDqBtpO/p6j8kFXarBzAmdlHErquuPy
	 Y0jDkLj+XuVWbQmswc1RELMRo0fJuCYt52KWlkhMHrZA8rrl9Tl/K76nnptnYFG/aOxsR
	 ecyj0zt8sP0kmlF8BEthlu7hFv3RXFT13hwxMsGzOFLFUPzfxVFLiBZNPeNaaxDxafCeR
	 5fpHsopTcfrQ5ULAP0yUq/iiZm9QtNVjV3JP7SwBR3d4fOaGDnvJWXbf9fqwXjGC5v2+u
	 pfxaf7JodiBnRVE/SnSqcEHXhThO16N6nBkbgzsOBSHCGucxEivisazJ3swHwvbcZiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367358;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sqSfTs2sAKCgTwxZl5lWAg6pVOc/KI4RoN8M2XRhEgQ=;
	b=zX11RNRNcluWugu4G99jzOSBKofGtnbTf5TyvTI8QsB2IUzYLVvZvg/yxxjkI2P3DTS/
	 /E74ueU5OEcLYhNGvGobWYNr4jm2y93NtPnkpuSi5B90HVxoeN5cucsHIE8JUYvvuX/oW
	 w/nlf32T76yE5qclXFIzZvsqMPmsV/v2HgSHE8lff4/d6XW9O+SwrR0c/8Ns58fmJ2PUc
	 5PQWth3C5UBCpMGT5rq6n8el5CKYvLOX3H3lHRWWie+AdrvCfZxT+ynMOja4YkeH6cDLC
	 ZR4nXdtJclFow9q4br6YKUA7N2KPULwbU/5N6yhg61UOndMx1/da/ZTAsOijwtpuKzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C56606A322;
	Fri,  4 Dec 2026 06:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C56606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jgj1V6xrPz1c0xQ;
	Fri,  4 Dec 2026 14:55:26 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id D8B5D40561;
	Fri,  4 Dec 2026 14:55:47 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgD3L+_xYxJrcU6QGw--.424S3;
	Fri, 04 Dec 2026 14:55:47 +0800 (CST)
Message-ID: <422f29cf-cac2-42de-b0ca-527cff6023cf@huaweicloud.com>
Date: Fri, 4 Dec 2026 14:55:45 +0800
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
Subject: Re: [PATCH v4 1/2] ext4: fix the fast commit range of a punched hole
To: Ding Feng <dingf3ng@gmail.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, jack@suse.cz,
 libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, ritesh.list@gmail.com,
 hughd@google.com, david@fromorbit.com, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203141536.52700-1-dingf3ng@gmail.com>
 <20261203141536.52700-2-dingf3ng@gmail.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261203141536.52700-2-dingf3ng@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgD3L+_xYxJrcU6QGw--.424S3
X-Coremail-Antispam: 1UD129KBjvJXoWxJrykAr18Ar1rAFy5Aw45GFg_yoW8WF4kpF
	y3Aa48Gr4DW3yj9F1rGa15Xr10q34rGrW8XryYgr13W3s0yFyIgFnFk3WI9F45Kr4IyrZF
	qF1jy34DGw4DCFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkEb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AK
	xVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F4
	0E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFyl
	IxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxV
	AFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j
	6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UAwI
	DUUUUU=
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/3/2026 10:15 PM, Ding Feng wrote:
> ext4_fc_track_range() takes an inclusive end block: __track_range()
> records end - start + 1 blocks. ext4_punch_hole() passes end_lblk, the
> first block after the hole, so fast commit tracks one block more than
> the punch removed, and it is called even when the hole covers no whole
> block.
> 
> The extra block also wraps the length: with huge_file, s_maxbytes is
> 0xffffffff blocks, so a hole from block 0 to s_maxbytes records a
> length of 0, which ext4_fc_snapshot_inode_data() reads as no change to
> the file's blocks. Today the hole stops at the block that holds i_size,
> so only a file that large gets there; the next patch lets the hole run
> to s_maxbytes on any file.
> 
> Track [start_lblk, end_lblk - 1], and only when blocks were removed.
> 
> Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>  fs/ext4/inode.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d856..866c1d92d 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -5450,8 +5450,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>  		ext4_es_insert_extent(inode, start_lblk, hole_len, ~0,
>  				      EXTENT_STATUS_HOLE, 0);
>  		up_write(&EXT4_I(inode)->i_data_sem);
> +		ext4_fc_track_range(handle, inode, start_lblk, end_lblk - 1);
>  	}
> -	ext4_fc_track_range(handle, inode, start_lblk, end_lblk);
>  
>  	ret = ext4_mark_inode_dirty(handle, inode);
>  	if (unlikely(ret))

