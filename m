Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231354;
	b=h4zGHrJFZyNax8LxpsW/lbMnDAUkvbVwDHz+K8R/DezNze8omcKOV9GrP+TnDO2MbGbW
	 Hiw+wwGdwf88qTcxvl81UavX7RdR/38e3w7XTPL09VZyzw11rEfTjTqx+SjqknsAf1OBG
	 9hA7dt0C+4OuyuaJ2mJOpyVRfgOrBEzC6jpMy4I40CNRlDlIeBE0/TwHTRUa9wTfM9nvg
	 xexcrAC4FS/HZS3ei102Ql6F+quz5gcAIFLUaSswSZ77gdia3hvqIX6TbRdhpNYSiKFy/
	 sqELIZ/75ntd2VmQdU0ZgNQWMta4NIDTl5S8SHv48v4lk0khDukdcS0RUgTCc7U9vOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WVhvxe+X7t1AcRgOPwyyPS92khG0CgPiuG4u7kjK2OM=;
	b=4tPMOIIrgy3uRPzTtyMRC0qtDkxsBvIX52Vht/h3jMT9JCPnemyN5dxJ4V/q/MYV39WJ
	 2lzeieb9ntTyEjkOh3JJxBDspvRqgKOE8pajhqBOamooD3X2Z4C5M745HVOzWftzvqGsJ
	 ROrYmW+AOjWpkNHOH7vnzT/u9c9KoYWljdWJMeghP6ZF/HUKXRzaPqdAod4J9+3lbTgk9
	 HU66Kajkcs0lHtLFNreg3ZvrGMm8i2/c0b4tyP+GfQ3397jUsP2FvGKzwzrHgxF4OY1r2
	 zwK7dTgRAZzpx1w8SZeU8gPlET7r00At1tbAuEZ6mAjuJpldEABupQa2nzAh5k6CW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAFp2z8n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00835606A322;
	Wed,  2 Dec 2026 17:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAFp2z8n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0961F000C1;
	Wed,  2 Dec 2026 17:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231353;
	bh=WVhvxe+X7t1AcRgOPwyyPS92khG0CgPiuG4u7kjK2OM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WAFp2z8nzYQGI5sbsbjpEdgNcDf34sloMN1FRzg8g4uDmZSY4p/CIfBxhr0NQYNcd
	 nHaOxFEUVvIL198ogkI/olQkvQvOZXiXL5i/LktgmDeZ/QMI6k7Ip/WWs2rbEbf0B6
	 mRK7V3pJdy8He5fLwUWWMT/ZQF+G336iJlSrXRjiqfAD4/U7h1MdyjguYlLh+WJjnT
	 w4WC31+uTkX49EDuj9GbqbqVQdo78fIllXz+AYuF5Sq5PnJacxGVvF6aqnh4KUhrAt
	 /tm2nUyqwnHpz0/JO7raSMi2B4MzqurR/iLxLOxD48V8n0i0Oqh1mrlFjwKeuj0P0W
	 6vab1wqi9ZSvw==
Message-ID: <sashiko-outbox-246295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 05/23] iomap: use fsverity_is_building() to check
 for fsverity IO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261202165653.767961-6-aalbersh@kernel.org>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-6-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:09:12 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iomap: missing Fixes trailer for stale wpc->iomap.flags check in
  writeback
--

commit f4f7538054fc0ce5e97bd1cf5ad27c0075c5ad9c
Author: Andrey Albershteyn <aalbersh@kernel.org>

> iomap: use fsverity_is_building() to check for fsverity IO
>
> Recently, inode gained new I_VERITY_BUILDING flag. This flag indicates
> that inode is undergoing fsverity metadata construction. Previously, it
> was indicated by stale iomap flag on the IO, now we can check the inode
> instead.
>
> Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>

[Severity: Low]
This fixes checking unmapped or stale wpc->iomap.flags in
iomap_writeback_handle_eof() before iomap_writeback_range() maps
wpc->iomap for the current folio.  Should this include:

  Fixes: 63e242afa466 ("iomap: introduce IOMAP_F_FSVERITY and teach writeba=
ck to handle fsverity")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202165653.7679=
61-1-aalbersh@kernel.org?part=3D5
