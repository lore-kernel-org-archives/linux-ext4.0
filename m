Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529773;
	b=EgGpIZJwh7KTkH+y5wG3PaWFthaClDBpwUl6mCNBKddDHIZf218orwXR4kqmoAXk9iMd
	 kBBgkI1KFlJHZR/0f5tB5ZQiwguBTHAJPn9pj5rqb8+sBZ6Pd8NK2//L5V77ZVKdaObFn
	 canpxhCzS/S8OKN15DtFu7LFIS+QV7Kd14KjJLcrgeUErkjuMjwXtk7ljPaEkvOMEuTCz
	 kvw/vtws1YKvSbb/Y07iOD8Ozd+BRYdoayFYjf/P9zlNLNw51Z+aGqOaz7a+dFIgWKiKu
	 uCRobx7gOBZufM66DpLvWT7Ld/mB6sLWMVhSiZtUgidSkfKBK/TP+TeazQ02HggX6/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0XfK8SCzE23L3kluW0FnbI24nJjBZfsGOfV06EgQ04o=;
	b=0uNGSsYY2xN0AS8FIYU6D0xdG7DRXZ8EOXA5w6WPCtFZjrzlxMuDPySNQDIOnmLziaLG
	 QNurpULz5q2FXQLolDl1zcTYnTtn+3PaVP7d5aV+uAK7+JbTR8v07qIlmhCL2lP1wiNGW
	 Tp9YNvEIJG8Ekx6kIAHL/9EF6yY7L1l6qoPaR9M/UTAgwTVZBb9zlVPBVqacqxfDbIhRj
	 iT8vlebbj937M6DETPcybe6CFbehwpWmN12MK5u0NGuqqVHqq1X8SKDZLruVijOndsDII
	 CGbh8qXuV3RfWPsHc7GVUcSgOrSTmIkav0LQigZfRkSl+isREu1vJpCbUrNMcOtSd4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgjKKyw6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A14606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 17:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgjKKyw6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB571F000D9;
	Thu, 17 Dec 2026 17:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529773;
	bh=0XfK8SCzE23L3kluW0FnbI24nJjBZfsGOfV06EgQ04o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mgjKKyw6lcKzraAlE62EYBACV4nURpgVVJ1AW6M9tG3pidxhHqF+F1GcwXb63Aa4U
	 OVSM5rIpyXoceRjGFOEgpn/zp+hi/r/EaTo3SZhMRlzAi2uq6Z0M+xmen7STArWRtV
	 clkw0dDd7tYHVsWzgJ/gKS6rGHZcLBBKFS1lD3flAoBt5CzR7QjtFEMUoP1X7vjKZm
	 9Eis4JwFjLYItBkJyCszPj3al9yADvN3LizXgb/rRJEON9ezhkrmzYhKWLBPTbebUE
	 JAYrb6Rmb4gKqtRjsSA+P9X77swCOY8f11lYnGyugOJ073NltUPy3fs92nA0dK8GUq
	 hXruIm7QM6KZw==
Message-ID: <sashiko-outbox-275818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ext4: don't lose the split error when restoring the
 extent length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261217174334.1082289-1-yifeichu24@gmail.com>
References: <20261217174334.1082289-1-yifeichu24@gmail.com>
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
Date: Thu, 17 Dec 2026 17:49:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] ext4: ext4_split_extent_at() fails to restore extent length
  on insert error
--

commit f8ba6a7378c0ad700ae6eccb78f4dcccde80dc30
Author: Yifei Chu <yifeichu24@gmail.com>

ext4: don't lose the split error when restoring the extent length

This commit moves the extent length restoration inline when the first
ext4_ext_dirty() fails in ext4_split_extent_at(), and removes the
fix_extent_len label along with its restoration statements.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c3..886e03c57e965 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c

[ ... ]

> @@ -3316,9 +3319,6 @@ static struct ext4_ext_path *ext4_split_extent_at(h=
andle_t *handle,
>  	if (err)
>  		goto out;
> =20
> -fix_extent_len:
> -	ex->ee_len =3D orig_ex.ee_len;
> -	err =3D ext4_ext_dirty(handle, inode, path + path->p_depth);
>  out:
>  	if (err || insert_err) {
>  		ext4_free_ext_path(path);

[Severity: Critical]
Does removing these two lines break restoring ex->ee_len when
ext4_ext_insert_extent() fails?

When ext4_ext_insert_extent() returns -ENOSPC, -EDQUOT, or -ENOMEM,
ext4_split_extent_at() re-finds the shortened extent, calls
ext4_ext_get_access(), and used to fall through to restore ex->ee_len
and call ext4_ext_dirty().

With both statements deleted, execution falls straight into out:,
leaving the extent permanently truncated on disk with its second half
leaked.  It also leaves buffer_verified cleared on the extent block and
triggers the WARN_ON in ext4_split_extent()'s zeroout fallback.

Only the fix_extent_len label should be removed, since insert_err is
already non-zero on this fall-through path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217174334.1082=
289-1-yifeichu24@gmail.com?part=3D1
