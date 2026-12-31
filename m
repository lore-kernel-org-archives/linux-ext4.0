Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697565;
	b=sibGj8dRUl5PD//DmG0K5gaTvtL1QrpUK5w9BnP8Vr9ltr0DIBHSNEmpGxgQ/4M4cOEX
	 jgi1d/PRwb4TdYsvysXVmIw9PbIbS9imgCetXPsrRl8ysYz5NMmBv1tpqdITsvcDUm6B5
	 2xsNJPJvHXFW8sY6Jfthrgg/5wmdB+s1IQxk9X015TgGWiCmDOI93SCl987qGQQ/DRRIP
	 cIeW24G8mVjUNlMLNdVg+Gh6JZsoxdyiTgfJu5mfMJ2GQvet7npBM8x7jKkMWSDvaHqdN
	 IKIOWOOl7EI9mWLkyqzRLBpieAm5nOF3BWoTzek6RYR7YVc1u8JZW2z55Lk0jrDSMdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697565;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=j9QM03L7fIfjSuuXBtR+hrGTpMlJ9nkr+gN5bCZ8BGI=;
	b=zyaS9NeRdIysjThhjXbs0eTSxtyUrSaaNN5Z1mW/Cr6ZLTvhLn1L5u+Dkhztv0tSvnFm
	 b3CbUJ2QIQlXba5gwzw6PCvl+hETdZVliJoO0WngPqUJv4OLRC+8HH9EQk4Ge+57VNqsr
	 XCVMkNRygmXmgW+2ne8RaFBRZJdW79dndYx33y6UlD7KIQdRrHNk4lZSfP3irV8iEHzba
	 /vmpN8zRBUbMgamAZKrnu56p4t5m+SKarhG+sUyF31d8hq3JTmeSDhZuFop+jqmSfrH8L
	 zdZEhwmBhhZIJKN/+bi+ccx0Dad9kbdLsB5MaajCGtNzsXIZ6HMyP4/Fz2n8T6k8uAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p4jbK+69;
	arc=none smtp.remote-ip=95.215.58.87
Received: from out-87.mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C9D606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 06:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p4jbK+69
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bQiKnxHA6C3j4IJE6IhL2qLs2sWo8QQ0hC3XJMySVrE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798697562; v=1; x=1799302362;
 b=p4jbK+696vX26rqVGL7PTeCgm/CuooZ03S//RuasL5mCBZXDY3RNlYiwiap94gBx/keuDqZ1
 SuEPd+GCJ6DhOGlsxHUN4CnmxzOiAUS3kl8Za0l065y2m9yzUpw1jPuDcRa7x1K5ZorF9hfgwdM
 bjiUe9pCxLzcKTH1yZ41Kx6g=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8ad8ed65989b3d63;
	Thu, 31 Dec 2026 06:12:42 +0000
X-Mizu-Trace-ID: 8ad8ed65989b3d63
X-Migadu-Flow: FLOW_OUT
Message-ID: <2c48b027-a6ca-4155-8521-a47936122dea@linux.dev>
Date: Thu, 31 Dec 2026 14:12:31 +0800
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
Cc: Theodore Ts'o <tytso@mit.edu>, libaokun@linux.alibaba.com,
 Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani
 <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] ext4: avoid 32-bit truncation of writeback_index in
 ext4_do_writepages()
To: Jingyi Sun <1045704958@qq.com>
References: <tencent_637E0D4DA9C5EC14D1BD4097AD6242A81005@qq.com>
Content-Language: en-US
From: Baokun Li <baokun.li@linux.dev>
In-Reply-To: <tencent_637E0D4DA9C5EC14D1BD4097AD6242A81005@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/9 20:56, Jingyi Sun wrote:
> In ext4_do_writepages(), `writeback_index` has type pgoff_t (32-bit
> unsigned long on 32-bit architectures), while mpd->start_pos and
> mpd->end_pos are 64-bit loff_t byte offsets:
> 
>     mpd->start_pos = writeback_index << PAGE_SHIFT;
>     ...
>     mpd->end_pos = (writeback_index << PAGE_SHIFT) - 1;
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

Nice catch. Feel free to add:

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

> ---
>  fs/ext4/inode.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d3..7b9516d9d015 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3067,7 +3067,7 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
>  		writeback_index = mapping->writeback_index;
>  		if (writeback_index)
>  			cycled = 0;
> -		mpd->start_pos = writeback_index << PAGE_SHIFT;
> +		mpd->start_pos = (loff_t)writeback_index << PAGE_SHIFT;
>  		mpd->end_pos = LLONG_MAX;
>  	} else {
>  		mpd->start_pos = wbc->range_start;
> @@ -3208,7 +3208,7 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
>  	blk_finish_plug(&plug);
>  	if (!ret && !cycled && wbc->nr_to_write > 0) {
>  		cycled = 1;
> -		mpd->end_pos = (writeback_index << PAGE_SHIFT) - 1;
> +		mpd->end_pos = ((loff_t)writeback_index << PAGE_SHIFT) - 1;
>  		mpd->start_pos = 0;
>  		goto retry;
>  	}

