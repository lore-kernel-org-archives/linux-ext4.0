Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698406;
	b=QJOn/awhhdXBU+PNCcX4VAhcpo5eEmWwjdT622bOHU6bbcQu7FJk6hzSaUulT3gkSuwL
	 IQI9umP9fE+aFFx6vOFlg1iyryn5vs8nJ78y1UIMCIOj0p7UURoYAm5hq4AdAN9+rNStM
	 MHdC9/WwZ+/XC7FhV9Obsj6JQkwDVodsG1sBh554N2q9BF41x5XctgAd2v52rJxXMA1gm
	 hZVaHv8V/EAcQd+eStxx7XXc2QHl4RlnKm1+tOy9dkHK/rEt4erGgPLMu5EUk++J8CQZo
	 G5HMUAaCCRK2xRtjNLKZWvPvMCuBxZ+4sKSF6Z2QdmIJ8+UUFyroS/XEClHx1rj1wDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698406;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ltt6s4f20pVG2ygaTwkwavg+0CGRZhYF5uCQigcfuR8=;
	b=f5h5Aa+vcbITkIyr5a+W5oegmmJqi7ak4E9CiuNJj2gm1gRBMZpYdzvPgO3TFPQjcwSM
	 FgeRLdcpnrTZZLW5sZ//HhAfoTcI9viJdNmnkuKBGLTDpgFjkW59/UUnYLN6BdwNPwffJ
	 yIeCQGZo8sp/K/94f9eEgEHVGyZIytJlom5NzA/vsSK5ePowZOa4rtM9+mNjzeiPMIXDv
	 tA22Vxp9LjtPHeQwLHt18qryzZmPEu3HMjFaIrolc3KYKh1joA19rvBb1BeTVP37Bm+Sv
	 Dtm6D+H5XFb/jDzFlm/qbclUB5B/cTQdkC0+2tGgus2Gfw0UnAS+ZsoFLfx2Hceyt1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KVzIZqNQ;
	arc=none smtp.remote-ip=91.218.175.11
Received: from out-11.mta0.migadu.com (out-11.mta0.migadu.com [91.218.175.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D365606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 06:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D365606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KVzIZqNQ
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zJTUaBYXPT3iufM6Z1k/ik0aN+OuUUxtMe06z1an0x0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798698403; v=1; x=1799303203;
 b=KVzIZqNQMPlLZPwQrNrtXiX+ShU7ivvfpMk2Hna4/1WfTdY4OiTgat76GN9sCddlcCUvke1q
 dHNU7HiIE7A1As8kdohI8s8trV39VUCOabKuoSSTWpttZn0dOBGRtg8jzK25PEvw3WPn3sZbgWq
 QITWrq4Xm5KROIGvDKE5l/FA=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bf991c2b0cfac52b;
	Thu, 31 Dec 2026 06:26:43 +0000
X-Mizu-Trace-ID: bf991c2b0cfac52b
X-Migadu-Flow: FLOW_OUT
Message-ID: <d8f0b4ba-d23b-4bae-880e-76e61e70c74e@linux.dev>
Date: Thu, 31 Dec 2026 14:26:29 +0800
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
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani
 <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>,
 linux-ext4@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ext4: reserve credits for large file feature updates
To: Forest Huang <foresthhys@163.com>
References: <20261224171438.2773401-1-foresthhys@163.com>
Content-Language: en-US
From: Baokun Li <baokun.li@linux.dev>
In-Reply-To: <20261224171438.2773401-1-foresthhys@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/25 01:14, Forest Huang wrote:
> ext4: reserve credits for large file feature updates

This line duplicates the subject, please drop it.

> 
> When ext4 persists an inode with i_disksize above 2 GiB on a
> filesystem without the LARGE_FILE feature, ext4_do_update_inode() also
> updates the superblock to set that feature.  Thus, dirtying the inode
> can modify two metadata buffers: the inode table block and the
> superblock.
> 
> Two callers reserve only one journal credit for
> ext4_mark_inode_dirty(). If neither buffer has already been modified
> in the transaction, journaling the inode consumes the only credit and
> journaling the superblock then fails with -ENOSPC.
> ext4_handle_dirty_metadata() treats this as a journal error, which can
> abort the journal and shut down the filesystem.
> 
> Reserve two credits in the delayed write end and punch-hole i_disksize
> update paths.  Both can persist an inode whose size crosses the
> LARGE_FILE threshold.  Two credits cover the inode table and
> superblock buffers and match the requirement of ext4_dirty_inode().
> The additional credit only reserves transaction capacity; it does not
> cause another buffer to be dirtied.
> 
> Fixes: 011278485ecc ("ext4: fix races of writeback with punch hole and zero range")
> Fixes: 3f60efd65412 ("ext4: zero post-EOF partial block before appending write")
> Cc: stable@vger.kernel.org
> Signed-off-by: Forest Huang <foresthhys@163.com>

Otherwise looks good to me.  With the duplicated subject removed,
feel free to add:

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

> ---
> 
> Environment:
> - Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
> - Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
> - Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.
> 
> Testing:
> - Unpatched: An unprivileged punch reached ext4_do_update_inode() with
>   one journal credit, triggering JBD2 WARNINGs and ext4 errors.
> - Patched: The punch completed and the filesystem remained writable,
>   with no JBD2 or ext4 diagnostic.
> - Patched: A delayed-write reproducer persisted an inode above 2 GiB
>   through ext4_da_do_write_end(); pwrite completed and the filesystem
>   remained writable, with no JBD2, ext4, or KASAN diagnostic.
> 
> Reproducer and logs:
> https://gist.github.com/ForestHYS/bc785b057b88403073ab5910d4029589
> 
> The patch was prepared with assistance from AI.
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d3..445b8ebfe6c3 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3504,7 +3504,7 @@ static int ext4_da_do_write_end(struct address_space *mapping,
>  	if (!disksize_changed)
>  		return copied;
>  
> -	handle = ext4_journal_start(inode, EXT4_HT_INODE, 1);
> +	handle = ext4_journal_start(inode, EXT4_HT_INODE, 2);
>  	if (IS_ERR(handle))
>  		return PTR_ERR(handle);
>  	ext4_mark_inode_dirty(handle, inode);
> @@ -5248,7 +5248,7 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
>  	if (EXT4_I(inode)->i_disksize >= size)
>  		return 0;
>  
> -	handle = ext4_journal_start(inode, EXT4_HT_MISC, 1);
> +	handle = ext4_journal_start(inode, EXT4_HT_MISC, 2);
>  	if (IS_ERR(handle))
>  		return PTR_ERR(handle);
>  	ext4_update_i_disksize(inode, size);

