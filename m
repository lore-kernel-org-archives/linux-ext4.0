Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757000;
	b=RrC8DiCYnU946jt7SpZgFgQEaBqSJHqQE3r0QySXodM824woF5Ne/trdK/YM9MsN9a/v
	 8sD+0i90iJFyWuLbVTy6xM1g8GQPIyqy8nezwbSbcgQZ0pjbFN/bJHqiNR6uvVC4goSfG
	 qQR6kNDv2vr+PZ4g9VO+VjqrUxXjXxAUGEwo2WcN1DX5zAhMmEmdqHs+tEp2AbtbkzS/7
	 6CrtqVjH2FleqpmxxMpyqq5kXZhagHDv9c8RT5jK4oz0AtMx6eLVVuCtfwCnu73qdw+9D
	 Vc2xSf3Nx5clKxHBWWpIgcl8eHgNirxEBSdSw9uokO5RhnDZVi6nXsNkI8GWTQOH7zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0mOWjPHDxi18T/l0jh/l3MwnaEk/XOM1WcPrxqDEPBE=;
	b=Zrr7Ywzr/PgppFOyUOt1fsTQ3Ho0oSlC20rVfzZ4Z+RZERVcchYIEIdc28dvzpuw/XyT
	 a2P45Dka8l6G/+DJZmOZUJeWKwy0127f7emK7Gi/fMif1d97izkHspuRfYgjA8BfUNer9
	 yK9N7pSpgR7tuOsp+4vSd2a374gMZuyg0q4igSM5BO/iXXNgu7QNA1uDwjudwG5JthSLc
	 klS7iM4JV3o7qUrs4AdMZr2XEmAibFQf6YlCCPRe3DJTihDOYZU1O2I3pLc0zjyjLIGfp
	 aTTQq+GUADHCMV5i6Jo7LxtZen642Bn3x0IUzNOdCAZEsYBXn1oc9eUPtaxwJSGcWWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fynf1e8g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A21606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 08:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fynf1e8g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79DB1F000DB;
	Sun, 20 Dec 2026 08:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797756999;
	bh=0mOWjPHDxi18T/l0jh/l3MwnaEk/XOM1WcPrxqDEPBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fynf1e8gQoSPjNRo1XhWlhzIWCTL1yt+veMpC64UdIYUxdAXELz4HdlzuP84AOfQh
	 V0xucAbZiqporIPtTI25o7DuLRMeuAPGgfd4lEM1DzMW+tufgA9jXgn2EnPhtAxbAv
	 fOiV0NHH12uzk6QtkdFhj1ejF0JsQGvFZTFqYz0tgDJYI5moKyz3HoRenzJxVfrpIY
	 xcIKd/yTKnZZDXj2iVxehUGVbrRoUwEDEkJGOz35dnPoi4wsg6Fk7ZmvJV7Byp9YH+
	 KQ8+IfdlBM/izvaCZN1enAypsOZhpK3Kq82toK9ZyRgqk8M5TFiZ2+8nu1qAezpXFq
	 qvlEAUUffF26A==
Message-ID: <sashiko-outbox-280184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/14] ext4: reset resv_used and pending variables on
 retry in es insertion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-4-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-4-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 08:56:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: missing Fixes tag for c543e2429640 in
  ext4_es_insert_extent() retry fix
--

commit f62377ff1d9db998afa3220f8521141b5d8d50e5
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

> ext4: reset resv_used and pending variables on retry in es insertion
>
> With ext4_es_must_keep() returning true for convert pending extents, we c=
an
> wrongly double deduct reserved blocks in ext4_es_insert_extent() as
> follows:
>
>  __ext4_es_insert_extent()
>    __es_remove_extent()             # sets resv_used > 0
>    __es_insert_extent()             # fails with -ENOMEM,
>                                       jumps to error: due to must_keep
>    ext4_da_update_reserve_space()   # 1st reservation deduction (resv_use=
d)
>    goto retry;
>      __es_alloc_extent()            # preallocates with GFP_NOFS
>      __es_remove_extent()           # returns 0, leaves resv_used stale
>      ...
>      ext4_da_update_reserve_space() # underflow
>
> To prevent this, reset the resv_used and pending values before trying to
> retry.
>
> Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>

[Severity: Low]
This double deduction was already reachable before this series on bigalloc
with delalloc.  If __es_remove_extent() sets resv_used > 0,
__es_insert_extent() ignores -ENOMEM, and __revise_pending() fails with
-ENOMEM, the retry leaves resv_used stale and deducts it again.

Should this include:

  Fixes: c543e2429640 ("ext4: update delalloc data reserve spcae in ext4_es=
_insert_extent()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D4
