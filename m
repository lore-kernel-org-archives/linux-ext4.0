Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293812;
	b=yfW0bJB04dW82yG5apLnhnrbA8MAXdi/zPFgmGfWTULtT7GyC/G/7z6zCa6Alao2NRzO
	 En9SK1pprb5y+O0AKNoIx2RFXIT1Ol8rtX78Yd3WBBFg1/YUz4OC7AYYKADLpuHiwc4Xx
	 UNUwYs0Nic411otGRQGx1ACh/zjlUTDP2nW4Uyc2MU/Fdox4XtO7DsWWy+f2Rt+MsTnIQ
	 2BJlJtXaVtmOs+W9g1Vm+Y4wYNasq+tqKVsl/T0NQufEjTxNrzqmG/TZBkCE1X9GGUhZ6
	 ue5iCXTWzPO7jKCQbY/k4QVxEK+YS/Qt0lO3yTROg5rscFeSBtTHgQ5X2CGzpuEgIDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mdsANnwBwpRccInHpEsryHUi9RH2VVgjEyPmK1hFYVg=;
	b=VKaYvXrideo7O8iztj7b2OtCuHPf0fA/ZXuot7B327+FIc1fcwAbvNES+gCDdT2KO1Ad
	 Emrqt8skeyfEpl5Yq5t93Guly9f2tgwI2r0o/CCbbs1hZ5LwXT3vJO7LkXSOK3rITCJNC
	 mrskSD02nYkhjF0uNWxY2mkBfkT/toR3324cYV+XTj0JuUYMAOhsGLiZ16/mTFefd9ZZt
	 D45tdYMwXXmrmkNeXJsUjFL5tK71aNfLI11MbxiIyhF6foPrmoZqw2QhrKZWRD7waHuHF
	 AwlNzgnVjbHyTEu6RuLq7LI/EnVx043lxBc7FgEaqIDy5/lbn1AWeLbQm18+hmsKQiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CML5ba/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470E9606A32D
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 10:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CML5ba/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEA9C1F00893;
	Thu,  3 Dec 2026 10:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796293811;
	bh=mdsANnwBwpRccInHpEsryHUi9RH2VVgjEyPmK1hFYVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CML5ba/+G8eYYz6aZwHNBd6isV31yaeInvK5PLzY6wnBa1ci5DUwpgqY1EghTjtgX
	 /StvBnMkFhK+yQe/v4OnCPLHCquQ1k5elVWBhElX8yksAEQed10BguwG7/8PRoxXqe
	 +r4PekYBLtoRW2R/1tdIe6MUfEo2qDZxAMBz6oS8kMsQrckY3Ydd9WS9/TlBns2sgk
	 eWo2NW0LHXlHTU4/UspnGvjYP84aeAMJdst7cS8HftyNP8JvaQqVV/Rh6YC7PY7nlk
	 3Y0WLGW3kFxn8Gfp4fLEWgEiLq+qGVkqA4CS4L51m1IMqygmI4cWu9fPKM5mYMiK4m
	 srs6skZUCsqIw==
Message-ID: <sashiko-outbox-247584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] ext4: fix data loss when reading during inline data
 conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Florian Schmaus" <flo@geekplace.eu>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261203-ext4-inline-readpage-v1-0-1dd69e69f53b@geekplace.eu>
References: <20261203-ext4-inline-readpage-v1-0-1dd69e69f53b@geekplace.eu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:30:11 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ext4: test that ext4_readpage_inline() keeps uptodat..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-ext4-inlin=
e-readpage-v1-0-1dd69e69f53b@geekplace.eu
