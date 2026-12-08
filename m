Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721438;
	b=xLnd9FpqM7sjmpb5htMA4cHpYvVfzGwckWxGVmHLwvmhxoZs5mvDQVCuEKBnzefvbcve
	 ZpNZuLOJVwN/PneB18raKDusC2efNQd52Z/omgTEd6cO5q/IhmSJUsjo0D0Rd71Yg7wuF
	 PA1q3MBbFvwXQWGEx+FuODKDbDcNi65hD/n0mEwBj2s3ZlIuZ9IR3yvdFO9PxFTY+jzNO
	 uqtuYcnuzyn3BJoSpeowuuubuQTNDeU9+4eOB31YOx7ALBk684WnX0vUBVutO4ye9GPmH
	 JrgIgLOWNRNZDAG4bluwxowGDP5PRpcP2qdSLWPvOVQF2ogvyFIXWlDYRnZWdlcUbiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721438;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=dWItG81qbn4J2nSOO9YOuAscbZgYQvdhbX+7z4BASdg=;
	b=kZiaW64LoeBBjFsmVTqIDkr0Wafoml3ypR9tAsrR3zK4coVxtHXYqsk1UxxGo8epJ2pu
	 rW8KwgrIX1dvdLePDJ4iilYBl7t5coiHOWMIcz0c3Qo8UAV0LhKRs2gYgzEPbql5Hdrzf
	 ranTfsJDCOQP26SzmFUGQY2Jy5OvPwLVhsbtV1hI0YkY5g6uuBPmdvQuKlpyE5WZn7tK7
	 zlTF6sljE9d5hOekbPdVtwNvM5chl61Ob9WfKKWeWFcD5YEobuer4i7uF0v5PDooVW0bV
	 U2wXZHPfueYZgF1pDvsi97R5FOvWDF/lpLug/zU/mEtiMylQdtP92fZNMPhG1w0VS+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67348606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 09:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67348606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id EA55D68CFE; Tue,  8 Dec 2026 10:17:14 +0100 (CET)
Date: Tue, 8 Dec 2026 10:17:14 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com,
	Christian Brauner <brauner@kernel.org>, dsterba@suse.cz,
	tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v21 08/23] xfs: introduce fsverity on-disk
 changes
Message-ID: <20261208091714.GA1765@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-9-aalbersh@kernel.org> <sashiko-outbox-254906@kernel.org> <20261208072215.GC29145@lst.de> <axfFY9_ahsiRNOk9@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axfFY9_ahsiRNOk9@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 10:08:49AM +0100, Andrey Albershteyn wrote:
> > Or using the helpers, although I find the semantics a bit confusing.
> > 
> 
> I don't think only local var is going to help here, we either still
> want to initialize it with inode flags or use inode_set_flags() with
> right mask.
> 
> So, I think this needs local var + inode_set_flags() + helper
> to strip S_VERITY.

Sounds good.
