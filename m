Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083206;
	b=LRWpPhzGekbteENjQrqjamZ9mF9NutxNg3/EKi7w5UNUj9nFpq5D6UAxOrVwzNyyfpWU
	 2FFUn6EJT2hUWJ62x7GsdiywX2/22YYNRyL+65WBgm2uSB/alxr4CnVdEUtDTcThPbugN
	 64zoPjQyNFDfG/0EkDede7XZcXyGojSChYtHdnDi07RkdAAqKcq3X098JEHbFWWuGT5Cc
	 +A90nyZZBILrSrSRGhJk0/KbKd4b1jrnLF8qCIi3IlqWWNVHw2466/613PpRnVBOIUX4k
	 qBPjeWzGcY3zxft3em14HBrkjCykYgfyWSM9/nnkFunqMx60PsM1oIW8Ckoe8KpMaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7xjTatYqPXqEWNj9qKxfmyNpfWXa7Z5XAQbSMQrCfls=;
	b=BciDhBwbuAcwlBSq5q5Hn4MR8NRjUb85BLJH1LY0wMcSe8a5NnmQ7X8DoVbMfaLTaYzJ
	 mSWsLIBUSUlGT+q2uwCvOsjpuCiuzDptTHotJ7vIM/pyJi4uG2Jmuik+RYn2Lvh/8Thzw
	 K9XaFksMqopcgBlgoNlleOE41Ip4VIyilKmV80I3NxkhV8XBRvYWy2ViKkyTYy/VE2BYf
	 X3WD+542tK1kB3teQdVBNhjT4HIu4OBw0c8sMKsuzXMP07PrrgxexbFnW+UOjUd0P6wGz
	 ri5QqZQfqY5qD5Kj2/80ZCDpTW04Jo5eSLD/Ee+pkUJgB1P7y85A9/qyi3YipvQpDzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpgsGq6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB462606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 13:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpgsGq6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70ED01F00936;
	Sat, 12 Dec 2026 13:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083205;
	bh=7xjTatYqPXqEWNj9qKxfmyNpfWXa7Z5XAQbSMQrCfls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hpgsGq6VU8QFwSqvh7sNaJxsZ/KDj3QO4e8bBvd/6zLEZiZeIQ3ncCjk7rdYwcny+
	 VomE5u+ZtJVwf5yYVfxCWoEalZAV/trdpwy6wBzfa/3uYvi0xu9ZjHIg4Xxz/OBPxd
	 xZEIFqKxwucfyAmjQqqJGYEO+DJapCsYoVGEl6hdrnjrm0LMI9nGsHGXMdH5knvbWj
	 2DQVPtspFGaCNYd9bJMA/8ZqCRkg6gnnd7M+hfaio+Xty4HamBOUijV7TOFvNBScKg
	 6N9/jMTfr7irE0x2U23DFB+UB3DpJEcyK0ROsxTjDINR36twzxtKIUhmJbD27yLaP5
	 iqm5VzSlae6Yw==
Message-ID: <sashiko-outbox-265607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reject removal of a missing xattr entry in
 ext4_xattr_set_entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zizhen Liu" <pointerliu@126.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261212133057.1514128-1-pointerliu@126.com>
References: <20261212133057.1514128-1-pointerliu@126.com>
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
Date: Sat, 12 Dec 2026 13:46:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: Fixes trailer cites refactoring commit dec214d00e0d
--

commit c560434541440373f10daf778b66c295818dde0e
Author: Zizhen Liu <pointerliu@126.com>

> ext4: reject removal of a missing xattr entry in ext4_xattr_set_entry
>
> When removing an extended attribute (!i->value), ext4_xattr_set_entry()
> should only shift the entry list when s->here points to a valid found
> entry that ends at or before the list terminator.
>
> Commit e290c77088e6 ("ext4: fix OOB memmove in ext4_xattr_set_entry")
> currently validates the value offset before the value-removal memmove()
> when !s->not_found && here->e_value_size && !here->e_value_inum, but
> leaves the subsequent name-removal memmove() unguarded. When
> ext4_xattr_ibody_find() skips searching the in-inode xattr space because
> EXT4_STATE_XATTR is clear, it returns 0 and leaves is->s.not_found at
> the caller's initializer (0 in ext4_destroy_inline_data_nolock()), so
> ext4_xattr_set_entry() treats the insertion point s->here =3D=3D last as a
> found entry. If the bytes at s->here carry e_value_size =3D=3D 0 or a
> non-zero e_value_inum, the value-removal guard is bypassed and execution
> reaches the name-removal memmove().
>
> Subtracting EXT4_XATTR_LEN(name_len) from last then underflows the
> (void *)last - (void *)here + sizeof(__u32) length calculation in
> size_t, causing memmove() to overrun the buffer and crash the kernel on
> a crafted or corrupted inline-data ext4 filesystem image.
>
> Require every removal to be backed by a found entry (!s->not_found) that
> ends at or before last before executing either removal memmove(), and
> otherwise report EXT4_ERROR_INODE() and return -EFSCORRUPTED.
>
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified in QEMU on mainline v7.4-rc=
6.
>
> Fixes: dec214d00e0d ("ext4: xattr inode deduplication")
> Fixes: e290c77088e6 ("ext4: fix OOB memmove in ext4_xattr_set_entry")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>

[Severity: Low]
Should the first Fixes tag cite 67cf5b09a46f ("ext4: add the basic function
for inline data support") instead of dec214d00e0d ("ext4: xattr inode
deduplication")?

Commit dec214d00e0d ("ext4: xattr inode deduplication") only refactored
ext4_xattr_set_entry(); the unguarded name-removal memmove() dates back to
ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3").

The .not_found =3D 0 initializer in ext4_destroy_inline_data_nolock() was
added by 67cf5b09a46f ("ext4: add the basic function for inline data
support"), which e290c77088e6 ("ext4: fix OOB memmove in
ext4_xattr_set_entry") already cites.

Citing the refactoring commit can misguide stable backport selection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212133057.1514=
128-1-pointerliu@126.com?part=3D1
