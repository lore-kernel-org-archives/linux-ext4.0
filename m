Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602060;
	b=IMbhwl8R679AkLf0CLO2Y4PL41xJEmSluk+gbarNmZgRyR54K+Mi7b1Cz9x1tYwlShz+
	 CQJHJfxoDowIRIH/lIR+DHN6yURrIxcaSJ+2foA4WjzsNMCaJaxnZKeyzq24FX08gqdMf
	 W0N8l8LqNzMFflAGCtzP2WMbVysfJbXHHFVexaAMBFJO6PxGTU5sp+xhZN0QvOE26pvYU
	 bWIL7u0lr+3kDRbALGn+wNQjcjSySAUKXbY9PZr1xFSag48ObNpqVb/sAlbCRIOnAr8ga
	 Ve3KeYZUAMpcFxwkHmiynYvG1L6YU7dsuy4zPaWR5Pu5PYH4Cjw+AS3tKdhbkbepUAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nk99h0uy9GXhN4JnwuDEtaNaagR5HcSfRTV8wUOG8bg=;
	b=DnxFUc/NGHzG1tvJaN5xqSM5QWSG2U+S2G7dct52NDn5gppYPX6Mi8shHl9mke23suMZ
	 U2ld4eQPZqtqaXmam3XG9HTOY6qiBtX5ZDjk0CrjYnichqt5sPTmJrpz0SGK3s5evL22M
	 38TFQvAEiw96MjCiFuGDkrZ1RqBD/yLA8sxOPMMZLmQvkFBvriHic+QdYP6EB3ZKyPAIt
	 MudrARL82rFdDoCxebDiZj5Aa6TpKfZ78gaifRhbVEJVtIgmHx/viW1P9Y3QUM8Vu/ctY
	 Px4x2rkGjmv6av23Z61+9jtIkHhcF2QhDH3Cr61BLxZpLsxvIfhL82fvoKIGTa8jnJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qz+sa8SH;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EB8606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 13:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qz+sa8SH
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f56d1a2401so5299385ad.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 05:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602059; x=1798206859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nk99h0uy9GXhN4JnwuDEtaNaagR5HcSfRTV8wUOG8bg=;
        b=qz+sa8SHSl8Ygtb4hBJCUSl6bHHXFMuQpKkRzCC6ef0jlNMmE2mXzX7vRuC81ag6HK
         NPvhYH2fksZ2WyK7mwWBwaHUa0Y3BwAkzvjZRkH13Xu98eVzVSQ3D+OfVVBAsnwmaSz9
         ZZV24uwIzq2vIBb0AFpfMHYWLp550wPdRVTs6dbh+eEQXKVICbB/cga49bIpau4EZens
         Cv6k+yQFDrkvD/Rw8XITFy2Zxm8sCmBCED8/8Ulg+lpN+kMNEFx87MQ3ngNNyXq1JlvD
         oLnjSjyI4qAH559Zg6p6pEjhFa33Mokbe+eLyWMb7RtZPP+6EGstl3H1z9QzU7Vfkg9J
         YHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602059; x=1798206859;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nk99h0uy9GXhN4JnwuDEtaNaagR5HcSfRTV8wUOG8bg=;
        b=mVwwSj47ZXd996kjDzr7SuaDRvB84mVo24NQeCr9sTObRZU86jA/bnzIPi4yNyXyPZ
         wVUmKvMyoNJnPazO67MZOostRczS7rlGNAA1vzxTicIJCpo0CuB6AG6bui/+81tOo6vs
         B2Fm/iEEct5pURe+mQSWM0vgtU9ByqtxQMMwRCv+zRdhBnkmMvqWT3dbrN1uQ7yBEk9C
         O2Cw4kl+XErmAeHvYvvedMUdbhMXRL0NrbIGB8qcE+zIssfhg/qrI0CLN723NTQ7xlu9
         Vnc4nvGgSPLywSASiQs7NXUWQxsz5KyRQnpZcj/BBasANM+Cp0BLj8rC1WMMXo6LSBNC
         GFNQ==
X-Forwarded-Encrypted: i=1; AL+hErEMx695Zf8PknbYfxfULW+ldxSQPlvM5kWv50wiDyxj9yncvslt+23XmiUQiWOm14AtYuvXbavXYNg3@vger.kernel.org
X-Gm-Message-State: AB4q+uHIrCFsQ1vjudjxvdnbI0qEEKBQIVbe6cNFgNN3sMF751zkMBxI
	YnDeoew4lZu9f4jd8g7ymAMW2Z/9LXbOyiZJ/fwHofmo1qQDOrga5g8o
X-Gm-Gg: AZFdTZdAtYg3Fcmn0ffj/2+caa8KTkTUQKjnK/oasE2zS5E78/xyHSIo0HlVC5NROSJ
	UdhmS+k8AO886uXkYkNxuBwqXCOgT1t6qx679xgI09Z07R7uxuS0DSZufVFyWeN81O++fHzJlai
	b09LYCS/LklBUFfuRLhhAph9DRWdYXbMFyiCEzlR+OAH4ObmfF/2jAVCfl8ZAgyhh9quWlwn1jV
	kYQBCH/R5Jt3XUXhs1BWkhWCRrRm2XwjFH51Av86eOsyCdxkKoA9x8iAd/G4h87P/roTwtK4CaM
	alUxSbDP1e3og3APK4DfH/w2EkEJbo0jQ4iq+M2H72/POPFqMgmQ4Kjb/0GT8QtaEFSjgCkVC+6
	XqH/hkXxE3XrlvV0DZgi312Uql8F97+x+3DjG7tqtsBBOnkh0rfU3BlI7pzRj6lqvnKd+5LpYay
	2WFloOPdnmVh0aSQxqeAULhPveI8kkMq8Gab3Txy/V5r/vYiImVfTvmAXTZDnhanOdIsN2OHp6/
	5xOcRkVeY4fu1sWAFpb3b6+Y8OWwjG9wO46Tvmjt1qsJb4vqOI5xVl8fjwdzCaRrUXaQh8LxD1W
	Jd7nGOgwYFUnpXCcRJ3QddcLN47yBkHKE4uKQx5erFa5bqes2g3x4+bbHQvTf/pMiMQh+A==
X-Received: by 2002:a17:902:e5cf:b0:2f0:dbe8:bb7d with SMTP id d9443c01a7336-2f56b692d15mr26187035ad.53.1797602059267;
        Fri, 18 Dec 2026 05:54:19 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm97525705ad.49.2026.12.18.05.54.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:54:18 -0800 (PST)
Message-ID: <8487dd75-d1d4-493d-9a75-8b5ab3c1bc99@gmail.com>
Date: Fri, 18 Dec 2026 21:54:06 +0800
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
Subject: Re: [PATCH 3/3] ext4: drop the punch hole writeback drain on the
 iomap path
To: sashiko-reviews@lists.linux.dev
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, tytso@mit.edu
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-4-yi.zhang@huaweicloud.com>
 <sashiko-outbox-272893@kernel.org>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <sashiko-outbox-272893@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/2026 7:28 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Critical] ext4: dropping punch-hole drain in ext4_punch_hole()
>    corrupts freed blocks
> --
> 
> commit b961dc46e1ed725d2e5140aca2eff14586a97ddf
> Author: Zhang Yi <yi.zhang@huawei.com>
> 
> ext4: drop the punch hole writeback drain on the iomap path
> 
> This commit removes the unconditional filemap_write_and_wait_range() call in
> ext4_punch_hole() on the buffered iomap path, relying on AS_RELEASE_ALWAYS
> and iomap_invalidate_folio() to clear the dirty bits of punched blocks.
> 
>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>> index 0a4793c7f71b9..24bffa6534995 100644
>> --- a/fs/ext4/inode.c
>> +++ b/fs/ext4/inode.c
>> @@ -5397,14 +5397,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>>   	ret = ext4_zero_partial_blocks(inode, offset, length, &partial_zeroed);
>>   	if (ret)
>>   		return ret;
>> -	/*
>> -	 * On the iomap path, partial invalidate of a folio without an ifs
>> -	 * leaves sub-block dirty bits uncleared.  Drain writeback before
>> -	 * removing extents so that any bio in flight on a partial folio
>> -	 * completes against blocks still owned by this inode.
>> -	 */
>> -	if (ext4_inode_buffered_iomap(inode) ||
>> -	    (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed)) {
>> +	if (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed) {
>>   		ret = filemap_write_and_wait_range(inode->i_mapping, offset,
>>   						   end - 1);
>>   		if (ret)
> 
> [Severity: Critical]
> Can dropping this writeback drain allow writeback to corrupt freed blocks
> when a partially punched large folio is writably mapped?
> 
> When a dirty large folio has a dirty PTE on an unpunched subpage and a
> page-aligned subpage is punched, truncate_pagecache_range() leaves that PTE
> mapped.  truncate_inode_partial_folio() clears the punched block's dirty bit
> in iomap_invalidate_folio(), then immediately calls folio_split_or_unmap().
> 
> Because iomap_release_folio() returns false for dirty folios, folio_split()
> fails with -EBUSY and falls back to try_to_unmap().  try_to_unmap_one() sees
> the dirty PTE and calls folio_mark_dirty() -> iomap_dirty_folio(), which
> sets dirty bits across the entire folio and re-dirties the punched block:

This does look like a valid issue. It can be triggered when punching out
part of a dirty large folio for pages that contain full blocks and then
failing to split the folio, though the conditions are fairly strict.

However, this should be a pre-existing issue, as the traditional ext4
buffer_head path can also trigger it. I believe it should be a problem
in truncate_inode_partial_folio() in mm/truncate that needs to be fixed
separately.

Thanks,
Yi.

> 
> CPU0                                CPU1
> ext4_punch_hole()
>    truncate_inode_partial_folio()
>      iomap_invalidate_folio()
>        clear punched block dirty
>      folio_split_or_unmap()
>        folio_split() -> -EBUSY
>        try_to_unmap()
>          iomap_dirty_folio()
>            re-dirties entire folio
>    folio_unlock()
>                                      ext4_iomap_writepages()
>                                        ext4_map_blocks() -> extent valid
>                                        submit bio for punched block
>    down_write(&i_data_sem)
>    ext4_ext_remove_space()
>      frees physical block
>    [block reallocated]
>                                      [bio writes to reallocated block]
>                                        <-- silent data corruption
> 
> Because ext4_iomap_writepages() takes neither i_rwsem nor invalidate_lock,
> it can submit a bio for the re-dirtied block before ext4_punch_hole() takes
> i_data_sem and removes the extent.  If the freed block is reallocated before
> the bio completes, writeback silently overwrites another file or metadata.
> 

