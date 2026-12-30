Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598297;
	b=0L/E84ldzZI290rnOim6ta4OUROPuwG+Iod6Oo1AaaghCahlI/2a+1k6h3Vab8Ke1Jf9
	 zbwYuqTYkofckQhQL9E8CgTPQhEvv0/5m9wmYS87OUWKWlEDZnkKmerL+KLBCjiTFsrhR
	 ONM0hUEf+HR1cJiglud/NIGNADbwqazDYiG/rbDiljTcIV3jNx9YP/RmyvLyJ86I75/oU
	 3573fbQecKtjWY4CyEF83K7Ylw7Vpk+5p8fBLkxr7LSYtKgEQxitpirfVSrdKKEIWrVnq
	 WeBaXhme1PrCZFKINnZGOEMsKLSzhK57hXcbS31VIfSG9gMiOW26XeoNXnecD7bre4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598297;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ADWq4Ruj94cXg29/MbVqKOmNoY9Qgn3iaWBC7iggVOk=;
	b=zwMvJbx62lcjjVxkuO1twrKmAXg8iK7MpHy03s8Z1QDt7ezldAwNLlzWVuX1UUxQdUij
	 jMlF/gthYj1km1xXUN/p/oSiYhKDp7qnTO6SN1qpIQmXNrNeN5hfhpfOK1aoz3n0OpOhx
	 VWbUaLXr4q+Dnhtes5aqKkO036xl7n6vc8k0HEWZFMGJnZZBLyXN6/LqzMS1sF9EHqjVq
	 wYvnu1dnhFJRXM4UFHzZDKxWh2HbYjQXPVxQpsBErzhqIb0OLU3665E0TKlDvDNc6LDhE
	 sBrKHztmqjOl3tlp0tc4T3APvFw+wWCTXSZUBlMyzwoZtJjS7D0sXm5CPwg+9IpopRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dkW2NUJk;
	arc=none smtp.remote-ip=95.215.58.199
Received: from out-199.mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D02606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 02:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dkW2NUJk
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XqLSDesRbsdr62ErvdWr9We+SCt00h2Bso6yNjITuIY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798598294; v=1; x=1799203094;
 b=dkW2NUJkzsYBHWjWQhj5Zl+CbjqUhnMsvc7Y8oUTHDykVmPXjT/+fbB3o+bVdWQsX/TqQvcz
 fF1AtOTVov5SVE0GuZmpH9V4W4NlGFhp7Xq4KrBgiv17Oxqn0qTXku7fHvMxLdFRFxptrR+5+Uk
 3PH8XRQwPA0ADjVwOShBm3o8=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c012c6da916fc192;
	Wed, 30 Dec 2026 02:38:14 +0000
X-Mizu-Trace-ID: c012c6da916fc192
X-Migadu-Flow: FLOW_OUT
Message-ID: <e955ba93-fd4d-447f-8e6f-938fe30b5c26@linux.dev>
Date: Wed, 30 Dec 2026 10:38:09 +0800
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
Subject: Re: [PATCH v2] ext4: report sub-block project quotas in statfs
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
 jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com,
 yi.zhang@huawei.com, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261111125304.96354-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Baokun Li <baokun.li@linux.dev>
In-Reply-To: <20261111125304.96354-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/11 20:53, Hungyu Lin wrote:
> ext4_statfs_project() converts the selected space limit from bytes to
> filesystem blocks before checking whether it is nonzero. A nonzero quota
> smaller than one block therefore skips the project space adjustments.
> 
> For example, a valid 1 KiB hard limit on a 4 KiB-block filesystem leaves
> statvfs() and df reporting the underlying filesystem's space, even when
> unprivileged data allocation fails with EDQUOT.
> 
> Test the byte limit before converting it to filesystem blocks. The
> resulting zero block limit then clamps the project space statistics to
> zero. Keep the existing rounding and the rule that a zero byte limit
> means no quota.
> 
> Fixes: 689c958cbe6b ("ext4: add project quota support")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> Reviewed-by: Jan Kara <jack@suse.cz>

Looks good to me.

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

> ---
> Changes in v2:
> - Add Jan Kara's Reviewed-by. No code changes.
> 
> v1: https://lore.kernel.org/linux-ext4/20261101125847.54531-1-dennylin0707@gmail.com/
> 
>  fs/ext4/super.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 9cae52471dee..91c1a54730f6 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -7001,11 +7001,11 @@ static int ext4_statfs_project(struct super_block *sb,
>  
>  	limit = min_not_zero(dquot->dq_dqb.dqb_bsoftlimit,
>  			     dquot->dq_dqb.dqb_bhardlimit);
> -	limit >>= sb->s_blocksize_bits;
>  
>  	if (limit) {
>  		uint64_t	remaining = 0;
>  
> +		limit >>= sb->s_blocksize_bits;
>  		curblock = (dquot->dq_dqb.dqb_curspace +
>  			    dquot->dq_dqb.dqb_rsvspace) >> sb->s_blocksize_bits;
>  		if (limit > curblock)

