Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591436;
	b=QGhJuxNToIEkCqxI3nQE6HUeh1GdJJXuKQYrpM713hzpv4vFui2U6mqCWKITtx9F7loY
	 CzY5Ah//aQrtNgCJozZ3Zgn8TI12tGJXMI6qUe3opYJ1Xo78h5eLVJRwc4D8bCA/XTOAD
	 PQjJfwM94HaZcggvK7K5ol38Th/y9T+4t62vkcosPORMFkmPkH9uQPPqtOGiTjFsCbcm2
	 9BI1Z4tcdhVJ+nSroiRtWiNow1nFoKgTa/4LwCLwCfGhzitWVK0dmW1DXkB1XVPtuwAtk
	 COzEOsG1DxWzIZJDwVnefGJ3dHHCtLq5+z/aJt/UbPVXLFlYvHqTU/PhDIGUbIXLzjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/LF3fOpAx7oXM9eFdUWkA3fzvzNHCPZ8S6GfBLgCI7o=;
	b=Oz9fRRRo1WvYMpxjRU0lmlxXo860gqIgC4OlR7EYTwIyb+ZOqHuxmkTHy1wAhJ8AINKt
	 SuDLDbj6CzZpGvDPFfB/0t2eHMZUKRTsXjf8IexshQtbQWxts2dhVMbiO/n2X7GfuKdUi
	 I2b7r6ec/s9l16MoGbLfmr+BJldLBUvLnJZHhC9AQ8lor2mp9eFrB+BsrWQwTbYtWB/9S
	 Cs/qfqv8w6vmj4NgWN3OLScPRoYy713vu0YIos8Ut6l+WPJ1jVwluNqGEIj//WjZqeU+Z
	 pxPpapIBqFg5wQX+MXQ9JiUh3xqp1xRxwrGpBbWirY4NjpbXtZlCVPg28cfNW3YvdCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCajlnHp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AE3606A32D;
	Fri, 18 Dec 2026 10:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCajlnHp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6171F000D9;
	Fri, 18 Dec 2026 10:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591436;
	bh=/LF3fOpAx7oXM9eFdUWkA3fzvzNHCPZ8S6GfBLgCI7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kCajlnHpg8DPubgSCOXLPNoSZ+igb6xspMZBuLysjVXUbaShP6pkEkaSrocbzUAyd
	 CRE7E1bq1DST3182plwEf4o8Bmj7aKhjVLGfgCRGvJNnIiiGb7cY6QoRinOXyAH+WK
	 o3zBGe0R/73hGMIjjRGmPAwNRpaTjb1nNfd+9Vof0W5eHUM6KZzouCUEFfyRoliPm0
	 UMWHKMb1pVME0EoNp1/L56MtvqFFHB/qUiz7hLuFZM3HP6wo9oisUITIWQOAxFgKsd
	 v/KmDBRNAT/kIRxjVOMRb/ZimxQXKKj53aWkHft1iH5Hg3FmQEFj4DsZlPqbIMeERr
	 FTC2moYK6MGEw==
Message-ID: <sashiko-outbox-277381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/10] filelock: move nfsd's delegation bloom filters
 into file locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261218104355.47010-2-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
 <20261218104355.47010-2-dennylin0707@gmail.com>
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
Date: Fri, 18 Dec 2026 10:57:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nfsd: redundant fp->fi_lock acquisitions in
  nfsd4_file_set_deleg_key()
- [Low] filelock: data race on inode->i_generation via delegation_hash()
--

commit 18b7d5224bd8014021ff2f8ba2229e5340721227
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: move nfsd's delegation bloom filters into file locking

This commit moves nfsd's recalled-delegation bloom filters into fs/locks.c
and switches the filter key to a hash computed from exportfs_encode_fid()
(or inode number and generation) cached on nfs4_file.

> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec053..af00c9f6ccc94 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c

[ ... ]

> +u32 delegation_hash(struct inode *inode)
> +{
> +	u32 fh[MAX_HANDLE_SZ / 4] =3D {};
> +	int len =3D ARRAY_SIZE(fh);
> +	int type;
> +
> +	might_sleep();
> +	type =3D exportfs_encode_fid(inode, (struct fid *)fh, &len);
> +	if (type > 0 && type < FILEID_INVALID)
> +		return jhash2(fh, len, inode->i_sb->s_dev);
> +	return jhash_3words(lower_32_bits(inode->i_ino),
> +			    upper_32_bits(inode->i_ino),
> +			    inode->i_generation, inode->i_sb->s_dev);
> +}

[Severity: Low]
Can delegation_hash() race with FS_IOC_SETVERSION on inode->i_generation?

nfsd4_file_set_deleg_key() calls delegation_hash() without holding
inode->i_rwsem, while ext2 and ext4 update inode->i_generation with a
plain store under inode->i_rwsem during FS_IOC_SETVERSION.

Both generic_encode_ino32_fh() via exportfs_encode_fid() and the fallback
here perform plain loads of inode->i_generation, causing a data race (and
KCSAN reports) when a first delegation grant runs concurrently with
FS_IOC_SETVERSION.

[ ... ]

> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
> index 45c105a1fd2b7..e383c2ceebc33 100644
> --- a/fs/nfsd/nfs4state.c
> +++ b/fs/nfsd/nfs4state.c

[ ... ]

> +static void nfsd4_file_set_deleg_key(struct nfs4_file *fp)
>  {
> +	bool valid;
>  	u32 hash;
> -	struct bloom_pair *bd =3D &blocked_delegations;
> =20
> -	hash =3D jhash(&fh->fh_raw, fh->fh_size, 0);
> +	spin_lock(&fp->fi_lock);
> +	valid =3D fp->fi_deleg_hash_valid;
> +	spin_unlock(&fp->fi_lock);
> +	if (valid)
> +		return;
> =20
> -	spin_lock(&blocked_delegations_lock);
> -	__set_bit(hash&255, bd->set[bd->new]);
> -	__set_bit((hash>>8)&255, bd->set[bd->new]);
> -	__set_bit((hash>>16)&255, bd->set[bd->new]);
> -	if (bd->entries =3D=3D 0)
> -		bd->swap_time =3D ktime_get_seconds();
> -	bd->entries +=3D 1;
> -	spin_unlock(&blocked_delegations_lock);
> +	hash =3D delegation_hash(fp->fi_inode);
> +	spin_lock(&fp->fi_lock);
> +	if (!fp->fi_deleg_hash_valid) {
> +		fp->fi_deleg_hash =3D hash;
> +		fp->fi_deleg_hash_valid =3D true;
> +	}
> +	spin_unlock(&fp->fi_lock);
>  }

[Severity: Low]
Is the initial fp->fi_lock acquisition in nfsd4_file_set_deleg_key()
necessary on every delegation attempt?

Both nfs4_set_delegation() and nfsd_get_dir_deleg() drop fp->fi_lock
immediately before calling __alloc_init_deleg(), so this adds an extra
lock acquisition on every new per-client delegation attempt even after
the write-once fi_deleg_hash_valid is set (and two on the first attempt).

Checking fi_deleg_hash_valid with smp_load_acquire() paired with
smp_store_release() under fp->fi_lock would avoid the redundant locking
on the warm path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218104355.4701=
0-1-dennylin0707@gmail.com?part=3D1
