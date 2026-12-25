Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188892;
	b=WJ3y1PKqTqzidFAmi+y1WX8HMcmRCUQLdU+AoV2gdScxyJnhExmacRTzbj99HCz6oOAM
	 CzMQpTjifnaBpJfE3EsdM7rh/FlQuyM3YIpWIJTBDLsZCbfKxgSNcVdaaO+gUmUTzzZyt
	 pX942XM5kHnVyZZkxrTGLfAyQu3gRamAjs4QuqwrpfpOk3o9c73w7jV2kY55MGormAv7c
	 tYnXemCQO5HADjKI1hypuXSB6Kb5hS+RIxCYv6oXa//hdxPp27yP6Vc2aNKQdCnGUSDRa
	 CWN+8TOTwfE0dwRedeqogecN9T2+KbNqMw5/xXc+hYQKA1ygzbIWly39yta21YyyFvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188892;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MgmI6JngO55lXym0UaULo0pwndZQA7BjFDpMfpBVGVg=;
	b=cu7+HFMUdu+5mjUHI0/kB1t1dS55ik5nbCk8UsC1U6ua0H8tEv3BM335bAgQfo4JeMdS
	 eYfN+x3budz+cair69lMerSutfSMeflMUwX/ZZWNv/orYQ/mYPNFSZqZsaVyIKXHJtJuM
	 LlYkM3vi4r37tLkgAPFVP6lnHnGU1mjz6kkpTfq8CBBItsBTCzklAyYfSIByWlVTTwtc7
	 69vZAiP7gjQ8UONLEzSTJr5tgyDSZXTYej+/TIogETXdxvRXpOeoygdli9otL6nBLab2t
	 JuS31gpTFZckgcuqfXN+KzwmsW3Ra5GXxWbM5Zh4CVSlOypvLYFkYHRJvkoowFyRvgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4D4606A31F;
	Fri, 25 Dec 2026 08:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F4D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jwffK4JrLz1rqYX;
	Fri, 25 Dec 2026 16:53:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id BF7A640573;
	Fri, 25 Dec 2026 16:54:42 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgCXzZRRLy5rqC3MCQ--.36324S3;
	Fri, 25 Dec 2026 16:54:42 +0800 (CST)
Message-ID: <31ce4d76-0e0c-48b5-b7ef-b164944add65@huaweicloud.com>
Date: Fri, 25 Dec 2026 16:54:41 +0800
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
Subject: Re: [PATCH v3 06/14] ext4: refactor create=0 early exit in
 ext4_map_blocks
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhang Yi <yi.zhang@huaweicloud.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-6-4c55cd5fb5ae@linux.ibm.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-6-4c55cd5fb5ae@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgCXzZRRLy5rqC3MCQ--.36324S3
X-Coremail-Antispam: 1UD129KBjvJXoW7trWDXFW8urW5JryUurWUtwb_yoW8KryDpr
	ZxAFyfCr4UWryYg3WxKa1jqr1Ikw1xKFWDuFWfJw1F93sIkrn3KF1F9F1rCFy7t3yxZa17
	ZF4UGryDCayUC37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkq14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s
	0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xII
	jxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr
	1lF7xvr2IY64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v26r1q6r43
	MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJV
	W8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAI
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUbGQ6JUUUUU==
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/20/2026 4:20 PM, Ojaswin Mujoo wrote:
> Refactor the early exit when ext4_map_blocks is called with CREATE == 0.
> This moves down the exits inside each if (retval) branches. It makes it
> cleaner to apply upcoming changes where we only want to modify the
> CREATE == 0 behavior for retval > 0 branch.
> 
> Also move check_block_validity() call only when we find an allocated
> mapping. This refactor has a minor behavior change ie we now check block
> validity for unwritten as well as written block, which should be okay.
> 
> Suggested-by: Zhang Yi <yi.zhang@huaweicloud.com>
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>

Looks good to me. Thanks!

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>  fs/ext4/inode.c | 22 +++++++++-------------
>  1 file changed, 9 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d3..922ba406fdc5 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -876,16 +876,6 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>  		goto out;
>  
>  found:
> -	if (retval > 0 && map->m_flags & EXT4_MAP_MAPPED) {
> -		ret = check_block_validity(inode, map);
> -		if (ret != 0)
> -			goto out;
> -	}
> -
> -	/* If it is only a block(s) look up */
> -	if ((flags & EXT4_GET_BLOCKS_CREATE) == 0)
> -		return retval;
> -
>  	/*
>  	 * Returns if the blocks have already allocated
>  	 *
> @@ -893,6 +883,12 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>  	 * ext4_ext_map_blocks() returns with buffer head unmapped
>  	 */
>  	if (retval > 0) {
> +		ret = check_block_validity(inode, map);
> +		if (ret != 0)
> +			goto out;
> +
> +		if (!(flags & EXT4_GET_BLOCKS_CREATE))
> +			goto out;
>  		/*
>  		 * If we need to convert written extent to unwritten or
>  		 * convert unwritten extent to written, continue and do
> @@ -905,12 +901,12 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>  		    (flags & EXT4_GET_BLOCKS_UNWRIT_EXT) &&
>  		    !(flags & EXT4_GET_BLOCKS_CONVERT)) {
>  			/* Contains EXT4_GET_BLOCKS_CREATE - mark mapped. */
> -			ret = check_block_validity(inode, map);
> -			if (!ret)
> -				map->m_flags |= EXT4_MAP_MAPPED;
> +			map->m_flags |= EXT4_MAP_MAPPED;
>  			goto out;
>  		}
>  	} else if (retval == 0) {
> +		if (!(flags & EXT4_GET_BLOCKS_CREATE))
> +			goto out;
>  		/*
>  		 * Do not allocate blocks for holes in the context of
>  		 * data submission path.
> 

