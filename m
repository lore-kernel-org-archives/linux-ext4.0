Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824443;
	b=P2iLH8gLoUwXkArQj8pmdkxVFh7G/mSqEBzhngGH28KJ8IKpTETs1ioLS7D9FZ0rjatJ
	 6Q/sLgYRUjR4bo/lUwOkZ0mh3w3QNJrE8mdhNYisDH2Ie6B+0p6f6oqe6aWLMetAwdJ9O
	 srBF8ybSRLVMShUVBlzblW8Teyqz9iKqftLIM5vYlVNr+mRrHMSNbtjw7WDIb847BiDY6
	 15xWucXQtJyzyRATFTUjiun2f66Jt1WWVzn7F7RpY3Leq7CAw8/Y0LsDal0v3PlKL7TI5
	 FHwRUEg2bdN1pMQOfsLr+8GGUFxUz2OEGegAVGjrRnNeVMttjZmUvCZ0bLyc81vTmjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QlAApDZzfs0fvTRwlBptJkhFO2iMBvGzTxYhp6WP7bo=;
	b=IJlT6p9nCOAm85buzEiz2jc/TzCVHn0UXkf37Wcgyg0cU/YbzA0+WIFniDRYnO4Hz1Kb
	 T3DDNkjOcFXNO9yQmwLopEnY8DaXxS5KmaszKGuxMRS/4SoyditAgh9FvhVkrE5WAGG7P
	 h3x4qcgbrhyHMKJMNSMSt96QbintRqggFCOl0CeWjJETkk4j8Wdi0kT4avMMBprHTRY8I
	 3wqDgalVAX4xlUwlMN8HIo9OEjw1V9hmCGlABf/i5u8vAQpWhEbIcZWUuTunRGYgB2PsG
	 OMqkQ3HlupPeBn0fIDg/IxoknWHkp0uCiWtnxeK2XGIdwpEVTVmrb5oBhVdzniRRHjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRqg1VN+;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA658606A31D
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 13:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA658606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRqg1VN+
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04fab527eso8964565ad.0
        for <linux-ext4@vger.kernel.org>; Wed, 09 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824442; x=1797429242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QlAApDZzfs0fvTRwlBptJkhFO2iMBvGzTxYhp6WP7bo=;
        b=HRqg1VN+DHTWprLFzwnmYV4t/NChk2gsxB2V3COwib9nxINNSYk1Se4ufMJMqHxd96
         phCScsgOwCmR/gk7dGbXF0bs8BfX34QD6vO8PEC2T5P+MJnLBz7bLmxGN8YxnH2TAGHG
         TupxH38T0Eqcyx24LjgDc6IoCjo+gKVAZyeh5CVTXXhtpp27oz6mANMRXWOoIuQbNfh0
         Xl2xW7BdHB4W0Zem8OgTOojYAMOFwX7O8TKgTwp9JQigm1ADZBvT/8PTSUJeRk70aSd2
         Ha0/Ff9QI3VKQMTvkgCbD4X6/2dwWyruUzZxc75Y2a67+aBG5fH887itN97QtHZ/ptmY
         WSSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824442; x=1797429242;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QlAApDZzfs0fvTRwlBptJkhFO2iMBvGzTxYhp6WP7bo=;
        b=FvdtOBSArUoudA588ChWyEdrbf+ZY15OC8mRqKpP3mPDetluu8yPwZk0UYMbyiwzDF
         ScEylzmw5MA5Wy4tk7P1dpTPnhd3C1I3g2bbaiC0l+BKDE+JIgeJaKeIvJjibw/KJMXA
         X5LQAXlyIpu4BZgMIOy8FCkhzx+PtrQ+3M4ca2/JSZw2KMWPnxuKZxFKKkGYBakfJkl9
         w8DXD+8ouAHAV9P/RTP3+Rq4iGJBb4qes/p/jrNzmpwK/JYMdzJBhM9uzR+ymybgAUCV
         ECJqc6UBWPJjKW0RX+QVNcm5Rtw3wUZLjE8X0eBPlDQ4G4AWw7JrlZjA0Zoyhf4qdmvb
         VfQQ==
X-Forwarded-Encrypted: i=1; AL+hErE1Tli6yGrU3UGjMPiWDPu1dHwIfbuzdLz2/66D1YJeF56flGJKR7mUS1CGpmiwAKC5GX+qPPDg4PqQ@vger.kernel.org
X-Gm-Message-State: AB4q+uECLXnr8mQ6CLGGxfTOgWF/raCIAT8gINsxM1hPh7QP7t/5XoC1
	QxkFkt6AGftgAeJcOnqNgAi6kp+0yUHPJk7jCn874f2pNtiKMx6KO0xW
X-Gm-Gg: AZFdTZdsB4QxrYGKG/UbhZQn4vCIPczYdUjjSA0uPRxBEW/y7C4G73bK+ymt+igFBG4
	5GrG1z5P6lwZGsJStscrOOt28ilR7xOOr34lN54WMnqgEDGklqlj7i4124YmNjAQ42Tk3g1Uhf1
	kjaUILVCiE8X3v0VLNQHj4Ph//y1tkQw/Q399ipthbH7aIcfI2/pVQOLqCn3e192bAJ9xS77GQ4
	UOGEmm7vwSDx4xd01VZqHPsOFTT1l5mWG9axyaF9Eqf71esf4hV0s/A5Un5rlkSsAaH/ClyK2rn
	SQhOiSDaYvh7TJxes7i5WlwwZ7Cv+DFlRUDfzSZ4KvWkyCkAJYoT3Falzi0LKNjG++EW3YL+pkD
	SEXxI0bnTkTodYRYtmwm3fxeeWoXzqIoBDYk0d9gLUSbts8rYuzLSLTmFEJ6H94kdRy6/ohk9EA
	d6b0dnNUO+OdfO/EK4tFuRuhYu/6TUODK2wiN3wvjVjyPuLEv+QKC/2kPn1nFm+WXzqcSjmFocx
	QwjnmQ4h7c7rooKpa3UNceGUpI7ntWtirRi6wypAGqA2CFVtg6EO/SGimNgXcMIjiI0Y/54PYXP
	tu+61PEZp5+02eJMvBN3C0atvEer5Gbcmds4AUeJm1l2cfiF
X-Received: by 2002:a17:902:e54a:b0:2ef:efae:e8e7 with SMTP id d9443c01a7336-2f42c27cbb1mr32104565ad.0.1796824441985;
        Wed, 09 Dec 2026 05:54:01 -0800 (PST)
Received: from [100.125.248.95] ([124.70.231.46])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3319c3sm17438975ad.2.2026.12.09.05.53.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:54:01 -0800 (PST)
Message-ID: <e7f1af67-e59f-4006-ad10-6f703e2fb2ba@gmail.com>
Date: Wed, 9 Dec 2026 21:53:47 +0800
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
Subject: Re: [PATCH] ext4: avoid 32-bit truncation of writeback_index in
 ext4_do_writepages()
To: Jingyi Sun <1045704958@qq.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani
 <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <tencent_637E0D4DA9C5EC14D1BD4097AD6242A81005@qq.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <tencent_637E0D4DA9C5EC14D1BD4097AD6242A81005@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/2026 8:56 PM, Jingyi Sun wrote:
> In ext4_do_writepages(), `writeback_index` has type pgoff_t (32-bit
> unsigned long on 32-bit architectures), while mpd->start_pos and
> mpd->end_pos are 64-bit loff_t byte offsets:
> 
>      mpd->start_pos = writeback_index << PAGE_SHIFT;
>      ...
>      mpd->end_pos = (writeback_index << PAGE_SHIFT) - 1;
> 
> On 32-bit kernels with 4 KiB pages, ext4 supports files up to 16 TiB
> (MAX_LFS_FILESIZE), so mapping->writeback_index can exceed 0xfffff
> (4 GiB). Shifting `writeback_index` left by PAGE_SHIFT without first
> casting to loff_t truncates the byte offset modulo 4 GiB, causing
> range_cyclic writeback to start at the wrong offset and wrap mpd->end_pos
> on the cycled pass (potentially skipping dirty ranges above 4 GiB).
> 
> Note that ext4_iomap_wb_submit_zeroed_eof() in the same file already
> uses `(loff_t)mapping->writeback_index << PAGE_SHIFT`.
> 
> Observed on QEMU ARM32 (multi_v7) with a mounted ext4 filesystem and a
>> 4 GiB sparse file (writeback_index = 0x100010): range_cyclic
> ext4_do_writepages() computed mpd->start_pos = 0x10000 and
> mpd->end_pos = 0xffff instead of 0x100010000 and 0x10000ffff. With
> the loff_t cast, ARM32 produces exact 64-bit offsets matching ARM64.
> 
> Cast `writeback_index` to loff_t before shifting by PAGE_SHIFT.
> 
> Fixes: 1bfe6354e097 ("ext4: process folios writeback in bytes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Thank you for the fix, this looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>   fs/ext4/inode.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d3..7b9516d9d015 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3067,7 +3067,7 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
>   		writeback_index = mapping->writeback_index;
>   		if (writeback_index)
>   			cycled = 0;
> -		mpd->start_pos = writeback_index << PAGE_SHIFT;
> +		mpd->start_pos = (loff_t)writeback_index << PAGE_SHIFT;
>   		mpd->end_pos = LLONG_MAX;
>   	} else {
>   		mpd->start_pos = wbc->range_start;
> @@ -3208,7 +3208,7 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
>   	blk_finish_plug(&plug);
>   	if (!ret && !cycled && wbc->nr_to_write > 0) {
>   		cycled = 1;
> -		mpd->end_pos = (writeback_index << PAGE_SHIFT) - 1;
> +		mpd->end_pos = ((loff_t)writeback_index << PAGE_SHIFT) - 1;
>   		mpd->start_pos = 0;
>   		goto retry;
>   	}

