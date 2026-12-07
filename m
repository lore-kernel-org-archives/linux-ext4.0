Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669545;
	b=s/o5gvqlWWAWowa3izBYS0+lsO+gF1bOAucm66Gv+4CblPmubHyJFaB9MUeNtaNHgKWt
	 kHS6E/t848JJnbIMPAr0qaaUkBYUfUkeepBc2+T+0sZtUb9mH7IT8HAZj6eTl+/s/tjY/
	 pzndSXKm1yzEG7RIW1m4git4+uUsv/04tmayug3U5BfwSWd6z6mFJ2osaqMfRkvJZyZIc
	 QIRBFAQJdxgub7k5fAKqXil7bLDgN4ti4u6GD3slDw+NAmGKGED4HAw6fJGFdoPi6mTXh
	 7QLk6lEjpgIy9VjZHbL04VhByEplGZqsYC3DDRwwbeeukL043JI/u/mfXGpFlySalVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3PhqPnV4Bg4s7s1JqSV8X4sK+0xtAkb1CiqCW7C512E=;
	b=qchK7xZrSr/FiyF71VZAGZp74oyXqMW+hX6OHD5XptqcKxlEuYgWgH4Bh+Tu0d8ksp9n
	 R+yDI21J+xzubZMyWVHjZMshpYBGcQDn5hdQYedJ1ZXSPsZSx61WuN7c50yeCiBnSRq0N
	 gK0gO82ocHM04sBi52IeODQPRcCaAu6/KY+fnn0mlinVUZ8U53IBo8HBu2UNcozNWwX+c
	 nx1XhFZfAu6WHzHr+0t2Wz//4gPfOkpqMmn7QS9qnV/yawGbv3w+OaFIzsRgnH8lybyOP
	 KZQJUm96+cO+oA2hwufySBxOzBZQNDVG6OYL2alrUhq0hettGBF8j3Rr9qFBjaLpIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWgH4RjW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC58606A31D;
	Mon,  7 Dec 2026 18:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWgH4RjW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFDCF1F00936;
	Mon,  7 Dec 2026 18:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669545;
	bh=3PhqPnV4Bg4s7s1JqSV8X4sK+0xtAkb1CiqCW7C512E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EWgH4RjWSXeqaF1cNJZxtYyKxqliKj4Tg6DMWDJ+rwG5PryrhPiUtdsMCH5C4Tkxo
	 uH1m4EskfiQKWApbncLvCAPdiArrpd+G3hO4E2FxhYV+kWEzqPIk2uHT/S2nX4HM2o
	 pbhaEL7iF8V1FWOIrWXF1JDLlQLAbRILRhqCgZ9/M47A0vxWbwqZF6U8yHX3Phgl+N
	 SvC0B7V+5T4nUIWZ3oiki3PSgAqe4//eTqXN9vOSc0ox247+9VFZer1c3KWIh9VLPl
	 sGtJ57k23kE/omfu2iGycvq50jLpAuI7XLows9SgedNwFOEoYaFDSZCTN2uABu/7ze
	 n8+75cjchqtzA==
Message-ID: <sashiko-outbox-254790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 04/23] iomap: use fsverity_is_building() to check
 for fsverity IO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-5-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-5-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:52:24 +0000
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
- [Low] iomap: missing Fixes trailer for stale iomap flags check in
  writeback
--

commit f117f7c70fad9ff971e5376bee1621d2d414e302
Author: Andrey Albershteyn <aalbersh@kernel.org>

> iomap: use fsverity_is_building() to check for fsverity IO
>
> Recently, inode gained new I_VERITY_BUILDING flag. This flag indicates
> that inode is undergoing fsverity metadata construction. Previously, it
> was indicated by stale iomap flag on the IO, now we can check the inode
> instead.
>
> Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
> Reviewed-by: Christoph Hellwig <hch@lst.de>

[Severity: Low]
This fixes a bug in iomap_writeback_handle_eof(), which checked
wpc->iomap.flags before iomap_writeback_range() mapped the current folio.
Should this include:

  Fixes: 63e242afa466 ("iomap: introduce IOMAP_F_FSVERITY and teach writeba=
ck to handle fsverity")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D4
