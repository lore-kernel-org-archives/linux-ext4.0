Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110521;
	b=vLQSJZy0YqaQ4rDUv+3lH5Aso4E4dRRT/mx9Np4bTMwNXJrZkX/L5Ii1VklzrNpgl0Mg
	 jL2vkbpTsPski25bw7wp8z9QE9rIUDkvU83M9zw7RWqLKUQM3QIZD/2LHL8YjLR38xcyo
	 61mI1p1yfYBS0BFJWGdffeio22cM2FAfnVR4zmKkrVE9ODMrOMlHGphkax1/HIYU5hxW4
	 Tmm5xkArl6i2//ouBZZn6r4cpOz6jLcg3PqDilI7b3gUvQ1PPw1Ur/nWMt8wdNcWveAS4
	 ev9BlqlKa8K54s9g7jBJas3TyhfAWNsK4IT1KjDl/snHj+zXCECSbH6yvzBJRle6Mug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110521;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JNvF/s/wuct5GXX2IrFSqEJFmZnDznjXS3UBCeS4lTk=;
	b=1L+uZrToqIT+lx6etdh2WOyYmjD3sNAk41W+lDB/1fyjNi4pE/hunC+tNWjvrlI7bQcG
	 h+agA3RBwhtbX9asa/iC2CabU70PA9qp9FFjxCGI83zYpMjWeRHS9Z0BUDiHpmdAvtWh3
	 cFTnfn4+i9mzxkJDF/X2g+T5y8JkopHVLWwWv2N5PIn64lnQkgS9WZNv6Rdixs9lKOLVt
	 dxi2xA5pJQ4z7eF/yCZjqNLLd+tp8G5OB6koyTyTxp3e1z4Xdxh4dxZlwniZ1rEQBTMLS
	 TrwuTThI37HCcj1PQw6MVi04ovU7awcESClSM1sq23MU2vJ+bzEfSF8AfwMqV3bRhCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyQ8Xq2B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B00F606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 11:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyQ8Xq2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BBDE1F000D9;
	Thu, 24 Dec 2026 11:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110521;
	bh=JNvF/s/wuct5GXX2IrFSqEJFmZnDznjXS3UBCeS4lTk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fyQ8Xq2BrwJPCpSqqpXto1O2/N0oHSP3UNoPm7hzZA1WUeuMFqnJKSsUI+Fz83uGw
	 jwOwvlnAre/ZEA5+wF/3w3r191DX21JkEc14T54kexNrzqnXoY/8jdRW+M6UguxjOc
	 9LJ2k+fKA5FXqjGfrIkwFsMTT1JkupfRqkdYQapv3mSsTmw5HKjhmWYlMsmTmriUtB
	 hS12nz/y9I59qqz7hysocCAMalkFxrbMZ/x2BKLJn4D38d799sOAofZuY2srM6sks3
	 4pAh5TNR1XKpynBRGhIZmKBtHJb7/2ZKoJqOeELCd29MiyTAAgRtDHYuoZ2CDi4Pvr
	 4Xu+JcPSyT1cA==
Message-ID: <sashiko-outbox-287223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] ext4: use-after-free of the extent index in
 ext4_ext_search_right()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?77+977+9IO+/ve+/ve+/ve+/vQ==?= <liusec_0x23@outlook.com>,
 =?utf-8?b?bGludXgtZXh0NEB2Z2VyLmtlcm5lbC5vcmc=?= <linux-ext4@vger.kernel.org>
Cc: tytso@mit.edu
In-Reply-To: <PH7PR20MB5394CD726026DCA3AF852CC29D26A@PH7PR20MB5394.namprd20.prod.outlook.com>
References: <PH7PR20MB5394CD726026DCA3AF852CC29D26A@PH7PR20MB5394.namprd20.prod.outlook.com>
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
Date: Thu, 24 Dec 2026 11:08:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ext4: missing Signed-off-by trailer and corrupted Author header
- [Low] ext4: missing Fixes trailer and wrong introducing commit in
  commit message
--

commit be9f943b235d3bb636069cc29894cceed018fc49
Author:   <liusec_0x23@outlook.com>

> ext4: use-after-free of the extent index in ext4_ext_search_right()
>
> Hi,
>
> I think I found a use-after-free in ext4_ext_search_right(). It looks like
> the old d7dce9e08595 fix ("ext4: do not use extent after put_bh") missed
> the index pointer used inside the loop. That patch copies the returned
> extent before dropping the buffer reference, but the intermediate ix is
> still used after put_bh().

[Severity: Low]
Is the attribution to d7dce9e08595 ("ext4: do not use extent after put_bh")
accurate?  At that commit, ext4_ext_search_right() still copied
ext4_idx_pblock(ix) into a local block variable before put_bh(bh) and passed
it by value to read_extent_tree_block().

The use-after-free was introduced later by 9c6e07191379 ("ext4: check for
inconsistent extents between index and leaf block"), which changed
read_extent_tree_block() to take the ix pointer directly.  Older stable
trees without that commit are not affected, so the commit message should
reference it and include:

  Fixes: 9c6e07191379 ("ext4: check for inconsistent extents between index =
and leaf block")

[ ... ]

> Thanks,
> Aurora

[Severity: High]
This patch is missing a Signed-off-by: trailer, which is required for
acceptance under the Developer Certificate of Origin.

In addition, the Author header contains corrupted replacement characters
instead of a valid author name and should be fixed to match the
Signed-off-by: identity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PH7PR20MB5394CD7260=
26DCA3AF852CC29D26A@PH7PR20MB5394.namprd20.prod.outlook.com?part=3D1
