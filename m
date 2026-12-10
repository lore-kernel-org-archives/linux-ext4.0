Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905414;
	b=JqyaBYEJFtuXfBxv/11lM5OlhVYkecGx+nlR2/ju8dSqolIscBXZe1GpyL7yRql0qKug
	 BQn6BTLEwSG/D6ANglkBdq7WnwSxNTFeZodHvxQHNubSmKWjRGHjdGj23e6bypSvtwG2i
	 WPU2zx8SE8Blk95QZm0A2rIAALCnOBy/8Wf/lP4mhAjHWsE3h6lCiWYl2Nygx2W5czeta
	 pOaOy2Z5/oZbYtZy+gLRX+MRPvKjEi3GHZfv4k6Z5PpqKTUKX3Ki0/cuWff7RWBEF5yYJ
	 eBj1/aFpbTaodj34zhurhBNhj3pubQuaBLmxGRnDzVaQTTAWWHvk20DVxQtpYi7X/mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7TkZp9wj3kRjhMAtF4tyYZ8GKfBG0gDnXJcqktyxW0Y=;
	b=1v3f8yfU65af6fT00xY1+JEzGfbJ8i+A6NkBESix3iQbiJ3AviBR/nGvxw5JKOyOyYTr
	 O20TumDQKWOYal2FQSwd7DXxL1fnG+VXSSpD5SFv4M1KmF8EgescNgeN1MkgZ42aryl2z
	 FonC3q8RyTAiPuH5glbZOqVA0kx8nmv0uKtonmP5i7Xz+r/X+eWAfOZPO2ndwCkGiO5+J
	 7mkplrAJDd14X2Q5pOCGmto7BfkjxrmXd2DDRt/3iJ1plWgMF2TK3caAEvsVgOTO3tlBP
	 gyVoIxWirrKilZOGRuxrhqTVV0+Yjs5ht9CgMvBhf5D8yNAfIfUulISVM2MB/Gh7nGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3gsY9Ph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA0C606A32D
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 12:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3gsY9Ph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B17F1F00A07;
	Thu, 10 Dec 2026 12:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905413;
	bh=7TkZp9wj3kRjhMAtF4tyYZ8GKfBG0gDnXJcqktyxW0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G3gsY9Ph8Aca0I6bBUZL62UZ1AsxtxWsDTCwopaLF0ajvnMLKpeeqWOVlkpRkl6Fe
	 HUXQx1E8DrTKKolZBow+kiHGIwMrEDp3qLD43Y+RyEpOtNZp9VhTnjv7VyqA8P5nht
	 mZGiTXDt4aadIvtzm9OI98JEapO2LPXMdT5WEYyOoV/Kf/NELn6/IqGFTGpK9tJR7Z
	 3a90ysmCr4Bahs/pr3J9EPWfhZGABNVGKXRJq2wAGk28RdXCuWowki+pn2NH1bSCCm
	 oktyNS6bn0PAqddGTnJZ4cI+/v5nWndPn1eFisOOP/3DBpbWmMEm4JpcH+WUYFPlYe
	 Aaxso2LWP2MHg==
Message-ID: <sashiko-outbox-261028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ext4: kunit: test a failed ext4_ext_dirty()
 while splitting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261210121228.584946-3-yifeichu24@gmail.com>
References: <20261210121228.584946-1-yifeichu24@gmail.com>
 <20261210121228.584946-3-yifeichu24@gmail.com>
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
Date: Thu, 10 Dec 2026 12:23:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ext4: kunit: memory leak of ext4_ext_path in
  test_split_dirty_failure()
- [Low] ext4: test_split_dirty_failure() duplicates logic and ignores
  param fields
--

commit 52635e57ccdb22fee45ad6490e19bb809ef69197
Author: Yifei Chu <yifeichu24@gmail.com>

ext4: kunit: test a failed ext4_ext_dirty() while splitting

This commit adds a KUnit test case to verify that
ext4_split_convert_extents() returns -EIO and leaves the extent unchanged
when the first __ext4_ext_dirty() call fails.

> diff --git a/fs/ext4/extents-test.c b/fs/ext4/extents-test.c
> index 6b53a3f39fcd6..b0db6e4550dac 100644
> --- a/fs/ext4/extents-test.c
> +++ b/fs/ext4/extents-test.c

[ ... ]

> @@ -990,6 +1007,56 @@ static const struct kunit_ext_test_param test_handl=
e_unwritten_params[] =3D {
>  				.len_blk =3D 1 } } },
>  };
> =20
> +static const struct kunit_ext_test_param test_split_dirty_fail_params[] =
=3D {
> +	{ .desc =3D "split fails because the first ext4_ext_dirty() fails",
> +	  .type =3D TEST_SPLIT_CONVERT,
> +	  .is_unwrit_at_start =3D 1,
> +	  .split_flags =3D EXT4_GET_BLOCKS_CONVERT,
> +	  .split_map =3D { .m_lblk =3D EXT_DATA_LBLK + 1, .m_len =3D 1 },
> +	  .dirty_fail_at =3D 1,
> +	  .nr_exp_ext =3D 1,
> +	  .exp_ext_state =3D { { .ex_lblk =3D EXT_DATA_LBLK,
> +			       .ex_len =3D EXT_DATA_LEN,
> +			       .is_unwrit =3D 1 } },
> +	  .is_zeroout_test =3D 0 },
> +};

[Severity: Low]
Could this reuse test_split_convert() instead of adding
test_split_dirty_failure()?  This table populates split_flags, nr_exp_ext,
exp_ext_state, and is_zeroout_test, which test_split_dirty_failure()
ignores in favor of hardcoded values.

Any new entry with different flags or expected extents would silently not
be checked.  Adding an expected error field to struct kunit_ext_test_param
and checking the return status in test_split_convert() would avoid
duplicating the test runner and keep these fields in use.

> +
> +static void test_split_dirty_failure(struct kunit *test)
> +{
> +	const struct kunit_ext_test_param *param =3D
> +		(const struct kunit_ext_test_param *)(test->param_value);
> +	struct inode *inode =3D &k_ctx.k_ei->vfs_inode;
> +	struct ext4_ext_path *path;
> +	struct ext4_extent *ex;
> +	struct ext4_map_blocks map;
> +	int err;
> +
> +	path =3D ext4_find_extent(inode, EXT_DATA_LBLK, NULL, EXT4_EX_NOCACHE);
> +	KUNIT_ASSERT_FALSE(test, IS_ERR(path));
> +
> +	map.m_lblk =3D param->split_map.m_lblk;
> +	map.m_len =3D param->split_map.m_len;
> +
> +	/*
> +	 * The first ext4_ext_dirty() fails, the second one (which restores
> +	 * ee_len) succeeds.  The extent was not split, so the failure has
> +	 * to be reported instead of a path to the untouched extent.
> +	 */
> +	path =3D ext4_split_convert_extents_test(NULL, inode, &map, path,
> +					       EXT4_GET_BLOCKS_CONVERT, NULL);
> +	err =3D IS_ERR(path) ? PTR_ERR(path) : 0;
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
> +}

[Severity: Low]
Does this leak the struct ext4_ext_path returned by ext4_find_extent()?

ext4_find_extent() allocates path from slab memory when passed NULL, and
test_split_dirty_failure() returns without freeing it, triggering kmemleak
under CONFIG_DEBUG_KMEMLEAK.  If ext4_split_convert_extents_test()
unexpectedly succeeds, overwriting path leaks that first allocation too.

Exporting ext4_free_ext_path() via EXPORT_SYMBOL_FOR_EXT4_TEST() and
calling it before overwriting path and before returning would avoid both
leaks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210121228.5849=
46-1-yifeichu24@gmail.com?part=3D2
