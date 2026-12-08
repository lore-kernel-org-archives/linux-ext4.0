Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714542;
	b=T0Ds2fpotHYcgZErXgNck51cCRIvz3/W+TOSCBOv9XfTwU0WGeQeU1oB1NN64WaZYGfS
	 ON46qbcHiPkaC6vskqsRcoKGZe0mMixlMUtfH+6xoj2Qc/iWIc9fbcd8VOIO7BeTmyoQj
	 TWEFLN0maDWns1NAJ2WMzwD7ltCqw+aOLyrnog76v5r7NlilzEsYUe/vxEED9QhUhdtc4
	 0kH4a4OUhkLsXq/Wvw/HhD9hU2BZumjhMGZyvEj9zK0h0urUP0d6ETcgma+JtjgsgROEy
	 KZdd8FgdDX1o549R8IiMvREkgyGN0JvUfrDeAOZXFYnbvVlnkr4mpneYN//BxZgT80g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714542;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=UT0rcoMBreydFvZZLKqF2/pO9s6CjUam4LjCTpIBYlA=;
	b=RSJ31vcFRXFnKt+tVoJhUVlvReCoZM2sTH3sIxBTco2KXCxS0faFmM+H6CpFWXbFM688
	 m9LLIjHM+SDW/l6umof/KFeXbURcFh8FtOUUqLfFKx3RqRJhaGSLBU6QZIDUmPSn26wbL
	 F+7gOPCTIQWsluFURz770G7nDZJxbdcjHUGxE2WdNZNAMgyYwT/ObS7+Uq9cdQ5t753CP
	 lBDjWjkrYOfZPykP/xMs5pDOt9PsUrPqDvlPtWjlmHfSDLnyCTBsR9fbqk7A4ZaTgal1L
	 RydxUKfXwYDM3P7rCkcCCQXjNsMwWMCBEmgfvbH5l6pPjMKO+L0beWzByLCk3KE/FEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896EF606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 37E0568CFE; Tue,  8 Dec 2026 08:22:16 +0100 (CET)
Date: Tue, 8 Dec 2026 08:22:15 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com,
	Christian Brauner <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 08/23] xfs: introduce fsverity on-disk
 changes
Message-ID: <20261208072215.GC29145@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-9-aalbersh@kernel.org> <sashiko-outbox-254906@kernel.org>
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
In-Reply-To: <sashiko-outbox-254906@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 07:38:16PM +0000, sashiko-bot@kernel.org wrote:
> > -	inode->i_flags &= ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
> > +	inode->i_flags &=
> > +		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
> >  	inode->i_flags |= flags;
> >  }
> 
> [Severity: High]
> Can clearing S_VERITY in inode->i_flags before re-setting it open a window
> where concurrent readers observe IS_VERITY(inode) as false on a live verity
> inode?
> 
> An unprivileged file owner can invoke FS_IOC_SETFLAGS on a verity-enabled
> file, reaching xfs_diflags_to_iflags(ip, false) while open() checks
> IS_VERITY(inode) without holding the inode lock:

Yeah.  This is a more of a pre-existing issue as I would not vouch for
no unlocked checks for the other flags, but using a local variable
instead of the read-modify on the live inode does sound like a sensible
prep patch here.

> Updating inode->i_flags via inode_set_flags() and leaving S_VERITY out of the
> clear mask (like S_DAX) would prevent the transient clear and preserve the
> required ordering.

Or using the helpers, although I find the semantics a bit confusing.

