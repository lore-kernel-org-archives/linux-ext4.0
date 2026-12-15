Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324035;
	b=VSgrHBGdbfj7xYp0tCfR+HgpKHOakygOIP6LGgxTSB+MWRYl3NQykP0ae8neXRwMEQCj
	 ZebZaATar/Xjyz2YYJrpYEFr9ljV/FZWZyAY4OZIECXsCXsjnIHSDznjXudZLQMCmsA7E
	 R+HfHkqHQN+nl4GoMtcXRQM7m/gZS/bmJOdD1TRinaoZ5qJi6eg8KppHaMJ0//1XhS65o
	 vuj/fV2mqbjrhQOaXLDuxJLCazBx0hxfuAd/ItJoCzqn9Yh8NntuF6iUKvY772Az32xvY
	 49azf7BGkNkPBAmmoRCASHno+nYL3ZcKBaM75KeqAkcgdAsgOWWJ2WeSpQDcCMvrUxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x0dBVXM+MM/uJx5M7kR1PxD0aHyokl3W8j7K2JO2Uyk=;
	b=BxlAoAS7YDli6eOX8QyH8r2ptDWqqnnyThVNCph8T0O+qiaE1IBuLWQnMt/5JVTobbra
	 uBnpnbn4WqKxBNNbWsKPdcXpRjJgWDu79y4xLXM9wk1rXZAslLuJilk0NC7EpIsVokymV
	 zOrN6aY67ME0bsqRYX4AkRf8Uurb+82BrFpmVdpACVtDSzqnf5I5TfJCJ+O9m3OaoJOey
	 DRJp+9NSmFLByfn2gTpH5Mo5HyUJLBQ+hDlWKRtEfkYZHlwmw2QvEnBowDapkSJNwxNNX
	 2Yh54HAIbB11t44yEekhee//XxLta10IzCQa4Nbe3tJAvqiPU0z/B3sq8AYpPHj+6Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHc4eo6l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3761D606A31D;
	Tue, 15 Dec 2026 08:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHc4eo6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE2E1F00936;
	Tue, 15 Dec 2026 08:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324035;
	bh=x0dBVXM+MM/uJx5M7kR1PxD0aHyokl3W8j7K2JO2Uyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lHc4eo6lyh/MkfFvvM87sqmA1lxn75TayLi0Fug+dXdDirBSAKa2Z78Q9Ho5XtpIA
	 5NsGJMqljL3JWJOF0HqgvNC7txV2tbTLMi/f29sxEtN5GAa+YpXmdX6oFSmaje/gyf
	 GWEmWKYQHa+Pnal9+KzINPsy4uDDk2nWf9L0O/7s14wuJ0ylWfeD0Ha89ciU0pOtQG
	 0b53Harv10cSpFqHq9glgfab9f7sGeSz768d8FNT8poPX6XW5tqS3SoXR8mRS+Bd0I
	 pDL1Fwd23GiPJmolPEejVrN73BoX4uZ0x18EX/ZpiE7BWvVHDLYudRi74nXN5Vx/eV
	 zCr3tdP3cjFiA==
Message-ID: <sashiko-outbox-270229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/9] filelock: block new delegations after a recalled
 one is removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261215081231.96219-4-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
 <20261215081231.96219-4-dennylin0707@gmail.com>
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
Date: Tue, 15 Dec 2026 08:40:34 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] filelock: unprivileged F_SETDELEG can saturate global
  delegation bloom filter
- [Medium] filelock: F_SETDELEG suffers 30-60s cooldown and bloom-filter
  EAGAINs
- [Medium] filelock: global spinlock contention and duplicate bloom work
  in lease paths
- [Medium] filelock: F_WRLCK downgrade and re-upgrade bypasses
  delegation_blocked()
- [Low] filelock: generic_add_lease() checks delegation_blocked() before
  leases_enable
--

commit 0a50d3138a00efb0d13b7aa71a3d1a3cf574e8b3
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: block new delegations after a recalled one is removed

This commit records recalled FL_DELEG inodes in the shared
blocked_delegations bloom filter when they are unlocked in
lease_modify(), and rejects new delegation grants in generic_add_lease()
while delegation_blocked() returns true.

> diff --git a/fs/locks.c b/fs/locks.c
> index 3435f012195b2..640117dad3ca4 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -1629,6 +1629,9 @@ int lease_modify(struct file_lease *fl, int arg, st=
ruct list_head *dispose)
> =20
>  	if (error)
>  		return error;
> +	if (arg =3D=3D F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
> +	    lease_breaking(fl))
> +		block_delegations(delegation_hash(file_inode(fl->c.flc_file)));
>  	lease_clear_pending(fl, arg);
>  	locks_wake_up_blocks(&fl->c);
>  	if (arg =3D=3D F_UNLCK) {

[Severity: High]
Can an unprivileged local user saturate the global blocked_delegations
bloom filter and disable delegations host-wide?

vfs_setlease() lets any inode owner acquire and unlock FL_DELEG
delegations without CAP_LEASE, including inside an unprivileged user
namespace.  A user can loop over short-lived owned files, take an F_RDLCK
delegation via F_SETDELEG, set FL_UNLOCK_PENDING with
open(path, O_WRONLY | O_NONBLOCK), and unlock to call block_delegations().

Repeating this on a few hundred files before the 30-second swap in
age_blocked_delegations() keeps both bitmaps saturated, causing
delegation_blocked() to fail both F_SETDELEG and nfsd's
__alloc_init_deleg() with -EAGAIN for all users, namespaces, and remote
NFS clients.

[Severity: Medium]
Does an F_WRLCK delegation holder bypass delegation_blocked() by
downgrading to F_RDLCK and immediately upgrading back to F_WRLCK?

When nfsd breaks an F_WRLCK delegation for read in __nfsd_open() or
nfsd4_deleg_getattr_conflict(), nfsd_open_break_lease() sets
FL_DOWNGRADE_PENDING and returns -EWOULDBLOCK (NFS4ERR_DELAY) without
leaving inode->i_readcount elevated.  Because lease_modify() only calls
block_delegations() for arg =3D=3D F_UNLCK, downgrading to F_RDLCK clears
FL_DOWNGRADE_PENDING without recording the inode.

Before the NFS client retries, the holder can upgrade back to F_WRLCK
through the my_fl !=3D NULL branch in generic_add_lease(), which runs before
delegation_blocked(inode) is checked, starving remote clients with
repeated NFS4ERR_DELAY responses.  Calling block_delegations() on
FL_DOWNGRADE_PENDING downgrades and checking delegation_blocked(inode) on
upgrades to F_WRLCK would close this gap.

[Severity: Medium]
Will calling block_delegations() here add global spinlock contention and
duplicate bloom-filter work on the delegation paths?

lease_modify() now takes the global blocked_delegations_lock inside
file_rwsem and per-inode ctx->flc_lock, serializing recalls across all
CPUs and bouncing the shared bloom-filter cachelines read by concurrent
grants.  For nfsd delegations, nfsd4_cb_recall_prepare() already calls
block_delegations() before nfsd_change_deleg_cb() -> lease_modify()
repeats it, and __alloc_init_deleg() already checks delegation_blocked()
before generic_add_lease() checks it again under exclusive inode->i_rwsem,
file_rwsem, and ctx->flc_lock (where delegation_hash_blocked() also takes
blocked_delegations_lock every 30 seconds).

Blocked F_SETDELEG callers also have no early check before
do_fcntl_add_lease(), so each blocked attempt allocates and frees
file_lease and fasync_struct and acquires inode->i_rwsem, file_rwsem, and
ctx->flc_lock before returning -EAGAIN.

> @@ -2089,6 +2092,9 @@ generic_add_lease(struct file *filp, int arg, struc=
t file_lease **flp, void **pr
>  		goto out_setup;
>  	}
> =20
> +	if (is_deleg && delegation_blocked(inode))
> +		goto out;
> +
>  	error =3D -EINVAL;
>  	if (!leases_enable)
>  		goto out;

[Severity: Medium]
Should F_SETDELEG fail with -EAGAIN for 30 to 60 seconds after any recall
and spuriously on unrelated inodes?

In nfsd, declining a delegation is transparent because OPEN still
succeeds, whereas here delegation_blocked() surfaces directly as -EAGAIN
from fcntl(F_SETDELEG).  After any conflicting VFS operation finishes
(including unlocking an F_WRLCK delegation broken only for
FL_DOWNGRADE_PENDING), userspace cannot re-acquire a delegation on that
inode for 30 to 60 seconds.

Global bloom-filter hash collisions from recalls on unrelated inodes also
cause F_SETDELEG on uncontested files to fail with -EAGAIN, and the commit
message does not note this user-visible behavioral change.

[Severity: Low]
Does checking delegation_blocked(inode) before !leases_enable return the
wrong error when leases are disabled?

error is still -EAGAIN here from the lease-list scan above, so when
fs.leases-enable=3D0 a new F_SETDELEG call that hits in the bloom filter
returns -EAGAIN instead of -EINVAL and probes the filter unnecessarily.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081231.9621=
9-1-dennylin0707@gmail.com?part=3D3
