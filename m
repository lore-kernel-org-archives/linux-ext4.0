Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807276;
	b=a8Dkb88FAGWIU0iYDWhwd9N/tX76iFMiFGQu0Y/8cgSauF6VsZzThULkJP+qaG6vp8Gh
	 TE3iGArcrXQGh/Q8Qt6elTPxuSq0CZeIg58f191/uRW8E+JvrECUoXsErkuYT8AazPO9e
	 fqQVMoGhxfxqgg3eC0SAeQZ6zBZFtO5jUMNIbSB3bgxKSkzeulTZEDpnWfxjB/nnbRidJ
	 PaAOHVuVaXsCpUtApxVqQPzPs8O5Vhi3pB++v3kCH07tacQy5sM2GI2yAK+ZzELKe/u9/
	 /g8PB5/BZejZuykd1vBzYd91vGMhR+ZsBR3zKdzwTDVXgX//40YoYkcc3peXC/x8iYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TlbD1WfybbQjvksTHIVfzwtKpS9Fp7Kpnu4hopAcJ7g=;
	b=0TlJGMuqQWRtwTkWTL+O4sxVejTn4jyGIE32ttRhvwRlPhIEtsymwnFHIao+XPDNy0U1
	 6xckzvU2CqVdZDWLB38tHAczyE3WSfQdSdbiNKTb3sMbocOt0QgCnO9CxkOSivuzsv19D
	 TsG6Q81ugvTWJU8ujBfYXuWEXpPYekCAqpEQR0uSZIv8dZg2IiH0g1tyNU+jiXwrLrEWb
	 0j95+gB025rC6g1OPXGv0sETsF/n9ry6HQTJwQntRSDjy1ycOlSu28GdrUFTI38Qun/O8
	 KGTN92zU+p0benKXkBWXKVVPKe6CGKaHBz775N/2YPrcYPV3dvJ3IwQIL8SrCq+O+dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw8HR4Jo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92300606A32F;
	Wed,  9 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw8HR4Jo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37DA1F00A07;
	Wed,  9 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807276;
	bh=TlbD1WfybbQjvksTHIVfzwtKpS9Fp7Kpnu4hopAcJ7g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yw8HR4JoE5zrnedktFKDekIFDJ5YkNYTNLuLeYFrCYghMMyVYSOBJ5Xgi+xNst/uP
	 eNDjJDm0RJMrrU2pB2cjWMGVG1BaKN8yXZbu8rPnA3K1j0+yW1hRbUxEVSliG+Pb+y
	 ldrQltlnlmfFiEhCFNHg3tyxdOkUyG6QphS5w71OvE9s+MBI1Eac6ukZex0lVXecR+
	 iCTGioy0zfBqcZt+V7yuwNPP4ANXKdbVALQMEFASPRXSZr/cPiAVbSrsAZP+cqPBx9
	 B9X+InnXvcneiOJd7qRz5Qruh3umf0ynd8RbxweukVgqzekO1c3EEq16hNYF5A5jEB
	 HaPPz0CU7Cl3w==
Date: Wed, 9 Dec 2026 10:07:51 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 13/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <axkWGWC16cAP9Ovl@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-14-aalbersh@kernel.org>
 <sashiko-outbox-255149@kernel.org>
 <20261208073749.GC29399@lst.de>
 <axgcxVGV40WMAoXf@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
 <20261209081419.GA26497@lst.de>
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
In-Reply-To: <20261209081419.GA26497@lst.de>

On 2026-12-09 09:14:19, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 04:12:47PM +0100, Andrey Albershteyn wrote:
> > On 2026-12-08 08:37:49, Christoph Hellwig wrote:
> > > On Mon, Dec 07, 2026 at 09:21:37PM +0000, sashiko-bot@kernel.org wrote:
> > > ...
> > > > >  	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
> > > > >  		fs_bio_integrity_alloc(bio);
> > > > >  	bio->bi_end_io = xfs_end_io_read;
> > > > 
> > > > [Severity: Medium]
> > > > Does unconditionally setting BIO_COMPLETE_IN_TASK right after this add an
> > > > unnecessary workqueue hop for fs-verity reads on non-integrity storage?
> > > > 
> > > > When IOMAP_IOEND_INTEGRITY is not set, bio_endio() punts every completed
> > > > fs-verity read bio to bio_complete_wq (which lacks WQ_HIGHPRI), where
> > > > xfs_end_io_read() only enqueues fsv_ioend->work onto the WQ_HIGHPRI
> > > > fsverity_read_workqueue.  That adds an extra kworker wakeup and context
> > > > switch per read bio and exposes completions to normal-priority scheduling
> > > > delays.  Since fsverity_enqueue_verify_work() and mempool_free() are safe in
> > > > atomic context, setting BIO_COMPLETE_IN_TASK only when IOMAP_IOEND_INTEGRITY
> > > > is set (and using bio_complete_in_task(bio) before iomap_finish_ioends() on
> > > > error) would avoid the extra hop.
> > > 
> > > Yes.
> > 
> > I already kind of had this but [1], not the case anymore?
> > 
> > 1: https://lore.kernel.org/all/arJ1KAvP-4fWVvzW@infradead.org/
> > 
> > I will fix other issues
> 
> From a quick look that discussion was all about the offload queue,
> not the allocation for the ioend.  The offload looks like it's been
> taken off just fine this round, but xfs_get_iomap_read_ops needs to
> return a different iomap_read_ops that points to a different bio_set
> so that there are no mempool allocation deadlocks as well.  I didn't
> think of that earlier.
> 

I think you're talking about different sashiko issue. This one is
about fsverity metadata always doing double hop. First one is
bio_completion_wq, second one fsverity_wq even if integrity is taken
out of the equation.

-- 
- Andrey
