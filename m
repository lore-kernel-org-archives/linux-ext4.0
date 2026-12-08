Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714714;
	b=gk8WAIdh2Q9i5KiAFs/hDoJZXZHcGRRzWHCRD5+jErgvlMjOd6vw/XCfj9F9itrKuQli
	 xRZSedLybRrkN1vHYjT2zL8cNttb2xobX7FqXd4uddl3qCibo8oqroAgrtKfZzKjh6H+q
	 BqxND+AXOvtzxK/SV7G7M5xCt1MxWe4Tul972N19J4oJZeyAuyLufpUgte6bj9j396t+9
	 q1S8pSgvs4HC9YsyxZ+DCK/wsjD+vWlzv3ARmX2+AQxRWHEQRPUfHV1NWm6TsbwSLQ8f/
	 wdJ7ep/aJJKfJu9jiyVCcKxLwT+Oa24pwh4EF9tZUccZQVzU+1JoyBo/Zhtahg5Y1Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714714;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=/hmCMWWQ3UJDJs2XB6aF6jOItFxPSlYqKN1C/KgDQFI=;
	b=cE31/SamDYZm3fcsbUMJjahSd7XLaaYlAMQ9tsQe14fjndUToQtCs7dRHX16gJez3Avh
	 31RiNpCw56wF3LtSEJZEW0hC7GVzYMfS0uWpdyCIrZU8m5eLs30Wp+vzwDd4bMx9FdGUd
	 M8igXK4yNTWaz07fRvSz0igrjTqvry+htZdSC58WIUd1NqaYIAgJr8tXEcprCD/QBynaH
	 K9b8ZlImeJYVoFTE1keNQlngkmgEJSEOcitljZ/+yWAItN9JrSyYKgCe/nyjuIqF5PaF/
	 6GehJWyiifKGywzPeVKygiS1Pz/nAj+mIKVa5HwYm86QoTdm+FtiGTRWPyF+zWX+8NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E50606A32F
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E50606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D0F4A68CFE; Tue,  8 Dec 2026 08:25:08 +0100 (CET)
Date: Tue, 8 Dec 2026 08:25:08 +0100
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
Subject: Re: [f2fs-dev] [PATCH v21 10/23] xfs: disable direct read path for
 fs-verity files
Message-ID: <20261208072508.GD29145@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-11-aalbersh@kernel.org> <sashiko-outbox-254991@kernel.org>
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
In-Reply-To: <sashiko-outbox-254991@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 08:16:41PM +0000, sashiko-bot@kernel.org wrote:
> 
> [Severity: Medium]
> Should this check fsverity_is_building() as well as fsverity_active() (both
> here and in xfs_file_read_iter())?

I guess yes.

> [Severity: Low]
> Could this guard fsverity_active(inode) with (iocb->ki_flags & IOCB_DIRECT)?
> 
> When CONFIG_FS_VERITY is enabled, fsverity_active() executes a full
> smp_mb() whenever S_VERITY is set, so checking it unconditionally adds an
> unnecessary memory barrier to every buffered read of an fs-verity file.

I don't really see the point in avoiding a memory barrier for reads
of fsverity protected files..

