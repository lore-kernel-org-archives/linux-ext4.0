Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796348428;
	b=lI1TwlzqfGWepobGdYMtqteUrJFoKHsbDNZ6rksYgKKW6NWRBWNObRRyFE8zfBssTk0x
	 eyINi4NbPb/gUosFGC54gi13+Ej96H3RTvjhgw1Q/68aNZtK1pWkoAMLqhM5wGo7DS+ou
	 N4JNUPQ77TEQgFdrqyd4wUO13AIz6TtiLagWsjaPtQdYUvAAmPNuYZ/dCIIUdiWMq4Bw9
	 bCtpNJMaIVb4NJ7fPzvRF8ne85gBrKDvI/IeJCKhBxzONGXYhl0MiqMJS/wuR/lM/qXGq
	 PJnGm7+EHevVge1vlbwvlGIhPuU3SUJXg/alTla/xVDg4yOezshWliZZQEzoZCqyW8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GTDa8XBbI0ev/5wnDc0MV3+jOaRZ8YVNSalNU5epduo=;
	b=4Rxv4HPPpPyo2l/ZVXOIH1n85AKeo8+uqBDL4uu3VhmtUGJ6KQPam4O17xBoXvRf8Qpg
	 eAXUhAfDmQzGTW+L63gc/gcdcAtAEnqZILw6mTT7/9NsBJxy/zwspLvbBuYnnKskSEhSj
	 jqpEo6+8jeQIPLno0CLm51bHMlLogSALRniJnbdCbumz65zSzBNjEnA7b31cUr+xb9LBf
	 BY3h5JPuQ65tKOa2UPfpoZpAQ9PPoX6uzFPJNDNRYA4M7opjIWb0CTF+XWfM78DZSQeMc
	 ohWW3mEbD9JklXlL7TQmkd1lvcEdMlbs0cP8loL8vFr9DscSQjf0zp5N6H8Cbjufqmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmz5Qfyq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B0F606A322
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 01:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B0F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmz5Qfyq
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a50e0f92so99387a34.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 17:40:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796348427; cv=none;
        d=google.com; s=arc-20260327;
        b=oLR+LyWh4YAnW8k7jdUykaKCV8aUSx2eGTZCfA3CnoqLzt56pkNCvpiqwFM/M5EXDU
         i2YL3MyrJhdrxg69tbLq5xpTRUGJQAcMojukGr9pGxtQtA7wv36RfIVGQARBJwvyDIvJ
         yrELeugpptf6Xf3FMokYxjJhbL1o61xGl91hwJr5S3hcSwF8Vdhk+0MVneJKxlUHWaFN
         sNrzw9qHxCP1+TyhnvQMl8TNcT0UcyX6ldLmf7Nh6CQTkV5CcORRQbmBTBM2GUhaM8J/
         S7IIJdz+bRYM9CxhsaNQ1XINvpnfbZC6oKfc/qIX+Lr/4/SNGO83PjeYOofDCgsRDmC9
         5h+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GTDa8XBbI0ev/5wnDc0MV3+jOaRZ8YVNSalNU5epduo=;
        fh=5oguQYgs4cLfVfPpceUGA3cVH9kwy89gMg+x8zXYrMQ=;
        b=RmNhSji55xnBtFOfbTPnGFSLBNsVEyvS2OPHDxZnMzY/rVWxM09T4+ptfla1hrrU5a
         9c7a9yNVSFvyh6XS6DCbUneY3N/0zp4dZGRof6ivFXh9wQHEwBzCw5/CALaRZ5wes8t4
         CVvQIDlcw/6QrWSpV2L+44CwxBjTmfu1z6g5k3Zff+ABQCkLAIwHUWERvJQS2hYd5Dh6
         seOrIVBRYPA72pcJZDBtnco0t9131O4c6bUQEMIp81O/70hTQLlFcCPl33a4k72UnoSi
         pQR7PUB0un7NsYRakF3Hu0vBvbIOLZN1h83rVoMYLWCQcUBJ4E0kdvdzVfPSev4tDe+i
         6fPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796348427; x=1796953227; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTDa8XBbI0ev/5wnDc0MV3+jOaRZ8YVNSalNU5epduo=;
        b=hmz5QfyqRg6X2sqfLGC0FMA/v5jKIDSojZbHgqNrKLhmUxrDuBdLJTbOXFaKACadId
         GICiKkm717l4exDpC0+zg4GfXmqD36EzMrjE15KCzvXneDbavA5TUXlINZLFxwygiJB7
         66I8arEmXafa4i/OlbaBbR5y5Th+6EzPlJPd+rNqDPIc5YDXPTyBczAyoa3gjBMO9EQe
         zC1XfjxQdL/mfg65o29cwGqs3D2dokHANTBscgudts6bv2hXhb0WuoIAj5Nt0x0yDljr
         DeceKaU6bJ0IDDnG4CtPItJzOhWGXlF3rpsT7o6OtElNND5APBE/5+WMQ7s0VpbKeQou
         PnDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348427; x=1796953227;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GTDa8XBbI0ev/5wnDc0MV3+jOaRZ8YVNSalNU5epduo=;
        b=ZLLNerw4lDJEOg0+Ne+ziBhd+ILgLNfEvpfDEg9Ox4zHlWJdlU8j94KkktDV3Xx6/5
         074s5AEpchjMWTitV/F4Nacd6vdVggdRrOzwn8QU1/qOHiBEUP6nVHQyVqdbemEIA/dR
         UChhDcJ6BcmFETPr0lOBLXq1Da8MEUvuhTD4Ound7TK8b3ojtDHhha7OXUy7yEw9yl3v
         5NfYNmfZKx9qEK9Xqqudbh50NC6cUYThn/jU+SwTCQOaAoiNoDKviZPAkmdRdcZ5hcMv
         PxkYFfME67I903CuRokTuNuPDfda43UygeQrRByWH5JSDEkVgxxbYPDy+Wm77Z4BJZif
         vs9A==
X-Forwarded-Encrypted: i=1; AL+hErGWQmeBG9EBZ5njnnL5k/msa4vuHZEnAvZaR/PJ4kZamOrPpR1JUcrKRlc/q+8zkUkUJpZ7SOIfqZm6@vger.kernel.org
X-Gm-Message-State: APuU4Z/ygh8fETmo8tIm6FMklbAqf8+buXpmLLtaX7TwzghY7menzgBW
	fJEIT2vl3KsUz7IRqz0EoarH+cmXjv+shUrMtr//Xvcnw7goPzp1yNJLpNt3tTa6HV6N2nW0zkW
	WpAQ8zvOcLCS9XbL4Euhz7YRNelRx/1Q=
X-Gm-Gg: AZFdTZfxVelalvCnuLC/NOAINj+QPkUI+c9gPdj4XasvQjIiu2XB4kskv5cn96np3q6
	+ZuJuf7MecTHUhECpQFdYTMO2hHdQL09SDOm8RjPJR7TomuD3N0IzuuIWMGCGbszb9jKP6glkQP
	M+L09QdF33+Y0/h5udwaaMxNwQeA22Ak9cxkT7XjJCSdtbclaBrl9ZoF/gLQD+e2K62zXF95l9N
	dWeRHDTp7pekuNlNHuZYUmSMJokYZzwEo5IdqaE92Bi6iGfg0jpQuF4QGmj8kyk/oeNWzVK8Reg
	Y65c1BgFRKaKGfKWEIKOzKJ+k5tZ8Xzvwh2l/u2BS4dpHHEOd//fZmAbk7vCw0BtXLYvkFQicjJ
	4yDxgPki+B65vytS8lLKbW24XOrdPXc8phEvYo32pSIRCmIKrSEuA1nMCxz/nthJkXVD1uDXunG
	i4WcW7u0jf+1aan4M0Y3WF/5pVfWjLt95nHIxLH/m0WLlx8FnXcjJZEDl4w3XAiqjJ5//TOKlY6
	A==
X-Received: by 2002:a05:6820:c7c4:b0:712:c751:22eb with SMTP id
 006d021491bc7-71bf1ad69e6mr340990eaf.11.1796348427091; Thu, 03 Dec 2026
 17:40:27 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111125304.96354-1-dennylin0707@gmail.com>
In-Reply-To: <20261111125304.96354-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 17:40:15 -0800
X-Gm-Features: Aa3M54oHEhddGjr4kvtxUvxfNnNHsBV5nEvKu-BuHlTldjDGPM-oyYtN53C18Xw
Message-ID: <CAGEkeHcG_cPirksbvhvuPg53Vum7gbRukkOOueA7iWmGGdU3MA@mail.gmail.com>
Subject: Re: [PATCH v2] ext4: report sub-block project quotas in statfs
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ted,

Gentle ping. This carries a Reviewed-by from Jan. Could it be picked up?

Thanks,
Hungyu
