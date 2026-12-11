Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969473;
	b=cuBK8HsC2jOWisGFnpuNY/TFrjrGldAc5ygGCH2Jih00FY/rb8n23WpqhRAnWQc0D/Au
	 AcGxVwVPbLGibLAx0FsTMbnV0uCAu94o3FDYjWzxJfIPzBWiJ+nSA/fehkCEJhpJM2fD+
	 R2cTpkwjI6HFOAjygyH0rpLGoy2lQL7fIFoK/A4zb9WKNzHyVpgWD3BqMHfKFEmqSsKfT
	 Nsdv3FQC0EdQ2S867iL99e9ra+nkGjAKmc6XIOAvNnZ/2rwfOiNVSSGteeLlgqwq2JdXZ
	 fHvDrZ/dwJjl30qNYIf7kbOeLZSHRyJQLzrQFowlhQ93xHPqpybMyo2jLKFYZP3xZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969473;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-SRS-Rewrite;
	bh=DGKjageS2Ltztd5zhOwFFUPKHpM4hXRnyfRR44MrpzE=;
	b=BoX6sEQEt7A29LBD0RDbTTGmYK9hiP1sKSGE0nk+AFad45LZNKzqngSV7dI2lSFCcN7e
	 caSLknImmQXpfd9P0TKAeGyE8kW4WBGs++BaUe6BgP33YJR2nWrj21ydbUFYs3Eae/G5n
	 cOwfdoohnWwYAyFJ1tt0udlpW7CHjp1j0SsNkKnumVRika51dQCVSGmxQjeMnCAkAr546
	 gTZKDZtXKU/sGXFVEYUgd+Ry1l51pPM1y/26UF5FrJUcgK/cDUbpCIei0DNnn2AkfVf0q
	 abAtvUf3HGvD9RXmdAD9kyYX/5K2NlMPSLTPZAkDLkQ9lFHDKVKK7WKh8jPVvRExsrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fD+0VKxQ;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FC5606A68E;
	Fri, 11 Dec 2026 06:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FC5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fD+0VKxQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:To:From:Date:Sender:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=DGKjageS2Ltztd5zhOwFFUPKHpM4hXRnyfRR44MrpzE=; b=fD+0VKxQjNJSBWz3lyYRAsWe4Q
	bQRA/mHc4JtJJ2Z7FMxD9H7ZKMSRwEtVuhQEVaiUX4i8hoZtvpPLqD8/vixdT3r94eXANgT3+k2we
	0MFjqvQvjK2xZ/4KMHb4nzghb7bdFAeYifc63U8jU11W9XU/7WSDPzdj+GyOX+3tKl28Sy159aVyh
	mGMn/rV9MsLFwu3GfeSrgt5Ia2PG5cCjq+qT1Gd7RXFMs/IKnXnyLLO+Vsroy6GipjO+Css+tnlkr
	B9e+/TEgevls6McYCNZQLa5hyI9HuvPJlyou6m4kPemNAMxniGcOapgxtvRM1NG8UIpAsDectAY/g
	zBGcJqIQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtqa-0000000HOS0-10LV;
	Fri, 11 Dec 2026 06:11:12 +0000
Date: Thu, 10 Dec 2026 22:11:12 -0800
From: Christoph Hellwig <hch@infradead.org>
To: fstests@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH 0/4] check: add --loop* family options for repeating
 tests
Message-ID: <axuUAJCU3w3puMox@infradead.org>
References: <20261110170920.3302511-1-zlang@kernel.org>
 <axb8X6xo7IPmBN2y@zlang-mailbox>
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
In-Reply-To: <axb8X6xo7IPmBN2y@zlang-mailbox>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 08, 2026 at 02:48:26AM +0800, Zorro Lang wrote:
> Friendly ping here! Any thoughts or review comments?

Looks fine to me:

Reviewed-by: Christoph Hellwig <hch@lst.de>

