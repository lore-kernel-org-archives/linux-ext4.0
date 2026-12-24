Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135889;
	b=M6dU1Vo/fEX0ipFKIc85WK+IJaysedUCQQSC/OncWGNmvMWcOaRkUjfSEC8atdNu3DRc
	 T1IZj/8qZ6O4dqZyb2x+/rlAqJ+1g0KsnOmPvVMwud2GZ+pe0wShNv/h9RvscWiK3g0bi
	 k6jtcIhx1ICSmYVsd6Yj2dGqTdRaTgY8RGHmL1nh0IdJkYkeFOoH0hWFY0aFieBRCyZuZ
	 m0tqw8Pv2XpyetB3M5pDMWi+I1E8yNj/pMfScf8VmB8bK96HuX0K3YUO4UnKCPKZToSXU
	 jBUlpW3FKLoJsa0ls6yBTorAaDVi/kcbAbNBp2Q1RLlB+cnHbRNEZq/y76B/aTZ0KMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KHNEjyH3Hs7kEk31wstXJ8/4ELoim6Uhmk6l+QUSH/k=;
	b=TWVx1MXGJg+CqDVXfONLerq/U7Ar7joNPWITk3GXZOW2X1J4XtW/gCerEunM08kuhApU
	 MUwVInbgNxv8BvCiMcN+pgso0Cymnf657Z0N88SqNzN1MgGnOjor8aiYUct28/W+Fq/jW
	 eqZnx0MuYlAd9N/uQvtpVOgiVLWQUUmgycujBE5Lbm957qsc81X7aj3oPBOTFOIaIvdJZ
	 2+mKO5vxtCNmRcJX/C8RoVcZFXl/ppG5J5EzY+rVXp+Ae3VNSxk+27AeLIJFHS9rVcUtg
	 W4ReMUptMGDDXjApG9f3s9qB2O3S+fg5Uk7qMGu4Z9k1FYrDBfmmWk+wWVmy8vT1UIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLNpPBoZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC34606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 18:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLNpPBoZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF671F000DA;
	Thu, 24 Dec 2026 18:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135888;
	bh=KHNEjyH3Hs7kEk31wstXJ8/4ELoim6Uhmk6l+QUSH/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lLNpPBoZcqx6hjIa7JWMcyf3XcdcO+BCuqypwSjYoD7/cBB3YXDJOnaklHEb60LHx
	 //4shnv1LsDUhhNEfXnDh65spkKlyZrdbFrL5zZuBs/VNLrvKrZCpmu8kX6hpSDzEd
	 0+ahKE4obFY/YKYqDPlCT/ziTrlNELD18+nl1NGJZk3Fr7hXm2pzt9D70ZCnmelQKm
	 7qC3PzsnLb4KUHIMBUP6Xif3WvDv2eEo3OLaczVWmjQQNMCvUU+V/sE21h0hq5FA9q
	 Wz2miqEXXicdkYB5ZGAUEODrwxqg+CxsmtrOdNpLaL97bsLxwmYMMBlbC5q7MM16/h
	 KnDqggI6EIkUg==
Message-ID: <sashiko-outbox-287586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: roll back inode body after xattr update failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261224173933.2976765-1-foresthhys@163.com>
References: <20261224173933.2976765-1-foresthhys@163.com>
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
Date: Thu, 24 Dec 2026 18:11:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] ext4: ibody rollback silently deletes xattr after in-place
  block update error
- [Critical] ext4: unlocked ibody restore without checksum update
  corrupts raw_inode
- [Medium] ext4: unconditional kmemdup() of ibody xattr space on fast
  paths
--

commit cf1af697047ecf24cd6be40f6c57b316474ee108
Author: Forest Huang <foresthhys@163.com>

ext4: roll back inode body after xattr update failure

This commit snapshots the inode-body xattr area and defers EA inode
reference drops in ext4_xattr_set_handle() so that a failed xattr update
can restore the original inode body.

> diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> index 277731c424a09..ff63345e841e4 100644
> --- a/fs/ext4/xattr.c
> +++ b/fs/ext4/xattr.c

[ ... ]

> +static void
> +ext4_xattr_ibody_undo_restore(struct inode *inode,
> +			      struct ext4_iloc *iloc,
> +			      struct ext4_xattr_ibody_undo *undo)
> +{
> +	struct ext4_inode *raw_inode;
> +
> +	if (!undo->data)
> +		return;
> +
> +	raw_inode =3D ext4_raw_inode(iloc);
> +	memcpy(IHDR(inode, raw_inode), undo->data, undo->size);
> +	if (undo->had_xattr)
> +		ext4_set_inode_state(inode, EXT4_STATE_XATTR);
> +	else
> +		ext4_clear_inode_state(inode, EXT4_STATE_XATTR);
> +	EXT4_I(inode)->i_inline_off =3D undo->inline_off;
> +}

[Severity: Critical]
Can ext4_xattr_ibody_undo_restore() corrupt the on-disk inode checksum
(EFSBADCRC) by modifying raw_inode without i_raw_lock or
ext4_inode_csum_set()?

Even on a single thread, once __ext4_xattr_ibody_set() has written the
new entry into raw_inode, ext4_xattr_block_set() can call
dquot_alloc_block() (or dquot_free_block() on cleanup).  That triggers
ext4_dirty_inode() -> ext4_do_update_inode(), which computes the inode
checksum over the uncommitted ibody and dirties is.iloc.bh in the running
transaction.  If ext4_xattr_block_set() then fails, the restore puts the
old ibody back without updating the checksum, so the transaction commits
mismatched metadata.

It also races with concurrent raw_inode writers that take i_raw_lock
without holding xattr_sem, such as __ext4_update_other_inode_time() under
SB_LAZYTIME:

CPU0                                CPU1
ext4_xattr_set_handle()
  ext4_xattr_ibody_undo_restore()
    memcpy(IHDR(...), undo->data)   __ext4_update_other_inode_time()
                                      spin_lock(&ei->i_raw_lock)
                                      ext4_inode_csum_set() <-- torn csum
                                      spin_unlock(&ei->i_raw_lock)

Taking i_raw_lock and recomputing ext4_inode_csum_set() during restore
(or staging ibody changes in a private buffer before copying under
i_raw_lock on commit) would keep the checksum consistent.

[ ... ]

> @@ -2486,10 +2611,15 @@ ext4_xattr_set_handle(handle_t *handle, struct in=
ode *inode, int name_index,
>  	}
> =20
>  	if (!value) {
> -		if (!is.s.not_found)
> -			error =3D ext4_xattr_ibody_set(handle, inode, &i, &is);
> -		else if (!bs.s.not_found)
> +		if (!is.s.not_found) {
> +			error =3D ext4_xattr_ibody_undo_start(inode, &is.iloc, &undo);
> +			if (error)
> +				goto cleanup;
> +			error =3D __ext4_xattr_ibody_set(handle, inode, &i, &is,
> +						       &undo);
> +		} else if (!bs.s.not_found) {
>  			error =3D ext4_xattr_block_set(handle, inode, &i, &bs);
> +		}
>  	} else {
>  		error =3D 0;
>  		/* Xattr value did not change? Save us some work and bail out */
> @@ -2498,12 +2628,17 @@ ext4_xattr_set_handle(handle_t *handle, struct in=
ode *inode, int name_index,
>  		if (!bs.s.not_found && ext4_xattr_value_same(&bs.s, &i))
>  			goto cleanup;
> =20
> +		error =3D ext4_xattr_ibody_undo_start(inode, &is.iloc, &undo);
> +		if (error)
> +			goto cleanup;

[Severity: Medium]
Does calling ext4_xattr_ibody_undo_start() unconditionally here add a
GFP_NOFS allocation and full-ibody memcpy() to hot paths that never touch
an external xattr block?

Every new inode creation on SELinux, fscrypt, or default-ACL filesystems
invokes ext4_xattr_set_handle() from __ext4_new_inode() (for example
ext4_init_security() -> ext4_initxattrs() with XATTR_CREATE), where no
external xattr entry exists to remove after __ext4_xattr_ibody_set().
Ibody-only removals (!value && !is.s.not_found) likewise never call
ext4_xattr_block_set().

Under memory pressure, GFP_NOFS reclaim inside an active jbd2 handle can
stall journal commits, and on large-inode filesystems the ibody snapshot
can be nearly 32 KB.  Gating ext4_xattr_ibody_undo_start() to cases where
a failure can occur after mutating the ibody would avoid this overhead on
file-creation and ibody-only paths.

[ ... ]

> @@ -2551,6 +2690,11 @@ ext4_xattr_set_handle(handle_t *handle, struct ino=
de *inode, int name_index,
>  	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR, handle);
> =20
>  cleanup:
> +	if (error) {
> +		ext4_xattr_ibody_undo_restore(inode, &is.iloc, &undo);
> +		ext4_xattr_ibody_undo_abort(handle, inode, &undo);
> +	}
> +	kfree(undo.data);
>  	brelse(is.iloc.bh);
>  	brelse(bs.bh);
>  	ext4_write_unlock_xattr(inode, &no_expand);

[Severity: Critical]
Will this unconditional rollback permanently delete an existing xattr
when ext4_xattr_block_set() fails after modifying the external block in
place?

When replacing an external xattr with a value that fits in the inode
body, __ext4_xattr_ibody_set() writes the new value and
ext4_xattr_block_set() is then called with i.value =3D NULL to remove the
old entry.  For an unshared block (h_refcount =3D=3D 1),
ext4_xattr_block_set() deletes the old entry in place, dirties bs->bh in
the journal, and jumps to inserted:.

If another xattr remains in the block and deduplication at inserted:
fails -- for example, dquot_alloc_block() returns -EDQUOT for an
unprivileged user at their quota limit when a matching cached block is
found -- ext4_xattr_block_set() returns the error without undoing the
in-place deletion on bs->bh.  Restoring the ibody here then erases the
new copy as well, silently losing the xattr (including POSIX ACLs or
security.* attributes) on a failing setxattr(2).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224173933.2976=
765-1-foresthhys@163.com?part=3D1
