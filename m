Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714343;
	b=bfHL4Nd247M8r+JQfuLi6bZJDJrDEaLNkv5F0hNWhxWDZ93kioyG9Y2RGB3677bVUfwv
	 HNooRf8uuykA+i+5FzzDKm1KshRcpoIRerhUZUZ9/oST/GXuGV7fWGPA44ePRUdSPjIx/
	 ErTB8oCDsTfWbTJ/U9hGa7scxy3NtfRWek1urQn7JkTe8SKcotcOjuW/2auIaGvgofV+y
	 2AnKAUb60hqgxlq4YzK/IJkGVCqk5WlX2R7JPBhS940Lygp4m8uV8U+En+YkMz6yGPv7E
	 grKoz0eyyFr5j0M0ud4c9i0iCmW+Oy9L+aKMzgWy4/0uNfFKjX/jy49moRkAv1X1PMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714343;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=f7KIv2LivnOVAmS/BOzM6XWWYr+S4/LBrP31W9vzYsw=;
	b=Xfr6Gq7fdk4VLnp4W+ubgvxaA6QLAfOuqtHfMl3qqC5QJ6fN/gUvDvIjCjzfqZDEtYK+
	 lEwD4wib60dNqwJYspmToSJv+m8eKMU/GUcLhQGqIZag8INemo3XIJwDKEg6oA02HRSIg
	 gVM4BLKbNFyECaikDy1vBR/5B+o0on5xyJj7XnR0Z5ZQxeGsfrqv7WLeHKk14MQbrqxeg
	 EmaFL+9UhbPGAqtN5CQc14AkeUR+Vw7o6pxtq5DTiJbo1iICOjQJmN0cdxOdHUkhGd6/W
	 ywJ80HxqHn/AOIpWFf3LvKLmdmoKZnk4UEO9SPzYJER/AfDjsjLHT97l2JePoZ7RJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F9A606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0CC9468CFE; Tue,  8 Dec 2026 08:18:51 +0100 (CET)
Date: Tue, 8 Dec 2026 08:18:50 +0100
From: Christoph Hellwig <hch@lst.de>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 03/23] fs,fsverity: add I_VERITY_BUILDING inode
 state flag
Message-ID: <20261208071850.GA29145@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-4-aalbersh@kernel.org> <sashiko-outbox-254754@kernel.org>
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
In-Reply-To: <sashiko-outbox-254754@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 06:39:29PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should I_VERITY_BUILDING also be registered with TRACE_DEFINE_ENUM()?
> 
> I_VERITY_BUILDING is an enum constant in enum inode_state_flags_enum rather
> than a macro, so TP_printk() stringifies it literally in writeback event
> format files.  Without TRACE_DEFINE_ENUM(), userspace parsers such as perf
> and trace-cmd cannot resolve its numeric value or decode the flag.

Yes, it probably should..

