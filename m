Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034710;
	b=cZOy35bVf3tMXXFQ5zU1E5fbfgOibNSYmasP77RPxq5uGujFDwO980QkZbPue4H4+IIp
	 4gyULKcSZvz/8F93DeZaiKVArle67OrbW+tN/WojkVd+QlHdy5s7J7b6iOqQ+3KXsgm9T
	 k3TLcP5vpjpHWRU4HC293nUy4c9dEaNA+WEPXayFJWQs9fvoWMorHKQqaAFgU90cc/WTE
	 91vuF3O4NnxcoCvEIdLWJXDkh6W/rguDpYn77X7EhxQrkKtdtA+cnm6OMmUaAPqGZl8IT
	 Gz2O1I59W0PC2qZy+DV1nBujgN1u+zwWVVUrGntpolmy0yWBfHB6zbJoiPvJmHr7SrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cYn8Kyj0bmImo1vqRCW4fkVO6zsrkOyXcEaVcqtKvmU=;
	b=PoR1gRH3R1YCv129fKboDoWg0D6t7x2C9ITJSqP0AUqFy1nld8ELIizdc+3z3Zwnagnv
	 5f6GOLgZo1jDGYa+wNTO1FdiriHo67LeQrvN/OmlafeG/wxfmxk45qYn0zM6lBvCuAPfG
	 81Rn0GuZjdOwsWOnQwZkie7+FDZJbWRC9rxIZX39TcUgvnmwQu98RcaEMQdqBnZCw5xvB
	 se0Xvi/+RmpDn5CUWfVXdYI04akmcJ5ATd99DCUSof/kev25966Hv2FCNPSvAjosdpdQl
	 aRHTTSM2Paz1Ir2hFsNIiWjUH/V5vUq2AJ4SqO+mVJ0jMQ97lIMOFTdlZdE6N0yVrfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UAp/SO+c";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7BB606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 14:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAp/SO+c
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f79ad9e321so4468445ad.1
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 06:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798034709; x=1798639509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYn8Kyj0bmImo1vqRCW4fkVO6zsrkOyXcEaVcqtKvmU=;
        b=UAp/SO+ca4n/iZzHG+5P2m+NjQhUoqnTt6ch+sazBbKt2L4CJs3xglshTumATzotOc
         O2rAmI9iO0V+w8l9nqUuR80LMdRgDtGr6p8VslKTdcteZ+aWfbKe0RI0W59lr9gkncyz
         hZVld8HTcKdpd1sJ76oRCjdK1VsLVpkVuIvaKIXrQM+yKCJwzxq1De0p6D9wvFv1pmFF
         BdOIBqmUkd1xIM4VIeuW7bH6qrvz+kyyK5CN3jiQ+aRZ44CBCf4Tux0l9DWymTf/QGi0
         msiNumjU5gX5xL125aYOpfT5r2qQnQXDa1TTaM5wmsHbprTNnrsvqQw15GJxT279fB4Y
         K9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034709; x=1798639509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYn8Kyj0bmImo1vqRCW4fkVO6zsrkOyXcEaVcqtKvmU=;
        b=019EaUWclCWLrXRByKMvY8fngMq3/dh/WZ6itpiV6TAW0b8m2Nb2muEWNf8bEK5R7i
         eDiSaiP0pKDu9kdDX9able1tILH7d4+QFarVI1o6tn5UsE5ui2JvlRFeIk8h6dxNBSld
         CEkWGzdIgdT36ufY9Un/ICAz3wF4SqtuQkLJScJP4lVvd9UYHBZQZlj3w5BI0/zm+evv
         JU08SB2NrLXxZ2VVz6/t6Sr52TiHEFsts5/FcIdo12XrcP66WNLRaA/uMVefLURijRg8
         /Eqnw2TbIbfpGN6ex3fcX7BILW3PFhGyGSbn1WmqdelMCYTDFwgZxE3zjkdwa7TyOD1w
         UFrg==
X-Gm-Message-State: AB4q+uEYA82qIfuRB2DWSzh9udzchBkIZg4Nn7vD4IYAjw8A/fqW1EHi
	Jq7cGErHhbllDcfuwsdzfw+dk/8+xRyTfLKubbW0B7BkwtGDBvcwjY/G
X-Gm-Gg: AZFdTZdzlYsUBVUMjB4MsSUB22Zx2D3O6GiOncKgU8VoEsNXIyJWQOXu8xKVQX1qjyc
	b8QACs2jzUttkvbhFy+VTjJ38BW0ZKd9PZlsxBESvMWN9m/fH1fSco78jcMguKL/9laCO+l/rUk
	BnMRcJ/c4INvavdc7xVQfI+8id3Y3hRTadSKy3cNCGYB8Me8I/IixHWbAn99bl5Qvvax28ZlrX1
	2dtuIly7uxlYpN63ekq2IS/kjrkRgot+ToXJ4la/sIbIstbCiYowUqt9xSoSE69VqQrTQXLYPGe
	hdN6qbH8ReimnK2Bdkg2AiGCNXVE+P2LS6I4RSbjpcC3BQlZupA61U9ZTq67qNk6pu0qLWHRB3o
	WByogOKMwgdNpgaK6bKa+UTZewdFdAsh1fuhAq6mCXoIIG6YYinBjftjMlSDlBsD6q4jJXmxZS7
	LcrH5/MFoNd2/PjGf+swB0eSQGo8C6xUhRpJBLdyGJ4pdlw58wfmrt1/0ng0XcFyKrOBXAFxJ8s
	fOCPiw5CwCti1rtKcVj+R3X4BuGA0nnMeo1RMh0pha4A6MWsCa5JBaMR2RYDv4jzKLHwGlGPocV
	k6DJ9QmFBcbbfk5sH9K1ENpwiVbDbpQgzrFVXdwV1C1Bs045IGvSk/wsNqTSiyY4uHVPKg==
X-Received: by 2002:a17:902:fc8d:b0:2f7:15a7:5ec9 with SMTP id d9443c01a7336-2f772128baamr50772455ad.29.1798034708531;
        Wed, 23 Dec 2026 06:05:08 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm24187205ad.33.2026.12.23.06.05.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:05:08 -0800 (PST)
Message-ID: <2d4f5f5e-9b70-4b71-9a3b-ad8bef470062@gmail.com>
Date: Wed, 23 Dec 2026 22:04:57 +0800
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
Subject: Re: [PATCH v3 02/14] ext4: only drop es cache if extent changed
 during split
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>, sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-2-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280187@kernel.org>
 <ayjTXU2lf9Qt-lyw@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <ayjTXU2lf9Qt-lyw@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/2026 3:21 PM, Ojaswin Mujoo wrote:
> On Sun, Dec 20, 2026 at 08:58:10AM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] ext4: ex_changed cleared after partial insert ENOMEM in
>>    ext4_split_extent_at()
>> --
>>
>> commit 31606c5e83c1a98596d986bf610529c651c7ec30
>> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
>>
>> ext4: only drop es cache if extent changed during split
>>
>> This commit adds an ex_changed flag to ext4_split_extent_at() so that
>> ext4_es_remove_extent() is only called on error if the extent tree was
>> modified and not restored back to its original length.
>>
>>> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
>>> index a8d0a0aa1d11a..7fb48bbece43f 100644
>>> --- a/fs/ext4/extents.c
>>> +++ b/fs/ext4/extents.c
>>
>> [ ... ]
>>
>>> @@ -3319,13 +3322,15 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>>>   fix_extent_len:
>>>   	ex->ee_len = orig_ex.ee_len;
>>>   	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
>>> +	if (!err)
>>> +		ex_changed = false;
>>>   out:
>>>   	if (err || insert_err) {
>>>   		ext4_free_ext_path(path);
>>>   		path = err ? ERR_PTR(err) : ERR_PTR(insert_err);
>>>   	}
>>>   out_path:
>>> -	if (IS_ERR(path))
>>> +	if (IS_ERR(path) && ex_changed)
>>>   		/* Remove all remaining potentially stale extents. */
>>>   		ext4_es_remove_extent(inode, ee_block, ee_len);
>>>   	ext4_ext_show_leaf(inode, path);
>>
>> [Severity: Medium]
>> Can clearing ex_changed here skip ext4_es_remove_extent() even though
>> ext4_ext_insert_extent() already mutated the extent tree?
>>
>> ext4_ext_insert_extent() increments eh->eh_entries and writes newex into
>> the leaf before calling ext4_ext_correct_indexes() and ext4_ext_dirty().
>> Neither error path rolls back that insertion.
>>
>> On a root node (p_bh == NULL), ext4_ext_dirty() can fail with -ENOMEM
>> via ext4_mark_inode_dirty() -> __ext4_get_inode_loc() ->
>> ext4_sb_getblk().  Because ext4_split_extent_at() treats -ENOMEM as a
>> transient error, it jumps to fix_extent_len and restores ex->ee_len.
>>
>> Under errors=continue, if that rollback ext4_ext_dirty() succeeds,
>> ex_changed is cleared and ext4_es_remove_extent() is skipped.  That
>> leaves the extent status cache populated and out of sync with the
>> overlapping extents now in the tree.
> 
> Okay so this is a valid issue but the root cause seems to be an existing
> bug.
> 
> Apparently, ext4_ext_insert_extent() can return errors like ENOMEM after
> adding the extent to the leaf. This causes us to reach fix_extent_len:
> and then corrupt the extent tree because we restore the split extent
> while the other half has also been inserted. This patch only makes it so
> that we don't punch the es cache for this, but the underlying tree
> corruption is preexisting.
> 
> I think a cleaner approach might be that if ext4_ext_insert_extent()
> fails after inserting the extent, we shall remove the extent from
> the leaf.
> 
> Regardless, since this is a pre existing issue, I think we can fix it
> separately.
> 

Hi ojaswin,

I think the path reported by Sashiko does not actually result in an
ENOMEM return, since the lowest-level __getblk() call adds __GFP_NOFAIL.

However, given that other paths calling ext4_ext_getblk() do not add
__GFP_NOFAIL, this issue may still be worth attention. Perhaps a
separate fix later could pass EXT4_EX_NOFAIL to the
ext4_ext_insert_extent() call and ensure it propagates to all the bh
allocations inside, which seems relatively straightforward.

Thanks,
Yi.
