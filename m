Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715474;
	b=Z8gkm1SqAzlmdOQiogbSEnsMzIS93NHbJ5FCQTtV44R39s6la5ccYfk0Lm0RRlJbgVN8
	 L/KUdcuurVzBBKyiJx3ZuDqVaJHO6wto5CPBmhIQOp2344ZrPZc5kwi3fCjYy6wo8euKa
	 p4NW1zyxlm9b6QZeOadpBCfTKcrD1CmnAoFmkbFFu3agaW/bL0z7aBYm4I8/raqdRRvnk
	 hsL2j20L6F8SEQQhH0l0B/l6R4kpAIT1h/MJvy4C8n842ROicCKXTvOiC6/6rUjSWuWCl
	 KAb7pL31LzdyJoIWTjUunyPrntkYT+iEq0udlfJtEZpt+cg2rGyBxP1PqaD3prTQfMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715474;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=rhyl7JmJpBN2AYOfnBCNUYhfVxuzohfD5YNNEchAPMA=;
	b=TIgZ/mbFPMjoOW2vrgorL9r3MW+jmjUVstFGwyQpwDQUHAbH4DU4jXlrcM5JjBxpi9pX
	 +PuIT7asnQ1olzHJDSqX4NF+ZuNxQPBGrBy8a/7PqGAFMU61jbv4OwM61Eom/q+z4CVi+
	 8fWwpJ9wKuZwk4bgOe+wVLFSXLeCF30eOv35V5yAAywuYey+0ncozfltHIGYAn/z4cV6R
	 Z1kBsudSXLr6eJi4vFvYZ1e2I3U6Ev3NOnOIN4qY2EvvZbFow/lWNooAh58cH4aXgGLZg
	 JnYsGXJJZFSNlwuNWKyB6vnMRoxFtKsQbPPoujiz+l6FFDqjbyvTMzWk83x50K1IxDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59021606A32D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59021606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 53F7568CFE; Tue,  8 Dec 2026 08:37:50 +0100 (CET)
Date: Tue, 8 Dec 2026 08:37:49 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 13/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <20261208073749.GC29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-14-aalbersh@kernel.org> <sashiko-outbox-255149@kernel.org>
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
In-Reply-To: <sashiko-outbox-255149@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 09:21:37PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can sharing iomap_ioend_bioset between file data reads and
> integrity-protected Merkle tree reads deadlock under memory pressure?
> 
> On a block device with bdev_has_integrity_csum(), xfs_get_iomap_read_ops()
> selects xfs_iomap_read_ops (backed by iomap_ioend_bioset, 32 reserved
> entries on 4 KiB pages) for both file data reads and Merkle tree metadata
> reads.  Completed data bios stay allocated from iomap_ioend_bioset while
> queued on fsverity_read_workqueue and throughout fsverity_verify_bio(), and
> are only freed afterward in iomap_finish_ioends().

Yes, this sounds real.  Looks like we need a separate bio_set here.

> > +	if (IS_ENABLED(CONFIG_FS_VERITY) && fsv_ioend) {
> > +		ioend->io_private = NULL;
> > +		if (!error) {
> > +			fsverity_enqueue_verify_work(&fsv_ioend->work);
> > +			return;
> > +		}
> > +		mempool_free(fsv_ioend, &xfs_fsverity_ioend_pool);
> > +	}
> > +
> >  	iomap_finish_ioends(ioend, error);
> >  }
> 
> [Severity: High]
> Does enqueueing fsv_ioend->work without calling fs_bio_integrity_free(bio)
> deadlock on fs_bio_integrity_pool and integrity_buf_pool?

s/does/can under worst case conditions/, but yes.

> >  	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
> >  		fs_bio_integrity_alloc(bio);
> >  	bio->bi_end_io = xfs_end_io_read;
> 
> [Severity: Medium]
> Does unconditionally setting BIO_COMPLETE_IN_TASK right after this add an
> unnecessary workqueue hop for fs-verity reads on non-integrity storage?
> 
> When IOMAP_IOEND_INTEGRITY is not set, bio_endio() punts every completed
> fs-verity read bio to bio_complete_wq (which lacks WQ_HIGHPRI), where
> xfs_end_io_read() only enqueues fsv_ioend->work onto the WQ_HIGHPRI
> fsverity_read_workqueue.  That adds an extra kworker wakeup and context
> switch per read bio and exposes completions to normal-priority scheduling
> delays.  Since fsverity_enqueue_verify_work() and mempool_free() are safe in
> atomic context, setting BIO_COMPLETE_IN_TASK only when IOMAP_IOEND_INTEGRITY
> is set (and using bio_complete_in_task(bio) before iomap_finish_ioends() on
> error) would avoid the extra hop.

Yes.

> Flushing fsverity_read_workqueue (or draining in-flight fs-verity ioends)
> during unmount or exit_xfs_fs() would prevent executing unmapped module
> text.

Yes, we need that.

