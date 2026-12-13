Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140636;
	b=Q6DC6PXFkpwBSEYtzrVdPhlXG+Q+gjI8Yk3l+u2z1XvSLMuJVtFiftXNhHakE6HpYIff
	 wEUiPpqUPj8kmUr3DCLnxdk2Bbf15eTvH4l9K9oFdp5JWVVA7i0wUYS8t4yZaWx2z2z8P
	 I09RmwMf8G9nfyb/B9uezv70fdZkGfYIxInIu54ZbY3T7O0M1c2VnN/X4uvmDRVpeKn1t
	 Br0LC06VYlM4kiCEgjb/Zr6UQB4sHheC/hCNXeV8Uj9BUKPYZFYl7WALOXvV+QF/kshsg
	 la+Y5Obab8FLgQ79CUAcEn4HZC76BS5L8f4oZ0KAtwa++KcD74ATmAiNE8ZXI0hA3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=avs+n22oX7T5/AghaUQlRSWxKYfmOeBBWfCQRpdc0HE=;
	b=PAnDUKvOVrsYRtLT2J8gAUMer/JHEqp1Kua7yzLINSUjl7ldw1Bs/lsPFk1k6g/k1Dov
	 AdaBtr1n9KonsFLNZAoOXaEey2obfmT7/pK0h7o1S0kSYQk2+R17RoJan3BL9NvxR/bgX
	 4ZCfviDSlwi7oCasl7eDiXIaE8OH5SULjMBMXbug05DdBRJBVJAtF+2QY0hz4qMzE+L1q
	 GcguOOv1xMa8RERjtQKN9jYBOrXSCMzSOtM3zS44yllpbM0c+IyTzsiFVo+lgdIsmgcFd
	 Md2VfgLjt8Yi4Vl5SAngzmHcA8XWfPFgdYLkikO3aU0EZM8nroR9Tm4CHXpdhty+jKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9aVuWdA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0F6606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9aVuWdA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAFD51F00936;
	Sun, 13 Dec 2026 05:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140636;
	bh=avs+n22oX7T5/AghaUQlRSWxKYfmOeBBWfCQRpdc0HE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Z9aVuWdAG1IO2M6DK5/lCsqRIslMu4kBf96dwuIDCgrb1X/+Mz8lfaQNjgPrM9Nui
	 nXuNPmPk6Wdvm9sOchcExHH3Lc3Ct3lz3sLFzwMl3ywjCtBkW72yCAH8+AtjsaVG4k
	 5F9ph9mY6hPnr/t9oFvz2aMRgQogDRDLWvnuKvMWx0giJ2dwiwI/H1wk1es9l95iIc
	 XGwcmoYhBlxSKpq+y74+0HMrsvOUMMmHD2+Y/3ffuy6ujjh3BOo1kNvkI/YNrCMXuQ
	 h2g36PVM+B8rnh+wx1b0XmoiBCfmaWfhAmKq2decIScb0yllXMY+2BQVzWBWJdeMF8
	 kMAK5kmmKDrRg==
Message-ID: <sashiko-outbox-266322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/15] ext4: add standalone kunit-gcov Makefile target
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-16-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-16-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:43:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: kunit-gcov target passes nonexistent jbd2.info to
  genhtml
- [Medium] jbd2: kunit-gcov target passes nonexistent ext4.info to
  genhtml
--

commit 055e2efa9a1d3154390f88751d7e15cf74069225
Author: Theodore Ts'o <tytso@mit.edu>

ext4: add standalone kunit-gcov Makefile target

This commit adds a standalone kunit-gcov target to fs/ext4/Makefile to run
the ext4 KUnit tests under UML with GCOV enabled and generate lcov and
genhtml coverage reports for the non-test fs/ext4/*.c sources.

> Add a standalone kunit-gcov convenience target to fs/ext4/Makefile,
> matching fs/jbd2/Makefile, to run the ext4 KUnit test suite using

[Severity: Medium]
Does the matching kunit-gcov target in fs/jbd2/Makefile (added earlier in
commit "jbd2: add KUnit test infrastructure and smoke tests") pass a
nonexistent ext4.info to genhtml?

fs/jbd2/Makefile:kunit-gcov:
    ...
	genhtml $(JBD2_GENHTML_OPTS) --output-directory $(JBD2_GCOV_BUILD_ABSPATH)=
/html \
		$(JBD2_GCOV_BUILD_ABSPATH)/ext4.info $(JBD2_GCOV_BUILD_ABSPATH)/jbd2.info

That recipe only captures fs/jbd2 coverage into jbd2.info and never creates
ext4.info, so make -C fs/jbd2 kunit-gcov fails at genhtml on a clean build
directory (or merges stale coverage data if an old ext4.info is present).

[ ... ]

> diff --git a/fs/ext4/Makefile b/fs/ext4/Makefile
> index a427f6f361e5a..247f45d52399d 100644
> --- a/fs/ext4/Makefile
> +++ b/fs/ext4/Makefile
> @@ -29,3 +29,34 @@ ext4-test-objs				+=3D inode-test.o mballoc-test.o \

[ ... ]

> +	lcov $(EXT4_LCOV_OPTS) --remove $(EXT4_GCOV_BUILD_ABSPATH)/ext4-all.inf=
o \
> +		'*/fs/ext4/*-test.c' \
> +		--output-file $(EXT4_GCOV_BUILD_ABSPATH)/ext4.info
> +	lcov $(EXT4_LCOV_OPTS) --summary $(EXT4_GCOV_BUILD_ABSPATH)/ext4.info
> +	genhtml $(EXT4_GENHTML_OPTS) --output-directory $(EXT4_GCOV_BUILD_ABSPA=
TH)/html \
> +		$(EXT4_GCOV_BUILD_ABSPATH)/ext4.info $(EXT4_GCOV_BUILD_ABSPATH)/jbd2.i=
nfo

[Severity: Medium]
Will genhtml fail here because $(EXT4_GCOV_BUILD_ABSPATH)/jbd2.info is never
created?

The kunit-gcov recipe only captures coverage from fs/ext4 into ext4.info, so
passing jbd2.info causes make -C fs/ext4 kunit-gcov to fail on a clean build
directory (or silently merge stale data if a reused directory contains an o=
ld
jbd2.info).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D15
