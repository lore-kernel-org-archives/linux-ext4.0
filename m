Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034987;
	b=jJTHQ7k+2UUInqMO/Rlph7PbyUkcLOlWahNCfmBGcjAwYGF1aZXWwjx23qVCxPyCMYc5
	 JoZZf2oFbtv2EhcQkeXgSKjxzYxfBr/h9BcLKs4dweZRFcNn1BL9am67lQwyZF+vzzWBa
	 icfwSTOOhnEgrJynlV3IohVnFlIgx7Vqe1ytYlXS+35PIJGkLoub3evKa6zD+D2eO2xCq
	 6ZS+gXy2sa4gR4pnqZnzYRQ+WNJsyF7GiMyhQlAeBKU97Kgtn7Fsux36WmtL5wyx1nVBM
	 rsQRvKJAmWsgNJRBV0MuxWrB48rey6e6skadQNhgj4QxIaUANMjhauxg6qjm/iZf+2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zVX9td46tEuIFcjOW6oyvbT42QSkk7f/TWJ1AyFnu7s=;
	b=kHz+a5OI3DlaQN1K0VVtGk2S/Y9Pu7eLGStfqg0bqLR2GW0DcibxEE5TgyvR8sdVJNTA
	 KrmhfSwDymVHuzBgqIBP+gsd13CLLl3osSabNeRGIL2+HyOzoTdPHJitpqp/S7MFCFZfT
	 AMohZjPzIvi52XuW9hA3NwovxVRaIVIPYMKEa9CaqMuCQ0dZd4B06u0bXHaw3vz4y8Qi5
	 VdZZMKsLZ5j/VrJSYTNT40sZYOWGTCSKfMvGIk1vi81JTH1UA9yzo2g7USotupFYP/PLD
	 v2jHa10CSKbWTp0KJS3UOMs/vlsHSnyn7Cbp6T/Kwb/tLyCjNu7ukXgOj7D1W0wO17Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnFuSMas;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ED0606A31A;
	Sat, 12 Dec 2026 00:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnFuSMas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16A2D1F00936;
	Sat, 12 Dec 2026 00:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034986;
	bh=zVX9td46tEuIFcjOW6oyvbT42QSkk7f/TWJ1AyFnu7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NnFuSMas+sl6LVQ5TPLJ1x4hQhGt6vtMyNPGddxb5GORaIIz1FZzexXfwXnX6fWm1
	 QvSRD8aQzZtMWQSt7tuN3nz21y07Z1kbI+qFihh16BPZ4XvXODu9YDUymrkQN9ycSH
	 YUYMTXuh4GTbF5U+jl0LFTGF6Wr6SGSgRYBIKIFQwGCEDXcLiMTACp4WYlFe0hc0rj
	 RwHM9QYWKAsnQigBhTa2tW51rPbAwK2eRUfDAx3Ukjq+GxG51tkQ+WD1jfe06T+H9D
	 kKTeCZOxNv0C+zIjFPm4uSaBaA3k9NHHZ3djEExg3jUa925S2nrw2P/nsX2jSVOQZQ
	 Udhce+rAgoh+g==
Message-ID: <sashiko-outbox-264801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v22 20/26] xfs: add fs-verity support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261211233232.76047-21-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-21-aalbersh@kernel.org>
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
Date: Sat, 12 Dec 2026 00:23:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: xfs_fsverity_end_enable() sets S_VERITY without
  XFS_MMAPLOCK_EXCL
--

commit b82b99155e3ab3d9c9dec8efe7bbf7d3371077f6
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: add fs-verity support

This commit wires up XFS fs-verity operations to store the Merkle tree
and verity descriptor past EOF in the inode data fork, and blocks
incompatible operations such as pNFS layouts and reflink destinations
on verity files.

> diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
> index a20bce1d8d3ec..5a6779ba00cfa 100644
> --- a/fs/xfs/xfs_fsverity.c
> +++ b/fs/xfs/xfs_fsverity.c

[ ... ]

> +static int
> +xfs_fsverity_end_enable(
> +	struct file		*file,
> +	const void		*desc,
> +	size_t			desc_size,
> +	u64			merkle_tree_size)
> +{

[ ... ]

> +	error =3D xfs_trans_commit(tp);
> +	if (error)
> +		ip->i_diflags2 &=3D ~XFS_DIFLAG2_VERITY;
> +	xfs_iunlock(ip, XFS_ILOCK_EXCL);
> +	if (error)
> +		goto out;
> +
> +	inode_set_flags(inode, S_VERITY, S_VERITY);
> +	return error;

[Severity: Medium]
Can setting S_VERITY without holding XFS_MMAPLOCK_EXCL race with concurrent
mmap read faults?

Read-only mmap faults only hold XFS_MMAPLOCK_SHARED across
xfs_vm_read_folio(), while enable_verity() publishes vi via
fsverity_set_info() before calling xfs_fsverity_end_enable():

CPU0                              CPU1
enable_verity()
  /* holds XFS_IOLOCK_EXCL */
  fsverity_set_info(vi)
  xfs_fsverity_end_enable()
                                  xfs_filemap_fault()
                                    /* holds XFS_MMAPLOCK_SHARED */
                                    xfs_vm_read_folio()
                                      xfs_get_iomap_read_ops()
                                        /* S_VERITY clear */
    inode_set_flags(..., S_VERITY)
                                      iomap_read_folio()
                                        fsverity_get_info()
                                          /* sees S_VERITY, gets vi */
                                        submit_read()  <-- wrong ops/bioset

On devices with integrity checksums, xfs_vm_read_folio() picks
&xfs_iomap_read_ops (using iomap_ioend_bioset) while xfs_ioend_submit_read()
sees vi and queues verification, pinning iomap_ioend_bioset bios across
Merkle tree reads and risking mempool exhaustion deadlock.

On non-integrity devices, iomap_bio_submit_read() is used instead of the
verity read ops, bypassing fsverity_verify_bio() on the newly faulted data.
Acquiring XFS_MMAPLOCK_EXCL around inode_set_flags() after unlocking
XFS_ILOCK_EXCL closes the race while preserving lock order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233232.7604=
7-1-aalbersh@kernel.org?part=3D20
