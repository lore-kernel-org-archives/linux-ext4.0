Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236942;
	b=41dP4gtFC+JRmX3WC41QxR2oXcwJYQzxE/kS2BG2p0OpWOOA7HVzQIg6zobW9i4b37Nw
	 3Ur0aDxGmniW95Qsh8rdJUyKxLs4/mOPFvqj2qaymo78Ep4f4jgl4wuS+kQBsoaDnV5Aj
	 N6Ca64e5EhJD9pfK/OdqDf1JQkllwgfAzEerbX6Vs4EmlkmaPY2/0Mm+tF8k9lWdU42Ea
	 nacmp7ZM2CUjgr2nQrkPzVNo7Y25tOdsdlNFSx6vP7t3vFDW+jIQTx/1xtiT9exD2jXoA
	 iPsaj4nNoIkVC1QytkyUjdS5RKpa4w9k6x4zgC5RpI2sl6Els6zU6W3rZEJJMdgo9UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236942;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=uOcxLRUhNuww5+c54SMzPJ5/PqiELXGCUwJdWJaKmhw=;
	b=L41xtpKGla4ZR0jtuhJZPvcgFMlFtgb99M0zelBSWOf2lr/pWqhmkayArjcMIuG1Jy+/
	 VdDd/+4AeWoqD1ToeLoyNVsW4l6yuYYrtR4SxucGXT1woF/nUWQmiADkd9Dz/V1lKgZoA
	 cw72k5EqXp1M9RpDQVMWkgXOWSYdpr1lLQm8cuvDpU0kZBDYdDxxLZP7tjdNiY5m9UWzk
	 hcga2HL8UayJtJG71z1XVRzu56R5lVXeVE0MlCiLkBc5xwAbdC5hmKFxCUq8wXL7lcu5B
	 cuovfQp9+nFPV2zREf//9I/XFe2USi2qv0pjI3COWh+nk2tin30d5E3rrj/z3Do8zuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50846606A689
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 08:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50846606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DD4BB68CFE; Mon, 14 Dec 2026 09:28:58 +0100 (CET)
Date: Mon, 14 Dec 2026 09:28:58 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v22 20/26] xfs: add fs-verity support
Message-ID: <20261214082858.GB9272@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-21-aalbersh@kernel.org> <sashiko-outbox-264801@kernel.org>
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
In-Reply-To: <sashiko-outbox-264801@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:23:05AM +0000, sashiko-bot@kernel.org wrote:
> 
> > +	error = xfs_trans_commit(tp);
> > +	if (error)
> > +		ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
> > +	xfs_iunlock(ip, XFS_ILOCK_EXCL);
> > +	if (error)
> > +		goto out;
> > +
> > +	inode_set_flags(inode, S_VERITY, S_VERITY);
> > +	return error;
> 
> [Severity: Medium]
> Can setting S_VERITY without holding XFS_MMAPLOCK_EXCL race with concurrent
> mmap read faults?

Yes, we probably also want the mmaplock.

> 
> On devices with integrity checksums, xfs_vm_read_folio() picks
> &xfs_iomap_read_ops (using iomap_ioend_bioset) while xfs_ioend_submit_read()
> sees vi and queues verification, pinning iomap_ioend_bioset bios across
> Merkle tree reads and risking mempool exhaustion deadlock.
> 
> On non-integrity devices, iomap_bio_submit_read() is used instead of the
> verity read ops, bypassing fsverity_verify_bio() on the newly faulted data.
> Acquiring XFS_MMAPLOCK_EXCL around inode_set_flags() after unlocking
> XFS_ILOCK_EXCL closes the race while preserving lock order.

Which would be really nice to solve this race.  Which we could probably
also do by other means, but this would simplify things a lot.

