Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373266;
	b=VxyHaiUQkzjrcntqoo0jDO7d0B6gqr7sDHVWpaeHJ8mSvQEcs8q4r2bX1wSbva9T6IwR
	 Yp+3m+zuAhhFAXpa4/aEm6a5eUND3v2oYmwVDWnCpb6+TSYuAaa/Xqa/HaA5xvRw80Dy6
	 aN1fQjXwwOjGWPKXKKiBgrM9Qh6zHxc4HwXlfjjHRR7Yi3xA0MqLqSeil+j20jzDSzUpT
	 Qf5R4XCJNjuhVJfZ6XeVhX+MuONQWwCrp6Cth5aPgu8NdHK7WgDDNyslHZ7ZSmlx8xlyD
	 +m2LxAKIMSOm79XndH/EdvRZCXEKfo23TX1JNiYNAeA2WDGwOtu5i8GACVUDkEJThpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373266;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=uC96Ue9hSAU0NzrvNQZQJvP4YYpvHvUCspmrkcloUMg=;
	b=XGaLREQpdoq9dHs0jvutZffr1t19pNS/ib6+zgZdhlgzOSA8ebnkBwSVeq9oBvBTA9Ec
	 hEll6ZdYOQddzWyTSXwQi8ukkd92Rr0KcjM2A9lLMALvegZW2QrYfyzlrLmg6XYqo2xM3
	 SwS2eD5r8gySZfSXV6Hdpf1DjxOwo5/F1fUf/BzRlPnC4e5SZe5nD/QSdxZgbi4my2dnL
	 JkNC+bO9j2sJyeVcMkCkChqLa3fMQn5xF57G227jiC9MvseRlYtYUZDeAkJkJgzGnoFxV
	 vB2eIDjJ02x64RNDmzLQmNWrAodaQkVOK5IFpbn5OYN0bMp1LMCUlDPlNt5SIDjhQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8F2606A32C
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 08:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4187268B05; Fri,  4 Dec 2026 09:34:22 +0100 (CET)
Date: Fri, 4 Dec 2026 09:34:22 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v20 14/23] xfs: use read ioend for fsverity data
 verification
Message-ID: <20261204083422.GD18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-15-aalbersh@kernel.org> <sashiko-outbox-246315@kernel.org> <axFQy3cj0V7d-xS8@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axFQy3cj0V7d-xS8@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 03, 2026 at 12:25:49PM +0100, Andrey Albershteyn wrote:
> This is quite narrow but seems to be correct, I will move allocation
> before bio submission and pass it in io_private down to completion.

Sounds good.  Except for that the patch looks good to me.

