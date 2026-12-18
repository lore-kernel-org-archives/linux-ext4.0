Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557469;
	b=J2t8r3dycOSOruclHB0PydttoqpwiS+Ljmzc8CMvq+RP28odknWEn4+RYfb5vW6j/1Iq
	 m1jFftDFvC98Qrq3i65ziKnuckp8Eo2hMr7W+9/rrmBPWHvi7gq7DUKY7ddccPAPzFnfE
	 9R2UVPskNXh89vhG6BZjoir6JkQLRJF7B4m38NBbLtyJdhcoPY0Ubv7KC/ThVGmLf1yF8
	 MFszVAmApJ6uc+xp4bD8EvWfVSIfJYG/YjtVjjoXcVlifEnK3xf8UAUlaMUirOQNzEVGX
	 u3ie1eq3/ph67QvGbWKLE1ynCAmRUhclJCDs66o6rZRGCfJowOdBqdiJHMeIOrGh5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f3hTrZtxGO/8HYReHjKo8rZpZRvJ2mZfQ0BMftgNNxM=;
	b=D/2/5H26YsvoM24/9Bwm+kAE4SKr26RPpmsCz2OyyZBNj0S1rQE6EwOsmeVx77kGm25c
	 24vcBSlJlbLYHGuqSl4w0+07AvLl1+0+WhTIRF61dBUsCbkTuIcs5i4hqjNfT370/q3ZX
	 dPrmxe+sKk/FuApT4k8IenrzTeRsPCqGQW5Eym4XfXUYdQNHE5TDqEAgQKoah0YMKk3VD
	 MWyxvEnr8g2+tWaIZqBOetdNg8UDCSZ6QD6sjGTmjDPD/UnJSxoahD/rLB6TfPRszeSfy
	 57X2HoGYJJFFEitG8nvdzjP4lwq16L+XAJvB8yEysiiVS/QuXIq4jXWy16ws5hsAo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaZ3YYM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F6F606A31D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 01:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaZ3YYM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EADEA1F000D9;
	Fri, 18 Dec 2026 01:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557469;
	bh=f3hTrZtxGO/8HYReHjKo8rZpZRvJ2mZfQ0BMftgNNxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HaZ3YYM6S58TL75MmBAUM1uEATGi+tFoJIBm4KdEOt8MXC43yLewYspWpzbXNKnUl
	 1sRqAKFb6yYiSTEbb3/4z8fsjZG5HoWKfJdijk6bUXQx6Sz1AejgEKhS7JYq6lJMbC
	 /pcp0iGMzCxQrYslxlm+Jd9NulxBSyKC2buRu+J4rnicJ1i6svdacWtW88UXQelSZy
	 SXZB4qLjHiljMpJUEwkArsqyILeImh9MCAdRhzgcDDRqnuRzZDdB8GTHHOWUtLXmRf
	 uEjDOYoiwuT8bNXqD00bhcd7AoO3Cgp4hPJAIXk8Zsn/idGW4ermazA2TWODBH4Eag
	 /TXuBDu/x9z9A==
Message-ID: <sashiko-outbox-276520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] ext4: don't lose the split error when restoring the
 extent length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261218012016.1086664-1-yifeichu24@gmail.com>
References: <20261218012016.1086664-1-yifeichu24@gmail.com>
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
Date: Fri, 18 Dec 2026 01:31:08 +0000

> ext4_split_extent_at() truncates the extent and journals it before
> inserting the second half.  When that first ext4_ext_dirty() fails, it
> restores the extent back and calls ext4_ext_dirty() again.  Since we
> reuse err here, a successful ext4_ext_dirty() here can overwrite the
> original error and return success to the caller even though the extent was
> not split.
>=20
> Fix this by restoring the extent length inline when the first
> ext4_ext_dirty() fails.  This keeps the original error instead of
> overwriting it with the result of the second ext4_ext_dirty().
>=20
> Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218012016.1086=
664-1-yifeichu24@gmail.com?part=3D1
