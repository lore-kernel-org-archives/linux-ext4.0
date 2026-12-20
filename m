Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757254;
	b=W2GtdN4Dws13lV25z3gLRKLX3bq4/qo589F9btP6YbxoRmhv0v8L/TGlDoECMPI+Fe17
	 6ROx3CNOVorfcsKF6I06evEHrmHLu/SHavOJxeC3CQ72T8uA9RU43JfmQFh3rXjhLtWfU
	 cntzz4eSjPNMzE7BNDjsZEBS/uFEHQZ2jq55ImbBdAwgIenz/5Ln3nWHHrnd8LWnDKg9j
	 bhW4JTb04wIqwQIPY8b9hPNY5rOXW36R2jch5E0deRIW1MSrejLdKhzDxcwwFdXWIE34k
	 lBgM0W8gkZdVFD9StO2Kl76lG52slJCkqxk/iQO5JQ9kB0JYiyWqBWcCWkPbvV+QdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nq2zZoByA6FA/5fCqzvt0Vpewr1miN6DaJvWQJNySz8=;
	b=0AhZrv/5vAhmDBJPk5oqNPjNQZXmObknn41nJXZNZzO8CR/jYJaGmMi1A2yG9GiP6phz
	 8C81saXeJriOEbiW97Da9U5/2J+HWhwHiN50yXjePks4pXVpGj3SjZEM7rgB7LODmAPN6
	 sGY+bVWJ303m7olwfA75QfBfETQejB56vSeIdgq3OP/3TciIF/w/UD8gP/fPrMUVaT+/T
	 tw7FNTFiZUQtEqrxf+BX3i9VUys+R6Gfv9kAUSYMlw0oP6/7BO4CFT8anD64ni7j11Yxz
	 xqPCbXONMsBcRKIJlIa7n0ZZcRAKTUk8dsj/JdoH6bitg+B7wDsv/OYHgQRXi7VqVIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6C8mr4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038D2606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6C8mr4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B35CA1F000D9;
	Sun, 20 Dec 2026 09:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757253;
	bh=Nq2zZoByA6FA/5fCqzvt0Vpewr1miN6DaJvWQJNySz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N6C8mr4ki+h9QAd+6gVW7vITq+qQtPfwwN/fq5p6hkSEXWAcwGRgbD5EDTGEHr/LF
	 Y62Hjg4DpaBg1CRSM3QzF+hcc7vSE/T+H+7VkLvzgmfHzGZxzqitOT57mpNDo8nA1l
	 0qfUpEYVRNk22uqPQ6dExkgxSDQ4bgq+cDxQv7XOikAxuf9aQEGJoGBRaQpZZDVfCU
	 do0c980PyA3Zzbaw7/5us+NGm6xeoxFn4HQIYqw+1QZEtcbmUYgMnfUshFQLXYirNz
	 3+0uyHDIOiCqO2opWtMiTvHTFHtrxpbkvg6SP5W+fo/6+jr9X+QuXFPV782E6nkrX7
	 DLvEhLOJwemJA==
Message-ID: <sashiko-outbox-280191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/14] ext4: disable zeroout fallback in
 ext4_split_extent()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-1-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-1-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:00:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: disabling zeroout breaks 15 KUnit zeroout tests in
  extents-test.c
--

commit 079e0f2def65b8bafc2a1b3734b946fe91ddc60f
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: disable zeroout fallback in ext4_split_extent()

This commit temporarily disables the zeroout fallback in ext4_split_extent()
and proactive zeroout in ext4_ext_convert_to_initialized() to avoid a race
with in-flight endio conversion of unwritten extents.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c3..a8d0a0aa1d11a 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3512,6 +3512,9 @@ static struct ext4_ext_path *ext4_split_extent(hand=
le_t *handle,
>  	if (orig_err !=3D -ENOSPC && orig_err !=3D -EDQUOT && orig_err !=3D -EN=
OMEM)
>  		goto out_orig_err;
> =20
> +	/* zeroout fallback disabled temporarily, return the original err */
> +	goto out_orig_err;
> +
>  	/* we can't zeroout? just return the original err */
>  	if (!(split_flag & EXT4_EXT_MAY_ZEROOUT))
>  		goto out_orig_err;
> @@ -3766,6 +3769,9 @@ ext4_ext_convert_to_initialized(handle_t *handle, s=
truct inode *inode,
>  	split_map.m_lblk =3D map->m_lblk;
>  	split_map.m_len =3D map->m_len;
> =20
> +	/* zeroout disabled temporarily */
> +	max_zeroout =3D 0;
> +
>  	if (max_zeroout && (*allocated > split_map.m_len)) {
>  		if (*allocated <=3D max_zeroout) {
>  			/* case 3 or 5 */

[Severity: Low]
Does disabling both zeroout paths break the 15 zeroout KUnit tests in
fs/ext4/extents-test.c?

test_split_convert() injects -ENOSPC via ext4_ext_insert_extent_stub for
each is_zeroout_test case and asserts that the extent is zeroed and
converted, so running CONFIG_EXT4_KUNIT_TESTS fails all 15 cases.

Although commit "ext4: re-enable zeroout fallback" later in this series
re-enables zeroout, this breaks KUnit bisectability across the intermediate
commits and would permanently break those tests if backported standalone to
stable via the Fixes: tag.

Calling kunit_skip() for is_zeroout_test cases while zeroout is disabled
would keep the KUnit suite green.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D1
