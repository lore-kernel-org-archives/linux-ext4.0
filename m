Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678498;
	b=i88q4R5LZ7rxTVxmY2DHbPX4geI6FN/+i/NUF0qNEIkbuPVWbvPhZPmR97g8nQU1pBR+
	 xWfrPIRBLAr9mxiLL77gciViaI2Qmg+ny5q/ZD6YKJPuCgjT7PiIgF5wsttoLIjsNH+eH
	 XhzFZ3tLtbCXfGRsfACurj5Hn7q4uUrNGebstMCwKsrrYtnJx/cX8Fizt4D5D224XJqal
	 0TaYK5UTL8IqPcD4g7y6eBlsuOgh+5T6fGrsRFEn/OqZrAPdBJ1v9NA4nb37vCfpkXfjV
	 i5tU4EX3z13tWcXsnGT0rgjoSUQrTS5GIA4IsPvQ9QMKqfTnZ1PB1KiIVyJ8vPfosCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FNDUklxkiF4TZ4DQEcoBAbbiYrmW0bC55if6h9YIx4g=;
	b=mg5yJ8N6UhtahFmOZwF+V7nWBAbzQfoljcH9vpI2IMlxFZjXmSXmqEHUp+Gv3wAdRp5W
	 3K3Jn/NdnTsvCRRJHFFLsVcbtxBJ0CKeXP3WU4Dq85Q/5mlIcETZyOCxR8sO0qIHCCyta
	 DwkDO4PLnji0cybJAjFFlMxHE3d7uMPNkVCREKGK0NvGG9MTYs3Z8ersbgUkLE7M5l1qx
	 5q008avPiozwSlNG6Jf57efewvi9vwmEg58fS0Cfpvzbz+Bx4dOWmrNiwGAt2Qph3O4FF
	 nStjRge7OWilZCn5TdSGfvFcMshRb0Cq0emxW0dlT4XVrPbOwKoJNPYLDOBRVkIo4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GDK/EVfh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AD1606A31C;
	Mon,  7 Dec 2026 21:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDK/EVfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79FD41F00936;
	Mon,  7 Dec 2026 21:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678497;
	bh=FNDUklxkiF4TZ4DQEcoBAbbiYrmW0bC55if6h9YIx4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GDK/EVfhusuPWobdO/HhXJLc7LjIbEYahh4kAenZmQnjFbckT4PP9c6T6LwB7j9Uh
	 xz4siOEKWrpmHciLOJH3PqlmB/vRLF8Iewz/TDSsJN5D/mwxhZBwEZlQ8KL8I6ruC3
	 +3zl1oydHRyvAhApvoApEFiC3ce+Y3BOKYr+SDUl/xdIT/Tns+DSwsPSQgcmXBY1q1
	 TOcAu1PSRoLMmAfjPGmDu9N+GSXxWsfXUNRPGMyvHUOrdzX2ih//9WUw2bMz0qJGnU
	 H6rdZFaKso3P0yE2jDAoiVQF9v/GzGI4yV8Hk6ueYR75zSqgCIZCvgnhcid5gwYODC
	 MHr7NYdSvBDrw==
Message-ID: <sashiko-outbox-255149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 13/23] xfs: use read ioend for fsverity data
 verification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-14-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-14-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:21:37 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] xfs: fs_bio_integrity_pool deadlock across
  fsverity_verify_bio()
- [High] xfs: iomap_ioend_bioset deadlock on integrity-enabled fsverity
  reads
- [High] xfs: xfs_diflags_to_iflags() transiently clears S_VERITY on
  live inodes
- [Medium] xfs: unconditional BIO_COMPLETE_IN_TASK causes double
  workqueue hop
- [Medium] xfs: exit_xfs_fs() module unload race with
  xfs_end_fsverity_io_read()
--

commit f29aeed88289304649de3e5e5d5e791206345342
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: use read ioend for fsverity data verification

This commit routes buffered reads of fs-verity file data through XFS read
ioends and offloads fsverity_verify_bio() to the fs-verity verification
workqueue using a dedicated mempool.

[ ... ]

> diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
> index 328fbb8cbad08..9a7b14c751e0a 100644
> --- a/fs/xfs/xfs_aops.c
> +++ b/fs/xfs/xfs_aops.c

[ ... ]

> @@ -598,11 +599,13 @@ static const struct iomap_read_ops xfs_iomap_read_o=
ps =3D {
> =20
>  static inline const struct iomap_read_ops *
>  xfs_get_iomap_read_ops(
> -	const struct address_space	*mapping)
> +	const struct address_space	*mapping,
> +	loff_t				pos)
>  {
>  	struct xfs_inode		*ip =3D XFS_I(mapping->host);
> =20
> -	if (bdev_has_integrity_csum(xfs_inode_buftarg(ip)->bt_bdev))
> +	if (bdev_has_integrity_csum(xfs_inode_buftarg(ip)->bt_bdev) ||
> +	    xfs_fsverity_is_file_data(ip, pos))
>  		return &xfs_iomap_read_ops;
>  	return &iomap_bio_read_ops;
>  }

[Severity: High]
Can sharing iomap_ioend_bioset between file data reads and
integrity-protected Merkle tree reads deadlock under memory pressure?

On a block device with bdev_has_integrity_csum(), xfs_get_iomap_read_ops()
selects xfs_iomap_read_ops (backed by iomap_ioend_bioset, 32 reserved
entries on 4 KiB pages) for both file data reads and Merkle tree metadata
reads.  Completed data bios stay allocated from iomap_ioend_bioset while
queued on fsverity_read_workqueue and throughout fsverity_verify_bio(), and
are only freed afterward in iomap_finish_ioends().

fsverity_read_workqueue (holding 32 data bios from iomap_ioend_bioset)
  xfs_end_fsverity_io_read()
    fsverity_verify_bio()
      ...
        iomap_read_alloc_bio()
          bio_alloc_bioset(..., &iomap_ioend_bioset)  <-- blocks forever
    iomap_finish_ioends()  (never reached to free data bio)

If 32 or more data bios are queued or active under memory pressure and need
uncached Merkle tree pages, every worker blocks waiting for bios that cannot
be freed until verification finishes, stalling fs-verity reads and other
iomap_ioend_bioset users indefinitely.  Using a separate bio_set for one of
the two levels (similar to iomap_ioend_split_bioset in iomap_bounce_read())
would break the recursive mempool dependency.

[Severity: High]
Can xfs_fsverity_is_file_data() miss S_VERITY when racing with
xfs_diflags_to_iflags() on a live inode?

Commit "xfs: introduce fsverity on-disk changes" added S_VERITY to the clear
mask in xfs_diflags_to_iflags(), which updates inode->i_flags with two
non-atomic stores:

fs/xfs/xfs_iops.c:xfs_diflags_to_iflags() {
    ...
	inode->i_flags &=3D
		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
	inode->i_flags |=3D flags;
}

Toggling another flag such as FS_NOATIME_FL via FS_IOC_SETFLAGS or
FS_IOC_FSSETXATTR calls xfs_diflags_to_iflags() on a live verity inode,
briefly leaving S_VERITY clear while concurrent lockless readers check
fsverity_active():

CPU0 (FS_IOC_SETFLAGS)             CPU1 (readahead)
xfs_ioctl_setattr_xflags()
  xfs_diflags_to_iflags()
    inode->i_flags &=3D ~(... | S_VERITY)
                                   xfs_vm_readahead()
                                     xfs_get_iomap_read_ops()
                                       fsverity_active()  <-- sees 0
    inode->i_flags |=3D flags

Observing S_VERITY cleared in xfs_vm_readahead() selects iomap_bio_read_ops
with ctx->vi =3D=3D NULL and populates the page cache with unverified data;=
 a
concurrent open(O_RDWR) can also bypass fsverity_file_open().  Keeping
S_VERITY out of the clear mask (like S_DAX) or updating inode->i_flags
atomically with inode_set_flags() would close this race.

[ ... ]

> diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
> index 7f4a4a95afe50..07dc79f3294c6 100644
> --- a/fs/xfs/xfs_ioend.c
> +++ b/fs/xfs/xfs_ioend.c

[ ... ]

> @@ -117,6 +136,21 @@ xfs_end_io_read(
>  		}
>  	}
> =20
> +	/*
> +	 * fsverity verification can issue metadata reads. With block device
> +	 * integrity those reads end up here on the same workqueue. Offload
> +	 * verification to the fsverity workqueue to not block those metadata
> +	 * reads.
> +	 */
> +	if (IS_ENABLED(CONFIG_FS_VERITY) && fsv_ioend) {
> +		ioend->io_private =3D NULL;
> +		if (!error) {
> +			fsverity_enqueue_verify_work(&fsv_ioend->work);
> +			return;
> +		}
> +		mempool_free(fsv_ioend, &xfs_fsverity_ioend_pool);
> +	}
> +
>  	iomap_finish_ioends(ioend, error);
>  }

[Severity: High]
Does enqueueing fsv_ioend->work without calling fs_bio_integrity_free(bio)
deadlock on fs_bio_integrity_pool and integrity_buf_pool?

By the time xfs_end_io_read() reaches fsverity_enqueue_verify_work(),
iomap_ioend_integrity_verify() has finished using bio->bi_integrity, yet the
integrity payload stays attached until iomap_finish_ioends() runs after
fsverity_verify_bio().  On an integrity-enabled block device, reading an
uncached Merkle tree page inside fsverity_verify_bio() calls
xfs_ioend_submit_read() -> fs_bio_integrity_alloc(), which allocates from
the same fs_bio_integrity_pool and integrity_buf_pool (each with a reserve
of BIO_POOL_SIZE =3D 2).

Under memory pressure, two or more completed data bios queued or active on
fsverity_read_workqueue pin those reserve entries and permanently stall both
fs-verity verification and integrity-enabled block I/O system-wide.  Calling
fs_bio_integrity_free(bio) before queueing verification work (as
xfs_read_bounce_and_resubmit() already does) avoids holding those pool
entries across fsverity_verify_bio().

[ ... ]

> @@ -139,6 +175,25 @@ xfs_ioend_submit_read(
>  		return;
>  	}
> =20
> +	/*
> +	 * Allocate the verification context before submission.  The bio
> +	 * completion handler can run from the bio completion workqueue,
> +	 * which must never block on the mempool: pool elements are only
> +	 * returned by fsverity workqueue workers, and those can be waiting
> +	 * for metadata I/O whose completion depends on the bio completion
> +	 * workqueue.
> +	 */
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
> +
>  	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
>  		fs_bio_integrity_alloc(bio);
>  	bio->bi_end_io =3D xfs_end_io_read;

[Severity: Medium]
Does unconditionally setting BIO_COMPLETE_IN_TASK right after this add an
unnecessary workqueue hop for fs-verity reads on non-integrity storage?

When IOMAP_IOEND_INTEGRITY is not set, bio_endio() punts every completed
fs-verity read bio to bio_complete_wq (which lacks WQ_HIGHPRI), where
xfs_end_io_read() only enqueues fsv_ioend->work onto the WQ_HIGHPRI
fsverity_read_workqueue.  That adds an extra kworker wakeup and context
switch per read bio and exposes completions to normal-priority scheduling
delays.  Since fsverity_enqueue_verify_work() and mempool_free() are safe in
atomic context, setting BIO_COMPLETE_IN_TASK only when IOMAP_IOEND_INTEGRITY
is set (and using bio_complete_in_task(bio) before iomap_finish_ioends() on
error) would avoid the extra hop.

[ ... ]

> diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
> index 2f6999b6947e6..c5b0be0936057 100644
> --- a/fs/xfs/xfs_super.c
> +++ b/fs/xfs/xfs_super.c

[ ... ]

> @@ -2763,6 +2785,7 @@ exit_xfs_fs(void)
>  	free_percpu(xfsstats.xs_stats);
>  	xfs_mru_cache_uninit();
>  	xfs_destroy_workqueues();
> +	xfs_fsverity_exit();
>  	xfs_destroy_caches();
>  	xfs_uuid_table_free();
>  }

[Severity: Medium]
Can rmmod xfs unmap module text while a fsverity_read_workqueue worker is
still returning from xfs_end_fsverity_io_read()?

In xfs_end_fsverity_io_read(), iomap_finish_ioends() unlocks the read folios
via folio_end_read() before returning to xfs.ko text.  Once the last folio
is unlocked, unmount can evict the inode and drop the module reference, and
exit_xfs_fs() never flushes the global fsverity_read_workqueue:

CPU0 (fsverity_read_workqueue)     CPU1 (umount / rmmod xfs)
xfs_end_fsverity_io_read()
  iomap_finish_ioends()
    folio_end_read()
    (preempted before return)
                                   umount() -> evict()
                                   rmmod xfs -> exit_xfs_fs()
                                     free_module() unmaps xfs.ko
  return to xfs_end_fsverity_io_read()  <-- page fault / oops

Flushing fsverity_read_workqueue (or draining in-flight fs-verity ioends)
during unmount or exit_xfs_fs() would prevent executing unmapped module
text.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D13
