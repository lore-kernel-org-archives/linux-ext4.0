Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693351;
	b=cEBwQfkEOnQHgjx7lGQvytnBgEAzQnKGitJf/4o72p5vJ966cepwRJAgFyu4jAXfTkIG
	 wHmk8XLC5+lYhNz07p8fWCN8ddHGfYBPk3/XMBM/T/bbjAdzjKgvTNKsz7L7AAeiWixZj
	 IEe6KHRHOj5USa4K8Wa9Mk33SXB/vKZwf8229KxOelIyH9HGyg5jUknL8UFKI+9lqDvFS
	 dvbqEdqYK7VIs1K5b1qILAAFgiXE/kz57JWadX48uqV2tj/Zeb+BJwJJVY4Q0xTqtads3
	 0EyG0NnfGfyu9uQCz7HNgPumiJ+Vd8/VjeDlEPnA7hBq3qNXLinLkbRphGss1eqveww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693351;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dvb7fuEhi28fZ6j9Y5S5W3C4qjsF9RITX67Z7NsVUbM=;
	b=u2COFDAodc7gInOls/pws+k77KATBSTTh4NHqnpeGUD3lzsL+N7INRgHRTHd4b5sYdFL
	 ByeqiEGQkj9xfh9XRayA+qydyuj8fwkD3TzUN0NkMrPCVyCM3RoiUuPggWpbITSAIFp43
	 lTxbP5FNOx5VljTeVdyYXwiv6DWCzlIXMYG1Q/OH0xukEMsSzPszyj1xU2Volf0MaGmgb
	 tf0u3+95g/w0xKWkPcci7CUty1EVZDepcnsTu54D/77YZAtkGngRpRy2sjbb4cAVNYpi1
	 xwT2CFixS38PDVNQl8zrdPlX4nRWPMDsDoDYLdmaHSoHokMCq5pUo9hWy6DC5hrXIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrdkoD3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85062606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 01:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrdkoD3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BFFF1F0092B;
	Tue,  8 Dec 2026 01:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693351;
	bh=dvb7fuEhi28fZ6j9Y5S5W3C4qjsF9RITX67Z7NsVUbM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WrdkoD3qY9+tiOv1pxVhwAbUgEMo2a5Dg3toji/LuY2VdYpdUYjJx5Oj2CDthraPW
	 w7M51kaVSjwvzSh3TDbQ3HiKgzMGH0G4euAV14tBIdFLM5KmKr1hW1GB03EUp3ZxBw
	 SIV7an5qa2MQdAbRepY9ZS+CUHPEOiN6+w10QrNOP/TDj/FtXJSmusJio8v2z71Y2K
	 KzXlMBfqEdtB/MO5oBsBg6wojVQtgzXKVGqMYLC/iolKXdqZA2qFYX6cpy2/3s8apB
	 iAprIz8cdhvi4/2pE7GO6lXOdiXcBZ1/pQlUaJJ6CwpdC1P7Q+KIlEF1dT7FIHEgIw
	 w2o8p8hN4mKWA==
Message-ID: <sashiko-outbox-255518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: verify full block contents in move_extent KUnit
 test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Warren Xiong" <warren.xiong@ugreen.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <A552AB15CF3F09F0+20261208010754.39691-1-warren.xiong@ugreen.com>
References: <A552AB15CF3F09F0+20261208010754.39691-1-warren.xiong@ugreen.com>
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
Date: Tue, 08 Dec 2026 01:29:10 +0000

> The written extent move test initializes each filesystem block
> with a known byte pattern but checks only the first byte after
> moving the extents.
>=20
> This allows corruption elsewhere in a block to go undetected.
> Use memchr_inv() to verify the contents of each entire moved
> block against its expected pattern.
>=20
> All six ext4_move_extent_test cases pass on UML. Temporarily
> corrupting the second byte of a moved block before verification
> shows that the original test passes while the updated test
> correctly fails.
>=20
> ChatGPT was used to identify the verification gap, draft the
> change and changelog, and design the corruption injection test.
> The submitter reviewed, built and tested the patch.
>=20
> Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/A552AB15CF3F09F0+20=
261208010754.39691-1-warren.xiong@ugreen.com?part=3D1
