Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733963;
	b=x5Rp30qReLjdIT3Aa6ClMnNoJmQwGHWsS3G//+1Tu9lXWma8G4/ItxT+SpsqDRfUpTXu
	 z2LATbyzf0wXNDibwqQaqTeI3YS+3Cny73b2OVBFK1Dq3C/RBsUNhHoa4Xe3x4ASCi85H
	 SsgwQ0AOTyfBo7+RPjZ4RBaIkIv00UK+HASynvgVOM2t+PCpRsN4ydA1ALny8W+Gub467
	 m1akiiMT5sxhkj9ZxQvOa07QNWsvV0xvDZyZnMc/30BBYNMpvGSVpS1wHeTdZ2VBZADqV
	 QH/0A+wkWlat7UDc0NWkSuWF/wG84dirMwg+2b3DXKKQZN+wq40U3YaF5ZcDLrt4VAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nGcpHf+JWsKBOa66IiR5aHqacHKMivfs29DkOwpXJkI=;
	b=cLa8XzziN2AddctPfT3ymnrYEd6wcet9+JcoEpjJujoFoK6Sn5BSWaMauN5w/PUtCxTW
	 yBWc/YmSRpn/8J/hhc6g5b3PVz56VMTCkfvmFOhYzvnZasU4/wrbeqE6PviiBtER2uUoA
	 Z2A6ytEmjLukuEIKSbV37C9CSqg7gW0L4cvGy8m+1hQ0mpRuFVRryCeebXddpbBzUZE9B
	 GfmGH9SuyZ75pW46sKWy7EvkVtfHHxhwmc/FA76ux38GRaEtuwSTGbWW9RKfDoRxVw4ug
	 3rffXcY7jI5Pm19bo0Yy48D8gJQRTXgCwN3g66q/JuoBE5LaI6KYJNfWPBL7FEwTcmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqoIQWWx;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB4A606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 16:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB4A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqoIQWWx
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f712c0186cso47356965ad.3
        for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 08:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733962; x=1799338762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nGcpHf+JWsKBOa66IiR5aHqacHKMivfs29DkOwpXJkI=;
        b=zqoIQWWxwcd9sATwktj27pyhqFQpqkLKoAA+La29pT7fYHy7w86a32a0TtXT5VuMym
         KWas5axpY5fs4pCx/czR2RDeYYtlgR8gBsYZTrcGsIIGGxPAtpnt3YOPRmWPZ7dlKOl5
         0jKwaT6Og/mAo8154TZfPx4VfC93eRKmcwZkXntVP3GteutujB8dHoHNCOg29i/b9i1b
         sa1CVFznREW61MKsCjuDdE1EJAkdLDHP6BOLe3cZNK2DFViGEpYItNaUvah7X5KC0ULL
         v5UMLwWcWr7I/ccB4/Iu4AcTgX3qFaRY4vipDmm2GE1fjf5LuA43QEDqqfJYDmOkprlZ
         +y5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733962; x=1799338762;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGcpHf+JWsKBOa66IiR5aHqacHKMivfs29DkOwpXJkI=;
        b=XmIig/K0RZ+R4Q6QZPpgV8FvvPpq11FMinVvanG1gOI+JXHbtyKW1KmXOnBfxI5cRP
         FF8lMz+c2MwQc51j32EzyNqNIfQxCvmO7//VPmp9TETH1lntSxmAksbpZ0o7rtoGGkfW
         oGz47+1csp9IMjbTeNRAqYjtQ9wY8TQqmEl7Ft1xYlIjBjHIRYbvj1gPdG04QK++gK+X
         ghEyBl09gliEEwPKeQK4E17BmMkO5Edh7xVPTj9Opm8SFoZHb6AXpQWpbQA2tosXX16f
         Ny7M50EO5wTzcT7ykbNrjgdJh1Defen4D7hZ6gZzipvlsgclfAjCTBxfIaTbb20ATi6y
         1SsQ==
X-Gm-Message-State: AB4q+uGNFxHTQNJWKQ4MQIzjRdL36SK0cFYVoCQQ5WMPQFtnoQngXnFs
	ak4hPp3utLG8qS3lQfPNWdJIdgE0RSFpqsbJH+chu77o8LDWY/H4gVus
X-Gm-Gg: AZFdTZfvYlL+T5I7TyN2JLHGD/wGm16x08H2lzFZHGmJCCSPfnS3PPAJ4BvEdYx4lgD
	Y0MAo8Gzwp/AxcXpCw0N4kxowy9CbzYYMz4UKDky1miXdC1BdKH15VGo5k09xDzN5c7dyBhM/Le
	ttKu1I9ZGn5TJ/Sft/MgJuyv0NwkbLx+E4P1fPueYiNOx7SMoB8Ihji0FzjL6WxIQDgn1mtnwAw
	0iy7HLwmawJCRlS7Dl0jB48eyzx/q7UvMTbPlRj91gboO3vGEZVcsGsc7sETXRt1LaP3rmQOYD9
	/vGJQ99roDeX68uGWrtpBesA4q2CUBOFHcGrXSEaqC0+bcHpFGnYZrKT6dmzKqM/7/jAk9oiGj7
	ABIT5uplt18/r7icYLCCuuG72Zn1WQC9VFtBWsVeMUdZJ0k9U5Ufi4Nukm+1BB5bRKEntTpYT+W
	LMTNz9BAHt8RywS6WRW1qxHPlkT9+GwodzN5iLCndr4leT+pqnn+zGXnuDktX2ilUJYUlP0rmXQ
	RaWT79sOqKyF+dwTCYJkc44FUYCEAFLK4nwLw9UINlk12iGa8ngRQ27qQEu3UW8pLhVIWcP6SXd
	Ppc5MKcEYArqSZDirjUfjgyhcaM5fzgB0aErx02s2WutMSMwxzPN9+/wabxCeog3P7F+wQ==
X-Received: by 2002:a17:902:ec8c:b0:2f5:1ae4:1a1d with SMTP id d9443c01a7336-2f772305b70mr277276135ad.56.1798733962043;
        Thu, 31 Dec 2026 08:19:22 -0800 (PST)
Received: from [7.249.250.249] ([124.70.231.38])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm251400595ad.46.2026.12.31.08.19.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 08:19:21 -0800 (PST)
Message-ID: <31c145fd-3594-4f67-8592-b43ae75ea8c4@gmail.com>
Date: Fri, 1 Jan 2027 00:19:12 +0800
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
Subject: Re: ext4: silent zero pages in files written near ENOSPC (7.3.10,
 delalloc + dioread_nolock)
To: Julian Sun <sunjunchao@bytedance.com>, vlad@drpetric.com
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, jack@suse.cz,
 libaokun@linux.alibaba.com, yi.zhang@huawei.com, ojaswin@linux.ibm.com,
 linux-kernel@vger.kernel.org, Zhang Yi <yi.zhang@huaweicloud.com>
References: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
 <20261231103156.2993071-1-sunjunchao@bytedance.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <20261231103156.2993071-1-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/31/2026 6:31 PM, Julian Sun wrote:
> Hi Vlad,
> 
> Thanks for the clear report and reproducer.
> 
> I reproduced this on v7.4-rc7 and traced it to two issues:
> 1. ext4_convert_unwritten_extents_endio() falls back to zeroing
>     surrounding blocks on split failure, silently overwriting live data
>     written by an adjacent io_end and marking the whole extent written.
> 2. Uncommitted freed blocks (s_mb_free_pending) are counted in
>     s_freeclusters_counter immediately, allowing regular data and
>     non-reserved allocations to drain the buddy bitmaps below
>     s_resv_clusters and trigger transient -ENOSPC during end-IO extent
>     splits.
> 
> I just sent a 2-patch series to fix both issues:
>    https://lore.kernel.org/linux-ext4/20261231102756.2988662-1-sunjunchao@bytedance.com/
> 
> With both patches applied, your reproducer passes 25/25 rounds cleanly
> with no dmesg errors. Please feel free to test if you have a chance.
> 

Hi Vlad and Julian，

Thanks for your reports and fixes.

AFAIK, there have been quite a few regression reports on this issue [1].
The problem was mainly introduced by ea96cb5c4ae3 ("ext4: don't split
extent before submitting I/O"), specifically:

Issue 1 (i.e. the one you hit here): After ea96cb5c4ae3, when splitting
an extent at endio fails due to insufficient space, zeroing out the
extent corrupts other I/O within the same unwritten extent range,
causing data loss.

Ojaswin is trying to address Issue 1 by marking in-flight I/O ranges, so
that when endio hits ENOSPC, zeroing is avoided for unwritten extents
that still have in-flight I/O [2].

Once Ojaswin's fixes are merged, the probability of endio
unwritten-conversion failure due to ENOSPC will increase (Issue 2), and
this also exposes two other problems. Issue 3: It widens a pre-existing
problem, an inconsistency between the buffer_head and the extent status
after conversion failure during endio, causing subsequent writes to
succeed but the data still not to be persisted. Issue 4: exceeding the
quota hard limit also increases the probability of endio
unwritten-conversion failure.

I am currently working on Issues 2, by adding ENOSPC retry and by
deducting pending space when calculating free space, so that the space
reserved for metadata is not exhausted by normal allocations.

Ojaswin is also working on Issue 4 by allocating extent-split metadata
in nofail mode.

As for Issue 3, it is relatively independent. Yuxiang recently posted a
fix patch to the mailing list, which is still under review [3].

Please see the following discussions and patch sets for details:

[1] 
https://lore.kernel.org/linux-ext4/d400205a-0d3d-4ec3-a916-6c0a085841b4@linux.dev/
  
https://lore.kernel.org/linux-ext4/20261230143000.417029-1-kurath0307@icloud.com/
     https://lore.kernel.org/linux-ext4/20261225213152.13218-1-haru@ten.jp/
[2] 
https://lore.kernel.org/linux-ext4/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com/
[3] 
https://lore.kernel.org/linux-ext4/20261230064411.4064260-1-kurath0307@icloud.com/

Thanks,
Yi.



