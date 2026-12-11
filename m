Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000995;
	b=Utu9ydG4pmhgRorofys2lZIxWYpuc9MbC0VfTorSaC52kAu+ZCNU08ZxATDi+rkzbkFo
	 soeTona1E/pYjMjuocc0MtXKfoN8gUsuP0zKAYkqw3ph5UVX4EP5MMTOoskwcgCt1/nov
	 T0dpgtOrY60ig6khVe7pri2fVxMdM9rl/RS5/P/2Z0h/shpbj1Co6BoZKj11FmoB1PdAU
	 ZYflYF/rhIOycGzetPVZvcth++C5ae8Y6XjOtQIKOip/CUQBFFVHR7CFDkXQBgLhbH7cd
	 Kj26iJR7bohGoqKcW+d1OJz76aCdf/Nb3Gq4G9gWxmRrW6Gy4dqP2Mrn0ywAtRkhQBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qKWQ3bC77UsxMeMZIdUMSdFJgVv1PVI0eG42NiicNAU=;
	b=B6imSly/JipJoxfU3+kzl541cKcBd/hXicHIuAzEi7Z24mu/lBrXMT6S8j9Kay90aKIC
	 xEZht5+NlDdpzC+fK1pd+A6RBXPhbblWgdpS3v82EBvV08hfBcsibl22sOJkm4ZWQb+wt
	 1m+wIiqO4kdFs0qQI9leWDjY6ezyXyS7pE+LZTIoE9I+2DC6slKLoxbuh214wqR/96jcj
	 lU0qN5KSaUdYRZ6gKiliGfrQqufztwtQwDjJYjpDlgbQEe3FZxbJkWreJST7EURXd4L+H
	 pmzuINUrva2pTZ3Sd/htt1uAo760uYv3T5L0t2YwiMfylnrbCsJj9Wc2Nar8o6bCkqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/cMwEgg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B82606A335
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 14:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/cMwEgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C6E1F01562;
	Fri, 11 Dec 2026 14:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000995;
	bh=qKWQ3bC77UsxMeMZIdUMSdFJgVv1PVI0eG42NiicNAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I/cMwEgglKl24YjqUPRD80DLCDPQIv2LrhKkMapDfvwGP965nmsISNFYHiYs9ofHk
	 5ewV3ji01IsKh5jmHlzGgTw19ftTkzTPox+IrdHHu4W8zv9QbAa2AtLatmC5T1V4N6
	 tfjBsWeJRc/DlhYaLITmqSj8asjnVKP6Q4mTBvf7ncbv8bjPP0XAxWzHND7P997Vcq
	 6AYPCoWBE5k4Mo3HWMgRBHlKR8ZaPmnqhLNf0wfAaOyg7SdQBZDMKnCFPK81yWzr6D
	 xImA+1WpOYCIaLa7NnPUeIi5ulXMEk61AHsIcghM4YtHq3jAb5qI4EVQMPm81CIltg
	 5iFWt6g+RCbxw==
Message-ID: <sashiko-outbox-263748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] ext4: kunit: test a failed ext4_ext_dirty()
 while splitting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261211142010.720179-4-yifeichu24@gmail.com>
References: <20261211142010.720179-1-yifeichu24@gmail.com>
 <20261211142010.720179-4-yifeichu24@gmail.com>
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
Date: Fri, 11 Dec 2026 14:56:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: test_split_convert() skips error check when exp_err is 0
--

commit 5814954818ce3c3a86d1a8897a24312e67e5c4f4
Author: Yifei Chu <yifeichu24@gmail.com>

ext4: kunit: test a failed ext4_ext_dirty() while splitting

This commit adds a KUnit test case verifying how ext4_split_convert_extents=
()
handles a failed ext4_ext_dirty() call during an extent split, using new
exp_err and dirty_fail_at fields in struct kunit_ext_test_param.

> diff --git a/fs/ext4/extents-test.c b/fs/ext4/extents-test.c
> index 6b53a3f39fcd6..4b65e95b78eec 100644
> --- a/fs/ext4/extents-test.c
> +++ b/fs/ext4/extents-test.c

[ ... ]

> @@ -414,6 +434,12 @@ static void test_split_convert(struct kunit *test)
>  	case TEST_SPLIT_CONVERT:
>  		path =3D ext4_split_convert_extents_test(NULL, inode, &map,
>  					path, param->split_flags, NULL);
> +		if (param->exp_err) {
> +			KUNIT_EXPECT_TRUE_MSG(test, IS_ERR(path),
> +					      "split should have failed");
> +			if (IS_ERR(path))
> +				KUNIT_EXPECT_EQ(test, param->exp_err, PTR_ERR(path));
> +		}
>  		break;
>  	case TEST_CREATE_BLOCKS:
>  		ext4_map_create_blocks_helper(test, inode, &map, param->split_flags);

[Severity: Low]
Should test_split_convert() also check path when param->exp_err is 0?

exp_err is documented as "0: expect success", yet the return value is
ignored when it is 0 and immediately overwritten by ext4_find_extent().
If ext4_split_convert_extents() fails after updating the in-memory extent
(such as on a late ext4_ext_dirty() error), the test would silently pass.

Checking KUNIT_EXPECT_EQ(test, param->exp_err, PTR_ERR_OR_ZERO(path))
unconditionally would cover both the error and success cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211142010.7201=
79-1-yifeichu24@gmail.com?part=3D3
