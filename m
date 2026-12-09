Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822672;
	b=ixNK/ZOF2xlPQUztxNgOeJ1MvlOtO0uCEj9L9RsCBvJsga9Drpby0fK+iJdL3sCQI5qu
	 7B1dJTuyUZFgxPaZwAFwXriy6B10heMgIWQOihMbBtJqRO830A3Q6PKt8QM76WBHkdfBj
	 IO3wVGTTUN1aforDlshySiG6CuIhMUpqBc8SQk8Y8s6DW4hbqUvFR+iYre1nyIpJ8d3LU
	 xY6g5r7An+ujnxXFhvbksr9OcEZgn+DnFAK4knhwImL0Ky1FMX76oVFjyKSe9IT5WS/Bf
	 +zx+dD0Miv9xpMPDiwJFMA4cyyjvua9WxVKgrKmDrRjMhRtH3azSO0GeyO9tvAFpseA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PNjPwbAD9Kq7ckDoln/SC25zsjsQp2FNSbp8bKqDqtU=;
	b=FJ2ggxy0X/qdJ/ctQTR52jdllnPXrTMrgirEbRXgv30lauaMn3Ih8GDcOvkWpK4v3Qzt
	 HEuCT8uwzhrAT8Jc0k762GD++KMNHpWeUd2EBIPJ8sWfOZq6+RVo8dtCsLTHdLlzIOlS/
	 lw6pf/tOja/kwiLcbzzmY89UUN86N0eAajk4pOM7xSvggHP+piUi7C7pOyiN0ekWwO572
	 sWL/qbC4LmyUdTJbdUuX6bVELHObQgRRFE7qROZ1XhWe8c8Y3YL3RP23/3itM6wdKdrbD
	 fA2hrPSmJppHbddR5RRnjcPc1331AwQFJHRkC8W13HUdZ3NCs+Ukt2aj83f9ZeYiZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTI9PmQ8;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CB6606A32D
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 13:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77CB6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTI9PmQ8
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so486205b3a.3
        for <linux-ext4@vger.kernel.org>; Wed, 09 Dec 2026 05:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822672; x=1797427472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNjPwbAD9Kq7ckDoln/SC25zsjsQp2FNSbp8bKqDqtU=;
        b=VTI9PmQ8Iz1yKFQRLtrkwECfrtGv2rFYvAnNwcOFa2IO0fwaY0LpDziCSQBXO6OP4s
         nFPWFVeU458OIWxEUe7g1XjUto9Xo6p8Ni7Za+bSrVbkoToqaiR/UVdInX8ISaXfFaIj
         2afGu3RfulHZsxTyu82dxq/jUvypwYBce+37bUl5inpPxwkvmNVzA9vBbXa2+cIwCiGk
         yklGRD/r2YmNNjMIQqY5cs7jI1M7OoPp9sARaV3DIYoO1rLhVkKimvDKlAnlZqZkUJtH
         ILLVSClNbOG9BKzO7cJCzqYMZG1KPfScPcdGIRx4ZcyibB67bfzFLMk+Bcltj7NuhqP9
         rt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822672; x=1797427472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNjPwbAD9Kq7ckDoln/SC25zsjsQp2FNSbp8bKqDqtU=;
        b=Ogd7/Bj0HrcELxKJfK9Sm5oPtwftPH2ZPVQsYlWJ07F/jAXtOxOgC+OI0WmJeT9tld
         BnAmbWxUOf8UgS64AbxzDU+MIHQ4WmdZS86ae64iXIpQEP6+ayquPlGaokLDicOI6dE9
         jxztmG11Dbd5HdX/qo7RdxUqovMXx5ydgOdYgpRRBy2DljXsPD1k6dzG5Z74/ylpXR2N
         uu+/9pOWP/s81C/c7/RZCzrkw1qt3u1uE6kLF8/dbPKg3wNRFy75prc9MiNU2WdO3JTI
         /nIQdzNH3cAtgT7GZQOdZHluDmOZyFtFH1ODQF8KXWBYVIygzqQPNo6NRg9QOmhscLAW
         +zKA==
X-Forwarded-Encrypted: i=1; AL+hErEnaS5QX6wfEGeXxVd2W/UX4bqA5cj19SgzInVjgpVmLqt/bv8kQsYn0TyK8mQFcuUTKnp34nERcA7m@vger.kernel.org
X-Gm-Message-State: AB4q+uH0YEL/hzLJi2SFvjUSJvmcD5sSMDuRvNY+xirS5bAaTCuA6Pmc
	fNtTpQZ5p9M5lPWD8DgP6N+YSyO7W8xl/lmacGDb/Nd8y866IO0MuJkFxM4s8Ft0eUU=
X-Gm-Gg: AZFdTZd2aEneL4Jg+YUSQI5Mmqn1/i88IqFg0yWGsHYzdwf2ZApVEAuRGaDeoh3lomI
	u6HQoeq/5+/8sZ9d8ALXI553TgfYBLdK3upUd853jZj8FPg/gmzXTB8XZ+Z4jR7bNqofMCHhv9R
	F/1jwEvPK4s6S6E21OdAE6IX2bLQYqiKWK0eUlJVCDTIs898bDlUpodklOavvQynKk2J8LQAJy+
	MDVSC1l4i85olWWP7IxT9Py+rr6FfPBc+tF4Ew6aa/fYAzqmhB6NVvuUzlq3cxvxrB/mDvaBQ1t
	Yd9DP0+Mu6AbPpiUqSeqAQk38lo6eC1z/Uxt41ph7OMMJLXKkz/toyPCqwIKku1cXCMtAKHOYu2
	hDqSZmip9me7SHh2KhJUej+aorAp0jHz5aGo8nA6mn1r9j9f+hXehzYl1B3h8e4hfL8Lh+GOTFO
	T+7Z9Ya/qEBahlaEwThUS/UGa2IJT0tp8KMG5DkDES37KQwxdp0dyet1BCHQ2ldGdOJENLheYM3
	JZPKwDmzWYGXwJWFrATekfhc4bW4iLiNzQPQhE7BIFtg0bOJm1K3b3h0GKH99jYxmMLbKbk1ZDl
	O7E7mnCzH5wvjkkZ3RhLxOXA3anWUNt76NaA2CqfidM0/ui6
X-Received: by 2002:a05:6a00:8012:b0:89f:7ac5:9d4f with SMTP id d2e1a72fcca58-8e4fb5bc1e5mr2995595b3a.2.1796822671627;
        Wed, 09 Dec 2026 05:24:31 -0800 (PST)
Received: from [100.125.248.95] ([124.70.231.46])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17c45bsm1759143b3a.35.2026.12.09.05.24.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:24:31 -0800 (PST)
Message-ID: <d0da4381-5c92-4017-87dd-d07670db4b0b@gmail.com>
Date: Wed, 9 Dec 2026 21:24:03 +0800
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
Subject: Re: [PATCH v2 11/13] ext4: update extent status cache when zeroing
 extents
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhang Yi <yi.zhang@huaweicloud.com>
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-11-4106968e4d15@linux.ibm.com>
 <27dc0f03-f986-4157-aa5f-c26b418255a7@huaweicloud.com>
 <axgoGinO54eEUfeZ@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <axgoGinO54eEUfeZ@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/2026 11:54 PM, Ojaswin Mujoo wrote:
> On Thu, Dec 03, 2026 at 05:31:56PM +0800, Zhang Yi wrote:
>> On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
>>> In case of zeroout fallback, make sure to mark the zeroed ranges as written
>>> in the extent status tree. Be careful of only doing so once we are sure the
>>> zeroout has succeeded and we have converted the extent to written.
>>>
>>
>> I don't think this is correct, because it violates the EXT4_EX_NOCACHE
>> rule. In the writeback context, we do not hold i_rwsem or
>> invalidate_lock, so we must not load or insert any extent cache outside
>> the range being mapped or converted. Otherwise, this would resurrect the
>> issue fixed by 402e38e6b71f. The comment in
>> ext4_convert_unwritten_extents() before calling ext4_map_blocks()
>> already explains this.
> 
> Yes makes sense, but we need to do something about the ranges we just
> converted as they might be cached as unwritten while the underlying
> extent is converted. How about we drop the extent we just converted from
> the es cache. This way it can be re cached later and should play well
> with other paths including collapse range etc.
> 
> What do you think?
> 


Yes, I think that's fine. When zero out succeeds, we drop the entire
extent cache for the ex range. If it fails, we keep the extent, since
there may be parallel in-flight DIO in the origin map.

Then, in patch 12, ext4_split_extent() only drops the extent entry on
non-retryable errors (i.e., errors other than ENOMEM, ENOSPC and EQUOT).
This way, in the non-critical error case we can keep the pending
entries of other regions, so that keeping them can prevent the zero
out from being processed. In the critical error case, since the
filesystem may already be inconsistent and the relevant extents can no
longer be trusted, we still drop the cache for the whole range to avoid
stale extent entries. If data is lost as a result, I guess that should
be acceptable.

Thanks,
Yi.

>>
>> In the non-EXT4_EX_NOCACHE case, I think the range inserted by
>> ext4_split_convert_extents() should already cover the zeroed part. As I
>> understand it, there should be no need to insert it separately, right?
> 
> Yes right.
> 
> Regards,
> ojaswin
>>
>> Thanks,
>> Yi.
>>
>>> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
>>> ---
>>>   fs/ext4/extents.c | 26 +++++++++++++++++++++++++-
>>>   1 file changed, 25 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
>>> index 0f5d9f3c42a9..e8ebc518e58b 100644
>>> --- a/fs/ext4/extents.c
>>> +++ b/fs/ext4/extents.c
>>> @@ -3341,8 +3341,15 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>>>   	ext4_lblk_t ee_block;
>>>   	uint64_t lblk, pblk, len;
>>>   	int is_unwrit;
>>> -	int err = 0;
>>> +	int err = 0, i, nr_zeroed = 0;
>>>   	loff_t map_end, ex_end;
>>> +	/*
>>> +	 * zeroed[] is used to record ranges successfully zeroed so only these
>>> +	 * can be added to the cache
>>> +	 */
>>> +	struct {
>>> +		uint64_t lblk, len, pblk;
>>> +	} zeroed[2];
>>>   
>>>   	depth = ext_depth(inode);
>>>   	ex = path[depth].p_ext;
>>> @@ -3397,6 +3404,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>>>   			if (err)
>>>   				/* ZEROOUT failed, just return original error */
>>>   				return err;
>>> +
>>> +			zeroed[nr_zeroed].lblk = lblk;
>>> +			zeroed[nr_zeroed].len = len;
>>> +			zeroed[nr_zeroed++].pblk = pblk;
>>>   		}
>>>   
>>>   		/* zeroout right */
>>> @@ -3413,6 +3424,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>>>   			if (err)
>>>   				/* ZEROOUT failed, just return original error */
>>>   				return err;
>>> +
>>> +			zeroed[nr_zeroed].lblk = lblk;
>>> +			zeroed[nr_zeroed].len = len;
>>> +			zeroed[nr_zeroed++].pblk = pblk;
>>>   		}
>>>   	} else if (flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN) {
>>>   		/*
>>> @@ -3435,6 +3450,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>>>   		if (err)
>>>   			/* ZEROOUT failed, just return original error */
>>>   			return err;
>>> +
>>> +		zeroed[nr_zeroed].lblk = lblk;
>>> +		zeroed[nr_zeroed].len = len;
>>> +		zeroed[nr_zeroed++].pblk = pblk;
>>>   	} else {
>>>   		/*
>>>   		 * We no longer perform unwritten to unwritten splits in IO paths.
>>> @@ -3450,6 +3469,11 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
>>>   
>>>   	ext4_ext_mark_initialized(ex);
>>>   
>>> +	for (i = 0; i < nr_zeroed; i++)
>>> +		ext4_es_insert_extent(inode, zeroed[i].lblk, zeroed[i].len,
>>> +				      zeroed[i].pblk, EXTENT_STATUS_WRITTEN,
>>> +				      false);
>>> +
>>>   	err = ext4_ext_dirty(handle, inode, path + depth);
>>>   	if (err)
>>>   		return err;
>>>
>>
> 

