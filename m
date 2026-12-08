Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720935;
	b=C3fe3jNnjRg2J+kHchHAyNOjDH+QTvlvB8pt+J11aR5qqmJS+UjJLQOx/Krxs9k27wv4
	 C6mpryE+bN7rdpXI7mKiQB1m9sBxoq2KI6QcecTrVG9ZUrDs9iN5h7FjrhgmUWSw4iM/2
	 PdiNKCIne68bpd8QmZHVNak86EbmtPkp7bxwuU8/3PtZf5nri6PKplxhNvIUsM9/Wwwe/
	 oDao5vJk7tkFJO3fngvV436SI3Uow9j7seeCrImztbp6WcDkGk+0xwexwPhVdU/V8dZyB
	 Yt/0Fzo0Cq+s5612jDfkCldbd0VwD3RNIb/JvHIRzYUk4OPj5gwqO4dcoj8fezr6Zrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720935;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mX6FBL5yPVoICV9/L+npcVkYskMxoS8FsmEaGqqLZ6I=;
	b=5GK1za2/k3bhTPdcdJ6TNuEdi/3W/wDYIyXzkoaqz8/kqsUPOj5lBbLWeP8cm466lkFn
	 r25rgjT6+W/2/Qqfud3rhrncJoNRAkUWEyaU+lr8lEekRKNOq3xIKETvtA8VS1mj1whmL
	 63CGWUJAS+cFJPlFgYxYJ8uOpEstspRJKCCjweniDfQ11A6SW8SX42t5fMJlEpu4MT7aQ
	 c3q/duD/rvFc02SHzPmQsX/jdC8A6sHIyqTdMjn45EcYaYOkSFEZMYP3NsnUdtE9ES0z6
	 UW0Pnhb7XdNv3iBvHkKUT8PYZWf/zkFwEGhnEv5POMOS3YIgWkI/r3zGf6qZLqgG/Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhugzk9b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25796606A31D;
	Tue,  8 Dec 2026 09:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhugzk9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2236B1F0092B;
	Tue,  8 Dec 2026 09:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720934;
	bh=mX6FBL5yPVoICV9/L+npcVkYskMxoS8FsmEaGqqLZ6I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nhugzk9bh8ICWnLBsRzRuNxCNuYbqZjm30O6xtGJmtvFMWB4LZviHWbfcH8GpXqzO
	 /1q86lEenwF5AgrqcGMLcawZJchV1iKn55h/PlbJFIc1kb1lGzoYEaBvllKByG6+C6
	 ikfF3hJejpWL+2zzUc9QBGEGWZ3Ehj2ghuseewQraNBB+WbpgEGTlV69pLIyzWTTQD
	 Rw5LQCw+oStwFjMx/ShBhC6WkGcxjvvApRGpoMmsoQKJeNuRf95o1L6ssV9MTu3R8J
	 PYMyN+DqZaXfIMwSu7weOZ+bnKyfIdDHNPrCmzUHRJIkoD+b4EvJtrc/lFH0sbaknD
	 fAt2VEFFN0GoA==
Date: Tue, 8 Dec 2026 10:08:49 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Carlos Maiolino <cem@kernel.org>, 
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com, Christian Brauner <brauner@kernel.org>, 
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 08/23] xfs: introduce fsverity on-disk
 changes
Message-ID: <axfFY9_ahsiRNOk9@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-9-aalbersh@kernel.org>
 <sashiko-outbox-254906@kernel.org>
 <20261208072215.GC29145@lst.de>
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
In-Reply-To: <20261208072215.GC29145@lst.de>

On 2026-12-08 08:22:15, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 07:38:16PM +0000, sashiko-bot@kernel.org wrote:
> > > -	inode->i_flags &= ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
> > > +	inode->i_flags &=
> > > +		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
> > >  	inode->i_flags |= flags;
> > >  }
> > 
> > [Severity: High]
> > Can clearing S_VERITY in inode->i_flags before re-setting it open a window
> > where concurrent readers observe IS_VERITY(inode) as false on a live verity
> > inode?
> > 
> > An unprivileged file owner can invoke FS_IOC_SETFLAGS on a verity-enabled
> > file, reaching xfs_diflags_to_iflags(ip, false) while open() checks
> > IS_VERITY(inode) without holding the inode lock:
> 
> Yeah.  This is a more of a pre-existing issue as I would not vouch for
> no unlocked checks for the other flags, but using a local variable
> instead of the read-modify on the live inode does sound like a sensible
> prep patch here.
> 
> > Updating inode->i_flags via inode_set_flags() and leaving S_VERITY out of the
> > clear mask (like S_DAX) would prevent the transient clear and preserve the
> > required ordering.
> 
> Or using the helpers, although I find the semantics a bit confusing.
> 

I don't think only local var is going to help here, we either still
want to initialize it with inode flags or use inode_set_flags() with
right mask.

So, I think this needs local var + inode_set_flags() + helper
to strip S_VERITY.

-- 
- Andrey
