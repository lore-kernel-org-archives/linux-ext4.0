Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801600;
	b=jz1eq+beK48DI6g3h0G7Ahm28vOcVXFSKnYLYdEaoKHA3uaJB6WGWE4dIc3dqTftXsyI
	 g6B/VduGYQkUAqeN89StUcaEbzjmILAs+pPW/v8NtU62NOaikvd64YNd24sEXr5oQ3JhV
	 z0fpezeR8nCIJ90nnr7qQkRmTlaew9VvDBQhCdRz1BaNxIfW+Qip/GfUXv06/vGSYTEaE
	 +m1RMFYx0SqLI1Rd3YqUagyZWPZX2APkKujQOr1c4OSA3ufPYdrEU5lWlRgtZ7ekRvbfq
	 UIOUf7qV/OSVzCQPQgEk8iDeNzD+Vy7fYQ7FAHg/2JXclXJGkk6Dpb3FdCBtnG2a1wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801600;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eANRwj9OGFDte31Q8OABdiemNcosZpqINqI38XyJ+6E=;
	b=HEpUadrY1bl7gzy+frZSID0FG1G5Nr6/XifZEtZfmRVGpedUAtsGzRcyU9DnXJFobtHx
	 sWGKsv+7ouZmG0gSyXQNJ6j5InbYo5OKwPa3yCWQ4wkZYem2PPA1HZtncAApsC+kcxolK
	 96/QBHbaOHf2YZcJe1hVYjJEIc6gWEeKOPIqIdkcSFO610b4R+qPw7YnYZFLf0MfPqqh/
	 0EfZlP9G/w1yBekySeq1G8nTWSwdOlx8hNyJj2AmPGwt5MfVBVWrhgelHhKCHfttZrHFm
	 0JQd9NvgqRI3YqkjNYSCBUUYQOfhnp97HlTKNQ3RlFcZMk6354nm11yqNPIqE9/SZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ABAA/LOd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7997A606A31D;
	Wed,  9 Dec 2026 07:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABAA/LOd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7EC1F0092B;
	Wed,  9 Dec 2026 07:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801600;
	bh=eANRwj9OGFDte31Q8OABdiemNcosZpqINqI38XyJ+6E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ABAA/LOdo6ZPJcJBjWTpFC8gIz1H95o75rs4eYe4J1l1zlkT7XFIrC0a96PQVPbE2
	 asgLtsgaozNXVA2eYE83LmiW8IYI71sC/X4/yUSkP+AUieFUTZEF0i5V095loL286S
	 s7AdjgxKmIfFXTXbTNK4oBKf9gZmJh6XbMCJNBAovcDnFXZBeI+xCY4FeopQgZ5etr
	 z8QvMZTNxjB9B3NB3GxTow+Jhj5xZSE9IiEUHtkEKwIcMMjP8TfgTOWC+Hshldzg0n
	 o4vap59ueMhkg01ahDSfmNNCeFH3/8kpOn67PqJOwRRtd/xyD1ue8r2RYdYg2uhYAj
	 X5xcw1cZRYuIA==
Date: Tue, 8 Dec 2026 23:33:18 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev,
	Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 16/23] xfs: add fs-verity support
Message-ID: <20261209073318.GJ2380@sol>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-17-aalbersh@kernel.org>
 <sashiko-outbox-255262@kernel.org>
 <20261208074454.GE29399@lst.de>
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
In-Reply-To: <20261208074454.GE29399@lst.de>

On Tue, Dec 08, 2026 at 08:44:54AM +0100, Christoph Hellwig wrote:
> > [Severity: Medium]
> > Can unlocked buffered writes here race with online BMBT repair and pNFS
> > block layout mapping?
> > 
> > enable_verity() drops inode_lock() across build_merkle_tree(), so
> > xfs_fsverity_write_merkle() creates delalloc extents and dirties folios
> > without holding XFS_IOLOCK_EXCL or XFS_MMAPLOCK_EXCL.  Neither
> > xchk_setup_inode_bmap() nor xfs_fs_map_blocks() checks
> > fsverity_is_building(), so both rely on those locks to keep writers out
> > between flushing/invalidating the page cache and taking XFS_ILOCK_EXCL:
> 
> Err, yes.  The decision to not hold the inode_lock in enable_verity
> does look quite sketchy to me.  Eric, how much of a real life concern
> are things like chown while building the merkle tree?
> 
> For now I feel like trying to fix this in XFS without an agreement
> from the core code is iffy, so I don't think we should block the
> series on it, but we need to keep it on our mind.

The reasoning is documented in the comment:

    /*
     * Build the Merkle tree.  Don't hold the inode lock during this, since
     * on huge files this may take a very long time and we don't want to
     * force unrelated syscalls like chown() to block forever.  We don't
     * need the inode lock here because deny_write_access() already prevents
     * the file from being written to or truncated, and we still serialize
     * ->begin_enable_verity() and ->end_enable_verity() using the inode
     * lock and only allow one process to be here at a time on a given file.
     */

It's been there since the original fsverity commit.  There's also a
message on the mailing list from me in 2019 (no replies) about it:
https://lore.kernel.org/linux-ext4/20190703201440.GB10080@gmail.com/
I don't think there's anything else.

If there are race conditions that were missed, and it looks like there
were (concurrent FS_IOC_SETFLAGS for instance looks to be problematic),
I guess we need to change it.  Let me know if you will send a patch,
otherwise I'll try to put one together.

It will make it quite easy to create a situation where the lock is held
for a long time.  But other syscalls like write(), truncate(), and
fallocate() can do that too.  (And at least it checks
fatal_signal_pending(), so it can be killed.)

- Eric
