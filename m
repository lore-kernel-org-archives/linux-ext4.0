Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592840;
	b=1tDbrEfwwDJXi+99MV/3RQOCpfgYIiivX231XWGM1dK8KK23Mhzb5zSo1sGX8DqM2TrJ
	 CJWmKrul6CUbS3Z/jegeGAEYVVmUQv7BVOdmj7FqsRwaMMuYaUjqvhULqspDHhbr8NmVf
	 oXwtvYrdXD6I4XbwvEvnhtfTgH9wjRxiRwGP2utJ9aqqqaFHBK2HsVLOO4LSrtCNibnPK
	 d00swIqw+qzhtl4dsT/N9WGnzFKfgrK9hXquoo4qqxyqBW0QCsxxJSNmP8plpHSgAe8le
	 CsKsMlBz6y2cLM8lT/7DTWrsmxrnBKGvzAwsW1RprvPywO6kn1NTqGuVUvGJ8CcKStg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UklnuQRVw38lrfuSxY68EOUVioXquUPhQYte22rDDkY=;
	b=LypupKaD46H7/RaZ/EGx4ZnGLMEBlUDiis0jGWiOGA5jds5KPwb1rbWfRCtdf7emA549
	 nRYTCO4U9u9CK+WQQFcX5EtAF79sv1M15y+ZfoAY5KTC46r6X3GbQo2iwrW/YrbLm2kmt
	 Whvcj2Em+r7X1riRjxojdHTPI2kRksC7DEkKl92VHZQdk0v7Lz51ij5EjBueJVJgxT15v
	 /MkijBugVJJwi8jXZt463UqxkrompI4ze1jLMN1w9yGCWWGXfzV4e7OeuAuEQH8R65/VW
	 MOGGgZ+ZoAwn8O3fAv0ZBtszm3Lh1KvOI0Y0Bp+mpxw42x0yIpPse8BJfgrQTA9wbpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rMBG2/WR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.65
Received: from mail-oa2-f1.google.com (mail-oa2-f1.google.com [74.125.231.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D94E606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 11:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D94E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMBG2/WR
Received: by mail-oa2-f1.google.com with SMTP id 586e51a60fabf-4fc41705f2aso701377fac.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 03:20:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592839; cv=none;
        d=google.com; s=arc-20260327;
        b=R5oplNRvRoqHP0E6bc803gyIlSTc4GXxQAzXpe5DC7HEkAEyK8hr6VVDO7TK5qnGLN
         /K60Azw2H1wd8togr5eCEBxnKbmGSWUkxVdiAjcCr0vsT8mgn8Ovn7B2REN30imh7Qrn
         2deiOBW2iDMFclR+pZOjHFy26NNhntSnSkx74rstO0AAhQp8c1oWVXgsQQqYpdo98oOr
         o58skcc8QsC4MFBPDI84Co7SNlI5YnFtE7xSVyTMJtmWzykL1woCMPChAIRAtsVNo7gZ
         +a3j80EuSyytDYyLCuLmkBDKGpqvLj78D5MZcArftjqm14Xqi2KQqoJN3xakoK9kgoy7
         iQwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UklnuQRVw38lrfuSxY68EOUVioXquUPhQYte22rDDkY=;
        fh=df+0ZWWr7Tt+UmGNZkgfkO7/pc7p8DWsNikkFpFVg7A=;
        b=XeEf92qBhbA1W0uF2uSlAdDVj4yBhIspMWQs1jpSnn/kxsvejyWeitUWujrt4r9bes
         jI3PuapAx6f9tbx0OzdsZRAn90HF0JC+YTNlSpqEMEq1kKQ/8DFZfP+p0FiIJDOxb7e9
         2vEkKWV0rnxEoU2BBJQCFf4Jb9qvnLrplW21QqMKqm4sJ1UOLMa0I5rt8yWRyg13GzrZ
         opEfuI7yLWkwP9xMVHQNIkovZEWjcok96OuxRb4xgujTikTv9vu1trCpqPfs4W5YbiHW
         8iekJiXWuOcRBf1QhvtWjIJ/ipwqQSBQc6oEhA3hx0EfcXTKmBTorPUXSaAQw87Mxr1m
         v6Gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592839; x=1798197639; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UklnuQRVw38lrfuSxY68EOUVioXquUPhQYte22rDDkY=;
        b=rMBG2/WR2G0Xknudz0USI1fc5T4j5uGKUwuOrRnvG6jKeDbcaprRSo9eeaiomlpiJk
         r8Y2yvJSRDJLrtgsRfVSQFtFXS/GSfFlQr7mJJm3kzfmHMmg6mGE+a+ghmHCrMkacNfO
         EQ9cS8DXllgCSxC2V1fJK7Mz97ANziMi22iVfw68EpF+f/ojSisNITv6J8XieUHY5rr0
         ReSKDWHrTdhJZHxH2CdT9cRVtoScmF7InPzLgGKu4L3vvoyx8Izxa1EkIWjmg8DOX8ND
         FLjjznCXLcQyR4IUn3KW9RCV2otxVZtlyfjxCx6qyWrui75IsDWSlyo6p97f1wgcpy/r
         MjbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592839; x=1798197639;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UklnuQRVw38lrfuSxY68EOUVioXquUPhQYte22rDDkY=;
        b=Fue5BrXdUioFWjni/EyVPBvqTukl4hplEVVuE1Gs2bVybZNt82RGIq0Ddj2PZMP/rn
         IjMa896OInTFlXpeAevnxIbix7RZbYgVmYg6pwLuZ5+l+3KIO8f2MiKbI8PVqjHMp9Zj
         VZXZ0Deh1aolrFC/4INfCeeYpuaFYuvjUClXAApWxLeftuQeQob//aPQf4imhq7EzvAd
         7CVHU9eIXrtZ+YzdCWvuZlL37X8ANAGbDQROcee2OdiVWf1sCcoGcQk59ybV0SA/cVyo
         MS43soyDO31v44f+DVenBZHhsycygyvz4ZL0/450ajHPGdl0lW8/m5hYBiXjErVR4fH4
         18Sw==
X-Forwarded-Encrypted: i=1; AL+hErEvRm3R9Sty4M/KOo2XFd+pfBXQ5pyYAnfRkQJsYQT+CL79TqYVa1okY+TqTRLaEfJIGZY/Ve7Fp2tq@vger.kernel.org
X-Gm-Message-State: AB4q+uHNCAPlrqnf34RIYVm7FshSM2jKqmhzNSy/eMc7K1KDm+3YN6lp
	EzsveINGAORB+uuPNEt43mcio/Trw117HWcS9IzgEgmiEC60aDHzAdzFdKbc+UNlOiB4o/KnUt1
	SNGy3drjU0V54CzrpidN0GCkbe4eOp5w=
X-Gm-Gg: AZFdTZfUYdHbMI/XjZ18rHDGtSNdJlcmAUReoVhfZ+l7cfEAeWsYbMUyzcDS7Xt/KNL
	RE4mIt3ecNaU8c7Bi3CfP26S0dZGq33UvFgXRLXNJTWdRS7OWGIqBEcqv8NC4eDbvGmaHpZdFxU
	7ZsLhFTkAhq5kVgeeDV1DnvPspuHhX0ubBfBcueXRFeGWxRXiIkg/76JqDaSeumezkas9DHVGox
	WlhBeTQ38k/V8apX3eCbSWc8Yg8iMMu5oqh1odEYybJZ6He0LVJc9rPZdppUsohVKlyR00aBD4k
	WENjvlAwUAmlnE1/024bf/rrIZQ6KHhFYIZZN0GhTqDWlZw90f4os+OFwJVcscreQFyyL1xHDmF
	SsqH8z8ByMwogcSQhSAjkHigHup8+TJkv5su1MzbKtDRC4zQTYjfCzxU4oRTZZV3mpnj9uSJgwT
	RbFaJ8EJ8sAYUoYei/jrGwRvZr4mbya1nTfNMEPS88mULRVS0YeWCPinbgPPZxeKk4YZFMEKlhZ
	W9K3OQ9+MnMJb75+S6nCw==
X-Received: by 2002:a05:6808:50a0:b0:53c:7298:3591 with SMTP id
 5614622812f47-5826eca43fcmr3604259b6e.1.1797592839499; Fri, 18 Dec 2026
 03:20:39 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116185810.82581-1-dennylin0707@gmail.com>
In-Reply-To: <20261116185810.82581-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:20:28 -0800
X-Gm-Features: Aa3M54o9Sfu8CMALHIYtGVIGh0q3bonjceNcfhE9PePF1msJ4nsV3pcdszVVa38
Message-ID: <CAGEkeHdJgOTr+GiqhW0z9s0VpVhtgvaJRNRQ-G+eky8CRKw3PA@mail.gmail.com>
Subject: Re: [PATCH] ext4: check RLIMIT_FSIZE in insert range
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 16, 2026 at 10:58 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ext4_insert_range() grows the file by len bytes but only checks the new
> size against s_maxbytes. FALLOC_FL_INSERT_RANGE can therefore make a
> file larger than RLIMIT_FSIZE allows, while ftruncate() and the
> fallocate() modes that extend a file fail with -EFBIG and SIGXFSZ. xfs,
> f2fs and ntfs3 already refuse to insert a range past the limit.

Ted, gentle ping. This has Jan's Reviewed-by, and it still applies to
next-20261217.

Could this be picked up?

Thanks,
Hungyu
