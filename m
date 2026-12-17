Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519881;
	b=PTikNAp9RN6yEcNq+X/fdHnhSBDcOQzZTIlNl5SULV7uifZ79w+Y54N8wHc4yaZkU6q1
	 KPe0WZVXAZm5IC1z837PhHAEn7wT2PN23rOY1rMx8Z7rptJvv1MuuyJoG1ZAt/us69qT2
	 ZM1yVuAyTWaDglVHc8KJWNTTm7AY8YEYJ216isYbylIiZPUgzDP6zCfgmnemGXMW8cRa+
	 Mmak04VTrprnedZgB7iPrphQ2BGTisNd0gi5MQ6EA7NLfgJ9CkEFm50mlTBs5Yqi4+hcl
	 9gNAxJoVyW8MzTjhyu6UY1xKvUmBxACSt8xYYcfR79w38266PkodrbeedStQ2dA+Tyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
	b=Ys5ALGFXJ/805F7bgmzzx2v+Xwo8I3A1nrl/xvN00YLeBg0O9hH1kvdM+SfriYx5FNCV
	 WF5+fEjNggRo67f8zqqlbc3tNGzQxdo8PD4hlB5Pz18YKmG/nHDalU2F6LZPKxGhNKSkO
	 AOG+xg54sOVNH1bH21xHp1ewCORcDXmKHZTgnmyB/gbTUbHFeRfT7O5KSl6K0mWk8xa55
	 H/LQt7P6AMhu1/FXRtLBEpusaQ+HKNjVvvqm5mv6+81lsNKVM/ya8/A2MsAw1FvHYcyDa
	 G8GVbvFgY6/YNNmcTn3j4IpXbzsA5RI3ZjDZ4D5MxjcKlxRtj6kU6pdqZC3UeE1CRDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jl9T+8UB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C406606A32C
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 15:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C406606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jl9T+8UB
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4680a0a0552so11599fac.3
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 07:04:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519880; cv=none;
        d=google.com; s=arc-20260327;
        b=EkfpphSWJaePtesoiHhE1ZdTZkGWE+wwQeFc6S4DrqRbiO0sHBIxuGP8voKN2/aWZU
         D7sCTdZY36cXS9QR/Kx7wlZQCeXnnvHQVKZUBJd9a45fLKrTg2jwjDsmPOyZEud82X2j
         pOId2QH0zs3Oj4e29B17SVkW7uCEN6P25p2k2bd4UyZ+hBBFTEPeX1N3XRh5Ka7uL9yQ
         tKesL8HOeuiymR8veNFMH4IDYuh7oLYtmy5VEgDqGlA1awEZ7u2wsUW4QdW2d9MN7OUb
         JJoLCsWaanhK/A38NnX4MEqm6yRemYCIe6hKH4yrVJP5Kl88w4n3wnf49pUFsO5matrx
         ZXYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        fh=NffGspn/MXCeYHykTCXuOjb95stCr8+eFc0xHXfWB+Q=;
        b=FRKAEP6JOAzrn2f9X/vdLkhIKSy9oBgikvG9aGHCbjt5kjLZoA2mIJvWmjpGwKmsXJ
         sPRq4wFQaNoGw/Ghd/9CZj8Xu2lWDDm3jiMma14oSYsSugSx64M6p5rnUO1rzHZSVf1N
         uceJfsimuqPlsviq3J2A7AwvylpZ+A/dLHqNOem2I6zfvjmxUILd70anWKd9BTKM3KME
         mD3N6yM59SsHsT1gUBK513bodHYjV7zMSFFqt/TLb4GjSI3YONUm0DcIC2D/GJ8uY8MC
         CtAWCmhEytN8cS/hhmGtU1bcckmBnvmF8XOIGOYv4Fs2DOWmwgj8ybS23NnaXwZ8tI4M
         cR+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797519880; x=1798124680; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        b=jl9T+8UBEc+TNPD3KA2qeEOCcUEdA/0xWVZWCzShP9VToWMl8/Xh9mV/k/McuszfhQ
         5/Spb5jI7IKWmd/8Mc0hhZghiMAhGrHWNVd8kABJ+DFQVdfiKIR73SAjZ87R6wVuRTTG
         X5OYMx5cpYNR0QQOoAvax1ScWYYgNuk+CSJ12t8ryyztwfgEhq4nhEzzREG93f68KBz/
         WLl6ch/ViHs2S54yt2ROgyAPIJkPI2ouPBBe5EIIeYCRoXRrt+SjmtUSpjZrLyutHVRo
         mANhv5q0Vo61eJbVUsQqZs+kfIA9lYsQ4vPmsICsA69ojHK+nwpn96Boqhs+kyZDCeFz
         AvFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519880; x=1798124680;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        b=GVfpDyd5r4ttJEVHQDJ84rhQuPM1vJPpFndtyk1m6SkFry0WStzbv7rGGJotlEOGFm
         Mqa4GrV186nhQP/n2jNMyGdqsvNkZQCUOj5rwwEFFAscrj3L1dtFvuNpgAc9JKlG3lLQ
         kR2XFvrE8a+LfpJBIPNReC2O6wAb9pmChk5NDUHcW1DKK4eFzUMkwTOJZpMysN9rWHui
         8ufM07kMPeUI2J2d+L2M3HMFf3xEG4j+7d36RjCmqw4I4GnbKB7LoQZGVh4odGLJTwWq
         5YZAOoiOANGK9LPvLxLahE/tF2c6s0EmhLVMQdo0wvu4XWZxgOSl0nkUpIMi/9SfacTI
         J1cw==
X-Gm-Message-State: AB4q+uHod0BAc4oNuwQ0A0RU/882WPltaNN0j6yxbLhYC0HMXJN0CgwY
	A/eK4h1gTT0TwJyYm4JYJLbYJYlUrLWV4sju9+ijDOsmav2uyrDsQZjy8NYH3ieUKbbi+tuCykP
	l8hJF5fD4VVwf/0mrHm13L0GdVAhKdHcCXRpzLvRZ3Wo=
X-Gm-Gg: AZFdTZeVuXojt0NlhoFDVA3pG636JMg6fTv28a6sOXS4T7FO496UqDBm9h2Jr4y8d74
	04IjaQc138UhZX1ndplMehWaMv6XVjsa6q4qrFLJyF2nL0mMgbwvalVWwPINWI0PIi+rfTrHZWT
	7jKIjGy+wKxfKfJmLMxYxoR3yy1Xh2g2//mq4c9N/8Q6hDHEYVhbuQ0vBmHlAs4160Q0pNm76hX
	lTIL4cT2tA2A8RTVSVimryEH6VSvZAglzb5jrDlljeUyilVka7NKOhj+23exr4Q2UnPMooo2D9+
	WRr9tHoqh8PIMBV0+te6njhE+1zPKcVoYhNX9mE9XdQ4hv9X7ifP6sG2LcUlTut1XENtM2ftxd+
	1Kyv8WQYOMcrrUJMNgecXdnHS7lze9gO6C8TbW1CnE6Pd+QgZLvCT2nX5uFGOepBnLWKbXPI3S1
	e+CmE=
X-Received: by 2002:a05:6870:b295:b0:46f:5b3c:90f1 with SMTP id
 586e51a60fabf-50c8d857b27mr2222250fac.3.1797519880145; Thu, 17 Dec 2026
 07:04:40 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-generic-kill-zeroing-v2-1-8e36ac7899f5@northecho.dev> <sashiko-outbox-275443@kernel.org>
In-Reply-To: <sashiko-outbox-275443@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Thu, 17 Dec 2026 10:04:29 -0500
X-Gm-Features: Aa3M54pi5J5X5IGYmE0pEGir7DCiCYl5L_DvDeaTp5yvFi03BCaBjTjNfQDURNg
Message-ID: <CALgo1C9C-xbC_WpyS-MJpiftJ3R5CYXa5HBrKd6j-mMO-S3fDA@mail.gmail.com>
Subject: Re: [PATCH v2] generic: kill a truncate just before it zeroes the EOF block
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu, 
	zlang@kernel.org, fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 2:07 PM <sashiko-bot@kernel.org> wrote:
> - [Medium] fstests: foreground sync_range -w can deadlock on suspended
>   dm-delay
> - [Low] generic/816: missing sync mount option exclusion causes spurious
>   failure
> - [Low] fstests: stale PID kill in _cleanup() and polling timeout in
>   generic/816
> - [Low] fstests: writeback race between pwrite and dmsetup suspend in
>   generic/816
> - [Low] fstests: generic D-state poll and unchecked wait allow false
>   pass

Ack. I'll run sync_range in the background with a timeout, exclude
the sync mount option, kill before resuming in _cleanup(), and check
that the truncate was blocked for two polls and died from SIGKILL. v3
early next week.

Thanks,
Christopher
