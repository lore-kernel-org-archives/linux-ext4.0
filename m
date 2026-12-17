Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513635;
	b=QktV43/CnK7HbwCiZ6WYEwKN46PL1TSocrD4INeU8cczqhQeJegIaSe5psqkUUYloq7m
	 IPrsf5o2KVIwC7klSVK7EvV3HA2URcXdj/0zH5FseY16UQxvIVP7GBsMlZPuvU6QSSr/E
	 J8rtgMnVBau1dm2+mD9TcfeIpjy8QC+rlbJTsycReKHeuC+D4yx8Xlpdc4F4Ayi2hOsZC
	 n9jZYyC1a3iQPJYPtjfkJPw/SAjB/mHqOLgMbaNKZDUY3CJFkYbDlQ3hjRxqVS/myk6ds
	 aK3wHm52yKW+TQAVh06/Fvv8Y5yhCRS1WojY5hEETJjKOtyM0iTayFBmOVS0dHffxpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j0T1KcLquAOUoXX/t0QynB/HpMQk6aOHP2e+dU1wUMI=;
	b=nztrAv1C9ZQ6c3RUZs6A1+Lyq8Nd3WrnH9IlRBK586BDb+j8fwP2/6VtCPmQgBk1DnSL
	 xPQfbnD8vplt7pJVc32I+FJeGZfBBD7dQuO9/7IQtoPnrYbo2OMbA4jURRQBMryKVSYSi
	 pfXVSMrGsfVPjfe7/i1axh7tRy6epu6jWt152JZDFVwqeekfnVNZWOTgRZRD4o40YkUcO
	 Sr1eY0GKzT/AbdhM3IPYRJV4mvwfzIAow6KJFKVbKG/gT9/P4xGS9MvMajeOzBKHmMtnh
	 QscIjbygOxC1bLqIioNO31Hazdsa84Jf5E0tymMe6V+xQYfSRlPR/Ryrl4By15/GhPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncgS9eAp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2DC606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 13:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncgS9eAp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 284851F00936;
	Thu, 17 Dec 2026 13:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513635;
	bh=j0T1KcLquAOUoXX/t0QynB/HpMQk6aOHP2e+dU1wUMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ncgS9eApfiNX+jrqFJ8RRjkbSDVnzXyIz1rt7v71HnXiJwe9f0Y46wIWgAl6jYBgI
	 osHTw2y1nJsFMEfW6ihFw445PlidcOytu4NAda2Sm/c45VoZWMmB1JSBqUI/5Lvs1K
	 ikWXo498kmpz93d0kMOxrDcmjIzGXj3O1O2LoJ5sdvtvSxGFQnNzMW2OC/kMvg6u/q
	 kIBddhT+oX+uckkR09V0unZPg2GfG+YeoKQ40kEGuixDhHn/XPy35fXW60C5iDAmKu
	 nBBUrFw+k0E+CbZIfVi+t3rASlB/SsNFyiFgHGieRHZrL0EsRbHOUaW6i/6S0znj1J
	 Qu6JrFkc8h8jg==
Message-ID: <sashiko-outbox-275335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ext4: test that ext4_readpage_inline() keeps
 uptodate buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Florian Schmaus" <flo@geekplace.eu>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261217-ext4-inline-readpage-v2-2-55c33154d563@geekplace.eu>
References: <20261217-ext4-inline-readpage-v2-0-55c33154d563@geekplace.eu>
 <20261217-ext4-inline-readpage-v2-2-55c33154d563@geekplace.eu>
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
Date: Thu, 17 Dec 2026 13:20:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: racy folio_test_locked() check in
  test_readpage_inline_link_and_iomap()
--

commit f91b5777b2cbe22a596d19ea2ef15e2c000e48c8
Author: Florian Schmaus <flo@geekplace.eu>

ext4: test that ext4_readpage_inline() keeps uptodate buffers

This commit adds a KUnit test case in test_readpage_inline_link_and_iomap()
to verify that ext4_readpage_inline() on a folio past index 0 preserves
uptodate buffers, zeroes the remaining buffers, and marks all of them
uptodate.

> diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
> index b3d7c51ad216b..0d9c6cb57f4a8 100644
> --- a/fs/ext4/inline-test.c
> +++ b/fs/ext4/inline-test.c

[ ... ]

> @@ -960,6 +961,47 @@ static void test_readpage_inline_link_and_iomap(stru=
ct kunit *test)
>  	kunmap_local(kaddr);
>  	folio_put(folio);
> =20
> +	/*
> +	 * 3b. ext4_readpage_inline on folio->index > 0 with only some buffers
> +	 * uptodate: keeps their data, zeroes the other buffers and marks all
> +	 * of them uptodate. Buffered writes after a delalloc conversion
> +	 * leave such a folio behind until writeback destroys the inline data.
> +	 */
> +	folio =3D __filemap_get_folio(&inode->i_data, 2,
> +				    FGP_LOCK | FGP_ACCESSED | FGP_CREAT,
> +				    GFP_KERNEL);
> +	KUNIT_ASSERT_FALSE(test, IS_ERR(folio));
> +	kaddr =3D kmap_local_folio(folio, 0);
> +	memset(kaddr, 0xff, PAGE_SIZE);
> +	memset(kaddr + TEST_BLOCK_SIZE, 0xab, TEST_BLOCK_SIZE);
> +	kunmap_local(kaddr);
> +	head =3D create_empty_buffers(folio, TEST_BLOCK_SIZE, 0);
> +	set_buffer_uptodate(head->b_this_page);
> +	/*
> +	 * ext4_readpage_inline() unlocks the folio, so keep reclaim from
> +	 * freeing the buffers before they are checked below.
> +	 */
> +	get_bh(head);
> +
> +	ret =3D ext4_readpage_inline(inode, folio);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +	KUNIT_EXPECT_TRUE(test, folio_test_uptodate(folio));
> +	KUNIT_EXPECT_FALSE(test, folio_test_locked(folio));

[Severity: Low]
Can folio_test_locked(folio) race with memory reclaim and cause a spurious
test failure?

inline_test_init() configures inode->i_data with GFP_HIGHUSER_MOVABLE, so
the folio created by __filemap_get_folio() enters the LRU.  Once
ext4_readpage_inline() unlocks it, reclaim can isolate and lock the folio
before the assertion runs:

CPU0                                CPU1
ext4_readpage_inline()
  folio_unlock(folio)
                                    shrink_folio_list()
                                      folio_trylock(folio)
                                      filemap_release_folio()
folio_test_locked(folio)  <-- true
                                      folio_unlock(folio)

Although get_bh(head) prevents filemap_release_folio() from freeing the
buffers, reclaim still holds the folio lock across that call, causing
KUNIT_EXPECT_FALSE(test, folio_test_locked(folio)) to fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-ext4-inlin=
e-readpage-v2-0-55c33154d563@geekplace.eu?part=3D2
