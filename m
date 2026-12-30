Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600668;
	b=uNeOYx8X/e/4VnH+hkYwwgBeHf03r5BvOkEnp+b9XIycrP0TaECnJRKL0dkVBn6x1+lF
	 Bqq8rfGq7Mc4euvdaHQVUNuYJsz+olo8e+GcJv8Qc1uqIPszdeMK2quSyD+bxpys7U+d6
	 OjXMSrtE2J6cFatp+iKXPvYEwX2VxYV1GLZnB5yj8XCyN/mskZeJCgJ8qn+Aue/wgTNf7
	 7gY9yL7RU50kAStAZ16lnZ7YbT5MICefOZw1yPZzrEMe5l2dKdB2Bjn8rxInMcHr6faU+
	 wbK2Db6K7eSFm0LaLQZBYXaLYRKUtQlXGe0ekaVkn/1bxejgFPV9MPjYiRN2X/bIxUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600668;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4FhWQ0slPBuHB4jOtkk8u5UTPyyeT6kyyzb3fgtMaVQ=;
	b=WPZU4d70dd68mRQAfAzFD1O5/jRanhWWQcZllU+AkCzeRcTn/yQaXnQw2AQFhUP8FhuJ
	 lR8YDFCjLxDyOrKrtmpecQ8p7Cj6DfJH5494VK/CmSvILNwu5dPpl6JO49I7CPn1q+zsw
	 tAFI1qjQKuQN4IL7sENzE0fLKXZ6FORhLU2BY8mxMrQReGadJIVZYl/3BCGURjO9xUunE
	 7a3EssRblnrxRuZ1hWdQd1L7CnHyyxf3DGxWfy+d1cHgI2KfBJ4RWadRIClQaHTWxX2XD
	 QH3/1BnnjRy/fS8zkZhZcgA06ds73sJisUTPWZbYE8d5ZL+t5WYatc9QxgCskNR9Gjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YTJAsmac;
	arc=none smtp.remote-ip=91.218.175.170
Received: from out-170.mta0.migadu.com (out-170.mta0.migadu.com [91.218.175.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB72606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 03:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YTJAsmac
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vjInshxrNN1ipjSbnUuKEWlpmIF2xOKv6PpmQGrJCpE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798600664; v=1; x=1799205464;
 b=YTJAsmacbSi6NYOdVaGsSFbB+Bl/qZSELrzhBML3J2DoTspnuiCyDX0Z01n8LlnOLSaYfUWn
 bPipptno6PUFPKqn0S0eXFu2mPJcucZHMEw794gib6+lx89OaanFWWbflE96TXnhrpuYbc1k3Fv
 83YRRVVQ2tnYR8gw82SvMdjw=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a367a6fd81d5f487;
	Wed, 30 Dec 2026 03:17:44 +0000
X-Mizu-Trace-ID: a367a6fd81d5f487
X-Migadu-Flow: FLOW_OUT
Message-ID: <54cd01e3-cc02-488d-bdc5-4f153a13d752@linux.dev>
Date: Wed, 30 Dec 2026 11:17:39 +0800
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
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 libaokun@linux.alibaba.com, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>, Wang Shilong <wangshilong1991@gmail.com>,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com,
 stable@vger.kernel.org
Subject: Re: [PATCH] ext4: fix setting the corrupted flags of a block group
To: daejun7.park@samsung.com
References: <20261225-mb-corrupt-bit-v1-1-f725725e9fa1@samsung.com>
Content-Language: en-US
From: Baokun Li <baokun.li@linux.dev>
In-Reply-To: <20261225-mb-corrupt-bit-v1-1-f725725e9fa1@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/25 07:30, Daejun Park via B4 Relay wrote:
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

Looks good! Feel free to add:

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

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

