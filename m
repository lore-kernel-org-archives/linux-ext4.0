Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501137;
	b=2/wkVYH9uJIDYR01hKpQG5mtTha3bZ4ce4b27vpDcnJQha7K9/XNsxPmY2NY2R2vYvGD
	 fo2B2xJWasFzl4zDos1mpU4dCYLA7lsrqydqmhk9kGlyWd9TtK48VyQHIL3QnQXEx/nb9
	 Wq+d1fC61AFLb3Nk7YCeEGnKBCDtcjC7EAxGFXhX8zOIXfq6pEvGwnqZ8GcvFv/pPz25R
	 L1xNGgye9FTdpG+nX/8G8EQvmz0eybSe4pBYtpKQYv81KftKy44QWhMJXXlqSuywgQKWx
	 zBJw+2jh2zWB0RdElCrxQuPxp/4J2hVHvWMyeB6lm4lFmfUKCA0apCCen7v2OvaMbuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u8ea7g1wkAketAEec/OueXwkMvSkZYfsyVOVD7+nMW4=;
	b=QRH613WrvnJ23pECokBvoUal8ToqbAkrSDWk3ABHqzC80LkATY5tdkCY/+DXavT15QUG
	 O8hbLZdkzDY0RvBDg4uM39BqHPrhWtrNJ+P8ChBH+Vs1XKulwoeqx+KJ/9csWrxmc6b9L
	 3ulKT52XGBlLz5OnZi5Hn8dWfdA8wKYfsGfLPJDthpq+d1TCs60jlrg4DsGZotKru//It
	 yapC0pGhZoqdwzvTX+iag2PcZ/kMixYkgaBNdIXtprvLZRkZYpb3lq9xCiIjzRt87HPdp
	 Zpg2cjj1iY6FuQYGkScRXoFlHJjdI0NBFpjejI2jtjX9P5dBUTjKAss5gmiFWpbMvNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGRzzpcJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C332606A681
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 09:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGRzzpcJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C960F1F00936;
	Thu, 17 Dec 2026 09:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501136;
	bh=u8ea7g1wkAketAEec/OueXwkMvSkZYfsyVOVD7+nMW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HGRzzpcJJzCgENsMiKMcQCt7JGyWDGynY4LAU2/777xTdwtQdig8RPN83qup5SAsF
	 XfGBWUedPFAUDKi1pSaPYKhPMJCDSafrRLEVQXT68cyHkVFIxcpNlOVv0Vie9VIv0D
	 7W1eh/gdV+FlHn02y6jC8zDIbJXKiKP/AHDoUyk8AfN61QnqrCXj5ziLKrYouLj/bE
	 UQi0e8FRtfE50YXnCgiKu/aq/vkh1qOnEgqvBOuPAiOrq3m1m3vJijTRZoyaErD4lg
	 Bgs6aTupi1XuqOcG/RdabBV2/We92V4ibtwgREHToMjOxkLyNW010l6PJowmh90wws
	 LuR0YpBqSaZlQ==
Message-ID: <sashiko-outbox-274933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: reject changing delalloc during remount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261217094631.873036-1-yifeichu24@gmail.com>
References: <20261217094631.873036-1-yifeichu24@gmail.com>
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
Date: Thu, 17 Dec 2026 09:52:16 +0000

> ext4_inode_journal_mode() uses the current DELALLOC mount option, while
> the address_space operations are set when the inode is loaded, created,
> or chattr changes the journal flag.  Enabling delalloc on remount thus
> changes the data journalling mode of a cached inode with
> EXT4_INODE_JOURNAL_DATA without updating its aops.  A buffered write
> then reaches ext4_journalled_write_end() without having journaled the
> data buffers, which aborts the journal, and unlinking or truncating the
> inode can skip the revoke of previously journaled data blocks.  A
> failed remount can also expose the reverse mismatch after options are
> rolled back, and an evicted inode reloads in the new mode while old
> journal records are still outstanding.
>=20
> Reject changing DELALLOC on remount in either direction so the mount
> option cannot diverge from the installed address_space operations.
> Disabling delalloc was already rejected.
>=20
> Fixes: 3d2b15826282 ("ext4: ignore EXT4_INODE_JOURNAL_DATA flag with dela=
lloc")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217094631.8730=
36-1-yifeichu24@gmail.com?part=3D1
