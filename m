Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401697;
	b=mKZcFBw9dvFhUmi3RK5Ay0gc+Ouu1ywmNiO1dCa/pSSoixsudbFb0nE4lo4yaK8ahwps
	 dkyZ+D9XMXyJKKhns50elvNkUrsH57PSAGuLM/eSrizKhBMMpAc/CC9m1DnQQsfZs9/3I
	 tIvqP1N7M5nozpuq+hYWjRfRy5d75oXxCU05NXMtS4lX0sCFh7/zyHWphPb0pMjyTxUob
	 ojdF69LPW2oqsnRhMBkwBvbAwInnaRfs6RtbF2X9XKbMhlB423JX//taSDuIlTVITeVXe
	 hp6uD0efn7XpL0NvxAvxFeVCU8a6Qr8XCNMSr3ZfKGk+HjAwhHGUz+peibo/7iI0zGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401697;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=64dZiIJunG+n5EtLHvftdV79oW+w+U1Wjrfql6OKV7A=;
	b=nZHr3lhrcq5d9pc6Z/PVz0QW/Q5mJ7lQPULaMpCqL/LX2v8a4zmCD2uC1whH6fJAv1uZ
	 /kjv9Rj8x8JN7cVmJmSx0rEGgyBXgjr9fAV1oKGj3bCJTeNtM8MIAyhzjDNCIW/dbEHpx
	 nCYYYqCerJ2x7hafC4kpmsxFGfU6tmtWfE6w2k+Jb5wGNkugRrO8Brc3AiX3rWnvqdV31
	 WDC/YwwaLLeGqPfnah9H02+zjwsUUmriJ1nMYFUnoiWujoZ46WR5ClqcxnelQY2pf1QHI
	 qw/GfpG6F02A04Apx7G08339/FMG914fyTEP6SAxc6cevCNuKx4S8OilwNhy37p6Jtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1B2606A31D;
	Wed, 16 Dec 2026 06:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E602568D0D; Wed, 16 Dec 2026 07:14:53 +0100 (CET)
Date: Wed, 16 Dec 2026 07:14:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
Message-ID: <20261216061453.GC19999@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261215075746.GA26944@lst.de> <20261215-klemmen-orangen-brauch-cdd869665860@brauner>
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
In-Reply-To: <20261215-klemmen-orangen-brauch-cdd869665860@brauner>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 15, 2026 at 10:00:23AM +0100, Christian Brauner wrote:
> On Tue, Dec 15, 2026 at 08:57:46AM +0100, Christoph Hellwig wrote:
> > What tree is this against?  Against both mainline and linux-next
> > I get git-am failing due to fuzz on the ext4 patch, and then an
> > outright misapply on the gfs2 one.
> 
> v7.4-rc1

Isn't that a bit of an odd choice?  It's weeks old and has lots
of known bugs, and in this case would create merge conflicts?
