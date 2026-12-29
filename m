Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546570;
	b=C0wyY24gmvhhGtbU4rzEnb7e3GKgP1pkMAXnqxPliitzRNnhiJ3Ls3+sfCYPI8UVQb55
	 MpDoztptQtVHNYEyeS9L+9RvSUeyUxM2mI1hOFJUSKIHl0crJVX0anR0i+CQL//8uZlFL
	 y5bsH/g4d7jGGdVZCDPi3v+lR8mK1a3GbspVeIyGtYkcThsPeydRDSUKFJyk4/pIBOcAd
	 BW/N7p4wyQwKTQPui1FvzIfRB5NjxwmkgxBvIH88+6EqSS2S+a03SRaWJmy755LOsBbh2
	 MpormCMVOGj2LVcI3R7riJ/a0uXzJZqwi8SFH4WdbuMhQS3gwAszJ5K3W9/eRZNlbLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h6zPpHXee0wnwDfn2iehU4rpbkaOHJxLtHnGoSOzZmU=;
	b=sUwMd7PJXWL+m/Id7I7EHs7jowY4+f10UQ9cC+1QWNgpvp/BN4rSQNRyoep80SO2NQHt
	 1RGgEmSTF5mW4fOMeXeit5NKRO/GMpsiUU0OZcGViCfnosTIC5VVvJyR6eTqIfYU0Fdqz
	 DgKesbeJsFQiM661VpMB2gfhr5DRP/DHyalfuT3X2x9rZxDK3fcPgfgnQ+22rWyW7bGfK
	 7kSjifc776lL8fVjOomtNhWeO+qipeP6YQfFQaCDQ26AFQ+lpXk/Qq6giqdjUWczUcN30
	 x63+vdx44qEjWHNgHlTdsW8u0VCIKoViEVHhMV5lbe46wuU9WYrpYAp+3fItQ0ukBHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vpq9babq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65924606A335
	for <linux-ext4@vger.kernel.org>; Tue, 29 Dec 2026 12:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vpq9babq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2427B1F000DB;
	Tue, 29 Dec 2026 12:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546570;
	bh=h6zPpHXee0wnwDfn2iehU4rpbkaOHJxLtHnGoSOzZmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vpq9babqsLzRyLJIt5c29iYLzdde0LUDj3045hnESvCMnrGC4/zB6lywFaQRah60l
	 rHueFLsFA+d/5pU19BUma79OSB1D4P/nIjRW+c8/1qb/PtAl9wmv8oD5H1VkrC3pPS
	 TGhKJJKOk8K0degmycQUOBz5LUVX+7gG2AmdWoRmjfXosufRlMJFlnhUKVQecNqFeR
	 cMCsi/2In4Icn8MdpdrknbP63tcUNgoRCDKAk2lHpApOw/en95K8by3FHvUfnQkeed
	 DlGVkw1pNTpwLVya8cOHGCXVnv837x1/5aMS6/p1ueERHbfFpO3qWMWSeLhaCQCrNa
	 fOdeMwkuj1moA==
Message-ID: <sashiko-outbox-291489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reject resizing bigalloc filesystems with partial
 clusters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261229120948.3499384-1-foresthhys@163.com>
References: <20261229120948.3499384-1-foresthhys@163.com>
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
Date: Tue, 29 Dec 2026 12:16:08 +0000

> ext4_resize_fs() rounds the requested filesystem size down to a
> cluster boundary when bigalloc is enabled, but assumes that the
> current filesystem size is already cluster-aligned.  ext4_fill_super()
> does not enforce that assumption, so a filesystem with a partial last
> cluster can be mounted.
>=20
> When such a filesystem is grown past its current group, the resize
> code may extend the group starting at the unaligned block count.  The
> group-add path converts that block number to a cluster number and can
> therefore free the cluster already containing live filesystem blocks.
> The subsequent flex-group setup also requires the old block count to
> be at a group boundary and hits BUG_ON(last).  Thus a resize can
> corrupt allocation metadata or panic the kernel.
>=20
> Reject online resizing when a bigalloc filesystem's existing block
> count is not cluster-aligned.  Do this before changing filesystem
> metadata so that the unsupported geometry fails safely without freeing
> an active cluster.  Filesystems with a valid cluster-aligned size, and
> the existing rounding of the requested size, are unaffected.
>=20
> Fixes: d77147ff443b ("ext4: add support for online resizing with bigalloc=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Forest Huang <foresthhys@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229120948.3499=
384-1-foresthhys@163.com?part=3D1
