Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508064;
	b=R1kDnVMqQbPW83Ti//EFVUwpflZPUiRtAfQvObTafFNmPpwlwCEtHLAM+hSEc3DveaSG
	 ULTORvHKC7WS8nofx8GU4tBkLfbgzcNF4AaZpQAOz+xeLZQzsbn375FO0NZVd9QM5TXjP
	 +WCILU44xh0m9lOsXkYkmnWyf3bpzH11Hj1ceS+9pQU+1ydedsZewlY0uPRaUQS2geEuv
	 ar7QUTjqF3gheuCqTBYLWzcblPTXlHZHTWWvo2a+twDrguWQBQXyujVhnyCoKjchzGgDO
	 Y7FJQboowsaG84nfH1dOeVWa3K4iG7MD0ruZv73m9fhK7lJwk++nxeeizdwMpFpmsBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508064;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RvjycY8EaJVKXr6NH2bKpoaKz7Y3Hxf5OFast0p224w=;
	b=jre/qv96I0/fWj1JXH/eWsdWOhOZw5oSyn0GXBgkjq1l2uG78Ym0EZRH0mFgaRmGc4Yc
	 /iFV0AMODTd+r5OyrzNOl5D5DKrB748HuIQz+hEllMUNl0Tn7pTqTyf5dxkxJKssfoNjw
	 in17WPkGJi3bbQJMRLuiGgimGByarN+XfZq/v0ipfFW0XaHQ5nO4A8fkoA4CvtVdoGNhj
	 D7q9DwQG8XE8X1y6A/5J8NuLCJVhnVg71OqGaHA/5DchqbSfaM85GHsJMWVUVK/J6GSos
	 7WGHOqjxU5oDNXWWYL6/10GuxussTE75HTopqkMJi3uBWRcWM6JUIpzx8LcT8Dt0DhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XW3FkqRc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14BF606A31D;
	Thu, 17 Dec 2026 11:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XW3FkqRc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E97C1F00936;
	Thu, 17 Dec 2026 11:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508064;
	bh=RvjycY8EaJVKXr6NH2bKpoaKz7Y3Hxf5OFast0p224w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XW3FkqRcAwtW6U7EofopeuFKtfKuNR/UG1dsXDPNj4nYGgj2dgFPw5NTk9oAtQR7D
	 61rVxaJwSeZRM7HhJnirieF5iWDOxuZsr1JQn6gW8CNgpw4wzc/NttpYZ6R8PE7F9w
	 DeNUj7Ns+hqndXA9umw5dXiTVAwto4of0HCqrqyjKVqWVCrUSbyHx+GlgQj6Nn4g9N
	 6OSPQl2uxu2tE+GBo7twSBnncbDaVQR7TtbVNbUGqp1myVBmq5xsXqhPg1dtkaPPrs
	 vTHYLk5ZH6aFGbHBk0MfTXI2ye9Y8Hbb9qhHVRyICctpY/tmvrfMDnMdhHSlSKzL42
	 11vuuVl4E6QJA==
Date: Thu, 17 Dec 2026 12:47:38 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-ext4@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev, 
	dsterba@suse.cz, tytso@mit.edu, Mark Fasheh <mark@fasheh.com>, 
	Joel Becker <jlbec@evilplan.org>, Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: Re: [PATCH v2 08/12] fs: copy fiemap extents to userspace after
 ->fiemap() returned
Message-ID: <ayPL11hqY9hSh9ro@so61>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-8-2ee947d01c84@kernel.org>
 <sashiko-outbox-275064@kernel.org>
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
In-Reply-To: <sashiko-outbox-275064@kernel.org>

On Thu, Dec 17, 2026 at 10:38:26AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can checking inode->i_sb->s_maxbytes here trigger -EFBIG or an infinite loop
> on compressed f2fs inodes?

The VFS doesn't know about f2fs' per-inode limit. This checks the same
limit that fiemap_prep() checks. What you describe is an f2fs bug.

> [Severity: Low]
> Does this over-allocate the extents buffer when userspace requests fewer
> than FIEMAP_BATCH_EXTENTS entries?

It's a single 4k allocation per call. I don't think small requests are
worth a special case.

> [Severity: Medium]
> Does capping fieinfo.fi_extents_max to 73 extents cause ~14x RPC
> amplification on SMB3 mounts?

Yes, that's known and mentioned in the cover letter.

> [Severity: Low]
> Does re-entering btrfs_fiemap() every 73 extents cause repeated PAGE_SIZE
> allocations in extent_fiemap()?

Yes, and it doesn't show up in the numbers. btrfs isn't slower than
before.

> [Severity: Low]
> Can this drop the incompatible flag bitmask when a later batch returns
> -EBADR?

That needs a copy up to a filesystem that can't map xattrs right in the
middle of a FIEMAP_FLAG_XATTR request on a file with more than 73 xattr
extents. The caller still gets -EBADR. I don't think that's worth caring
about.

> [Severity: Medium]
> Should this loop call cond_resched() and check
> fatal_signal_pending(current)?

No, this doesn't add any work. iomap_fiemap() walks all extents the
caller asked for in one go today and doesn't reschedule or check for
signals either. And PREEMPT_NONE and PREEMPT_VOLUNTARY can't even be
selected anymore on architectures with lazy preemption.

-- 
