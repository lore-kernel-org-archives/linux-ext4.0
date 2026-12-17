Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503285;
	b=o15e6WFa/yAGK13E9BI8NfolQAM2OsPrwJmHMa6am0XEZTq2bqzC8AQCiL2VEF6+YRNQ
	 BL8bdms9QOTZUg2Ckug/TLhHBzP1dQqdrLLF2xvpGkuWWytLOkz/THCALnk64epKOk4IY
	 Gx0W3fs60Pfph502E1EOBT426vtjFkGA0U5MMRBLzRbNSxDYMw0CuwfskiHRO2I6t/f0R
	 2KSs0G8IDjs6Z2ofzr8K2bazgEA8fBtLg+BIGolBEtk9RJ4ABAE3TepOh6b40YZetHpIy
	 OTG24UVsHNS+lwghYmbFI/1Im3HrC6Y4cGPxT2ZqBy3jIdPpmvHLiZT4GiRuVTVbTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4rK03HA0vy9id8qmsPEK9wDykYmxUwY4Nu3nGNA8XAM=;
	b=E0oFpxHrvWRJp/BJhSIQtAjPxuyt2hPraMQON94wBNVKRxqmrWVEk087DSgrjUCq686l
	 rUaUBOsl9d5DtABDHwWjGczV0vB9lYuU1k2QbJqPisJzd2MtQJdUiEmW/PHURLghjMU35
	 Jqhy7gL9qkAx7gq5hVYED0rcOJCPndzYHFeJCwm8Co+Zj3/F/+CBmWZRqegP2ftbCUooS
	 e+oIvSPIltCmQmP/AG/fEpWXV9IbOvn+uKc5kdwGLA6l2XSOp+6h7fgKGCllhHcGJxeOC
	 YWiq7IbO0x7bmtijXAnVhvS9bS14XPtW3G7j/AzmDLr082z+DSbIjUaZqQ+3uWFmPug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/Q0BMJE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300A7606A31D;
	Thu, 17 Dec 2026 10:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/Q0BMJE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 294F01F00936;
	Thu, 17 Dec 2026 10:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503284;
	bh=4rK03HA0vy9id8qmsPEK9wDykYmxUwY4Nu3nGNA8XAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h/Q0BMJEj7pgDIs258+Iupy432u0o1bPU07hufAWRzkP6YJgYHhWuUjOyx4pJqhqY
	 DR278HVR7G4vnA1vHpzz+2Rb+VXeiDZ1S+QBGPcAIjSwShmpd1F8d07ZyTy1MIFkeq
	 H4vzR+mRcA4txBKZEIIrzrgSnUhNf+kY5bldHD2tfirvBqIi7a+RuLMZLiag1n/sv2
	 GnSG20yOfVqtcMkMFo6t9K2U5IGPhbwJOBROd6vZuxdv/x8/l1p27a/GAx9tmTYBWt
	 WgscUqz1ZIL8BVzEN1UESEHtEbEuvo4bOGdb5l7wM/mGpjkeuwqKLgG2MLaiOpA7OQ
	 U0Jxzd8RfCr/Q==
Message-ID: <sashiko-outbox-275057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/12] f2fs: fix fiemap starting inside a compressed
 cluster
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Christoph
 Hellwig" <hch@lst.de>
Cc: "Chris Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, linux-ext4@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev, dsterba@suse.cz, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261217-work-fiemap-kbuf-v2-3-2ee947d01c84@kernel.org>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-3-2ee947d01c84@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:28:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] f2fs: RO extent cache defeats compressed fiemap fix in
  f2fs_fiemap()
- [Medium] f2fs: TOCTOU race between f2fs_is_compressed_cluster() and
  f2fs_map_blocks()
- [Low] f2fs: commit message contradicts diff for fragmented compressed
  clusters
--

commit d575029d7c41c9f331d89af840a2f093c54ff93e
Author: Christian Brauner <brauner@kernel.org>

f2fs: fix fiemap starting inside a compressed cluster

This commit rounds start_blk down to the start of the compressed cluster
when f2fs_fiemap() starts at an unaligned block inside a compressed
cluster, and skips extents from that cluster that end at or before start.

> Fix this by starting at the first block of the cluster and skipping the
> extents of that cluster that end before the range. So a request that
> starts inside a compressed cluster gets the extents of the whole
> cluster.

[Severity: Low]
Does the second sentence accurately describe fragmented compressed
clusters?

When a compressed cluster's physical blocks are not contiguous,
f2fs_fiemap() emits multiple FIEMAP_EXTENT_ENCODED extents, and the new
"logical + size <=3D start" check skips any earlier extent that ends at or
before start.  Only the overlapping and later extents of the cluster are
returned, not the extents of the whole cluster.

> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index 7c5aa95b7da85..b901dcbd59c7a 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -2321,6 +2321,17 @@ int f2fs_fiemap(struct inode *inode, struct fiemap=
_extent_info *fieinfo,
> =20
>  	start_blk =3D F2FS_BYTES_TO_BLK(sbi, start);
>  	last_blk =3D F2FS_BYTES_TO_BLK(sbi, start + len - 1);
> +
> +	/* A compressed cluster can only be mapped from its first block. */
> +	if (f2fs_compressed_file(inode) &&
> +	    !IS_ALIGNED(start_blk, cluster_size)) {
> +		ret =3D f2fs_is_compressed_cluster(inode, start_blk);
> +		if (ret < 0)
> +			goto out;
> +		if (ret)
> +			start_blk =3D round_down(start_blk, cluster_size);
> +	}
> +
>  	blk_len =3D last_blk - start_blk + 1;
>  	max_len =3D F2FS_BYTES_TO_BLK(sbi, maxbytes) - start_blk;

[Severity: Medium]
Can f2fs_is_compressed_cluster() defeat this fix on read-only compressed
images with READ_EXTENT_CACHE enabled?

On an F2FS_FEATURE_RO image with default READ_EXTENT_CACHE,
f2fs_is_compressed_cluster() -> f2fs_get_dnode_of_data() caches a
contiguous compressed cluster in the EX_READ tree using the first
compressed block's physical address instead of COMPRESS_ADDR.

The subsequent f2fs_map_blocks(..., F2FS_GET_BLOCK_FIEMAP) call then hits
f2fs_map_blocks_cached(), which returns ei.blk with F2FS_MAP_MAPPED and
ignores ei.c_len.  Because map.m_pblk is never COMPRESS_ADDR,
f2fs_fiemap() still reports the compressed cluster without
FIEMAP_EXTENT_ENCODED, even on a cold cache.

[Severity: Medium]
Can concurrent writeback race between f2fs_is_compressed_cluster() and
f2fs_map_blocks()?

f2fs_fiemap() holds only inode_lock_shared(inode), which does not block
writeback, and f2fs_is_compressed_cluster() releases the dnode lock before
returning:

CPU0                                CPU1
f2fs_fiemap()
  inode_lock_shared(inode)
  f2fs_is_compressed_cluster()
    f2fs_get_dnode_of_data() -> 0
    f2fs_put_dnode()
                                    f2fs_write_compressed_pages()
                                      ...
                                      f2fs_update_data_blkaddr(
                                          &dn, COMPRESS_ADDR)
  f2fs_map_blocks(start_blk)  <-- maps inside compressed cluster

Because start_blk was not rounded down, f2fs_map_blocks() maps inside the
newly compressed cluster with compr_cluster false, reporting compressed
blocks without FIEMAP_EXTENT_ENCODED and trailing NEW_ADDR slots as
FIEMAP_EXTENT_UNWRITTEN at physical address 0.  In the reverse direction,
f2fs_write_raw_pages() can decompress the cluster after start_blk is
rounded down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-work-fiema=
p-kbuf-v2-0-2ee947d01c84@kernel.org?part=3D3
