Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254574;
	b=1QLE/bQ5ewjpmZGZAoUWk2w4ynSA76OeSEto+JzHPkdmls6A5MuxN5gcxqLmutCK8aQC
	 eNWPJfT2csRUlVoKoZNorFfxzRy1Lw7BDtXQx1dkxuH2fZ9zswmP3GC1pQj9Vxu9kmflw
	 eHQGE44165ZWZ8vMfDi2Gq0AOS8csTE10o2uuWbTZIBJ35Agm0eSaM3QYwyJQzjLfBRMO
	 iWz0go2Taj+TVkwW9QjqdKjWvzGRXQovnpQEWDctnIcEeFwuPuchoBl62EsaiizlMfLk2
	 +VYvU/DCHNRw9rsRuuyKZbW/YdCWHkjFb67txRiY4HB9h5DQkUNeXTT99hJK+N+cH4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gp98w34U5ua6JpAlnKjPKiIfYXM+3BNI9FUjnb9CIN0=;
	b=vXEcNS3e3Eeob7OciuThOOOwmhG0SW33OYQHeIrwe6jaFvZU6r1Ntlx86v4yICzavZ41
	 p6ejSj9cxLSxnHJq8TrENzwzWrdyPuEFU6JSCAMrlZvKin7TfqezLWQravDM3SRRC9uSZ
	 lhJSq7tfMWD4CxGPWW/ARaJwMBmsOx0k7OGj7mA4/quZh+7qvULv0ex9fWy29FfLR8NNF
	 dIWJloWQ/YKwYXx2DpuaeniTzt3tCSi5Z2FXomnQh7UPMg5BvD44lIuBBr12R8jL1oBnr
	 QL+p+s557W5MzI9Dn/Z/9zox0SUOq+1gPTDVbpYmliMwSp0KErdwfhz45zBuN8tSG+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iyrg1OlH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C376606A32F
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iyrg1OlH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0571F01565;
	Mon, 14 Dec 2026 13:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254574;
	bh=gp98w34U5ua6JpAlnKjPKiIfYXM+3BNI9FUjnb9CIN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Iyrg1OlHF0dEoy0R1YtlWyEXzfnwmp/CeI3jDY46+sfq7zbrf1qET7hfEgDDU5/jR
	 aHrOqtF/lBcNlN3F3pXEjTjZYsNBgWJNSCT5A0zEM7OIy5HKh0Z0ELnVviMXF3Ly3j
	 rPOz8OXbzADliz9irc2FWcKG2DSX72jsp+Yib3gEFvHd3Evo0fNf4T1QaT+iblvCHp
	 8hmSTCQ6a9vn4jc+mI8dSuK9o9BUz37gWdMk1fXUV6m9Jtbkankn+ywvVbbKs/gQPZ
	 KDDusr6LiN9Uo2dXYJ7ej3GMLNuVcxJ+ucOzefc5h6xm2SYiWWHhS7NulAuPQGwRPe
	 oziS+LsCzo5OA==
Message-ID: <sashiko-outbox-268584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] ext4: fix data loss in inline data conversion of
 regular files
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214130526.1892040-1-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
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
Date: Mon, 14 Dec 2026 13:22:53 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 2, and 6-8: no issues found.
- Patch 3 ("ext4: restore inline data when converting it to an e..."): 2
  potential issues (1 High, 1 Low)
- Patch 4 ("ext4: retry inline data conversion on -EAGAIN"): 2 potential
  issues (2 High)
- Patch 5 ("ext4: convert regular file inline data through the p..."): 7
  potential issues (3 Critical, 1 High, 1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 3-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214130526.1892=
040-1-petr.vanek@e2b.dev
