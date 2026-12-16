Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434711;
	b=jm1HJ4FmwF1mw+G7/x6kM9ZEEmK5+wbXQNY//f0ecYUfbnnG2ucm+eotf0jdseksRI70
	 N5quyQ8CcUil8X9yc8R+9Tc0LmhjezUab1lPWxxYCNlIyuKM5b+QXNoAAurQRZcPdT8YO
	 biwLX+8xF5xzNKyA49FI2YADIh+ZsZxWWlkWahx96Vdahs2Exb1u+EPuX4LLD1/YkzphX
	 4buFviz02xoWoGY79I9fg9kjRYDiVN+KuEFesXI8zFmez2ASthxNIBAO8gCRZOfykEGvm
	 /2fH1JdRFl9vPzDUoYkRFV3PnV8i56Sc19HYvc1idHKz5s/P5tTfAp4Di2BuCasx2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mfSf4FVz80VQhMt63U5QqBg5bD6kJKSYdQVthVfn8mw=;
	b=hoBsA5A2ewFUVbMqQrx6jL2iBMeABuYLrO1AkJ/53TLzI+xVxwlaj7xPaGayZb/W8KNB
	 v4Le8WNSqGVf1qjjoEgoiGu+AXRfraeTNUTskQtYBJWBMqGw16knYA0mr76yANRljswWn
	 Temh9rQmBCcgnn0ih1E0XnZTU8/8sj+XUg+z0i9sarCwT7nk/iY/l2APbiJhG5ncz5FYn
	 wtBhoHXBEPK8xH9KHSoxqAyNOsNAFik9447S/AYASTZlImKaQS3XgbJib3CwagoBOHwFV
	 RtKiIuqbHBLKDz4tWxmz9r/bRlD7S/0x7MLKJ0gvSe9Ykh0Ors2blxUHTFMeLS2ysZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iei0Mwrh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E126606A31D;
	Wed, 16 Dec 2026 15:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iei0Mwrh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D482B1F01562;
	Wed, 16 Dec 2026 15:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434710;
	bh=mfSf4FVz80VQhMt63U5QqBg5bD6kJKSYdQVthVfn8mw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Iei0MwrhNigWUd4qwpBq8ahQfZPHLUJfml+EOp4Y0ylZn85FepXSzufeNW68NiCn3
	 hh/Dc4rgxBX+mxj4D/GTBkGMius5unNGeeapH/ChbCti8EB9daH83WqhZh+rlcb/Xz
	 jSdHkPZqIoMPIUN5bR+FLfTTiP7CoXxpBDq6K2VKoqNp7zMcxoSXvtniLhnz+1OU9b
	 0mj9klOCYWEwF5eJhfNDje9nOPwLF8Pf6+nMHgs0ESve5lYyQpcsR3cNnyQvWyi6TF
	 QpBlmnLuS1AVVh6rla2wnVQdGE/jmF19AhuJCTPJQb/t53ZTewLxggeSt8789w8hWz
	 xvHYrv+MKSgsA==
Message-ID: <sashiko-outbox-273315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 07/10] ext2: use inode_set_generation() for
 EXT2_IOC_SETVERSION
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261216150730.96063-8-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
 <20261216150730.96063-8-dennylin0707@gmail.com>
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
Date: Wed, 16 Dec 2026 15:25:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ext2: EXT2_IOC_SETVERSION allows single-inode delegation
  bloom-filter DoS
- [Medium] ext2: EXT2_IOC_SETVERSION leaves dir delegations unblocked on
  direct recall
- [Low] filelock: plain store/load data race on inode->i_generation
--

commit c1c2adf905b352093839373911a3d051719ee7f8
Author: Hungyu Lin <dennylin0707@gmail.com>

ext2: use inode_set_generation() for EXT2_IOC_SETVERSION

This commit switches EXT2_IOC_SETVERSION in ext2_ioctl() from assigning
inode->i_generation directly to calling inode_set_generation(), so that
delegation bloom-filter state follows generation changes.

> diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
> index f2218455fa477..13011533399e6 100644
> --- a/fs/ext2/ioctl.c
> +++ b/fs/ext2/ioctl.c

[ ... ]

> @@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, un=
signed long arg)
> =20
>  		inode_lock(inode);
>  		inode_set_ctime_current(inode);
> -		inode->i_generation =3D generation;
> +		inode_set_generation(inode, generation);
>  		inode_unlock(inode);
> =20
>  		mark_inode_dirty(inode);

[Severity: Medium]
Can an unprivileged file owner saturate the delegation bloom filter using
EXT2_IOC_SETVERSION on a single file?

Once a file's hash is blocked (for example via F_SETDELEG, a conflicting
open, and F_UNLCK), each EXT2_IOC_SETVERSION with a new generation enters
inode_set_generation(), sees delegation_hash_blocked(old_hash) is true, and
calls block_delegations(new_hash).

Because delegation_hash() includes inode->i_generation, each call takes the
filter spinlock, sets 3 new bits, and chains into the next ioctl across
30-second rotations.  All F_SETDELEG grants in generic_add_lease() and NFSv4
delegations in __alloc_init_deleg() then fail with -EAGAIN.

Later commits "filelock: enlarge the shared delegation bloom filters" and
"filelock: keep the delegation bloom filters per superblock" limit the
impact to the ext2 superblock, but a single owned file can still saturate
that superblock's filter.

[Severity: Low]
Is there a data race on inode->i_generation between inode_set_generation()
and lockless delegation_hash() callers?

CPU0                                CPU1
ext2_ioctl()
  inode_lock(inode)
  inode_set_generation()
    inode->i_generation =3D gen       nfsd4_file_hash_insert()
                                      delegation_hash(inode)
                                        generic_encode_ino32_fh()
                                          ... =3D inode->i_generation
                                            <-- data race

nfsd4_file_hash_insert() calls delegation_hash() without inode->i_rwsem, so
its plain load races with the plain store in inode_set_generation() (and
similarly with EXT2_IOC_GETVERSION).  Using WRITE_ONCE() and READ_ONCE() on
inode->i_generation would avoid KCSAN reports and torn hashes.

[Severity: Medium]
Does EXT2_IOC_SETVERSION on an ext2 directory leave the new generation
unblocked after a direct NFSD directory-delegation recall?

When NFSD grants a directory delegation at G1, nfsd4_file_hash_insert()
caches fp->fi_deleg_hash once.  If the owner then calls EXT2_IOC_SETVERSION
with G2 before recall, inode_set_generation() updates fl->fl_deleg_hash to
hash(G2) without blocking it, leaving fp->fi_deleg_hash stale at hash(G1).

If NFSD then recalls the delegation directly (for example via
nfsd_recall_all_dir_delegs()), __break_lease() is bypassed so
FL_UNLOCK_PENDING and FL_DOWNGRADE_PENDING stay clear.
nfsd4_cb_recall_prepare() only blocks the stale fp->fi_deleg_hash (G1).

When the delegation is unlocked in lease_modify(), lease_breaking(fl) is
false, so block_delegations(fl->fl_deleg_hash) is skipped.  The G2 hash is
never added to the bloom filter, allowing new F_SETDELEG and NFSv4
GET_DIR_DELEGATION requests to succeed immediately without cooldown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216150730.9606=
3-1-dennylin0707@gmail.com?part=3D7
