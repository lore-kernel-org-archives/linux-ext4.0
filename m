Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114211;
	b=U9fMZ35FPL9Q5Tlb6CG33pfJsszXamK5+ugi6dOJ7B3K83Wr0DU6HjgBBfvQpd314k0g
	 23nkNBZecCgDluhwQiMHPgPxYqzM/rLGs4zPgo02mAsOZiWeO5PHuQR0wJlxvGl5At+NB
	 dNfEI/tkPbe5iUbqllTlXf4XU4YFvUJ7jbFny7QATr5zx2I13bYmhsK0B9q0sJKmg6Ruz
	 zFgv0odUdBe1T3c8b/l+EBdhap3d5vZ8MbMsWbhalqlokHsQ9ekMJMa73bjrILp0mkneL
	 5+uj5b3qyFtaWo5WK2I2mUKX+Rnj9HOhHBFIHe5ss6scAX11ohf86llk/DNE3fjJaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vZHIRlC8rwvjXPmkJ6FPnYBhTqkBXUpxgVHoANlS/P4=;
	b=ZqdB8NTbHqup+E7YM+wzegYn6WkUGs2YBuoLQWODVcGfGSEdl5qJCpeQTPQQBi2iJkMs
	 X1YcMR8t3ysxSTrwWShZpHWqP+1wReeOzucbsjwK7x8wcEsljCx9J7HkOdi0EpCG4a5uB
	 X16eSGLNLPahg1LjiH2wKCLjJvUXwoA7/i4VEFHo0miOd5isGkaSe1SebBrAvt9BzegyX
	 JR9VfXv6FD43JNDrlpQp0VbbVSiWNSK52+B0fK6yrD+ywC9yAlL0tgWjsOP9jNMMtlxDi
	 OKgIgf+hSuvzYEM6Yp1vsU1lzAy6yxc0uAReNnhSgfp04my2Gwp9g1fzyk8uOY4lgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUGkY987;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46C7606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUGkY987
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EBE81F000D9;
	Thu, 24 Dec 2026 12:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114211;
	bh=vZHIRlC8rwvjXPmkJ6FPnYBhTqkBXUpxgVHoANlS/P4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UUGkY987KEVU5D0i2xaRid+ZgVWN9dMOG0x/cedBZayylUhnbadoN+elEFoJZIV31
	 F9ahkUbNfkGGd2zURXicYdtrfICMR8j2FtNkPbNZqq5osoYi7xvmqX26AIwRCqoh9a
	 j0DMuMlAAJLGDalZcRBKwMT9zYFdAgPikfDisNC24HLzrLbAZeire9AtMj9WKalGCZ
	 yJM+7fqujEGmshEBtaNtFkbEzAP2QlEn2E7QiVeDFqCIbFgNmRfa//tYSKDMdCCHqg
	 bJ/gUJR9kjcdjrNxLOKPGD8HiE861Erc/y3a4NDY/pm4pKV7/JvjCVPCfTSCfWrI3o
	 XsDVkAj8qFnkQ==
Message-ID: <sashiko-outbox-287280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ext4: test the buddy cache of a group with a faulty
 bitmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261224-mb-faulty-bitmap-v1-3-ef15dd836a4d@samsung.com>
References: <20261224-mb-faulty-bitmap-v1-0-ef15dd836a4d@samsung.com>
 <20261224-mb-faulty-bitmap-v1-3-ef15dd836a4d@samsung.com>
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
Date: Thu, 24 Dec 2026 12:10:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: leak buddy folio refs on assertion failure in
  mbt_check_faulty_group()
--

commit 47c3433164d1a82cff81bc173c082c50a2adffe9
Author: Daejun Park <daejun7.park@samsung.com>

ext4: test the buddy cache of a group with a faulty bitmap

This commit adds KUnit tests to fs/ext4/mballoc-test.c for handling block
groups with faulty bitmaps during buddy cache loading and block allocation.

> diff --git a/fs/ext4/mballoc-test.c b/fs/ext4/mballoc-test.c
> index bd5dabf74b6fb..f9e90c34bc77a 100644
> --- a/fs/ext4/mballoc-test.c
> +++ b/fs/ext4/mballoc-test.c
> @@ -2834,6 +2834,164 @@ static void test_ext4_mballoc_query_range(struct =
kunit *test)

[ ... ]

> +/* The bitmap of TEST_GOAL_GROUP is faulty, all others can be read */
> +static void mbt_check_faulty_group(struct kunit *test, struct super_bloc=
k *sb)
> +{

[ ... ]

> +	/* Now the group was never initialized, and it is loaded first */
> +	mbt_make_buddy_stale(test, sb, TEST_GOAL_GROUP);
> +	set_bit(EXT4_GROUP_INFO_NEED_INIT_BIT,
> +		&ext4_get_group_info(sb, TEST_GOAL_GROUP)->bb_state);
> +	ret =3D ext4_mb_load_buddy_test(sb, TEST_GOAL_GROUP, &e4b);
> +	KUNIT_ASSERT_NE(test, ret, 0);

[Severity: Low]
Does this leak the buddy cache folio references if ext4_mb_load_buddy_test()
unexpectedly returns 0?

When ext4_mb_load_buddy_test() succeeds, it leaves active references on
e4b.bd_bitmap_folio and e4b.bd_buddy_folio. If KUNIT_ASSERT_NE() fails and
aborts the test, ext4_mb_unload_buddy_test(&e4b) is never called, leaving
those folios pinned after mbt_kunit_exit() evicts sbi->s_buddy_cache.

Calling ext4_mb_unload_buddy_test(&e4b) when !ret before the assertion would
avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mb-faulty-=
bitmap-v1-0-ef15dd836a4d@samsung.com?part=3D3
