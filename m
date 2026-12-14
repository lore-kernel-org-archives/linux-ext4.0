Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234483;
	b=MFfnn34I/kTHriOCdo33LRyDhhCHWROIF0c6ZN6zt8E1bZ0EVSs5XbKRWqoJm0XuOL/k
	 i8/xkRGv2khQ9LygevpQqWAWnbzDTjBgcZqLMlqa7jtPXdxZMkE+RMf1h3ePg1w+zVed6
	 3yUGSwoFyE3hkYf7w3pwn2sjWHZPpPsdYqgJCatxEagYbZslF219S+UesyF08nvDL3i+M
	 D6jXa8YtQ0ASBU6MzykQFUbnxWJB/0RsoF33X9WCUAIHj+00hvpTFR3mido/P7uLEcWyn
	 kCpQUyE9WrfttRTLNC0g2+Kx2vV+xYNWIZ5ZoEXvP1KnuwVHI0JcwlwFonWnhbU79bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234483;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Aq9bXm+A93OnMNDNzp7nDiCOUho1whz1xy/3ZHaitrY=;
	b=n1FA4OGk1GpAoNMyFhn5Huy2HbPCExYYpOZD+Qa0/SjdS9fMUnagSpsuuyhKLAssniWH
	 LWD0qp1DbNnZZY1FHF0BxXXzQbXhIXAW4rp2RXqjrW9PfUxo6VyNNUKjt+bEzppJc8rAC
	 4GDJqm79ctLP4gsGKjvwPn+xaax3zmSxmRw8jvwnM135iHD8KxKLw9X4qHRtHxn1p2M2B
	 1jGK+5VNt/XP2848+7saMCkpNwfmeuUF3xJjDkzlpXTMldqx9QmmtRCpTVbVlG6jfy4Ba
	 q9/pnqeGXl4DmS/AJDiEjEGj194ypgHByp0DizA5tZYCzFBad+ZEK58jfgTWFrgJHIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D1D606A327
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 07:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D1D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C320668BEB; Mon, 14 Dec 2026 08:47:59 +0100 (CET)
Date: Mon, 14 Dec 2026 08:47:59 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
Message-ID: <20261214074759.GE8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-13-aalbersh@kernel.org> <sashiko-outbox-264764@kernel.org>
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
In-Reply-To: <sashiko-outbox-264764@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:14:51AM +0000, sashiko-bot@kernel.org wrote:
> > + * fs-verity stores the Merkle tree and descriptor in the data fork past EOF,
> > + * so reserve half of the signed 64-bit file offset space for them.
> > + */
> > +#define XFS_FSVERITY_MAX_DI_SIZE	(LLONG_MAX >> 1)
> 
> [Severity: Low]
> Should XFS_FSVERITY_LARGEST_FILE_FSB() be defined in xfs_format.h when it
> depends on MAX_LFS_FILESIZE?
> 
> fs/xfs/libxfs/xfs_format.h is a shared libxfs on-disk format header synced
> with xfsprogs, and nothing else in libxfs uses MAX_LFS_FILESIZE.  Because
> MAX_LFS_FILESIZE is a Linux VFS macro dependent on word size and PAGE_SHIFT,
> it also diverges from XFS_FSVERITY_MAX_DI_SIZE on 32-bit architectures.
> 
> Moving XFS_FSVERITY_LARGEST_FILE_FSB() to a kernel-only header, or defining
> it in terms of on-disk constants such as XFS_FSVERITY_MAX_DI_SIZE, would
> avoid pulling a kernel VFS macro into libxfs.

Yes, I think we want a xfs-controller constant here, and have a
static_assert it fits into the VFS constraints.

