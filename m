Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801431;
	b=WLHKcGnPQNpk2rosOr9GeudRbwhos8UmYkL5SzbFwILXAYthXqrX4kV1vc7mgkioSNXg
	 2IvcoJQZlVA8zvaEa8Yg6eVn7iALCzdC/RFsV2nlLGXmov4hZ3aUS0vAbYyx1CxodX1B4
	 3yjCRwMOdOYDE8VEjP42ci8rqmHXpYXahIEoNLgwtRQZucrRCZixX//00t/KAYQ97jvX+
	 ZIloMs33eLTwapgWSdrXWcL70fZ40Wap29VjjEiKivU0xIQNZVQWpXCpvFE0y6j7IGVXF
	 cAqiC2RDVxdEdPXNYqERQ62rjBRT1phJ5rUy4Zw1QvsW7IhN3wlnVWq2OT2Oab43Yrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801431;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LY8KCwCiLncQXlYn1Wgb2iIp+UzuF7hH3qcMQED4v9E=;
	b=1PQfrq3eRSV6TRYmfUzD/rW2iTDxfbfcj/jJN1IlCi1fbtYvWWfWR/ohQ9O2FVa05OAe
	 cOX87Hf7JamBldNPiSB/yC1K/RKDuUJU8+aUUCJve2TSuuXg6yZGM0JlWrMMIP+wn8XES
	 Opp0g5HAR7viywIbAdjwcVht8Xy4dP6byiQ1jBro3Egc9on8TbR1R3X1K5MF0gxg6Zmu/
	 sDxtN/FK41qrVhvltnOy+cxmTVfqEVUzqnrh/wOYylgX6DJ3jOj51F7jQnlRF24fkE165
	 I9KrR2QWYTznBbBhYahj6BAh0dARQtjkXyOd/79rbbupTbYOTTr4O9F5wORObpeG2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FC9606A31D
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 07:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0450768D0D; Wed,  9 Dec 2026 08:30:24 +0100 (CET)
Date: Wed, 9 Dec 2026 08:30:23 +0100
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
Message-ID: <20261209073023.GA25258@lst.de>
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

Ok.

