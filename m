Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635794;
	b=yKaTCDbV8zB23iUpRS0Uhf6cI2GO97mhR9sa+zPmBF7vg8Q7gHvh3q+mwQNuSOF/v5J+
	 MkiQBLQsbaoACrDIMyn7uOj5lxxpzScw5t1I69oMuArfgecWTpoU81XmHomWSFDoYxNoG
	 F5EEXDaXs0/MGv0gudrlgtAZTkzx8NjQrLuqmWlhZZoTZN0dEs65UGsQIJTXnDL3icpmX
	 kHnMsuGVj9rdPgrWmgthFyzuHd7iZ4vQ/peixJZFC1/0TGNjzoDwecEcz01VDEEpwR2By
	 CoFCZm4HSdsCqYCNzPyhaLFBRGQvwGPjHOvKO0fK10TgskqimmBTA4Ae0UmllW+mI/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
	b=A8g0msd0xHSqrtoikJWRgN2wl9XQjnCD2lHlj2xwBao4BHDHLblQ5dfAdHlKgGKhuWvx
	 2wD6nBl/1rSF5dK0p7C0RpWF/wG5SAW5opRbO9HYsxjmVkwpmXjjKSPcz5W2LaX1/4s99
	 YoI+Qs1obpdEe9zbHe83mNfF7NwF9RJ0FBPRSR83jwIEO7GVNUGfG3dwlrVU2NzRWNQCa
	 IiE64+SPfJqWVxg9wfl8vgog8so+sv4prOU+AMeXHgy53sLOb0X2oMEehwoYf8Jmo/zEC
	 ZuKjBXZko9Vepo/Z2iDWniiWetC/hA/w2NPthshL08L6rqUorQcdrDUgYNdqiVuQQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k8LpwnW8;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F86606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 23:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F86606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k8LpwnW8
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7d5547177so24045597b3.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 15:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797635793; x=1798240593; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
        b=k8LpwnW85tE4CilwC3ETdsiowDR67OlulbBnsL6431SfgJQ2lr044kYAT2A4euuy8s
         U0RClqmK/2e6gZh5WXwxUcLgwca4CoiW55zJAhVm8YBiJgvlcsMIdQRhNvgmqVthjxts
         z0fNVBTj5ytnCxdVLyCCfgF3poWPO3Ai3nWfWSZdBgTwkxEE2NAjmaZhwOsIg1ycbvIX
         Fdj/9W9900cWjXlnerYNsIV1QuRPw/x96sIoZhvFgc2xpylQf14KBx/UnISOvptUfNiC
         4s1Mq+6pHr52R21ToWL1xe1T9qATfX9PcoJIkH71H9/hPMChrNpT18xo2nKSL1/8YYAh
         zhtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635793; x=1798240593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
        b=TwbZkPtZc+c6rb1ji18JgDm59PJsIM90QhWhU3k+OQQ5FQVh0JfR44Mw66qU5wkxhl
         QsN1rHGVr+aF4h4y7xCCSNN+7AHUBWkivWUjATj4t4Bvu6dU33jYd3J6SQIrlom9SVqA
         l/pQFvkZLXZ9fYjoUdRAY312fxJNgljLseb1plkbVj8wAOY1OkbCxB82mXNmXbuv3PAi
         9vYsa1DeP6N8/yTsQIY6AgtVV1wjT25xKyfpJY/2h6AnAZZg5Q/xBCa08FSGhWxqvy3Q
         /TOHStCAv/Y1HrlwESHPqm1dbtK7AxnOoWfleDvx8iob1f0JGgdqMoVGJcIp1xoaVMon
         Nf+A==
X-Forwarded-Encrypted: i=1; AL+hErFP008ng1yROs1SkjyBMUSxDNCsxQsGxtYx0Hn7MvK3sj/EckGNqk/rQIUmcJdTehUzCDr6Mh/W3+8E@vger.kernel.org
X-Gm-Message-State: AB4q+uEPi15hQ3ea/AvK3BqkNJ8dnjPC3oB7pgPsWK/2PS4w18Ii7+Kt
	bl5OnEqmc3tn/d0RmtsXQXTY0Fgjeb+a2Bfo4YG6yAoOUUqVjYVlys9XsCvlo7MU8cQ=
X-Gm-Gg: AZFdTZcU4a+7ZleS8eRlZ3K6/p3Bi98EL1tXD4rbnyvS/EzTYJmh10lZGeCgNgUP0Qi
	55WCBBpT5HzZv4/LZQhbg+47O+tT8w1j8WgI3E+JObekVW6yhG7SGygRQpYg7N7lJWyibdOGGX4
	aFyYdmqBrZOlpgvbkbcUlurO66CDFEhYwfWjgRoLPxMxkEPBBNLWPL+qlCKS8dV4KkOaGoIg3Jh
	dsATyjlPCgZb+OkGytayon+GxL1xITwJ82Qn0Etkyyt23NRRwLZreBXq0xpKOBDAsOcUcI9NGzt
	IUxXFJWNC5sZrZ8qR3CkaWvdQmtE7t/NYlS+KH8lVwRF6PmXnNSYKqZaR+28t9jHOJ7J1Eh28ZR
	DhDTxFfop8llktMcaCPfkYk/P5fSBMKtlwKUFWzEkwMDjMbKW4IcLqo3fWhHYfm8tLZHkU9CZvx
	sDshFIx4xUxN6QypyWpm+HjOh2WGL8GPeYbNUaVtdVIPSj1dVTlC7yWaBaLXDFyUXYpBV2rUXgJ
	aYJAzOZjbSpwBgHwgWCBZxlMKNHttKqgJgQNk2L3nkNtNBedhd7u1y/zOUkLvYQkgrYcCXPIMji
	7pZsSvxwS/zkTs5VzCLFQZuk98pjeRpr+QRG3L9WcB0P0UWYNTMfQEDDC3Zcd/SNBb5s57JifpD
	Q5nCymD1fvlkiaFV8ZoSECEOBddlwJClHMd5Xs4c9cy4EU6Zy0h47FvEmA/LjLsOkkbqLrKp/Qi
	+A5+HGNEIxoHWUVVV2Apv9hh/nBrfK8arlisSHd2ulrK9TLbEtRn0pGRs/
X-Received: by 2002:a05:690c:6991:b0:8b5:ef4e:98b0 with SMTP id 00721157ae682-8b8e3440991mr687257b3.84.1797635792844;
        Fri, 18 Dec 2026 15:16:32 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm1391847b3.2.2026.12.18.15.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:16:32 -0800 (PST)
Message-ID: <2105b88987149626bb652e371e2ad4159ded562c.camel@dubeyko.com>
Subject: Re: [PATCH 07/11] hfsplus: report the direct I/O alignment
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Chung-Wei Lan <zwwe1f@gmail.com>, Christian Brauner
 <brauner@kernel.org>,  Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara
 <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, David
 Sterba <dsterba@suse.com>, Namjae Jeon <linkinjeon@kernel.org>, Sungjong
 Seo	 <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, OGAWA
 Hirofumi	 <hirofumi@mail.parknet.co.jp>, John Paul Adrian Glaubitz	
 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, Dave
 Kleikamp	 <shaggy@kernel.org>, Ryusuke Konishi <konishi.ryusuke@gmail.com>,
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 linux-fsdevel@vger.kernel.org, 	exfat@lists.linux.dev,
 linux-ext4@vger.kernel.org, 	jfs-discussion@lists.sourceforge.net,
 linux-nilfs@vger.kernel.org, 	ntfs3@lists.linux.dev,
 linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 15:16:29 -0800
In-Reply-To: <20261218101202.241119-8-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
	 <20261218101202.241119-8-zwwe1f@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 18:11 +0800, Chung-Wei Lan wrote:
> hfsplus does direct I/O with __blockdev_direct_IO() to the block
> device it
> is mounted on.=C2=A0 Report the alignment that needs with
> generic_fill_statx_dioalign(): the logical block size of the device,
> for
> memory and for file offsets.
>=20

The values are right. hfsplus_direct_IO() calls blockdev_direct_IO(),
which needs file offsets and memory aligned to the logical block size
of the device.

The same applies as for HFS: my iomap series converts HFS+ file I/O to
iomap_dio_rw() and removes ->direct_IO from hfsplus_aops. The helper
then reports the DMA alignment of the device for memory, which is what
iomap checks, so this patch keeps working without any change. It also
applies cleanly on top of the series.

> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> =C2=A0fs/hfsplus/inode.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
> index aed0866499b2..13837b4cb7ef 100644
> --- a/fs/hfsplus/inode.c
> +++ b/fs/hfsplus/inode.c
> @@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap
> *idmap, const struct path *path,
> =C2=A0				 STATX_ATTR_NODUMP;
> =C2=A0
> =C2=A0	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0

Looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
