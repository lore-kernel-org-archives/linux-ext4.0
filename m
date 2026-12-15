Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321574;
	b=0rZOLgzHdxMXsM880mmrgtpDvKUsiBXm04fMbVWn/LQECPeXGZ5OBeO5Q+yQYu+0UAxc
	 W5c2FPFi9MOeu6yA57eXG3PeawNZ5T9J4OkXt04vjLzMtx1ZFawh9diFvpqD60ASdX9VJ
	 mTEl0oqlTIfnHPRmxGqSUg257RCcYb7HlwBJLQxj1qgDjBHRCpEkXypXDjPQ65VE/fYDJ
	 CdhAakE6tbga9IF8r2yJ3i2KNolU87mo88iIaQm3lQqlAWFA77Sg6rvAz0Kk22nN5Z0pa
	 P+VLcJ8fcbgDOBFERnL8IlA0DUxIqSHCEuqhQnuYogIJZXCtEk5tIm1gefNm9Taj6iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321574;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8lk0RbuCipd6xa9NoPOoHXp0R1fjJyvEN5pfrlpLqaI=;
	b=zm5L/yDjMZFuX7QjpKf+tfYgOYUMHQUkXVE9zumnMWSSD3upZjjBdryUrvgFgzZu9rvX
	 LPx9qmhNXipYIV6YsEMujGEWquj/6sqgtFGpF8MyVb853pf46ZS5WixQHmVU3zg+4BX9w
	 cqssmoFWVHRkbNukzbAzu6u1/ezVTXpikwSxS4PpY0P/8WvNA6PvSEeFQLyexNWO4UVGH
	 U7H/ZC4KT4Cbk0Q71mD3a1zhV8tU/Q2baCg+R3XjaBirLirNkSJCsro1OjLfSQu9Lttbs
	 HS//h1OH6DhiWcVcz/C/Ks0mMMVEpsZqC1HwDIpL8jqvn0zGvDR//HLzWBDiffZmUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC26606A31F;
	Tue, 15 Dec 2026 07:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 6534868D13; Tue, 15 Dec 2026 08:59:30 +0100 (CET)
Date: Tue, 15 Dec 2026 08:59:30 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 3/9] fs: add vfs_fiemap()
Message-ID: <20261215075930.GB26944@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-3-f7b64765130b@kernel.org>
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
In-Reply-To: <20261214-work-fiemap-kbuf-v1-3-f7b64765130b@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 05:35:44PM +0100, Christian Brauner wrote:
> Split out vfs_fiemap() from ioctl_fiemap() and let the caller pass the
> function that maps the extents. ext4 has a copy of ioctl_fiemap() for
> EXT4_IOC_GET_ES_CACHE and can use the helper instead.

vfs_ helpers tend to wrap the method call, so I think this is a bit
misnamed.  fiemap_helper()?

> +EXPORT_SYMBOL(vfs_fiemap);

And this really should not be a kernel-wide export.  The ext4 use
should never have happend, but new things like that certainly should
not.  EXPORT_SYMBOL_FOR_MODULES(, .. "ext4") please.

