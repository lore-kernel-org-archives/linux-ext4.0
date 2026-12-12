Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034570;
	b=PvzN4xOQlDlE3BxowsrWPejeVgMSqvbz7Rq3y2h0D/+ArKaaqrVW6XTt/KRjQHAdZq8c
	 AfeBf9p7AuhIgs1+HBLTt8p/6ekHYO1RV447n9Sb7qTyRMc6TLDT7vHNhLqetuN+zF4cL
	 liIMVLm42vGvHRwdYxrTRvlJODARQAvzM2awnaz2bGkRnSvyqP/L0Hm6wQCZhIBoC+2V1
	 X8RsXNXFeeMNngJpwc9qwZnkoT5OWUexiw8YO3zEFell7NG4pGL4my3V78UCR+ZfinfFZ
	 8AYOtHGWtsPOWdSvPsE9EwLi8OTd512kz8zpLfH+S0dGTFCaWlPOISo1aX/1AhxJQ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=20FNOTf4NQ4GacJDsmy9/YaznmwtxkwoPPBh6K3Y1lg=;
	b=vS9ttkZOPxhH90FhTWSk86iTn2xzWGmQJJ16zHOS88rJitWwfSEgXF1KlgLhHNOvQYeN
	 6oJPNT80SatyzT+amxuNHjWZEkBXOn6JQMCn8BVPr0Ka7A/aTflQ1vUnZRe9/0KEH7+3P
	 23PFg1GSa31vVNdwriAh1M6hCCPDtOOrlYmb9+m73pL3L1cI4db+6f3HSH9CADG0OeMwx
	 jXJCHEW958xhigkR4ewwk2GWt4U9EOmPLI71AgnQVM/ayJJiUJ0wmln7R4rd2cty9OoB2
	 sfIzShSinNHPDz+T0WTH7GvHslWelKn35xo+eknjNViG9vHCeOtu1vSQ9OJkIhzVSJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYFuJXSe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7858606A31A;
	Sat, 12 Dec 2026 00:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYFuJXSe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014AD1F00936;
	Sat, 12 Dec 2026 00:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034570;
	bh=20FNOTf4NQ4GacJDsmy9/YaznmwtxkwoPPBh6K3Y1lg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iYFuJXSeRn2EExccqlKPf0piMc8/8GhfDhBbu/Rr7UNjKIhYfComO9U+VNJvEybu9
	 Wnqa9eDRiUnT7qf/SGb77yzuLfqGv/lII1B6uRcn7eCFFpOd5pQeQ4VB8odRRaqqq8
	 PRBCbRlmJ2zKTfD3jOkB96wnUVHLUxfty9BZC/YaQSQebA+Spp+t+L9bPkdihMjjXF
	 hVxyJrExXYktDP/AxLZp17Jg9AJMXKzEHu26h4XbDcwOzOEpvlk9h2FJfYTRbqMBvC
	 E8J7Qg6uG9FgY5Ll7X9pPlOcpHxHMfb3gGRU87b75jvtlsUgAsdOyD63XK5abE64Rt
	 ALbJmtWKdbvXg==
Message-ID: <sashiko-outbox-264766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v22 22/26] xfs: add fs-verity ioctls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, "Darrick
 J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261211233232.76047-23-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-23-aalbersh@kernel.org>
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
Date: Sat, 12 Dec 2026 00:16:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfs: i_size TOCTOU race between enable_verity() and
  xfs_fs_commit_blocks()
- [Medium] xfs: TOCTOU race in xfs_get_iomap_read_ops() can deadlock
  iomap_ioend_bioset
--

commit bc8c2e53e36b627a182074939c9d751be4b0b6ea
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: add fs-verity ioctls

This commit wires up FS_IOC_ENABLE_VERITY, FS_IOC_MEASURE_VERITY, and
FS_IOC_READ_VERITY_METADATA in xfs_file_ioctl().

> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index fbec233a76ec9..5cd9e7d6e78cf 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -1629,6 +1629,19 @@ xfs_file_ioctl(
>  	case XFS_IOC_VERIFY_MEDIA:
>  		return xfs_ioc_verify_media(filp, arg);
> =20
> +	case FS_IOC_ENABLE_VERITY:
> +		if (!xfs_has_verity(mp))
> +			return -EOPNOTSUPP;
> +		return fsverity_ioctl_enable(filp, arg);

[Severity: Medium]
Can exposing FS_IOC_ENABLE_VERITY race with pNFS layout commits and persist
a stale desc->data_size on disk?

A pNFS client can hold an active write layout while inode->i_writecount is
zero, so deny_write_access() succeeds.  enable_verity() then snapshots
inode->i_size into desc->data_size and computes the Merkle tree parameters
before locking the inode or calling xfs_fsverity_begin_enable():

CPU0                                  CPU1
enable_verity()
  desc->data_size =3D inode->i_size
  fsverity_init_merkle_tree_params()
                                      nfsd4_layoutcommit()
                                        xfs_fs_commit_blocks()
                                          extend inode->i_size
                                      nfsd4_layoutreturn()
  inode_lock_killable(inode)
  xfs_fsverity_begin_enable()
    break_layout(inode, false)
  build_merkle_tree()                 <-- re-reads new inode->i_size
  xfs_fsverity_end_enable()           <-- persists stale desc->data_size

If the new size still fits in the same Merkle tree geometry, enable_verity()
writes the stale desc->data_size and sets XFS_DIFLAG2_VERITY and S_VERITY.
After eviction or remount, validate_fsverity_descriptor() rejects opening
the file with -EINVAL, making it permanently inaccessible.

If the new size exceeds the computed tree capacity, hash_one_block() hits
WARN_ON_ONCE().

[Severity: Medium]
On block devices with integrity checksums enabled, can concurrent reads
racing with FS_IOC_ENABLE_VERITY deadlock iomap_ioend_bioset?

xfs_fsverity_end_enable() flushes the Merkle tree pages and publishes
S_VERITY under only XFS_IOLOCK_EXCL, without XFS_MMAPLOCK_EXCL.  A
concurrent mmap read fault or readahead(2) under XFS_MMAPLOCK_SHARED can
pick ctx->ops before S_VERITY is set, then see a non-NULL ctx->vi in iomap:

CPU0                                  CPU1
                                      xfs_vm_readahead()
                                        xfs_get_iomap_read_ops()
                                          -> &xfs_iomap_read_ops
xfs_fsverity_end_enable()
  inode_set_flags(..., S_VERITY, ...)
                                      iomap_readahead()
                                        ctx->vi =3D fsverity_get_info()
                                        xfs_ioend_submit_read()
                                          <-- bio from iomap_ioend_bioset
                                              with fsverity verification

On completion, xfs_end_io_read() queues verification on
fsverity_read_workqueue while holding those iomap_ioend_bioset bios.
Reading an evicted Merkle tree page during verification also allocates
from iomap_ioend_bioset, which can block forever in mempool_alloc().

Holding XFS_MMAPLOCK_EXCL around inode_set_flags() in
xfs_fsverity_end_enable(), or sampling fsverity_get_info() once so
ctx->ops and ctx->vi cannot disagree, would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233232.7604=
7-1-aalbersh@kernel.org?part=3D22
