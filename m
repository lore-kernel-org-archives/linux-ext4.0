Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556848;
	b=XXN7qthN+o4OMvsAPoPlq2qrMLD0YhSWjANo1gQ9eOwwFYnOwoMkOogkeWFevd0BQ7o9
	 brVWZx0xtPqpCckTmQt27L0jBq5LCjzJdGTxwEqRZHX2XJqTDg6ri2YselAt9W6LvOjUT
	 bS7NamGW+z6Xzp+Sc7HZlffY5Kirv7EnMgds98orxCeLkjnU68kD7sihytloir8CvK3yl
	 jdthdPpuPnokeM9OJfW6XKXgTsiTsnhLXpkNwJoiMKFJj3HwG4a7LVj7YB1jyTAYCAmxW
	 kpra/1qG/O4bTh4MF7k13+waDB+DHbfOhVLqgpBhoxM6RRHuaWuOCe5Ni98uyk+gM8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SKLzHdfH8kfokfRb93LQxzSK+Uxy5bLPumDiz0+5xHE=;
	b=irQfTq9FR0DPaSHi3Zr1ZBGVCncB0NoHQI11LCoYyxlOBN60Hm9mltJzlFBrXn/aijad
	 3lMKto3X5egIaeuADNc7noYOt1kaztO5irgmeaO8Fs36Grj6EkTNpetYzF+/eNFYStoIF
	 kdd8M03jDrFikcb6T8b9syR56UGC5NaO0aW7fJk+z6+KmCcb6TqEPk8WUZYFaOp5sioJa
	 5QbINJANSXChvkaS2arn8EjB7NX2fl8gyUg5TruyRoAA8Gg8LT9zOqBRniMkhlRy8fLeZ
	 Uzq7YyrtRYu7JNNlqUYlRtgQ4952Zft93x7bF2dPwgTOgs0+yrCUIGovYK+IKfezuGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJkG+0LM;
	arc=none smtp.remote-ip=209.85.215.196
Received: from mail-pg1-f196.google.com (mail-pg1-f196.google.com [209.85.215.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A87606A31D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 01:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJkG+0LM
Received: by mail-pg1-f196.google.com with SMTP id 41be03b00d2f7-ce1b586179dso98300a12.1
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 17:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556847; x=1798161647; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SKLzHdfH8kfokfRb93LQxzSK+Uxy5bLPumDiz0+5xHE=;
        b=NJkG+0LM94anRJ6jowN4mDbuSk0EP8TO29jif67BhHMOxMYNM+O1mcdYh++gytY52G
         l1k/6CepiSxsLj5Tb0XzVoRpDlyaENTcZ0xJzoxHA9HyK2Y3VIIxTP/eX6apQ8U1r7yE
         mMdE+EJGZCrl+KfWmaUx0YerGmjBn72rQLeds+x3Sm+laeaj0U8EgnZHsRdnEHqTdszP
         CDJFe2zsl37VoMWOT/gIhtR0S/HrCA3ECeMb68Zc/tgY9GU8iTmmXpThTX/kjbytA3qC
         M3/5GDqcM67cZBrfqsIhHNs67bTdHm/nuvMpxRpsOuAS853k8+FFc7cBXqcrbqkc+Hri
         L4Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556847; x=1798161647;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SKLzHdfH8kfokfRb93LQxzSK+Uxy5bLPumDiz0+5xHE=;
        b=an7lcw3sWOAnAiwh9DLnnj2Q1fHeD9ENSHso5PWCX3L5jKfdF2sIqrZ0YtQO2Ju9oE
         E0VgJLSPGb1C3MJGep0hiCDVC2YGaTC9gW7HSI9GvJF8LhsGkftE4JnyVa6jXj+Bv5Rw
         +pEAPlFyc6fkoR2wJ/87lhZ7ptwd2/YKX2blqojJQtesP91bBm5FCFc0GCnXGvisNZPQ
         sV2bHGJXO3LiomO10CHke4xW5IQp+jGABU/7fRVtZ6/JR6U++6im74SKYDiXLbp9qfkk
         UToE2Pmv0bf59p1+h70YS3Cc4RL18LLoiIgeLsbwW/LBKGE9yB59amQrkjYbz/U8qi1O
         z23A==
X-Gm-Message-State: AB4q+uGcCn1Nfzv1gZlWuOpxlo4oXZF0l/uQYpTeUHVy292XM2anXcyy
	QH9fsR0klbC8E7jZ/cSU9od1ftMjEbFWfFtIKeGq8U7fC0CCc+fHPzQxZW/hsVI2yLgeNw==
X-Gm-Gg: AZFdTZcNMsaqeRkKkACgx0ul9mCPQBZowCpLFZm45nzMcpT4y7eH66DL9jT9dmKuELw
	Xq8VrbLvY8GOxulfBLBbGZLHTD4gOxXKFUXC0TwqEZIzkx0oNayCiWCiaU3/u4afStkPE/uxufh
	clAK3U8PRt768xLbu7svZtj/r8QORNbRBHkS7S3+ujs4GTTg3MLZMRUPRaGPO0zHsdEb/eBmPav
	CLcZMmpXIu7ZGvk3fdzP1G4QWMACQxbavXjYJLfjaFtIfyXzrmNUpy6ovJZJirxPMNsXlMSsh2Y
	hzp9CZar39Ow4KwKx3co9pqfzS8JT0E+d7q0GJ+AejJNwZ07Epm03YX2tZoB83CLq87k/n3mcAc
	ASFpjl5OiBPzMM1vvKomMVhEXmcP5TnaVdwirl+CRHy3PqTBhQ1WvYiIDIjmwR4jODQdCYkmyW6
	LCwxaYN859depGDXfwJPgrVoYzoOr5m1AGvbpnio7I5jpOUDVWFYDepYPfNyvu6/gTgbj7+oM2R
	AtGx7BSiuA8gYQlY9PRk9+jHWSPAyN8MCvq9ygLM6Tl3efrjuVL1FtpfR33gtfNLxQ6plfFKmEy
X-Received: by 2002:a05:6a21:458f:b0:425:9818:6090 with SMTP id adf61e73a8af0-4295f461d14mr4153388637.18.1797556847070;
        Thu, 17 Dec 2026 17:20:47 -0800 (PST)
Received: from [127.0.1.1] ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm904222a12.8.2026.12.17.17.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:20:46 -0800 (PST)
Message-ID: <6b248a6e.b93fc903.299fab.cf58@mx.google.com>
Date: Thu, 17 Dec 2026 17:20:46 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-ext4@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Theodore Ts'o <tytso@mit.edu>
Subject: Re: [PATCH v6] ext4: don't lose the split error when restoring the
 extent length
In-Reply-To: <sashiko-outbox-275818@kernel.org>
References: <20261217174334.1082289-1-yifeichu24@gmail.com>
 <sashiko-outbox-275818@kernel.org>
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

Thanks for catching this.  You're right: removing the fix_extent_len label
together with the two restore statements broke the restore on the
-ENOSPC/-EDQUOT/-ENOMEM insert-error fall-through path.  I've restored
those statements and removed only the label; v7 is on its way.

Thanks,
Yifei
