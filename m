Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924646;
	b=TgGDaRuB9JVkUBDMZOgIYr1jvlAHzwxlUGqIFEw1hEknj//F6j+YrqPWKUl0WPHN4z/T
	 iCExIEz2qv491myakLIcRiork2NJZGLauBqEuo2MJD7WGG05++KmXW2vQ+ktn9mP3mQ1R
	 nmacec467iiHuC8RySVJvOTT+i2bAJsH6OAmEJ+Xj9y35vg4G1z0RR2H9D2NJl1hOGePF
	 suBqH+ajJ0U1yOnRHgV2uWEp26J55KYbsYE+dGd9RfoJ5wb1l9XuUaxOSndmqgq0fv7Uv
	 iqn4STPx94ceqy+98Bka2XHPbEbAAQzL+OIUp0ba4TjARwdEJK8oyxfWHtEwy7g0ESg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924646;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=mjbkvNwREqBaxILDaHoMFIyVY0KuBHl2sZu7P0ok7Bw=;
	b=TXVUga9JtYVU0tyZc9rbaKK9+cnTxuJ/A+UlCDmVuYHLsgH8Bcm1zC6t9Snenyvue7Ti
	 iCYYUd/YXI3xK6S+SJkzZeAJorsiEafSXYE0aBiaorJ8eIke+HD82aEv/dUIADinYfWTa
	 sS79Y9gzyWD2dOENAAMreANJ8yxldtKXNgP/3AuDBjygMts1KOvfQGHnWUHirn6UqM5e1
	 ZInZME3GiZkvKf/AakaBuZlG/ybUO9dx8/xyWCjGQZBDdrVxrW3U8NiZYm63mF/ps+qjR
	 3Yb3hNv3e26zGaoX6hhC47SDAucApx/VlJGxinls3QsEoGbiMPg91Du4XnRh6nZbcIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5914C606A31A;
	Tue, 22 Dec 2026 07:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5914C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 86B4B68D1C; Tue, 22 Dec 2026 08:30:39 +0100 (CET)
Date: Tue, 22 Dec 2026 08:30:38 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>, Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org, exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org, jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org, ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Message-ID: <20261222073038.GA9118@lst.de>
References: <20261218101202.241119-1-zwwe1f@gmail.com> <20261218101202.241119-2-zwwe1f@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218101202.241119-2-zwwe1f@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 18, 2026 at 06:11:52PM +0800, Chung-Wei Lan wrote:
> + * File systems that do direct I/O through ->direct_IO use
> + * __blockdev_direct_IO(), which needs the logical block size for memory too.
> + */

> +	if (inode->i_mapping->a_ops->direct_IO)
> +		stat->dio_mem_align = max(stat->dio_mem_align,
> +					  stat->dio_offset_align);
> +}
> +EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);

This is wrong.  __blockdev_direct_IO and the ->direct_IO not quite method
are deprecated.  I'm also not sure what the check is supposed to do in
a function that should only be called on inodes that are supposed to
support direct I/O anyway.

