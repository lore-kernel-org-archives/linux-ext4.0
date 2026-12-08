Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749111;
	b=q9QCGs56GgJJuK84WbDEEVOJrZs1FJvGMQBOLfCBuCdYHzw2AZ0H7XrK0KL0brao2j8S
	 PRTcHD5q8kO15B6A4uwKJ39cwfpI7cLQ+iRKwNEpl6mZAFBjj5oPor0/ihdHJM0K7Rmf1
	 xwsFI0C/GtIgqrvugdbQqVpy7o21c7M+u2QE860/yLLo+2vfJYNpgwLcj78VbZNh1gONA
	 U8eIXy5z8EoqhDpTEV3iy9FcBTQRXjpoYjIal1296/bAedk84bh+52hd2YIJb/MtpxdGp
	 Hn4ork2TSAbZHc1AUanvWYgI8H1VcDQ18R8cjkgaZcywkiCG23AGM053REV61Pbcydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749111;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lWwIK8fATfKrjMBIXxXfZufXqJX4QYsrUO0DcCGI/I0=;
	b=5puCnthoEhpj06pN89lR2FBAkDPY6cbgXONa89z6YMaVYcI/WKlEZP8S2ZYRlpH3Rmhr
	 x1wber1oMfCbflwwz+UfMmUPrchRxC/FeYEPtqrfbdLaIyo5gsDr2oR9JHi/Su0yPf1iA
	 5mihow5N6kqACYsAH065/3HibMUsT3yglB6X39eGwPtotz9qgBNjU+GgF3JWFqyLz/kYk
	 dMtdM3X4hf+Ot7W9fF9wJvNECATOdGGR4axyF5pJWkdS1U6A2Za9VfwX934aRUM6BNgMF
	 WqXFsgGdCiBQULmGXC48guQ35OKy13pzspumvOiYgSxX6SP7XxV055JkUca2JXJLu4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bvd/thMO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B558B606A33B;
	Tue,  8 Dec 2026 16:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvd/thMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311C21F0092B;
	Tue,  8 Dec 2026 16:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749111;
	bh=lWwIK8fATfKrjMBIXxXfZufXqJX4QYsrUO0DcCGI/I0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bvd/thMOV1avmxFYVQFxf+EOmOJjFmWp4IdGRKa7s26x1Fp5urTPmYPmub9F8el3l
	 n7CI1/bfikRQAxbSO3wVD6cGXzRkvhggEV44Z5YoSzyDTI63x0VkzeZXnuid4I+Aut
	 lsVmMdDH3qkqy+4p197S8J+A93jK2JXFkrq37wMOwDDs9T7APIILdmo/cgZQ89YJQY
	 p77OSSW0CsFKC6CXw82IjoQ9xroZH45ISoooYFnws+aTUbGGeC8ynI35MuiBWblImP
	 9qcedPkjXwJu36iADfhv57V2hjJVquC2Qmy0a3sweWjU0ApJ7lJ8WOz5cyozxcePsK
	 Nk7MFeChY2xSw==
Date: Tue, 8 Dec 2026 17:58:26 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 13/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <axg1ERXcRP5G8u_r@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
> 
> [...]
> 
> > Flushing fsverity_read_workqueue (or draining in-flight fs-verity ioends)
> > during unmount or exit_xfs_fs() would prevent executing unmapped module
> > text.
> 
> Yes, we need that.
> 

I suppose this an issue for bio_complete_wq too, right?

BIOs in-flight
-> unmount xfs.ko
-> BIO completes
	-> xfs_ioend jumps to iomap to iomap_finish_ioends()
		-> unlock folios
		-> xfs.ko gone
-> return back to xfs_end_fsverity_io_read()

-- 
- Andrey
