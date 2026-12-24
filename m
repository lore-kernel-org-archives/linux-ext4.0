Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124222;
	b=NLj8l8O8QTDG5P/wZyo5ejTB9nD6rc9YXZkIlePwiUOqQMVSJ5nRs3hcqVRSBYLiplb3
	 psdbXSOyU46UKdifWIpPF6gVNKwHvjg1XqOpy3buxlg08EjEGnV2afMk7tJVCFpqapZFL
	 afntPQlh9gcfB6WpxmDYMkpfD9PxrTd5fF/DrODPcVmugiogZ18k+xf9jGMpCHmObkcsb
	 GWYBmTf6alZeXfloaZTJiMhTbXQI3DhRvbnVlKVj1B6ZnHQ+A4oXDa0eYUBn6+7GsaKY6
	 +H/+bAmSa2i+cA6IXrSDMqUFuXQDBg9R7m/0Du9NOEtFhtlu3W0ajsJjsoyy/yb/H2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jycqXfdzcH2De28rMvD6zjQH9CBeUiCAKkLtQmSz7IU=;
	b=w+N+hi5CoWyWLlvPeis1tL7nINzlJeZa7yxF6zemCj9TMfx3jEsW7M3mqMC9sPjYRDDV
	 MhtGCFQh+YvrwHbAyp8/NuwMncYN8VCmGF4Q1PlK+Wc5ddh5H4/Bs2tLpW6brB0DEYzmQ
	 VrbpEEL4PTy0EM8luqADrwV2oWGparBGIHu/4/jF4sLXC/odKqJO4ojJ26xWErJVgnamF
	 dA3fbQsTBOy/ZiU0KQ0RVXjSApLUCF3Mzf6mA7SFgVfyNWwsmK4r9c9hj8dOCZpucIrPF
	 TImbLxHl6CKiMp2b5oWH1cY5Lp/7qv7l5DlSyu6eE1pIZkAon5TXsm5qIHV34iKRHVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYTPsNxR;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37D2606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 14:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYTPsNxR
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1226541a12.1
        for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 06:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124221; x=1798729021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jycqXfdzcH2De28rMvD6zjQH9CBeUiCAKkLtQmSz7IU=;
        b=oYTPsNxRVLqJhvHQN1Gh9FWo8MITw0wc1/eLrgamXlZ/6XABPJVxnV10kA7b8RSl9L
         aJTzOo3AHiqWN3qYVfRtX22LcdgAAqy0T3xf4aneXcK+jlGpeczDnyGK4+70Pp7eBI4J
         bWsyFEmeBpzdeMKVY1Cr8MWNCXROQAKIwiMu1RTTu6V0DuBvFJHlDn57nIhbQIHmxwsu
         qZLzcUBz+nklGJdCMsaWPbY44h6pjvRzJpPaVgYm7EWNrAjGu3DZuS403kOD00zxBibX
         tJsrvIIcwHddHDb12iLsuXF+6U90E8pbcwQAS2dNQhZGeTPdfRgOhGs67lx246iOZVMh
         Lz9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124221; x=1798729021;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jycqXfdzcH2De28rMvD6zjQH9CBeUiCAKkLtQmSz7IU=;
        b=AU7qUqgWNsnOEl9kxWRuWj4ob3jgdI/NsfCkpuIBOg/W2i6eb9SXRMqpWDmg6I+rgH
         LEvx3KwdTeMHAMDIPHzbxu5916CVmllodAhinDJKAfh3Kn6bbuTV+gokNdWS/Am5K13K
         JM2V3edw9D7rsXaCr1YxAM400jGhF08uX1xCQx1xmDJOqwj5g2kAGZl/+A01W2jU35+2
         R5eTZROEtyvO9HL2nFoqTqLLHNy7/zSzep4qAiofhS5zIxC4WVOqLmiBlmhkzP76/Q9N
         /upWHRrELeC5OCV6dWZ995Y71MWLTXNPydnc3PcSnUOFTGNqO/3sBp8C4PkzUFMQXedz
         EbIw==
X-Gm-Message-State: AB4q+uFDb1+9Lp7LyQxxKfIaXR4uBl3a+NJ6fDAd9Qv6lkCMXOaIiQoi
	bgjlXlcJgJ8Uv77me0/uyqPHcxgOERqEGtT4rlPvnE7tdJ4VLu+MW2bJ
X-Gm-Gg: AZFdTZfDTlzTFr1y3fw/b6Qo/miI6kIukB2aDbaOwBKfR87HJ3LYKYMUfnhK4L9Ou4U
	RBPGA42k0PzkR4fL4ZJ0HW2o4oY8xefkyPoaxNQriHJVejrJ0Hdu6oKV56yMwPg3fr2YrKXMKq0
	/96MHVAlNTZy3ni3QV956x2nsUZ4tR6kJxUmx/OV2nKR8hmFwlhIhjLPTjHw2KbnuNtBqRAKGlS
	Equme9pjXpDaQDyABeDAvS0ugxApd+q/ha9wGw5T4P6pHH2vz6q97JskOXNOZSK/SAe/Zkesvg8
	CovnYkqvv+OAhauPOYbwqTcM1u3UepOOD91DKo+I4VB+kB0i7go2D83EOeqRsi0O9nmx1lfpJP6
	S7HCPLjT46d1XGxaSJQLlT7ay4npdTyjcysYakMMtLZMeU7ni3l8xOYJNro9TQQjVLFrFOfEM7R
	nTApNWyj4+uBkf1m7sKL1hSyZd32eeUjnZQXDTwCWTrsatqL2uhzRc8aH8duMt+QKtFwBpJX7oj
	YaSM0ISSPNl3fqnffhoHG71u75DCxgyEfgqZ6OOK5+hF1x7OdMIaABLGat5ADPsqAma+I1XcRdi
	tbxlxD5uFQmyA+ALugrAwkjgWDmQihXgXq7tnXCjeeKYKKO60BQDjowzE6l1k/BUUChvgA==
X-Received: by 2002:a17:90b:1a82:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3bbbb4c6810mr8035415a91.24.1798124220648;
        Thu, 24 Dec 2026 06:57:00 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.207])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm7012190a91.6.2026.12.24.06.56.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 06:57:00 -0800 (PST)
Message-ID: <9e4f23f8-9f45-4277-a05a-fc15ff608bcd@gmail.com>
Date: Thu, 24 Dec 2026 22:56:52 +0800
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
Subject: Re: [PATCH v3 03/14] ext4: introduce CONVERT_PENDING extent status
 type
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>, sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-3-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280189@kernel.org>
 <ayjcrAgbuY9OQqZO@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <ayjcrAgbuY9OQqZO@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/21/2026 4:00 PM, Ojaswin Mujoo wrote:
> On Sun, Dec 20, 2026 at 08:58:47AM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] ext4: ext4_es_cache_extent() evicts unwritten extents on
>>    CONVERT_PENDING
>> --
>>
>> commit 05c41f5fba64f793567e835052afb91965f7ddb7
>> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
>>
>> ext4: introduce CONVERT_PENDING extent status type
>>
>> This commit adds the EXTENT_STATUS_CONVERT_PENDING extent status type to
>> track unwritten extents with in-flight I/O awaiting endio conversion,
>> keeping them in the extent status tree under memory pressure and allowing
>> them to conflict with on-disk unwritten extents during caching.
>>
>>> diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
>>> index b7fb8502f9d46..ac9ba117c64ca 100644
>>> --- a/fs/ext4/extents_status.c
>>> +++ b/fs/ext4/extents_status.c
>>
>> [ ... ]
>>
>>> @@ -1076,6 +1080,15 @@ void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
>>>   	    ext4_es_type(&chkes) == EXTENT_STATUS_DELAYED)
>>>   		return;
>>>   
>>> +	/*
>>> +	 * An ondisk unwritten extent is allowed to conflict with
>>> +	 * convert_pending since the latter signifies an ondisk unwritten extent
>>> +	 * about to be converted to written due to endio.
>>> +	 */
>>> +	if (status == EXTENT_STATUS_UNWRITTEN &&
>>> +	    ext4_es_type(&chkes) == EXTENT_STATUS_CONVERT_PENDING)
>>> +		return;
>>> +
>>>   	ext4_warning_inode(inode,
>>>   			   "ES cache extent failed: add [%d,%d,%llu,0x%x] conflict with existing [%d,%d,%llu,0x%x]\n",
>>>   			   lblk, len, pblk, status, chkes.es_lblk, chkes.es_len,
>>
>> [Severity: Medium]
>> Can this silent return leave preceding unwritten extents evicted from the
>> extent status tree?
>>
>> Suppose an on-disk unwritten extent [0, 1000) is split in the extent status
>> tree into [0, 500) unwritten, [500, 10) EXTENT_STATUS_CONVERT_PENDING, and
>> [510, 490) unwritten.  When ext4_cache_extents() caches [0, 1000),
>> ext4_es_cache_extent() calls __es_remove_extent().
>>
>> Because __es_remove_extent() removes entries incrementally, it erases the
>> matching [0, 500) unwritten entry before returning -EINVAL on the
>> EXTENT_STATUS_CONVERT_PENDING entry.  ext4_es_cache_extent() then skips
>> __es_insert_extent() and returns silently here.
>>
>> The [0, 500) range stays uncached until endio clears the pending conversion,
>> causing repeated extent status misses and EXT4_FC_SNAP_ERR_ES_MISS fallbacks
>> in ext4_fc_snapshot_data_ranges().  Stopping at the first pending entry also
>> masks any genuine status conflict after it.
> 
> Hmm so I've been thinking a bit about this and yes it's unfortunate to
> have the entry dropped when caching but there are a few things that make
> it not that big of a problem:
> 
> 1. The fact that we have this state implies the write/falloc paths would
> already have read the leaf extents from disk and cached them in the es
> cache. Which means chances of ext4_es_cache_extent() running are pretty
> low for this leaf/range and will mostly show up when the es cache is
> reclaimed or when the leaf ex bh is reclaimed or becomes unverified.
> This means we are probably in memory pressure scenario which is not a very
> fast path anyways.
> 
> 2. CONVERT_PENDING entries are short lived, they shouldn't exist for too
> long and we should eventually be able to cache the extent back.
> 
> Although we can do some smart caching around here, I think its okay to
> let it be for now because of the above 2 reasons. In case we do see this
> affecting performance in real world scenarios, we can revisit. Thoughts?
> 

Yes, I feel the same way. This report is not directly related to this
series.

Thanks,
Yi.

> Regards,
> ojaswin
> 
>>
>> -- 
>> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3
> 

