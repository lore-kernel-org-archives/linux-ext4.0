Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529430;
	b=pMziMU2Tdy3GMlPP8C+EBbPLA++IK94/3NDu8wLk0KgaioUyEGOTUoKZJlDt0/ewAjZr
	 dlMVsZ1fX2H43SaDI2ruCgbbQbyCUVDo4rKeQCDLmIfi7HC8ElLTh+2vojjMZ+h9Lrnw8
	 cRSkHCmzSuL7oi2LPFsA4QKXmjvKuZEsEVS241xy43raazlK9egZteLFSCoxcJRcSbvr2
	 y+FHRndc3oQGvUByg13JLGXs0FTuYo8aEeu8wg6P5625I4UG/Oi05fBbSUc5Pqg1InIZS
	 aNxLlDDegmF4zhkgEiZY6wsRmfpu28qyfyva8qmhsqbpPdmAvY2e9tNDQ/LfcHSlRxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7QIU9ZxHFzolt2j73AMePxidfHuz+J1HG5xawWEGF5Q=;
	b=2wUyemdME0OlZ2Hh4K7gQroiCH+878JtO6ukiB53G1FKirTprTSvTr9DWfBbg5yAwNCV
	 pLwjVV/Rr0me1kFIVGLxcPIgJqVwvoQ5pClJTcAKhFjJYddDo9Bv43nrXqh9+09ogEfP0
	 91WfUqvcp06Mii6BesazdAg/j1Nd02PsA4ERXEd2pDdPCep1h6iCFwAA445cEk0mahuYm
	 P9UGutIamxSO6zHhMBeexqJQEv1DsGHhvZ2cAIfmAZeRlfD0TSqQIysjxc75aJSNLIOci
	 b6++H/N1WrhqdydsBRC95/v1ARUiyXu5Hpxdmeo/OXu9HTZtDVPflyeHe+Dw2mY8jsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ART7h0Rt;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53223606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 17:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53223606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ART7h0Rt
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so78916a91.0
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 09:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529430; x=1798134230; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7QIU9ZxHFzolt2j73AMePxidfHuz+J1HG5xawWEGF5Q=;
        b=ART7h0Rtvhd1uuE3GFL+U3b1nldZkRglCuzopgNDZG4bJ5jc+8Y66keNmHXvXkjOuj
         l7J2Gy9UzJpjaTAAWF5EKPg1KuXezHMZqWDzd8aMio3ogxJy1B5e38RaatxBHasTvP5Q
         PxKM7JOPM46k9CZOFjWAYwYWwMEDfXSpJtxGxZWE5LZK2LhWmdXYhjOI1JErM+DDj5vn
         /GoLeegrjgnashhFlXFnw1na6XIkq44GbPCJQhw5kcEKjONn/7hC8qzIOtS2KI9bS0BL
         3m1N1KDC03gLuewxWdi+qSI6uUFAxGIP7Zw9UhFz5xQ8VQnn4nkA6FAdvwlWybNZYhgO
         Udgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529430; x=1798134230;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QIU9ZxHFzolt2j73AMePxidfHuz+J1HG5xawWEGF5Q=;
        b=Hj3m9FGr99pDusbt3cyCOERj9cWy9cF7RPKENHcUg1dJG2V3u2ImNDOHkoLXljhtuD
         5jXLvgWFnFwdnfVlf9bWJzIY0GtUTvkjab4zyhFzdtb1qG+AbfT5cAzWOnnf5NxRXdm3
         OQR23D4xiNyjMVitY/kNT3Q1/4uTwumhP4DxX+J0n5JzVZ2uWqItJg4KbGcGfrAGmWxl
         1OequZLhonWX8T9E2yi4uK/qh4yrrQvn+jFSCJSxgDRUJRxTbqBYQI4ANRTUZnZoVwVs
         73+58uBvmB0CGkWtdL2gSeqew47c47nOHZj8+ID4IBF4L0cFf6nk5m47gjH0eptyhvvc
         Jz1w==
X-Gm-Message-State: AB4q+uGwew6u1ZxYTRRmWZGA5d32BvWHXQyNUJpGdWn0l08rc/+4pZ5X
	C/zzRFTmHJDLEz5sEsDcfvckqzYD/4xs3dYHY5fdInmvsg+Ldc2XegAS
X-Gm-Gg: AZFdTZdJ4GMubaF8rCaQD3KsDJWfpXm2HRadCrbWdHcAeu5WqpIyS75R88e4hzl4akW
	eXz9gSGk/QVXLJhmREqE7kC6NdlD9aYyXKJ0FUIaoeSafrUDrkgzooXB02cKLKdhmrFt6R9AswI
	pGAz/03DUUEEyANczgOjwPtnCyai2QBgq3i/SWT69ECyps9gQ+bZvyM6tbFJfyBE28BC+0FzWrE
	BVxsjLT1IJqTxUE0wJVhAm7foDNmhl/uuLU5L1MkCVw8umLzz3uGHdV7aMZ4lLQ+Pap9MzC9QGh
	5SHRIMRq0IzlvRwcyLWnFnLeOJ9CMCsBRubaYq49FqzUQiaWnYGQp9fiCXDx2aS/7xtKUey8Tge
	5Fn3j+xaZzeYDqIQnwJr6hG0ttfKXYvBQ9pc9+Q/PufC6NLqo7eoX3rTr9s1KBhzuk1eKfTrMrH
	wXb/rypb6HvVvE8dijWfApGDF5eN6U0ffYl5VooMGkQkdP+mJPJ7EiBff7P/gnBbIublZblSANo
	UKybVgIYoSo0/ZG4b7P6FxPnXrMOsflDUEikvfcbdQGzUzArnQ20yNTtTrcro2d/jO/o1meRe/4
X-Received: by 2002:a17:90b:39a5:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3b9701fa32bmr2212170a91.29.1797529429546;
        Thu, 17 Dec 2026 09:43:49 -0800 (PST)
Received: from [127.0.1.1] ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm8845315b3a.33.2026.12.17.09.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:43:49 -0800 (PST)
Message-ID: <6b241f55.f24e74e8.ee95b.29c5@mx.google.com>
Date: Thu, 17 Dec 2026 09:43:49 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: Jan Kara <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 Zhang Yi <yi.zhang@huawei.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v5] ext4: don't lose the split error when restoring the
 extent length
In-Reply-To: <gggpcyqotlsv77af2exbt6ym3x3qkqs7q3z5ahwdzqiwupv32p@6rnzyqt5pgrg>
References: <20261216115507.997320-1-yifeichu24@gmail.com>
 <sashiko-outbox-272962@kernel.org>
 <gggpcyqotlsv77af2exbt6ym3x3qkqs7q3z5ahwdzqiwupv32p@6rnzyqt5pgrg>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Honza,

Thanks for the review.  Agreed, the extra variable is unnecessary.  I've
dropped the fix_extent_len label and restored the extent length inline in
the error path as you suggested.  The second ext4_ext_dirty() return is
intentionally not propagated so the original error is preserved.  I've
updated the patch and sent v6.

Thanks,
Yifei
