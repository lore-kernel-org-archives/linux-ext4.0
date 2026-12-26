Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264510;
	b=uQojJjlq9gcHdS6NSvaWlhOQwunX4gGmaZtjO5MwOABYxsDcuGsINqb9Rit6NT4Zj+Ge
	 RUNPgrdLpfWMr83OwPKNFYweaJdqrPGrfJV+KONqEqPVPS48Kuss7Ppj1HI8FSgwUZbK9
	 c14UrhYBQpZdfOZ86yYMF41lHhKdlk342J/o00rzuxJFHbWa9Rg39ztu3RNDPfOLfvFia
	 bVODT+vFdrrHV6BFUpD6V4/cS4F6w/SI6TrXOXGZxDHrLR4gJMPyF1xFB6uUip0VAEysj
	 TM+1+laAg1IKDHB2B++m3Tn5JYSOQ6XbRYxU2ygabokP2w2JL04G/cQLnoLF+d0uTXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1R4eH+CSuycl1OaM9a4/5uN7byt2x0bqjXazZFX/c8I=;
	b=J0rmRNIAP5cmohIytyx9Xy5SKZHhYyqR+TFlIlUOqoVScYJ+upv0DNixPshmv7JQy24r
	 uLkG5nBOC/lO6UIQiNpyS673oWljXc7lUwHdtncKm1wio0yFU9gNewLsC7fPdS5dGKz+b
	 scLvnjQ/aZblN90iECr4Fbj+Nt93140YDSCGI2X/EI96B2EMuIy7IL+mFWxw8JYJK5gXB
	 BhEGEAriO0A7OVMaTK9OjGQO0Sk9kBR8hwb4YDORhH65u2P2Fv62l8WrcO89notX36i22
	 eDmhuIcxPP5suOQcwkQF8zOEYV8XoguGwTgr5tg9Azv7yWV9AMfEgDippOcuq4Gsgxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZ2iPaA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7298606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 05:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZ2iPaA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413071F000D9;
	Sat, 26 Dec 2026 05:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798264510;
	bh=1R4eH+CSuycl1OaM9a4/5uN7byt2x0bqjXazZFX/c8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jZ2iPaA8ol8t86drlfpVDNenOznbDKKkhnYXuEoKR8SQptCPg8smFoZcWJPU5rqmk
	 MLdJT7+lvQ+4moj0b2l4XV1hvjeha9juL92Njac7qCYEAseQogJzeKJdY0CtoVWxys
	 slou4fYj7ta4IPlzDfzAVhUqjlrrMKzTSvZO1rBcGTPg3xRKMiTOgjPdfMIbJH8Ngs
	 cO4lVHgpK3YVYCywf+nWH0wqXaxtUhx7rBM5IEl0wFrk2ezzVrcwoWn2vU8rIFZ264
	 0myBhtQXnxKb9pvC91XrtzR6svwjOXQ2EAcGTY5CbF9NjWBk/htq1yExQun/k9yIvz
	 KeCCrJ5/PPLww==
Message-ID: <sashiko-outbox-288690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: sync pending zeroed EOF block before WRITE_ZEROES
 extent conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingbo Fan" <fanjingbo1@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261226054328.55281-1-fanjingbo1@gmail.com>
References: <20261226054328.55281-1-fanjingbo1@gmail.com>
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
Date: Sat, 26 Dec 2026 05:55:09 +0000

> In the iomap buffered I/O path, zeroing an unaligned EOF partial block
> (e.g., via ext4_block_zero_eof() during truncate, fallocate, or zero
> range) can set EXT4_STATE_DISKSIZE_GROW_PENDING so that
> ext4_update_inode_size() defers advancing i_disksize until the zeroed
> EOF block is written back.  Operations that place written extents beyond
> i_disksize must therefore sync the pending zeroed EOF block first via
> ext4_iomap_sync_zeroed_eof().
>=20
> ext4_alloc_file_blocks() misses this synchronization when called with
> EXT4_GET_BLOCKS_CREATE_ZERO (FALLOC_FL_WRITE_ZEROES) and a non-zero
> new_size.  In that path, ext4_alloc_file_blocks() zeroes newly allocated
> (or existing unwritten) blocks beyond i_disksize via
> ext4_issue_zeroout(), adds the inode to the orphan list, converts those
> blocks to written extents, calls ext4_update_inode_size(), and then
> removes a linked inode from the orphan list.  If
> [ ... ]
> after kernel journal replay) and GCC/Clang W=3D1 (=3Dy and =3Dm) builds.
>=20
> Fixes: ee6539fc9eb0 ("ext4: defer i_disksize update while DISKSIZE_GROW_P=
ENDING is set")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226054328.5528=
1-1-fanjingbo1@gmail.com?part=3D1
