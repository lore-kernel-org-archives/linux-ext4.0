Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170490;
	b=OYXCppekY+lnKwJvXWDQCDlUjjJmfxa3k0ktW78G5B+0YxOC39xMMmVmdcpdFeti0qXM
	 Nv0RiIwDsWDR6QaRuk7ZQOsa8gQ4MPeNuxjH7ZAMHakW8nJAfeQb59qGWxS0xO42beMsJ
	 FzrshIjsgybVeOQ05GmlvtegAOC8rClR2LZMmjVg4hC2IWKG4gDBxrOtPk2NA0/hb/n2P
	 c1LCWxCTt64FYBc5M+pV2USOH7Y6QgRZlln+inoEjAbhbR4BjXqCtl7qrollwTtkWCGoy
	 RLRn4HssYnJIK/kDYgbxdjmlZ0ors0ydFwqlcrZ4+475SOCIdWUIbFy/49j9sFlJ+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mfW7FRHVUbpxUbwgk7JglWtyndz2y5eR8gCOWKydkMI=;
	b=lwneUp/vP+oh3n4AyqTW1ik3H86oorROiRpp4wBSvXY9htuAsMmyQogcXaZ9cbWnNE/V
	 3M2DomxGs/hvz/ubN1VCqlpZIQ0LKCDQ6z6qRx42XtI9uBUwTkiK8V+FWMxlWwRHD/CUW
	 Qu0mTIUIkzNOFOvbVCO1Am0aHewcrcdA4eeC5piTu7SeKbJKCxOTBIGmnkfJZXH0PCGE5
	 UjlS9j/FOYTIg10yui6mDIJZfo2PDFei8mkln0fLaC8p4TwlQkW56dX1tiIT1UM6EtMnj
	 Y+zZi4GLdXmlN1CX0KBI1ibLakTIPTbIsiZS5Lbb9u5vynAjj4GlACJNPQQWQLbx43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffpoX0Ip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32A8606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 25 Dec 2026 03:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffpoX0Ip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EC091F000D9;
	Fri, 25 Dec 2026 03:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798170489;
	bh=mfW7FRHVUbpxUbwgk7JglWtyndz2y5eR8gCOWKydkMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ffpoX0Ip+6tW+tYmCEofVk29ZhXWN42M5B0YJoNygZkRV/XSrIT2L0Puy+fyt4oPB
	 Ff0a5bgbHHhrtvWWXJp7dS0AoiL4XkhcpEwyfu6Sf2VvE7QCGJRk82IyGCldgDejLi
	 t60/ZXcJupe+mq4Cu6+rcla19653eS8nlh/kKcMxFvyBQMvM1cCfsiY6Eb2zcTIq6n
	 ZGpxaD4QM0H8qeh8bFK2Jt8d63GUaY4d2f7AqofOVZ/RqRZiI7cd2IZdRiVe/5c2QL
	 LK2UdYiLpt9+ZUqeE5ZDB5WkdK7NkAaIFDZTQXBdrJT/RRH6ixUc0qfWcc7DlONdzG
	 4Y0XFgDQCUTsw==
Message-ID: <sashiko-outbox-287872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: roll back inode body after xattr update
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261225032045.1550699-1-foresthhys@163.com>
References: <20261224173933.2976765-1-foresthhys@163.com>
 <sashiko-outbox-287586@kernel.org>
 <20261225032045.1550699-1-foresthhys@163.com>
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
Date: Fri, 25 Dec 2026 03:48:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ext4: force_clone via undo.data breaks in-place external xattr
  updates
- [High] ext4: ext4_xattr_ibody_undo_restore() omits dirtying iloc->bh
  on nojournal
--

commit 588bbccca19c4e5f8207f952424b7d2b2489b37f
Author: Forest Huang <foresthhys@163.com>

ext4: roll back inode body after xattr update failure

This commit saves an undo snapshot of the inode body before
external-to-ibody xattr updates and restores it under i_raw_lock with a
recomputed checksum if the update fails.  It also retains any newly
created EA inode reference until commit and stages external block updates
in a cloned buffer.

> diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> index 277731c424a09..495e79255589a 100644
> --- a/fs/ext4/xattr.c
> +++ b/fs/ext4/xattr.c

[ ... ]

> +static void
> +ext4_xattr_ibody_undo_restore(struct inode *inode,
> +			      struct ext4_iloc *iloc,
> +			      struct ext4_xattr_ibody_undo *undo)
> +{
> +	struct ext4_inode *raw_inode;
> +	struct ext4_inode_info *ei =3D EXT4_I(inode);
> +
> +	if (!undo->data)
> +		return;
> +
> +	raw_inode =3D ext4_raw_inode(iloc);
> +	spin_lock(&ei->i_raw_lock);
> +	memcpy(IHDR(inode, raw_inode), undo->data, undo->size);
> +	ext4_inode_csum_set(inode, raw_inode, ei);
> +	spin_unlock(&ei->i_raw_lock);
> +	if (undo->had_xattr)
> +		ext4_set_inode_state(inode, EXT4_STATE_XATTR);
> +	else
> +		ext4_clear_inode_state(inode, EXT4_STATE_XATTR);
> +	ei->i_inline_off =3D undo->inline_off;
> +}

[Severity: High]
Can this leave the on-disk inode permanently corrupted on nojournal mounts
when the shared inode table buffer is written back before rollback?

On a nojournal mount, ext4_reserve_inode_write() does not freeze is.iloc.bh
or prevent writeback.  While ext4_xattr_block_set() sleeps, writeback or a
sibling inode's fsync() can flush the tentative ibody entry to disk and
clear BH_Dirty:

CPU0 (setxattr, nojournal)        CPU1 (writeback / sibling fsync)
ext4_reserve_inode_write()
__ext4_xattr_ibody_set()
  writes tentative ibody entry
ext4_xattr_block_set()
  sleeps on I/O or allocation
                                  flushes shared is.iloc.bh to disk
                                  clears BH_Dirty
  returns error
ext4_xattr_ibody_undo_restore()
  restores raw_inode in RAM only
  (does not mark iloc->bh dirty)  <-- on-disk inode stays corrupted
ext4_xattr_ibody_undo_abort()
  frees undo->new_ea_inode
brelse(is.iloc.bh)

Because ext4_xattr_ibody_undo_restore() never marks iloc->bh dirty, the
rollback is lost on eviction or remount, leaving a bad checksum, duplicate
entries, or a dangling e_value_inum on disk.  Marking iloc->bh dirty in
nojournal mode after restoring raw_inode would persist the rollback.

[ ... ]

> @@ -2498,15 +2596,23 @@ ext4_xattr_set_handle(handle_t *handle, struct in=
ode *inode, int name_index,
>  		if (!bs.s.not_found && ext4_xattr_value_same(&bs.s, &i))
>  			goto cleanup;
> =20
> +		if (is.s.not_found && !bs.s.not_found) {
> +			error =3D ext4_xattr_ibody_undo_start(inode, &is.iloc, &undo);
> +			if (error)
> +				goto cleanup;
> +		}
> +
>  		if (ext4_has_feature_ea_inode(inode->i_sb) &&
>  		    (EXT4_XATTR_SIZE(i.value_len) >
>  			EXT4_XATTR_MIN_LARGE_EA_SIZE(inode->i_sb->s_blocksize)))
>  			i.in_inode =3D 1;
>  retry_inode:
> -		error =3D ext4_xattr_ibody_set(handle, inode, &i, &is);
> +		error =3D __ext4_xattr_ibody_set(handle, inode, &i, &is,
> +					       &undo);
>  		if (!error && !bs.s.not_found) {
>  			i.value =3D NULL;
> -			error =3D ext4_xattr_block_set(handle, inode, &i, &bs);
> +			error =3D ext4_xattr_block_set(handle, inode, &i, &bs,
> +						     !!undo.data);
>  		} else if (error =3D=3D -ENOSPC) {
>  			if (EXT4_I(inode)->i_file_acl && !bs.s.base) {
>  				brelse(bs.bh);
> @@ -2515,11 +2621,12 @@ ext4_xattr_set_handle(handle_t *handle, struct in=
ode *inode, int name_index,
>  				if (error)
>  					goto cleanup;
>  			}
> -			error =3D ext4_xattr_block_set(handle, inode, &i, &bs);
> +			error =3D ext4_xattr_block_set(handle, inode, &i, &bs,
> +						     !!undo.data);
>  			if (!error && !is.s.not_found) {
>  				i.value =3D NULL;
> -				error =3D ext4_xattr_ibody_set(handle, inode, &i,
> -							     &is);
> +				error =3D __ext4_xattr_ibody_set(handle, inode, &i,
> +							       &is, &undo);
>  			} else if (error =3D=3D -ENOSPC) {
>  				/*
>  				 * Xattr does not fit in the block, store at

[Severity: High]
Does passing !!undo.data as force_clone break in-place external xattr
updates and cause spurious -ENOSPC or -EDQUOT failures?

ext4_xattr_ibody_undo_start() allocates undo.data whenever updating an
existing external xattr, before knowing if the new value fits in ibody.
When __ext4_xattr_ibody_set() returns -ENOSPC without touching ibody, the
fallback ext4_xattr_block_set() still receives force_clone =3D true, as does
the external-to-ibody shrink path.

Because force_clone skips the h_refcount =3D=3D 1 in-place path in
ext4_xattr_block_set(), any block with remaining entries must call
ext4_new_meta_blocks() or dquot_alloc_block() before releasing bs->bh.

On a full or quota-limited filesystem, replacing an unshared external
xattr or shrinking one entry from a multi-entry block now fails with
-ENOSPC or -EDQUOT instead of succeeding in place.

On ea_inode mounts, a disk-full -ENOSPC from ext4_new_meta_blocks() on
the fallback path is also misrouted into retry_inode with i.in_inode =3D 1.
Even with free space, every unshared external overwrite regresses from
O(1) in-place updates to block allocation/freeing and O(K) EA-inode churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225032045.1550=
699-1-foresthhys@163.com?part=3D1
