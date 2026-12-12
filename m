Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093858;
	b=hHYFTiQAgZO2puA3Qh43uHjeuP3VOLPgYW4oiSkwYc0/EtnC/K12xVyiIiolX4FrNcBk
	 LLrwM6T68LKIYJyMbHCFIB4mk8XkM2a4t+nVQmCAsllLb87NZbp0nLRJRvxTfvlKQFiZ8
	 aoWuranZ0mTmdYPz5U5s+MJM//2+TNw8B6yvCntF8roznLYsgkpNlPFM6xe7cKiVvPr4x
	 kYAlXQSgGeIEQBK0N38AdSmOgmFE/runkhpwe0BnHWzS7BvU7QG0yp3a/fCPTuGqJOiva
	 4Wv2Ng3mBTF9aMha03M4NeMN6OAXMpNSi+Vpo12ZdfgkJ1PQFXm6NPnQ63bhhzxSceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093858;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qt+F+NRwOEYSKyaBb1PaL/+8uxxHlv+CUQFabx/a88E=;
	b=k3G8z5iXariv4ItDVcjKumU5ZInopKsuiQHX3oYAwR7IJSEuyrF+KY+ExMsMl9Cx2J1u
	 I3Ud/sMHIjm174c58YeLqMI3tPo9YcXP4OdsS4e+fQTZdnpMxxVR5xlF3QkIMDjAgKDn5
	 gSXXpBCmoP5tMxlitXB2VlW0STZhVFJLktGX4LgRbha25KzmwR5R0WF7XS3SYAlrGg6Zq
	 Up9b+WRd5qB6w/6OpPzyTyYTaUxlYqE4yV+FpUdS+YZ64MXzj5UVnlxQAmPQ5t4K1soaR
	 Mi5KIdMNnX93eMg6qHWmL0sLzB/I09lHSS40ppubFMOeVZt7d9/yhYIiDWR87ugqJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JE99HmXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D40606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 16:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JE99HmXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52511F00936;
	Sat, 12 Dec 2026 16:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093857;
	bh=qt+F+NRwOEYSKyaBb1PaL/+8uxxHlv+CUQFabx/a88E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JE99HmXaIHlCAjYibaoj6Ac8wAwqjo7zvxOCQIMuErFAKzUBRkEq0pxlAPFaa0iH4
	 rKGel8rrqQIP748JIVg1oiZR4Fg53XY/s5xmPMBNA0cvi654eqdh/CTy1U+ead1Wm8
	 hs4qGiqzCpJGpJv89dH3hjGxwkxEBIJ8nKoZ9WgJXKDByvMYJMmTUDQqX6QYIi1yl6
	 3jo0ALR4B3fdB4vGlP7U2aJLD3kKKVoJC3aApDcG7bTAAoVoD9jR4251qhKk+bgdG9
	 LAJCt5ypvvO1QAEOdUWJU32J1P2iaSHX/a+Q7pC041Cwg7Pamm88mue9YkqWMcBk++
	 0frlf7H9ezwbQ==
Message-ID: <sashiko-outbox-265807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] ext4: keep the split failure and cover it with
 kunit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261212162122.916869-1-yifeichu24@gmail.com>
References: <20261212162122.916869-1-yifeichu24@gmail.com>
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
Date: Sat, 12 Dec 2026 16:44:17 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162122.9168=
69-1-yifeichu24@gmail.com
