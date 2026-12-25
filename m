Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798199284;
	b=NDNkJBdp2XdakkN0UOwm6X6/kdAUsYUZXNfGvr1uBGTkhgdLpy70A2SmRhMXpZN/k6BT
	 nOYIMNcGwHXTS1XGGPijUGU9TKxCZSVwMfNTjEFPgHzdykf7V3jnNNda7bpA7/PiFA0Os
	 01ClBS7P/U1zWEgLOhSdLqwC3t5oxPJfTEaFis5DwkQehE9oy2tMZkdVS1xjC47swvIkM
	 JOakoaZT1HTJQ8IeedjRUnNL8BbxZGKr++6/LHWv7n1OzREKH28oOY2R19g7HGzq3v8Li
	 RK5rJlzacJveuzmLkItasRUut3nkyZ61ETzsGykkKdZ4w1V6MxX6OwIt8dusYlrlwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZlB6FHBbNlGyXehfF1DgAQ5AtqCFbqVxJU7SDsM7wBI=;
	b=I6HDgBOkenDwLUcCC2CinktANldYgIdnRTjF3RxFCIeTm6azvnqBQuKFW9NwdIJhNkKS
	 PDRSWJNMFbWopFPxBLUGKFKH0a+hRx2huPlFFqiokGBCJWzNqNSCGVmrkmrVkFY3eGZUY
	 2QGV+iY4t+2mFg0fc29nBgnPhhiP6YCBV0Et2f6y1F6911Q/n4fJRHEvt9P3/814nlCkZ
	 GDX8T2kraTtm+nsrKg7GxFKv4lDuJQScdBP8Rc5uuEi+mk0jThJsv/Azfj3NDvw1VK9Hf
	 MGYmN9+V8JZimAnAJSWX24uQpa+XKUyTfabfKUW+pB2TXhqL3C1z1govZ6Vs/M4TOhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Xcn/P6VC";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D53606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 25 Dec 2026 11:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xcn/P6VC
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f76f7542edso25320135ad.1
        for <linux-ext4@vger.kernel.org>; Fri, 25 Dec 2026 03:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798199283; x=1798804083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZlB6FHBbNlGyXehfF1DgAQ5AtqCFbqVxJU7SDsM7wBI=;
        b=Xcn/P6VChl/R+GrtbUSzMC0Qf7xSv/PybBIi4JxtPvD9Pxwf5LviNQK5AoVie5kkG5
         gU0+Y1hmbizv1NqovFEr12eG+qP1jhA/ZgJM70b7IRrvHH39/l3Q0768RGismm0ulogZ
         PPevrX1x87IXOj6puAqejAm7KfDyz50xRJczdZVyygjMxoxgCAEGkhpvvfa2tEJV5RK/
         oSfRqiGfKUMd4ueNsBf4SZDH/3b35QMskI87g3uzR0vMes1qCD/NQ2mVD9giDl/N8o8c
         Zsunp2IHpHil/t4VXcHIGCIASWuKUHTCQpDiT6Cj+TjpR6YexKCvucDD+fj66htjPAIi
         Jplw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798199283; x=1798804083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZlB6FHBbNlGyXehfF1DgAQ5AtqCFbqVxJU7SDsM7wBI=;
        b=GPt/x2g9eVtximpXSZAwgDeYCCDtVCNxde4H0sICx0Axbf3k6DZF7M9guiy7zd7/o1
         3PaBABmGXfr2ayQuDh9biwyz/UtW2yxJ6L4XNdIPzEO5aQ05q2ErAGy3Tcx7L7iml+3I
         0dGtRqbShTcg6ZDk38EnwSIHpHbwIasDX7glPZhkf2N3sLhIAQMJDgVhDmX6XGvlbOTK
         j+Tt94bE2bDd/NNtkuU6M43yeD72V+QkXqfkq13xL6CGTgSb2NKdlIIwo81OeWM8BOvl
         0gmifDjbfuon/A48amGMTKSAwkjqlBXIgbE57ZRRiYuu6l4bYNuvfqeQ7AvIeAyGSWpA
         NXqw==
X-Forwarded-Encrypted: i=1; AL+hErH4N+q5H43s26GqCvoQOcxGuC7fdBlteWQ65CtninRi36BJNcQlartS0GUHTKHUHRX23DjNr0MeGvzI@vger.kernel.org
X-Gm-Message-State: AB4q+uGl7a4wyOwRK4tivivQaM/ZETaetF9xdkdj9zsl2PEYxUqVrQh7
	9WLWLM7W5MKiHMW3ems2QWYPgwi9W48m+uD/hsfrCHA4Kzu37SgqBvSKUFTIVQ==
X-Gm-Gg: AZFdTZcuP09a7w/El9Ptqip0ssQGJD14N+cna5EcM/Wu+Kl7Smqc0KJXEq3zvtA2MrS
	NzXEtPqOSepkDl9fZgXz/ib23qiw1j1GiVrSWdi1Jeiv0e7x8qpR/abUr5JM160e9G9D0YhWboo
	+0VHAFyZ3qQQEvUK9XIKGRRtEeUdMKyibbT08e26Dms1P7NqqQ3gU7ujwV0qRUuQJvwgKt4Sw6e
	n2GeDN2J5x/ziWZBTGgJhMe+bzarxSCbjij/pQOyR1Dzjn6Fy6Q7YCVulca17QEwiKn+zzCu28u
	vcro15HI2FUifwJY1Kljkc4USHy2fhz/FW8nd1Kx7k/la76Q0WkBoz5x11CJX3gaTA/al299qP3
	VRo/F4aAtRgt322pGrHu3Ep/qL10QAiGvFrVP8fdH1hrZvEoK5QpNQUhENoF2Rr4FxcjRPpXEt6
	EfXwkx/Hq5ybyIYV4xEcy4dO4vZCIv5+S4QIkWeBj9Vx9zf9L4hO+V6ub7PzGPUES81SKgr9ORg
	63Z4VrHWOGq6gyDRBdtgPdIUEB+xMObJvotJKf7tEJNtL6PBxlufFAwoEH8erIIXtnfLdbPx5Cm
	5M75MDoYhjyU+XQ1z0kozya8FMcuRbE9Q3AmGwlUG9L4PUdtfcKG/pqoyjODI2UP6Sgrjw==
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr10331109a91.62.1798199282766;
        Fri, 25 Dec 2026 03:48:02 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.207])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a24bsm15112208a12.5.2026.12.25.03.47.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 03:48:02 -0800 (PST)
Message-ID: <ebae3567-a458-4e21-b877-da29c947ca51@gmail.com>
Date: Fri, 25 Dec 2026 19:47:54 +0800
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
Subject: Re: [PATCH v3 07/14] ext4: add support to track convert pending
 ranges in ext4_map_blocks()
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhang Yi <yi.zhang@huaweicloud.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-7-4c55cd5fb5ae@linux.ibm.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-7-4c55cd5fb5ae@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/2026 4:20 PM, Ojaswin Mujoo wrote:
> Introduce a new get block flag to indicate that the caller is about to
> issue IO over unwritten ranges and hence wants them to be marked as
> convert pending. This allows upcoming changes to query such ranges before
> trying to zero them out in endio.
> 
> We need to be careful to always add the CONVERT_PENDING extent status entry
> under i_data_sem because the upcoming changes will use that sem to
> serialize with the endio zeroout path.
> 
> Co-developed-by: Zhang Yi <yi.zhang@huaweicloud.com>
> Signed-off-by: Zhang Yi <yi.zhang@huaweicloud.com>
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>

Thank you for the update. This looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>   fs/ext4/ext4.h              |  9 ++++++++-
>   fs/ext4/inode.c             | 39 ++++++++++++++++++++++++++++++---------
>   include/trace/events/ext4.h |  1 +
>   3 files changed, 39 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index dc2c181337a1..46a237decceb 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h
> @@ -749,6 +749,12 @@ struct ext4_new_flex_group_data {
>    */
>   #define EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF	0x1000
>   
> +/*
> + * This range will get converted from unwritten to written soon due to endio
> + * conversion.
> + */
> +#define EXT4_GET_BLOCKS_CONVERT_PENDING	0x2000
> +
>   /*
>    * The bit position of these flags must not overlap with any of the
>    * EXT4_GET_BLOCKS_*.  They are used by ext4_find_extent(),
> @@ -767,7 +773,8 @@ struct ext4_new_flex_group_data {
>    */
>   #define EXT4_EX_QUERY_FILTER	(EXT4_EX_NOCACHE | EXT4_EX_FORCE_CACHE |\
>   				 EXT4_EX_NOFAIL |\
> -				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF)
> +				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF |\
> +				 EXT4_GET_BLOCKS_CONVERT_PENDING)
>   
>   /*
>    * Flags used by ext4_free_blocks
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 922ba406fdc5..52ac425b2cff 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -745,6 +745,9 @@ int ext4_map_create_blocks(handle_t *handle, struct inode *inode,
>   
>   	status = map->m_flags & EXT4_MAP_UNWRITTEN ?
>   			EXTENT_STATUS_UNWRITTEN : EXTENT_STATUS_WRITTEN;
> +	if (status == EXTENT_STATUS_UNWRITTEN &&
> +	    flags & EXT4_GET_BLOCKS_CONVERT_PENDING)
> +		status = EXTENT_STATUS_CONVERT_PENDING;
>   	ext4_es_insert_extent(inode, map->m_lblk, map->m_len, map->m_pblk,
>   			      status, flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE);
>   	map->m_seq = READ_ONCE(EXT4_I(inode)->i_es_seq);
> @@ -796,7 +799,6 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>   
>   	KUNIT_STATIC_STUB_REDIRECT(ext4_map_blocks, handle, inode, map, flags);
>   
> -	map->m_flags = 0;
>   	ext_debug(inode, "flag 0x%x, max_blocks %u, logical block %lu\n",
>   		  flags, map->m_len, (unsigned long) map->m_lblk);
>   
> @@ -821,7 +823,9 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>   	else
>   		ext4_check_map_extents_env(inode);
>   
> -create_retry:
> +retry:
> +	map->m_flags = 0;
> +	map->m_len = orig_mlen;
>   	/* Lookup extent status tree firstly */
>   	if (ext4_es_lookup_extent(inode, map->m_lblk, NULL, &es, &map->m_seq)) {
>   		if (ext4_es_is_written(&es) || ext4_es_is_unwritten(&es)) {
> @@ -887,7 +891,8 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>   		if (ret != 0)
>   			goto out;
>   
> -		if (!(flags & EXT4_GET_BLOCKS_CREATE))
> +		if (!(flags & (EXT4_GET_BLOCKS_CREATE |
> +			       EXT4_GET_BLOCKS_CONVERT_PENDING)))
>   			goto out;
>   		/*
>   		 * If we need to convert written extent to unwritten or
> @@ -898,10 +903,28 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>   		    !(flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN))
>   			goto out;
>   		if (map->m_flags & EXT4_MAP_UNWRITTEN &&
> -		    (flags & EXT4_GET_BLOCKS_UNWRIT_EXT) &&
> -		    !(flags & EXT4_GET_BLOCKS_CONVERT)) {
> +		    (flags & (EXT4_GET_BLOCKS_UNWRIT_EXT |
> +			      EXT4_GET_BLOCKS_CONVERT_PENDING) &&
> +		     !(flags & EXT4_GET_BLOCKS_CONVERT))) {
> +			/*
> +			 * If the extent status tree changed since the lookup,
> +			 * the mapping is stale and must be looked up again.
> +			 */
> +			if (flags & EXT4_GET_BLOCKS_CONVERT_PENDING) {
> +				down_read(&EXT4_I(inode)->i_data_sem);
> +				if (map->m_seq !=
> +				    READ_ONCE(EXT4_I(inode)->i_es_seq)) {
> +					up_read(&EXT4_I(inode)->i_data_sem);
> +					goto retry;
> +				}
> +				ext4_es_mark_convert_pending(inode, map->m_lblk,
> +						map->m_len, map->m_pblk);
> +				up_read(&EXT4_I(inode)->i_data_sem);
> +			}
> +
>   			/* Contains EXT4_GET_BLOCKS_CREATE - mark mapped. */
> -			map->m_flags |= EXT4_MAP_MAPPED;
> +			if (flags & EXT4_GET_BLOCKS_CREATE)
> +				map->m_flags |= EXT4_MAP_MAPPED;
>   			goto out;
>   		}
>   	} else if (retval == 0) {
> @@ -944,9 +967,7 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>   	 */
>   	if (map->m_seq != READ_ONCE(EXT4_I(inode)->i_es_seq)) {
>   		up_write(&EXT4_I(inode)->i_data_sem);
> -		map->m_flags = 0;
> -		map->m_len = orig_mlen;
> -		goto create_retry;
> +		goto retry;
>   	}
>   	retval = ext4_map_create_blocks(handle, inode, map, flags);
>   	up_write((&EXT4_I(inode)->i_data_sem));
> diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
> index 4313694cd4e9..fb18fdcb3003 100644
> --- a/include/trace/events/ext4.h
> +++ b/include/trace/events/ext4.h
> @@ -46,6 +46,7 @@ struct partial_cluster;
>   	{ EXT4_GET_BLOCKS_CONVERT_UNWRITTEN,	"CONVERT_UNWRITTEN" },  \
>   	{ EXT4_GET_BLOCKS_ZERO,			"ZERO" },		\
>   	{ EXT4_GET_BLOCKS_IO_SUBMIT,		"IO_SUBMIT" },		\
> +	{ EXT4_GET_BLOCKS_CONVERT_PENDING,	"CONV_PENDING" },		\
>   	{ EXT4_EX_NOCACHE,			"EX_NOCACHE" })
>   
>   /*
> 

