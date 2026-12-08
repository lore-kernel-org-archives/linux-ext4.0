Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765385;
	b=GHO7uK9L7dJaZbXdt8Io4IjGhmTqloYJ7Pa4wvUDMT9Z1ECucLDO0IH21G1fv9uHBFsC
	 B1OhQR9nQ0fkLGc9hJDPXbKrMeWHFjaAHwgnpoEXSoZq6DFce6maB3pwduwndo3oG4lPy
	 uEym4B4PNHwNWMK8AFwBdNt8X4aWzmJoyf6ek2a/2rtEuF0XGN1LlNlooVqgTUD1iYEuY
	 LyaPmmGUEN9EkpzF1Z1vKSAjFNd57AgmhtfI9ypVf3p3wdRuCQ4ZPOPHZb9XVeOOOhcOv
	 Yp/gTXvUl6moUOXdR02/OGLMLdnpNlPMBpC39UBM6wgFOsjEIEpo5LtC+tGQ1el8mbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SzwbnWIW6zZSJ4pQHPyA4LYdrXf6tSlBJmwv9KoTzEM=;
	b=4jRGlMuaaQqdS4SCQF0+hH5Rm5N+fnCzdSBA6LfdmfCVl3JxZpkB4qVS+NIiW6kUtnrr
	 iPpnIWeHyX4g+B5qmkbM1VeivC7bu8lYGzs/Vl7PeNDu/+HlCTKngkqUFR4EoT5eQi+zy
	 AWwu+1p27SygxIFd9jjzJD74rMgUoPkubJ+mGdTIQS6h2IYJYIOyM+gwSqX3SDISMns9B
	 q4EsZ41I5s5FxbB+2mVLrT6PbhY+dNc4uCrFMyKm9DGZu57Yhf+0QEYOZK98RZy7uAdHv
	 49NZ4DBAAG4LC0dea0b2EHyAzZFtnBZHDbXZFgTT86Qt/BFTfJie2oPWejvF84gSk2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqBALXrO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBF1606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 21:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqBALXrO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DEF31F0092B;
	Tue,  8 Dec 2026 21:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765385;
	bh=SzwbnWIW6zZSJ4pQHPyA4LYdrXf6tSlBJmwv9KoTzEM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VqBALXrODnu5hbMdtjsS9EtytnmLMiz2/1D5eOgWhBicjNIGT+XobwtIYOIFv8SL/
	 /WRUEafHy8zWqqOXq9cuQnlA1gxfTxGoN5GF1jOaUY2tzr7pVOjJjDbJLNrcG5kQgC
	 liUV7BH2ACZBO8H+te9WJENUIL/4Yj+5QxILn3UnpmOXEMipxZK01IQ+odewIOffzu
	 kNllxwN3jxDKljOtxZvKqnc/p8xAExRwqRezSr3SHi4QjT/ilOzWNh8/aQdd18gAe4
	 qEqnGrhSvXFe124ebR+KLxyUi+IAOmL7yPjnJh+RRcghaRvlA/JMMiKRrkvHtS5HjT
	 Qr7fu1FfC6j+g==
Message-ID: <sashiko-outbox-257510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: don't enable verity on inodes using the buffered
 iomap path
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
References: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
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
Date: Tue, 08 Dec 2026 21:29:45 +0000

> From: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>
>=20
> ext4_enable_buffered_iomap() skips inodes on file systems with the
> verity feature, but the feature can be set later with
> EXT4_IOC_SET_TUNE_SB_PARAM. Inodes already set up keep ext4_iomap_aops.
> FS_IOC_ENABLE_VERITY on such an inode then writes the Merkle tree with
> pagecache_write(), which calls ->write_begin. ext4_iomap_aops has none,
> so the kernel calls a NULL pointer.
>=20
> Reject these inodes in ext4_begin_enable_verity().
>=20
> Found with AI-assisted code review (Claude Code).
>=20
> Fixes: bdcbb0f19e92 ("ext4: partially enable iomap for the buffered I/O p=
ath of regular files")
> Signed-off-by: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-ext4-verit=
y-iomap-v1-1-63635f0b4fbd@gmail.com?part=3D1
