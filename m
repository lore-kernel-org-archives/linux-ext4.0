Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796346890;
	b=HQOo6NMkwkLKeokxDqVgvF97NRteSaMoc90ZrXpw6jXPeb4heTaThPZUMvw9dXv1p8Hi
	 gypd6EAPOow5j/juBOiNKW/w7XDBApuMcjm+h8IuQwX/RcvrFBNBMzVwni0kGzRmEXM5/
	 qSyu/1lPPAhtKpHW5QzRcSlQiB4Xs9lAtdZJd66oFvGNd50+Msvt60gABIb48NMnppU5K
	 iy0q8PYexkuRLRdlxKDTJ8uQhos1X7Qx7FDMrCFqz26kumvi/PqHza9554ALL41edeOK+
	 +MzWHfFpuJThMMdwkru1SVvah1B+mPxevYbdl6dG/JfPKDDWAQ8aqMDBrU0RdCNbohA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Wng+z1/SelgFWlw3V1cYe50A8On2gM2LCyNa/MBkKPM=;
	b=Suzrnodpvpb439jrcuoi6NZLO9m6sBY42Qf8Zs/8waBCBSbHTwaxBxUfBlOoYfBfxW4/
	 oz+P2odW5XNU9wA07/KQ7TsbZuTB1HxfiZGytKDG/Nr33CeRTroQSYiQe+O2mKd80RpdV
	 /t3LJb2713ea4MfaelnLwi8oei1wJh6OB1jR/aZLFfYMYwtwkHS7LcIrNGJBELdKUvdRy
	 nVSlwRgdVKj4UYLeeEOQODjTHgJPhtJ13fqUXO4Y5S6V5TMFZWqftdf2Gqr5DAU+M2rxv
	 MPbc7Og3COLR3Pi81gLK2KUL5y1E3LbqKFtTt5dMPgoAn7pjx/WvNPDH9jTeSZc4GJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6as8bc6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F981606A322
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 01:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F981606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6as8bc6
Received: by mail-oo2-f3.google.com with SMTP id 46e09a7af769-8459f7bc7c0so213759a34.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 17:14:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796346889; cv=none;
        d=google.com; s=arc-20260327;
        b=PtH4njkx4SesI83yJ7DJWenVXvBtD1lknpVO7yiehzcdag8/W1OFsDck5llN6t7oFk
         m6PUW6qAISyuI3AKQxlWbKHzfzviK2DM9N6nexMDNmXdsxIN6PBcyRZpYlroSDJPo/C1
         ZYkVl0pjYwbfociVaVPlM7F3VPi+I2v99JTrnoRWfEvVo5zUkhNOOJx+NQm8+2DkyZqF
         NynND5JDG4BRXP3jI0QOi6LUMNUELpiUZraSawoAFEfMBcBNSd8pT3rjlnTnAeRI8gL4
         tuehpds+zI1bkbkwoczH9PqROVmW8PGgTIO3AgDt068KRfrrs8AWI00lfjhzcCOPKxdg
         iCAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wng+z1/SelgFWlw3V1cYe50A8On2gM2LCyNa/MBkKPM=;
        fh=bPlZ/FD3Je57hUACjYtuWpxPQjl6WeRA8r1/m+tw5fg=;
        b=q8/8pscQLkEteWBXaPs/SHIIP98RTrzuiz7ToeeU6Pa+YjaMHWuvJuyXmwkuNm2ZrF
         hjqTLcGBfIALEbSkQxGqh4h3imDozuGTj08hV3T8ktMENrVo82xAtOxyS/ZC//u6fb18
         H1nNCDxvWdV78EbdCGWMcUYhjFo3q/7hZlO5fYXcLJnaXDGxz/Smr62xZLH248YD5URF
         c2/JvdWWSTkpLzuFV8Yst9JaUBJxXYrJ/BmuPowyyRTi/RmHZUdwrH77bNLjbNesmd1e
         svzKw9Vk2QlZDk0B1rDMy23K5tOecyiqzriof6CxgLlzTUS34l3JrWErAgUt43gaogvv
         G3dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346889; x=1796951689; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wng+z1/SelgFWlw3V1cYe50A8On2gM2LCyNa/MBkKPM=;
        b=l6as8bc674jQqbnF9xmzYqCIO8oUY2R1n3vjPKr+Ns+J2FfciKtiHXHNmNnSXKk7e9
         eZ030HgNy6lM5wIuD629DlHuYnEh3n2v9rN9qQg0HirS3fKXFWcYMnT9UnOlAQdDfz/E
         II+wzLNYMnFUFiByP6bpPweh+QpnJNduvbt7UPCQxVfr1Wana725v4J0FaJw1a1PGh0y
         X1d3n96cfPmQBoRF1DXFAaFpmBaeQZMMzHvdfK3rNiBW8wXa9niH7HHA15gOzapryq5P
         cjM59dCHmIRXe0BAyW4EX3VX1Jnj/X89cOaMtBdVPiNfHCCwZv/iORXIjODkcqy2bCTg
         nHtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346889; x=1796951689;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wng+z1/SelgFWlw3V1cYe50A8On2gM2LCyNa/MBkKPM=;
        b=1XS9+dNl3o8FCkiqXMixoAjKvTTz2mN76t8Qklq3jXlSIUbzyFNsYidziWF61HJ7Y9
         CgTpPDVH8kC85zZb0fp+aQWKcQkJKd0/id8u1rmbk1l57llOz5fRUatjwFwhRA8wA61W
         nQ9EgYR4KpHUuyv7LuwBQ0Ht1y48et5D+JJgDi3lNXhnnrpMIqkbzMAV3Vt6bPZaXXPY
         QezWDo0ysE8LiJd0SJbvzk9FnEPpUOrA5yGMs2dpaUgnTMwGerzzoPAaMyyU8AcG++/M
         2Hx3xjE+6WtoYUc1DYiN3CLZnU/uUXIWZNdpPB19tc/V1luDFme0IXrFnVgS4z4QM6A5
         S8oA==
X-Forwarded-Encrypted: i=1; AL+hErEyKjZxR/nR3QcD74SVWc7ZrtbvdaWWeOLZwCibydvOIB3WoMfLjpQdYuyj9sbHxO1SHZFfFIb5q6nA@vger.kernel.org
X-Gm-Message-State: APuU4Z+Yk3HaMLWRXdQzxGsrIM4hYDrVNAU2ZzpVnKeOnypNwsyaZcGp
	1nvW1jmrLCjbdaYeR1bnSsirIhon/7ZKBLxR2Otu2Q6sJhptMtk4U3idaD28kVaIWBH0PebP9ls
	G4ZfNhZzSLnc4YrFVzO6Oegwt7Jdgbfw=
X-Gm-Gg: AZFdTZca6bpOP9sYnWCmQoVWf3w+FNocgE2FmDw0AEBy67wrFr+EWguDp0GyX3t3z+8
	Cttau0bYfMoF13lmPfAlNrNXVpj+hr+2sH1YCpzkQTVbgC5PWVeiS2JmuES6GUxtyJ7dv2gkwGv
	d1SetFZ61+n3WpPWu/wr4ycW9sWjqv1XiMaH4RNfy/ED9dYhLAvw72gVCTRPiiHlweIKNHqSVDE
	/jvTJaotUDa6OQIlRnIPnQBrZIKy/XC/ye0oG2zYgJZSglukf1TMzU8+ueQcUCmXVmGpmEDStQu
	osocZVQ50kXGjH/YhnI86vUa47BCCE+NedjZyV8y8vTzoGEz8ZC2eP6d/1uQj5jKTikHTifEcmv
	e6VKv472BT/3VVpLsYVipO8I4mEG9jgtvhoToYCkqJUm2A4OqLA6HCF9FE6O+2mADfcD42aWHSz
	i2BT0htn+5lRCyecw+nBFCICCfleXPsx7xMeQILxriyI66ALuz4LCf
X-Received: by 2002:a05:6820:a746:10b0:71a:f082:3c88 with SMTP id
 006d021491bc7-71bf203dc57mr272057eaf.15.1796346889232; Thu, 03 Dec 2026
 17:14:49 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116185810.82581-1-dennylin0707@gmail.com> <ikuv23k7bxucr6itc73yu3xavmzsgmlgxzbhb7ialnvsydvoru@irjhteshrokf>
In-Reply-To: <ikuv23k7bxucr6itc73yu3xavmzsgmlgxzbhb7ialnvsydvoru@irjhteshrokf>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 17:14:37 -0800
X-Gm-Features: Aa3M54q3p3A-Nh0m0P2oJO73bACyh0-8MH3uyrJPxDXa7Vnxy_CT0ErIxPfcxBg
Message-ID: <CAGEkeHcU3ho5jjRaXw=7M8Zs-V0VzvqpYaQAeZbj2rc8yA=g8g@mail.gmail.com>
Subject: Re: [PATCH] ext4: check RLIMIT_FSIZE in insert range
To: Jan Kara <jack@suse.cz>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, dingf3ng@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Ted,

Gentle ping. This has a Reviewed-by from Jan, and Ding Feng posted
an fstests case for it (generic/810), which fails on ext4 without
this patch:
https://lore.kernel.org/all/20261203105330.65937-1-dingf3ng@gmail.com/

Could it be picked up?

Thanks,
Hungyu
