Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915589;
	b=uexJ8YifANkWd/Fy6kUDp6C7AMQxm0us0eOk6y5B1mYkM8V07VEiqlfHao3aLGfZNiSf
	 VYucEhNlzunuD8C1p/QU1g16uQkxTCCdoUgYh8wdKLykhBIpreDT4mYdsl0UGf0azsIfW
	 dhAA73PQDkcfBlGBgRom5kuZdMJWZMG5Y4Svnlpfk60C54PH8dV2NRyiOaEzkSBJaxprc
	 SHdsBmxGOI1WwP7hwsnUHpsExaLtKF96yJRiUSRPdbYEUeBcUPwFSuCnxMbQWL9iW7Xaz
	 PDiPIN6JdZ1uslEn9G3MXC2zps0p1NLsDT6H5o2yAB/wilj5fd6l0DB0qR6OcJf0Y1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915589;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=HE138IKsWkphwUPahQxZTp5/cT4JKmFpU3W6bxNA1XM=;
	b=bgUKydiuOee8DZxeI6VJumEa3i48f0UIJ0clvWXygiOb1FX5+J5w8muXxbaLU6adlpIP
	 ZyRQ/aHWCo6AQ5k1YFh6VojwCqxow253lNkwxgySK/BEaMjbVdpvWe0vY84AUga57zXuz
	 6AzNG08LUAgiSeVhJfmwMa9Wqjm2NZwF1Dou3ElCqK1s44qU/bJoHts/1gEVsqNj7eom4
	 0qQDMQp3azs5z5QBPDI1FcwhCE+OKXCOVSavSv1OjJDNBBjGlQKEo831YEP2kWduNVLWT
	 /nX9KqzM/dGOSodRvOP8JQiryZaHq+KMIdl7lRuZjU4DMUPu2LV8/UV2V2FDva8TDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288B6606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 15:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C619F68D0D; Thu, 10 Dec 2026 16:13:05 +0100 (CET)
Date: Thu, 10 Dec 2026 16:13:05 +0100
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
Message-ID: <20261210151305.GD7297@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-14-aalbersh@kernel.org> <sashiko-outbox-255149@kernel.org> <20261208073749.GC29399@lst.de> <axgcxVGV40WMAoXf@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <20261209081419.GA26497@lst.de> <axkWGWC16cAP9Ovl@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axkWGWC16cAP9Ovl@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 09, 2026 at 10:07:51AM +0100, Andrey Albershteyn wrote:
> > > I will fix other issues
> > 
> > From a quick look that discussion was all about the offload queue,
> > not the allocation for the ioend.  The offload looks like it's been
> > taken off just fine this round, but xfs_get_iomap_read_ops needs to
> > return a different iomap_read_ops that points to a different bio_set
> > so that there are no mempool allocation deadlocks as well.  I didn't
> > think of that earlier.
> > 
> 
> I think you're talking about different sashiko issue. This one is
> about fsverity metadata always doing double hop. First one is
> bio_completion_wq, second one fsverity_wq even if integrity is taken
> out of the equation.

Your're right.  I was talking about the mempool_alloc deadlock.
I guess the double hop can be easily avoіded by not setting the
complete in task flag for reads of the verity metadata.
