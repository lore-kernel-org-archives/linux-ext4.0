Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152777;
	b=gh/wX8DDKGrxOQ4V+qpISkD+TvPH1KxtvcfC1pZA8DSQ5VPCJ9J/QkCrn8vKuiCUtR+F
	 cme7g1VKIywW/uxiIANsuQ5XgbIzVe2jXMsQRTlSsmdW1xoWCPlM5wLLtV+Td+uYgveQx
	 62OU+94VFL/dq3+kQlVyzhcGviJ7grqdz+yNOu1PxWl8G2d9cMmhmpPflkLGzc/rwZQAN
	 3855hUsblqtI+Oy1P80MsY4Vx9xpx7KVuiwGC3jghFepQDYIbD4P/o+UPtg9QppG9Hpf1
	 ZF1Tv3s0j8U+e8zy6pJ0cVYgZ/G0gZ2ptxRC3Vxr8khxj9BIi5btiPMzpCfijaxcDWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VB3QY/uc57eMIH3v3feh9DyLYHE41uHxhSaSBFhh/no=;
	b=qtK6KbBPysAVhczOpOLlNaZBBu5r+gweoi5OauLMFjH7G9jWVrLbw37AJn2lB71CtSLO
	 Smn4a30txF3aWpY98zgWVlIQEQPRgfrb0nehv3BGj7QOqgEc3MM3yZ8UafyDvxEQHH1vr
	 ow6yWqLcHCOJTMIH0AyWR+tPpZk4rAj78fL3C4ZeOs86srWzmLU9MdekkDHdMntCBvYfy
	 aHNGU+1Iw6PXvl/OBobNZJx9c9GUNnTQOq748gHNmEG05UyuBzQdr49c7jF0JX/KcLBJ5
	 CiTpVy8pmFRWS/YI3/wZLk4Rn9CR/tHGsODgUh/UjigsA3z9tIVjO5oQSgJMb1UDgOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpGIK9X7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E5E606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 22:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpGIK9X7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB551F000DA;
	Thu, 24 Dec 2026 22:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152776;
	bh=VB3QY/uc57eMIH3v3feh9DyLYHE41uHxhSaSBFhh/no=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WpGIK9X789PQI0D+8BTIr3yVdvyhs0V69HJGecTZsOp+962dvMHrC3TYF5VWqY2C5
	 b0Gb3QojYKgQP8sJKP6kYkIV+FMBsrug4ya8gDpE2Ts1e7Gtriu09Zjunq11hfaRV1
	 W+m/nWBsXMbhqRw0LiWr/qlqSDn0KyJdSzLg/5UIxUsHmlaXIlKwoPtfWsqyQ9KAnj
	 xeTnYHAKKcbY6RLC3Q0Mho7VMmhIkwDYC2Th7kf26HbdhPkOVeRCeaV1grHCjw9s4A
	 wBITS/2Q1IZQhyhe08D/IjqztNorL3C6Z4/WnZuAYANqNkh/q8q1/tHmvm42tS0AkA
	 kew9He45Tc1Jg==
Message-ID: <sashiko-outbox-287728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/10] ufs: fix 32-bit truncation of directory page
 offsets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, jack@suse.cz, konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, willy@infradead.org
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261223225121.304-2-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
 <20261223225121.304-2-ndokutovich@gmail.com>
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
Date: Thu, 24 Dec 2026 22:52:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ufs: ufs_add_link() installs folio at ULONG_MAX index on
  32-bit
--

commit ced55304be77279451c3f199fa4c4367e608804d
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

ufs: fix 32-bit truncation of directory page offsets

This commit fixes 32-bit shift truncation in ufs_last_byte() and
ufs_readdir(), uses i_size_read() and i_size_write() for directory size
accesses, adds bounds checks on directory entries and debug prints, and
rejects invalid directory sizes in ufs_iget().

> diff --git a/fs/ufs/inode.c b/fs/ufs/inode.c
> index fec701330d67f..e653f04851354 100644
> --- a/fs/ufs/inode.c
> +++ b/fs/ufs/inode.c
> @@ -681,6 +681,12 @@ struct inode *ufs_iget(struct super_block *sb, unsig=
ned long ino)
>  	if (err)
>  		goto bad_inode;
> =20
> +	if (S_ISDIR(inode->i_mode) &&
> +	    (inode->i_size < 0 || inode->i_size > sb->s_maxbytes)) {
> +		err =3D -EIO;
> +		goto bad_inode;
> +	}
> +
>  	inode_inc_iversion(inode);
>  	ufsi->i_lastfrag =3D
>  		(inode->i_size + uspi->s_fsize - 1) >> uspi->s_fshift;

[Severity: Medium]
Can allowing inode->i_size =3D=3D sb->s_maxbytes here let ufs_add_link() in=
stall
a folio at page-cache index ULONG_MAX on 32-bit kernels?

On 32-bit kernels with large block sizes, sb->s_maxbytes is MAX_LFS_FILESIZE
((loff_t)ULONG_MAX << PAGE_SHIFT).  After commit "fs: fix 32-bit truncation
of directory page count", a directory of that size has dir_pages(dir) equal
to ULONG_MAX.

When ufs_add_link() reaches n =3D=3D npages =3D=3D ULONG_MAX on a full dire=
ctory, it
calls ufs_get_folio(dir, ULONG_MAX, &folio) before the s_maxbytes check
added by commit "ufs: reject directory growth beyond max file size".  That
inserts a folio at index (pgoff_t)-1 and leaves it cached after -ENOSPC.

Page-cache index (pgoff_t)-1 violates the MAX_LFS_FILESIZE invariant.  Duri=
ng
inode eviction, truncate_inode_pages_range() finds that folio at
lend >> PAGE_SHIFT and truncate_inode_partial_folio() wraps end to 0,
skipping pass 2 and risking BUG_ON(inode->i_data.nrpages) in clear_inode().

Should ufs_add_link() check whether appending a chunk would exceed
sb->s_maxbytes before calling ufs_get_folio() when n =3D=3D npages?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223225121.304-=
1-ndokutovich@gmail.com?part=3D1
