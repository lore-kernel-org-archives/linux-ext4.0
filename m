Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114516;
	b=nq9yE5AUpeWFWMek+2ROMSsAmjHWnziSVMYdH0iMTY+G7mmmmAHldx9SSXAZ9GkK9PHX
	 AfnGLMf7rCny8m7mY90H/HavRGEdtKpJBsUxj07MpHvIOjKy3dZSHdd8MuQbzxUxhNP93
	 722M2xu0Z1JEmflJdT6NgkfpqTCQpp7Tfk9kmNe7BrjFdM8fuY32lQf1fmnhMUutQmfpK
	 FkWdFABsNRW5jg2xIVuwGQkSvyarXC9LDCx8dYOu/9h29IFZjJk+T5OQUBqaiq/KDkRTK
	 sp8bqA6xTNO8ETSDYrr6JpKLNBMFmid7B99iY5Uausd1GqRCg4GjSyL13IXLL8YEOLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JxaQ7YsdYTir3vHYMuyVkjz6I3HdBjo586MqEdZ2VWQ=;
	b=nWyrU/9mtvM9Y3YrVIHHNyNYO0+X49IHHLeXFLRW4Pfq8zzUNydvcXh7asyb8dxIxUDR
	 r+fBjRBqztbEgCFgW9PhOXWf/ab1nMga+3OZ33HvKnRJzugzLl2oCU4TXkdbK4z36t01+
	 fQx3qE4TqaosrfgSebrzUMuMvSQ/NJJ1DrZBSwFIm34yLF0wwWOLFIzRt96yQk5P1lqms
	 Rt34LJeR5QBbg63UUOY9FYbIu1Mw9uOqokNT4oZtsTh+7WoMbTkz/EA+ePM438+iTiUv/
	 bfTca0vXU+8JN9AUqYB5iZEwDJny3qIajZ10ImtNO0MgI72ljNsBKLWio/iuqsMhEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVJKZpiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91381606A31A;
	Thu, 24 Dec 2026 12:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVJKZpiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 479911F000D9;
	Thu, 24 Dec 2026 12:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114516;
	bh=JxaQ7YsdYTir3vHYMuyVkjz6I3HdBjo586MqEdZ2VWQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YVJKZpiZkJ2jf7xGerXFqglyPjUA8RFp73yGcS/pH+/OYmM4SN6TkQ7b9CGeVtVhf
	 pel9mGw6j9meGtjvf+gZvWTCHbdRl9XcG2VfDY1J5oSG3fiCmSEHhqxJH6YD1sr950
	 zipZnfIv/mqa3PiCLJSC6VF7UHzVR9pwjC0vleWiJq/u5vLmFVElSrwm0fAAbjdrye
	 9zZN1pIy1/YH2ODRVAr82yVJTxu4/nNPDlSk+J7N65mOBzo16dYqlCTPOtCRXgMose
	 LrS6rB95+jiYfvNL3dIHYSgGPV1CoCNRyWTPT+z47Ftv1pTOWuO51gZzf5dvSQ7PdF
	 VZwbBf8s99Ldw==
Message-ID: <sashiko-outbox-287284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 03/12] ext4: use read-only dquot lookup in
 ext4_statfs_project()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye Bin" <yebin@huaweicloud.com>, "Jan Kara" <jack@suse.cz>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Chao
 Yu" <chao@kernel.org>, "Mark Fasheh" <mark@fasheh.com>, "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Dave
 Kleikamp" <shaggy@kernel.org>, "Hugh Dickins" <hughd@google.com>
Cc: "Ritesh Harjani" <ritesh.list@gmail.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Christoph Hellwig" <hch@infradead.org>, ocfs2-devel@lists.linux.dev, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>, "Heming
 Zhao" <heming.zhao@suse.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-ext4@vger.kernel.org, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261223115636.275396-4-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-4-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: missing Fixes trailer for ext4_statfs_project() deadlock
  fix
--

commit 11575454364c6f6af99c7b48c84c48562fbe2c3b
Author: Ye Bin <yebin10@huawei.com>

> ext4: use read-only dquot lookup in ext4_statfs_project()
>
> ext4_statfs() can be reached from ustat(2), which holds s_umount for
> reading.  Instantiating a not-yet-cached project dquot through
> ext4_statfs_project() starts a transaction and deadlocks with
> thaw_super(), which needs s_umount for writing.
>
> Make statfs a truly read-only operation: use dqget_readonly(), which reads
> the dquot from the quota file but never instantiates it on disk.  This
> removes the deadlock; the reported limits come either from the quota file
> or from an already active cached dquot, so the result may still reflect
> in-memory changes of an active dquot.
>
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
This fixes a deadlock introduced when ext4_statfs_project() started
calling dqget().  Should this include a Fixes tag for stable backporting
and tracking?

  Fixes: 689c958cbe6b ("ext4: add project quota support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D3
