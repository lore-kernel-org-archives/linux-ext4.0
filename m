Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152778;
	b=1XcYqADdEuF8tP9nKyICuT5BD6iurARHc0G7SHPKDgQUH80oz7t059qNj2JNOzZEy9nR
	 H4TxJFCpEvzYxbBIsFV9Nu+r3gNO8Qodoq5NeH7b/ONqnlk28CzbTQGN7B5ycPCleRP9A
	 s7op1eNsg+kB9MVYFQp3/aNiynSL5WpS1WzpElWBPVrQ/A+X+gBhHX0D1iyi/SJyZCIzY
	 SrhdaaH7GB2p32iT8qzfP0MVLfIixd+CMiYJDe5TYpGru9LQ85tAE2phlXIHich7ZwsKQ
	 4bqmr82Fvmy9uhIGf4h7AVwbuugCmYM8ABrS1SmNJg2egOTXSAyrlt+8cVrdm5g14QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qWESz6CqKaaqGkKcrVNTrb8WvMM3+JINfNIIQ8sW6MQ=;
	b=aYNtdC1QJjiJd5SizndH6YKZZK32PoT3aFcJL8M97Zi3+UEtxyQm8t8wpDoCGFJDv6zn
	 ahwVRovYU4cXbXSWBr4CYMmsgWKeCYBtpINBkzw+uabNPZunZIJuy+Jl24dAOyojz8ALF
	 x2OVDsz/gHdC5v30VdtLk0m39XxTW9njBC5kZ1SrQz0InBU5UWb+poexgkgORIwW0G1Ro
	 T/imZKyeNcfBX1i/yMe5zYeqAB6RFdp/zm7C5dZEqC6ghj4NwTn3cyu/uJKcc9/3Mm8vJ
	 C6UzlLBlJ66R3n+cKH2w5QEXusT2tJ9LMpEbxShUFcQpafCQcXRUl1cCpfRfjWt4C1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx4qa3pp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C27D606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 22:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx4qa3pp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9231F000D9;
	Thu, 24 Dec 2026 22:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152777;
	bh=qWESz6CqKaaqGkKcrVNTrb8WvMM3+JINfNIIQ8sW6MQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rx4qa3ppI1Z77k/SKQGA+h46SgOAECDsKMc4ZURo590G5oYmX4o2O1p/rLLxg44uC
	 Wn04sKnrLSbZtRfYiBGBS2qABMxLbWzv7KbWfHAs2wZgQprqMX4uzwqSkCMHZoL0yg
	 d9X57iQ8umS8PozzDQ+2QDWMqbBhTjU8AOrZFkqwxZ8oT3VPlEpeSpT08ujpaQCFyU
	 grncWOc+P8LttKUZWyOFSF///iVydKmeM57OHLIW2gsQpm2OzNieVI4Fs9HSdQiBFj
	 euTiuKt/PiCC89k50+8YwlaIIFwe/lXQE4CWoOe2SwXnlyFGFSHE8bw6tQE/LG2S3x
	 G7jFQJtBv0quQ==
Message-ID: <sashiko-outbox-287729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/10] ufs: reject directory growth beyond max file
 size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, jack@suse.cz, konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, willy@infradead.org
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261223225121.304-3-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
 <20261223225121.304-3-ndokutovich@gmail.com>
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
Date: Thu, 24 Dec 2026 22:52:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ufs: ufs_add_link() caches folio at npages before s_maxbytes
  check
--

commit 159f067f57642b9b387db143bd2fe6500553ab9a
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

ufs: reject directory growth beyond max file size

This commit adds a check in ufs_add_link() to reject appending a new
directory chunk when doing so would grow dir->i_size past
dir->i_sb->s_maxbytes, returning -ENOSPC.

> diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
> index f23e607a3b2cf..0d73fa9d34159 100644
> --- a/fs/ufs/dir.c
> +++ b/fs/ufs/dir.c
> @@ -343,6 +343,10 @@ int ufs_add_link(struct dentry *dentry, struct inode=
 *inode)
>  		kaddr +=3D folio_size(folio) - reclen;
>  		while ((char *)de <=3D kaddr) {
>  			if ((char *)de =3D=3D dir_end) {
> +				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
> +					err =3D -ENOSPC;
> +					goto out_unlock;
> +				}
>  				/* We hit i_size */
>  				name_len =3D 0;
>  				rec_len =3D chunk_size;

[Severity: Medium]
Does this leave a folio cached at index ULONG_MAX when ufs_add_link()
returns -ENOSPC?

The s_maxbytes check runs after ufs_get_folio(dir, n, &folio) has
inserted the folio at n =3D=3D npages into dir->i_mapping->i_pages.  Even on
64-bit, a full page-aligned directory at s_maxbytes caches an unneeded
folio past i_size before failing.

On 32-bit at MAX_LFS_FILESIZE, with commit "fs: fix 32-bit truncation of
directory page count", dir_pages() returns ULONG_MAX.  A full directory
reaches n =3D=3D ULONG_MAX and leaves a folio cached at (pgoff_t)-1.

During ufs_evict_inode() -> truncate_inode_pages_final(),
truncate_inode_partial_folio() wraps *pend =3D folio_next_index(folio) to 0.
truncate_inode_pages_range() then sees start >=3D end and skips Pass 2, so
clear_inode() hits BUG_ON(inode->i_data.nrpages) if Pass 1 skipped a folio.

Checking s_maxbytes before calling ufs_get_folio() when n =3D=3D npages,
while keeping the dir_end check for a partial final page, would avoid
instantiating the folio past i_size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223225121.304-=
1-ndokutovich@gmail.com?part=3D2
