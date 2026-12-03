Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290550;
	b=1lk8hqJye5kkJOX1tua0M+Xd9bYRUeh5P9vLiUfoqJfXg75m+hjU3oYOZFu695N5urlG
	 E8vb8UEOVRVRjgrZ3bIu/jLtb9uiwpi7smBJXBfdsimfTVMAznsVDoiQJNewuFYafeyvR
	 vDvq11Fv+6M/6zrrJpGNpY0JCcAbMxLvJW7CoRvlvHQ40u3XoRalQ1kt6tRiuHrRHhlis
	 rYXMK6n1nZFjmtm9+XPLpy2icopYZ8F6sfQa2LfzhB0BReK0jkiaB3qX4yJKyLDgH1Pgu
	 3r2vHHvZ9QurOtz0tyEqXC7DEldV68HtjITRiATIoL2xtIPah97y++8IDC4lgsE6OtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290550;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=PRWNNEb55mEWsJ/YgkSGcQYDhCahAsRHPXwK/lYQrJs=;
	b=YmBd+kjILD8IPsBYVESBLUzEiRibPb2rIwKwgfR6WciWAQ0Oglb6mgjet0lUon1in60C
	 usnxcGbiU6OiD+xWqEYCVnzSGNL7Whc5rZVZlkJEhrnQbG3U4CkWnYelBIe94dwwsUowz
	 WnKXAto0KZLPIeDkHI7X+m14gHmlJF0KISsRJDrO0ltYa8LpzRoY2Xaai05nHqx0gHYWr
	 li28tevFYoybdIQ+Z0b0+5So0KUx3rEYtxjzCIsV9r1sPewii435CgiaLtsept/NZ7+yJ
	 rOH0wyHPJyHvOl7GTaPNsu3vpm/DVgAgtQrLrpiKYvOjUpB4NVuyYbvH/j79GL0hEZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jFBOvO2N;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB52A606A322;
	Thu,  3 Dec 2026 09:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB52A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jFBOvO2N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=PRWNNEb55mEWsJ/YgkSGcQYDhCahAsRHPXwK/lYQrJs=; b=jFBOvO2Nps17cxXy6D50gP4XcL
	9tU+yyXwFsGX2hDeualFY1c2zmdASquiCIsOHQnC12ruCi4be5YFftWusCOdTknAKmnDFheSc+fCq
	qb8uJt9COLq+F8VJvGinz6QbSRc2GZtSQO+VSUkoCpah2OMvIkb8esST60pmBgp28gdbr0nvVJOLU
	CmrOJ6gx2VWEM08sTB09MglWmdf7YyJdc/obW6jQIkbtrf1QkLK8WuKsgB0dyBDYgHkWMjXemzO/3
	wUnV8hPxxirWVOzQDGcq4vs6+Oa+XPNFu9JI59OUMa1JdpjlfKYd9tuV2Wf+szfwoElpQbmE4AqxJ
	hAgEuXfw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3EC-0000000E1BB-1Pkb;
	Thu, 03 Dec 2026 09:35:48 +0000
Date: Thu, 3 Dec 2026 01:35:48 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Ding Feng <dingf3ng@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ext4: apply RLIMIT_FSIZE to FALLOC_FL_INSERT_RANGE
Message-ID: <axE39J-fbw36m3S8@infradead.org>
References: <20261203052448.53714-1-dingf3ng@gmail.com>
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
In-Reply-To: <20261203052448.53714-1-dingf3ng@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Thu, Dec 03, 2026 at 01:24:48PM +0800, Ding Feng wrote:
> Reproducer, run as ./insert_range /mnt/ext4/file. With this patch ext4
> gives EFBIG and keeps the size at 4096, like XFS; an insert with no
> limit still succeeds.

Can you add this to xfstests?

