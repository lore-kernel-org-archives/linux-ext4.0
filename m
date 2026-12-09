Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857090;
	b=V6s7m58N1+i6EMerdmAfQYDLWwlTeWcCJHT+esrcoEw9iHpRyR8/TC3NDGzhi3RXWfrU
	 ijknrpvDQ7n61Vvsl2ZnlhJgbjwn6vHR43MxC6pYilYV6hhWRItq27dQaKFvAF1WxE7gw
	 25lKZmYW85poCzBuODfmS+UjFK1Dhd8xIlj91gA+qVKwgq9vhaD0BA7yJcPLivL9U1pgk
	 ibXV8pNsyQixD0ZyZkgF7lY7FQ7xKO2Z6+rDJpJkEcoGuwx8t2Qx/AMLcfMTJq/NlFY50
	 6qQl3lNWHjVEQSlnkomUEbKsP2aTeXT3v/NAgslwLr1758dpjW8C7UkPo/+Y2bXjiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857090;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6UzSl/ECFBdnJP+kwbOjmxJ36zj79p3Boa507p0SM2s=;
	b=IlL9ZVrRqlNnEAZpvDJuqRwswiX+k/zUrsriVxrM1vqS+JywaRn0lG/X+QIHRKqVwuZr
	 c571h2cS7yaRVMSGwgZ6wnsKyT8OudqjRcEnaXfPcSfPGB+PdJOMORYQmI+d/gatCiWTn
	 9H2l5jst+WTSuBKtfO4AY9/vmO1BE/XVrqen6Tzc46pFtcfycFbMn9t9Saw610mN4oT1e
	 TN9c6LqNHXA0npjuyhPjmVM2kWf/X1EbH2lRHvg21AmJElDqQTXWflNtGn2UjFMi0/4S6
	 aaS+sbr+v9T2aCzL7FRNBL8c6ZdYTb/X0NE9wUVXt/nM/mEjpAfO+eT3XKMcyZjfQJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/PzHiAJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA85606A32F;
	Wed,  9 Dec 2026 22:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/PzHiAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 468AC1F00A06;
	Wed,  9 Dec 2026 22:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857090;
	bh=6UzSl/ECFBdnJP+kwbOjmxJ36zj79p3Boa507p0SM2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I/PzHiAJBh1xpq4+xL07mb+OAnYDNE+WcR0hstqlH/LCgsq4GCv+oyYTuttPfnu0L
	 WwlAMjaqMzvyiwnG7Bj9+Q1+Kc5/PK/9KNaFuKyxO2Gyj8zR48tSmoz6gToyjOYcDs
	 48b9nQtrmdeKmLp5Mnm2J8gKZjaIDQcV2fzBdovZrE0jf+LxP9Sle1AOhmfthF9nWn
	 tSbH40PhhOiUfWJuv1aA08hlh+RZl8A5+QJl5A4raOYkoWRK64JM05Ao7GpGEL992V
	 MvWMciWyUoIBRFmm1BkQA+Tjoq3TZVwvpcUaPoYiAHXAvWYdZQXWKL7pChNtvhdgrW
	 Iw/b6NfIHSEeQ==
Date: Wed, 9 Dec 2026 14:58:07 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 16/23] xfs: add fs-verity support
Message-ID: <20261209225807.GB2029@quark>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-17-aalbersh@kernel.org>
 <sashiko-outbox-255262@kernel.org>
 <20261208074454.GE29399@lst.de>
 <20261209073318.GJ2380@sol>
 <axkb2Q1AuonhM0gQ@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axkb2Q1AuonhM0gQ@aalbersh-thinkpadx1carbongen13.rmtcz.csb>

On Wed, Dec 09, 2026 at 10:56:56AM +0100, Andrey Albershteyn wrote:
> On 2026-12-08 23:33:18, Eric Biggers wrote:
> > On Tue, Dec 08, 2026 at 08:44:54AM +0100, Christoph Hellwig wrote:
> > > > [Severity: Medium]
> > > > Can unlocked buffered writes here race with online BMBT repair and pNFS
> > > > block layout mapping?
> > > > 
> > > > enable_verity() drops inode_lock() across build_merkle_tree(), so
> > > > xfs_fsverity_write_merkle() creates delalloc extents and dirties folios
> > > > without holding XFS_IOLOCK_EXCL or XFS_MMAPLOCK_EXCL.  Neither
> > > > xchk_setup_inode_bmap() nor xfs_fs_map_blocks() checks
> > > > fsverity_is_building(), so both rely on those locks to keep writers out
> > > > between flushing/invalidating the page cache and taking XFS_ILOCK_EXCL:
> > > 
> > > Err, yes.  The decision to not hold the inode_lock in enable_verity
> > > does look quite sketchy to me.  Eric, how much of a real life concern
> > > are things like chown while building the merkle tree?
> > > 
> > > For now I feel like trying to fix this in XFS without an agreement
> > > from the core code is iffy, so I don't think we should block the
> > > series on it, but we need to keep it on our mind.
> > 
> > The reasoning is documented in the comment:
> > 
> >     /*
> >      * Build the Merkle tree.  Don't hold the inode lock during this, since
> >      * on huge files this may take a very long time and we don't want to
> >      * force unrelated syscalls like chown() to block forever.  We don't
> >      * need the inode lock here because deny_write_access() already prevents
> >      * the file from being written to or truncated, and we still serialize
> >      * ->begin_enable_verity() and ->end_enable_verity() using the inode
> >      * lock and only allow one process to be here at a time on a given file.
> >      */
> > 
> > It's been there since the original fsverity commit.  There's also a
> > message on the mailing list from me in 2019 (no replies) about it:
> > https://lore.kernel.org/linux-ext4/20190703201440.GB10080@gmail.com/
> > I don't think there's anything else.
> > 
> > If there are race conditions that were missed, and it looks like there
> > were (concurrent FS_IOC_SETFLAGS for instance looks to be problematic),
> > I guess we need to change it.  Let me know if you will send a patch,
> > otherwise I'll try to put one together.
> 
> I will include a patch as part of the series (then sashiko will also
> review this together).
> 
> For XFS, I then can drop check for tree being built in fileattr,
> reflink, scrub, and bmap.

It looks like this is problematic enough for ext4/f2fs/btrfs too that
this should be fixed quite soon.  So I'll just send out a patch now,
targeting 7.4-final.  You can rebase onto it as needed.

(You should also feel free to resend it in your series, if that helps
get Sashiko to review your series.  But I'll likely be applying it on
its own sooner.)

Thanks,

- Eric
