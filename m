Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591458;
	b=Z0pyrqjXUWzsTXpuMDFV3OMMSiPSLvo3hp8iDQnk6RV9v44HkP3Sh5on6iCVzMaNkWHh
	 NzLdzYNN6yvTiES82//kJAL2xTqlTknjBJnknWRGG89jwHEBvpbqQkOAxGSG8aLXn50Wz
	 0JVIkjydtJTf/SYtO0+lWLR1bjP4ycrUHZTKALF5q9zJdctyXV56akaq0kS1XjPd7x1OC
	 YXHkXjeOhEyWNQ8Qwto5tKcIwYBqbBUH+UPxEKhItDILb782JYKzPA9k0QMPLEZzSBxXW
	 zyZYoaiqAIxl1L15sk7CX7H8AmlhZmxPMKpSd1FFVsvtebNMLV39Z0sLywRve+iL+Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6YA2MboJ0hVmK0kujMgpPZkN1Jlt4SzcknSjNKhNhUg=;
	b=iN/pLui3UenECDmXBpBZf3FijVqYM8KAEYdkuA3BcSw8pJIoQTgcUAH6fyFdNYoNLQca
	 sKZy5SmYl75fmQ+by5ilcgbj0wt2JDh/NDXV3YKBTbFayWmZntJdcAmxpEEu16DrQYjxT
	 Vo/ZS5jLc+dahs0Fv4nA170vGMSU/KRPweZlpj1Cz+ppPJT61ndXgCSyj8m7I9930bAC2
	 I/gWEEdz76eLb8bH1jbUI93L4Yp9aPpeB8HlQPH50YEg+/ukgG148dhPKBCtzuw/dfOB+
	 pODXa7tALS1M9SIyMQ8Sw0hI4WEG8hvCpzKdUvV2KsDoaTR019rQCRR90zN4eP9gm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/NdOTeN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB03606A32D;
	Fri, 18 Dec 2026 10:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/NdOTeN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 969EB1F000DB;
	Fri, 18 Dec 2026 10:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591457;
	bh=6YA2MboJ0hVmK0kujMgpPZkN1Jlt4SzcknSjNKhNhUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U/NdOTeNP9HuW6pZpxXJWt6HT15jQyLlM5rjeff06OcTfRaJw+N/IFlh6/aPCrgCB
	 LiYPmMIJ4gexXiDNNDTxF7Uh+DjHkeZak3oFks/ufJ7jSx+SzfRtXYvEYkLiCxysYa
	 CWw+Q9fEUU6tiepv4b2hdR7sjlvN3BSOHlkEm6OQBKo30geSDeMF5QM6xK3C8AWj5e
	 Vs3sc27QAf9WG1I29RZFyW9tFYWdp0b+1L0WmqgHQCmNR+evhLUzTnCpKS4Q/mSH0j
	 US2+5IcdQA7rRimcNqZP526ciBP1cPPyiLL2ItyPcnNog7OwMrsaGm/A7PjBYVX2oO
	 6q7RHfrMZxgEg==
Message-ID: <sashiko-outbox-277383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/10] filelock: block new delegations after a
 recalled one is removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261218104355.47010-4-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
 <20261218104355.47010-4-dennylin0707@gmail.com>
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
Date: Fri, 18 Dec 2026 10:57:37 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] filelock: downgrade and upgrade bypass delegation recall
  blocking
- [Medium] filelock: unprivileged F_SETDELEG recalls can saturate shared
  bloom filter
- [Medium] filelock: generic_add_lease() calls sleeping
  delegation_hash() under i_rwsem
- [Medium] filelock: bloom lock contention and duplicate nfsd work in
  lease paths
--

commit 62fbba056f846ce458d81752353bc141bc42ce8d
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: block new delegations after a recalled one is removed

This commit records a breaking delegation's hash in the shared bloom
filters when it is unlocked in lease_modify(), and rejects new
delegations in generic_add_lease() while that hash is blocked.

> diff --git a/fs/locks.c b/fs/locks.c
> index 502d2ce2b35a4..c812316fe2072 100644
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
Can a breaking F_WRLCK delegation bypass this block by downgrading to
F_RDLCK and then upgrading back to F_WRLCK?

When a non-blocking reader such as nfsd_open_break_lease() with
NFSD_MAY_READ breaks an F_WRLCK delegation, __break_lease() sets
FL_DOWNGRADE_PENDING and returns -EWOULDBLOCK without holding an open
reference.  If the holder downgrades to F_RDLCK, lease_modify() skips
block_delegations() because arg is not F_UNLCK, and lease_clear_pending()
clears FL_DOWNGRADE_PENDING.

Before the reader retries, the holder can either upgrade via F_SETDELEG
(which takes the my_fl !=3D NULL path in generic_add_lease() and jumps to
out_setup before delegation_blocked() is checked) or unlock with
lease_breaking() now false and re-acquire F_WRLCK.  The my_fl !=3D NULL
upgrade path also skips delegation_blocked() even when the hash is already
blocked, letting a local holder starve retrying nfsd read or getattr
requests indefinitely.

[Severity: Medium]
Can an unprivileged local user saturate the shared blocked_delegations
bloom filter and deny delegations to other users and nfsd?

vfs_setlease() lets any file owner acquire and drop FL_DELEG delegations
without CAP_LEASE.  By looping over short-lived self-owned files, taking
an F_RDLCK delegation, triggering FL_UNLOCK_PENDING via open() with
O_WRONLY | O_NONBLOCK, and closing to invoke block_delegations(), a local
user can fill both 256-bit sets in a few hundred recalls every 25 seconds.

That persistently fails F_SETDELEG with -EAGAIN for other users and causes
nfsd to decline delegations in __alloc_init_deleg(), while also exposing
shared filter state as a cross-user -EAGAIN oracle.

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
Should delegation_hash() run before inode_trylock() so sleeping filehandle
encoding does not extend the exclusive inode->i_rwsem hold time?

delegation_hash() calls exportfs_encode_fid(), which on overlayfs performs
GFP_KERNEL allocation in ovl_encode_real_fh() and, on non-upper
directories with nfs_export=3Don, can trigger copy-up I/O via
ovl_check_encode_origin() -> ovl_connect_layer() -> ovl_copy_up().
Running that under exclusive i_rwsem stalls concurrent writes, truncates,
and lookups on the inode and increases spurious inode_trylock() -EAGAIN
failures.

It also recomputes the hash under i_rwsem on every nfsd delegation grant
even though __alloc_init_deleg() already cached fp->fi_deleg_hash, as well
as on my_fl !=3D NULL updates where lease->fl_deleg_hash is discarded.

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
Does calling block_delegations() in lease_modify() and
delegation_blocked() here introduce shared spinlock contention and
duplicate nfsd work under the lease locks?

lease_modify() now takes blocked_delegations_lock while holding file_rwsem
and ctx->flc_lock, serializing recalled unlocks across unrelated inodes,
and delegation_blocked() takes the same lock on 30-second rotations under
exclusive i_rwsem, file_rwsem, and ctx->flc_lock.  Because the spinlock
and counters share cachelines with set[2] in blocked_delegations, every
recall dirties cachelines read locklessly by concurrent grants.

For nfsd delegations, nfsd4_cb_recall_prepare() already calls
block_delegations() before nfsd_change_deleg_cb() -> lease_modify() calls
it a second time, doubling entries and extending blocking by up to 30
seconds across a rotation boundary; __alloc_init_deleg() also already
checks delegation_blocked() before generic_add_lease().

For userland F_SETDELEG, checking delegation_blocked() only at this point
means blocked requests allocate file_lease and fasync_struct, take
inode_trylock(), compute delegation_hash(), and acquire file_rwsem and
ctx->flc_lock before failing with -EAGAIN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218104355.4701=
0-1-dennylin0707@gmail.com?part=3D3
