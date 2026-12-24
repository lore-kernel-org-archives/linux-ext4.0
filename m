Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115696;
	b=aJEwAfuP1Mu2A+dGrW7GJUO/OMlAtGVfD/dmWnZq9qz7/CgqAGZZLGpjn8jf0lnJQDmq
	 tOrXmieVlK1hZoTTQr+Nsnd88xB02I8dInFSIyaCTMJvNnJqAsuN474kzZfs5CR8dQwgp
	 RGncIwhegRNPih5fYE2+61uf6YGHYLT6TyGvZoFbyXLtiFjCOr2hNvXEq7y+HBDtVF1bD
	 ewXnbkjoacT6iXUKwfUo6KKpK1xpVaTZ50fPfFNVuxJ2Ed/8uoFGg1Ql8Lt34nLORuPI/
	 C9qutzEeBc7tcaib38dv7ZNVFMRxY/rv/WSB53pkoLD/N2vMBEndp8C77YsuvEuuwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=xeV7NOHRpD3cdX1kaFUbQEWiQV71a67J0u3fMcSkLMw=;
	b=eXAYviE4rzd7Ad8OfexEf8L+MxTBn7GUbOAKopYrcujttPGr9skj27UM6qay7UTwfL7X
	 saBs/NZLeq/acwUf5Kzxo3ILObEZL3thsyFx4Stgh3djaZe2O6SGTuthOSGlspHcdLoXy
	 V6u5RIFe03fUtxDiB3VWluT8SCsZVBycBEfVKjAORZ+doh9dkTuIZFdsmG+aRA+M025WP
	 U3JmRbeXnnLSApAMQp1F2cO3b2OPRjsQ6V1jlaVKIyebYRYbAZA1XNxdUNdBWIl6c4dOr
	 1kT8csPOKGkQCOrOiaCCA1rosffaO8h+HDqLkJ3Gc4kJN75Sz5pWncVk6i566IL+gzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU5D4WiO;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77746606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77746606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU5D4WiO
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso4806442eec.1
        for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 04:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115696; x=1798720496; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xeV7NOHRpD3cdX1kaFUbQEWiQV71a67J0u3fMcSkLMw=;
        b=vU5D4WiOXsPO/im4in7Cbaf1Ms6gPtmCXWTTwIee0g4s4py6WCeNxKfjB2ow1PHxh6
         dzU3S9hKSwWiP1eFLlAyZNuGDjAJSchTCIumrlc32Rk0dQyYuJUSiGeEyeVWTh71mTzf
         4A+56YNMeB5+7vMWmjJXDwUVMNMzLQItX5oFV63vLeBW1DXP7QEEIL6gYzg8vQWXO9BC
         utYmUE3bnlBBAMha16z7rAerBT84LxJfZJGyhncQOLlbBMSoJqPYAuiakbdeR66tz9i0
         j4Uw+dbtkueNEU9uROT4jHipoT8pj3BQsWtlICQQ5d1+w4XbLLSfiiBDLWlWuVH8KcVo
         hZtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115696; x=1798720496;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xeV7NOHRpD3cdX1kaFUbQEWiQV71a67J0u3fMcSkLMw=;
        b=m1KBmLNZM0+BMqql8MxzxSElJuyRZV9HxxTCJ0RtGiPtZkH66ahkVhdCvX24xiVOCm
         x4t7VOm5ftuJKQaiy9pYpXB6UGzXlHbjv74y17zzMGH1v9Ex3I90qkiYYDf7FbY7TIB2
         8zBKCvMOsKNizfehSL04uU2uo3kfiR4bSgiaNpQi+p5Im+vgV0/Hm9PrkEQA3VQk3XIc
         qoHkgqoOhfz2jpf/lkiUhuaPyCkKqxC6BCOA4Qseptjtyd1vAtjiCqqUwkC/wBH24/mC
         2xG9s0bm+NrBxZUfQwUEOH80E69adJ+jet6PTTCCoSkw7nISSjzzDk+PIjTVnCjoliTv
         w69Q==
X-Forwarded-Encrypted: i=1; AL+hErGL6z0Nk2rFAIRNsN0LaztHGQK3qOTwWirBY3dpU66/XbWzepybCIbFhm5adObxVeUMhGNVtNNxKkV+@vger.kernel.org
X-Gm-Message-State: AB4q+uGx6ZeltkjVkHIOkc1Z/JGvfuULnyyVeRKSAcDwbP1H0d2LfcwC
	S3eWeRTcMix8wUgI5M0H6+xWUdZ8B2KV/iBmEZnGmwXW5/mFjRsHTE2R
X-Gm-Gg: AZFdTZdoqa3hTelgorLfxc/7XFkL4RbmQfRbRmRvUB3nTWMYA1sbqc/bXDBrIOy6msg
	fANKomskXe3PKME6klHwhIHbr5ue/3T0Dpmm8a0KcpKEPJEzsCNvLB642Sgt5qmNs7qkoEWrIhm
	onUTK2FDPl90nHX7amp8LCyInXDFaGhavsF4QF5qrBCJcsdt8WZwc1Y9buNm/pXD7HYXsreCxKt
	nqn9x8SwIpnvUXz125LEx7ZLHu/wM44NicJB2i5nN4BRSjD/l7RhN3afZwsP1b46+O7VcXr9MXJ
	xd6Q+V40plrC1FllQrn6IoAfUKGcUgdi6ZPWxOAGqFX/hoRJHu6aP2zdjBFnL3gCP1rPOrKb8Jr
	fyySBjeh0KKIje1P4+njC7IY+sEF3wXrVU/mlCBeoJP+lJ4NKCps0zzo71w7yW0bLXaOpqQ+TBx
	ByHVD+IzLH6OIWOcWwUh871GtU68srsGNRdKFMIeshW1nAq0l/WevJs4E15qRFd48VH4OwzoFRS
	GpxqPeLZZjgRDuRT+vANonugIghl0QW9EBgn8kmeA6hEN7FTzXVoW/KUkZSyyc4el0sn5RY2nZM
	VvdNV3VE1E9qwlXc6oOM86oc8dBPZ1CbB/SPTjLqb8Tu3GcCzNEMa0NuDZVpZWQN2ok4H/oabAT
	4jBs+Pg==
X-Received: by 2002:a05:7300:cd94:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38b27905a8emr12617785eec.29.1798115695596;
        Thu, 24 Dec 2026 04:34:55 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm6202239eec.20.2026.12.24.04.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:34:55 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: yangerkun <yangerkun@huawei.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>,
 linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11] ext4: keep disksize grow blocked on failed zeroed EOF
 writeback
Date: Thu, 24 Dec 2026 20:34:52 +0800
Message-ID: <179811569264.3109.7791015358800507925@gmail.com>
In-Reply-To: <b8f39ca8-f700-4a4d-91ea-8a2e004b8ea9@huawei.com>
References: <20261224115958.92752-1-zhuruofan.zrf@alibaba-inc.com>
 <b8f39ca8-f700-4a4d-91ea-8a2e004b8ea9@huawei.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Erkun,

You are completely right, and I sincerely apologize to you and everyone
on the mailing lists for the noise.

I was experimenting with an automated bug-finding workflow, found a few
bugs, and asked an agent to help write patches so I could report them
upstream.  I mistakenly let it keep iterating directly on the public
mailing lists based on Sashiko feedback without stepping in to review
and simplify the patches myself, which led to way too many rapid
revisions.

I have stopped all automated patch updates and submissions right away.
Going forward, I will not use the mailing lists as an iteration loop,
and I will review, understand, and verify any changes carefully myself
offline before sending anything further.

Thank you for calling this out, and sorry again for the spam.

Best regards,
Ruofan
