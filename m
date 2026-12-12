Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069496;
	b=IhZwYHWuKSD9clMny7pHVixZwSXIP/e3VO/emya1rt0FmqJ1cpLtTEw+bklmemClyMa9
	 DPlt6JBa0SXA/iUoaKVxE6VjO4yA7mGquZGLolPyC0VP2D7GWSNMV2QXnpdLjvee5adqz
	 3NuTLDaCaqJfRusN83UFZARcOuyYJ8UJmUeXh7PxpX1Qx0g8HWCk7TlL8yl/xd/2hXRtZ
	 BUFEXBxv/nN7eSmAVJk5Qy3BMuesBCkIJ4A413s9q0Xb1mCPZVOH9ZxNdm2EqXL0AFTAR
	 gnMTgiKCinevdED/Ktnx5wSu5fRYUexiovCj75kJGuJ6DDcboIZw68CSoWd+MGfP+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TqRZZOORzg74oGmb84pTr1pLtlqxtPePH6eu4K3jPvQ=;
	b=iL89co4IW2v17Euo4N9AwZdl06DDeLFQ/zvCkzfF7sevQBu+X20Vxs5t9k0REGkYqvKp
	 zh+J+gmbmvRxVjtapLemHLpmP9UyE15VtqWn7Zg8A0uO0oXOpicdSuNEeGHmmRkQ7debG
	 JKaP1bQKC9ynHWSrIalkm9zizAouMnR6ec3va71WDSSG4FLs/pjW8raaqgEAmE0L7729i
	 5+jwGO8uyzGQAM2BAOGS/3upVcKSQXhWVkxxmxwYpzbrzycMx+IH05TbWQ1S05my6waiC
	 jYNIilyiDqdLsyzDW3WPYi9ob/Z0NgEFduZQ4Hw7cnQILBQlE6WmxicN6Fap7Bc/sEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRhKlQkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23314606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 09:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRhKlQkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6C131F00936;
	Sat, 12 Dec 2026 09:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069495;
	bh=TqRZZOORzg74oGmb84pTr1pLtlqxtPePH6eu4K3jPvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NRhKlQkHyAZDEZjSGb7tyV5/OUJFvvMfVu000hvhmY5c2jilT/dLw5/LV/g5NJfP4
	 xzyveFNQWxXrecIwRGLcNiQac3iHPsap5/Vs2l3jF9Ig+fh+1MTrAoY/Fa1URp+Y56
	 eXY8fRxllUryeTp+8zkdLLozz21Z/TyRs3bYAKcY4yMID+X0aQFiYlQHgNwX26GSlM
	 29Jc3aevjZhLnJlnFMZK3tEHseFm9IcV95P29PgwQcpAvoMrQPo5ITOWCmFC2EczSi
	 jrKm6R5IIGxAB7CgOOsjr1JZxQKkUzQ1Yd15h/rm1DrtOUPEmGRY+X1CLLrkcGZXD4
	 SEs02dvdcAOKg==
Message-ID: <sashiko-outbox-265342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] ext4: use fsdata to track inline data write
 state and fix race
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261212-ext4inl-612-v1-1-c55d228e6886@certik.com>
References: <20261212-ext4inl-612-v1-1-c55d228e6886@certik.com>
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
Date: Sat, 12 Dec 2026 09:58:15 +0000

> From: Aditya Prakash Srivastava <aditya.ansh182@gmail.com>
>=20
> commit 7edbb323bab2b2a609016014caafdb651c898249 upstream.
>=20
> Instead of checking the live inode state (ext4_has_inline_data(inode)
> and ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA)) in the
> write_end handlers, use the fsdata parameter of the address space
> operations to explicitly pass down the state in which write_begin
> prepared the write.
>=20
> A concurrent thread (such as ext4_page_mkwrite()) can convert the
> inline data to an extent between write_begin and write_end. If this
> happens, the write_end handlers would previously miss the inline
> write_end path and fall through to extent-based write_end logic.
> However, since block buffers were never allocated in write_begin,
> [ ... ]
> Signed-off-by: Aditya Prakash Srivastava <aditya.ansh182@gmail.com>
> Reviewed-by: Jan Kara <jack@suse.cz>
> Link: https://patch.msgid.link/20260703045414.1768-1-aditya.ansh182@gmail=
.com
> Signed-off-by: Theodore Ts'o <tytso@mit.edu>
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-ext4inl-61=
2-v1-1-c55d228e6886@certik.com?part=3D1
