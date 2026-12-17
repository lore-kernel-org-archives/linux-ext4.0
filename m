Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514191;
	b=ZtCi4sscsfBZrg921UHoa/H9zw7uLTIAQe0AX5TyqBKAgqZfFzVOLppmfMTNlF2djPFQ
	 3/bzaPxwMNvTt79fRGXt6wy539+d4JQhs0PEEMe/Gav/xDk1VukN7llb/3RQNp2yPpqtv
	 q4J6QHsJJ+hizakuC6Nr6Nw9SHKDDt7kgpJjb4uCX6fLrRgwSDuV4LIosCVf3kMkxqqlY
	 FKng6jvUvhby6cd9AYz7OpUpZNaERzGZvDcOXhwOv4zn1M/MtrGXg2zIsXGoddn+bQBdo
	 56bVbAjF/EUx+ar5My886M7ycYcIb8R264u/4npYj4qp/X6LzjeB9C028QjrIyB9gBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aJhbNqL0n/jJlPzJumrcNbI9AKIDeEEq9EbwSfz8OJk=;
	b=PJ/PgkloGAC8pRYc3RQdKsk67RvkilN8Z+g+dhCfbZVxHM4KBgpGiwiXPGnnA8hbuo46
	 UbxhdJQPADDWK4OkiE1T0k+5nbZMPMjuCBd61dkHbseVxuCoDgK46d1h1WmpB72Cb3a7z
	 wz53Q6nt/Fuvx7kFNtSRwqRXj86J38vmd4Fh8JkXmaDxF3oKwik8tTFwZ8yuygyJtCu8L
	 liE5a+1eyhvaVbZXkPlethDw4L+KKabg9q4QyQCBqNgkuuFbmcJHEGwiFNTuWxzZFeGnq
	 5J9czxXI6GoBvuPiaSVGVj/1VDmrF9PgYC7l1W0EviQFYv2Nq4itYBiXLg0kv/WScnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOp6wflS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E529606A32E
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 13:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOp6wflS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9536B1F01564;
	Thu, 17 Dec 2026 13:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514190;
	bh=aJhbNqL0n/jJlPzJumrcNbI9AKIDeEEq9EbwSfz8OJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QOp6wflSJKd6apsqKmidZZWC/3tKHtTVdgkNp6aKjpETivwyj4rrxJsiZm3o62sS6
	 LfF2SWy5mLH9zOHJiQDEtaqdtcIzqKem8aaoU9dqn/3CO+gmFqSMATlYhBmZuoloc6
	 3GEk5Wr6GW/29G710Us+YrcufuuLf+7nyOMtvyS7cpkvfttSB9yWhvWu77GecgkHw6
	 TIuyqVJ9Zrp6j8djAm+FsBW2HFFxmttNTGyHoqOwciHFkRAz3yIvsPGjz7dNFijwwR
	 PQ4QrDanPeyPGvjq9MDH7cRAzxv6LqbvenmGWi3T47W/zUmRQnICyGU02MrgMrD/iN
	 K1GdIbqZMgv/g==
Message-ID: <sashiko-outbox-275363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ext4: fix data loss when reading during inline
 data conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Florian Schmaus" <flo@geekplace.eu>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261217-ext4-inline-readpage-v2-0-55c33154d563@geekplace.eu>
References: <20261217-ext4-inline-readpage-v2-0-55c33154d563@geekplace.eu>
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
Date: Thu, 17 Dec 2026 13:29:50 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ext4: test that ext4_readpage_inline() keeps uptodat..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-ext4-inlin=
e-readpage-v2-0-55c33154d563@geekplace.eu
