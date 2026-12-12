Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034583;
	b=ZpTnKm7wMqBdACLmKL3044CfGGoZA25bvPupmjLucz3uJ/colaONY3gCURde9uYZwnFV
	 6Jb7GiaJYapb72NsNwrsgfh89HhJMTPTVce0CnTUgOLHnD1YS7m23mUTMRNORhiIawEtA
	 3C0U3dGDnxuwmAASL7zS71OytP1QPlIvz8xFYt4eG0zXlESND5X61PO1043VX/AqUhV5j
	 jIUGyyyv4aXYEmdgJysNwM4jXEAP0QinDUrsD75XG97L6P25E6yl+X1D+RkqfzXilxtJn
	 AJk0aW3I4tBtgzIkVfmGIQ3bYDFB4N9X/6Dnu/mwoFWFstjimHNe1QcrivlaWh3n/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qaw+xO0pOWxfZ0v0ps8KXRRxsACSrjF/wARQdKvylXw=;
	b=ffPLJBOiGCkF1m31oTKQ8fzpu5E2SveQgy0Dkem7xmol6GK6t2Nhs2uwAOU4/VYqBFYb
	 /1dmctiOs4h5VXnWhb6U1FxMZk6rh9YVL6JAzpOrUDr0XkQPtgKFi1YYlayHuy6sn7cNq
	 XX0tQ4V59ORfiVSra76k2YfTOi+Z2MsXqhijTSofCJpPLQmctILUYr3ShOkWHNdmtrVVZ
	 XOAjb0JU/6Xd9SeC2j/yAM0iaUCbXd2ZMndR0FHHqlF3KYvWOdf620j89i7gsfnTmyf+J
	 kfn8BUS0OocX3rxs/C2NNkoxzxe9q1C7/23Jxvl+JAPVWiqp1UdvFPClS0myB1ZEjmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU2cAqQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137C9606A31A;
	Sat, 12 Dec 2026 00:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU2cAqQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CC491F01562;
	Sat, 12 Dec 2026 00:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034582;
	bh=Qaw+xO0pOWxfZ0v0ps8KXRRxsACSrjF/wARQdKvylXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CU2cAqQ2a2uT/6zNOKbSUcXGg/g/RU0DzUt5ax2HF2t0Qmu2+GbgXMUkRX2EFUrUw
	 dZHSaDKWKyTLjFers9xjI2BR6dAxeyI+L/YSQvrF6mwjGah56riSvhLP115g8k49DJ
	 bHo4AOLNDtzAlAYaa5B/cxsoOXkoQLbvtRegkaLxIKR5uTlsiOjMEoNa50O3YYQPuZ
	 JjuC6+lql2o8ePfaCgo9w6usBdcmzgd5Ek8Hs57o3p1bbGvNojd2ATS5rxqdNpdIXr
	 pLRxcFinF6ysdXB2Nh9Yqm5GkPndhx/5B9WvgQt7+Zjm5tS0LQyOaynp6Ccb4lpzMe
	 yCmCzfaDiZQIA==
Message-ID: <sashiko-outbox-264767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v22 17/26] xfs: use read ioend for fsverity data
 verification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261211233232.76047-18-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-18-aalbersh@kernel.org>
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
Date: Sat, 12 Dec 2026 00:16:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] xfs: xfs_fsverity_exit() destroys bioset without draining
  read ioends
- [Medium] xfs: TOCTOU race in xfs_get_iomap_read_ops() bypasses
  xfs_fsverity_bioset
- [Low] xfs: use memalloc_nofs_save() instead of GFP_NOFS in
  xfs_ioend_submit_read()
- [Low] xfs: redundant fsverity ioend mempool instead of bioset
  front_pad
--

commit bfaac14ec520155848111ccc7778182de1aaca9a
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: use read ioend for fsverity data verification

This commit wires fsverity data verification into XFS read ioends, using a
dedicated bio_set and mempool to offload verification to the fsverity
workqueue without deadlocking on metadata reads.

> diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
> index 328fbb8cbad08..d70b73b7eeabd 100644
> --- a/fs/xfs/xfs_aops.c
> +++ b/fs/xfs/xfs_aops.c

[ ... ]

> @@ -598,10 +599,19 @@ static const struct iomap_read_ops xfs_iomap_read_o=
ps =3D {
> =20
>  static inline const struct iomap_read_ops *
>  xfs_get_iomap_read_ops(
> -	const struct address_space	*mapping)
> +	const struct address_space	*mapping,
> +	loff_t				pos)
>  {
>  	struct xfs_inode		*ip =3D XFS_I(mapping->host);
> +	const struct iomap_read_ops	*ops;
> =20
> +	/*
> +	 * fsverity ops must be first to allocate these from fsverity bio_set,
> +	 * they too could have integrity csum
> +	 */
> +	ops =3D xfs_fsverity_read_ops(ip, pos);
> +	if (ops)
> +		return ops;
>  	if (bdev_has_integrity_csum(xfs_inode_buftarg(ip)->bt_bdev))
>  		return &xfs_iomap_read_ops;
>  	return &iomap_bio_read_ops;
> @@ -614,7 +624,7 @@ xfs_vm_read_folio(
>  {
>  	struct iomap_read_folio_ctx	ctx =3D { .cur_folio =3D folio };
> =20
> -	ctx.ops =3D xfs_get_iomap_read_ops(folio->mapping);
> +	ctx.ops =3D xfs_get_iomap_read_ops(folio->mapping, folio_pos(folio));
>  	iomap_read_folio(xfs_read_iomap_next, &ctx, NULL);
>  	return 0;
>  }
> @@ -625,7 +635,7 @@ xfs_vm_readahead(
>  {
>  	struct iomap_read_folio_ctx	ctx =3D { .rac =3D rac };
> =20
> -	ctx.ops =3D xfs_get_iomap_read_ops(rac->mapping),
> +	ctx.ops =3D xfs_get_iomap_read_ops(rac->mapping, readahead_pos(rac));
>  	iomap_readahead(xfs_read_iomap_next, &ctx, NULL);
>  }

[Severity: Medium]
Can a TOCTOU race with FS_IOC_ENABLE_VERITY bypass xfs_fsverity_bioset and
deadlock on iomap_ioend_bioset?

xfs_vm_readahead() and xfs_vm_read_folio() can run without XFS_IOLOCK (for
example from readahead(2) or a read-only mmap fault) while
FS_IOC_ENABLE_VERITY sets S_VERITY.  Because xfs_get_iomap_read_ops()
checks fsverity_active() before iomap_readahead() fetches ctx->vi via
fsverity_get_info(), the two checks can disagree:

CPU0                                CPU1
xfs_vm_readahead()
  xfs_get_iomap_read_ops()
    fsverity_active() =3D=3D false
    -> &xfs_iomap_read_ops
       (iomap_ioend_bioset)
                                    FS_IOC_ENABLE_VERITY
                                      ...
                                      inode_set_flags(..., S_VERITY, ...)
  iomap_readahead()
    ctx->vi =3D fsverity_get_info()
    bio_alloc_bioset(iomap_ioend_bioset)
    xfs_ioend_submit_read()         <-- queues onto fsverity_read_workqueue

On a block device with integrity checksums, bios allocated from the shared
iomap_ioend_bioset are then held across fsverity_verify_bio().  Under
memory pressure, Merkle tree reads issued by fsverity_verify_bio() also
allocate from iomap_ioend_bioset and deadlock waiting for those bios to
complete.  Having xfs_iomap_read_ops use a submit_read callback that passes
NULL for vi would prevent non-fsverity biosets from entering verification.

[ ... ]

> diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
> index c7e30e4ce0ac1..a20bce1d8d3ec 100644
> --- a/fs/xfs/xfs_fsverity.c
> +++ b/fs/xfs/xfs_fsverity.c

[ ... ]

> +int
> +xfs_fsverity_init(void)
> +{
> +	int error;
> +
> +	error =3D bioset_init(&xfs_fsverity_bioset, XFS_FSVERITY_BIOSET_MIN,
> +			offsetof(struct iomap_ioend, io_bio),
> +			BIOSET_NEED_BVECS);
> +	if (error)
> +		return error;
> +	error =3D mempool_init_slab_pool(&xfs_fsverity_ioend_pool,
> +			XFS_FSVERITY_IOEND_POOL_MIN, xfs_fsverity_ioend_cache);
> +	if (error)
> +		bioset_exit(&xfs_fsverity_bioset);
> +	return error;
> +}

[Severity: Low]
Could struct work_struct be embedded in the xfs_fsverity_bioset front_pad
instead of maintaining a separate xfs_fsverity_ioend_cache slab and
128-entry mempool?

xfs_fsverity_bioset is already dedicated to fsverity data reads, and each
ioend stays allocated across fsverity_verify_bio() anyway.  Placing
struct work_struct ahead of struct iomap_ioend in struct xfs_fsverity_ioend
and passing offsetof(struct xfs_fsverity_ioend, ioend.io_bio) as front_pad
preserves iomap_ioend_from_bio() while avoiding the extra slab cache,
mempool reservation, and per-bio mempool_alloc()/mempool_free() on every
read (provided only xfs_fsverity_iomap_read_ops passes vi to
xfs_ioend_submit_read()).

> +
> +void
> +xfs_fsverity_exit(void)
> +{
> +	mempool_exit(&xfs_fsverity_ioend_pool);
> +	bioset_exit(&xfs_fsverity_bioset);
> +}

[Severity: Medium]
Can xfs_fsverity_exit() destroy xfs_fsverity_bioset while in-flight
fsverity read ioends are still completing on fsverity_read_workqueue?

__iomap_read_end_io() calls folio_end_read() to unlock all folios before
calling bio_put(bio).  Once the last folio is unlocked, unmount can finish
inode eviction and drop the module reference while bio_put(bio) and the
return into xfs.ko text are still pending:

kworker (fsverity_read_workqueue)   rmmod xfs (after umount)
xfs_end_fsverity_io_read()
  iomap_finish_ioends()
    __iomap_read_end_io()
      folio_end_read()
                                    evict_inodes() -> put_super()
                                    exit_xfs_fs()
                                      xfs_fsverity_exit()
                                        bioset_exit(&xfs_fsverity_bioset)
      bio_put(bio)                  <-- NULL deref / UAF on bi_pool

bioset_exit() frees and NULLs pool->elements while leaving min_nr non-zero,
so bio_put(bio) -> mempool_free() hits a NULL pointer dereference in
add_element(), or a page fault once free_module() unmaps xfs.ko.  Draining
in-flight fsverity read ioends before unmount or module exit would prevent
this.

[ ... ]

> diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
> index 7f4a4a95afe50..82dd1fcb1e89c 100644
> --- a/fs/xfs/xfs_ioend.c
> +++ b/fs/xfs/xfs_ioend.c

[ ... ]

> +	if (IS_ENABLED(CONFIG_FS_VERITY) && vi &&
> +	    xfs_fsverity_is_file_data(ip, ioend->io_offset)) {
> +		struct xfs_fsverity_ioend *fsv_ioend;
> +
> +		fsv_ioend =3D mempool_alloc(&xfs_fsverity_ioend_pool,
> +				GFP_NOFS);
> +		fsv_ioend->ioend =3D ioend;
> +		INIT_WORK(&fsv_ioend->work, xfs_end_fsverity_io_read);
> +		ioend->io_private =3D fsv_ioend;
> +	}

[Severity: Low]
Should this allocation use memalloc_nofs_save()/memalloc_nofs_restore()
with GFP_KERNEL instead of passing GFP_NOFS directly to mempool_alloc()?

The kernel MM allocation guidelines prefer the scoped API, matching
xfs_read_bounce_and_resubmit() and xfs_end_io() in this file.  (This goes
away if struct work_struct is embedded in xfs_fsverity_bioset instead.)

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233232.7604=
7-1-aalbersh@kernel.org?part=3D17
