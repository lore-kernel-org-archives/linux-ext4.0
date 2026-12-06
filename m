Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596500;
	b=Gmk5MnHzsArLLxfek/RLCBCaJEEEaU90HSrNN5HXKd8DcBCeUxjoRihJ0B+geCveWQSo
	 dY1BQrJ+tpll5qEQ1HzcR7i8JqT9Ecp9A62WjcWqvj6Xb9n1YGOGBKyM0PPshJv9A6Ksp
	 dZRnK3gjOY10rcJmD4FfOdSKWeNhwwn4MXtYko9Iho4/Lfnz0oZ+Rij8Yz9TPoDXP3zN5
	 I/JhDCJ9fSixXlRP8LcpsgpFoHqCDMLZ6gdG1V1/S0HLrqSITz7BYSUMWW5ZY059xkMS4
	 x5lKK2+dOqBf427GMRgUoGI70Yh6ODBXgvitU447sLJXq3aAOpFIi8mr6i9PRnil1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MKwEyGsD8Im6nyBCCIG+KMKO/tNZyVwq/cje+6ZSpaQ=;
	b=bVZCSUj7pfXYUUymTEBN7aJ9YQnslW9Nvg8GOYVpvmnAH0PDpPke3w8Jx8jChvjyF1KL
	 Z+1n27b957Rzg8zL3HHZXgxirkrvxtSllpIH9nMa9LDk4GlAwPhuZ6zXTG32gNaVDPS0f
	 pg71PLKOtLFUpUwwiRmpSM/ziTY/Ln1fZ9a+33krSoCR/yMqke0PLDGA6O7rK4cdMKA2R
	 f/pbZ8gY/zALUZj7cf8tCF9S49agXaqeibdmG211L4/X1UZ9DXalFkcdATxOVvyCqZXoT
	 yIQ2wPIkaJUsZignmAl2Mu0zQcwSXUKUfOjZuCAGjktuQ4nCACDfLG4a9t9/KFN9dqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAP7THK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8BE606A31F
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 22:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAP7THK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04E561F00A13;
	Sun,  6 Dec 2026 22:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596500;
	bh=MKwEyGsD8Im6nyBCCIG+KMKO/tNZyVwq/cje+6ZSpaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KAP7THK1S7JkJXaMMf1mYr7ul8Z+mjZfAeoDss0tQAGcu4hYX2ilIKacx37HyrqsY
	 rArKkSN51zafyJjaAlYfMNysUIhuZ988l3RZ1//Y78EVnSwPFQzQAD0KqSrRJgE/YX
	 qcN9P1hv4kc5u9uQ0crSULKnn4mpedmHYYpH3JEfTSChMsBEX5SzdcfHXaWFzBMOWB
	 5h3mqdjVcD1HfCLsOgn/hxgZwP/Tkt40fJm5C9ngCRTGtrfNnLu7I0UISJzmymULv6
	 N026cUkCU9j6oBhgrPTP8xOHpM4yBrkMJ4U95jkEu6EJijepnRj2TDjrwU8fPaAZq1
	 IdqqIKDab9LRg==
Message-ID: <sashiko-outbox-252958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] docs: fix various typos and grammar issues in
 ext4/journal.rst
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elias Sayed Jamshedi" <eliasbrrbrr@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261206233059.82791-1-eliasbrrbrr@gmail.com>
References: <20261206233059.82791-1-eliasbrrbrr@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:34:59 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> Fix a misspelled field name and several minor spelling, grammar, and
> reStructuredText issues in Documentation/filesystems/ext4/journal.rst:
>=20
>   * "commmit_block" -> "commit_block"
>   * "is normal (but hidden) file" -> "is a normal (but hidden) file"
>   * "kept within are size of the journal" -> "are the size of the journal"
>   * "CSUM_V2 or CSUM_V3 are set" -> "CSUM_V2 or CSUM_V3 is set"
>   * "revoke_header_s``, are at least" -> "``, and are at least"
>   * "in the beginning which stores" -> "at the beginning which stores"
>   * it needs "enforce" this state -> it needs to enforce this state
>   * "Consider following sequence" -> "Consider the following sequence"
>   * "replay of last inode 11 tag" -> "replay of the last inode 11 tag"
>   * "It returns error" -> "It returns an error"
>   * lowercase "Ext4" to "ext4" for consistency
>   * drop a stray semicolon after "s_feature_compat"
>   * remove double spaces after periods and trailing whitespace
>   * fix a too-long section underline
>=20
> No functional change.
>=20
> Signed-off-by: Elias Sayed Jamshedi <eliasbrrbrr@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206233059.8279=
1-1-eliasbrrbrr@gmail.com?part=3D1
