Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422412;
	b=TmmNfZkPj4CnyVAX2kCfcUf5xN6iqyGtHqQkp03r0CI0ni6D8va2ZuXxFl75CYIciUT+
	 IJfCYXL/rOJaOgoI4s5j/a1mu8gTMfGeA9B8GxI1pcAyum50Pi2obRsuJF97Am535VNpt
	 xv9yARiM2SmA0ki6tBL53yNSst3fvxD3B0dQOxOu5vJnxvtnLE8QHEvtqzVEkQlTrkLSE
	 YCqRxp1krvHbzWPndhsjKaDbVnBHTWqw80tHl3XfQvsFfakuhW+URx8iE/RSsWXj6WV2w
	 cTxvh0TrAouIudvsng8hrETyh6/ftLMZ/5TBBt+rv7gnzcwesnfQRhuUkn/Ibuh5POw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LF32wGwB6oYpOZ2SLy1kj6a9Eea/dpKcEapYPo/EMkM=;
	b=YAHpdwc+fsK7u1Woskhsw7flAPrw8lBBX516UsucQW9Gon4JrXRCgqC/4ILFey/YSEAc
	 /MkQbA1Sz4eZaZOQ4pOh5Fbu/DimgAJgtFtxEijlK25qAjtCwgQ99LklE1/iUaGrNSK89
	 gMQcFzVZHLzsJ7i0z0t4xD3ZQIw26q5GUXSjlk0Hgxuu/uKNRScsbVEw6nz95/Pk7rA8D
	 ylAddqcgimz3tnJ2OeE6LfvzV9GREK5EHVqlbQtUWXpgLRDUuO5e7ieddQy8oxi1d5UDL
	 +P6k1dbbA8bcPwi29XniD0qhK0VtRXcgg+H6VLgybJ8GLVpCwbD9MVO6c9FVpg3dW6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlYWsW77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5154A606A322
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 12:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlYWsW77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C85B11F00936;
	Wed, 16 Dec 2026 12:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422411;
	bh=LF32wGwB6oYpOZ2SLy1kj6a9Eea/dpKcEapYPo/EMkM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KlYWsW77Vs8Hwd899AcMKkUVgebE6XJ/kk+RrSo9fCb87PDwgR2aKqy2cA+re+eER
	 dS5FKN1hG8sjlgqRoJSGp5T2tgFoGp2X49DwWFqQuqguhBL0yrP2CmJBezwzf0Ko4d
	 eRqaKgdVbvZOKJ5GD5K/8moOmkCO/kCeUTF8ICpwlwxwqGEFiTRTe9ud7Rkm1XgRrt
	 iUmCfoNeQc9/BJdOAwydvnMp+KnndhVEciuel7HvSKeWIkoyZ7np9ETEYHcMtwwYE9
	 9ZJbpNLNr1mSWANHVVogUdAa9fgoEzaswOH8qAmfFAxlLZRLNV9GIJdW9p9baLpwxM
	 V3PGl/pXnyHog==
Message-ID: <sashiko-outbox-272962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] ext4: don't lose the split error when restoring the
 extent length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261216115507.997320-1-yifeichu24@gmail.com>
References: <20261216115507.997320-1-yifeichu24@gmail.com>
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
Date: Wed, 16 Dec 2026 12:00:11 +0000

> ext4_split_extent_at() truncates the extent and journals it before
> inserting the second half. When that first ext4_ext_dirty() fails, it
> restores the extent back and calls ext4_ext_dirty() again. Since we
> reuse err here, a successful ext4_ext_dirty() here can overwrite the
> original error and return success to the caller even though the extent was
> not split.
>=20
> Fix this by using a dedicated variable for the 2nd ext4_ext_dirty()
> call.
>=20
> Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216115507.9973=
20-1-yifeichu24@gmail.com?part=3D1
