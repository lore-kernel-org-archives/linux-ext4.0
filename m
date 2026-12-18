Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594584;
	b=hHMbXHGQL1wZssLuEnQ2cAIEVUp02wJQR1YVmUhnJsoPpfbcfPQyerYEjoaLjoSkvcpt
	 P4raAot7sd1Ar2vdLcflwJ2TzkKNggNGWQIWkDleshPypmy3WsuT2UPcvfqhf9QKRtjKN
	 95DQGXD5Wo3mTE84v+S8YsIPLtnSvRbFS64rB0lmMuKtkApsjJ8s01FcxZXIPNR/1DUV/
	 8opDtpQ+bJ9Rf+EHsLxeF8US0skwnp3F6nM/ZcIQlo0dtzaOKjZOQwYjZD2qNIgkEPx34
	 N0qPN0N6fv2K71GDFrpYG55VSOc8tScowPfQQj2gG3i4JgrqynVBT9Z1bCRQqrMgY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xrJcZqYlrq1tsen28Q3xEtoj8poW7Gu0eMLtk3nyqA4=;
	b=mO/4oOmCjhdGGdTcuPgF5HyMDqeNwbfNjCnV/2CLUnfs7ra+33k/WT4LySAnaoTTkgxZ
	 tshh48uT9g30yfSjVPJcQFK5mSuhyRSIeio/axPO9xOwRVZNB9mY4FbOc/09c3THhmwk+
	 +QsLdVWTiar3sYOlOSppkz+4N5wIoUmrEeYaqHsfbSFq3eQB7ulN5h4caeEEzGLkihWv1
	 XvhOhUAT7pCT5GkZhX2GvkTYudZjGyLVlmWjCmOI26NVai94THtS40CpDeMsR4TqnOzPO
	 OtTCxjXdC3JelBqkZ656gFVttJkkYvHR0bE1sOLKQ2MufHGzoqAPxS4j16wjb96c9Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMghwn0v;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A10606A68F
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 11:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A10606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMghwn0v
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f55eda5cfbso5696385ad.3
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 03:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594583; x=1798199383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xrJcZqYlrq1tsen28Q3xEtoj8poW7Gu0eMLtk3nyqA4=;
        b=uMghwn0vNuOtNqS5uAXtnx3Eh+XOmcOKsGFUC3ZCeaDLEoSJ73jG38dc6q43cVBJfa
         pYr32quL4IYwKpTgmSSOO6MTaRFv7BTPfnPmkHPhqQPjOus48kfXpCutCxjhd690pBB4
         ANXdcCukrD1fPsODjhYyYDoQuI1W4dZu24vcI8WHy7WXH1Dkx6xCq4h4MS0Gy7yvqR+E
         J8VSA0MiPdwt0LaiFttagHirKgwI1FLQ9RgspM8dKn6K6V1u3Wdx8RXaVw8ad/7N+XA/
         RBB5EPLtRAo8V+27bgRQI1OjzfD+JZDGre8ZJFSie1uZT+XV/v4IHixygVFGY1468O1W
         1cqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594583; x=1798199383;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrJcZqYlrq1tsen28Q3xEtoj8poW7Gu0eMLtk3nyqA4=;
        b=Y38NI0lH5FNl5Q+yDAbvxd/nRxR7UxpEhLdydl0/XF41pmnrY3Itc42bmhQHY50svg
         KjJt7HgGrf7i3GN/bQRzFVohgFsQGayNemRy52kh+9D3o4J21i0yLJvg5Ig9HWIzXRDS
         VPzWrRP01H1+FR2OnGGbSwJKLMWH5IFzE9yWQ3/G1X0y/T6Dz9deNRAw7DH6dB/63KEI
         lW/PO8rs4g+9ADbZErH7zpYUa7cpwihdcK9YgQcaUz8XoXN2D0o4siFdcGI9n7vjVfSq
         FxDylk5VlQZcgMtfk6Gm85twmz6N1eQGNcHuGVsUOckY0j7dq5oudOUaEzPyM7NA3pYJ
         8shA==
X-Gm-Message-State: AB4q+uGMjDEM2ka+e0Mc7sVM+KyL1yl3xYFSdmsr3Wd+Wglb1itKECy6
	xzXizk806T4K6FOtUNdInNO5BAqJhHYivN1yFQqBDZ5eiWHdthZ6FaFq
X-Gm-Gg: AZFdTZfkU6MAWXh9/gat/nqZ7yD34W37/zD7gbt3JFyalOv+pOvAcq2O0AS4c4pn+1d
	Rz08yT+OtnP1hd1rSsnam9nELHsoBLPXmVdVdQK1dBuMcEFrH3cvB4KdsIJbCsF49XRmN+dw9ZP
	AtyVh+n1zAdzGJngOmjxrjb1zf2usNCm5qPmzgdDFN27QvdNIbfiAvgTdbGz11IWqlxHXQvb5/H
	V2OYcsQ4MWSFmQnagv5ivpncWArUA1sb3ZulrhgzQRpvfbHIWbQxY/MmteOzL2QjjbaXodYNbCr
	zB0bI0v+LTmYnhueso57Wc/F5R4P7g9EjO1YZbYBlEFBPi1lHFwYzPDkHfB8omBe7UTc6mYghTn
	SjuTLKh7PGKJgfceOrzwRNJr28YEGK7o3kMY37bunIlfihrKu+nqXHwboetZ5T4csPEfl1zC/0q
	MkJmqo0TLtI7lixUE02BeAABQNe1pyfOxgsyFwByIhbjgSphCPwOcReNmNvJFkHWhZrGFe7hprN
	cMxf0gcm2RoczUEzAEheB5sDacJuNhp/41/g8pvkzoIVNKXvXkuqaWnkt/EsawtujV8VVLSV2YY
	PLBdaEpF2TwABk6KXC/qj/K1BjyZmAYJoQKxS897BIbg1kAQd6XOK/FWIQYNe+nvZDIsVUA=
X-Received: by 2002:a17:903:234b:b0:2e9:821a:5527 with SMTP id d9443c01a7336-2f56b53ffdemr17324585ad.12.1797594583167;
        Fri, 18 Dec 2026 03:49:43 -0800 (PST)
Received: from [100.125.248.95] ([124.70.231.46])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm94339805ad.32.2026.12.18.03.49.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:49:42 -0800 (PST)
Message-ID: <c1943042-b288-4c1a-9ea4-4d4004dc7ac9@gmail.com>
Date: Fri, 18 Dec 2026 19:49:12 +0800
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
Subject: Re: [PATCH v7] ext4: don't lose the split error when restoring the
 extent length
To: Yifei Chu <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Baokun Li <libaokun1@huawei.com>,
 hongao <hongao@uniontech.com>
References: <20261218012016.1086664-1-yifeichu24@gmail.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <20261218012016.1086664-1-yifeichu24@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/2026 9:20 AM, Yifei Chu wrote:
> ext4_split_extent_at() truncates the extent and journals it before
> inserting the second half.  When that first ext4_ext_dirty() fails, it
> restores the extent back and calls ext4_ext_dirty() again.  Since we
> reuse err here, a successful ext4_ext_dirty() here can overwrite the
> original error and return success to the caller even though the extent was
> not split.
> 
> Fix this by restoring the extent length inline when the first
> ext4_ext_dirty() fails.  This keeps the original error instead of
> overwriting it with the result of the second ext4_ext_dirty().
> 
> Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

This makes sense to me, thanks!

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
> Changes in v7:
>   - keep the extent length restore for the insert-error fall-through path;
>     only remove the fix_extent_len label, fixing the regression in v6
> 
>   fs/ext4/extents.c | 8 +++++---
>   1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 125f628..73dcf58 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3238,8 +3238,11 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>   	 * after ext4_ext_insert_extent() returns,
>   	 */
>   	err = ext4_ext_dirty(handle, inode, path + depth);
> -	if (err)
> -		goto fix_extent_len;
> +	if (err) {
> +		ex->ee_len = orig_ex.ee_len;
> +		ext4_ext_dirty(handle, inode, path + depth);
> +		goto out;
> +	}
>   
>   	ex2 = &newex;
>   	ex2->ee_block = cpu_to_le32(split);
> @@ -3287,7 +3290,6 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>   	if (err)
>   		goto out;
>   
> -fix_extent_len:
>   	ex->ee_len = orig_ex.ee_len;
>   	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
>   out:

