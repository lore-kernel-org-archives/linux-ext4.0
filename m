Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323268;
	b=e6QyTkYzo2SR/kLU1Qj6kKvYsNNyo4izAAuI5aK7hclvwvi0x+Kb4khmgB0BHNIiPIhJ
	 oAjEDUG3qaH4v6y3i+FvB/Z8NnK7H3J+b7wcR5QsuznQAb+gfCrb/LH06n61itbOGeA2j
	 A/+t5h/lWLZCI/zxfUTIz7tGNpvAWg+T5DG04ubS2mZCczCLdKFg+qxnKP4jDOaexvx3V
	 g+iD+/g/q9aa39s+g35LF4R6ziS/WIngMdOWaG0ULS2wpqLD4pne89IKdWlFdqT7i4uvV
	 Gg2YxT95Z7pgsQ8/b8ipIJBMbAEEQ+sx8eWQD3b9TTUqWKTt0+OoVgn3MhzZDw/mdVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OhH95TU4atq0+fyuviGOcBWTvN+KW9RqFOslwI/RkQo=;
	b=PBQNK5sZN+EM0wrvWheqZuZQhR1uGUVmG/4O/d2VkMBgekLDcYULPx/MuvP4cmztPZo4
	 SOmNvBAZuRWrfyEzXBNBJ3dURQHh/qZi55Qw/ltO8U0NVWju51sIpvTP9F5XawxVlhQqf
	 QLEbJm+8NmDDZ7BNUpfzMb5j+EIW8rmXJXOLRjELL3V4p9gAUhIPu4t3sHvcmoL5e803a
	 eS6xbwbS8yL9Yej0k0iHfossesrIQ/3JUgaNXfUwGDPL7x+m9AjFwXJ6PypCmJhpoGNCB
	 GnsjzRnSCFqOVmACtKGm0hIuJumlA7VjrLf1KntRbjNo48Z3XFlkN2VpXWuHY6HiBEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B77L/TG3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE51E606A31D;
	Tue, 15 Dec 2026 08:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B77L/TG3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037731F01567;
	Tue, 15 Dec 2026 08:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323268;
	bh=OhH95TU4atq0+fyuviGOcBWTvN+KW9RqFOslwI/RkQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B77L/TG3YWSWuPzSGKsoX6mTScec5OpktAhcPGmMf5wIbwr21L/qbb5XwY/3kmO6t
	 GF3/B+xOyXcZ2bol86yAqN+XfNZFqYp9CrypGTuyL6l9Hn/OcqVd0FtVeYv543D5t3
	 aZepnrflU6neD9SgBJPOsZW68Y71c7wLgFRCcaHF4GhwHKf0KBi+pskrnRGRMVwLQR
	 ff66z0F+VxXqwhn8eY0KqvOa2uh4c6e82pHaKWLre1qvFjIomklXiT/06TtKGBQMjh
	 c6lWgDNhvthLq0fzP8ywX44DM5MdJdguhPSHzg1GkIBSK05jLpBCIsBr/sQ4F4X3MU
	 lNIBadaXpbBsA==
Message-ID: <sashiko-outbox-270208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/9] filelock: move nfsd's delegation bloom filters
 into file locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261215081231.96219-2-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
 <20261215081231.96219-2-dennylin0707@gmail.com>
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
Date: Tue, 15 Dec 2026 08:27:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] filelock: data race on inode->i_generation in delegation_hash()
- [Low] nfsd: cached fi_deleg_hash goes stale after FS_IOC_SETVERSION
--

commit 24cc629f1056eccfbe000e5b882930c2fe2950d5
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: move nfsd's delegation bloom filters into file locking

This commit moves nfsd's recalled-delegation bloom filters into fs/locks.c,
hashing the inode's s_dev, i_ino, and i_generation instead of a knfsd_fh,
and caches the resulting hash in nfs4_file for use during recall callbacks.

> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec053..2030f1b5f9948 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
[ ... ]
> @@ -1486,6 +1487,118 @@ static int posix_lock_inode_wait(struct inode *in=
ode, struct file_lock *fl)
>  	return error;
>  }
[ ... ]
> +u32 delegation_hash(struct inode *inode)
> +{
> +	return jhash_3words(lower_32_bits(inode->i_ino),
> +			    upper_32_bits(inode->i_ino),
> +			    inode->i_generation, inode->i_sb->s_dev);
> +}
> +EXPORT_SYMBOL_GPL(delegation_hash);

[Severity: Low]
Can this plain read of inode->i_generation race with FS_IOC_SETVERSION?

nfsd4_file_init() and __alloc_init_deleg() call delegation_hash() without
holding inode->i_rwsem or ctx->flc_lock, while EXT4_IOC_SETVERSION (and
EXT2_IOC_SETVERSION) updates inode->i_generation with a plain store under
inode->i_rwsem:

CPU0                              CPU1
nfsd4_file_init()                 __ext4_ioctl(EXT4_IOC_SETVERSION)
  /* no inode->i_rwsem */           inode_lock(inode)
  delegation_hash(inode)            inode->i_generation =3D generation
    inode->i_generation  <-- data race

Even after commit "filelock: add inode_set_generation() helper", the writer
still holds only inode->i_rwsem and ctx->flc_lock and uses a plain store,
so this triggers a KCSAN data race.  Using READ_ONCE() here (paired with
WRITE_ONCE() on the writers) would avoid the race.

[ ... ]

> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
> index 45c105a1fd2b7..ea478ed4635d1 100644
> --- a/fs/nfsd/nfs4state.c
> +++ b/fs/nfsd/nfs4state.c
[ ... ]
> @@ -5599,6 +5521,7 @@ static void nfsd4_file_init(const struct svc_fh *fh=
, struct nfs4_file *fp)
>  	memset(fp->fi_access, 0, sizeof(fp->fi_access));
>  	fp->fi_aliased =3D false;
>  	fp->fi_inode =3D d_inode(fh->fh_dentry);
> +	fp->fi_deleg_hash =3D delegation_hash(fp->fi_inode);
>  #ifdef CONFIG_NFSD_PNFS
>  	INIT_LIST_HEAD(&fp->fi_lo_states);
>  	atomic_set(&fp->fi_lo_recalls, 0);
> @@ -6386,7 +6309,7 @@ static bool nfsd4_cb_recall_prepare(struct nfsd4_ca=
llback *cb)
>  	struct nfsd_net *nn =3D net_generic(dp->dl_stid.sc_client->net,
>  					  nfsd_net_id);
> =20
> -	block_delegations(&dp->dl_stid.sc_file->fi_fhandle);
> +	block_delegations(dp->dl_stid.sc_file->fi_deleg_hash);
> =20
>  	/*
>  	 * We can't do this in nfsd_break_deleg_cb because it is

[Severity: Low]
Can fp->fi_deleg_hash go stale if FS_IOC_SETVERSION updates
inode->i_generation before recall?

nfsd4_file_init() caches fi_deleg_hash once using the initial generation,
and FS_IOC_SETVERSION on ext2 or ext4 (without metadata_csum) can change
inode->i_generation on a directory while a directory delegation is active.

When that delegation is later recalled directly by nfsd, such as in
nfsd_handle_dir_event() on notification queue overflow,
nfsd4_cb_recall_prepare() inserts the stale fi_deleg_hash.  Because those
direct recall paths do not set FL_UNLOCK_PENDING or FL_DOWNGRADE_PENDING,
lease_modify() also skips blocking the current generation on unlock (even
after commit "filelock: block new delegations after a recalled one is
removed").

Subsequent GET_DIR_DELEGATION or F_SETDELEG calls then hash the new
generation, find it unblocked, and grant a new delegation immediately
instead of enforcing the 30 to 60 second backoff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081231.9621=
9-1-dennylin0707@gmail.com?part=3D1
