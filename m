Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917154;
	b=oM6me8BXA7kBCT5yYYv6ooDKdS8YkGqXwWPmb2oK8fs55ZXSdtQUdSqcD5WP0sIzlJ/f
	 FwFJiPFea18sjtLOJ4BAxNSFm4ebXilAd4vQb5WN208Voqj37MvidvABc7HHmSKG++A+x
	 XtP5E1Vlpxr7aC3tuBn1srCEoa1u9pTS+B8UuN75hMgvOP/dpcsKQS3RX55v5ckK8vwGc
	 3TCd0OjvYjRKp830PIgdxaJqoR2fnIutxsHcujI2CNU3ubJtVsLrzlnBP5LBEkIzz0Ccy
	 AcJ3vwOkQbLcf862FgmY0xhEjlcy2xlfdIklXZe4AMhHRukgvD6dG2gAOJH+kKdJTkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917154;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6jh/oqzGimfsyonG1PIzRPSXmeFbyNTOGfxRu/c421Y=;
	b=1qU76lpP+r6eJu3XBVV7ja7G7eQhZ0AZHU5CC092ch6jknYJErUR7YyrfcnWTk+e3A2Q
	 I3rYlKs4GZkM4QNVaVorA1PG2m4R6Z/2p5DAwVhXlMcbr1qdkFklCzeZZ9Wq3ekI1xAhv
	 0m7Lh+K0/bodMfq3PjQOSJZ2cjm8kUXyy5Hl6SaypUdjxWwiUOm9B7ush0/GQuuCaBFlJ
	 X7FwHO8BHurrCAy9xfWzNmxL4HjFSJFP08eBBHO/C2K9OIiqE2L5qWygqw8L3d8TNKAvu
	 8W6YFZr1aDTQ+DwFmW4GiW3MxzCl1qRn3IrQ7pteVYd1ctRyh5zimxMsqgEThXBybTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nb+g4hV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7519B606A6BD;
	Thu, 10 Dec 2026 15:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nb+g4hV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A8A1F00A13;
	Thu, 10 Dec 2026 15:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917154;
	bh=6jh/oqzGimfsyonG1PIzRPSXmeFbyNTOGfxRu/c421Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nb+g4hV1YES1+rB8dCF89QjvLfRxt6H4PmX1NEArRREeXurc5BQLuhR8cwI3Leirl
	 5m5KhRzcPxh1QM7g+cMAWMOyaCPBtqkwd2TBm2DfxcAsuaobsmXyDoLqKNSI/pGYOY
	 mJgvRNzjzrWaA7R92LV4iN/LTvQ3ij8cmyA73FjyoFfRZMGQ+dVsHyqvgEugXI8VTR
	 ajYLmdhI/vWDZD+6qUcTPan3Higls3OUW2KITJdDu+RVqOfF/Lkdjj4+TR+kljqVmi
	 wqEyAlXYAWKeRL2n0n7mICMT5cWPEbtWYF2FfE0CABm80ORBThDI/jl0NZvic2Wnco
	 t2eZ74NO/e6uA==
Date: Thu, 10 Dec 2026 16:39:09 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Carlos Maiolino <cem@kernel.org>, 
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com, Christian Brauner <brauner@kernel.org>, 
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 12/23] xfs: handle fsverity I/O in
 write/read path
Message-ID: <axrHKiRVP6m_Ues3@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-13-aalbersh@kernel.org>
 <sashiko-outbox-255084@kernel.org>
 <20261208073514.GB29399@lst.de>
 <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
 <20261210151144.GC7297@lst.de>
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
In-Reply-To: <20261210151144.GC7297@lst.de>

On 2026-12-10 16:11:44, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 11:53:59AM +0100, Andrey Albershteyn wrote:
> > > > still NULL.  On a crafted XFS image whose descriptor range spans hole blocks
> > > > overlapping the Merkle tree offset, those unzeroed folios are cached as
> > > > uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
> > > > fsverity_read_merkle_tree().
> > > > 
> > > > Adding an else branch calling folio_zero_range(folio, poff, plen) when
> > > > ctx->vi is NULL avoids caching uninitialized memory.
> > > 
> > > This does sound reasonable.
> > 
> > I don't think it's real. Sashiko is correct that we can mark these
> > pages as uptodate, but I don't think ioctl() would be able to expose
> > these to userspace as we need a valid fsverity descriptor to
> > complete that ioctl(). Which we would fail to get when opening the
> > file for ioctl().
> 
> Ok.  But is there any downside in doing the zeroing?
> 

Not really, I will add it.

In other thread I added that this would be needed if xfs_repair
accidentally exposes uptodate pages while removing fsverity.

-- 
- Andrey
