Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591590;
	b=fJLHiVv80vLv4utxE0mI8K92NWt0zNkWgbtlpG59Xlmpl6HUdbldx/uwnyrSrr89QMqb
	 ayaGEhBEWpHWSBdkJi2OGHS4BcNmWS2E7ZNKQkl98RWThqq9/Z05HnDYKNR1Z7UYKCpAf
	 hd/+Thlmh2prXnb+8s7QiZaY224UzyJPm+LP1EoZZ/aO+jDb5Dtj4OKliGhB+K4vMC0nm
	 5tGac1eC6RPn29aBFMEyF1C2Uk1oUODZNYTKdCN7ngShjBhoavOcs/MX5ytKKSJohgP2w
	 PdPTFXtN47mEkyxjn6bkFpj/SmIAWUjKAWaaSJYo6+mJi6XcOAwKdc2lDfuFMJyT5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ww6/d7LDXgw6nCiuT+4vW2F3yn820Dr5o2WtZQyv/1Y=;
	b=ZDphg23y8vRoogtTObkTh7SnhTGeCWTabf7IHr7uoePWBUSlItkhWmCvBNHlMWysyFEJ
	 UcKb2borwRMy9rYD6UA8/mq/JgU6PeGeEW0jbwjBcHYdKgjzINls7YwA+UOn/WYKctzv0
	 PoJxfQrsM8fkvUnYMKQzOmMEyzkg9zPFI2INUa4PwG02ZYVXslQm8MvqG28UoL+sfMEl0
	 7qSzxNGytxg95wf+UWFVZ49YCYYyD+KKfZuDh/taodUZCkKfkasuWbtXnY/onRBLZmKvf
	 zJuS2Sivx4F8Adf+8J2yY12UnMYbU6XY9wMf+h5vvRUqEd/dTvJWi3u9ac2+CDmlMeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRkRDYAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79556606A32D;
	Fri, 18 Dec 2026 10:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRkRDYAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CBD11F000DA;
	Fri, 18 Dec 2026 10:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591590;
	bh=Ww6/d7LDXgw6nCiuT+4vW2F3yn820Dr5o2WtZQyv/1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PRkRDYAU7GPAhMP0ma69YYkJfy9eq08WGhRwi14TaZXwNEszTCDywGy3R3Ht4vPQm
	 tXjOGomiEPxcbq+uFz/0r1D65V0xXiR4OCwLusJhVosq86rlAKvo956BFvo+GztAEM
	 xhniybabGpsIjsx/z89SnEL8+JllgjGqQ69Wk08dUq2Y7fmbgYj+sHAcCyHKbLWMau
	 1DMqtQxfEFk3Pycc0XDGK6giC/9sjPeSUy1TDE+EQpZXgRibVEAlZMbRSx0YuaxrD4
	 aJ5KcBTbb/VxSI0i6enKaRViKGX5BFSYRqW7VhimFj8v6a8g5k8vGbtYiYEKlE5Koh
	 /s0IrX3UcPisA==
Message-ID: <sashiko-outbox-277386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/10] ext2: use inode_set_generation() for
 EXT2_IOC_SETVERSION
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261218104355.47010-8-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
 <20261218104355.47010-8-dennylin0707@gmail.com>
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
Date: Fri, 18 Dec 2026 10:59:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ext2: EXT2_IOC_SETVERSION allows single-inode delegation
  bloom-filter DoS
- [Medium] ext2: EXT2_IOC_SETVERSION leaves dir delegations unblocked on
  direct recall
- [Low] filelock: plain store/load data race on inode->i_generation
--

commit ee4a97dd6ccbed3d42d4865ba2537a88d0ba1f16
Author: Hungyu Lin <dennylin0707@gmail.com>

ext2: use inode_set_generation() for EXT2_IOC_SETVERSION

This commit changes EXT2_IOC_SETVERSION in ext2_ioctl() to update
inode->i_generation via inode_set_generation() instead of assigning it
directly, so that delegation bloom-filter tracking follows generation
changes.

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
Can an unprivileged file owner use EXT2_IOC_SETVERSION to saturate the
delegation bloom filter from a single inode?

After seeding the filter with one recalled F_SETDELEG delegation, each
EXT2_IOC_SETVERSION with a fresh generation produces a new key via
generic_encode_ino32_fh().  inode_set_generation() then sees the old hash
is blocked and unconditionally calls block_delegations(new_hash).

Repeated ioctls set three bits per call and refill the filter across each
30-second rotation, so generic_add_lease() and __alloc_init_deleg() fail
delegation grants with -EAGAIN.

At this commit that disables delegations host-wide.  Later commits
"filelock: enlarge the shared delegation bloom filters" and "filelock:
keep the delegation bloom filters per superblock" scope the filter to the
ext2 superblock, but the single-inode amplification loop remains.

[Severity: Medium]
Does changing a directory's i_generation via EXT2_IOC_SETVERSION before
recall leave direct NFSD directory-delegation recalls unblocked?

ext2_dir_operations exposes both ext2_ioctl() and generic_setlease(), and
EXT2_IOC_SETVERSION does not break active delegations.  When NFSD grants a
directory delegation at generation G1, nfsd4_file_set_deleg_key() caches
fp->fi_deleg_hash once and never refreshes it.

If EXT2_IOC_SETVERSION sets i_generation to G2 before recall,
inode_set_generation() updates fl->fl_deleg_hash without blocking G2 since
G1 is not blocked yet.  Direct recalls like nfsd_handle_dir_event() bypass
__break_lease(), so FL_UNLOCK_PENDING and FL_DOWNGRADE_PENDING stay clear.

nfsd4_cb_recall_prepare() then blocks only the stale fp->fi_deleg_hash
(G1), and lease_modify() skips block_delegations(fl->fl_deleg_hash) on
unlock.  New F_SETDELEG and NFSv4 GET_DIR_DELEGATION requests on G2
succeed immediately instead of observing the cooldown.

[Severity: Low]
Is there a data race on inode->i_generation between inode_set_generation()
and lockless readers such as nfsd4_file_set_deleg_key()?

CPU0                                  CPU1
ext2_ioctl(EXT2_IOC_SETVERSION)       __alloc_init_deleg()
  inode_lock(inode)                     nfsd4_file_set_deleg_key()
  inode_set_generation()                  delegation_hash()
    inode->i_generation =3D gen;              generic_encode_ino32_fh()
                                              ... =3D inode->i_generation;
                                                <-- data race

inode_set_generation() writes inode->i_generation under inode->i_rwsem,
while delegation_hash() reads it without that lock.  This triggers KCSAN
data-race reports and could produce a corrupted delegation hash; using
WRITE_ONCE() and READ_ONCE() on inode->i_generation would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218104355.4701=
0-1-dennylin0707@gmail.com?part=3D7
