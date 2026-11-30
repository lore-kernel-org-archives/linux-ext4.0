Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026239;
	b=zJCxGiR4dGwKyX7tPkOBYmCEg05jd4Kw+mwCGBFcQHuT6WMmZznnEJM8pMQ1o0zC0WAY
	 TGBG5ywkv8DGvwWZhZC11QMrNnMiVAwaLpZYMTSxwYjvNUn6xmQ/zGfkEK4J16KnNdbcW
	 XEUxUirPMTNUBh04qr0zNESTnvzGWhDWJorhYePHQrYkKEqZOeI6FUhnAzdxpIo4xVo6j
	 WS+xRubqnka44t053CLO8ENXTkGxzzR1g8o0/zwtKm6LSToW/D9q3icd1SErcrAakc9GP
	 FHC3kahd64JeoPyMlx02LLedEHTMwSrou1orlaytv6ClSVm6kFnpc+8vTTXddE5dg1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Jo7NomCKAQJxgRi3pOtZXaWW33xsZ6YCiO91E+7Exbw=;
	b=vSyD6IyCI37ZZcoYWD9x6OHRU4hKP8pMCEWGbvqVjpZHHBTlaCdoEQ1yfB9MUrUQfN3W
	 6VOuOexW3Q7vKhQkIbBluH23B0Z9JzqZrvP+EEVJW+sT43Dzv7Wv238sl5TEtJFhhbfrx
	 IhxDndceI+5B0TKZNqCg+8WXruuV3hfhSyCEyiyPUMObGmYjNnQf6+TViEW0ktyIRdvnA
	 ZOjAW3nv1MAd0ZTg9q7t7a7RbdslhmTWC6AXr1mzkPBJ1coaulsiBgSRiXDShL5zcUW9L
	 t85aaXew0ihfLHXY0zznr+ilgDby4Ykuktz2N/TlbBpOTM3kAC6mwt2Rz/YPgxZdLaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGoOXFxk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CBC606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 08:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGoOXFxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAAFE1F000C1;
	Mon, 30 Nov 2026 08:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796026239;
	bh=Jo7NomCKAQJxgRi3pOtZXaWW33xsZ6YCiO91E+7Exbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aGoOXFxk2KLfonN+mWYHYudwkx1o/z+z+0hZX5AqjCi+hs9j+BD1lKo8WyONKe3n7
	 OnQMPoD04MZIEnGZcZw7xplLEJEKsVTK/cE51nbB5vn4Sclac0/HFdXed081P6Urv8
	 cZ9185u6oe90ZuCiME+ROqvU9lT1EEUYMluSgSJ+qW+UpL+5tdAWiR+RLnWyr09pRu
	 RhEPVnLdwBuhPjUedYUC3MTVWUEGiVVDqkGVunJ5stJrDrQM5u8ijpj4fLd8Tv089z
	 dD6E4CyZyJtWB0q4WIsf/2RtvlICb1SNGJLpvfbBjdmwE1gLIDnGivBedETkv8rzOK
	 I9QKajoYRUtOw==
Message-ID: <sashiko-outbox-240672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: mark extent tree block reads as metadata I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Yin" <yinxin.x@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261130080420.797601-1-yinxin.x@bytedance.com>
References: <20261130080420.797601-1-yinxin.x@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 08:10:38 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> Extent tree lookups can issue synchronous reads under i_data_sem.
> A writer holding an active journal handle can wait for that lock,
> leaving journal commit waiting on I/O queued by blk-throttle under a
> low read limit.
>=20
> Submit extent tree block reads with REQ_META so blk-throttle can dispatch
> the metadata promptly while still charging it to the issuing cgroup.
>=20
> Signed-off-by: Xin Yin <yinxin.x@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130080420.7976=
01-1-yinxin.x@bytedance.com?part=3D1
