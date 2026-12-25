Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179514;
	b=srbCvKO9bUEislTjHjuA1VNERoV9+ahJjJRprZOTTdMlsUZSmfB1xUr+74ewbdZStmcD
	 8QPUG3d435/tKD+1i85pi/7aSz3Pdol+S0BVDVCxsco0zLdzF6+07mAG3WwQwYDVIRjTB
	 Nyq3pd87GZPIg6OWKE6Vc/1WPlmlVxpQbsG5+iTMI9b2tCrEEtmYm68fPmCJJeX2h7hkg
	 Ujak/LCHisrWBCyl4j8UuVhlPgrXBu2at043eEf+TsCDhXsHD6iGKkAEoR2Uf2KEgwN3M
	 c8tpSG10DT9G97sahegg9upW/UQ0Tww0bP9ix7BEyN4wrQHMh+8OdRckobezkUZGVyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179514;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=L42yho2pQcCND9KXz0JloERWisLAF+HfQfGrLRaT41c=;
	b=houGl0/UWdMDgO14sUkH2E+PurUwOVRICWiceaN+lNrnBD8kVDkRMphPzaUC9avesUEH
	 4j+/IdOPND++eTJt+Wdmt+2SLewM2vNsEGXncMwAAuvVlo1gNb0nQTjwEzV+V3V/YlzKt
	 tujBk/otzuFe+8fbzpqVw1gfPdyhtmez3Fdabp3/XvZWH1jmWM7A1OdIyDGH1WQlU0EI3
	 V+wmiiCQfOAlX0r364YyxlLse3Ty/t2KlvfPog7Ew8FtUERK1VNHbWxAlquINgASXDsEO
	 6vlNfeXlPgQEs8lzd6b2h6QUaGemm6fUY7Mrgt9OjMSQd7WfpWf/GGPZFuqPL0ZBQNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3928606A31A;
	Fri, 25 Dec 2026 06:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3928606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jwb9w50F4z1xs4;
	Fri, 25 Dec 2026 14:17:24 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id EE59340574;
	Fri, 25 Dec 2026 14:18:21 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgB3YZirCi5riLO9CQ--.46672S3;
	Fri, 25 Dec 2026 14:18:21 +0800 (CST)
Message-ID: <29d1c3a9-344b-4a07-ae09-e1300deaa6e9@huaweicloud.com>
Date: Fri, 25 Dec 2026 14:18:19 +0800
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
Subject: Re: [PATCH] ext4: fix setting the corrupted flags of a block group
To: daejun7.park@samsung.com
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Wang Shilong <wangshilong1991@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org
References: <20261225-mb-corrupt-bit-v1-1-f725725e9fa1@samsung.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261225-mb-corrupt-bit-v1-1-f725725e9fa1@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgB3YZirCi5riLO9CQ--.46672S3
X-Coremail-Antispam: 1UD129KBjvJXoWxJF17XrWfurWDAF4xXrWkZwb_yoW5GFy3pr
	9rGw1Ygr18Wrn7Wr47W3y8JFy8Jw1Iyw4rWr9a93WYqrW3Gw13Cr47Ka4DW3Z8Wrs7Wa13
	WFy5K34xZ342vrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS
	14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8
	ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU1
	7KsUUUUUU==
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/25/2026 7:30 AM, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> ext4_mark_group_bitmap_corrupted() sets its flags in bb_state with
> ext4_test_and_set_bit(), which is meant for on-disk bitmaps. All other
> users of bb_state use the native helpers, such as test_bit().
> 
> On big-endian it sets a bit that no check reads. For example, ext4 keeps
> allocating from a group in which it has found a double free.
> 
> On most architectures ext4_test_and_set_bit() is not atomic either. Two
> tasks can both subtract the free count of the same group. Commit
> 9af0b3d12577 ("ext4: fix race when setting the bitmap corrupted flag")
> was meant to prevent this. The helper can also undo a concurrent change
> of another flag, such as EXT4_GROUP_INFO_NEED_INIT_BIT.
> 
> Use test_and_set_bit().
> 
> Fixes: 9af0b3d12577 ("ext4: fix race when setting the bitmap corrupted flag")
> Cc: stable@vger.kernel.org
> Suggested-by: Zhang Yi <yi.zhang@huawei.com>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Thanks for picking this up!

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
> On s390x under QEMU, 12 ext4 KUnit tests fail without this patch and all
> pass with it. On x86_64 they pass either way. Stress tests on x86_64 with
> 4 CPUs hit both races without the patch, and neither with it.
> 
> Zhang Yi sent the same fix for the free count race in 2018:
> https://lore.kernel.org/1545297741-49408-1-git-send-email-yi.zhang@huawei.com
> ---
>  fs/ext4/super.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c..434ed50d95 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -1167,16 +1167,16 @@ void ext4_mark_group_bitmap_corrupted(struct super_block *sb,
>  	if (!grp || !gdp)
>  		return;
>  	if (flags & EXT4_GROUP_INFO_BBITMAP_CORRUPT) {
> -		ret = ext4_test_and_set_bit(EXT4_GROUP_INFO_BBITMAP_CORRUPT_BIT,
> -					    &grp->bb_state);
> +		ret = test_and_set_bit(EXT4_GROUP_INFO_BBITMAP_CORRUPT_BIT,
> +				       &grp->bb_state);
>  		if (!ret)
>  			percpu_counter_sub(&sbi->s_freeclusters_counter,
>  					   grp->bb_free);
>  	}
>  
>  	if (flags & EXT4_GROUP_INFO_IBITMAP_CORRUPT) {
> -		ret = ext4_test_and_set_bit(EXT4_GROUP_INFO_IBITMAP_CORRUPT_BIT,
> -					    &grp->bb_state);
> +		ret = test_and_set_bit(EXT4_GROUP_INFO_IBITMAP_CORRUPT_BIT,
> +				       &grp->bb_state);
>  		if (!ret && gdp) {
>  			int count;
>  
> 
> ---
> base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
> change-id: 20261224-mb-corrupt-bit-36305d456178
> 
> Best regards,

