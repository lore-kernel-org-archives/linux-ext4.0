Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297154;
	b=a2XCtz4U12PPnXnxaiQwVlE6HLYw11uSO79K9ydxYJvTPdWQ3qb395wLZ8Gkv4MCfsBM
	 sT4xBLbOyFrVlP1m4d9zVxkTkW1ejO0a6FCbzBHaIm5pfWA78B9B4H4HeS6qDaySyc3Or
	 v/EF7mSIjiGHaT+PSI0x0sit2hc+FTATSrmHutGDK4EYTpYHe4JLolo1NKcbQfsSvGYmC
	 bEP9STasPR7YuVD5KnT4nUc+0QqfkB3hpogJgmAl5R8ipGl88U4W1HHnV4WX5e6uEbWKL
	 DgIUxKbjn+zOYU4K7IYg7BFkUEKe11yd5zGYFs5n3dqSPp/a3PaGvs75VGh/klQ27Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297154;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xUNO9zBZXR4cWDrBhUh7r3xsyk9G3AHh0x6GuioPN1o=;
	b=f/kE2sTOYOpmM0Y0cg47OklB8AwPnysOloDFdmGNeDgfTKL4EtxmQ8tnwOxpha+YNQ4t
	 jokbcxhCuPjTJc4ihPIM6cexWVnzrXRSjSNLRM7tm7GzpvkwF59aiXx48CHrfwpGktCly
	 oeP3M68LODesExrHCWO5ArYUzuJZ6l9TGHeZFs/lhMLjwy4DCaMTLcpGwyc08ZLqV2p2b
	 HNQLv9eouBiHMzFEKKSFx2CxjBEEc3OwFKTZMMQ6JVcx/vS0jQR+C2K/YadHJPP9OMeHf
	 K7uFE6bYfWTcr9dMgtQA4qqObr2MSpQEI7Bxi6axALk2wMr6OK3ChJp9pnh/cJN7Mig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc7t9K92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D13D606A322;
	Thu,  3 Dec 2026 11:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc7t9K92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 003CC1F000C1;
	Thu,  3 Dec 2026 11:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297154;
	bh=xUNO9zBZXR4cWDrBhUh7r3xsyk9G3AHh0x6GuioPN1o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zc7t9K92HdrN7gl2zbRlSLcS4HQ4Z2IgP6VxGILyahbGQePAT441HuW6sxFdsrqeh
	 9vnHdGQ/k+HjtHUEHDDV08CANZh+qCokVDSjf01omWdb+B7Ggmb987vSy37bn8CQqb
	 xkP4NIM6eUaXhhgxR9e7F6Ef96VZrpI+tokw7t2JGpPERzpz/BqRt6qxBsDIZC2E+6
	 7VCAKHuVLdJm95GFF5Il3FQhM0k8HZfic64nYpahdtCz211sDaFfSJX7vY1mqwbpfc
	 emKNcDv0OOwtO8VQjyENCNS3uKE1r4THb2FKlO14n2I9K5KrKeFT3WZFFJ9GsnBh1w
	 WmXbBitt9unkQ==
Date: Thu, 3 Dec 2026 12:25:49 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4 <linux-ext4@vger.kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>, 
	fsverity <fsverity@lists.linux.dev>, Christian Brauner <brauner@kernel.org>, david@fromorbit.com, 
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v20 14/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <axFQy3cj0V7d-xS8@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-15-aalbersh@kernel.org>
 <sashiko-outbox-246315@kernel.org>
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
In-Reply-To: <sashiko-outbox-246315@kernel.org>

On 2026-12-02 17:15:55, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] xfs: workqueue deadlock on mempool_alloc() in xfs_end_io_read()
> --
> 
> commit 8bb973f44a8ada1e9937d03966b5a5b1e3c30932
> Author: Andrey Albershteyn <aalbersh@kernel.org>
> 
> xfs: use read ioend for fsverity data verification
> 
> This commit uses read ioends to defer fsverity data verification to the
> fsverity workqueue, passing fsverity_info down from the iomap read context.
> 
> > diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
> > index 7f4a4a95afe50..61f211a3b8052 100644
> > --- a/fs/xfs/xfs_ioend.c
> > +++ b/fs/xfs/xfs_ioend.c
> > @@ -18,7 +18,26 @@
> >  #include "xfs_ioend.h"
> >  #include "xfs_error.h"
> >  #include "xfs_errortag.h"
> > +#include "xfs_fsverity.h"
> >  #include <linux/bio-integrity.h>
> > +#include <linux/fsverity.h>
> > +
> > +static void
> > +xfs_end_fsverity_io_read(
> > +	struct work_struct		*work)
> > +{
> > +	struct xfs_fsverity_ioend	*fsv_ioend =
> > +			container_of(work, struct xfs_fsverity_ioend, work);
> > +	struct iomap_ioend		*ioend = fsv_ioend->ioend;
> > +	struct bio			*bio = &ioend->io_bio;
> > +
> > +	mempool_free(fsv_ioend, &xfs_fsverity_ioend_pool);
> > +
> > +	if (!bio->bi_status)
> > +		fsverity_verify_bio(ioend->io_vi, bio);
> > +
> > +	iomap_finish_ioends(ioend, blk_status_to_errno(bio->bi_status));
> > +}
> 
> [ ... ]
> 
> > @@ -117,6 +138,24 @@ xfs_end_io_read(
> >  		}
> >  	}
> >  
> > +	/*
> > +	 * If we have fsverity on this bio, we need to run fsverity verification
> > +	 * of data folios from a separate fsverity workqueue. This is necessary
> > +	 * to avoid deadlocking due to fsverity issuing more reads of fsverity
> > +	 * metadata which would be processed by the same worker in the BIO
> > +	 * completion workqueue.
> > +	 */
> > +	if (IS_ENABLED(CONFIG_FS_VERITY) && !error && ioend->io_vi &&
> > +			xfs_fsverity_is_file_data(ip, ioend->io_offset)) {
> > +		fsv_ioend = mempool_alloc(&xfs_fsverity_ioend_pool,
> > +				GFP_NOFS);
> > +		fsv_ioend->ioend = ioend;
> > +		INIT_WORK(&fsv_ioend->work, xfs_end_fsverity_io_read);
> > +
> > +		fsverity_enqueue_verify_work(&fsv_ioend->work);
> > +		return;
> > +	}
> > +
> >  	iomap_finish_ioends(ioend, error);
> >  }
> 
> [Severity: High]
> Can mempool_alloc(&xfs_fsverity_ioend_pool, GFP_NOFS) here deadlock
> bio_complete_wq against fsverity_read_workqueue?
> 
> xfs_ioend_submit_read() sets BIO_COMPLETE_IN_TASK, so xfs_end_io_read()
> runs from bio_complete_work_fn() on the per-CPU bio_complete_wq.
> Because bio_complete_batch has a single work_struct per CPU and drains
> completed bios sequentially, blocking in xfs_end_io_read() stalls all
> later BIO_COMPLETE_IN_TASK completions queued on that CPU.
> 
> Meanwhile, fsv_ioend is only returned to xfs_fsverity_ioend_pool once
> xfs_end_fsverity_io_read() begins executing on fsverity_read_workqueue.
> Under memory pressure, if the active fsverity_read_workqueue workers are
> blocked in fsverity_verify_bio() waiting for Merkle tree metadata reads
> or memory reclaim, pending work items on fsverity_read_workqueue can
> hold all 128 preallocated pool elements:
> 
> bio_complete_wq                   fsverity_read_workqueue
> ---------------                   -----------------------
> bio_complete_work_fn()            xfs_end_fsverity_io_read()
>   (128 data bios allocate           fsverity_verify_bio()
>    fsv_ioend and queue work)          read_merkle_tree_page()
>                                         (waits for metadata read /
>                                          reclaim BIO_COMPLETE_IN_TASK
>                                          completion on bio_complete_wq)
>   xfs_end_io_read() (129th bio)
>     mempool_alloc(&xfs_fsverity_ioend_pool, GFP_NOFS)
>       <-- sleeps waiting for queued xfs_end_fsverity_io_read()
>           to call mempool_free()
> 
>  *** DEADLOCK ***
> 
> When bdev_has_integrity_csum() is true, xfs_get_iomap_read_ops() selects
> xfs_iomap_read_ops for Merkle tree metadata reads as well, so their
> completions also require bio_complete_work_fn() on bio_complete_wq, as
> do failed metadata read bios that defer completion via
> bio_complete_in_task() in iomap_read_end_io() and reclaim I/O
> completions on bio_complete_wq.
> 
> Could fsv_ioend be allocated before submit_bio() (or embedded in the
> read ioend) so the bio completion path never blocks on the mempool?

This is quite narrow but seems to be correct, I will move allocation
before bio submission and pass it in io_private down to completion.

-- 
- Andrey
