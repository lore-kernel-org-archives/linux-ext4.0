Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874527;
	b=2zAL9EdGSTqBmwga5tFhUh7U0kbQOtrpk74DsJqWfeODk08/RTUAEiUwN7JYsqEBvK12
	 ecMj7S3v1DH8b8Vp9/sFYFc1qtj6eLaNl9FsPISIWlllu31ZOvZql5iHMqYuJAda6Zidb
	 4LICB0vgQh3X6lCLj0E0GEh8EaQzKRuOfKPZj/1VsjJyhN3xM/iWI2PZyN80ZtRYoL4RM
	 GEgwO3At0KgZebGA9VF4S43IKPgxXPC+Lxlzu8sUw2NXgrbNy9RjrZQ8INq2caMU6XsT/
	 aJlIgv7HgnXrhOXRNgow/oLvBlVBjMZSZZwrzPX+GIyMnV7B/O+I22LrvtbvQpKTHZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fie6XZWolxgy7NZG9O+vqcBXW4UV55GXljJyd5t+VQo=;
	b=c1Be+vzp7Fl281VHTVmPAa5Wkjr7+usEmUEe03R+gjKvlRrMeZXYDyZJntKoyrTocULa
	 VzGYoEfGTdtHUdIAjloRJJ0mm0G4cO1XhF9XzBGCFHzaQMIx89YiBw1e5bEu5bNmGy27G
	 SSp4nfbccH2zcxUzI7ygz+KVDufBgrNrhtywQYGnViZrL+fm5u9KfBGLbhPgU+J41dgOw
	 aPXHl10eWEauBaQGmB4soYxZLPMuAgIUFSuIgJ96t05UScfn9kJyakn0qjHDQop2UqJrr
	 CfPaS/SFC97hJYtaN6/7mpMGXA2YlbaQHNvx8QAnUeIQLlpIm7Me0WsPPPHui9S1THw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijVxZnl7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8664C607F8DC
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 17:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijVxZnl7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F6B1F000DC;
	Mon, 21 Dec 2026 17:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874527;
	bh=Fie6XZWolxgy7NZG9O+vqcBXW4UV55GXljJyd5t+VQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ijVxZnl7DAMZ+C1Ma/jznHMXy46B3ovuynCTp/VQ3plqNvFgVU2RR4/qwuyF8o5kT
	 YiLXDwWG3bmnexTpBPdLAJnj2V6AjDt6JlHYcvTf8ATQH7B2vhnPCA2r0ZGcFEZnOJ
	 CqDVb/tGYY+t5Msq+PyiDViCihjF5cGgkVHjos1+y6eLOYftnqhm7Oqv2Uo0fvyQRz
	 fwtdiJO74JBsadoZoJ1qEorE4St1/pvJfPo/09nsxOzeKrT5FwLRS+VnTUlqZ+yjs+
	 Zx/xbXA3f7dADixsvmFS0p6Q29oLEts9zqZmIunRfAl5dF7zru1pWTnQAg5dyecC8Q
	 sxy8Y/nMdmEow==
Message-ID: <sashiko-outbox-282126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] docs: ext4 filesystems can be converted
 to 64-bit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261221171316.1184659-144-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-144-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:35:26 +0000

> From: Stephen Kitt <steve@sk2.org>
>=20
> [ Upstream commit ed2c4b549a7191938f14fc0b5cef8d0c821dd75c ]
>=20
> Since commit fe12931 ("resize2fs: convert fs to and from 64bit mode")
> in e2fsprogs, which shipped in version 1.43, resize2fs can convert
> filesystems from 32-bit to 64-bit and back, so the mention in the
> checksum documentation that this is impossible is obsolete. This fixes
> that.
>=20
> Signed-off-by: Stephen Kitt <steve@sk2.org>
> Reviewed-by: Daniel Pereira <danielmaraboo@gmail.com>
> Link: https://patch.msgid.link/20261014162921.450235-1-steve@sk2.org
> Signed-off-by: Theodore Ts'o <tytso@mit.edu>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-144-sashal@kernel.org?part=3D1
