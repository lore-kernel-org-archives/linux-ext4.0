Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651556;
	b=kvw6Mscu44Wz3gBFviGWDMIA6rEyLqyEKaBCr6ULsTKlRGtBAwGb1LSsK6MC/zwqWCLx
	 Zgfne4DftOPWYc7qZ/+WBNoUQ63x9FaIKNm0FWbhGCrjCLezpFDyrm2jhocKaLkm+qKRr
	 QcHuZTKIebWd0XnVyqp8An9Q5/kaj3xIz3snDFAFw2jt0Rux91zR/WPY+hwJqO9MMufGs
	 LsMIOYTRv2T/7124iICAZVYupDipul97iqPK8hqh6qmEP/jQvgejOHB9laA6i54+d65l2
	 +ei1kb2UDwSrDTmwcegmmQr2rjZNgg1jCsTLZ9Oe5dOMmdTOB+EFe1LJST5NrIJROIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=e0nqHb3nfgRmv8XTsUC9NqpfkzpWACOfa+3jzKL9pYc=;
	b=m8gVZDaCWDWOFq8zfu8wYkY0q6TS6XXWJ1Ol9cQb+sJ9CQQzr582b0GuM5LX//9krPPZ
	 x4UWLMWk2+MnEMSc4BkYwBgyBxDpDkwYuaeer2XQ21CoFq9V9sLeCN/ryAAV5eiVbOGc2
	 gsdxq4DomsFSPDWWiHqHsGyvakbvTo5AaKNk1+pwlOawPfu3KyqT3rGCUqB0vY5focnfQ
	 mQAPqDN7IwPz5syyq6Q24mbv/pD3ueTc4VAg1po5ogOeowvHHYBU69ZGQw3At/d6+Olxg
	 +aoLkdtmRfnZ1beL0L+vbOHFGORUkd+99Cmsgq1Q6cOo8XZfZPZ8/WR0grML2ZRPnkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwSV5mJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEEE606A31D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 13:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwSV5mJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71CEC1F00936;
	Mon,  7 Dec 2026 13:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651555;
	bh=e0nqHb3nfgRmv8XTsUC9NqpfkzpWACOfa+3jzKL9pYc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwSV5mJNqSYZ6o5KNR3JlzHuG06MGJmAgNRfUHvH1pYgo4N2i6jk2qso3cZ69Kz2j
	 88N7Ks66jB2pRKA9wIxPpi5t3VFDEep0MWYiVIMHI++lHFtIea5uzcQJr7x4JaLCya
	 BVzFj3yKWGiq/qwKT3CULJYGgdYCWKq/9cgjvLb6sO0KCnM+C2nf8PIt39uVVGDtHw
	 LCww6N1JTK2uYLm9UfpGvJ8JbQa4F8uKWc5xl5as4b+0faR/E9RvYqGMNQk0eYM1M/
	 vka38sgsFofykpIQSOhxmPYY9W45g7iiHBgtRbdJ5+LUEX/wjYR+15GYo/R4o+oxhE
	 UmSQaUaNaC73w==
Message-ID: <sashiko-outbox-254179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix memory leaks on assertion failures in dir
 KUnit tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Warren Xiong" <warren.xiong@ugreen.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <D11930959AEEC058+20261207134102.20858-1-warren.xiong@ugreen.com>
References: <D11930959AEEC058+20261207134102.20858-1-warren.xiong@ugreen.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:52:35 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> Several directory KUnit tests allocate directory private data through
> ext4_dir_operations.open() and release it at the end of the test.
>=20
> A failed KUNIT_ASSERT_*() aborts the test before the release callback
> can be reached, leaking the directory private data and any allocated
> HTree entries.
>=20
> Add a per-test exit callback to release the remaining private data
> when a test terminates early. The existing tests clear private_data
> after releasing it, preventing double frees during normal teardown.
>=20
> All six ext4_dir_test cases pass on UML. A deliberately injected
> assertion failure also confirms that the exit callback invokes release.
>=20
> ChatGPT was used to review the directory KUnit tests for cleanup
> issues, draft the fix and changelog, and design the failure-path
> test. The submitter reviewed, built and tested the patch.
>=20
> Fixes: dedf8d3fe774 ("ext4: add KUnit tests for fs/ext4/dir.c")
> Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/D11930959AEEC058+20=
261207134102.20858-1-warren.xiong@ugreen.com?part=3D1
