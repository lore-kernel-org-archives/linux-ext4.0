Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106978;
	b=3UxLcZP/vccD1xKFjubBO9BUuoz2lTug8+jkbPVsHTSpXmx1NXwTf60Q0Px1rwx9Feq+
	 P00ISLm9cQln5IpjgsAoGFnew8lImzPS/qFvkJkedQmQ0nlckQv2MXulqcEolvk+0WW+w
	 /t3F1iDn3uJ466i6PqgwvQE6lCx72LmBsyC1CxnYw399xmamezU4IC1npTiOs1968aPVW
	 cGoXWMd8TatCfG7jTDD8sA10N9WC5EM77/Pbgugjy+zihsLDtua/VGE88R2R+viaY7C+Y
	 YJfOXOP+EVawa8ZregdQY0UNtvICE3gAu64E21lzjtDwgt+x/Jihu3AYbbRWJa4nq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
	b=wpq/Sns9+9OEGu6HIROqRv4m6beH1bKBdoKBAz59eaj/6EuvYBY3fyKOjrffUxGgvsrR
	 xLymp4LRPrU3KGLteNLHly/T/d1YJx+bO8zHBajH8HKPtlXBZGmwViat9GOg8C9M7xG/e
	 9BDxGe/kL8y2LL4fLEJCIANG1nLyHglfP8sfHS/Xdz1FNxm3IMZcftQ0f7sIq/FNXRDfh
	 iwp7RkXMCB/6jeOSHHz9oPwDTVv8didVr9fI2yWg4U9Dw+xeyPfcpC59HP1nkJjur34jr
	 a49aZNcEEw5VDOWfU9iV6/7up2W4y1G5ku1HetGR1g4VS3o8DG9iEON8t2lSdqlL9kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL5ovXRh;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44833606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 10:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44833606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL5ovXRh
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso280278a91.1
        for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106978; x=1798711778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=YL5ovXRhhqea7b2UjO0GojEfr83L/qJzZOIN43lJuxWby56hPHAaNidvOhXAnAGXYt
         h8Y6ety0xerALLSK0mG6KWuWu0jEJRWCYb8GgLVQ70mxJlWvqT3NwtSR3O/ywLLqKx6T
         fHofy+TrhMMmprHEE12AOlU091bRbAJztUEYFO0w5spTfRJFov3EBi6+c2c9m9VlNSAj
         sdnlYmqRlYXbBnvvA81090Snbnj6fExvAp/kzJB47myfSUiDFo+mJK0fvEqMdft9OArY
         4FUTyah+0XbLcDl7JilpNBa7/p3f7+E2/JPxRns8jubOHTGYO1SRaZNJYTOUx0C2ZRFN
         7lcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106978; x=1798711778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=x1GUa+no40YE3jZx6VTMf6pZ9k/yW7x1CIBdFnvmnNugH/Tq2pjqoubZ/wVe9MS367
         07a3WcChaN6EypjL8C6DSqI58KZ+M2H7ss+pl0Jyj5dbixm9sypOlzkWOEiHV+ylJZc2
         zBADUWnQM0SavDsZlLPDjVzwAEEaKKpYXn0prEHpGmBjRBOLI5Ibx0zz7p0Qay4GV6iK
         aKMEA5KqKwezsWAYcBPDAXFtaMxumEDCP29iMcXqswYMrjDlrsQD+iBh9llTvViHHV3g
         Lbmqk34zmwkN5KoqXLjm7l87NSyOqlynUWO0Ylk4zjcG8eyiXPDlY4MMEOPLBSFYoXOm
         zKiQ==
X-Forwarded-Encrypted: i=1; AL+hErECZKeDTWwpNhGUNDGnu46yDOgNmGBSilKfI3aWapRm/XWokMD1vitbY6r0U6BoWnV3DqKcMepTUqld@vger.kernel.org
X-Gm-Message-State: AB4q+uHQPqtzqVNzBW1KOFaN8VduUyaWGlxK7n61IRb5YGh2UFm4bqR3
	T3qJ/YvUhmolGKjSpP2+643BNjZ6O6KY8SLDnzAqnagE4eHLRT6jyPtA
X-Gm-Gg: AZFdTZdlAclnP3LEhOKCGE97B2mcbsle5UKp2CNfv9E63qPZWmn8+ygnIr0h8KlRyf0
	muwMcPUohqJVQtZauIIl+Fqc/KL/NifzKh3tVqzEA7+YkBFbsGICKBIQXF6+L5PtoCqQ45sk2VM
	USK7mXOOXYwYYjvpmjCTF3DVj90vWVDACVbdjinPwmouQ9P8F4g1A9+VYUIcx5vgz/EIs9SR7+X
	EtDKsUMu13viUbfgoGT4FRbsHond6KeRlJrQpT/lfVaZL1Eu8k2Nk/rt/pN8DVdmIUEXj49STrr
	UEXAQ4q/dv4aCDE6UBEi+26lp4EE4S2w34cz7nr8ngssMPqDqSsmXnQK6keDrCFq8nfqWJO6p9u
	RI2r65j6+hFFPow/2HN6faGXKyvYPh+R0btpa9GMMdesGDCNYAkT/03e1jaK6n0re/RA4Dn5Q4x
	eYfUoIggvzuB+/lyu6WHQyBszAuy9GhnAIl8tvFOGublbnCUE8JWZavA5dmyYDbjIAqw2JhhaZ9
	vN9xKokxrskluRr5xJD+NhmB6VeGjgpl7kvWGMPjHm/k0v+nqAhaICo7bzGUeKD+3QFHsBTByGH
	MZdCZBQu96SbWUuGyK6viBSANF7cvttUR3rNnbRj/sO14Iwnb5neusk25BR0v2KqhboxT4CRAt+
	u2mr6+9Mg/6nwjuNDrColinOEaSC9A2GE6PPk95YCiqc3u2vWiPxw0iV9nFj5jjtrjb8OlCkCdm
	xWiQEzGA==
X-Received: by 2002:a17:90b:3c02:b0:3bb:7067:14ba with SMTP id 98e67ed59e1d1-3bbbadf4261mr11906983a91.0.1798106977527;
        Thu, 24 Dec 2026 02:09:37 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm22247812a91.17.2026.12.24.02.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:09:36 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Thu, 24 Dec 2026 18:08:59 +0800
Message-ID: <20261224100859.7555-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073038.GA9118@lst.de>
References: <20261218101202.241119-1-zwwe1f@gmail.com> <20261218101202.241119-2-zwwe1f@gmail.com> <20261222073038.GA9118@lst.de>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 08:30:38AM +0100, Christoph Hellwig wrote:
> > +	if (inode->i_mapping->a_ops->direct_IO)
> > +		stat->dio_mem_align = max(stat->dio_mem_align,
> > +					  stat->dio_offset_align);
> > +}
> > +EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
>
> This is wrong.  __blockdev_direct_IO and the ->direct_IO not quite method
> are deprecated.  I'm also not sure what the check is supposed to do in
> a function that should only be called on inodes that are supposed to
> support direct I/O anyway.

You're right, v2 drops the check. It was meant to tell the two paths
apart: __blockdev_direct_IO() needs memory aligned to the logical block
size, iomap only to the DMA alignment. A generic helper shouldn't care
about the old path.

In v2 the helper only reports what iomap needs, and only file systems
that use iomap call it. That leaves out the six from your July mail [1]
that still use blockdev_direct_IO(): affs, fat, hfs, hfsplus, jfs and
udf.

Should those six wait until they move to iomap, or report the logical
block size in their own ->getattr until then? If you have no
preference, they wait, and v2 only covers exfat, ext2, nilfs2 and
ntfs3.

[1] https://lore.kernel.org/r/20260710050744.GA6720@lst.de

Chung-Wei
