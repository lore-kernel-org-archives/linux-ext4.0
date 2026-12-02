Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194425;
	b=3KIFFn0qs3UDzCExoi5JI9bRq5anrfBdSqycks8SpQEQZLljFAVAvLcG5OT7/dhMZNRN
	 XtbW69rYuEY8RCDtOYhut+ewf+Ered5SJgZJRbc8PF93oJu8HBgRV0KVWBaIQf5VRq/31
	 552FTS2T1vx+RD01WkWltMOtJnhkDsQS18Wluo7hbTbfmhjmpRvad2ojTgW1C8L1DwjAh
	 mpBIN8pHVj/1BRCUvHeMNMmWUJZv31Hg3Xm/V2ZIzWaSDTRSGrNDoSciKN5GpvWZoocZa
	 QwsDEnOv4Ez5Qv198leaJRmZeav4LOLkFqRSjWl1ygR8qA+fNzrQGTI/5nLOXL+wOgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194425;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Jg+I3r6xruLiDRNFUjU9p5jAGyo7RCJlAtHS/0EdG4s=;
	b=XF1kapma9GIYwcemQdBj0XvxkRtTiWlpU/A8kTHcuFWld1IrzpMzlSSQqPXNiCFSYXdE
	 SavC8LOnP6jcLR7C/YfnwWN0/K0cNUawiexstMkXFgyhFkR5NwDbpNjTjAoe4u5dCr4Zu
	 bSwg0zcx56Zcy0He53itgPNmbZDh4jQy1XwexjEZKaI8Jo7h9TF9GAwT0xL5C+HvTDFcu
	 HbiPjy3VXOMxGfTsCTxYql7NrBOasHKy650LKdGas0P5BPl5WEfCAH62ImgRqPvkdzKTv
	 Wt3ysUalXZap0048qIoT6gZZZP2eDyZS40EGMuOOHBi1hLX+wpD5KPeVeL/iqcWe29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6212A606A322;
	Wed,  2 Dec 2026 06:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6212A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jfT435vKCz1yQ8;
	Wed,  2 Dec 2026 14:53:23 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 9795E40574;
	Wed,  2 Dec 2026 14:53:39 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgAnZvVxwA9rwLiGGg--.25129S3;
	Wed, 02 Dec 2026 14:53:39 +0800 (CST)
Message-ID: <2edb1915-214d-4b53-ba90-a62fb511037d@huaweicloud.com>
Date: Wed, 2 Dec 2026 14:53:37 +0800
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
Subject: Re: [PATCH v2 02/13] ext4: introduce CONVERT_PENDING extent status
 type
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-2-4106968e4d15@linux.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261127-ext4-endio-zero-bug-v2-2-4106968e4d15@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgAnZvVxwA9rwLiGGg--.25129S3
X-Coremail-Antispam: 1UD129KBjvJXoWxAryUXr13GrWDCF48Wr4rKrg_yoWrXF47pa
	sxAF1qkr45Ww109a4fAF1UXr15K340k3y29r9Igr1SvFW5J3WayF1vyFW8ZFnYqrWxXFnx
	Za1jy3yDWa12qa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxAIw28IcxkI7VAK
	I48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7
	xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xII
	jxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw2
	0EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x02
	67AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUwxhLUUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> Add support to track ranges that are in an unwritten state but actaully
> cover valid data. These are the unwritten ranges which have an in progress
> disk IO, but are not yet converted to written via endio handling.
> 
> Upcoming patches will use this extent type to avoid zerooing out such
> ranges during endio extent splitting, because they cover valid data.
> 
> The lifecycle of an extent undergoing write is now as follows:
> 
> 1. Say we start with an extent (0,10,unwrit) which is also cached in es.
> 
>     Ondisk:     [0,10,unwrit]
>     es cache:   [0,10,unwrit]
> 
> 2. We perform a write to (0, 5):
> 
>     Ondisk:     [0,10,unwrit]
>     es cache:   [0,5,conv_pending][5,10,unwrit]
> 
> 3. IO is finished and endio handler converts (0,5) to written:
> 
>     ondisk:     [0,5,writ][5,10,unwrit]
>     es cache:   [0,5,writ][5,10,unwrit]
> 
> An extent of CONVERT_PENDING type will behave similar to an UNWRITTEN
> extent for most of the purposes like read. Just that we will take special
> care in es cache to make sure the conv_pending range is not split or merged
> so that we don't lose the status. Similarly, it also can't be evicted from
> memory because we don't want to lost the status.
> 
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> ---
>  fs/ext4/extents_status-test.c |  8 ++++----
>  fs/ext4/extents_status.c      | 18 ++++++++++++++++++
>  fs/ext4/extents_status.h      | 11 ++++++++++-
>  include/trace/events/ext4.h   |  4 +++-
>  4 files changed, 35 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/ext4/extents_status-test.c b/fs/ext4/extents_status-test.c
> index 825d12513e4a..014475bae07c 100644
> --- a/fs/ext4/extents_status-test.c
> +++ b/fs/ext4/extents_status-test.c
> @@ -452,13 +452,13 @@ static void test_es_bitfield_written_and_unwritten_encoding(struct kunit *test)
>  static void test_es_bitfield_delayed_and_hole_encoding(struct kunit *test)
>  {
>  	struct extent_status es = {};
> -	/* 59-bit physical block field (64 - 5 status bits) all ones */
> -	const ext4_fsblk_t max_59bit_pblk = 0x07ffffffffffffffULL;
> +	/* 58-bit physical block field (64 - 6 status bits) all ones */
> +	const ext4_fsblk_t max_pblk = ~ES_MASK;
>  
>  	ext4_es_store_pblock_status(&es, ~0ULL, EXTENT_STATUS_DELAYED);
>  	KUNIT_EXPECT_TRUE(test, ext4_es_is_delayed(&es));
>  	KUNIT_EXPECT_FALSE(test, ext4_es_is_mapped(&es));
> -	KUNIT_EXPECT_EQ(test, ext4_es_pblock(&es), max_59bit_pblk);
> +	KUNIT_EXPECT_EQ(test, ext4_es_pblock(&es), max_pblk);
>  	KUNIT_EXPECT_EQ(test, ext4_es_show_pblock(&es), 0ULL);
>  
>  	ext4_es_store_pblock_status(&es, 0ULL, EXTENT_STATUS_HOLE);
> @@ -472,7 +472,7 @@ test_es_bitfield_referenced_and_pblock_update_preserve_state(struct kunit *test)
>  {
>  	struct extent_status es = {};
>  	const ext4_fsblk_t initial_pblk = 0x123456789abcULL;
> -	const ext4_fsblk_t updated_pblk = 0x07ffffffffffffffULL;
> +	const ext4_fsblk_t updated_pblk = ~ES_MASK;
>  
>  	ext4_es_store_pblock_status(&es, initial_pblk, EXTENT_STATUS_WRITTEN);
>  
> diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
> index b7fb8502f9d4..28528f19be1d 100644
> --- a/fs/ext4/extents_status.c
> +++ b/fs/ext4/extents_status.c
> @@ -529,6 +529,9 @@ static inline bool ext4_es_must_keep(struct extent_status *es)
>  	if (ext4_es_is_delayed(es))
>  		return true;
>  
> +	if (ext4_es_is_convert_pending(es))
> +		return true;
> +
>  	return false;
>  }
>  
> @@ -594,6 +597,12 @@ static int ext4_es_can_be_merged(struct extent_status *es1,
>  	if (ext4_es_type(es1) != ext4_es_type(es2))
>  		return 0;
>  
> +	/*
> +	 * Don't merge block range that's about to get converted to written.
> +	 */
> +	if (ext4_es_is_convert_pending(es1))
> +		return 0;

Why can't we merge two consecutive pending extents? AFAIK, we should
only need to ensure they are not merged with normal unwritten extents,
right?

Thanks,
Yi.


