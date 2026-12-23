Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010062;
	b=ZzySSQvwTOuAYqAqN0/rCiHTLx7m7oznVQsWH+GT1tVWdaKBS9mf8t4Rycobum+bK8IN
	 5NeBuLibpBnorYdRLEbi9ZM/oZxEqn0Yf7QdFpQHrFzYscxtXQLbI/sP5bTt/gvU6XUJO
	 jmsFuqQJfVolTlrlrx3BaXtImssAULcfnzfWv5CaUf7No6hQVywCi++kjNXcEhAPxIuFL
	 tLuNifhzXMMMZ4baJ49eWKShmAxl/qxruYPtm2makNJc7umHRpeYYIHr0MhzDJUP0dotL
	 ylpmmpck3a4VF41oBt//xC66l50MEyHHEXf7k2IOITIxcpoiV+QGoBVJRFsscbqG5zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QjlwZbT+OlNNaLspaNwMxg7e29iLVj9ds3a7x+zH/Ds=;
	b=R2GB94MGxM6mMCXs/fvOkP72s5mDHoY5qYhlsHAqwPessjLh8+TEvlIz15+x3+UUG6TK
	 lx0dmS67Q58ZyxIXXFiXj5Oqds085lha1aV92d7KSwW6eOsMfu9+oTlsF5JkxhMHIJtYx
	 wDuzljBr9qi52gni658WSMGlA9H1UyiuK39uDoCXXDem/nWQQQg8SIkqAWmP9XzDjlAs0
	 s8gG0UttoctNNPj0P2J9pzGodlG2hipeexGQfrjWSyXoXGSWUE6vwXQm1+hc9McGdZ77p
	 q1KyLQcSb+leBBIeXTMyoGB2wC2j+tnE/V1b0+LuJVZQb8GLa0JbRrrUu7vBPYVvTKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaX6QFPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C94606A31A
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 07:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaX6QFPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80F041F000D9;
	Wed, 23 Dec 2026 07:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010061;
	bh=QjlwZbT+OlNNaLspaNwMxg7e29iLVj9ds3a7x+zH/Ds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KaX6QFPLekp41KKGuX/IJfKTP/cHMDVN03fyayzJ2P5MvLufqoxWvfuNnDvIIAAlQ
	 IqCtyD7miaAK1TF6GQuL+G4sKiDXwa6DEfu+E/OZBBm67eTgSTchZTjX9NP6FG4LS0
	 DE5x2G/E08ty+mdNXDmMBKR/zsNSYhYBPHdc1cHxN7DnyjXRMMiDB4OJ8+5SA4E6T0
	 So9LUvSltCbfd+35EnBsUakUXao16Yf3P4NZ1oSRVfZTrasP73d5qL6ac336roVagI
	 Wjk3Z08xDbVzFynJKx/VvYdLyj3dtUSxxz5AgFkw1UQSyzro1KCZm/CrAGizZ/SlK6
	 slMjJ2Yklnt6g==
Message-ID: <sashiko-outbox-285706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] fs: verify holes in block-backed fs-verity reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261223070317.727984-1-shawnq1@163.com>
References: <20261223070317.727984-1-shawnq1@163.com>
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
Date: Wed, 23 Dec 2026 07:14:21 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223070317.7279=
84-1-shawnq1@163.com
