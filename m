Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742772;
	b=CwOype+P+FWes9uiMOhhS3/515V4WVTILHu5Es3ZhCfa205kOkfh1dnXZys5EFBN7bbi
	 67loZV1CC6x7bl8hTCM80MnkwcE0ahNNeHmXsA/hhCvqO0LDDT+LMOpM76nRY6nrc7Ac8
	 1PXgy9oBSFFB8N0/rJPq7py4cYn9pUkuxoaGe8bObtuCM2dR1/oJZTjDsiNMC1k4XcclP
	 U6tb2W7UXGILd4Kqj3IavxXlcWdkCq6oU3o5e4nkBsWK9uMVI1DlJe5Val2oy43ukNZSk
	 M45EuJL19jh7VTBhBb5hh7+3EiuUmuO2QIASdvjmY4fniPdG1PTi+WSviWaT3UJRajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742772;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iinaDry68Z6C0GEUFW0kGMn0sBOgSYZyKtAVQyb/69A=;
	b=UMqsQi/SOxq+LFveyRltEnckq/4eXDbNxsD9SYQvig8wA3Xczn3N2sIxMwZU0t/SmYne
	 tHzklp7x/J+0cz4u2kNRM7v2nvxUmc5/HFpJMcKUgALcBrTkuf+KRoEa4fcguAiYtND/o
	 SvlL4ZbxUkPAS0AmGJgHm33kH0fu72xOo35f4n/N7ZQaW41jN2P1wVUva1qfJcm3f5ed5
	 foT8sIp0o0bAgui7H2BuCncGGdCWmlVskpypMQC/xCVRdprRDLJW6X0bCjA2Oo5HHUBTD
	 XCTXgoxQQz+hgXiDm3wPwwiiuHU+Km0w6rJ8UnzMjSCKPPSGYiax7MZP0IoEeWr9JBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoBxm9hG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9080E606A32D;
	Tue,  8 Dec 2026 15:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoBxm9hG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C6A1F0092B;
	Tue,  8 Dec 2026 15:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742772;
	bh=iinaDry68Z6C0GEUFW0kGMn0sBOgSYZyKtAVQyb/69A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hoBxm9hGjzpXgRNgdYYT2HMXRZakDgKJkVOsGbJcTjBnkO26IisHxm1oO3H9Gfnrt
	 TcmSKm9nDya1SbQdUE5NyUYRIiyYsBOEyFYrhc2FS6V1ZC2hf1h7IriZyqJwA1ko01
	 Gno51G7fHqf6OsEftdWngllrGbzXViHO8AHLq3aXrIXd2kRVZUw2fdGpSRw8rRFCd4
	 ghFd88d+aV8FkbwXWTs9fqLM31nEhrcLsMSQ+WmXI1d+ONasK5BIhgc7VMecmarFAi
	 y+/tA9j4bmULNU2AaWawYZLfWYQ6SHvgWZoBQ9OabVvfxwZAUJbXrGUkahMFAe+RYc
	 OIdZvWHvP2xAQ==
Date: Tue, 8 Dec 2026 16:12:47 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 13/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <axgcxVGV40WMAoXf@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-14-aalbersh@kernel.org>
 <sashiko-outbox-255149@kernel.org>
 <20261208073749.GC29399@lst.de>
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
In-Reply-To: <20261208073749.GC29399@lst.de>

On 2026-12-08 08:37:49, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 09:21:37PM +0000, sashiko-bot@kernel.org wrote:
> ...
> > >  	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
> > >  		fs_bio_integrity_alloc(bio);
> > >  	bio->bi_end_io = xfs_end_io_read;
> > 
> > [Severity: Medium]
> > Does unconditionally setting BIO_COMPLETE_IN_TASK right after this add an
> > unnecessary workqueue hop for fs-verity reads on non-integrity storage?
> > 
> > When IOMAP_IOEND_INTEGRITY is not set, bio_endio() punts every completed
> > fs-verity read bio to bio_complete_wq (which lacks WQ_HIGHPRI), where
> > xfs_end_io_read() only enqueues fsv_ioend->work onto the WQ_HIGHPRI
> > fsverity_read_workqueue.  That adds an extra kworker wakeup and context
> > switch per read bio and exposes completions to normal-priority scheduling
> > delays.  Since fsverity_enqueue_verify_work() and mempool_free() are safe in
> > atomic context, setting BIO_COMPLETE_IN_TASK only when IOMAP_IOEND_INTEGRITY
> > is set (and using bio_complete_in_task(bio) before iomap_finish_ioends() on
> > error) would avoid the extra hop.
> 
> Yes.

I already kind of had this but [1], not the case anymore?

1: https://lore.kernel.org/all/arJ1KAvP-4fWVvzW@infradead.org/

I will fix other issues

-- 
- Andrey
