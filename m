Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890508;
	b=D2zqZQd2YflBCj6IFDrK4Ew9/KOxRnwY59yzW5nCEkg8FkbypOzlrSp8pOdu4jfpNveq
	 uJtmlR1BSy5h8vM+N3EJ9yJkIDSVcG9HIOe5T+TKGcPXDN7SXi5uX+sX8LmbBeItrwOcW
	 fdnjSa/lBqqjpNB7FVvfsf64KIVPEXhI1M0GCWCGVVnLjru93TVy6+M8fX3P1BaAxLveR
	 kxT/3D3L3VtUmlodWYsYGf/rx6rN21cROzODPHU/G0ALtthjiuVZ8g8T/2aA1NkSsczcO
	 tsPEHKfl2B3ObDnA2dQU5my9ywVRa0RgL/yRsO4MARd37498hEpBIKlzGydx6P28hRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HjiivPyySYbudSmhmUE1Jw91D9Y7ud24EG8VNqK24iY=;
	b=dDMi0MKNEG9VY9Hf9/eDZf4TNe4jrrBHlwmFF3/g5wFrJJDvlNIte1TdfRbeeVqA5XHY
	 tyjULkO6dFYE3AkDjvz9fzlNDvIHUC6tYLJj8hTbnq5cNnTE2zkmSOVTGOY5RbAzuvw2I
	 REQcrGgoXUMb1uqCGSUw3nl1JCmVXEd4lGQbvj7OqGXTqn74F9MGfIibqDr0R9mAMNV4B
	 L640DL3nhqbVt4g97WClCmMfnIQKLbzhiTQPG1dIbLcJInIe0VidcaVPhasnWPA+1Ktre
	 YAgIBT6r4Tc1EhOpagvOViLGZcWEmr8nXv0HFmXBabPRfCZolS4eoMMslO3YzdBjikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRxpSYWL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AC5606A32D
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 08:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRxpSYWL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37931F00936;
	Thu, 10 Dec 2026 08:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890507;
	bh=HjiivPyySYbudSmhmUE1Jw91D9Y7ud24EG8VNqK24iY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bRxpSYWLz+NXHJbPQw5oJRwS9V11DoH8d7ANYs5Ra/jTm+sVoeIOm8yVPyFAVNRwW
	 dfMLSKTbrF2xud8rffqSAMOK7nyFq38pS6LTmUJGHhC6xF+byTp87XkhQoENA7GRqR
	 rNYQ4mFFCCZ7k1H+dFxYQ0/+kLJKWEyqz6QbkYKw4WNEyfsQn8cV8Ofk4Ld3AQWnLH
	 Dr4Vaa9likC+ghISL/SVThpxv3WvE06iojivs43ZSuFe/V9jSXVHRP/ZH+MAjM4bCe
	 CRRXx1VDm6/jBPsRvGNLgkvQilNXWQGjtLFEPThBIDsZeo6J7yXDnVdGUmuURz1l+j
	 iuQb2GhGxCDyg==
Message-ID: <sashiko-outbox-260506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ext4: don't lose the split error when restoring the
 extent length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261210080830.538569-2-yifeichu24@gmail.com>
References: <20261210080830.538569-1-yifeichu24@gmail.com>
 <20261210080830.538569-2-yifeichu24@gmail.com>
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
Date: Thu, 10 Dec 2026 08:15:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: Fixes trailer cites wrong commit 093a088b7635 instead of
  a985e07c2645
--

commit d36721ad80ef2d034fd08458fe65008eb388b884
Author: Yifei Chu <yifeichu24@gmail.com>

> ext4: don't lose the split error when restoring the extent length
>
> ext4_split_extent_at() truncates the extent and dirties the inode before
> inserting the second half.  When that first ext4_ext_dirty() fails, it
> jumps to fix_extent_len, restores ee_len and dirties the inode again, but
> stores the return value of that second call into @err, replacing the error
> that made it take the recovery path.
>
> If the second dirtying succeeds, @err and @insert_err are both zero, so
> the "if (err || insert_err)" check at the out label does not trigger and a
> valid path is returned although the extent was not split.  The callers
> then continue as if the split had happened: ext4_split_convert_extents()
> converts the range it finds in the tree.
>
> The kunit test added by the next patch checks the two things a caller
> depends on: ext4_split_convert_extents() reports -EIO, and the extent
> starting at EXT_DATA_LBLK keeps its original length.  With the fix
> removed, the same test observes err 0 and a length of one block instead,
> i.e. a truncated extent is reported as a successful split.
>
> Keep the first error: the split did not happen and the caller has to know
> that.  Hitting this needs the first write-back to fail while the second
> one succeeds, which is why the regression test forces exactly that
> sequence through the kunit dirty stub instead of relying on a real
> failure.
>
> Fixes: 093a088b7635 ("ext4: ENOSPC error handling for writing to an unini=
tialized extent")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

[Severity: Low]
Should the Fixes: tag point to a985e07c2645 ("ext4: refactor zeroout path a=
nd
handle all cases") instead of 093a088b7635 ("ext4: ENOSPC error handling for
writing to an uninitialized extent")?

The 2008 commit did not overwrite @err at fix_extent_len; the assignment of
ext4_ext_dirty() to @err was introduced by the zeroout refactor.  Citing the
older commit can mislead stable backport tooling into targeting trees that =
do
not have this bug.

  Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210080830.5385=
69-1-yifeichu24@gmail.com?part=3D1
