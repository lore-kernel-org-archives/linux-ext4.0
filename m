Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321478;
	b=uLvY42fAU2+uZqit5pVZwN5DlIuR9rM3meIPm2YT0lPYs6Vc9cTNU+/xTcxaCTNhHLq1
	 u9tF/0texv1205/js0+dubZQ/cHfl40JfLl2+0ssj9iPTDp5/5sGB1RUU71A2tUK7nts2
	 7j8U48EJdDFgwWG9VMjS7rGdGC81fx1nypKlP1ZMoRm0YHfJNrs6Z1CJ/jHkOpPLf2fpg
	 oTnneGozen70WbxkEpQ6ea/25dcfx3pIzQbzX5M+B4Dr4OGrOn2Um06iH+PQLUIs5Jfl9
	 58yzQNsee00XBwPmUopQ8kBrrwURD+PdTGoHQ5+NOpVjQ2DckxSyzTYvA0jb5Hig+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321478;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=HbYPVpvrq14m0jevo57x47j1rmpygoHDNK4uUMB1xow=;
	b=ocKvRIbEGcvydc5kpK3qPM/xp0IrJOQVD8fFx7GEDYnp5BEkvO1GEGLnAXxfuhAjaNpk
	 B4tL85pKDPmeP3YqWA05Q1aZn7JpDboOa+k4PI2uF5JHLSCsr8/CcJzApsKkM+RhmVPnx
	 D5Ev5WSe1EyJvvlh99c//9/B0xSh5oZgHennlUxcSg5uww6ag8dBj0+3fA4IACR9OQM3I
	 5zSfPNelUeXnXofdXqSr2N4ABvByrzNfjO4f7eEThAsLx4l5XSpSBuAw7HYpOZV5U1BGW
	 +3OdiYkNOZvlG9rQt42dFN/A/HcHfcpznpO/dDjcEScslW07Oc7uFHO1GXxzEQQRSiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642EE606A31F;
	Tue, 15 Dec 2026 07:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 642EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 78A1968D16; Tue, 15 Dec 2026 08:57:46 +0100 (CET)
Date: Tue, 15 Dec 2026 08:57:46 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
Message-ID: <20261215075746.GA26944@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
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
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

What tree is this against?  Against both mainline and linux-next
I get git-am failing due to fuzz on the ext4 patch, and then an
outright misapply on the gfs2 one.

