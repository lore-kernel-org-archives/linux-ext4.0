Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435040;
	b=P/gTJs21K5yQslp7qFWPGI/2ONwyW3KNdw98EYzZe6eRegRPh9ZM22Mx7Y+igzkmoYDf
	 me7CrwZn7YYHidmohsIAnKopKfN+pVDXamJxuIyLQzpBSVZPDarKtkFEPeXtrdu32BFLB
	 Wp4damfeuQMEz9bvnv0F5fWwR2T2g63mrZS5rciZBKk5xU19l2p600Nv2CkPp/ogXb/7o
	 gTvliXhpiwnJrPeFoRX3We+7wpUQBgOchQPGd+EAxJ7dnNMKdnynwcGidseJXGKfi+y9Y
	 hWwNqGepRbDLflZojzL3t5wj5zAOgyfM5lBYn58GZEYQvP4fYlMKbEC341R55BqJpPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kXU+kLMOB/h6aACRHeW8rL/zMoknE8IbNnyXoUYmZPU=;
	b=Puy9MjjSQPl03KDJztcZ9ePWoGpywSnXmKnmjrwcA1w8JgIy4s8QGS6gIPowus3NURY4
	 wVKwopCEoZJqo2K4EXGphBTdL6bWABquuThfmoYIQeormwneI3J9R2BhyRr8KtjRTcZC8
	 miFNQueFZLMd+Bu5MMskFRVvbuNm7Squs45PWBGZiu3cjntOzJJ6oOlwbTkOcRpcddfGJ
	 6d0jP+MMqyvTmc0yb9LEFFPXeqrhmQf0vjkld1B/EG+p6IsvOOXiKsvv2Wg1Z88pat0aL
	 zMVHqAcqfJdvnDq6KMxFr/+UE9rn1cDCmiJbDyotJByaD9zJCLwSeFVsNZeSKcXfr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAMvnwI3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C517606A321;
	Wed, 16 Dec 2026 15:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAMvnwI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5AE1F01569;
	Wed, 16 Dec 2026 15:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435040;
	bh=kXU+kLMOB/h6aACRHeW8rL/zMoknE8IbNnyXoUYmZPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BAMvnwI3QKTX4LRVMWuKl0H9HLSIaybwZUzoaByXB4gom/agQFMhtBFkcbQP3ODrq
	 ozEcGcMeAXtAn3Y2+kL5p6wf2ekV51OPvWMBlUdJjeswBq1STWW9OOwqYdh77QLuTI
	 Aio4aOGYStnwhyZLRHQqxxHbsD6ezRmlUgWMl1/6p3drtAgFoXUld/7YzvswIu7q/m
	 zyqIj/hAV4HdzaZHm5gSh+sAa7AW7/JmD2imsEbC5O7gOl4rVAtYI5t7zxL3wKkhko
	 ibvq0XhaW/nYoLSJ1xbZQNSjW6xa5eHKBdvNmmRcd0HTi+RkmE1YcojWDEK//eTJgF
	 ju4CnnkAFsSFg==
Message-ID: <sashiko-outbox-273330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/10] filelock: block new delegations after a
 recalled one is removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261216150730.96063-4-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
 <20261216150730.96063-4-dennylin0707@gmail.com>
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
Date: Wed, 16 Dec 2026 15:30:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] filelock: downgrade and upgrade bypass delegation recall
  blocking
- [Medium] filelock: unprivileged F_SETDELEG can saturate shared bloom
  filter
- [Medium] filelock: uninitialized stack fh in delegation_hash() on
  CephFS
- [Medium] filelock: bloom lock contention and duplicate nfsd work in
  lease paths
- [Medium] filelock: sleeping delegation_hash() called under exclusive
  i_rwsem
--

commit 63a38dfd0c47388190827cc070abd4d9397c69e9
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: block new delegations after a recalled one is removed

This commit records a breaking delegation's hash in the shared bloom
filters when it is removed in lease_modify(), and rejects new
delegations in generic_add_lease() when that hash is blocked.

> diff --git a/fs/locks.c b/fs/locks.c
> index 61f33e70c873b..1ea8a38090043 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -1640,6 +1640,9 @@ int lease_modify(struct file_lease *fl, int arg, st=
ruct list_head *dispose)
> =20
>  	if (error)
>  		return error;
> +	if (arg =3D=3D F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
> +	    lease_breaking(fl))
> +		block_delegations(fl->fl_deleg_hash);
>  	lease_clear_pending(fl, arg);
>  	locks_wake_up_blocks(&fl->c);
>  	if (arg =3D=3D F_UNLCK) {

[Severity: Medium]
Does restricting block_delegations() to arg =3D=3D F_UNLCK let a downgrade
and re-upgrade bypass delegation recall blocking?

When nfsd_open_break_lease() breaks an F_WRLCK delegation for read
(NFSD_MAY_READ), it sets FL_DOWNGRADE_PENDING and returns -EWOULDBLOCK
without holding i_readcount.  If the holder downgrades to F_RDLCK,
lease_modify() skips block_delegations() and clears FL_DOWNGRADE_PENDING.

Before the retrying NFS client returns, the holder can either unlock
(with lease_breaking() now false) and take a fresh F_WRLCK delegation,
or upgrade directly in generic_add_lease(), where the my_fl !=3D NULL
path jumps to out_setup before delegation_blocked().  That also lets an
existing F_RDLCK holder upgrade to F_WRLCK even when the inode is
already blocked in the bloom filter, starving retrying NFS readers with
NFS4ERR_DELAY.

[Severity: Medium]
Can an unprivileged local user saturate the shared bloom filter and
block delegations for other users and nfsd?

vfs_setlease() lets any file owner use F_SETDELEG without CAP_LEASE.
A user can loop over short-lived owned files, taking an F_RDLCK
delegation, triggering FL_UNLOCK_PENDING via open(O_WRONLY | O_NONBLOCK),
and closing, to fill blocked_delegations via lease_modify().

Once saturated, generic_add_lease() and nfsd's __alloc_init_deleg()
reject delegation requests with -EAGAIN across other users and remote
NFSv4 clients until the filter ages out.

[ ... ]

> @@ -2055,6 +2058,9 @@ generic_add_lease(struct file *filp, int arg, struc=
t file_lease **flp, void **pr
>  	if (is_deleg && !inode_trylock(inode))
>  		return -EAGAIN;
> =20
> +	if (is_deleg)
> +		lease->fl_deleg_hash =3D delegation_hash(inode);
> +
>  	percpu_down_read(&file_rwsem);
>  	spin_lock(&ctx->flc_lock);
>  	time_out_leases(inode, &dispose);

[Severity: Medium]
Can delegation_hash() read uninitialized stack memory when encoding a
CephFS snapshot directory?

delegation_hash() (added in commit "filelock: move nfsd's delegation
bloom filters into file locking") passes an uninitialized stack buffer
fh[] to exportfs_encode_fid() and hashes the result with jhash2().  On a
CephFS snapshot directory, such as via NFSv4 GET_DIR_DELEGATION,
ceph_encode_snapfh() reads sfh->ino before assigning it:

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

This copies 8 bytes of uninitialized kernel stack memory into
sfh->parent_ino, causing jhash2() to read uninitialized memory and
produce non-deterministic hashes.  Zero-initializing fh in
delegation_hash() prevents hashing unwritten bytes, and
ceph_encode_snapfh() should assign sfh->ino before copying it.

[Severity: Medium]
Should delegation_hash() run while holding exclusive inode->i_rwsem?

On overlayfs, which routes delegations through generic_setlease(),
delegation_hash() -> exportfs_encode_fid() -> ovl_encode_real_fh()
performs a GFP_KERNEL allocation, and on non-upper directories with
nfs_export=3Don, ovl_check_encode_origin() -> ovl_connect_layer() can
trigger copy-up I/O.  Doing this under exclusive inode->i_rwsem stalls
concurrent writes, truncates, and metadata operations on that inode.

This also recomputes the hash under inode->i_rwsem on every nfsd grant
even though nfsd4_file_hash_insert() already cached fi_deleg_hash, and
on existing-lease updates (my_fl !=3D NULL) where lease->fl_deleg_hash is
discarded.  Computing the hash before inode_trylock() or reusing nfsd's
cached hash would keep inode->i_rwsem hold times short.

[ ... ]

> @@ -2104,6 +2110,10 @@ generic_add_lease(struct file *filp, int arg, stru=
ct file_lease **flp, void **pr
>  	if (!leases_enable)
>  		goto out;
> =20
> +	error =3D -EAGAIN;
> +	if (is_deleg && delegation_blocked(lease->fl_deleg_hash))
> +		goto out;
> +
>  	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
>  	/*
>  	 * The check in break_lease() is lockless. It's possible for another

[Severity: Medium]
Does updating and checking the shared bloom filter inside lease_modify()
and generic_add_lease() add lock contention and duplicate nfsd work?

lease_modify() now acquires blocked_delegations_lock under file_rwsem
and ctx->flc_lock on every recalled delegation unlock, and
delegation_blocked() acquires it on 30-second swap boundaries under
exclusive inode->i_rwsem, file_rwsem, and ctx->flc_lock.  Because
blocked_delegations_lock, the counters, and the bitmaps share
cachelines, recalls serialize and bounce cachelines across unrelated
inodes.

For nfsd, this also duplicates work already done outside those locks:
__alloc_init_deleg() already checks delegation_blocked(), and
nfsd4_cb_recall_prepare() already calls block_delegations() before
nfsd_change_deleg_cb() -> lease_modify() calls it a second time,
doubling spinlock acquisitions and bd->entries updates.

In addition, userland F_SETDELEG has no pre-check before
do_fcntl_add_lease(), so every blocked request allocates and frees
file_lease and fasync_struct and acquires inode->i_rwsem, file_rwsem,
and ctx->flc_lock before returning -EAGAIN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216150730.9606=
3-1-dennylin0707@gmail.com?part=3D3
