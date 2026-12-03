Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307470;
	b=ecERBMTx+RI2lMSHFI684kWh961ASyOJ1FE4Pbsf/R6i+LyusYHtRRRROUTKkGGU/+V/
	 rFVTSef2F4OuXxttZbQ3wKeFnHyLvu6OM+K2xn3dc7vAFi2D5jMDRBcree7nJy4J12xba
	 M1VU6ZLXFGB9I/wuMZgLOtwOA99WhRnKE41jCBtfw5cu7FCF/DX1dXgm67QH8BvGVQI7E
	 IZvKAxKTqmGGUxKjFHbgiM29lWEiXvDk//Dkpu8xBQ7kE0Kv4tdcYiQJ0pTKVws7LpY4U
	 ++A5oBAGtVfG0ew7TTEy0J+izPws7aU/WKAI9l0NdyQA5CuoPBYVa+lyW/LAeFScpcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307470;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=g1JzTWVsOm5xkg5gaemBxk/enGQwy+ndNZKFzXhkVSw=;
	b=3uT3Ih8m0V/ULMfWOFslaTRdWfa0X1JGPWSpXEf/J+MG90DC2MoZ4iTaSQQNzhFMvVus
	 pfOzJVRUtAWC6rYl2MISIpdWyl2VwhYJvrOyZ/KVXvq55H6NAwA5YTsJntjLPCs+82nMH
	 sbVjwWbe6DoKqAJC1H2ti8wX8cBs1G/hQHI5Jtt9MXDfCJVXpHVBnSi2GVNt7KbZx3wX4
	 IdBXiAFZmckXY2VK49KDM2zHbWj6n+RF/lCjU7PW3vUNhtSeuACGrz0eoi8lKVeYDs/BB
	 GLoR54pOte3sAAJ3WQu0F2OHbg2PQvRY6j3O3mAxzwKKg5kp0U0TLbOXEM39ElQO7Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlq2GB71;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0FF606A322;
	Thu,  3 Dec 2026 14:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlq2GB71
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B8F1F00896;
	Thu,  3 Dec 2026 14:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307469;
	bh=g1JzTWVsOm5xkg5gaemBxk/enGQwy+ndNZKFzXhkVSw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mlq2GB71nhjNcxe/A0DTQ48fPAcIFvdxvBmJ2ShLI43iq9cKwl5nrrnhpy8E/2eLz
	 ywbV4pJJ8fDwO8rCE3ZgnHvhI3TercKq4QAkPn5GP9ImzXRR7gmta43OPPTFosdsTk
	 FpEWbNVkZpunGizNvvmvwN6MgP3vzh+0FEYFIqgKLODT+YqpEWmHOBth8245hlmItc
	 M1f+kjCk8aR8kW5gyeB/mj0pBvy0RyL7PIVj89M/fMsYQv5dTPyJOHwS1yoKoBF2Z8
	 CXbeKVdYYviynml5STByEkNQf+qesjIup8pwvj/4SF5ENAZNIatShvBjnp3Q2RUqv8
	 kR+pr1Z7ZyfGw==
Date: Thu, 3 Dec 2026 15:17:44 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>, 
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com, Christian Brauner <brauner@kernel.org>, 
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v20 17/23] xfs: add fs-verity support
Message-ID: <axF5hmP32D5lXD28@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-18-aalbersh@kernel.org>
 <sashiko-outbox-246390@kernel.org>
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
In-Reply-To: <sashiko-outbox-246390@kernel.org>

On 2026-12-02 17:49:12, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Is it safe to call iomap_fsverity_write() here without holding
> XFS_IOLOCK_EXCL?
> 
> enable_verity() drops inode_lock() across build_merkle_tree(), and
> deny_write_access() only blocks FMODE_WRITE opens.  Other XFS paths rely
> on XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL to serialize against buffered writes
> and do not check fsverity_is_building(), including background blockgc
> (xfs_inode_free_cowblocks()), O_RDONLY ioctls (FS_IOC_FSSETXATTR, FICLONE,
> FIDEDUPERANGE), and path-based file_setattr():
> 
> CPU0                                  CPU1
> enable_verity()
>   build_merkle_tree()
>     xfs_fsverity_write_merkle()
>       iomap_fsverity_write()
>         xfs_buffered_write_iomap_begin()
>           /* allocates COW delalloc */
>         iomap_write_begin()
>           xfs_iomap_valid()
>                                       xfs_inode_free_cowblocks()
>                                         xfs_ilock(ip, XFS_IOLOCK_EXCL |
>                                                       XFS_MMAPLOCK_EXCL)
>                                         xfs_reflink_cancel_cow_range()
>                                           /* cancels COW delalloc */
>                                         xfs_iunlock(...)
>         iomap_write_end()
>           /* dirties folio over canceled reservation;
>              writeback maps a hole and drops the Merkle block */
> 
> Acquiring XFS_IOLOCK_EXCL around iomap_fsverity_write() (or checking
> fsverity_is_building() in the racing paths) would prevent concurrent COW
> block freeing, reflink remapping, and fileattr changes from racing with
> Merkle tree writes.

I will add fsverity_is_building() guards for these cases.

-- 
- Andrey
