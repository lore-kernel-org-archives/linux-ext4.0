Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840268;
	b=iUeJ3oIawSQz8wR+kHi6o5b3YPl3cSiUeSL1c9keM7os9RET+MqmsQjVXN+jEt5+QKEU
	 ybLl5Jh6BTlJC70vrdPWxxtsVByBR0tbrM36cv8naVVOfYaPa0Df59eJ1YMnx5MeEgMSM
	 aFD8eaRCOWWEjDXdnEbiE03YENOf01SC9LRTDfo8tOzu+gb4KLrtvAUsaGa7s9DhvQR1N
	 SbR9kH5+wiKcmIZ+zBdWhKM2c8qLNWmaMGOkFfeAwRlNpNOQCTZZuWOgVI/d2oVjN45Xo
	 l2CkLFPGTCNgAudgBbn0B+pFwrWKGWhYqnt1+Pnp5anCODG8EGNsfnBIx/0Kc5AgMSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=trC9jXk8ci6FAriVGnBut+rmly+BZwQYSdxNZg6VKHY=;
	b=wqdDoRNNA9XqkzxctijQMQT0PjAeHpw48j3LI2vFayhSRp8lVLLs8yV1V53GoJOCtSkX
	 5YVG+MjEHv5PQkTSheESvWEzuQIXOOgf0DbQ8usCDCaYntY2TJOSfctYRVu8d/iwq4uS1
	 Q5upU83Azm96+MaTcDnqlajcq2R+PwEQg45/AXlrNzgTqz8IUp0xW8EJg0/0nrsZeDIJI
	 rRUOjJDcbw2Gtw51ZeQ6zv5k9h8GPuBxEhia1qhzXg4i9csuCz/GCEzp3gr8N9tAofsAK
	 fl4KhPwLzRpWnbEQXVS6N2ss9CL0f15SIE5paHlTowYnovNU60ESISSP1iugPk6ZXSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Vf86GYg4;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7861606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 08:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7861606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Vf86GYg4
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2234315a12.1
        for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 00:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797840267; x=1798445067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=trC9jXk8ci6FAriVGnBut+rmly+BZwQYSdxNZg6VKHY=;
        b=Vf86GYg4cohhG911dvAmyZBIoFjHF1slArKt0hlqUM204NVNYoFsOoiYby5aDhO5im
         IMOggzPwAs0npucVJAOs+nSVVg+N/AM+pwhD3qNifirFawWFxiXonuggPOBoT4KqAdAj
         6pfD4tcfb+DW6mpTZxpyaxst6JNAHHmM0w6PdD2MLNEYwMu7ioU6fS8hdVFaxHuuNMnd
         DL//w/XkNxuxnF9Iwyx7CjQVkX8Rju6iVMVIjrJG3yRAUW/1BHdE1q9ldiI+gO35DaBM
         n1vVTPQwcHlxW1qJoORYoWTf7vigvyfpskEKGW6n0Lo1cUQQI6ZvKWE+GOYyUdysDI9w
         x7+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840267; x=1798445067;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=trC9jXk8ci6FAriVGnBut+rmly+BZwQYSdxNZg6VKHY=;
        b=UhaJW3TaMIRgOyQ12Cr8GAj2wSlUpnk/SroF1AULX1DSv6xD80s+uJAv2EJerIemv3
         juIV8Ds9WyNTYFW6e5QawXiyrsdhPbXUI0yS9qJ03MLcLT8II9iYv1YeVmH/skqeXohe
         WMsbxcfQBCJdG01aAJqfdiAVux+A5FhnNms/lSeZP7Q7dXW4m4IkKGUdLFSAu/13DQzN
         NtVsnL5l1d62jgNbdtQ+iujNZX+WUQIXpmkL4FQf9R1A2pg7SDSrx+VyX5TCbIsz3jo1
         ICRKSML2CL6C6vnki7hrUckLZElGmq+Qz3YaB8Yi4dmSjlFDizbQ7xhfWbAgJmS4Kpkv
         JQQA==
X-Forwarded-Encrypted: i=1; AL+hErHxcwmxW4u9E3MzDvFhfYr7UJQN4+0q+uGA6K40XXv73DD07c2T/V0pQucKF7NLAcbBPJmNO2DJHwYr@vger.kernel.org
X-Gm-Message-State: AB4q+uE4RDK/9fsBmor+HxZB7MewyL8IRqigo+IlZaUpIoy9nLQT7n9y
	e8A0e8qaHH8UxyNy+wFl5ZTd4rxWs2ZPU5AEkCdNW3yq2AT+f0fFmwBvSHIDyBeu5Iw=
X-Gm-Gg: AZFdTZeCb9oc0rvjLLjQLXOJE7blVNVzZkJVWV3v81DHoN0mFgpggThmDR4SXV352M5
	FSXxNDThJ7Bm1X8PNMov2EGanQL7JuJo52qnehHYjgwK+cmxKiJ1pnYAEQShZB8f1kWW5cfFuya
	SfP2vs/6zTtRBOc+ZeOIqijNIK/97C2P6dgTPd72EauOwBXSLSB0C2PKd9hv8TuT2o8+Y1uV8C6
	E+KobhFgcvHGcAEIzZZkzuc26R/+5ihG/bcsiCcjv9VcjB1KJUChaLqMj4yoi339GojgIis0gva
	U0KS8UIhTCYMVbAkdLULS86gABBlijABy6kpMsvlWy5I21wd2D38Q5zsQIhWDf//Lslfy+3Gu6D
	2wkRIi0pDT+r5f/U7/9fVWWhg8992WGfnJpVKRir6ftjqAYHAUU2+aC33HAuvDS0w43hmQyqzfr
	92nZsj78HpPfHPtU/OOx/brL57JzuDRS64QTfNEhlfGFTJxm6SbiDlbQkJizY7BSvVnNwXCZg2E
	yZZ0B0UjJpu4UhXACeuPBVUJOH+S7BGZzjMQRAN7DGc4uEaOt3wpMpCJQS9cryZZEeEECzgkAGx
	KN4N4Z6LSlVk9YNdxQjQ4BEHH+yxW2AYVCLGUH6yl1vplnGEqAmOGnBD8MO5zvyjuHPkgQA6Ibi
	0stgsyx62MgcYKSUnSg==
X-Received: by 2002:a17:90b:1d43:b0:3bb:7551:85ce with SMTP id 98e67ed59e1d1-3bb75518a0fmr1980769a91.23.1797840266670;
        Mon, 21 Dec 2026 00:04:26 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db565easm7539697a91.3.2026.12.21.00.04.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:04:25 -0800 (PST)
Message-ID: <462ac3e1-287b-4c67-abfb-ddd0080200e8@bytedance.com>
Date: Mon, 21 Dec 2026 16:04:22 +0800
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
Subject: Re: [PATCH v2 3/3] ext4: clear dirty folios in
 ext4_iomap_writepages() on shutdown
To: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org
Cc: ritesh.list@gmail.com, ojaswin@linux.ibm.com, jack@suse.cz,
 libaokun@linux.alibaba.com, adilger.kernel@dilger.ca, tytso@mit.edu
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
 <20261219042308.106000-4-sunjunchao@bytedance.com>
 <38787286-8a0b-4cef-a79d-6e4d8e5e0928@huaweicloud.com>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <38787286-8a0b-4cef-a79d-6e4d8e5e0928@huaweicloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/21/26 3:51 PM, Zhang Yi wrote:
> On 12/19/2026 12:23 PM, Julian Sun wrote:
>> Like ext4_writepages(), ext4_iomap_writepages() currently returns -EIO
>> immediately on EXT4_FLAGS_SHUTDOWN without clearing pre-existing dirty
>> folios, bypassing iomap's standard writeback-failure cleanup.
>>
>> On forced shutdown, only return early when the mapping has no dirty
>> folios, letting iomap_writepages() run its standard error path to
>> discard dirty state and delayed allocations (matching XFS).
>> EXT4_FLAGS_EMERGENCY_RO continues to return early without discarding
>> dirty folios.
>>
>> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
>> Reviewed-by: Jan Kara <jack@suse.cz>
> 
> Hi Julian,
> 
> This overall looks good to me. I just have one question.
> 
>> ---
>>  fs/ext4/inode.c | 17 ++++++++++++++---
>>  1 file changed, 14 insertions(+), 3 deletions(-)
>>
>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>> index d4fa1e12a8ca..f0da4c2bc399 100644
>> --- a/fs/ext4/inode.c
>> +++ b/fs/ext4/inode.c
>> @@ -4648,9 +4648,18 @@ static int ext4_iomap_writepages(struct address_space *mapping,
>>  		.ops = &ext4_writeback_ops,
>>  	};
>>  
>> +	/*
>> +	 * On forced shutdown, reads already return -EIO so dirty folios cannot
>> +	 * be read out for backup; let iomap_writepages() discard them so they
>> +	 * can be reclaimed. Under EMERGENCY_RO, keep them pinned for recovery.
>> +	 */
>>  	ret = ext4_emergency_state(sb);
>> -	if (unlikely(ret))
>> -		return ret;
>> +	if (unlikely(ret)) {
>> +		if (!ext4_forced_shutdown(sb) ||
>> +		    !mapping->nrpages ||
>> +		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
>> +			return ret;
>> +	}
>>  
>>  	/*
>>  	 * Submit the pending zeroed EOF block range if the entire
>> @@ -4665,11 +4674,13 @@ static int ext4_iomap_writepages(struct address_space *mapping,
>>  	 */
>>  	if (!ext4_inode_buffered_iomap(inode)) {
>>  		ext4_writepages_up_read(sb, alloc_ctx);
>> -		return 0;
>> +		return ret;
>>  	}
>>  
>>  	trace_ext4_writepages(inode, wbc);
>>  	ret = iomap_writepages(&wpc);
>> +	if (!ret)
>> +		ret = ext4_emergency_state(sb);
> 
> Why do we need this change? As I understand it, if
> ext4_iomap_writeback_range() encounters a dirty folio and the filesystem
> has already been forcibly shut down, the EIO error code can be
> propagated out. If iomap_writepages() does not actually process the
> dirty folio for various reasons, returning 0 here should also be fine.
> 
> It seems there is no requirement that the writeback interface must
> return an error code once the filesystem enters emergency mode. Am I
> missing something?

Hi Yi,

Thanks for your review. You're right, there's no such requirement.

I only added that check to keep returning -EIO when
mapping_tagged(mapping, PAGECACHE_TAG_DIRTY) is true at entry but
iomap_writepages() ends up skipping or finding no dirty folios in
range. That's unnecessary — returning 0 when nothing is processed is
fine, and dropping it avoids an extra check on the normal path.

I'll drop those two lines (and keep `return 0` in the
!ext4_inode_buffered_iomap() branch) in v3.
> 
> Thanks,
> Yi.
> 
>>  	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
>>  	ext4_writepages_up_read(sb, alloc_ctx);
>>  
> 

Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>
