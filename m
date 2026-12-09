Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804064;
	b=eU64JqtuB+tPkwfy5QfQbazw5YIMnoXO44VN3rpjHqa5uzXRFyxmAOpEh8k08sVsP2DF
	 sb0SZ2bqg9HWguBjWzNf49fZIODw9bGZP951i/ZJmKRdUXL+UMNIrKHo8LVBdGphFwWZk
	 1Ab3DF8N92JhJRVFZsX3pzPb1k2r2GClBBiFh5iXzN7XVqRlgcD7G5s9ewcmMqGmAV/v+
	 YO6QGLQ9yMcGXwO6Iw7TwliYg/PdAJTGeLxSUIrEAlUHJGqa9HeeoOzXzVcCbiNxu8+9Y
	 q7DyO3RgWSTY/MNFeGXIUgCZIvp4HuHezOyASIq64m8QkkFNqZG1VR/TqOSlw22E5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804064;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=U/ooRPztIruZYZVbIAarq41m8Sz8qADSZcfS7W49Yyc=;
	b=vtRTcE2v8lLBQcycZq1DDzOdlpK5miRxmZM+CJ1oRjroCzLtPbXFD/eRq0URztUcR98N
	 4Q2hk8HUO4LUoqyvO4xvTk0EdP0zxE3uhjX/SCf2lwL4+03xO8bY0Pf04qZAlNex9jpEq
	 /C6975DSKXF+CkCJplmiNw3VTst8sb/mq0qmSs7GQ0nqCVWjew8UYeBv+asLLVSIxNB6/
	 61HyFMmf0NdJ5EgmCXRuCQ9pQ92ZSo0PNoIxDhMRe8yrWhJPF6UBk7O9dwQ3XfnxIfL0R
	 bpN+a6qc347EBI/GepR6NpL7rdtUgpuAlm4tTpy0KwxdDexjQy/1/mMXzyBCMSN7/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A257606A32F
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 08:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A257606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id ADFB968D0A; Wed,  9 Dec 2026 09:14:19 +0100 (CET)
Date: Wed, 9 Dec 2026 09:14:19 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 13/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <20261209081419.GA26497@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-14-aalbersh@kernel.org> <sashiko-outbox-255149@kernel.org> <20261208073749.GC29399@lst.de> <axgcxVGV40WMAoXf@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axgcxVGV40WMAoXf@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 04:12:47PM +0100, Andrey Albershteyn wrote:
> On 2026-12-08 08:37:49, Christoph Hellwig wrote:
> > On Mon, Dec 07, 2026 at 09:21:37PM +0000, sashiko-bot@kernel.org wrote:
> > ...
> > > >  	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
> > > >  		fs_bio_integrity_alloc(bio);
> > > >  	bio->bi_end_io = xfs_end_io_read;
> > > 
> > > [Severity: Medium]
> > > Does unconditionally setting BIO_COMPLETE_IN_TASK right after this add an
> > > unnecessary workqueue hop for fs-verity reads on non-integrity storage?
> > > 
> > > When IOMAP_IOEND_INTEGRITY is not set, bio_endio() punts every completed
> > > fs-verity read bio to bio_complete_wq (which lacks WQ_HIGHPRI), where
> > > xfs_end_io_read() only enqueues fsv_ioend->work onto the WQ_HIGHPRI
> > > fsverity_read_workqueue.  That adds an extra kworker wakeup and context
> > > switch per read bio and exposes completions to normal-priority scheduling
> > > delays.  Since fsverity_enqueue_verify_work() and mempool_free() are safe in
> > > atomic context, setting BIO_COMPLETE_IN_TASK only when IOMAP_IOEND_INTEGRITY
> > > is set (and using bio_complete_in_task(bio) before iomap_finish_ioends() on
> > > error) would avoid the extra hop.
> > 
> > Yes.
> 
> I already kind of had this but [1], not the case anymore?
> 
> 1: https://lore.kernel.org/all/arJ1KAvP-4fWVvzW@infradead.org/
> 
> I will fix other issues

From a quick look that discussion was all about the offload queue,
not the allocation for the ioend.  The offload looks like it's been
taken off just fine this round, but xfs_get_iomap_read_ops needs to
return a different iomap_read_ops that points to a different bio_set
so that there are no mempool allocation deadlocks as well.  I didn't
think of that earlier.

