Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422130;
	b=sqTCa3fABcKjmL1e+8vgmc/ljZeT2HV9bKAw5XEGH+mor2EXvq8ZGSOjLL5/3aTPAeAF
	 vwR5ZutJbPLHWjL5ofLFlnXSz72oMksXWbB+r7LbQfOd5yhyFUSW2MAx8AUWeFAzQ6JPB
	 7KouDVBSBfDwmhLnWoCYC/DdszmrKrxBck8/jUxg9hbJ9jnixaz6TPBtTQfku/eDxCto+
	 dGex0HDgL5YqyTff4056lX5eegAt5BGhDvJurlmoBUHVjHgmK0xT5qJSuykgOuTI1smRY
	 16D4pFX96p7rJj9MBoeiRk2uTxOuhuvlzNwYpa4dkNCQq3Zmfhoy0+Z7ZztKIE/K/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6X+VImlCY/mHokqTdq0dHSvCXj+qS/HaS/BR1vinYg0=;
	b=a7/RfwU6nvAd2IStVz0jXozNbYXkfVC+/SNH/fstER8NkVxGFtu+Fl0L3l4X8Dw2pZqW
	 CQy0miWM7/f4Sj4GfVnLmcbzGhz/VTUtxGA8NsHlF4MpHWQKOXU/aSdn2q44LJLaAF2mQ
	 HdN+YWTOUv6Fi6QV75Cum/6FYCYKRiKe0HstsJ9EIENzZFwV9zHmUADC5l7AM3mDOf01I
	 3VOn47Apdm88/eCzKJYNk5AfjWM93afKlpP0OhdjXn2hhhctKPZnd7jD79hB5PECsy0pv
	 GDKX7/d/8U7rP6RwM46O7HaerDEYz6Ir6njqkoNaalxx3z/94r0yFCZXnLwy3SfZskw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLKg9J2B;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BA6606A31D
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 11:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLKg9J2B
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b8af9b3a7eso910621a91.0
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 03:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422129; x=1798026929; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6X+VImlCY/mHokqTdq0dHSvCXj+qS/HaS/BR1vinYg0=;
        b=xLKg9J2B2+BVAQ8e06lQTWLIQBIuskPkJlF8pMZUM3WWJOuEOd/UpBdn3dTp3mCXPt
         WQx0yY8YgVIS5zN+fWDOcBHAqKtnzRYOgqR9aOU+1edS9Nx1Pl8PFjL17S83vxgr/TS5
         yM4vuB4clV2fT0zTi+m+mz8cCrLgYb2BamqlSC1zHGmT2JVBZDbvgzMb+MxI6TlklXHa
         e55Rnr2ASg69bLAgbKB9wGW2svZoOCPZD97M4zP1A/O5R9nFMheTRPhuiIO6AZ5dRJJR
         MZe54VNlQAc8alVotuqXJ/7wWIrBJUJGAKKYFfcS3EMA6fQwSOahwZf9ok4J2Ug7YzRi
         DPeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422129; x=1798026929;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6X+VImlCY/mHokqTdq0dHSvCXj+qS/HaS/BR1vinYg0=;
        b=uG6B9rLEmkcTfnkYALppLraNAR7E5oK/gVLSB6XyUt6sUnmfMx/08MiQEsF7HOYhS4
         GeQ64nslTlFx99SBzYjqYnK1hjtT3Ge1E40LLMMxalw4tdzQgPum66ikjxSfRrgLIak7
         /JnoBdfYKw6UrGB2ffP/Uzs/CKkOnsQT5BXPiqY4qa9QDbTuoHQPngZrmLKgi940ANRn
         Q91VWuWuA1/xdXA04mvvTZJ1cWLQJjl7SvBYFYYnIAWe/F/qD2lVXbbHcuxbFh9BFf9m
         koT6QXKbMPSPMIGX1qN/1iMXBZvhuosjMRg9OQw8epznpf7NX0y0CjOqATnvY508mAU7
         dxcw==
X-Gm-Message-State: AB4q+uGGMkCwNKEC8q2sa1d20BGAqC16iazjFMbqERsHAE1vTpkcr86p
	ToAjOW9M4qfVjRksKgSqYtXGIqsZJQfSQcer4f1r+R9S8bhHUK7laaB5
X-Gm-Gg: AZFdTZfNODF60aihND3aesGMT1gxqYpRdrBzvPLFW/8CoSvFZdoMbJK6Co5Xwgg2PF0
	xIvollH16Yz9RSQDvB0sEJ4N2VTquCgCRNVaIdV1koleRdkp2VrYMiZtSzDxMMY52dkBC3cc7Cq
	al1TPwYsHddoziavLLrwfMv+UHnT2FMwZyZCMRrJS/gwr7daCVjYLTuQJb0ImNFcgtQNLeDQxcR
	fz0ZWPMc7unl06YTbcaU8Vlg6cvcyID7Zl5BhSTea8E2vvqcfVEtlH85eihaXwlWlD8eiD1xVVy
	+KIjk6wsn7rri2uNXu/sqjhf/MUpsJhvdwBUyJXnjrqFHPXjU8i2tnqPXsiSxit4Nc1gjjD+fne
	HPOmvp92gcozCDPsz44W5E9Qix+32wA8/TBxZFrE0K6zADt2iuYpI+4birKG9UjxWX+YK3xOrnt
	juVntwvL8DU8LiBOap3oIG/Ic88/b8+cHH5ffKLI/bM4cvts9aPgubNvxJ314EsmPgPDQFlzcll
	jDxAN/ha+uPs4VMDPZ5HLnPsTnu7vta0Kincfw9JvY1q4mr3eCa2t7U/1xL2sXm20S2GHPoyPtC
X-Received: by 2002:a17:90b:4c51:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b94c945d2cmr1654881a91.32.1797422129028;
        Wed, 16 Dec 2026 03:55:29 -0800 (PST)
Received: from [127.0.1.1] ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm10228414a91.11.2026.12.16.03.55.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:55:28 -0800 (PST)
Message-ID: <6b227c30.3390e4d0.da02f.c34b@mx.google.com>
Date: Wed, 16 Dec 2026 03:55:28 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>,
 Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v4 2/3] ext4: don't lose the split error when restoring
 the extent length
In-Reply-To:
 <ayJCzWQluJDrYep4@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261212162122.916869-3-yifeichu24@gmail.com>
 <ayJCzWQluJDrYep4@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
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

Hi Ojaswin,

Thanks for the review.  You are right: once the journal is aborted the
second ext4_ext_dirty() fails with the same error, so I cannot give an
example where a critical error is replaced by a transient one.  I have
dropped that paragraph and rewritten the commit message as you suggested,
and removed the comment.

As you suggested the fix can go in first, I sent it alone as [PATCH v5].
I will rework the kunit coverage around a TEST_SPLIT_EXTENT_AT runner
(transient and critical cases) and send it separately later.

Thanks,
Yifei
