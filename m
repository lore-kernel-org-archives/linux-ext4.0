Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434988;
	b=TFMHFP4howBUwUuD8CwD7LEBo91vnB1D571fcX7dS5klprzHe838t3hY8dKRsAqmYCH5
	 3Kllsw/9KmO8F2wh0/mJd0Tp/gI4Q41+sGN4CZeZHUy3Tk/rW8anHvc39HVGoBTrLspMR
	 xDhGtQSjVMW13fELlUc15VQECyDRfu0VjepMHWji2I4m+sT2ZTt0Fci6xcZU0c3J92Xmo
	 DS/VpI1AV74ZzgDr6qQNx9cmjd+COJKLw/qrCtHDNcSmpl/C0iNsVGVQZVxnwjJ5/aUtx
	 bwMimoRDq3FWjM6Fi5UKXrXTEn3oL5PaBlb0mHl9aDv3IMZwomI5ek7V+q4S4t7pyLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+PMSMZ/24CWcqGqoq8KubvhF0AxxcD+Z0o5ybhSywnc=;
	b=GsNSoFzJmOSTvGPoquXgzRPHHKA2wBXN60cjyANrXcUkE577O2X++Vzs2jw4eOfF7w2J
	 9sZCf0bTiKNdSVkl1A4EDNTT3Ms3Y9a9Vq6Iw3r92sK8RN5a+oMVRMNcWlJnkugvy5Bot
	 /YaXD1VwIxTS741znxGFkWmwyRVHbasgwIorZEaeLyQtq2obmnVivoOWbSTsTM8Cv2goq
	 g3l5KoiAtUnMa9+1FNy7OLHGpWvyFniy0CPaK7sF0IIV+/sdCqdG92HYwldDQwirKxAjO
	 mRwKOFNJHWllHCNMaTapIx947lvRWYja+CBeCZBTizzMEzHuNHsRs4BWzT4UPbfr87w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUhr5f0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E709606A320;
	Wed, 16 Dec 2026 15:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUhr5f0+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7FD81F00936;
	Wed, 16 Dec 2026 15:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434988;
	bh=+PMSMZ/24CWcqGqoq8KubvhF0AxxcD+Z0o5ybhSywnc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AUhr5f0+XdBIA1l9DKVVejy4E2/Mxx3P6ZkrcBWbVH4lpm1dpaG2tq3rtEqi8SOa2
	 Lc3sNICX17/c/ieBeURjsfBd8967ufkpCN+pYHtR/3RKnTs634C1gruxvJc9q71YiR
	 caCcuWLCBvOeiFF/nKoJ+7n7xoQlFsaFh6A7Dr1in2aRyG6Cxk62edFZhy6YCzxZZU
	 gBSat7G0yTJfjRWD5+o3ym1/HMM1IK1FcHQcjrVRGS28eDl4YFwIZkzpZ6wRFfejEJ
	 NUjDgSnOnjbmdso15JrcYcr6MTInXnA6aFhcTGH/giW3REHBH3LxsYQrJ+N+QKv9TU
	 d2kHo8ywqvz9A==
Message-ID: <sashiko-outbox-273328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/10] filelock: keep the delegation bloom filters
 per superblock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261216150730.96063-11-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
 <20261216150730.96063-11-dennylin0707@gmail.com>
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
Date: Wed, 16 Dec 2026 15:29:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nfsd: per-sb refcount contention and false sharing in
  nfsd4_file_hash_insert()
- [Low] nfsd: break reverse Christmas tree ordering in
  nfsd4_file_hash_insert()
--

commit 411eb759fd67afc44d5dfe07e56a23839d11d397
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: keep the delegation bloom filters per superblock

This patch moves the delegation bloom filters from a global instance into
a reference-counted per-superblock allocation, so filling the filters on
one filesystem no longer blocks delegations on others.  nfsd takes a
reference on each hashed nfs4_file so its recall callback can record
recalls after the file is closed.

> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
> index 317f2cb6574dc..144d91301996b 100644
> --- a/fs/nfsd/nfs4state.c
> +++ b/fs/nfsd/nfs4state.c

[ ... ]

> @@ -6151,10 +6153,12 @@ nfsd4_file_hash_insert(struct nfs4_file *new, con=
st struct svc_fh *fhp)
>  	struct rhlist_head *tmp, *list;
>  	struct nfs4_file *ret =3D NULL;
>  	bool alias_found =3D false;
> +	struct blocked_delegations *bd;
>  	struct nfs4_file *fi;
>  	int err;

[Severity: Low]
nfsd orders local variable declarations in reverse Christmas tree order,
so struct blocked_delegations *bd should go alongside
struct rhlist_head *tmp, *list.

> =20
>  	new->fi_deleg_hash =3D delegation_hash(inode);
> +	bd =3D blocked_delegations_get(inode->i_sb);
> =20
>  	rcu_read_lock();
>  	spin_lock(&inode->i_lock);
> @@ -6168,14 +6172,18 @@ nfsd4_file_hash_insert(struct nfs4_file *new, con=
st struct svc_fh *fhp)
>  		} else
>  			fi->fi_aliased =3D alias_found =3D true;
>  	}
> -	if (ret)
> +	if (ret || !bd)
>  		goto out_unlock;
> =20
>  	nfsd4_file_init(fhp, new);
> +	new->fi_blocked_delegations =3D bd;
>  	err =3D rhltable_insert(&nfs4_file_rhltable, &new->fi_rlist,
>  			      nfs4_file_rhash_params);
> -	if (err)
> +	if (err) {
> +		new->fi_blocked_delegations =3D NULL;
>  		goto out_unlock;
> +	}
> +	bd =3D NULL;
> =20
>  	new->fi_aliased =3D alias_found;
>  	ret =3D new;
> @@ -6183,6 +6191,7 @@ nfsd4_file_hash_insert(struct nfs4_file *new, const=
 struct svc_fh *fhp)
>  out_unlock:
>  	spin_unlock(&inode->i_lock);
>  	rcu_read_unlock();
> +	blocked_delegations_put(bd);
>  	return ret;
>  }

[Severity: Medium]
Will taking bd->ref unconditionally here introduce per-superblock atomic
contention on concurrent NFSv4 open and close workloads?

nfsd4_process_open2() calls nfsd4_file_hash_insert() on every open, even
when the file is already hashed or no delegation is granted.  Repeat
opens increment bd->ref in blocked_delegations_get() and immediately
decrement it at out_unlock, and newly hashed files drop it in
put_nfs4_file() on close.

In struct blocked_delegations, ref sits on the same 64-byte cacheline as
lock, entries, swap_time, and the start of set[0], so every open and
close dirties the cacheline read by delegation_hash_blocked() and
updated by block_delegations().

Since fi_blocked_delegations is only used in nfsd4_cb_recall_prepare(),
taking the reference per delegation (or only on hash misses with ref
separated from the filter fields) would avoid this contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216150730.9606=
3-1-dennylin0707@gmail.com?part=3D10
