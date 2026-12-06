Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585716;
	b=zkQ9ZboNr+bBSH1le+utUIXOes8cusXPBnWmlabM8UCagh9/SZp7A92YOjl2WsZESNjO
	 nJB577zzh93r08lUApsSwKxkY8+mpdaXGBAee+3E/nOlohSF37xHUlgfnNT0Ia4IbZluA
	 P3Vi0tsPAnbQvMs0QpB0wAHMpDHCyp5TdEeZUhHhrkVCEpjZuTeb+t8+ulKp5ML/FKeRk
	 zY3I4PaVUX1e9FH5u1UJhEMJRxLAHQuvVZRF0gFfKe9EV9yhelaBWrDczJukm5WFyUu1y
	 05JcIqPLJyy4GdwMsMh6mzkK1vwJdQvr+0qXPOM1jFsTq1SAb6NwO+0cqkGckneus/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=K8rjBOgKiKfmvqdzCcs9bB6AqamJobmnWts3Rr6/LNw=;
	b=rLnJ6CUeWn08SKWxiZ1cdXCmM25NAPhGzk5dSF4IeO0IfEfcSygfH1rWJ3Xots5//rTQ
	 NjYluWxUWcARDfkCVINqMJKHriNS3DTwskJmnSEcEpB2J7JiOzcFHZ4y4zNn17UbM08nv
	 GupSG1lzWUWWEE1Vp60Lgs9ve6b6zIKrJfo2S3qPJAzVM30j0R5bgplzYVd9egEYCGfJo
	 GhLiZuiI13iCyFxc62DZNywbkH/TU/7FK7FveR1tmoKE093X2qEGwjYo1C2ypNGiGscpG
	 tjt44m7EWfAA1usi6XvEG/xLnBIK6Hs1p2dwLJtV/eSQWzHKU+KhP3RE5iqxw03sb9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=i3t0SpVy;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2B4606A31F
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 19:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=i3t0SpVy
Received: from macsyma.thunk.org (pool-173-48-102-184.bstnma.fios.verizon.net [173.48.102.184])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6B6JXnMw029815
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 6 Dec 2026 14:33:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1796585633; bh=K8rjBOgKiKfmvqdzCcs9bB6AqamJobmnWts3Rr6/LNw=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=i3t0SpVyGEWhD+BqYqo9HcLlo003lLv5HroC9fBkE2WR2hjCGNo0lI5x3i/B+sAAT
	 KXTYc7mRAF8Cw6rhmpo6uureV6gtMhWNQBO3QZvqj6Sf9GveSOr8YrfFmlge43p9JC
	 QRmSAF+aIWrv5vHOMwpHxTgsfsdrVQqeQ7Tu31iU4GAfEo6ZtbqDIPVb/XM1QufUWs
	 hXmR+Xc8gEk8MhiChKGGVxVJCgtz4aFPke1sLr9TLNRbmHcdrG9LTDtCqjic1GBn6l
	 1SiU9p9YxBT/8c+vm45v8n0p1/SpecR2qagV/lBNE/E8rvy9qPdCmGWl+/HH8UBv6T
	 h3utULdenSfGw==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 60BCC2B46D73; Sun,  6 Dec 2026 14:33:49 -0500 (EST)
Date: Sun, 6 Dec 2026 14:33:49 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: linux-ext4@vger.kernel.org, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        Ojaswin Mujoo <ojaswin@linux.ibm.com>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Zhang Yi <yi.zhang@huawei.com>, linux-kernel@vger.kernel.org,
        Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] ext4: check dot and dotdot of the htree root before
 readdir uses them
Message-ID: <axW2tY-HL3xuDjPB@mit.edu>
References: <ext4-htree-dotdot.20261206@iiitd.ac.in>
 <20261206130012.1327058-1-piyus@iiitd.ac.in>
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
In-Reply-To: <20261206130012.1327058-1-piyus@iiitd.ac.in>

There is a large amount noise with syzkaller created bullsh*t failures
(which we consider super low priority, BTW --- see [1] for more
details) which results from messing with '.' and the '..' directory
entries.

[1] https://docs.kernel.org/process/threat-model.html

So I think we should be a bit more strict, namely:

 1. We require that '.' and '..' must be the first two directory
    entries in the directory (in that order). and they must fit in the
    first directory block.
 2. If there are any other '.' or '..' directory anywhere else in the
    directory, which because of (1) means they are duplicate entries.
    we also declare the file system corrupted.

Directories which violate these two rules should never exist in the
real world (and syzkaller fuzzers are not the real world), so adding
changes to e2fsck and the ext4 kernel driver to enforce these rules
shouldn't be problmatic.

This also becomes easier for us to validate up front, and should
reduce significantly a large number of syzbot and security researcher
breathlessly reporting BUG!  BUG!  BUG! (while ignoring the kernel
security threat model[1]).

What do folks think?

					- Ted

P.S.  This was discussed at last week's ext4 weekly video chat; this
is just an e-mail confirming the direction that we are planning to
move into.  Anyone who has any concerns, please let us know ASAP.   Thanks!!
