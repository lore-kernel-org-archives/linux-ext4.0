Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321883;
	b=OZuCaO9dPB2uN5MXQfbtgdgiX9e3NLDQqsciesp8ey07loOMecGSJlOpiSAo0rEMlIKq
	 lsqRLovjEJgt/DiyIURCK02IhWAYyeh90/qT5UX53r5cKYxoC8efIun1FT9CsbynyfokV
	 C59yG6VeGhN51ApNoDnK5GdN47XfaleaP7PJOr/51Spglg0f1US+x+sP7cyjFK96VP6/0
	 kxCHQMERK8KAOSYXJxIvNzoiOx1spQ1IHF+sAksW3cvQVxuBcsCy0R1ozg+H2UhyLlVwi
	 fBHzjWBN2uLj5D3PrFI7OMiTSibqtCvgWzNCIzLUJhbis54+D1rc1LiyfxxNRtkNp6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321883;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=7m6GJ0joIArZIOIi9tqLifdEy/tEYDfPt0haTm7DoLk=;
	b=VR2Fhlb7PVu3/b84az206uSnLAtyIVSU0KtCUE0iwXDkH8ryiLl6tMJUxCKs8YowLQya
	 FLNontBhDBtpmEObaYQ4Ui06smvfT+h+dt+robwtqv9uuBZCTMV1ts9BFP8D4kSnTvLQF
	 uto7SkfsVef4BRsrz7/7QUq6aDmrEYOwv+A4vk9XB/OrwKD9paOWU+/jY7Q4P5+jmJ/Zf
	 ku3SGtW9cZhS4dfIx8JytCl8m+kt/AQAzZGvEEaVDyL8wSx+WB2z4gNlC1Wjw3SlTeLPs
	 YrMf9k8QSvyU/4pJ/5r3tcb4LAgLVrsL5VJyRHi/1zx0JHgd169nnLnD6H8BI5PThnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA251606A31F;
	Tue, 15 Dec 2026 08:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA251606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 6D45768D13; Tue, 15 Dec 2026 09:04:39 +0100 (CET)
Date: Tue, 15 Dec 2026 09:04:39 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev, fstests@vger.kernel.org
Subject: Re: [PATCH 9/9] selftests/filesystems: add fiemap tests
Message-ID: <20261215080439.GD26944@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-9-f7b64765130b@kernel.org>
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
In-Reply-To: <20261214-work-fiemap-kbuf-v1-9-f7b64765130b@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Can you please add this to xfstests?  Fragmenting the file system
testing is really the last thing we need, especially with a framework
like the kernel selftests that is barely usable.

