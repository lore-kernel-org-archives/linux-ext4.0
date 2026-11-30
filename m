Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041418;
	b=E/rIEzghob9wxTjr28U7Y7yIR5TqeoI4LFVawnMyAeMOIUH7GY2f4PSLJIwlchXiZ+Sc
	 8eo6IMsFY9PSxPInH4ZB4y5mHU6Sj5QP5i7FAfoeZyAJ9K/SIM36QHU55GCDLjwNmedCA
	 uKnWV6dTDSXu5oGx9vF5DtWqhkyrblwrAfqjNGFJ8p2iLes31qip8nfd6Q/kp2b3oMlYc
	 hCe2DDnE5mMM6MkMU4lBsoaUMj6t1r+gRtEOjOxoV69YiCJ55IXEPsmAeq+R8qKagpIOQ
	 LroC+K+bCjz5vBRlbeS44QdXLYAb3qS7rdz+Mlwru7SY0fCp+W8aIdKGyTFEfHnpxvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041418;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jPqxMTIzsZd9I6Rf/s3hBvLDy5BWvOiclP6wQUmB3EU=;
	b=n2hbsd9KXUDDJSPIt/qSyVUOvUur6toCfgS5PUFpcarQpL92wHQkiBOZXY/Sh53D1NFu
	 TFZPsxkUcKyD03dI+3nszYcazjReE0jrl9SvxUquknjR0UzRE9nihiCflnTmRdBdLa1LJ
	 Tqp2Bp6W9kzpLpmu5x75SP6czPYMcXTsBy63Nx7yKNFYwdwNynaQcjmvmnxYWn+qVnsx2
	 nSHXR66LdkEtICnJsJ53Fp/uS+UxGZ1o9kc1Xeqm4NU2ZQ6slXvxlkwJI6nCCmd0bP+bY
	 AmltvlE58zOHFlF/ACAntAlfThX2IoDsFUtmRNuDTT90xlEOFl2OXwAHMUzbYLK7kaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=none smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481D3606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 12:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481D3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jdNTZ4cYxz1rrK1
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 20:23:14 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id E5E884056D
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 20:23:26 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgBXkO+9ag1r2EmbGQ--.49239S3;
	Mon, 30 Nov 2026 20:23:26 +0800 (CST)
Message-ID: <10636c72-5d5b-4274-a007-bed73c500996@huaweicloud.com>
Date: Mon, 30 Nov 2026 20:23:24 +0800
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
Subject: Re: [PATCH] ext4: mark extent tree block reads as metadata I/O
To: Xin Yin <yinxin.x@bytedance.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
 jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com,
 linux-ext4@vger.kernel.org
References: <20261130080420.797601-1-yinxin.x@bytedance.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261130080420.797601-1-yinxin.x@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:gCh0CgBXkO+9ag1r2EmbGQ--.49239S3
X-Coremail-Antispam: 1UD129KBjvdXoW7XF1UGw4xur47tw4xCw1UGFg_yoWkCwcEva
	1avrs7WwsxKrn293W8CF17Xr1rKa40kF1rWa40qF95Za4UZayruF97Cr47urZ5CF4Fkrnx
	ursIqrW0yrnavjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbwkYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E6xAIw20E
	Y4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwV
	A0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x02
	67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267
	AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80
	ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxAIw28IcxkI7VAKI48J
	MxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwV
	AFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv2
	0xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4
	v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AK
	xVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU1veHDUUUUU==
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 11/30/2026 4:04 PM, Xin Yin wrote:
> Extent tree lookups can issue synchronous reads under i_data_sem.
> A writer holding an active journal handle can wait for that lock,
> leaving journal commit waiting on I/O queued by blk-throttle under a
> low read limit.
> 
> Submit extent tree block reads with REQ_META so blk-throttle can dispatch
> the metadata promptly while still charging it to the issuing cgroup.
> 
> Signed-off-by: Xin Yin <yinxin.x@bytedance.com>

This makes sense to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>  fs/ext4/extents.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c..ec1ca2b90c7c 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -578,7 +578,7 @@ __read_extent_tree_block(const char *function, unsigned int line,
>  
>  	if (!bh_uptodate_or_lock(bh)) {
>  		trace_ext4_ext_load_extent(inode, pblk, _RET_IP_);
> -		err = ext4_read_bh(bh, 0, NULL, false);
> +		err = ext4_read_bh(bh, REQ_META, NULL, false);
>  		if (err < 0)
>  			goto errout;
>  	}
> 
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48

