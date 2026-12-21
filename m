Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797840022;
	b=ViFwi2qf3BfJDYghtmpRU3PN8DGFo89Y0ozmb0zwiLKkdTl+XKbLwHoQDrmw3Ijgs39o
	 Y7aG4VXhELsNSo3vWZbJypHmhlbUAJKyJhVFxr3KTffs/QzyRG9k1x1lgOVkwopTTEOes
	 HBa24mQ25weAsGJG3cMPju7zyrQnR5RpYHyQIGxwkxidJAYSejYtD8TGL/hw558gSPlmD
	 Vuj+dpBntqUj318xI3Fz+YgoisD5kpCdPFQeAdRK+x+wAnfGGwz/GeDLPuWnDepye0Oud
	 tQLR31U7F6mslm+xSP547VTl70YWCY6/HyJdis9HNi55iUyCWSJ0G3vwDXXD/IQrMzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840022;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
	b=ceNCGGun8U+S7H4gjr+4G0vYbJYu53QQo4j+2dV5cg8rSdK+XqExRpU+wBWPC8go/a1U
	 zqTmJd4t6KjSx1uMEj4E7Vo/d0GRrw4yeqxGWr4UHDUwLz6bssVTwYvyety1YHEPSIfWo
	 reHAsE9OwpWha6MldE29knMKOlTbZ1uOOdnPYtssIK7tdt9tidZCWePqa31PsAH6ktF4s
	 GMxIlTPG6CCp3MSK6y+/QWXKP0LPBS2LtzJqAnjCoZSGn8UpqG/p27ukINDLeCa0QcLl1
	 ay9FG+otaAG2BBgFREGN/Nuyug8O3614/lnHkJgup+xuYvTLpiyO0qxtyZlAWDMTA2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkMAfS56;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R27YqZ2e;
	arc=fail smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EAA606A336
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 08:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EAA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkMAfS56;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R27YqZ2e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797840021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
	b=CkMAfS56QBx31jaKkT1Rkv7lkap8DRVzt6lMaWoEuGcKE4Pct7cnlZAwlYEhaQSaY2JFw1
	UiodIDBWldssD+mkQn2t/SKRxYSe3DTyjRcPU2OgKgNQG/Ow6pNm1upu1I8qb/VHx5k8Na
	LS58xd+WFbHSd3D4uI4kIHwUSggzmp0=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-607-Tq20gW7mOfWSQvICAVsXoA-1; Mon, 21 Dec 2026 08:00:18 +0000
X-MC-Unique: Tq20gW7mOfWSQvICAVsXoA-1
X-Mimecast-MFC-AGG-ID: Tq20gW7mOfWSQvICAVsXoA_1797840018
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-681e2b79a91so1967739d50.3
        for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 00:00:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797840018; cv=none;
        d=google.com; s=arc-20260327;
        b=h3GAgsoFCUSc5gPPCJzLYq7d4uBq0wSpflwLhHgfFKuOlxFXtFlcNEUxf+V3fjpVJx
         egCjJ9jbCwA2vBtBf0kIAwg61/eDiyCSRT9Xp/VxJFqaB5QPAvGAEXwfYl5+OKnwhEU+
         jqJfgl5X/4RTen/Q1hTzWHQsK5OGTU5tmEI0Umy1qlJAY06CMR57US7KpBE7NhArSRYb
         zGLhJHMJfpK3oxl8BBQhytpiyzOU30vmSbHHpKg6YTD2dXO0lVWnTtdZ0+ZVfF8bYbaq
         JMlCbVo86O7Y3+lQCZovPln4BMdhwfecqvsOTT8sIv+vhLK2iWTvM5FdTPVf6UmtG1aq
         QU5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        fh=uostDZ0H5WYMxjl9XGRAA2uK3eg0w0T5OdKrK9W7bUY=;
        b=lliM+AWB8/vxhb4E79dcrhCTzUDaRArrtjvZ0FfWnc/WLAdVP0BcuTFi6fh2x23lhH
         m3i8BZO0hY408bpEogXuKURiPz2L5uewfc0X+91oDKeVJdXdeT2XIqjujimVJbBenJYb
         cuXz6gHCDmUKjvGJzxtNCyl2/XbDavTI5z3GW59teqEjyBni70PKeRQPF7HRRCvj5dNi
         KHB8p0oRjwAnR+R4KB3+a9IKC/Ns1b8eQyCT+jqqz8n+sP3qOJCWop9q30Es+cEJVd0h
         lvqt5H7lAh74nIJX9tKfzkeSRxQSamMV/LFGigBd8hG3pnI1wfPXZGt1h5yFH1stkY3l
         iOrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797840018; x=1798444818; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        b=R27YqZ2eVFm06KWF78aKG7NpSwHjeKQsRdep1coqIw2YzO9JVDpuT/ICaG5Ii7FHV3
         43SX8A4lgULJpAy2bP61hgMttxftfKMAsea09vwclrpQ24uTZcksCBeQdurHDMJsSdM5
         cPVifSi8sl1U5woHZREztLIwqk2sMatcukZCalCFeoZapdYj2LG3Z0Bfr/PCBhMhOi+r
         tEp9fXYZetvq3K9WgBuxbOPbK2S4dmCK6JRnRemUwHp81RwywSzJhXaowy6Fv++kZjR1
         SFb4b4Kpi5gGWmqtR+zG+fY7QoHCXPXbLSGNQdd6ERJr27JDuAHcWYuoGAPSxuqqz9wj
         uyUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840018; x=1798444818;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        b=L7XFjTV+abHGc/sGBVLx+bMseIZUa7NpZR+rejQMs6wX6o5vvQ9Arq/20FStEvqSNc
         wEub2yxktJ2TU56q4ItmEF7PBM/w8Oidm2rRgvnukrA00K8IPq8gs6xtxQV7oRsla0v1
         NTWnK8QpNrN9VYxW00Di64jmUIrhO+3YCGt13D7QnbQHTztmf7aFq29bYe+NuBV4KtMC
         zP6JZqu4ZfAGLz2YOO1mU/Wa/6pwCKYd0raJyp9UxeLpv81wTZ1tIFSnLT2sS0rg3yCC
         wQB0Wtp0G4r0k8ipX7gZ+wYTA10dmJfnJAvIg7/XLZEmx/O6k+eKxk8rFIvPayf62hCg
         HW9A==
X-Forwarded-Encrypted: i=1; AL+hErFMgBC5JxR6aMAgvzgooo3hMPbRaACPzxlmaDPqQzZ6R0qt037KEFz/JNUiyVyoHQ9RuuxQxhQ461xE@vger.kernel.org
X-Gm-Message-State: AB4q+uEmUpEWA9yv0Q/HAwP3/bqBM7QXSLTAP0QbnZt0BE4N9UFp48RF
	GTL+e9EmFrsq5WZAajwinpG4P9pc7xr1BpQGAgSX9n9pvfMKW/q6e2nbPHSzZ3WXCEwz22jDTKf
	h0t+1koSMjiCMkOmBebUqdr3psslboJNx6/1bNpq0KjVvx+4KCKYI5frFIWekRBvEx2MUkwy//U
	UVoBVyRoQHju7xi6vUiBMmV7JwMOcSHzNF/7CI+A==
X-Gm-Gg: AZFdTZc3+k4OMzBCINUUljESboIYTU16iLHXFOqiZ3xUyhBqwWulnv/rGVRz6+XNP0l
	BAS0255BpSpsCM7FIs4LIRlmlKodq69drQRYj+UJ0jFr2ypZERgJYcJ4YBz4miCarK+NAS9Rvy7
	n+mUzmF2QDQCabH5hxI1+Cp5JIbx251u+ATOYWKBNJ9/S4zKHea2WMHsIy1+LHsR4p574bQC2bt
	gccSb6gwKZWpo+156oYABSiYqN8w6UXYgmcZqR4apteY6WMqsjqIK9omdvK0am0OvKl/qNJYQ97
	XCzfCw0uHrYKgcEZ
X-Received: by 2002:a05:690e:4882:20b0:67e:599:a710 with SMTP id 956f58d0204a3-681d97263bamr1429855d50.10.1797840018094;
        Mon, 21 Dec 2026 00:00:18 -0800 (PST)
X-Received: by 2002:a05:690e:4882:20b0:67e:599:a710 with SMTP id
 956f58d0204a3-681d97263bamr1429834d50.10.1797840017412; Mon, 21 Dec 2026
 00:00:17 -0800 (PST)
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
 <20261216103911.3301249-3-yi.zhang@huaweicloud.com> <ayjMBh8kQxruweoW@infradead.org>
In-Reply-To: <ayjMBh8kQxruweoW@infradead.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 21 Dec 2026 09:00:06 +0100
X-Gm-Features: Aa3M54p7u-KFEogWSewpdTrV66lFHJKW366YQiikAbOn1U7-hLUh9pyQwO1NtCE
Message-ID: <CAHc6FU5tRze4srinrTqqqQM1426ae7Dk5n91g7G6LB-mdt=5UA@mail.gmail.com>
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
To: Christoph Hellwig <hch@infradead.org>
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, brauner@kernel.org, yi.zhang@huawei.com, 
	yizhang089@gmail.com, chengzhihao1@huawei.com, yangerkun@huawei.com, 
	yukuai@fnnas.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 07:49, Christoph Hellwig <hch@infradead.org> wrote:
> On Wed, Dec 16, 2026 at 06:39:10PM +0800, Zhang Yi wrote:
> > From: Zhang Yi <yi.zhang@huawei.com>
> >
> > iomap can now materialize the ifs when partially invalidating a dirty
> > folio, but a folio without private data is skipped by
> > truncate_inode_partial_folio() before ->invalidate_folio() is called.
> >
> > Set AS_RELEASE_ALWAYS on mappings that use the iomap buffered I/O path
> > so that iomap_invalidate_folio() is invoked and can clear the invalidated
> > range. Clear the flag in ext4_disable_buffered_iomap() when the inode
> > leaves the iomap path.

gfs2 will need pretty much the same change.

> Should we do this for all iomap users and have a clearly documented
> helper for that?

I guess xfs doesn't really need this, so it may not want to pay the
extra overhead.

A helper would be nice; it would allow us to document this corner case
in one place.

> (or even better do it implicitly, but I can't think of a good place for that)

I don't see how, and without implicit clearing, we would be left with
some awkward code.

> > dirty and calls ifs_free() otherwise. One side effect is that a dirty
> > folio without an ifs can therefore no longer be split, though this is
> > also consistent with the traditional buffer_head path, so it should not
> > be much of a problem.
>
> This is a bit annoying.  Where in the MM is this encoded?  Can we come
> up with a way to not prevent this?

Thanks,
Andreas
