Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236877;
	b=q7Enjgs/GL44Q0bLDWM/FZcqumAaj/8QNm+U20Vjidh9N2D6wUfOfDSzgP+Xw86m9VzH
	 SHiul6rdysJhJGqmXVBYjgs7ilsHhDtugDVCj9vHKnoT6RNKPGP+4FAlfpdQ4WNQEo4ii
	 WIqgIl500KboaH6SFPTrPhfp4n+TneqVkq1MLFjxPlacogK7oBB2HHU82ItZYlgCa/Ffd
	 JYxj6Cs8JDD1MDLxdy86Jm1wZ19wTHkM3aJHdhBAvu5B4a1HVgwQ/EbjpZiOps8zJQyin
	 8hPrgNBtzidSpXN0O6TcIxpVZQs7l3oVGLfBCIsPVEJHrA2BVFctlGie13Dk3WLv9tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236877;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Zs/oJBmYNJ+1+o53A7jyeis06TetFfsRm/2vTXOuJUs=;
	b=A9UfmM7OWGuTdwWqQbPnWq/N1mTZkdNY3Z+tAGpd60ipaIDLejlmr82zFCDfm7pbu2A2
	 GDGjGnA5MN8ZK20PHsrAzTBVia4PQVZgP1gx73UX153Liv+T7ugcRCTe0xXnWHmbm9LXL
	 DsBkIHB4k/UhQDz0QzrEpCpNwr3UBLwrILdPjwY2hmiFCmJYNK98/VLQxlLgjikpR/d37
	 PR6Xrlp20R2L1cnp0t9wy6KWAelNaSeWYAiLB9JbzRGz8vGMfsCiT4ziORYI3Fl/cfBdz
	 l/BpFE3Hszt82WO/o3eCTM/mayusFgIYy8XncJ1sBXIp3o04xAEBaoX2tA2WAkLOwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7040606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 08:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7040606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9288268CFE; Mon, 14 Dec 2026 09:27:53 +0100 (CET)
Date: Mon, 14 Dec 2026 09:27:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v22 17/26] xfs: use read ioend for fsverity data
 verification
Message-ID: <20261214082753.GA9272@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-18-aalbersh@kernel.org> <sashiko-outbox-264767@kernel.org>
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
In-Reply-To: <sashiko-outbox-264767@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:16:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] xfs: xfs_fsverity_exit() destroys bioset without draining
>   read ioends
> - [Medium] xfs: TOCTOU race in xfs_get_iomap_read_ops() bypasses
>   xfs_fsverity_bioset
> - [Low] xfs: use memalloc_nofs_save() instead of GFP_NOFS in
>   xfs_ioend_submit_read()
> - [Low] xfs: redundant fsverity ioend mempool instead of bioset
>   front_pad

The complaints all look kinda valid.  I started at the code and
I think we can do much better, but with invasive changes.  I'll try
to find some time this afternoon to come up with a draft.

