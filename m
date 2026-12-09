Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810221;
	b=mBWpYRqWShzOuX/QoahxZKjKkWiIyWu8AGEPXQGlAoBVcE0llDgrx1QmcBwNKZexJ0+X
	 f8Jq01saqzT0F/ZvO+pQBZ3kbY5dptffV8lZ5aUoU+MEUDSjn/GXi/cJIqN1Y8AaibIBg
	 96G7HH0aguMel/iQ6hgNi8fbEG+z3lNWmRGPd9okdprQ2DBr9Da2bBEFhzHO1EykMiuqM
	 vNBWEuHCsioKHiBGVdwHuZucvurKqluLUfmC0p+zhLtrqGrDpxLljBOdHfqx68dpW2QHW
	 r7uWhZGDM/hsrHkd7nw9oUUsBNhXqhbO4rglYmkN6nVIfrk6/ER5DbOOGJbnwKLLlmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810221;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=215jNyYgk+VrHHA1jDlBV4ZNe7l8JEpC0gX8IYvi3LI=;
	b=B+CDoF0PwmPxyprFlQ1VXosLL2YONTNd93uIlWKQDiUDgxPlcNX+IEBn6VxlMzUmC4to
	 1P3q7nY5SZQNF+KZS7IgQDsBScp9w5JfcvhlhvCG1GNWWmkwDKALPFkYjYR5Qn8BevhIQ
	 Z1TcfIH8oqKIzG/eZt0FeYq3ATWf1sUNb760Mx4iagZ5vQr8eBR9MErInc60B5LDevPUt
	 BFwi4kx4oqHigDEg2hMGLyfurdlYVvnCGI8xgzlos/DI52TiyzrvzxjkK7ffTeyosasCz
	 Vb/dWGo6gn+rcJqNXI85+qSeLuhfGREjhukvVlgBdOUbMCRj1Bc/QhRrBIFYsKKVa1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiFga0sn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8928606A31D;
	Wed,  9 Dec 2026 09:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiFga0sn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FE2A1F00936;
	Wed,  9 Dec 2026 09:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810221;
	bh=215jNyYgk+VrHHA1jDlBV4ZNe7l8JEpC0gX8IYvi3LI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kiFga0sn1S7MpQQhGFvku4NamueDDjdrMob0JHsgnx8rULi/2LaCUmxIn9UkStRqp
	 uopcQ7wYFXEL+MWdaMvRfrvs3cRmwD5Z+DAfLr3ZyvsQIA3fSd1dG3ie83AZVbA86m
	 668aHXikM537S9/75vplt8IIH6BQrTHzSbgLpKpK3BZurAyUyMYLwHzFy8eeGY1wGW
	 yQB8gUaW2FInOVWp5yAbu0Nodun8ELdgUaCYmSVFGoXzXkpAqYhkL+SMgw1UjKLRqD
	 /8paXgfYbLtite+AKqASvt/xjgBS82+FGhdkysboQL63iRx1LO/kDafN1LQ8O0umZ1
	 sS1PVBQFGGJZg==
Date: Wed, 9 Dec 2026 10:56:56 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Carlos Maiolino <cem@kernel.org>, 
	fsverity <fsverity@lists.linux.dev>, Christian Brauner <brauner@kernel.org>, david@fromorbit.com, 
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 16/23] xfs: add fs-verity support
Message-ID: <axkb2Q1AuonhM0gQ@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-17-aalbersh@kernel.org>
 <sashiko-outbox-255262@kernel.org>
 <20261208074454.GE29399@lst.de>
 <20261209073318.GJ2380@sol>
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
In-Reply-To: <20261209073318.GJ2380@sol>

On 2026-12-08 23:33:18, Eric Biggers wrote:
> On Tue, Dec 08, 2026 at 08:44:54AM +0100, Christoph Hellwig wrote:
> > > [Severity: Medium]
> > > Can unlocked buffered writes here race with online BMBT repair and pNFS
> > > block layout mapping?
> > > 
> > > enable_verity() drops inode_lock() across build_merkle_tree(), so
> > > xfs_fsverity_write_merkle() creates delalloc extents and dirties folios
> > > without holding XFS_IOLOCK_EXCL or XFS_MMAPLOCK_EXCL.  Neither
> > > xchk_setup_inode_bmap() nor xfs_fs_map_blocks() checks
> > > fsverity_is_building(), so both rely on those locks to keep writers out
> > > between flushing/invalidating the page cache and taking XFS_ILOCK_EXCL:
> > 
> > Err, yes.  The decision to not hold the inode_lock in enable_verity
> > does look quite sketchy to me.  Eric, how much of a real life concern
> > are things like chown while building the merkle tree?
> > 
> > For now I feel like trying to fix this in XFS without an agreement
> > from the core code is iffy, so I don't think we should block the
> > series on it, but we need to keep it on our mind.
> 
> The reasoning is documented in the comment:
> 
>     /*
>      * Build the Merkle tree.  Don't hold the inode lock during this, since
>      * on huge files this may take a very long time and we don't want to
>      * force unrelated syscalls like chown() to block forever.  We don't
>      * need the inode lock here because deny_write_access() already prevents
>      * the file from being written to or truncated, and we still serialize
>      * ->begin_enable_verity() and ->end_enable_verity() using the inode
>      * lock and only allow one process to be here at a time on a given file.
>      */
> 
> It's been there since the original fsverity commit.  There's also a
> message on the mailing list from me in 2019 (no replies) about it:
> https://lore.kernel.org/linux-ext4/20190703201440.GB10080@gmail.com/
> I don't think there's anything else.
> 
> If there are race conditions that were missed, and it looks like there
> were (concurrent FS_IOC_SETFLAGS for instance looks to be problematic),
> I guess we need to change it.  Let me know if you will send a patch,
> otherwise I'll try to put one together.

I will include a patch as part of the series (then sashiko will also
review this together).

For XFS, I then can drop check for tree being built in fileattr,
reflink, scrub, and bmap.

> 
> It will make it quite easy to create a situation where the lock is held
> for a long time.  But other syscalls like write(), truncate(), and
> fallocate() can do that too.  (And at least it checks
> fatal_signal_pending(), so it can be killed.)
> 
> - Eric
> 

-- 
- Andrey
