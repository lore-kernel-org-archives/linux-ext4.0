Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632649;
	b=rbjFVRzB12MA6LlNDkhaXp0D2Ai3upyeXzyJoVLYk697btg8a1wCduRvt9tCvD2spVDn
	 ntMRMKRnbrPeYcHaaSMEIZ4aseqvLN0Jx7wnhFBWS45A+mqrp/7OoGam04/+4ONp2PAfA
	 kJtPhZSMRBeUIhwoOZfBAJh4mgMMezPeTcp2daX6ior7u6FxIAVVz/qeBiB5T1ioadMV/
	 ZOil+vfckUajRwKIO3q8IFYWX3GmK8GbmB5irrT7qXYBSDZcy2XzfyFm/rz27mbQSEZh1
	 5i8O4PsNsAESPgRwq1oQgJHH1CleXglF1Kvw3J+zSFvnSbxyraCkRR1nQEQmYMjHBBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
	b=uYDH4skHMiFGuwChOjGXcgs0SPNjknjah+SRDo8OZ2r5/Fkmj0Ceqj3GLctfZuECnQSX
	 Ofyi3/V4yUQE3ANYtBtPo1UFFIbYaM7YOeoHDgwFP52AbdwaSddzsaTSLJwj1H4m5sswe
	 AsSE2Tx8ylm2dq0+8EPsu5wzyZlUdi1HpHgC23SX4rOvIdjALPTZ1BXsO+CnxDThmxpZ3
	 OU61V+N4pt6CVU75T0y8EwqLbMmWyi1t6TqUCnKr6ZVELUYs9egDk6MuzASxHVQK3FyTI
	 4xd/vEGNP1LR0l71OL49fpOm0T1VPepJHd9N4XCs66VDE84SBIf/bsDViAxc0hlVafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HoxSpmhq;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFA4606A32E
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 22:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFA4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HoxSpmhq
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7bf894fecso11050197b3.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 14:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797632647; x=1798237447; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
        b=HoxSpmhqi16pll/cTD3w7cDNelkJfwDIGXaqxCvSW+db71YKs02t5xJ2DPinXiZ7jM
         V6AXHXli8a4P6kQ2+oiiZUAwQBbUOKk6q9EUH0DI7O7XjKOTZAWO+NS/lf/jFsvRw/kx
         lgppEeCyif/ZQEEALxR+Ji5bZDNLVAzmkYGM/yOyZhbq+WmC2CRx8Ur24sM8IbzMwtCu
         u7h0WKGmEhHQUpJmQ1e/naiThPxbFYqkK9Crf2gQ9DpsD+vcLUs8ZtG7cUT2Rb7hDu1d
         TP4LL72g7Po234q71K1KYWRNQ3rnpT7TrHVPFlYCgPohsdL8ci+65zeIlVdJ9msBtyAE
         SXpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632647; x=1798237447;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
        b=xCWMhj+DDEWUfrdIrOiMzCdFA1LkzpLKjQeSKONkKd/ZUr0WBctXW2uZcPIJWLYJRw
         XK+fnXOmRIlax+ZweFK6XGy7SkJ6IrJOo7WhF9hl3TaB49FrN+5W8DG7X4DoJt7m+qhm
         hmAxMMwAvuzEcWVhlbAc/rYdY5lfvb03ogCaLCAXUBFW6pyptDrMY5ZXvBQbVDifbshO
         gjMeUY2q2c2dogHlN6a5wPqGioXDig6ulsdvMVaXeX2+fI+T51gqDsRc0H0i+wADjUl6
         hIk+sa7/rlOki7f3CQ7Ycv73dCMhqjhYDqWLNn1f70eTZsc7OQ6IpZG4iSFJjKRviMLY
         FVyw==
X-Forwarded-Encrypted: i=1; AL+hErF5XD8yKWiX7KX5ICRF0dMk/YXWAFjAKOf+lfRs7aWDIiX6938Qk8lTHb4svXR3jg6xtbJ3XJC3cXjS@vger.kernel.org
X-Gm-Message-State: AB4q+uGgFZ4kJrlKngNr5U8UFB5AZiZJR48Z4NmqOoqqmNHTAX8eSZs3
	LEJZoUfLCZPGRyX9RBxTZ3Lamv/RJyTkbFobHKS/adE3hdESyBXa+Xdjh2zQM1U6ttM=
X-Gm-Gg: AZFdTZcQ2oQFKhd0fxh9zZ0k67/VQxOg37KmhB8Xrj7hMBKxjL7sjWlT2dwhBMVeHYE
	oFi7sUNbikyoMZf9dfKX9VRrA+kEAD+t455Sy6TsoG0J8oNZ/48cMzmNzqiM+Bg9tYpirzzAKTa
	CiK9Qg869q3bEDD9+nxeAYQ09LApQj2mZAmP4v3Qll+R8PyjsTJCGUyfCEy65SP2y98uy1FVKbt
	2/2WVcsesksUVzk/MV1pcMf9ILuHU10lpoeG4ahZSmBNaE1XQk+FOv8TWj2rdVx05zoS+Vd0Qgl
	8m9tFuv4h+3KcvLTm7qeg6wiOqfe5IvHnhSENxdbz2Pm+1VNXHgudEMrGfu9cMDZQJvcNArWvgm
	Y/Crz/cWZXq8pcmZ9rYLOlYkA1gpkjbHFxdR5elPn8sJCIGM10JtWNpxT4Czxlnl1vh7J+ZJJzn
	PVDxHg+cmmsCGaV3C+a/kJMq4/4wnnlFAyz0BbD6l4RwJjgrFu9S15cRpFey21ckIeoBNHyCoL5
	gCrAC/ra88OCnT60/j2qtOAi7hdCIEjv5Z7qD6v5Ito8xonWshPz/nBUa7ZlTnB+/xEGLmhYJ9K
	18n3f2uR77kgosqHZ9+e3AhhoOGCCIrJ8VMJiY4Hg37hLYx6PMWJMkM6+iDXe+rWjJD0PpPrUDh
	/Th9yNYn0v7Uxt4G2NeSFcr0xZQNUP9aWZir16Gfgj4TJImRw+tCS1n6x5k7Jyp0CeMJSroGrYF
	l86rLMhxn3Gar6WEF3EZMWZAzcV4ONO4c0cns=
X-Received: by 2002:a05:690c:60c6:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b8dcddeae6mr5171997b3.21.1797632647114;
        Fri, 18 Dec 2026 14:24:07 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm786287b3.4.2026.12.18.14.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:24:06 -0800 (PST)
Message-ID: <e19d8f34582cb5f411867ede94c69d117f9a1093.camel@dubeyko.com>
Subject: Re: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page
 offset
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Jan Kara <jack@suse.cz>, 
 Ryusuke Konishi <konishi.ryusuke@gmail.com>, Christian Brauner
 <brauner@kernel.org>, Al Viro	 <viro@zeniv.linux.org.uk>, Matthew Wilcox
 <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, 	stable@vger.kernel.org
Date: Fri, 18 Dec 2026 14:24:04 -0800
In-Reply-To: <20261218180946.77-3-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
	 <20261218180946.77-3-ndokutovich@gmail.com>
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

On Fri, 2026-12-18 at 21:09 +0300, Nikolai Dokutovich wrote:
> nilfs_last_byte() computes the valid byte count in a directory page
> as:
>=20
> =C2=A0=C2=A0=C2=A0 u64 last_byte =3D inode->i_size;
>=20
> =C2=A0=C2=A0=C2=A0 last_byte -=3D page_nr << PAGE_SHIFT;
>=20
> On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
> truncates modulo 4 GiB before subtracting from 64-bit last_byte.=C2=A0
> This
> becomes reachable for directories of 4 GiB or larger when dir_pages()
> is
> fixed; fix the helper first so bisection never exposes the
> truncation.
>=20
> Cast page_nr to u64 before shifting.
>=20
> nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs
> in
> its error messages, which wraps for pages at or above 4 GiB on 32-bit
> kernels.=C2=A0 Print folio_pos(folio) + offs instead.
>=20
> Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory
> access in nilfs_find_entry()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c | 10 +++++-----
> =C2=A01 file changed, 5 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 7686ca9228fc..ccbea092be23 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode
> *inode, unsigned long page_nr)
> =C2=A0{
> =C2=A0	u64 last_byte =3D inode->i_size;
> =C2=A0
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	last_byte -=3D (u64)page_nr << PAGE_SHIFT;

This looks good to me.

> =C2=A0	if (last_byte > PAGE_SIZE)
> =C2=A0		last_byte =3D PAGE_SIZE;
> =C2=A0	return last_byte;
> @@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio
> *folio, char *kaddr)
> =C2=A0	error =3D "disallowed inode number";
> =C2=A0bad_entry:
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%lu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, (folio->index << PAGE_SHIFT)
> + offs,
> +		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%llu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, folio_pos(folio) + offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode), rec_len, p->name_len);

folio_pos() returns loff_t, which is a signed long long. Could you use
%lld for it? The value is never negative and W=3D1 doesn't warn, but
%lld matches the type.

> =C2=A0	goto fail;
> =C2=A0Eend:
> =C2=A0	p =3D (struct nilfs_dir_entry *)(kaddr + offs);
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%lu, inode=3D%llu",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
> +		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%llu, inode=3D%llu",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, folio_pos(folio) + offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode));

Ditto.

Thanks,
Slava.

>=20
> =C2=A0fail:
> =C2=A0	return false;
