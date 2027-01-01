Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819878;
	b=35yyW1+ZiXl20PUcMdpolSgxWG8XSmx5Tf/ng+WgK8Pa1+ijyif5CeCZfczKVrX1CZB1
	 zZr9ywvkTLYAVhiqb9sKrgsrwyZvHf7sW9cLo74hj1v9W5U1CRzaGve+VCMbaGVgUBji1
	 juW/ZThqyPhcmDNqM99EfOCs5wSz12mNGR8hdgefCMtomfNwwO7ANEfjBZ7MHbwSi0pvy
	 zANHF8aBYTY2ALXtLTMPtutGyZlmnPTxe5rHRiJkqfacV6Z7nCCC1mrlKzrPp6bhQfSD7
	 zulMv+FFwO8E41gSDoJunMipLUMCKb6xXLQ2+p1EPab/w8WE2ZzyutR5m+kWJYIQOYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jp/1koRw9ed2jwYafkMC7960bQJJ4mAw5VnZnVDHPjU=;
	b=SWua8G01GssGLNzLK7EHmh5EndConkF1NrFeoMUYXm2FDW+jAnOaTyB4SE9mvjLfQRpp
	 rB7cpI/UaR4gCelnSzCu4b3hBLS2P11zYHBLcwz852xvWGDxeswn2EKKn+CxQtjti2h+Q
	 X4ILKQ+CbrrSGqNfGZBnhgbwUSOid6/QvhGluLy70GmixgmUjeZRWTnpNGqvRWH0nN/Pk
	 agYvK3FOQg4ddn0cwugKktUvwNS7DC/w9T4V5bItPulcJsqIXw3n+sdodatgqnOU1Pc69
	 0T3O16trB4nmlsgk+1oJ14No7pbdgVuo/OrislH+b3MPSyWGTbbqDgIieDdfmvT+l1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y29C05fV;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C10606A683
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 16:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C10606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y29C05fV
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so3959431b3a.2
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 08:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798819877; x=1799424677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jp/1koRw9ed2jwYafkMC7960bQJJ4mAw5VnZnVDHPjU=;
        b=y29C05fVvBhL0tX/ScCEBbL8nd3hZaa03ua3lF4iTzQJcZtiDZE2HDXF1h5wE+Szuf
         8DHTLxMLC6e+Oj3LXNSkqm8PA4etXVuNwMgcAO61pYCg+maVQ1vNIIVLTBryQIrK2fie
         snHyY2hI12Mzxn2W084BOkWT/wOXA3EodhUGeyiQ8J0TrJsB5j3fNfI2l+9dzc7l/kpD
         kyCBcBiBdxBmEDJ8qWLcfVuZsQGiKJ5RyKbU7hxdsWSXfEd6EQYzrl9QJ2sUCtplyDf6
         x3IbCEdU0JrsIk80cRWC3+sh6O2hv6HM7jPhieyjXZp6wUhYewqhFNmS9ETkAvGJU0sb
         o8Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798819877; x=1799424677;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jp/1koRw9ed2jwYafkMC7960bQJJ4mAw5VnZnVDHPjU=;
        b=uBLfJDqkmIIdtAXkDRBdrbe1XfO9+TYDRB+xKJoQ4vGaNXyuAHjNu6EnXs4EJuKeMb
         0PUkM9LSw7bk23vQcH0YnorvZosjtqT4Pn3nR/bzTGVo7qD98t/7A3t+WsQTWeJ3YAJE
         698o2QJh+3Be3oVeqNTLldaaeB66E137LulBEtXAgv9kdGCsP3l717C8pyjB52V1Gjtz
         Y7tjxS33YGf0Z7KsMhGWL5DBAxJYgbeoEwkcyjHsISowQzgtdBg04M2/d0GIhbrtVaWw
         5qBr9MqgtwK8hCtaM7yj+HzkCmgTEQgRTU59Kog0dPiTNvVF214lL2FBTjAGgJKv8WYh
         qyEw==
X-Forwarded-Encrypted: i=1; AL+hErG/rW7yjojbYN11vbNWew93OFemEJqNhoa0WB18RisghksvlmxavfMbGPOWyPdM6AVXid9yHRl0YMCO@vger.kernel.org
X-Gm-Message-State: AB4q+uGSCa19kTGsbypFCV1kJZA6I/icFWmOwBbaQuGLAY52ZS5HMj2B
	HRszgoUAJ++FhA/0SvlkmbebZWeEWzJ4yGJF0kpZVbxCC/tXowbUuwc2
X-Gm-Gg: AZFdTZdjottvIg8WoSESOM30tMyistGI21Yfzt39OYFTKxrWen5vONxPROdUCULlKi7
	H7s4zJ1V1DaPyl8rKp1ZrwujuS3YEqKu/Y7pxF1+MTr3vMHN+WyQZih9a+Sm2Tz/2tziLRrv4Qg
	CvRTkSASVOdpTE0GlE6RE2zVXfvKpa6pvUE8eB7uGmFBH5g6q53jxXjU50Zr6+mtVrgoUI6ZjVE
	XtgBlBORnP/crFRVSA3u7+29DlSgN4wpF908NmKvGkQ9Fx4j6zAmanrH1w9tQ+kTb7f0UYe55Bq
	mafPVKspRrRf9qfy4eWlfY1rMkJkk8DbADYYZ7HlAp9co8gwqeo2KieQ/FyLrs2yjEh9/XQeXZF
	0gYqFtIWql76lo4XbxP5HUeF71WEAVhx9qhAAi3tuSBf6bfR6lQqXuAHuvo40h5DCkZqUStgVPm
	FFqBx9/xo70DrGjuQfQrtPnZuGnxZgPI4vGjwSfXB8k0PvSaJ5vX05TU48ZR2YR6KCy0bMcR5+v
	5Sa+kmwt8eagNBkTzNRkZm9x1sjAdM0xbxvQibuSBjaSRjH4TsJIMzY6V4VgM48YRTY/Zqj69gQ
	siQpOLyqDORBEgOBq5WrTucukj5Mh/YdPflOwMMcI5X5Pa8y/tzd+86YS0yOE/sZ0ekz
X-Received: by 2002:aa7:9063:0:b0:8e2:384f:3144 with SMTP id d2e1a72fcca58-8f274c64ea9mr25409071b3a.15.1798819876731;
        Fri, 01 Jan 2027 08:11:16 -0800 (PST)
Received: from [7.249.250.249] ([124.70.231.38])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462533ccsm29104118b3a.28.2027.01.01.08.11.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 08:11:16 -0800 (PST)
Message-ID: <734ad669-613b-4e0c-a69d-5e98b93ecdcf@gmail.com>
Date: Sat, 2 Jan 2027 00:11:07 +0800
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
To: Vlad Petric <vlad@drpetric.com>
Cc: Julian Sun <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org,
 tytso@mit.edu, jack@suse.cz, libaokun@linux.alibaba.com,
 yi.zhang@huawei.com, ojaswin@linux.ibm.com, linux-kernel@vger.kernel.org,
 Zhang Yi <yi.zhang@huaweicloud.com>
References: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
 <20261231103156.2993071-1-sunjunchao@bytedance.com>
 <31c145fd-3594-4f67-8592-b43ae75ea8c4@gmail.com>
 <CAJuH0wC_RM5RYb3VR63RDk7p-U-UHPeS2q7uwhtYxNdW4rzD+Q@mail.gmail.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <CAJuH0wC_RM5RYb3VR63RDk7p-U-UHPeS2q7uwhtYxNdW4rzD+Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 1/1/2027 12:55 AM, Vlad Petric wrote:
> Hi Yi,
> 
> Thanks for the explanation! If I understand correctly, you and Ojaswin have
> this covered, so I'll leave it with you.
> 
> In case it's useful, I ran my script on 7.4 with Ojaswin's v3: there are no
> more silent zeros, but syncfs() still fails with ENOSPC conversion errors in
> the log (your issue 2). With Julian's patch 2 on top, it's clean.

For now, you can test on top of Ojaswin's v3 using my POC v2 [1], which
should resolve the ENOSPC issue. My formal patches are essentially ready
as well, and they are currently still undergoing testing and LLM review.
I hope to send them out as soon as possible.

[1] 
https://lore.kernel.org/linux-ext4/9be1cb3e-4417-4609-bc0d-67dcfa24aa10@huaweicloud.com/

> 
> I'm happy to test the next version. And thanks to Julian for the quick
> patches!
> 

Thanks for your testing, and thanks to Julian for his work on this
issue as well.

> Happy new year as well :-)

Happy new year! :)

Thanks,
Yi.

> 
> Vlad
> 
> On Thu, Dec 31, 2026 at 11:19 AM Zhang Yi <yizhang089@gmail.com> wrote:
>>
>> On 12/31/2026 6:31 PM, Julian Sun wrote:
>>> Hi Vlad,
>>>
>>> Thanks for the clear report and reproducer.
>>>
>>> I reproduced this on v7.4-rc7 and traced it to two issues:
>>> 1. ext4_convert_unwritten_extents_endio() falls back to zeroing
>>>      surrounding blocks on split failure, silently overwriting live data
>>>      written by an adjacent io_end and marking the whole extent written.
>>> 2. Uncommitted freed blocks (s_mb_free_pending) are counted in
>>>      s_freeclusters_counter immediately, allowing regular data and
>>>      non-reserved allocations to drain the buddy bitmaps below
>>>      s_resv_clusters and trigger transient -ENOSPC during end-IO extent
>>>      splits.
>>>
>>> I just sent a 2-patch series to fix both issues:
>>>     https://lore.kernel.org/linux-ext4/20261231102756.2988662-1-sunjunchao@bytedance.com/
>>>
>>> With both patches applied, your reproducer passes 25/25 rounds cleanly
>>> with no dmesg errors. Please feel free to test if you have a chance.
>>>
>>
>> Hi Vlad and Julian，
>>
>> Thanks for your reports and fixes.
>>
>> AFAIK, there have been quite a few regression reports on this issue [1].
>> The problem was mainly introduced by ea96cb5c4ae3 ("ext4: don't split
>> extent before submitting I/O"), specifically:
>>
>> Issue 1 (i.e. the one you hit here): After ea96cb5c4ae3, when splitting
>> an extent at endio fails due to insufficient space, zeroing out the
>> extent corrupts other I/O within the same unwritten extent range,
>> causing data loss.
>>
>> Ojaswin is trying to address Issue 1 by marking in-flight I/O ranges, so
>> that when endio hits ENOSPC, zeroing is avoided for unwritten extents
>> that still have in-flight I/O [2].
>>
>> Once Ojaswin's fixes are merged, the probability of endio
>> unwritten-conversion failure due to ENOSPC will increase (Issue 2), and
>> this also exposes two other problems. Issue 3: It widens a pre-existing
>> problem, an inconsistency between the buffer_head and the extent status
>> after conversion failure during endio, causing subsequent writes to
>> succeed but the data still not to be persisted. Issue 4: exceeding the
>> quota hard limit also increases the probability of endio
>> unwritten-conversion failure.
>>
>> I am currently working on Issues 2, by adding ENOSPC retry and by
>> deducting pending space when calculating free space, so that the space
>> reserved for metadata is not exhausted by normal allocations.
>>
>> Ojaswin is also working on Issue 4 by allocating extent-split metadata
>> in nofail mode.
>>
>> As for Issue 3, it is relatively independent. Yuxiang recently posted a
>> fix patch to the mailing list, which is still under review [3].
>>
>> Please see the following discussions and patch sets for details:
>>
>> [1]
>> https://lore.kernel.org/linux-ext4/d400205a-0d3d-4ec3-a916-6c0a085841b4@linux.dev/
>>
>> https://lore.kernel.org/linux-ext4/20261230143000.417029-1-kurath0307@icloud.com/
>>       https://lore.kernel.org/linux-ext4/20261225213152.13218-1-haru@ten.jp/
>> [2]
>> https://lore.kernel.org/linux-ext4/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com/
>> [3]
>> https://lore.kernel.org/linux-ext4/20261230064411.4064260-1-kurath0307@icloud.com/
>>
>> Thanks,
>> Yi.
>>
>>
>>

