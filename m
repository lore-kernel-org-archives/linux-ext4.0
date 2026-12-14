Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237152;
	b=jtyT06W3UQroZMLYaWNjpXlcAAXTOZF1U8N5rtgDI0tJAejNQ9Swun1jAAoUegXXy+dB
	 EdFMY0lWHwaXA4Y7PXGUvYYdniPUCBwCMZtKPYsmk+zpsMlsBzKAJBg/THHz6bIXA785l
	 033/VJm+032BBcreaNvKwPvuCwpLDGMNv9Vb7znB9OnJtMvliMGZ1XNmzFnAopgiTlp1K
	 feT6AhJT32GlMNV9KVtZhWPJhw9P4SaZ12X6KqCBfrkXxD7ZlcCV/jgspEXBBugjZx9w7
	 Y7O/yZSC3e7h90DW8p+PVXozJlr+IZuvxyinehy5IX8fahW3feFBCTn5q4MOYfcOfug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237152;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=sXyS9kI71cq1DxaK00E1ji6Ukh2sJB0WxrMBKKLq6Lw=;
	b=u9kTOwQNpdIIzFlnlcVLCfDRWtlTJjrArFCkXJiDX4Jf6Ww9uiP0wFsbLyqi/DldjdDK
	 1jSuh0UE/eE3uWNyu6qJd8SDjcKIaBO1Q9A+oUUiGNSY+wfZk1L/vI8qi7Exkf96SZCG4
	 zHTwVB/E8K2oSFhh6uEqWpBb1rjicTpfEhaQZYAGX9xyuWOdQbklHtZelYvFo2cf5OW0d
	 pN+ZNaByde5gIJ5nzY+J3piu/aNCpztlo+nuNxsipteW3VckNR6ISneVPCx3vG+roEogw
	 728bPyxCuWkWpKoNMOeaxG3x7R4uWerEdYkJwcN3gY0w1NxTDsN+oCsunMf/OoStjSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35557606A327
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 08:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35557606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 366A668CFE; Mon, 14 Dec 2026 09:32:27 +0100 (CET)
Date: Mon, 14 Dec 2026 09:32:26 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	"Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [PATCH v22 22/26] xfs: add fs-verity ioctls
Message-ID: <20261214083226.GC9272@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-23-aalbersh@kernel.org> <sashiko-outbox-264766@kernel.org>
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
In-Reply-To: <sashiko-outbox-264766@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:16:09AM +0000, sashiko-bot@kernel.org wrote:
> > +	case FS_IOC_ENABLE_VERITY:
> > +		if (!xfs_has_verity(mp))
> > +			return -EOPNOTSUPP;
> > +		return fsverity_ioctl_enable(filp, arg);
> 
> [Severity: Medium]
> Can exposing FS_IOC_ENABLE_VERITY race with pNFS layout commits and persist
> a stale desc->data_size on disk?
> 
> A pNFS client can hold an active write layout while inode->i_writecount is
> zero, so deny_write_access() succeeds.  enable_verity() then snapshots
> inode->i_size into desc->data_size and computes the Merkle tree parameters
> before locking the inode or calling xfs_fsverity_begin_enable():

Yes, this probably needs to break layouts.  With the inode locking
in the core fsverity code this would need a method if we actually
want to break them, alternatively we could just refuse the fsverity
enable with an outstanding leases.

