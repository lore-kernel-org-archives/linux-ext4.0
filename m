Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259704;
	b=MBnMMdo+S6Rk3zti0Is0N/Qi7hnzmkdWY607GaXDK6jCy8ZxN9lRoofJzsO9yQwTIZcE
	 oJ+rGf2POOYvs3Iqdje8JL7jixjn65g3RL2TcApGX1h1LVUgJKaGYDeXOlp5NHO0JLVNl
	 f3og4uqVucQjlMnSyd2M2dS6eTFN9qvb+BvECDpdBAvYZGQ2gSdcYPtQwW0WLKi42QOYw
	 mJi47+vtHf5whPI/IRdTAXYMOI4T9+c70LWquEa+8et0h6h4KTi6BqFN87iG7Bb/6kAVH
	 F7p7gw+4rj82HSksjwJyJ9uR3yBHToGka8v+bYwf522prkMZRPg+ci+WtWmvFEYpKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259704;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=9AZqhetEHHG3Z4devy0aaiE8is/jiq21oNRYD7OsRnw=;
	b=tEMDtaYV5IorNYSud9Fea6qfyNCgP6jJgwRaPPKzoNRpbl9eTVKk3rx7JNkRuBCF1y/H
	 J319LhtDYecciwAQyey1CWCIoZU9iC8IRUmMr/qSegrbtC3Om4s58IhGQIYbc2rAD5c9q
	 6COszLgGYwqYLFMQMpny+LXoUyzI1cn1XTSaypnasycxHlOBnD4g8VWv3KdTRQ7Dqvvf4
	 WDTtev2f3CzlvFRpuKzZE12HukzCjuLGym7z7519Z6pURINMlzw1ZoLAuQxrKssAvXOVL
	 69uZsAh/qDQ3DzK570dtHItSwzocqMVqSIp1D0vAscgPQFSL2VtEXxdyOvM+iH2b66g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B40D606AB6A
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 14:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B40D606AB6A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 68D7568C7B; Mon, 14 Dec 2026 15:48:20 +0100 (CET)
Date: Mon, 14 Dec 2026 15:48:20 +0100
From: Christoph Hellwig <hch@lst.de>
To: Eric Biggers <ebiggers@kernel.org>, Theodore Ts'o <tytso@mit.edu>
Cc: fsverity@lists.linux.dev, linux-ext4@vger.kernel.org
Subject: potential ext4 / fsverity deadlock?
Message-ID: <20261214144820.GA2142@lst.de>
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
User-Agent: Mutt/1.5.17 (2007-11-01)

Hi all,

ext4 keeps the bio for reading from fsverity files allocated over the
call to fsverity_verify_bio, which could recourse into ->read_folio
and allocate a bio from the same fs_bio_set pool as the data read,
and thus deadlock.  I think we'll need a separate bio pool for one
of them to avoid this.
