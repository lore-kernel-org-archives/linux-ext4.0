Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075253;
	b=0L45/tam73EIHZYX2cfpbecdM4OZrnBajMg6rLAmkm/z84b2wdQqf4P/llUKh6zcU7ae
	 LYCIH5nIywvzWZFtCs/xoQgFcSD3eN18/+c77gahdB6bw+JBLDdJS62tGYtZKf4oVMmXD
	 Jtj0WtqJ9MddNR2U2LjhJuYpZxyOQdtoFG5ItpkzEqZNAd1eV0YmLqz/x/kefNODy21oY
	 DnTuW8Qvk9jLZxv/B8MZUAEfGyIcFZ1AYSRH5/JBk/O8WRscoT1dwcoZJeKgfD2zScVTw
	 AcJGIcWcG/Ib0zBrsYKFQPsYZPCUbauf6YjslSpcfBrNvUO0vjwoerM0rdPsdWaNQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JL36qOIjbiHVTi7k/vjiYrVG7xTMZziwS1lpx6m866E=;
	b=Nvfl0thDFXCRLkhsou1Fi6pEsks+Gg4+xnaVeo4KPK4YzohPqx6bSk0/Oeqv1E/iRhZf
	 x6juwIQDXExANV6PGgVVyLnGGXl/11OfOYd1AvdBCXun+YWQBiovdlw9NYBABwzzAPQ7z
	 OG4wkbXDRsuFFZgnfrBOaGcwa2QUSmmwoDIyl7E+1VW3aM2XIYPd2MwXi+m2Pg0u/4871
	 61GdB1x2zs0bwrqpcj9EtEG/azXyfeZ3ijr5erz0mkMLBBm4XzaJWbH+vd4ibyOHY56XC
	 hCGsV8EFBaXTTRuIZmjNdsHgfwzPus6ihGAhtqTNI6c9evU83eDyBurFkLtkbW10ADQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ha7ldV4p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D268606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 01:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ha7ldV4p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE871F000D9;
	Thu, 24 Dec 2026 01:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075253;
	bh=JL36qOIjbiHVTi7k/vjiYrVG7xTMZziwS1lpx6m866E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ha7ldV4paFjP9KErDxz8A4mYB1CfS6+NzHnrptvzJhIeRl5m5QKv/JRpeiCdZ/RlK
	 avr9ZgXx2A1QGB8wkBEkiGTWQNyoLOhLZ2xj0KcfQ1rxAxYpzLagkbUDj/I7ozhcze
	 FFVs0+C3KulV9XosxrSjOAdpowR39xlwsRdxGBbU5Q4ZgNSfYCNVnxc4JwhTBgJl9y
	 hWVlxgZn72qZ0z1d9ATfLvjfWcy2hTia8GOHHhl5GbpA2Xu/vnK28MG6fH6L1p4+Ys
	 l7vM1UxLmwc8Jf28DTRUtQdlgJH1xil2LBb7/ViTwvmlLnwe7QOI7yxZ1gPLMwulTp
	 BMKvOyJp7CFVA==
Message-ID: <sashiko-outbox-286697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] ext4: fix block handling in fast commit replay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
References: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 01:20:52 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-3, 5, and 6: no issues found.
- Patch 4 ("ext4: don't allocate a block twice in fast commit re..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 7 ("ext4: test the fixes for block handling in fast comm..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 4 and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-ext4-fc-re=
play-blocks-v1-0-d7d9c0b6c54f@samsung.com
