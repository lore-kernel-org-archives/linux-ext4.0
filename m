Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714377;
	b=0dfelsY+5LF3odAzp1QwhoRmMWPLBi5O31Ham565f/WRZatCy9VLVawvZ3p7RptGrkZt
	 kWZPHKDn3buWF8x1pzVqk3XLfVQbTcmfkrBOtVmjiZRYSO98WY94xtSRcC7M0ZsMbJbVh
	 5wsELs5YCni2EXAZgLYnZ0vrOOuvKXnhajlSpsTIPEhYmIYlbXYYqSbU0k3pcwD5PmB1l
	 bIAAec8TdJ7shrBguZMR4gVK1SW6qn2I8c7ZkfZIsEjQ7R4KGrQHjKXLgDlQC8YyOdkno
	 Bdq8D1LG/PwC5hHi43JSAI5BtEtCP93nnWFocftsmLse/wcga2SfMLnnSUybkl/DuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714377;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=+NQXek3HTT80NCwUjiOjMXnlKRKjfcxVCjMMh9rHUl0=;
	b=1MVg/FGMwt+8zgAVn7KVpUOHR216nq4el9gNrV8KX6UOPh8N4p1NRjdhphFnuCES0usm
	 r42hmI6s51H11dsSxjcmBzys4AS93ANN143SuDkyj+C9Rujqbl+49v2zZe2Wrce4JeP/m
	 DiZri8RFKE6xAty7COhaI+TTyWGk65rLck6YzKobSTRYDbn6FX8hI6i/hueGZ+bEKP5os
	 +xiHZPEci5CbCJcndlxNEweLw8pv4f7+aINvGp+2mwh5mHJdy1lXFfLeNizakQG24VPTO
	 8dG6OWJgJivy71pdYAkLDLx54i7iZ6gzyD1DeoaJa81uxWLqdSk7dpPl8oRCT0qQ1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B741606A32D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B741606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 2EBA268CFE; Tue,  8 Dec 2026 08:19:33 +0100 (CET)
Date: Tue, 8 Dec 2026 08:19:33 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 04/23] iomap: use fsverity_is_building() to check
 for fsverity IO
Message-ID: <20261208071933.GB29145@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-5-aalbersh@kernel.org> <sashiko-outbox-254790@kernel.org>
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
In-Reply-To: <sashiko-outbox-254790@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 06:52:24PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] iomap: missing Fixes trailer for stale iomap flags check in
>   writeback
> --
> 
> commit f117f7c70fad9ff971e5376bee1621d2d414e302
> Author: Andrey Albershteyn <aalbersh@kernel.org>
> 
> > iomap: use fsverity_is_building() to check for fsverity IO
> >
> > Recently, inode gained new I_VERITY_BUILDING flag. This flag indicates
> > that inode is undergoing fsverity metadata construction. Previously, it
> > was indicated by stale iomap flag on the IO, now we can check the inode
> > instead.
> >
> > Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
> > Reviewed-by: Christoph Hellwig <hch@lst.de>
> 
> [Severity: Low]
> This fixes a bug in iomap_writeback_handle_eof(), which checked
> wpc->iomap.flags before iomap_writeback_range() mapped the current folio.
> Should this include:
> 
>   Fixes: 63e242afa466 ("iomap: introduce IOMAP_F_FSVERITY and teach writeback to handle fsverity")

Yeah.  Not really too much of a fix as the code wasn't used yet,
but the tag does seems ok.

