Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325169;
	b=YAMat0CocC6znvM9ZYL+mBq2TiJuxdIzIkjEPtP5oHKq2kGCp2MDyBWgiX11p0v9r9bj
	 P1YoCC5LfU/AEYiJgtD1R/FEcBwt1Q65+bU58Pc14gFWdlWPwW41qaQUiTxTSMLKzNLOy
	 rwKVacVzdZFROCKVVymQe5jmPxJYX2ZbP2NimnIOhlLKNiGKwkNE2Ls0uYT6FIknCwqqM
	 xc5+VtP7zY02zg5a8Dj5x2gVEwwA4YBhTyowVKSzToQtsxpSCbedV+ldaAPPbxEnSjZYh
	 fqYN+IudX9FtAgAwKglNImAhfjLxdatr8OHuOEwH0WFbdPWoP14IqHFgsU5wlpPUfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325169;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tTbEr/WNqrU9PtQ20oOmVhDhLvcRFqAWEycoU1qhk14=;
	b=Wf1jB0eu0q98FfhNlAomilzl/0J2Om2O/Cl6NUi+zKRZ/JaZ26j4E6n1+72RE3gK8Zq6
	 D03G4pJOWS6awtyySz9AALGViF0E9NOHLX9wTWQrh3JzTuZKY4dpTfkBII9sXWJW3/3j6
	 uU/c8dllcc1ig+/Mc/Gx1QaDjC3xw1+Y2dmD4NzgGup7ZWdJfp4CFpyej4dSFBVbKsIU7
	 BMLvwQmonvUyZkZjCiE6Ki9MokRzPCW7hMM3SDL83Rb+DKqVRPxPCKAr9FDoMN1v0/wTa
	 TBNqr2mVx1ZPLVO/7huvb+1nI1AxhJWxByl684uOGhsShgPx47ljJzCqn5Pmhp4TPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mrEt/8Xf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD54606A31D;
	Tue, 15 Dec 2026 08:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrEt/8Xf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5914A1F01564;
	Tue, 15 Dec 2026 08:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325168;
	bh=tTbEr/WNqrU9PtQ20oOmVhDhLvcRFqAWEycoU1qhk14=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mrEt/8XfF3jmvCUCLbLMtAlA8b+1V+EwXjaI22R4fWseoK7MjFD1dMzppZXeTxc68
	 rdqOwGpARqNvJCwrCvO4iKgzJDf+narIHjXxUn8pEp1vWGqXUh97Dx1j7lz4YCMzy7
	 uygDls1thDV60bJWTRzh54G+q8IMBg2PwrJr5h0OV5aBWtvVXnjWPqhLKcHaqB6jWh
	 1x3xT/ilvrRakQVtM2FWH8HUEigFUynAl4E0mncyLbKkyM8tMUfuNy9+Mu9v9eBV5V
	 QuHtoCszjHX3m7gXZOlQ5vrQftgWdjtzMsFFaJwnI3Kr4NoliUmXRLqVWdAm6kWs71
	 obrE0Ran8hSiw==
Date: Tue, 15 Dec 2026 09:59:24 +0100
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 5/9] fs: copy fiemap extents to userspace after
 ->fiemap() returned
Message-ID: <20261215-filmhochschule-echten-brodeln-a73ff4d9f3c0@brauner>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
 <20261214-work-fiemap-kbuf-v1-5-f7b64765130b@kernel.org>
 <20261215080337.GC26944@lst.de>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215080337.GC26944@lst.de>

On Tue, Dec 15, 2026 at 09:03:37AM +0100, Christoph Hellwig wrote:
> On Mon, Dec 14, 2026 at 05:35:46PM +0100, Christian Brauner wrote:
> > FS_IOC_FIEMAP passes the caller's extent array to the filesystem and
> > fiemap_fill_next_extent() copies each extent to userspace from inside
> > ->fiemap(). So the copy runs under whatever the filesystem holds at that
> > point. ext4 holds inode_lock_shared(), xfs holds the iolock, nilfs2
> > holds inode_lock(). And ext4, f2fs, nilfs2 and gfs2 support fiemap on
> > directories so there it is the i_rwsem of the directory. A page fault in
> > the extent array holds that lock for as long as the fault takes. With
> > userfaultfd a fiemap on an ext4 directory blocks every create in that
> > directory and, once a create is waiting, every lookup of an uncached
> > name until the fault is resolved:
> 
> That's not really any different than say a file read?

Yes, which is also a problem.

> > The extent array can also be a mapping of the file that is being mapped.
> > btrfs, ocfs2 and gfs2 all deadlocked that way and all three have their
> > own workaround. btrfs collects the extents in a buffer first, ocfs2
> > drops ip_alloc_sem around the copy and gfs2 disables page faults and
> > retries.
> 
> All of them have the problem of taking the same lock over copying
> to/from user that they also take in the page fault handler.  Which
> is a massive pain in the but and requires horrible workaround in
> I/O path.  We really need to fix that.

Yes.

> > Note that a caller with a large array could rely on most filesystems
> > mapping all extents without dropping i_rwsem so far. Now it is dropped
> > after each page of extents, i.e., after 73 extents with 4k pages, and
> > the file can change in between just like it can change between two
> > calls. Also, if the extent array is bad we only notice after a page of
> > extents has been mapped and not at the first extent.
> 
> That is a fairly low limit.  And at the same time a really large
> allocation.  File systems generally have a count of extents per inode
> that could help with sizing - it would not be correct for range queries,
> but for the common all file query it is very useful.
> 
> For that we'd need to keep the user copy logic inside the method, which
> seems relatively easily doable.a
