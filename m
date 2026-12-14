Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247559;
	b=poVXWWJkADgkNm1KyzV/YVCIhJHI5SzMLRF+0ZSuiS0Qh+T2dBZLTBIeQlFF9r9RBrHD
	 kGTMHsdBoxiyswIA0oLi0FDTkV3bhAXIGpOLL4kHR9AAOhR2mIIpKxHHtWQjtLTYzU/9G
	 M82/hXAcZRWn9sFaDFgz1oZJ/XIc8GNNqKMEm3RHpxKC+T6twJtHJUO+F22HPth/DeIPp
	 HMui0xqJnEYIyvmwu9u3x/uxPrluz3eojRK3OfcMKdCqIZUMWv0TWESyDRUBpjY9btTGd
	 xWVwPqnuxuAF9j/YvN5Vi33756zojgh55/yc5rw3Cke4cQ7/BfKUR8grHxDj10P18xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247559;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cECThPxWU7yJBclZdqV2RLQCNH4Mj4jz4U9KSOhe7qg=;
	b=3gdV1zXfdD6Hs7ZWLuaNEzzLaU8N2tROy1I/JSgEMl54JXrYW/SrK1ULd2eS6G6gT2pK
	 SxBzhlxsfyUzI0rRrJuHSa8PfmYPvEtl9hHmIniHoCJF74SAs1prKoH/qIR4tMQv6ie5g
	 /b6iV5Jovcmsjtd8WIylTtQSX/AA6ma1+uXwsGKOS0pndPgoSZm4hWNOPesVS7wHqkICs
	 sX88VdNQgDVgBZBnMo4aRD8zWKc/R7kB8IMod7mop1S/pRKnPBkj5aqtqLMek8EspYNkh
	 SGIivG3eMCRvOlMh9p4a1dadgDzy7e7yti2rooQVSwMIzRlkgZH/Y8oxIedCjj0AKIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRfNqx+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE74606A68E;
	Mon, 14 Dec 2026 11:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRfNqx+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6591F00936;
	Mon, 14 Dec 2026 11:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247559;
	bh=cECThPxWU7yJBclZdqV2RLQCNH4Mj4jz4U9KSOhe7qg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZRfNqx+Yo7q1gKQIHsQF2Ayq2njwAm016JKVczPRRa8kkGTDR1bms1rsMEYZb3/Bz
	 azfovqNPq++SxrBjSBxj1BY7OR7i8S0pZ2g9y5wtAKzy6ZasxucOT19IOOEjpgLG4C
	 2eAk6hGysw9+dCCOaJBGpuF/FNUMtsiNePxzrNTSSNvXZSnfDaUAIhXm881Xmi7mnY
	 kLFqeAhxFymIxJ2W9ZOOaJQag5ytgiZwqfpK9FnR9mJg6OpiCmD320TnJz7og0+bOs
	 mszU4qd7d1GuYQfgb/Ni36s6jYsIQII/iL9e0YkAzdIMP75hFfp08zdAmqG0r5LZvQ
	 cTcwtrJorxjrA==
Date: Mon, 14 Dec 2026 12:25:53 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
Message-ID: <ax_HDrws2kG5qDfv@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-13-aalbersh@kernel.org>
 <sashiko-outbox-264764@kernel.org>
 <20261214074759.GE8589@lst.de>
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
In-Reply-To: <20261214074759.GE8589@lst.de>

On 2026-12-14 08:47:59, Christoph Hellwig wrote:
> On Sat, Dec 12, 2026 at 12:14:51AM +0000, sashiko-bot@kernel.org wrote:
> > > + * fs-verity stores the Merkle tree and descriptor in the data fork past EOF,
> > > + * so reserve half of the signed 64-bit file offset space for them.
> > > + */
> > > +#define XFS_FSVERITY_MAX_DI_SIZE	(LLONG_MAX >> 1)
> > 
> > [Severity: Low]
> > Should XFS_FSVERITY_LARGEST_FILE_FSB() be defined in xfs_format.h when it
> > depends on MAX_LFS_FILESIZE?
> > 
> > fs/xfs/libxfs/xfs_format.h is a shared libxfs on-disk format header synced
> > with xfsprogs, and nothing else in libxfs uses MAX_LFS_FILESIZE.  Because
> > MAX_LFS_FILESIZE is a Linux VFS macro dependent on word size and PAGE_SHIFT,
> > it also diverges from XFS_FSVERITY_MAX_DI_SIZE on 32-bit architectures.
> > 
> > Moving XFS_FSVERITY_LARGEST_FILE_FSB() to a kernel-only header, or defining
> > it in terms of on-disk constants such as XFS_FSVERITY_MAX_DI_SIZE, would
> > avoid pulling a kernel VFS macro into libxfs.
> 
> Yes, I think we want a xfs-controller constant here, and have a
> static_assert it fits into the VFS constraints.
> 

hmm not sure I'm following, why do we want xfs-controlled constant?

The XFS_FSVERITY_LARGEST_FILE_FSB() is runtime check - how big of a
file we can open while having enough page cache space for merkle
tree to fit.

The XFS_FSVERITY_MAX_DI_SIZE is the largest file size XFS supports
on-disk for fsverity. We can have it on-disk, we know that it's not
corrupt, but we can not open it (due to first constant).

The first one is 64-bit/32-bit guard for page cache, what we can fit
in there. This one don't need to be in xfs_format.h, it can be
moved out from libxfs.

-- 
- Andrey
