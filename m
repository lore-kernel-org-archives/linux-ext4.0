Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951850;
	b=LuHC9AXVBK1fYKM4TavyeLSBCle2L+Q3cf5rb2mXJN12fxs+piVjT9dQ1Tjf/aTjo5CB
	 ezrZiWhcoL2bd0MUHXNHd6NZMPV46H5kiu40VQWhjRFlxO43p++jKmocOOW9gjSWF7ew+
	 ER6ekaNwt1AIAcE996qVnWSgD1Rtn2YMUfNW7WDKWUh3k+nGynPIF/YxhKmI2XwN65AzZ
	 qeOQdWpyfSVEOAokTB3e2/2deB9l9yWDdx8RYfoKC0no7VU3O8HtPd0Uz3n4Zbsxzz79m
	 k3OX8ZZu/3yR1CYLMGCp1W05r/2ssWtPSgAnhBJCE61MQ2qgSTJ6RBinG6THk8RyhYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951850;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=5RGtoiUmgNdqRo1eN2VLpFfsyEbKsLmRCgCRiK9uif8=;
	b=USEu/xGLI3BpvKfM4+MD5zpyWwLe5mthBB+aD9N4uK659VVprpP2pADRZVc8fSGr1tTr
	 UZQSNRTEUD2onEs7YaL9Qz5zcduwlBvhmJ2OdTlIaIpFwFNsqbSD+DaaA2zA4VnpObpHA
	 mNzxKOmEx/mqQNA0/kAMDPrhBimoTZHM+wgjY3bDfIY1rfdC2gCDNmt3HfM90stlB/BqM
	 8y2ppsJA2AtsnSb0xksmaRriD3ejxzda1HN6XjvMwvbsTEHF/sIHb9UAaKnOysI89wOM4
	 6g3tFb/3a3cF/P8P5HvkuIo406tKjSe3iTI4QYvEf+dVS4bnzJhM4PxcNGdaEf2OKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="C0b/uv+A";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED85D606A333;
	Tue, 22 Dec 2026 15:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED85D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C0b/uv+A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=5RGtoiUmgNdqRo1eN2VLpFfsyEbKsLmRCgCRiK9uif8=; b=C0b/uv+AvClZzeWPMWEH0j9O3a
	FMwUjaVGDKdJAQ1E52U2BmBQIBeoTevvEWB+vGmYuL2xJpTi3ozkjjVNd+k9CnDAclTyqAa246iv8
	2GRr08LWx6WRUygCb65wuCTQHbAzscm4d3EHdoH3O14GG3UQOmDYNWb6JP+wBT+GDxBGspOABWHr7
	IXUv9wVUe0hBhjbWXUDfgu5pK1B6uycFYKTM0W67AyZdKVNECb0dBhX7hKaEOQVZApzDEencXldca
	YAdlqvh38IGtSRMPTAjKEAyrkEFjQ1lJOJz/99mKpbNqW8mvhgmTNEVUoJkwWSvjNqBgA/j1XVJje
	keg8X7aA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1PN-0000000Au5u-1xHr;
	Tue, 22 Dec 2026 15:04:09 +0000
Date: Tue, 22 Dec 2026 07:04:09 -0800
From: Christoph Hellwig <hch@infradead.org>
To: shaos <shawnq1@163.com>
Cc: fstests@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>,
	linux-ext4@vger.kernel.org, fsverity@lists.linux.dev
Subject: Re: [PATCH] generic/574: test mixed sparse-hole fs-verity reads
Message-ID: <ayqRaeYO5XWm5URT@infradead.org>
References: <20261222111536.216666-1-shawnq1@163.com>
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
In-Reply-To: <20261222111536.216666-1-shawnq1@163.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 22, 2026 at 11:15:36AM +0000, shaos wrote:
> +# Exercise ext4's multi-block folio read paths on 4K-page systems.
> +if [[ $FSTYP == ext4 ]] && (( $(_get_page_size) > 1024 )); then
> +	MKFS_OPTIONS="$MKFS_OPTIONS -b 1024"
> +fi

No, these kinds of hacks to not belong into common tests.  We want
to test the same thing also for other file systems, and passing
MKFS_OPTIONS that force 1k blocks should already test this.

