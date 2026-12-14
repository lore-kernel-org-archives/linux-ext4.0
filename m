Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218290;
	b=1rVPJQyRDQ6MaZ6UgmI489T9luF5ig9tS1PvqpDYLuwnCoUz3c9E1Ax1HzuyV1soZlDl
	 4tfbmhHRHbUuqjE9A1J7QImNxT0Rv66whhzEVeQgLOBnk1+v9ny1bS2YIyHyERrmkng/J
	 dRJzYzgx0CBLOlg2Fvc0o9VET/wWaOhf1+3qGH9ftpCdnu/W+7E21r1bs62OXlrEEdIwP
	 Y8g2peBvG7tR30w0psrPPs7wwlCzKJXMy+iAOphtY2DjuicDsPv6c9EdKr+WaLqofmHmI
	 56GXBYA0xfd4eLSP0fQ/0CV1VdWVgD2r00oXBxJPH7pZJhtox4fH+EeOSCpym9PDWIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oBmVHm25ozvQbG2qFL33grTuEFxC+QEcZtUbE7mt0UI=;
	b=W1ysFUhiwVaWV8hOoLewrJYLGWy51Ggop0tobDQg5OTqjeqCm5qYayUYLe5Oco4Xe0gN
	 a8laKwkxPAihhmFJnB64ZhDnCRbxkeY0lslpG9UONY3GL9O40jfVKJAIBPoIDqLRJIvI7
	 q9Wpo9vZd/kF+prD7Mvwhp7J/Y8VxwFqtarhNQVpClJY6IbeUC9LKx0PjpLsDli3E7afE
	 e6hxI56X+NawGMWtRexGyq7zDoKujTPJYUmGYvFWTSM63J9ovfLxJ5nhC9E2BMZMZzlYe
	 atjH1wQ3dhLkrfFSNnTO+6537Si5xvX8ex/YrKUoIlXEWmKp22tpsjrVrCkJ/vhie9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=C2g7BC51;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF98606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 03:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=C2g7BC51
Received: from macsyma.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BE3I4Qg009644
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 22:18:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797218286; bh=oBmVHm25ozvQbG2qFL33grTuEFxC+QEcZtUbE7mt0UI=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=C2g7BC51GdKF6ywjIqPZ2w3r+buWteVtNY5kZP9MX2o1Y1Qa4q2WU4ePpbY0bEqH5
	 TU4CI6ck6Sv8YzcasJYRmMqUavlgDS406kyikl8sjlVx/OlcCJft1DRjjwwikS4kEh
	 3a6yVy3gEy2P9EnHoJxQZLCRGU0lH8q+jOsjd7mG6MqA8XwsawJlNMoggMSMpNbwsH
	 XU22JyTR9h1r/qMdNsHGO5GIKqvNmFe8Ui5G7smZeWloBMcStjGbEnjIk39Mr3L+SO
	 z1awVzVMF+MSKxPLy9ouNaWz9H8psSDY4ayGn033dq8Ut0s6yLHbaT5BL8YxZ5dxPI
	 HhjWpxIVVRlXg==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 88E832C856DA; Sun, 13 Dec 2026 22:18:04 -0500 (EST)
Date: Sun, 13 Dec 2026 22:18:04 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: Eric Sandeen <sandeen@redhat.com>
Cc: linux-ext4@vger.kernel.org
Subject: Re: [PATCH 0/4] e2fsprogs: blkid: misc fixes
Message-ID: <ax9eUZIpCalC-a9w@mit.edu>
References: <20260924210421.3631790-1-sandeen@redhat.com>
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
In-Reply-To: <20260924210421.3631790-1-sandeen@redhat.com>

On Thu, Sep 24, 2026 at 04:02:44PM -0500, Eric Sandeen wrote:
> This is a series of LLM-scan-inspired fixes to the built-in blkid in
> e2fsprogs. This has been lightly tested against trivial ntfs and exfat
> images with labels, to ensure they are still properly read.

Thanks, applied and on the maint branch.  There were a couple of nits
that my LLM agentic-assisted review found, but they weren't big deals
and my first pass review (where I only used one LLM) missed them, and
so it was already on the maint branch by the time I set up my more
comprehensive review process.

   Remaining nits on maint: three harmless -Wsign-compare warnings
   under gcc-wall-new at probe.c, one 93-column line at probe.c, and
   #10 clamps exFAT labels to sizeof(label->name) = 30 bytes (15
   UTF-16 chars, matching util-linux) whereas the exFAT specification
   limits CharacterCount to 11 UTF-16 chars (22 bytes, followed by 8
   reserved bytes in the 32-byte entry).

Probably not a big deal, unless we decide we want to change the exFAT
label handling in util-linux, but I can't quite bring myself to care.  :-)

Cheers,

						- Ted
