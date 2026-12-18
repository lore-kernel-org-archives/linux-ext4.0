Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622256;
	b=Vs4jo0ADIrfWG4Gi9Cf9dUz+dCdGRJiPC26RiINLmOMLjIZfPuce2ZX0JdnzwhRuNG7j
	 4Bo2Vc5B+6tiSuKHV/11g2QTPmUELyprULzuY2dPHcEED5Keg83avDZIsdOteNT/SJzqP
	 G0MVyK5olpQbcUP9/S7cewiXyIaq4CAQWxzECdINbOi5TkDFwWxady1N/13OBLJN/rbq0
	 OasswLGl1G0yOO09IsbGpZUwkV+092aT937uZAp4+FYRaIZ9BMHzzNE8ZFZwePgg6UNYD
	 pQkHstCpKPdDQuz3WoD1EpDXkjqWAQmqOKpFA8yHoHvb6Ld+sCvuMZUPtDCWlST+5rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622256;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
	b=NbLF3IpXLjrBOMcw4wRrPdg7Sfd9h1v7TeHKgf1lOB90ROqKit9MBbKJn9WRPF9DtoTU
	 UiFtc24D27FIVH8vKgPmz9hFb+qdBjZ3lNU4CV0ghkHHDZKGfXBKEa6eN4zWK3+/oSO/l
	 sLwhfanzXT3Ou7/wzWaSuZ3IsZdfzS4iO9y0nT/DvOGadaGWfiJ1tDZKFqYfqFF2vuyMB
	 I37yGw24rf5RmOwJK/+24EgMHxF4+My6fa5JZdWX9+h4FoYsR0+e+LY/4PkWfiZkNgyQc
	 +lC9GZ2OYXZSMSfsASr6Vxa03NoJX1194r/BLgI8iSiMZbmUFeMkCZ6cegPriPpJ1Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="IWEmuvo/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ReHuBGq3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8148B606A685
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 19:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8148B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IWEmuvo/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ReHuBGq3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797622254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
	b=IWEmuvo/4eKonoZr4Ofx1jG8j71RiYi3ftLlf0jb31qkVi6TlbtNBXhQJO/VyrKOfRjVAx
	9O1JJcVWYFKo3qzJJvMu/PsZO7fGnTNvohquBnXek6zSLltWE/oiXA8QGJ9PNvhio9hOHj
	w4EIYPXFX1fKelnHZsOefkVE5g4/x0A=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-527-Yn2C341TPbG-YwSFxh8LgQ-1; Fri, 18 Dec 2026 19:30:51 +0000
X-MC-Unique: Yn2C341TPbG-YwSFxh8LgQ-1
X-Mimecast-MFC-AGG-ID: Yn2C341TPbG-YwSFxh8LgQ_1797622251
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4cc42ac12so38011907b3.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 11:30:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622251; cv=none;
        d=google.com; s=arc-20260327;
        b=WguTURh1IUJPlu1jzQ4kjfN9NAL1XsRFDXXJ8wkduBpL6hXDudXj/kFypSnpUkKxyB
         1mQ3xWziDjOQs9GLxb8Mp0PuiGX/BhoUoo2I2lN11njJ26DTO35UMj+12CzreZCWaEim
         y3QdZbaqKWOCikgVikmUnGAwNBxMevfc0MXk6xt3zPYMYGmDhKw5xj/UmhGKAx4G7nj2
         CzYwPrisxRdy7yZM7kCeUl78hyuhXeiGbaooiuLKf7AC/kWli0WV16hbgCx5dGEzMJ0/
         BIRfnY0E7MtRiTMkFNgDPrQ3l0s5e356Z5BJgu4Iu8ijH35XBKxkb5CeMDXCgoRS3Jh3
         zvZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        fh=efUMtec//D+E49dBhxGuZBx29lxyiOrC5VwJTnCjZJE=;
        b=QSyIkQwH4QOp5/oWCbYduzIq2LiVjhUPJ+siioWM2sxguWc1EPnaySLuX9rPsdQCP+
         Xa4s3kgG44AxUdyep2n76M+6Yn8++9ZwMGbi0no9waIrS6rRqoQpJXGzbBHOiYpLI8m9
         CVJiFMyIir3VYXMrqTm2lYvivtWJcMX/LlOJDQ92lxFGnEYpIo0NEzKza9ptpPCUgtLB
         ws+T0N7IZh/+g4zfrGekbhA09WKPmoysbxbSHUmTcDkVlIJlZ25I7z0seguOzxMSQtR4
         sDCm2N3dwnhWCC6ZtlANW7oTfcRWn0owgGjuLlxCDUfdiKcGwA8oFq8Jr9PlLyanMXA5
         AM/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797622251; x=1798227051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        b=ReHuBGq3nrK8PxdUEXHY3TXCPMaDSA4HkysVigiHOfp02LnveD/JRq5Z0wYydvLP3Z
         BXlmJUQi/sclCEMZlfLPfI/BqV2QojKFLCxIi8QW/hSI2EXbOPZj7cVf342NvvN5D18g
         c71NP4kkoGjRE6TaKKIPepvvigze5V6cXnA5pQ9BLF+bjZ2cudNep+drfe2Lx784W30x
         xf88oHRGfJwFFF7t5IpXBLuqIAWtBdffHANZjY/iHFXtmQtFLUNzrWAtWUMWkZDysQDj
         9ofD8HwzeJ5wU6LNE8zvbWEjJ5xZ4Yoe53dcLGc9yWauOjBT0rvMtCM6vNtEa1TTfISa
         68uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622251; x=1798227051;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        b=I19tJESRJ+cN/NiSFglMhZGPXgaqhu2ojeZThwUyEhXcskcrvr/TvwjS0w5DtmVytW
         KRLRgr8ZEUAywAd3S5FsOxObSyK1m+ONyXPP7YdXFO+oAxMmZhiVj9Ol+3lQlYDQr5QS
         QitTAlCoxE420rOE6fYyUgudwDFLVmD/9b4d2OE1CFEH5ShGUOC3hTSaArrUAMAzlhfa
         YoonghdOcPTIazaJX/EwiVylUO38ybgpu0thgyUQ8E4XEzI6Vxdf+q+LdElNTfhwfJ8G
         6zYRY+YYOqp1vrMqpxINl5JAOeGXM+eRbPyLyUMyYNOaMg21jWACzwtk04RzbwuoPDl9
         IDeg==
X-Forwarded-Encrypted: i=1; AL+hErH+P8yrTi0AqRW864NjsdVvvX/4OffyuK3kx2PCaGr98/zMG2YDxhXbcSNTpH4Vvv4DfATxw2ksHimT@vger.kernel.org
X-Gm-Message-State: AB4q+uF8+Fqa4T3KM3SWMh2wsS2vOD/extKRWdGe8P0tgWQ4dWOeHX6h
	X0VpWO2dG5U0LD51gSB/Z/XIJoHeEyQMxLGh1HZQmo9hxsr9f+aKwsLr4GDm9QQhTCW9uYiw6h/
	PuXf2hMsZDzYJYeZbeRZlQZUKwh47LMrBEDg1f0oCvcF9hWwgdTSbxrtwjlVnBBNoC0o6EwyCYP
	IxlEF86AOe/6Ta+vUClTs2Yw2O+mLv7TN78/wjCg==
X-Gm-Gg: AZFdTZfvJraXtkEOx8tIPK3InwdUfLmGYkjsNqNqjsGux4vLE+GoL2uqb59eXu/78pM
	7ipJwYwCDb/Ub2va6y64jUoaixkts8lFpwsb5gVWDxzoRvUlCJuArr2noYl2QYGBAwBKIKGz2Qq
	lGh3KYIY8XM4Et8LLydD51G3rpa2pOQKn8Bfd5G5hoUgM7LCPknqK7mu5aWG+tD+csE6skTOiee
	5kIaW6UknJ0zkGYixLp2On7aopRHSFJtUenqiflOe52VZV+oGRFaBXf/fCevEv7i+xCCLzxkoTK
	6KqxN7WozC2uPE2h
X-Received: by 2002:a05:690e:12c8:b0:67d:b729:eee6 with SMTP id 956f58d0204a3-680cfa114bfmr1598182d50.85.1797622251318;
        Fri, 18 Dec 2026 11:30:51 -0800 (PST)
X-Received: by 2002:a05:690e:12c8:b0:67d:b729:eee6 with SMTP id
 956f58d0204a3-680cfa114bfmr1598150d50.85.1797622250835; Fri, 18 Dec 2026
 11:30:50 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
In-Reply-To: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 18 Dec 2026 20:30:39 +0100
X-Gm-Features: Aa3M54rJYhleo8EWxRed_i2czOv8tH63anBCx6wiSivXpcEvH6vsGhu47Vo4jPk
Message-ID: <CAHc6FU6VwsWZdLQ5rUqD7Y3hs9wLMTkYu4wLywTDcAHDcT7zqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iomap, ext4: avoid unnecessary writeback on punch hole
To: Christian Brauner <brauner@kernel.org>
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, hch@infradead.org, yizhang089@gmail.com, 
	chengzhihao1@huawei.com, yangerkun@huawei.com, yukuai@fnnas.com
Content-Type: text/plain; charset="UTF-8"

Christian,

On Wed, 16 Dec 2026 at 11:50, Zhang Yi <yi.zhang@huaweicloud.com> wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
>
> Andreas Gruenbacher reported a concern that ext4's iomap writeback path
> can race with a partial folio punch hole and corrupt data.
>
> When the block size is smaller than the folio size, punching a hole
> that partially covers an already dirty folio first invalidates the
> partial folio and then removes the file system mapping and frees the
> blocks. However, the folio may not have an iomap_folio_state (ifs)
> attached, for example when it was dirtied by a buffered write that
> covered the whole folio. In that case iomap_invalidate_folio() cannot
> clear the dirty state of the sub-blocks in the partial folio, so
> writeback can submit I/O for the blocks that are about to be freed. If
> those blocks are freed and reallocated to another inode before the I/O
> completes, the writeback silently corrupts the data of the other file.
>
> This issue does not actually happen at the moment because of the
> workaround I posted in '3c612a5720942 ("ext4: drain writeback before
> removing extents on the iomap path")', which drains writeback before
> punch hole frees the blocks.
>
> However, after discussion, we think it is better to create the ifs on
> demand in iomap_invalidate_folio() so that the ifs is guaranteed
> to exist when a partial folio is invalidated. Then
> truncate_pagecache_range() clears the ifs dirty bits under the folio
> lock, which is mutually exclusive with writeback, so ext4 can then keep
> its previous behavior (before the iomap conversion) and stop doing
> unnecessary writeback of the data that is about to be punched during
> punch hole.
>
> One thing to note is that for a dirty folio without private data,
> folio_needs_release() is false, so truncate_inode_partial_folio() does
> not call ->invalidate_folio() at all. The ext4 mapping that uses the
> iomap buffered path therefore needs AS_RELEASE_ALWAYS so that
> iomap_invalidate_folio() is reached for such folios.
>
> - Patch 1 makes iomap_invalidate_folio() materialize the ifs for a dirty
>   folio before clearing the invalidated range.
> - Patch 2 sets AS_RELEASE_ALWAYS on ext4 mappings that use the iomap
>   buffered I/O path, and clears the flag again when the inode leaves
>   that path.
> - Patch 3 drops the punch hole writeback drain workaround from ext4.
>
> Thanks,
> Yi.
>
> Zhang Yi (3):
>   iomap: materialize ifs when partially invalidating a dirty folio
>   ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
>   ext4: drop the punch hole writeback drain on the iomap path
>
>  fs/ext4/inode.c        | 22 ++++++++++++++--------
>  fs/iomap/buffered-io.c |  7 +++++--
>  2 files changed, 19 insertions(+), 10 deletions(-)

can this patch set go on a branch of yours for 7.6?

Thanks,
Andreas
