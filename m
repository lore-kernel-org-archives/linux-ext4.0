Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715178;
	b=Y4d3kQ2bcOpr7RBgACwXUDgJ5YvuTrWm5HmSov6m+E2ukNkwg1CLnCIrqZCLKhzLw+IW
	 Bxyf1tKYjTZw34+CiWQwz+evM+39wkL1WmR8q48vqJAH4+oXTGACuG2R9H0dPERy6ZCeP
	 LZ1QAqgHCUyw8g6/cIom6vtAAG6Lg+mdIIUMM9q0q3rmNgqLtfCuvOg7Ew1gLrKmsvHwU
	 04zUN3KXt2ZF4SR391E9hTfIS9uIj8N/ZcflI4iRyxspLhnj6U2Hk6iKwLHrYVk9ah7ht
	 nH1Ns8tz0Q86l8gIT3Ovw//kGsRYxDMOdgyTXbq+dbf1Imz3dkycUWl9gHBt9eP+qXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715178;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OffQMg/i6JwbOrgKQr7wgRA9grF+B+m+ADCL7tBcc6w=;
	b=eu5iTQWUfhtxkEMyaelGobmpFYRASVzGUm4cPRtllr32Dxq04WqRvya8wwVgGTyNDpey
	 YXzWO9u8jVRh7B5fu+/jaYqC5tyFjRX6pll9ukpINOggAUVf3f6qXfcNQtXS/9jB3r7Hi
	 DioL0jmmxFJC+j3z5yvjQsVJoNN25nFnrf4QZaOeEKuN60KuhEmfzbCFkBnqRWM7a+Etm
	 oboGWGfdM/wxacMwaR2yGXqEX05fiuREuG6BUvCm8tR6PnWd7+JT6aNqXc00fcJdqi9OO
	 vb7DJDJU5MIloFs3YXPNXOo+lj1Bbo1Mccc98CbdjKyiA3vrGcdiVM6o3l8zj7Syvng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1312606A334
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1312606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 63ED068CFE; Tue,  8 Dec 2026 08:32:52 +0100 (CET)
Date: Tue, 8 Dec 2026 08:32:51 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com,
	Christian Brauner <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 11/23] xfs: don't report dio_mem_align
 and dio_offset_align for fsverity files
Message-ID: <20261208073251.GA29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-12-aalbersh@kernel.org> <sashiko-outbox-255023@kernel.org>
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
In-Reply-To: <sashiko-outbox-255023@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 08:30:59PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should atomic write reporting also exclude fs-verity files?

I guess we could throw in the additional check, but given that direct
I/O isn't supported to start with, it feels at best like polishing.

Note that ext4 does report atomic limits for fsverity inodes as well,
so maybe the best is to change this in a follow up series for both.

