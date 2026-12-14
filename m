Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257892;
	b=bu1riA07NZrauiklPyxM76m55gOM8uSLe0gFO0KJXfeCsVtqUWh1yLWwqPcrHGJolLj6
	 TQaVPiOcC3VPPkWDkM4Dd2H008M4AtEQ7fPOiGMxTDzx42b8+C8HrHOv3RQ2/cNfFs3cc
	 qLPXwPYGyzDasjcrvhJev1bNOx+v8nnOSY8g3y92FknuVVpf21IcK1iO4h8gpPCqJDxag
	 t/FqRdoFibRU/EE+JRQ4otNq3MQM68t8z3iHUbfTOL6JbGZBi26inPLHS/m4lOL6b5Q6Z
	 rUTbk8n9CPAdoGJxX9LBzed/NZVWZtHHh8Rum4NB/MXSkrAamEWw+wh+hq1ZhBWP9+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257892;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=0D5XM0wx8NFB2CeP9cI48dsCt1nlszOVfcJ/cmT/ycg=;
	b=KJzecWB7nCNckJlr1uFBmGs5bUDeOT36dvgpOkzAC8uyjhsTrestdj1zKY8ygQ097crp
	 eIRHiRP2pC5M4Xonfg+Pa/OaF1yZCvAfABQhI2XEml596TJGjL38Twp2wCpyjuXo0ZIWY
	 FkpZMBxyiX6u3pE4ujCp9WkvkfCAzXUihXpz+z8Q479VF5/lA/qygDyUTAEK66wr4oCGg
	 WSjSCeIwfldsTUCEv/OiqfEALhpsDj7SgmxwQ2Yh205FWvUMMI3eW/yt5t/48ypmlsvV5
	 Z5CcHcH4PEIMqVF/YjMQ6DJ+Xmo05FUiii3BKqn6dZyQBufqZRRbqXc5yDUtAaJGmsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8B3606A684
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 14:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8B3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B01E068C7B; Mon, 14 Dec 2026 15:18:06 +0100 (CET)
Date: Mon, 14 Dec 2026 15:18:06 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
Message-ID: <20261214141806.GA32380@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-13-aalbersh@kernel.org> <sashiko-outbox-264764@kernel.org> <20261214074759.GE8589@lst.de> <ax_HDrws2kG5qDfv@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <ax_HDrws2kG5qDfv@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 12:25:53PM +0100, Andrey Albershteyn wrote:
> hmm not sure I'm following, why do we want xfs-controlled constant?
> 
> The XFS_FSVERITY_LARGEST_FILE_FSB() is runtime check - how big of a
> file we can open while having enough page cache space for merkle
> tree to fit.
> 
> The XFS_FSVERITY_MAX_DI_SIZE is the largest file size XFS supports
> on-disk for fsverity. We can have it on-disk, we know that it's not
> corrupt, but we can not open it (due to first constant).
> 
> The first one is 64-bit/32-bit guard for page cache, what we can fit
> in there. This one don't need to be in xfs_format.h, it can be
> moved out from libxfs.

Oh, ok.  I thought it was the on-disk limit.  If it is just an in-memory
limit, the sashiko suggestion to move it out of xfs_format.h makes
perfect sense.

