Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727245;
	b=y8TkNRxHy19BI2J+Wj5fT+UeOWgkAzwcjqMRTe7+xgnxEGZzWNexfiv31szV8EpXmdWF
	 e1+uqnpLsxcfKTcqTatGv965KSnv/brqZ9kIBoYHKKLPpl3Ev7Rp1kUNS/PTKNmi21qDw
	 1EfBUwOv9q8grng4f60UBXXUQZxPSFnqJX5cdApBD4lBiTpVzDUqmPS8jE3I7P1QRhhDq
	 rcb+7VdykrJKfXtJYNrI7qZmPCIUQ5u7yMEtvWTLWy2bql6BcTAmjS7hKCwL9NOSOU2YU
	 D0ZCraeEYZskJTI8vV20Cc3O2kwE4ddTwvpD2JNdqHiT18nkz3Hroby0SzW1tJo+p6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727245;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OJ6482PG9gXUlitY2fNUrw+8T5JBXVqvXpuDCdtpQGM=;
	b=RZjRWWs9leF2u6FO+qHuTZL3ASDcFWtISRVLKPGYC/jx8OWs+Ns3QxVUgS9DtQrn5GJC
	 ezeP+AxXiztTr0rqwSx2G39C6TlnsKQhHmD0hMHDFfNq707NRG2RwH6lyx1f9Sl2rqAjq
	 RLEJk7Kci2AuQPErOOqo95zaQQJGp62EWabQ86okAYidwJ5PBz9F+1RLKxZSYC9RQnVdc
	 y7DfDW8B/3zTsy9LhxD1B9m+q520CsfBz8P2wVjr/tu8E0mulrZuu7HVYLxR+GehsoSs0
	 HML8m+4pLBwIZi8Da6Key7yMJ7Km2MxxBnKMv0MjIboMRXuSay1IHEctdJ9LQZ44DiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fygL3msr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE65606A31D;
	Tue,  8 Dec 2026 10:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fygL3msr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53DF81F0092B;
	Tue,  8 Dec 2026 10:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727244;
	bh=OJ6482PG9gXUlitY2fNUrw+8T5JBXVqvXpuDCdtpQGM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fygL3msrpPz7Yj6emTrxHLl+1mNbdhVs13Uxb8tv9ydr56ckZ8c25vKbzONU0z4Qe
	 ytAhDpE1y6DbQcazHrVkcTkn/7lhR0Hke7HKqtIVTYweZ2/T/yh46Z4XxAQE9/I7Z/
	 LzImXIqYt21lPgWmuxU2hWOR9uIBOshByIyQUtiEbro72jqimjfoTeRSX70uv8HId4
	 1rk7DxjPKCkaFaxzJzPDQdmWcdodpb4UxcRYTOEhbVwV1j0iH7CZ4nqvLvHj6j5fxA
	 3hskfVrrhlyS6clp8pKuXcj9GRZ+hy4DJnIVYWoEy92vZlXpxizLKoigNpfcExkBzZ
	 INcA+hEh65yiA==
Date: Tue, 8 Dec 2026 11:53:59 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Carlos Maiolino <cem@kernel.org>, 
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com, Christian Brauner <brauner@kernel.org>, 
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 12/23] xfs: handle fsverity I/O in
 write/read path
Message-ID: <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-13-aalbersh@kernel.org>
 <sashiko-outbox-255084@kernel.org>
 <20261208073514.GB29399@lst.de>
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
In-Reply-To: <20261208073514.GB29399@lst.de>

On 2026-12-08 08:35:14, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 08:57:50PM +0000, sashiko-bot@kernel.org wrote:
> > [Severity: Low]
> > Should xfs_fsverity_metadata_offset() live in kernel-only fs/xfs/ rather than
> > shared fs/xfs/libxfs/?
> > 
> > Files under fs/xfs/libxfs/ are synced with userspace xfsprogs, where
> > <linux/fsverity.h> and VFS i_size_read(VFS_IC(ip)) are kernel-only and
> > headers do not include xfs_platform.h.  No libxfs code calls this helper, and
> > xfs_verity.h does not use anything from <linux/fsverity.h> itself (leaving
> > fs/xfs/xfs_iomap.c relying on it transitively).
> 
> I guess you already did an attempted userspace port?  The above does
> sounds sensible to me, as <linux/*.h> includes are a major pain for
> libxfs resync, though.

yeah make sense

*i moved it to xfs_verity.c/h because something in libxfs was using
it (xfs_bmap maybe?). But now this user is gone so this can move back

> 
> > [Severity: Medium]
> > Now that xfs_bmbt_to_iomap() sets IOMAP_F_FSVERITY, can
> > iomap_read_folio_iter() mark uninitialized page-cache folios uptodate on a
> > hole when ctx->vi is NULL?
> > 
> > fs/iomap/buffered-io.c:iomap_read_folio_iter() {
> >     ...
> > 		if ((iomap->flags & IOMAP_F_FSVERITY) &&
> > 		    iomap->type == IOMAP_HOLE) {
> > 			if (ctx->vi)
> > 				fsverity_fill_zerohash(folio, poff, plen,
> > 						       ctx->vi);
> > 			iomap_set_range_uptodate(folio, poff, plen);
> >     ...
> > }
> > 
> > When opening a cold S_VERITY inode, fsverity_file_open() ->
> > xfs_fsverity_get_descriptor() reads the descriptor via
> > fsverity_pagecache_read() while fsverity_active(inode) is true and ctx->vi is
> > still NULL.  On a crafted XFS image whose descriptor range spans hole blocks
> > overlapping the Merkle tree offset, those unzeroed folios are cached as
> > uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
> > fsverity_read_merkle_tree().
> > 
> > Adding an else branch calling folio_zero_range(folio, poff, plen) when
> > ctx->vi is NULL avoids caching uninitialized memory.
> 
> This does sound reasonable.

I don't think it's real. Sashiko is correct that we can mark these
pages as uptodate, but I don't think ioctl() would be able to expose
these to userspace as we need a valid fsverity descriptor to
complete that ioctl(). Which we would fail to get when opening the
file for ioctl().

> 
> > [Severity: Medium]
> > Does keeping i_size unchanged for IOMAP_F_FSVERITY writes cause
> > xfs_ioend_is_append() to misfire on every fs-verity metadata ioend?
> > 
> > Because fs-verity metadata lives at offsets at or above
> > round_up(i_size, XFS_FSVERITY_START_ALIGN) and i_disk_size stays at i_size,
> > xfs_ioend_is_append() always evaluates to true for metadata ioends during
> > FS_IOC_ENABLE_VERITY.  In xfs_end_ioend_write(), every completed metadata
> > ioend then calls xfs_setfilesize(), allocating a tr_fsyncts transaction and
> > taking XFS_ILOCK_EXCL only to see xfs_new_eof() return 0 and cancel the
> > transaction; xfs_ioend_needs_wq_completion() also needlessly routes
> > non-unwritten metadata ioends to mp->m_unwritten_workqueue.
> > 
> > Clamping the ioend end offset to i_size_read(ioend->io_inode) or excluding
> > fs-verity metadata offsets in xfs_ioend_is_append() would avoid this extra
> > transaction and lock churn.
> 
> The latter does sounds reasonable to me.
> 

yeah, make sense

-- 
- Andrey
