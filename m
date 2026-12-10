Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915509;
	b=ay4+msY1FfkonN3R5UD+mRF/4ri9APsqGpF/6fnedCsYlzcNThxlrCFWmM7+NgktUfDC
	 h05EE/+3oeDCYD1tNP60hULIP1y33/2skgtYuiwqxFYdD4dyl8dyG1IeTWmsks5s1UKNu
	 30mL++nqo58HHHZkq03ntJzw8ViR1+Z1ZfTYSI/P3o+IiE3o1QUkVzvKec84+R6yWxyVb
	 67Y9bSsc+LxxUb05uHFXSEzelAfMELjKG6XsRAK0qiBtjnw/2Pr79jTHaN5CoEk3y5V76
	 p65COz7Y62Rerz018gk+0lYdApqxjPs+YroLgLt/IsJjBRHUbD96eroFBcJoiVLn0xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915509;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=mpwwIeCbivD5IAgHsxhacM/jarZ9Ht82gza1rsj4xio=;
	b=B1hv1mcXrWKTFGrjlaknk9UIrxJLqUJlBkZFOd3Popsjpf/TmSEF0vlqC4h2LGa1qxJy
	 2X48PU7rxhseNXRAnMa+pIx7T5nFX+D8nnCGhfQto971l+oD1G2XtsRyLlHHVJ3cUO6zK
	 EZycPaT0dOY7T29LOK4aMs7Rku5i3qtonX1sKqQ6j2XQuCdrLYpLjgcqNNJzu8OSsEdKj
	 s1FJSKylQfP0mf6LvD/NF/JHgxebEqZtsfZ6D6g28QU9uwc63fJuI8rOII6+D8qevPXZ7
	 W+TxJ2UwRFqA2fnc3Hj+PjlLlaO8J2RXAxiIVOc+JULDKS1PSnMoVirfdNsKea+tnxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A88606A32D
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 15:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A88606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C19AE68D0D; Thu, 10 Dec 2026 16:11:44 +0100 (CET)
Date: Thu, 10 Dec 2026 16:11:44 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com,
	Christian Brauner <brauner@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 12/23] xfs: handle fsverity I/O in
 write/read path
Message-ID: <20261210151144.GC7297@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-13-aalbersh@kernel.org> <sashiko-outbox-255084@kernel.org> <20261208073514.GB29399@lst.de> <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axfdeehTVQM2MvTd@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 11:53:59AM +0100, Andrey Albershteyn wrote:
> > > still NULL.  On a crafted XFS image whose descriptor range spans hole blocks
> > > overlapping the Merkle tree offset, those unzeroed folios are cached as
> > > uptodate and later copied to userspace by FS_IOC_READ_VERITY_METADATA in
> > > fsverity_read_merkle_tree().
> > > 
> > > Adding an else branch calling folio_zero_range(folio, poff, plen) when
> > > ctx->vi is NULL avoids caching uninitialized memory.
> > 
> > This does sound reasonable.
> 
> I don't think it's real. Sashiko is correct that we can mark these
> pages as uptodate, but I don't think ioctl() would be able to expose
> these to userspace as we need a valid fsverity descriptor to
> complete that ioctl(). Which we would fail to get when opening the
> file for ioctl().

Ok.  But is there any downside in doing the zeroing?

