Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434430;
	b=FLGl2w75R5JJzjqCch6/q9xBqDporOxBH2iPDzqGReb1ioJpf9gv0ZQFYfDryvbxbr8i
	 8d2trOzLktswtsXZ0TM7hW0VunPRvDRMcCDOL8allvhQdMyufs+EB2v8ZMcpf47YdRcSg
	 y0/0KEF9//0GGYAmn7n/N4A44r/CJdkFDvI9CqIpN2FZxBh8xwL4dq+dnv1tZSbAXAf4z
	 yAw7hFN+SMoF7Q4806dyrp1Chxiwo1rTpuStNhp0sIS4Fil+unprHYR+Fi3Q2YWJF/URH
	 7wfloqKTd+L4o2AtNGfgINyS5Dg8Xiu3bwfd+/eMyQO1WfR1bxm6MpBuWaN6AYaxi/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jc5QncfwKTm3kBLy+ANQLnL4Z0UfawnV4Zk0mrcso94=;
	b=asrQ2BAhyHyicgXLy7u9XW4z+xEZfAwYv8nuPY6mQrCj9/QoQffWCR9VzBpsOVvHDZk3
	 6q1IIRui7hGLeAkVuo7td5VqK1dBbYQDahBQQlunHlROel9kMO8b3xIry//xZZhLuMAfi
	 VQ1MnpqXYdxTN3EroRuyaMxC1Nmv5SgrTI4mP4eB06buTeqjDfF6usSvt1gCA1fgXFJ5y
	 Oj9JbAlLJKhtIZSQYrSBXMV+r4ZXXhymuF7JvHc1Esi5BoebAvH+sLdm64ehdXTkS9SA2
	 ehQ8pbJ3gk9WnDvJUdJ5eSnAkV+i6lf9bceMuJTWpTJWFTMxc8tf3ssS8UWGijnxn5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ep1yqSiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D85606A31D;
	Wed, 16 Dec 2026 15:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ep1yqSiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F191F01562;
	Wed, 16 Dec 2026 15:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434429;
	bh=jc5QncfwKTm3kBLy+ANQLnL4Z0UfawnV4Zk0mrcso94=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ep1yqSiEY23QSq2qA/Gx0ZCknUXQ4v+irfnzvdH1+DK46hsfnnB9K+LPNLA86dRLS
	 IFyikD5PkcJq/CroM87Zd77NQfegv+T9gwYwXnp6BGvh0rn1NP66vW3AKAVHSYvss/
	 Nn+dlmrkckEWh9xuaU6ASeY3WtsQbSFKIpNkJoRFGgdodrWvZhlIaP/1nYjY8cIBcW
	 d0ItWPR8cH+56Vz7APfqdN+8jaUuqQHDjykk36DLaRqkMTb9O7vQzM0s9FXK+H2wKT
	 AU5gojoi6W1dlFBFSfbxB/kuVOueJOgXgl8JE+BOgfcS2vuCkMj+4fK6NCXGKeViXa
	 E9CzCmvCEqn1w==
Message-ID: <sashiko-outbox-273298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 01/10] filelock: move nfsd's delegation bloom filters
 into file locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261216150730.96063-2-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
 <20261216150730.96063-2-dennylin0707@gmail.com>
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
Date: Wed, 16 Dec 2026 15:20:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] filelock: uninitialized stack buffer fh in delegation_hash()
- [Medium] nfsd: unconditional delegation_hash() in
  nfsd4_file_hash_insert()
- [Low] filelock: data race on inode->i_generation via delegation_hash()
--

commit a13b954fe9f9093da8b2f9bdcac2d31281684d5f
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: move nfsd's delegation bloom filters into file locking

This commit moves nfsd's recalled-delegation bloom filters into
fs/locks.c and hashes exportfs_encode_fid() output (or i_ino and
i_generation) instead of knfsd_fh, caching the hash in nfs4_file.

> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec053..98bbe5a99d4be 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c

[ ... ]

> +u32 delegation_hash(struct inode *inode)
> +{
> +	u32 fh[MAX_HANDLE_SZ / 4];
> +	int len =3D ARRAY_SIZE(fh);
> +	int type;
> +
> +	might_sleep();
> +	type =3D exportfs_encode_fid(inode, (struct fid *)fh, &len);
> +	if (type > 0 && type < FILEID_INVALID)
> +		return jhash2(fh, len, inode->i_sb->s_dev);

[Severity: Medium]
Can jhash2() hash uninitialized stack memory from fh here?

When an NFSv4 client requests a directory delegation on a CephFS .snap
directory, nfsd_get_dir_deleg() -> nfsd4_file_hash_insert() ->
delegation_hash() calls exportfs_encode_fid() -> ceph_encode_snapfh():

fs/ceph/export.c:ceph_encode_snapfh() {
    ...
	if (no_parent) {
		if (!S_ISDIR(inode->i_mode))
			goto out;
		sfh->parent_ino =3D sfh->ino;
		sfh->hash =3D 0;
	}
	sfh->ino =3D ceph_ino(inode);
    ...
}

Because sfh->parent_ino is copied from sfh->ino before sfh->ino is
assigned, 8 uninitialized stack bytes remain in fh and are hashed by
jhash2().  This triggers KMSAN uninit-value reports and yields
non-deterministic keys across calls for the same inode, breaking recall
blocking for those directories.  Zero-initializing fh (as
do_sys_name_to_handle() does) avoids this.

> +	return jhash_3words(lower_32_bits(inode->i_ino),
> +			    upper_32_bits(inode->i_ino),
> +			    inode->i_generation, inode->i_sb->s_dev);
> +}

[Severity: Low]
Does delegation_hash() introduce a data race on inode->i_generation?

nfsd4_file_hash_insert() calls delegation_hash() without holding
inode->i_rwsem, while FS_IOC_SETVERSION on ext2 and ext4 updates
inode->i_generation with a plain store under inode_lock():

CPU0                                CPU1
nfsd4_process_open2()               __ext4_ioctl(FS_IOC_SETVERSION)
  nfsd4_file_hash_insert()            inode_lock(inode)
    delegation_hash()                 inode->i_generation =3D generation
      generic_encode_ino32_fh()
        fid->i32.gen =3D
          inode->i_generation  <-- data race

Neither generic_encode_ino32_fh() nor the fallback read in
delegation_hash() uses READ_ONCE(), and the ioctl writers do not use
WRITE_ONCE(), so concurrent NFSv4 opens and FS_IOC_SETVERSION trigger
KCSAN data-race reports.

[ ... ]

> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
> index 45c105a1fd2b7..8d037a3a8c2dd 100644
> --- a/fs/nfsd/nfs4state.c
> +++ b/fs/nfsd/nfs4state.c

[ ... ]

> @@ -6232,6 +6154,8 @@ nfsd4_file_hash_insert(struct nfs4_file *new, const=
 struct svc_fh *fhp)
>  	struct nfs4_file *fi;
>  	int err;
> =20
> +	new->fi_deleg_hash =3D delegation_hash(inode);
> +
>  	rcu_read_lock();
>  	spin_lock(&inode->i_lock);

[Severity: Medium]
Should delegation_hash() wait until a lookup confirms the file is not
already hashed?

Every NFSv4 OPEN calls nfsd4_process_open2() -> nfsd4_file_hash_insert()
without a prior nfsd4_file_hash_lookup().  Because delegation_hash() runs
before rhltable_lookup(), every repeat OPEN or OPEN upgrade on an
already-hashed file now calls exportfs_encode_fid() and jhash2() only to
discard new.

On exported overlayfs, exportfs_encode_fid() calls ovl_encode_real_fh(),
which performs a GFP_KERNEL kzalloc(), nested encode, memcpy(), and
kfree() on every OPEN.  A lockless nfsd4_file_hash_lookup() before
delegation_hash() would avoid this regression on repeat opens.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216150730.9606=
3-1-dennylin0707@gmail.com?part=3D1
