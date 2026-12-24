Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145271;
	b=GNcLb7rCz0K4jr+cDdo9Efa8lpi3i7fd3G9peCL/xbXYqWmyufP/yM2I3T7IryAKuK82
	 gAB56Md3Mi5AT610Harufaog2JTn3Hii4L+g3s/AY+el4tAzFSxfShCdErhCruFTUNSAu
	 h7XiL3BLmU3tbulDd2FRUB0gr38AmjUqZBldPmctuE3OBYb8FW563mQk4kR3E8ahTQ9rg
	 u+UCh7MKXv3X7DvoEV8DltQfEJAReZn49TQtZk6UAIs0Z5PNRYjClyitRP3P2JdeU8dMX
	 rAMPoFO7DB+uup2TtLU2zl5suDZAV3GMv+EUCIe/EVFvg9UyonGd9ZaOa6B6Tl2s48g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
	b=hVRf6a/2DyZlo8xw09xpveETKu6hsbXHlKEdv7kr4EzuvTZ94G9TDTUA0NrIEVcswfW7
	 w7jsUmfzZ0BNC0ZGSwQn4zwFKIQGtfUUvWsjGrIQQq8SR7xbHX31Kc4dneMJLv/B4j/Ic
	 22mMtKjVQQVkiEqjVX/x4tvjVa8t//scSt1tCYMQ/eeY/TdSbaLUNIu85iTpzX7GgUSLJ
	 3dAPoFRzYaLCiNzUSc8VwuKucJ6ZkVAitsUQWCbV9TTU1MsGSaIz3x/8ndzxKh3tJy+lC
	 3/Q9O50skF/gFYBlOEi89za6IY0/RJSLkbrAw0T/3lFmnfGyEgc3xSHm7zPHGh1SlbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iUz8C1NK;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F02606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 20:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iUz8C1NK
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b9149a795dso28393147b3.0
        for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798145270; x=1798750070; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
        b=iUz8C1NKZ6mSZMDcAQce4bUneTmPjDEgxBr4lx8OmpPW0Xv/yuxdJQ+LL/4OmXwpZx
         S6v1GGX3jO4QK7Nhn/o+4FHTHeZxczMnH6kRgV7UeVJYRBFcKnNqEtjJLmnL5gJPcURN
         RX7dRKFwIQFK3j7aFoAcCpj0ovEgr57pG4dBISNp4UREFU9fWla9g9QHSJhN3coSa48j
         Tzpq5bQ7/Xw4DN9i2p89HHmeF8usN8409Eiwo69scK0tZ+b9A997yThKhrZ+S89zLj2d
         fw/G//27nnyNdwr62zJAeYdWOp2CnYFzIqAzvPEzLChvIZbjW7WNe93DGGHdxy+BXyxi
         uQtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145270; x=1798750070;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
        b=OLjcoMkQUs/MBLzrLYFN5V/D7zy7kF1hr5sSQiYao63RJorkg+QyFRzguRv6+n9KZL
         SkA/yfbamWXYfBKG+IEoquixnVItXB6UWN8J6iyMyzyTJarwphyYtE4PtOOsN/uxzBkg
         eyr/Y6lzZ0DEOTG4nJeFWeJEMjWcaXgAXKkxwY1C1DJ8qRjFQS2Jrrb5+l791Ql043vq
         43HJL0BDe+Ra1ztodyi0P0su8TIRRf41Y69+m4J2DMXPiEdsgh/++Jw9bEAvyAfK1TQU
         3bQTTZ/vUWDY+PkyFiltSknYNV9CyFRTI6zxn+lsXe6EtEYG0Ej4YPKwO9d2sPUa73SM
         6CRg==
X-Forwarded-Encrypted: i=1; AL+hErGCx7ctKpEjdFLXA7rtmHSwluydniI0BAh+OGfkWXZv/Mw9gF2sXwVwVBzJV8F4p7dyV3Jx3mL8tia6@vger.kernel.org
X-Gm-Message-State: AB4q+uGdbPO3TBVYDtFEuFRw4QgvaVR0UdbzCg3RSZzlwMCxp0kDIDDl
	YwvvDzdiiLkICRJqXi17nYoTU8ljF2k4yyYzaiP8Plb6U0jc0Mzgc+POWwGg4upQRR0=
X-Gm-Gg: AZFdTZdKBHvK7j89iLmH0m2xjqVVVKllTWMhifS1WDsILiQ1TU9LStnNusDwLzQN3fJ
	HQP168gNAp2SmhJ6J06ZI/vJZIoNqWZLCQWNyAMdaRemp59LeE7EShhM3/AAn6EWyaO10X/c7lb
	tvwL383CZ8a/y4oJ46wigVrUx6LM/yg2dpsS8urKMzw4reGZpx7e3VkUZMpuSbJ9syaPemfOdOA
	/NpD9C7frQWBgV+6uJY+Ue/ancoOSaKoqgtkxUgfxCjjiYhJQMxLtxPrQPaJQmLGU7cfXOG0z/j
	UY8/vPvHR5OeMC8rWRo2VZ1w/1fh+Nv90OeiDghgGq5m9i5KFKTV7gPSmadCBjAU46Fydrbm+rT
	6wzJbbx/seDszeTrTykgHk7IgTKnYvIM21BU7wBUPT3UQJzJoQVR1f0/8ZVmzvAqPWv6M1v+uby
	fzqHTk8leA7YGiog0k49ohHjxwZZ6Vl9cfAXsBeRWuxObaCuawVnVuXlqIMYJQJd3zFPvjXgbkA
	rxwAamoYLS7lOHURxpMu5ABqK2aE3RCP29vI7MS7OH8JMOKX0Kao3WorNqL0ypUWclSJeZqE9il
	Qh+KguRt9aMbdxRIKcbdzeZBnnt6++fYslauaNV5T9BvPM29gKAT+YM5W/nbfcVYWXpKU7jKLSC
	vq0keNtk8MdrIr9TaywwslppPHtwXqP7gjMfkBBwAzRqLADqzHn06oNCh+f0REUUOcFj17klRGf
	xb3c/aDT1PDSJSnK7SI9O/4gwkdNQ3T04mggfofnBD
X-Received: by 2002:a05:690c:3588:b0:8b9:3d80:5505 with SMTP id 00721157ae682-8b93d805d4emr9603647b3.57.1798145270343;
        Thu, 24 Dec 2026 12:47:50 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:95d9:7534:f9c0:a9e0? ([2600:1700:6476:1430:95d9:7534:f9c0:a9e0])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b903e13000sm58310087b3.43.2026.12.24.12.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:47:49 -0800 (PST)
Message-ID: <defdab3b829681cdcaea5db51f69e70f3b648f2e.camel@dubeyko.com>
Subject: Re: [PATCH v2 04/10] nilfs2: reject directory growth beyond max
 file size
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, jack@suse.cz, 
	konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 12:47:48 -0800
In-Reply-To: <20261223225121.304-5-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
	 <20261223225121.304-5-ndokutovich@gmail.com>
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

On Thu, 2026-12-24 at 01:51 +0300, Nikolai Dokutovich wrote:
> nilfs_add_link() appends a new chunk at dir_end without checking
> s_maxbytes.=C2=A0 With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-
> bit
> kernels dir_pages() returns ULONG_MAX, so the "for (n =3D 0; n <=3D
> npages;
> n++)" loop can reach the page at EOF (n =3D=3D npages) and append a chunk
> there.=C2=A0 That extends i_size past the limit; on the next call
> dir_pages()
> wraps to 0, so the grown directory is treated as empty.
>=20
> Refuse to append a chunk when it would make the directory exceed
> s_maxbytes and return -ENOSPC.

It would be good to mention that this check also ends the
"for (n =3D 0; n <=3D npages; n++)" loop when npages is ULONG_MAX.
Otherwise, n would wrap to zero and the loop would never end.
-ENOSPC is consistent with ext4, which returns it when a directory
reaches its size limit.

>=20
> Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c | 4 ++++
> =C2=A01 file changed, 4 insertions(+)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 30e2ffc13a33..cfb51aeed3e4 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct
> inode *inode)
> =C2=A0		kaddr +=3D folio_size(folio) - reclen;
> =C2=A0		while ((char *)de <=3D kaddr) {
> =C2=A0			if ((char *)de =3D=3D dir_end) {
> +				if (dir->i_size > dir->i_sb-
> >s_maxbytes - chunk_size) {
> +					err =3D -ENOSPC;
> +					goto out_unlock;
> +				}
> =C2=A0				/* We hit i_size */
> =C2=A0				name_len =3D 0;
> =C2=A0				rec_len =3D chunk_size;

This looks good to me. It is reachable only with a directory of about
16 TiB on a 32-bit kernel, so it is hardening, and it is fine without a
stable tag.

I tested it together with the whole series, see my reply to patch 3.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
