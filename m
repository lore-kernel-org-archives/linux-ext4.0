Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891228;
	b=HrbkBnBr3LWHg9JkWlxlBW9nH1/MzI8SCKfazjhucFd5bRlw5WlwKAAGYkuqVq7zRZIz
	 Ud26a+9IaCg3UnX6CRxWaGzxFmdGi4KdPCMHCfB2ndBNrFMdR4/PVPSkzpD/V5j9RfzVz
	 +FDc4bcPmNts9UlD5Ilm3/XB05DtbuDwJEVLFB+KwcgaWL9AcOgfCHMG5bSUUAVLIVwDv
	 pmP5VhRiro6DiJ5wAC12mBe2w8ABqqkaql3LZuUM0IR2FWUCaPzZXCsn9BV1en5dTSrtD
	 4Q6y5aWwsXv0eShRE80UsWV6b0ECvbQ+Yin0dSn0fYf3NZbTLpVW3ZvTlQMAT9ly3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6X4LWpnHUk0JYGRFOs5MH1PFkldL9RdUe5ac8tQPw+4=;
	b=UpAyXcRAsFJnsG1Nqe62PvXJXBEHycnHdBH4EGL243+N4EV9kjwAPvi1bPMOIERgsXc9
	 KptkwtrEXts474Dq/GNcnW7z8L8Ne0r8EOu5izMUbujkfoTzZS39D+tte/oiP7f0mq31G
	 QPpJvWmA7PetvThcfGrQCMpE2jhrxTukZ4Xskkg7u6iXqzUja2dEegSJbJ/TEjyozU3DO
	 y/COAcOqeUTuN/nDJu7/JEAvuwMHxesToYglzl6Feob0+sV6Lf48J49BfWHFOdW2c8NmG
	 aIKECZONdGt3B7/9RUfwLwZpEtuWMq66VgM3K+h3mxCF3PVuIqX5wVlsy5m8uSAocQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdQ+RNN9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCA2606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 08:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdQ+RNN9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB36B1F00936;
	Thu, 10 Dec 2026 08:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891227;
	bh=6X4LWpnHUk0JYGRFOs5MH1PFkldL9RdUe5ac8tQPw+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CdQ+RNN9cdPvQ9KXZUm1ICUf5MqiHjhmNst2SUHXPMu5uLVmiJg1PyjEI+2FjXMg5
	 HsxDuZLaCO2eJVv/toVuqfrcAcXMNL/cQUlSMhPKlQ3DyvMC6Bnr+5tIxGv9sW17oj
	 npA0106LV+VUpKNTU8xZuuDe0rdkIRaJ9EKoZhqc9yrLdOdUJ9biw/lWOGyKRfo6R3
	 mS1Q8PbZI1tzaH+vwAobrTQNfY74Uv4CMthPOOForBfCW7M8IBgtevYEcTu/cMNUeH
	 5NdJWXGYAzWIDohI/hN8ChwcfhabMxr8RjkHQtkf7KuRqvgMPTJ157WKQJLTh8CFdh
	 ZAqoGAXBMa2rA==
Message-ID: <sashiko-outbox-260529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ext4: kunit: test a failed ext4_ext_dirty() while
 splitting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261210080830.538569-3-yifeichu24@gmail.com>
References: <20261210080830.538569-1-yifeichu24@gmail.com>
 <20261210080830.538569-3-yifeichu24@gmail.com>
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
Date: Thu, 10 Dec 2026 08:27:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: missing EXPORT_SYMBOL_FOR_EXT4_TEST for
  ext4_free_ext_path()
--

commit 599a9d14c0a07389799ff3dcb4521b756b924271
Author: Yifei Chu <yifeichu24@gmail.com>

ext4: kunit: test a failed ext4_ext_dirty() while splitting

This commit adds a KUnit test case for ext4_split_convert_extents() that
injects an -EIO error on the first __ext4_ext_dirty() call and verifies
that the error is returned and the extent remains untouched.

> diff --git a/fs/ext4/extents-test.c b/fs/ext4/extents-test.c
> index 6b53a3f39fcd6..0b6736c4aff12 100644
> --- a/fs/ext4/extents-test.c
> +++ b/fs/ext4/extents-test.c
[ ... ]
> +static void test_split_dirty_failure(struct kunit *test)
> +{
[ ... ]
> +	path =3D ext4_split_convert_extents_test(NULL, inode, &map, path,
> +					       EXT4_GET_BLOCKS_CONVERT, NULL);
> +	err =3D IS_ERR(path) ? PTR_ERR(path) : 0;
> +	if (!IS_ERR(path))
> +		ext4_free_ext_path(path);
> +
> +	KUNIT_EXPECT_EQ_MSG(test, -EIO, err,
> +			    "split reported success although it failed");
> +
> +	path =3D ext4_find_extent(inode, EXT_DATA_LBLK, NULL, EXT4_EX_NOCACHE);
> +	KUNIT_ASSERT_FALSE(test, IS_ERR(path));
> +	ex =3D path->p_ext;
> +	KUNIT_EXPECT_EQ(test, EXT_DATA_LBLK, le32_to_cpu(ex->ee_block));
> +	KUNIT_EXPECT_EQ(test, EXT_DATA_LEN, ext4_ext_get_actual_len(ex));
> +	KUNIT_EXPECT_EQ(test, 1, ext4_ext_is_unwritten(ex));
> +	ext4_free_ext_path(path);
> +}

[Severity: Medium]
Does this break modular KUnit builds (CONFIG_EXT4_KUNIT_TESTS=3Dm) because
ext4_free_ext_path() is not exported to ext4-test?

When CONFIG_EXT4_KUNIT_TESTS=3Dm, extents-test.o is built into the separate
ext4-test.ko module, so modpost fails with an undefined symbol because
ext4_free_ext_path() has no EXPORT_SYMBOL_FOR_EXT4_TEST() export in
fs/ext4/extents.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210080830.5385=
69-1-yifeichu24@gmail.com?part=3D2
