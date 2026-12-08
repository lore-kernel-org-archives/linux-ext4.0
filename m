Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715990;
	b=CUxa9UgEZx4DIJ/0beiBC0Lku2Wx1aQrbZ64uwVII9wRT+2J0kmQHXIZHVDn+xBxi04/
	 ADxF/cxptXxfxjwduadDs8wP9OKlbUbXOa0vyFqWzdfYDzQbU07EO9JQK2DIuH2LGXude
	 jeXJVvRNXiO7iqqWewUINunWYQ5Bdvy3KyoElmQHz7Kw5FAS9gWgsnhTtvIQS7XmRURRq
	 SATkJv3slJQ7vdFXnNGKrSYpvjbL+oppUI/iiESXL3zcJ6+GL5FD6U+IWUpUYUKoSid5z
	 WX5lURgXnMN92LlO7GaGPHuR42GhwNEWCp3TYMbiyS0BM7SY3lBcrKY1hWZlAePbUHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715990;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VFnAMEc1YIKRKZ7fxo3zZn/pnEvHB1I5all4+4OTh0o=;
	b=eeuG5TXu3p8bgxXACw/2VCbkyDIYSoWuwfS72VSV3JCPjZbtxdyxarpv8HthKKbZme7Z
	 ECuBoRNiZv7gB/7xOgqdwcypWyACo+J4P9jS1uXmVpBb3RbPzFBOGm3/03qNwDvmPsV0M
	 ++8W2QlnxyQ3wo8u/be4pgLLwEuzuyOOijmRR8e17oJizj1T4tsnMs5msu8dBoSyMUSdU
	 wAl1YVplJ85kLqFWux30nU8bL+PVAb9RpZ6dcIWJDvHGfzkPek4GR/ebkxfl4kHw/8L+d
	 VsFWaPxRRCroHHSFXMWmzZA5S6/GjoNW0JnN82b5oDYbJK8Gjtml3Mb9Io32dXSo9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A24606A32D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A24606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3324468CFE; Tue,  8 Dec 2026 08:46:26 +0100 (CET)
Date: Tue, 8 Dec 2026 08:46:25 +0100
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
Subject: Re: [PATCH v21 19/23] xfs: add fs-verity ioctls
Message-ID: <20261208074625.GG29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-20-aalbersh@kernel.org> <sashiko-outbox-255360@kernel.org>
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
In-Reply-To: <sashiko-outbox-255360@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 11:10:32PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can pNFS block layouts race with FS_IOC_ENABLE_VERITY or bypass fs-verity on
> XFS?
> 
> xfs_fs_map_blocks() rejects realtime and reflink inodes with -ENXIO, but does
> not check fsverity_is_building(inode), IS_VERITY(inode), or
> XFS_DIFLAG2_VERITY.  During enable_verity(), inode_lock() is dropped after
> setting I_VERITY_BUILDING, and xfs_fsverity_write_merkle() performs buffered
> writes and delalloc reservations past EOF without XFS_IOLOCK or XFS_MMAPLOCK:

Yes, we should probably add the fsverity building check to
xfs_fs_map_blocks.

