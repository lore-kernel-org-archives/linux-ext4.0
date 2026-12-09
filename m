Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801946;
	b=AdqMF12S1tzUTJ1vo/j4Ddu3LV3T2LvCH/gzfpobhNR3moFwY9L/LjNYCZkFv9fg8LoT
	 l2kaxALQo1k05hFihYPf+NAeNnY2oarW+KEFAG2hAgBctt5Hd1hSjjv0m4OYdwDyVGVxt
	 trA7R0TnukDIJ3uM3SQq0vpbBfZ1h7zbES2seErbFrmfsiyJckXF/58dQI0DVe9Wdlac7
	 p9+vZWKrvv4CWu8oPRT6fKh3Hgsm39uCSRmjTZU2u4UqLtGFLBM0E3iD63f7hTg/e6bOG
	 Y4wHurBFaJ3FUoEFqOac9fL0O3Pw8BI7IErfTOW+GgHDdKYnZDzHS+4pMVyC6bE64hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801946;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=wFxo5E23x8Q6sb0spBiiimEOVohthlykxrgpcDaWmts=;
	b=GGQayPx/FTkEjGYhBgOIWnE6y3pZs1+N8VDmKQ8VhkQZkoAXORe+QATfh0KgK0WJNtEL
	 EW6yQnZ3Ad+jRSe8zc/zyimgdkScOlybMayYcL6QyaWehY9qtiAl41H5oJhWkqJ/s+W6t
	 al95UdOxnExsBEYOkLk3S0pjvNkiTDLlAlMZIq1qlvbHI6oaY28tCcZwrUee6cw1krvYz
	 kBx6OqoYr3zhczyv49p7mh7vVgeAmFhdq0ekgV5pW6auNwSo8LVieT14pRNC4OQFTrYZo
	 65XVwLHRxyCb8QhxNs+67nD0dBsGfoEeKQGzA4v9fuwKFkFsS6mAGxo0XkNizZWI3ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61250606A31D
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 07:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61250606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B67F268D0A; Wed,  9 Dec 2026 08:39:01 +0100 (CET)
Date: Wed, 9 Dec 2026 08:39:01 +0100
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
Message-ID: <20261209073901.GA25300@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-14-aalbersh@kernel.org> <sashiko-outbox-255149@kernel.org> <20261208073749.GC29399@lst.de> <axg1ERXcRP5G8u_r@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axg1ERXcRP5G8u_r@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 05:58:26PM +0100, Andrey Albershteyn wrote:
> > > Flushing fsverity_read_workqueue (or draining in-flight fs-verity ioends)
> > > during unmount or exit_xfs_fs() would prevent executing unmapped module
> > > text.
> > 
> > Yes, we need that.
> > 
> 
> I suppose this an issue for bio_complete_wq too, right?
> 
> BIOs in-flight
> -> unmount xfs.ko
> -> BIO completes
> 	-> xfs_ioend jumps to iomap to iomap_finish_ioends()
> 		-> unlock folios
> 		-> xfs.ko gone
> -> return back to xfs_end_fsverity_io_read()

Actually I think we don't need either.  All fsverity reads are
issued by the page cache, and inode teardown waits for the completions.

