Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501229;
	b=WpxaUQEfMB/Se2fvvEcyQ77s+K0Xd8cfAuXBg4s98PqhOkneaQLFXUr6wscG7OLOIlKV
	 lY+lUWeIFsGBASz+jq+bkcKXjKjf4sY1dj5HJdY2Hru3QnfTSypdvY69/fENb+bCzJvdD
	 vYvPY6qrtR0TSPHTqP3MHQDsaICft4TkuXOJDqskJCSgBFbZwIQgrIY68aKFcpofKpxtU
	 i+JqjM/41E1x4QpTB2fj2t6jYqlcCiaaFsn5LxsfOkuFohxu4OL3UX5608ViayPiXSSPD
	 z5ggrn0+2v/svlfyZ18VYNz1MmzLFkDB9+Y4JjQPTHGOgeN38vy3LQCHXiCLYWZKYxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t2maG+6g2ncgTcNQkBEhqsRzClWlN/LQ6ceWS+1MBJE=;
	b=5IYKxL4wibBWgSVUKkxRfvwjU6gvd4tUzX1O6VVq7JwllKA+drREuGLneM09LFzX/Erc
	 pFqKflw3iw4l+zv9piFFBBzUupsouRKhTRZSg3r7odISERXJO66SYO45NKJyUUeQrLR38
	 hG1RUuGYcJjttiWzVyVpdBMJeCjVICF5KO1ljIUuE5dQLq+14H8/RwejfoBg0lj3sWSo4
	 TBanB/bBwZ6N+ls09cNvtrFovmc1jhEu8GVsnB5ttddHiqmJwnDVAkubkyIv+ozFlqRnn
	 yN6FEPoJLqCeRdVZouRU8RHrXcQr/aCq0mIAx1ouKcYvXhLQCNw8RA8En9OPmToIqCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIVIQAd3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB7E606A33B
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 09:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIVIQAd3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33211F01568;
	Thu, 17 Dec 2026 09:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501228;
	bh=t2maG+6g2ncgTcNQkBEhqsRzClWlN/LQ6ceWS+1MBJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BIVIQAd3y5eJowRQp0f3AuDssPZrNXIgXqgOsOF22lVAYxlQXmGIoKR/JXMWK2s04
	 GkujrVJyWP4kUjr3P9jZ1K7XPYxShFV1L09UVuiNdqWMT+F59FifFL72TmUzvaRbi9
	 C6rmFFhNsyk9aeKoUCyMQITeIT5mW5sF/aAByMrAvOxWj/2upQLCmJdMlwd3FEl6j0
	 o20aYKVAHzz2ld928K9G6/bErfFd1AzP6kV8KAjaPS0L0Q/s8uJG3dKxytmy5EeDus
	 bldbSWXWDwCCHKv0GxNMrhoapJ/+w7CWfHbmOlUFAM2nOo/gp4q2eqQLkAtbgEAEX6
	 vChbX472zfWDw==
Message-ID: <sashiko-outbox-274939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: fix use-after-free in
 ext4_seq_es_shrinker_info_show()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261217094625.872977-1-yifeichu24@gmail.com>
References: <20261217094625.872977-1-yifeichu24@gmail.com>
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
Date: Thu, 17 Dec 2026 09:53:48 +0000

> ext4_seq_es_shrinker_info_show() records a pointer to the inode with the
> largest number of extent status objects while walking sbi->s_es_list
> under s_es_lock, but dereferences it after dropping the lock.  The inode
> can be evicted and freed in the meantime, resulting in a
> slab-use-after-free read.
>=20
> Sample the inode number and extent status counts under s_es_lock and
> print only the samples after dropping the lock.  Use the same sampled
> all-object count for both choosing the inode and printing it, and clamp
> the separately sampled reclaimable count to the all-object count.
>=20
> Fixes: eb68d0e2fc5a ("ext4: track extent status tree shrinker delay stati=
ctics")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217094625.8729=
77-1-yifeichu24@gmail.com?part=3D1
