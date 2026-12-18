Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603060;
	b=ECaJWLvjq3PaVk7vsjtEZcF3HUSSU7kPSarIt+4X8A1t51TPs3YqSCah5r9lHGh1s4kg
	 DXcJANkZCyzPL9nfQR1CdiGdHjdC2s89GgfVkyarLOQDF1wOl6kkfwT14H8yEoSKoNdFn
	 JYM9am1PCKgK75aoFlwpuKpTkHmnQDSFgskZ7byRfAyJE7wi+33MpRMduQ7P50Gg5xCNu
	 0u/wTXb6fzQvP2S/aAUGXImOS171TI3WJ8Xdce1gAXd4mABJ95OIHkcgpcoh58ESDjoaZ
	 2pxFLbN3wceP+J202f9By1TlSCBGSFRFDLXdZkvQ3gqUJdQxAc/KqxPrqS+odp/Ba2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=i8MW4SDRes4cuWPJoHFapW+bZyAgWEm/lSQ7VQhya+s=;
	b=lxbDM+mHOQc5MRsbEvuzraDIEztRpxaa0FDMLZcY2CYCH/6feeG4Cew580aUL0ra1t8T
	 c57LvLxQcLbDX0FCzOgYhBrE53KfyssNXK7QBzl79KC05Qjjvha1z8j4pmbcMTsV7fQ20
	 3bHigQ7vJrfbRT/mZlZMGtJitLtgYk5Eg+AnIvD7YfrEnQrm2hmBDsIDXvAA7tA6PulUb
	 8P0Kcy14Abq+b/xl8BHSc0dju3mi0WQ7KcHsaZ+7gGcP7eOfm2QonpbZteDCO8MQ1oP1q
	 b6AAvPfrXZ9FgLfOoFCWK9U8V1K8DVIM1Dgs4wSygv0knbciEA2KmC6gW9by/W6yXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=OHKUKNeg;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE7B606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 14:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE7B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=OHKUKNeg
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso1502966f8f.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 06:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797603057; x=1798207857; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i8MW4SDRes4cuWPJoHFapW+bZyAgWEm/lSQ7VQhya+s=;
        b=OHKUKNegOtOPkP8FC0VQqQofqcZd9iZycHQvMY8eLZQ2R3FqtKJHnEqSH7+Tdxpcqi
         AJmI8O/5UQilNBV/VQ5mEKXkOfrGypd43UznQoraIw68JgKa9dDyLPPZ9sXiUh334XIx
         /tAAnLKYBCQyygliRPeqSd9kRG7D/f+gM+o5tmWLI/zKP6QISH9Cbk7nkWorjzeMhISF
         5zTjZ+Atu43lEnR+YoUsfxy+iwaHQPKZcgeAWa/EYioe+t65tNHmFRuOLcytYB5S0UsC
         d+8DxtMqkOoZGmJuSReOfA7uFdsuJ4unGBQtTCWZb44/JilEdcbwnyUY06OFy5quKXmF
         Y5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603057; x=1798207857;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i8MW4SDRes4cuWPJoHFapW+bZyAgWEm/lSQ7VQhya+s=;
        b=FGvR5O/lYoYIP3kHhNZ5jrC6ZcJJ1Bpm8Reka5jlpAQ5C4wC4GFY4dqra5dPqUvLQs
         AW6gWxC4F8hrlzXDEZIK5GjkhfYiUkZqliGNUd0CTQU/kzmQzg75yjtZeZNUp2U1t3db
         sCDOujlo9FXbwIFxswOiNKK8cSC9xMqKt3XY952NAapnMwqqnFIEp802IvqQooOgD/d9
         vzHC5oH9mz5jCe6M1WEEO9C0N/bMm3NTiOkH+CfDL3dqQoZfPNUUdMHkOIYifYhec2T3
         0eq9FMpprc+RHsVH/dsfGWVi3zKVd1Ayu3UQSIWjnPMWJrCoUibHBhSDBFV2NvkpCZA2
         uXQw==
X-Forwarded-Encrypted: i=1; AL+hErHIbA5obAiNSM+4pRe/01uTOTqHsMfEQVKqotyzc1j+KE1taJtYDAsVyLP5h4HhB+cxpGj4y1nYZ8Oo@vger.kernel.org
X-Gm-Message-State: AB4q+uHDT+9U47iSyUrrc9wTcrfM1bss6odQ1SA4y6rR8gqYChRS2DEm
	Xox1vQnphtzWN43f206l98j5jtEiAw2GG+73M4ykksZOlrc2Hr6OlZkjodiGegSHSU0=
X-Gm-Gg: AZFdTZe4mmbgl9L/EegFcOmySc2UOpt0oVjswI36E/klg2UQ8g1xnLGzJuZmZy/7QSw
	zfy5GLve51ne9GeghUvpFHAXRXhF9wzaP0WFIpnrCf93mXqYf+FKZ1Xvdi3tL7oSmgk5ZU8+UXF
	DwjpLJynExOvO7I0c0AWEuZD4ISiQ3MqBjq0DbRauH3vgX8KW910nrBiblMm+YeVjR2bZsLpgL9
	PY5WwoUT6u7hyhcolEzOiv4JIyw0ByDcI/RHhAoWrC6hCsgd/IyTivUBiKWk2rLmilCL6Oi5cWD
	hagFZr5iU4TjRT2R0VWq6QZXcmXUrHxsTFDhm4V2vSJaW0fEwWYcH6EByVz1lPvdQMAcaomsaiL
	q99JntdUOEoSJESfHCgF9Tw+gILfn0vxc2HOAvSUfWpf/itbBFJusogyEJFpZ7ua5QepvwzXdgI
	koh1Aa4Jl/V9fr/0mHSBtLExdIvP6ohrfY3f0Y0MYM8ZYojcC3snERxZgeXktF6hcSqNm7aTz8G
	hU8zEno9sMeFwe75XG9DfU60unXgG5AypvXTAaiK90k2PGRNDVx+qMEfxtqFD8RoBF8fmJ//QdT
	3ISzsfDhoR0+HH/jZN01wGv0nD6Sr4UnBngdBO/geDY6nA==
X-Received: by 2002:a05:6000:2012:b0:4ee:39ea:758c with SMTP id ffacd0b85a97d-4ee39ea76c9mr640518f8f.19.1797603056757;
        Fri, 18 Dec 2026 06:10:56 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm18689937f8f.13.2026.12.18.06.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:10:56 -0800 (PST)
Date: Fri, 18 Dec 2026 15:10:53 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	linux-ext4@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/8] ext4: restore inline data when converting it to
 an extent fails
Message-ID: <2026121814659-ayU-A3Z0f6cdqd5T-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-4-petr.vanek@e2b.dev>
 <luya2yvdrutop57j7zhfwocdat3kospqgwj6i6gpf6s2lkv7nu@hr4sru63apli>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <luya2yvdrutop57j7zhfwocdat3kospqgwj6i6gpf6s2lkv7nu@hr4sru63apli>

On Thu, Dec 17, 2026 at 03:21:55PM +0100, Jan Kara wrote:
> On Mon 14-12-26 14:05:21, Petr Vaněk wrote:
> ...
> 
> > @@ -643,6 +647,15 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
> >  			goto out;
> >  	}
> >  
> > +	buf = kmalloc(to, GFP_NOFS);
> > +	if (!buf) {
> > +		ret = -ENOMEM;
> > +		goto out;
> > +	}
> 
> Why do you allocated and fill a separate buffer when you have the data in
> the folio? You can just restore the data from the folio...

No good reason. I used AI to help me write this, following
ext4_convert_inline_data_nolock(), and I missed that we could just use
the folio.

Thanks for pointing that out, I'll change it in v3.

Petr
