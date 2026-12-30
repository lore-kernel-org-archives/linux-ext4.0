Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599486;
	b=T0ZHKS5He7ZWtf1BbKvR+Kjelk9KlWMg3CBJs4gndUYnCBgC4bFUtZBe4W8vUFIDTcVo
	 lN/ZD0cyez5NTlyufxP/pakM5S67Sn4p+aqGPid61uZnUE+wgAljOrEL9jR9b3xdk+Px8
	 Xo3nmMiRWGAp92cmCOc//hit3L130+HojwJDhuv1RPfW6Yoz80EDS3l4g6V8DzIX/ejNp
	 8rxKflv47CZZLtj4NV2hShWX5AsecBIck5dFqYo1/BJ3z6DEFYwqML/YalmbxrfjP8Jxz
	 sceikEVNiV0/0d5R+wMfp+KiuLN1a/sQsGLq7CXxcmKMeDKcDU6gpZzxoG0ASJu+T2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599486;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UyjWK6xMTzEb37OPJcmO98mDQedBBVMliQykcO75lMg=;
	b=poiD5zFGFguBrgbHVAnNmACkLAPmowuYwPMK9FtS4qwPpBiVkE4ZfGWQoT1g+K23fClf
	 u6oupWWkstg5LQLVo/E7IrYyNylKucCY77jGWS1immkooFd6QOyiuQMygADDJ/cJ+/6mE
	 0MWDc5Tx58h06e0GJsEEHhL0IOGF/llNK8yHPHK21miU6qj3iRtJu33818gmtxclhhBQJ
	 AwlkQ9w7a4pL9WOvm/oQgziNONQR0BUiydn3b89usgZShtDopx/jf22y/Npi8d3Q+4Sqo
	 KVULEj9chf9paWmXL+WQ0hQjtLH0Z1ex0qWKEIljTWAWOSmcenEGe7u/d6THDZh4gAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K0y8lDJZ;
	arc=none smtp.remote-ip=91.218.175.57
Received: from out-57.mta0.migadu.com (out-57.mta0.migadu.com [91.218.175.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1103606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 02:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1103606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K0y8lDJZ
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VKk4vAZLvHuoK5L504H1N421da/hzpsYq71q12u4GAM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798599483; v=1; x=1799204283;
 b=K0y8lDJZ71I2N+OX22XkEiXh6j7hEJzvcuBZwaBZ+lNm63wERWQ4MF0mGk+NXcD1EJd3LImw
 jrHdfdZowfDpxDgprpL4wvv1cWIOw6DOyuU7wo4lvDMfEHZr+2fn3zHM0EwwKzB/G/qQPNuZelH
 fMf9kP7GNt8715f0+i8nu56k=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a3d841a6711d10b1;
	Wed, 30 Dec 2026 02:58:03 +0000
X-Mizu-Trace-ID: a3d841a6711d10b1
X-Migadu-Flow: FLOW_OUT
Message-ID: <1371f3f7-b558-4764-8abe-98ba79f0ac22@linux.dev>
Date: Wed, 30 Dec 2026 10:57:58 +0800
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
Subject: Re: [PATCH] ext4: check RLIMIT_FSIZE in insert range
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
 jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com,
 yi.zhang@huawei.com, namjae.jeon@samsung.com, a.sangwan@samsung.com,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116185810.82581-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Baokun Li <baokun.li@linux.dev>
In-Reply-To: <20261116185810.82581-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/17 02:58, Hungyu Lin wrote:
> ext4_insert_range() grows the file by len bytes but only checks the new
> size against s_maxbytes. FALLOC_FL_INSERT_RANGE can therefore make a
> file larger than RLIMIT_FSIZE allows, while ftruncate() and the
> fallocate() modes that extend a file fail with -EFBIG and SIGXFSZ. xfs,
> f2fs and ntfs3 already refuse to insert a range past the limit.
> 
> Fix this by validating the new size with inode_newsize_ok(), as
> ext4_do_fallocate() and ext4_zero_range() do.
> 
> Fixes: 331573febb6a ("ext4: Add support FALLOC_FL_INSERT_RANGE for fallocate")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Nice fix. Feel free to add:

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

> ---
>  fs/ext4/extents.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index ad0d80e33f60..94b9e091ef5f 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -5803,6 +5803,9 @@ static int ext4_insert_range(struct file *file, loff_t offset, loff_t len)
>  	/* Check whether the maximum file size would be exceeded */
>  	if (len > inode->i_sb->s_maxbytes - inode->i_size)
>  		return -EFBIG;
> +	ret = inode_newsize_ok(inode, inode->i_size + len);
> +	if (ret)
> +		return ret;
>  
>  	/*
>  	 * Persist the pending zeroed EOF block to ensure i_disksize

