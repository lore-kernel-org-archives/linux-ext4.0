Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373344;
	b=5EZtI4gkvMBrrVsSWNFhUaURVKxdUxRNEhu3AyrcXLk7tgAL7kSE9PZndBdgt6qVLd3D
	 q5gMVCtNHukETyxYacfWE0zxFNrGd5DF8IH/4atkhTCQasbJLD2WBFeJnlE5zx2xc2fw1
	 J+XXva3i9LW0KffnN3TLGeUc6nrXqInzHjO3cPq1vTaHgNclto6ZZ/tHRuBfn3I0iQVRI
	 J18qO715OdfpDyR9hsE+bHsWSOaxvgsmmcNTzWXh+Zr/UXQhdQ46aNOg5AWHJ+wQ217sA
	 l1NZZjHKDZSf8pRaTHMQmCiagpgoM/x+CAft87JdqZIxyAEAw9hfU/bcIhJDxoQQYiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373344;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=bms8o4Ku3QO0JoDiTXv8hwvhTcwHYfZaGFPj0VmLMTQ=;
	b=4fGPFP/XVy09cmp0Cjac4mvvSpujU+LP9pSOd1W0FQ1ye2eJ+kQPr8I1TV6qNlMAP2Yg
	 8O6JziIkPWOiEPTykAe82fnYSoMVaeL/tJA1C4NsHerUomdLBeaA1z7HzRPPqYFPMiTam
	 VtKqHOhYdfxZZj7OZGRiFX60lesdQseHTl0fRB/E7qNe9MwktR34fy0qSu6JHQddwQ+Dx
	 J6oRgtQkPJ+a0BO9C5v5EU2+DD8cmkJD9tPHQ7t7vbe3fpAiGaI0wuuYnLlij3hkDyE4J
	 g2NC0pPAZxpXpEzKb/Pi3vr0iceei6sznkFtGeiNglahPfrXZ3/vZhUa8Mg6iM5/ayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C491606A32C
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 08:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C491606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E9A3568B05; Fri,  4 Dec 2026 09:35:40 +0100 (CET)
Date: Fri, 4 Dec 2026 09:35:40 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	"Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [PATCH v20 15/23] xfs: add XFS_BMAPI_UNWRITTEN to unmap
 unwritten extents in __xfs_bunmapi()
Message-ID: <20261204083540.GE18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-16-aalbersh@kernel.org> <sashiko-outbox-246296@kernel.org>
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
In-Reply-To: <sashiko-outbox-246296@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 02, 2026 at 05:09:18PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should skipped written extents count against nexts?
> 
> Jumping to skip falls through into nodelete and increments extno even
> though the extent was not modified:

We can safely skip them, although not skipping them isn't really a bug,
just less optimal code.  So if we can fix this easily, it would be good
to not account them.

