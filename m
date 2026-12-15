Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323822;
	b=fmGKIgkf/zwl/RVn6giaoXQiTKKuof61kwlnVwhjl/V1FxBH3eOaicu3c9lAutKwX/Jg
	 Mi62ZxLQpKJJDwjsZhpxwYV3YE9aR4BNQoVnGiHzz9TFxkC1SNvtvNa05b74Yo7CjDKKN
	 ff2J14mJlh9AV043WUfVFUtfUj2F7TSM5yM9Mth4Btb8kSY6q6GC/tHIz9s63I0D5sJav
	 ZjD7tQvOq69RbqLSwD+tvqOnbN2GIWtnDRNbyUkYakiMUvjgjz0TbDSPhAStJ3inkt7nW
	 TMmhN0e4hlTSScEDveu1/BtvPmyPpTF5pNN2ExsP8SVwcVRcpQYJk2rnD8SqogbCinA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zmaysBfUy6jkg9BzqKx2w2bA5+otUERHISZ30tf50cM=;
	b=Ss2keOdZy5I0iKl91rTlpxdDD+d2Xk14WbrkcNSP7WWAx3V4fCcyqFpZMyeROonUMra1
	 qCGbVGAGMDvNy5CXIrneGbZKeuKWx4fc1fKdmbGmBQ8QBc+TjiDqKjSACuWk32JU2JebL
	 +AwtVeWbpJ+ySHHAhF0yyKIiP8lsdyPLWn4mFgKN4mVDeFvrBAHxoTKGK363NQxuOr63T
	 qLdjg6VwGfLwJHq5dqFCjBpIUD9NX/IdgginWZrDgICdaEaAG8a0/U8d24u+YEOKM7vDk
	 7Bi/3fUPHtoGvuJBYHGr/fl7gFRt4U4wH6QT972KZ22aQgxISyNtOzftZn8Rv8IbJzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UURsrHvK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE86D606A31D;
	Tue, 15 Dec 2026 08:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UURsrHvK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9DC1F00936;
	Tue, 15 Dec 2026 08:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323822;
	bh=zmaysBfUy6jkg9BzqKx2w2bA5+otUERHISZ30tf50cM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UURsrHvKcK3+3e/RxAXkcP+EmKmXazkAXR/JNnuhW3gDURxkwDvb75a8TyPe+/pwo
	 /x6w+H4ADJ8CGW6pfQ4ZAChLWT5mMG2YggZAwqsylUwTEO/U8W8FqpxpHo1vpZjbxG
	 phgS/Ctu1ASOqbHeqm7sHSKCCSSaZwayhgd4OY2Xfv/kBf49B4+oIpQiKHUKUpaBqQ
	 +UQtOaNquowtJgULQzgPu2QutH2Jti5/ZEcvq3e/wmsu/KuYV9zDJA5W8VEdjUBycI
	 khcwGPB6Am5rkGBGIUgVDmFc9udSFlc1tRC+2UyGqNy1kC33HWCVmu5uLhn015H1DD
	 8p+R200UgUM+g==
Message-ID: <sashiko-outbox-270224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/9] ext4: use inode_set_generation() for
 EXT4_IOC_SETVERSION
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261215081231.96219-9-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
 <20261215081231.96219-9-dennylin0707@gmail.com>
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
Date: Tue, 15 Dec 2026 08:37:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ext4: swap_inode_boot_loader() bypasses
  inode_set_generation()
- [Medium] filelock: inode_set_generation() skips bloom filter check
  when ctx is NULL
- [Medium] ext4: EXT4_IOC_SETVERSION can saturate global
  blocked_delegations filter
--

commit 883dbcdf3a7e0b6edf7e86a3849a5ca90cb4e461
Author: Hungyu Lin <dennylin0707@gmail.com>

ext4: use inode_set_generation() for EXT4_IOC_SETVERSION

This commit switches EXT4_IOC_SETVERSION in __ext4_ioctl() from direct
assignment to inode_set_generation(), so that post-recall delegation
blocks stay active across inode generation changes.

> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712c..86870fbcd2165 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c

[ ... ]

> @@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigne=
d int cmd, unsigned long arg)
>  		if (err =3D=3D 0) {
>  			inode_set_ctime_current(inode);
>  			inode_inc_iversion(inode);
> -			inode->i_generation =3D generation;
> +			inode_set_generation(inode, generation);
>  			err =3D ext4_mark_iloc_dirty(handle, inode, &iloc);
>  		}
>  		ext4_journal_stop(handle);

[Severity: Medium]
Should swap_inode_boot_loader() also use inode_set_generation()?

EXT4_IOC_SWAP_BOOT reaches swap_inode_boot_loader() in the same file,
which already holds write i_rwsem on both inodes via
lock_two_nondirectories() yet assigns inode->i_generation and
inode_bl->i_generation directly.  If the inode is currently blocked in
blocked_delegations, swapping it leaves the new generation unblocked,
even with metadata_csum enabled.

The direct assignment also has a data race with lease_modify(), which
reads inode->i_generation via delegation_hash() under ctx->flc_lock
without holding i_rwsem.

[Severity: Medium]
Does inode_set_generation() drop the delegation block if the inode was
evicted and reloaded within the block window?

fs/locks.c:inode_set_generation() {
    ...
	if (!ctx) {
		inode->i_generation =3D generation;
		return;
	}
    ...
}

After a recall blocks the inode, closing it and letting icache reclaim
run destroy_inode() -> locks_free_lock_context() leaves a reopened inode
with a NULL i_flctx while its old generation is still in
blocked_delegations.  Calling EXT4_IOC_SETVERSION then returns early
without copying the block to the new generation, so generic_add_lease()
can grant a new delegation immediately.

Only taking ctx->flc_lock needs to be conditional on ctx !=3D NULL, since
write i_rwsem is held and there are no active leases when ctx is NULL.

[Severity: Medium]
Can an unprivileged file owner saturate the global blocked_delegations
bloom filter by looping EXT4_IOC_SETVERSION?

Once an owned file is in blocked_delegations (for example after breaking
an F_SETDELEG lease), every EXT4_IOC_SETVERSION call with a fresh
generation finds the old hash blocked and unconditionally calls
block_delegations() for the new one, chaining without bound.

Because blocked_delegations is a single host-global bloom filter,
filling it causes delegation_blocked() to return true across the host,
denying both local F_SETDELEG and NFSv4 (__alloc_init_deleg())
delegations with -EAGAIN across all filesystems and exports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081231.9621=
9-1-dennylin0707@gmail.com?part=3D8
