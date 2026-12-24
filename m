Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114524;
	b=EEyhKZD7iyHWRNlHU86kSRxn7i6x+bKpyNlEjMtZe8MYEvpAEa6K6KNr8+QAanXp5Cc9
	 b9Te7EuSuPq5P165xg7kSlRREBxlT08I+rEHpoTaKc79Su2jW/++DNAvU2DnsKqPimXvT
	 A+ecyTH6kL4qKt3Ag9PnQUiZnzKeKS251aDJH6SS1XLoTBCg/pue4X+UdIuhmTtlimemv
	 KeUsqJ/tDC0Nz4er6pOmt2UPzEYGIHTMUtoFb892nk34GDnbClJObjK4GVoBdJhaw/bd3
	 TpWI8Lbmoe/0d2hfOSFh5ulIAmAoZ3V9zOKIXr7N8N7xvzAYaQHIdsCDHeyyS3wsNMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yf5lSHM8qFRb+aoJVqDzcIw3B0NXNzxYDcJlUIsHM1k=;
	b=F5b//cjR0fej1J+8AoqV36LgOCN21iTuxBNcb0dd9uXTFaxvgapIdyBtWQjJPfwjDzQu
	 Bf08SM7Bf8Pj51wQ7256xVqDoE4mUa8mNvLz/lbiqSR2M29kDaY+emGP0zSf69HShdMOi
	 osVRobSEwPboYOLxoigYCn1EIprtKVyJ9AYieyxfeWTX5Q7T1o7RRCEKkZkGsy3DKueM7
	 /d4O80HOVZeAHhS5mgyXZrSJs8NlZ6J4Sae9QA3fWLXWaFY9xIC8s4xnMDwY/JWZnqUgQ
	 054MZ7Oc5boB3J5NOS7BAZq48Enk625APMVfpmoO9qzEJY0+yPnQHG/f+fkrmyqpG7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMd3Wgzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE6A606A31A;
	Thu, 24 Dec 2026 12:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMd3Wgzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939D41F000DB;
	Thu, 24 Dec 2026 12:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114524;
	bh=Yf5lSHM8qFRb+aoJVqDzcIw3B0NXNzxYDcJlUIsHM1k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MMd3WgzrICe3tyRz/xW2HnTnkz2AM8mFMptwkubrnF3EK/AxS6W7r95gmH/z8N6QF
	 OqfhlaydfUzPZat0z4QroUWezmsTfAFyym8uE5lzwOXFoTQDMz50GujnKdQeeY6z8Y
	 /04PcWaBzjISPoUZr0958wVou/hoKSCQDPsUXlfoMf6R/tBKxuOtHk2pogvR7cjPt6
	 n3Ybdye0oD1mVoLcMNLPLLnINX8z6rQt5LxS8mMNpZS03NOtX+2FZ+F4oe/z1oowbo
	 8WwqyHf1lxJwzyb+SXKkYLeiNq3k1ZKAxU/r+bsnX39T5JBBORDoNiLVJUfu+y9604
	 3KWgHvaVYdkCQ==
Message-ID: <sashiko-outbox-287290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 09/12] ext2: protect dquot acquisition
 against freezing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye Bin" <yebin@huaweicloud.com>, "Jan Kara" <jack@suse.cz>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Chao
 Yu" <chao@kernel.org>, "Mark Fasheh" <mark@fasheh.com>, "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Dave
 Kleikamp" <shaggy@kernel.org>, "Hugh Dickins" <hughd@google.com>
Cc: "Ritesh Harjani" <ritesh.list@gmail.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Christoph Hellwig" <hch@infradead.org>, ocfs2-devel@lists.linux.dev, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>, "Heming
 Zhao" <heming.zhao@suse.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-ext4@vger.kernel.org, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261223115636.275396-10-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-10-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ext2: ext2_acquire_dquot() deadlocks with thaw_super() on quota
  queries
- [Medium] ext2: ext2_acquire_dquot() SB_FREEZE_FS still leaves dirty
  quota buffers
- [Low] ext2: inaccurate Fixes trailer citing 907f4554e252 instead of
  1e8b212fe5dc
--

commit 3bb5b5f402f6098a184ed71e73101d4b3856a6c7
Author: Ye Bin <yebin10@huawei.com>

> ext2: protect dquot acquisition against freezing
>
> Writable open reaches dquot_initialize() through dquot_file_open() without
> holding any superblock write (freeze) protection.  Quota acquisition may
> write the quota file through ext2_quota_write(), which can dirty quota fi=
le
> buffers after the filesystem reached SB_FREEZE_COMPLETE and violate the
> freeze snapshot.
>
> Add ext2-specific dquot_operations with ext2_acquire_dquot() that takes
> sb_start_intwrite() before dquot_acquire() takes dquot->dq_lock for
> non-read-only acquisitions, matching the freeze protection used by other
> write operations.  Read-only lookups do not write the quota file and skip
> the protection.
>
> Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility int=
o the filesystem")
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  At 907f4554e252 ("dquot:
move dquot initialization responsibility into the filesystem"), ext2 did
not support filesystem freezing yet.  Freezing support was added later, so
this should probably be:

  Fixes: 1e8b212fe5dc ("ext2: Implement freezing")

> diff --git a/fs/ext2/super.c b/fs/ext2/super.c
> index fa688e89ddf41..04dc5a846f7bd 100644
> --- a/fs/ext2/super.c
> +++ b/fs/ext2/super.c
> @@ -349,6 +349,35 @@ static struct dquot __rcu **ext2_get_dquots(struct i=
node *inode)
>  	return EXT2_I(inode)->i_dquot;
>  }
> =20
> +static int ext2_acquire_dquot(struct dquot *dquot, bool readonly)
> +{
> +	int ret;
> +
> +	if (readonly)
> +		return dquot_acquire(dquot, true);
> +
> +	/*
> +	 * Writable open can reach quota acquisition without freeze
> +	 * protection.  Take it before dq_lock so writing the quota file
> +	 * cannot race with freezing.
> +	 */
> +	sb_start_intwrite(dquot->dq_sb);
> +	ret =3D dquot_acquire(dquot, false);
> +	sb_end_intwrite(dquot->dq_sb);
> +	return ret;
> +}

[Severity: High]
Can this deadlock with thaw_super() when an unprivileged user runs
Q_XGETQUOTA on a frozen ext2 filesystem?

quotactl_cmd_write() returns 0 for Q_XGETQUOTA, so quotactl() holds
down_read(&sb->s_umount) without waiting for thaw.  dquot_get_dqblk()
still calls dqget() with readonly=3Dfalse, blocking in sb_start_intwrite()
while thaw_super() waits for down_write(&sb->s_umount):

CPU0                              CPU1
----                              ----
lock(SB_FREEZE_FS) [frozen]
                                  down_read(&sb->s_umount)
                                  sb_start_intwrite(sb)
down_write(&sb->s_umount)

 *** DEADLOCK ***

CPU0: thaw_super() -> super_lock(sb, SUPER_LOCK_EXCL)
CPU1: quotactl(Q_XGETQUOTA) -> dquot_get_dqblk() -> dqget() ->
      ext2_acquire_dquot()

The later commit "quota: use read-only dquot lookup for quota queries"
switches dquot_get_dqblk() and dquot_get_next_dqblk() to dqget_readonly(),
so ordering it before this patch would avoid a bisect regression and
prevent a deadlock if this patch is backported on its own.

[Severity: Medium]
Does taking only sb_start_intwrite() still allow a writable open to leave
dirty quota buffers and a dirty quota inode after SB_FREEZE_COMPLETE?

freeze_super() runs sync_filesystem() before locking SB_FREEZE_FS, so a
writable open that enters ext2_acquire_dquot() in that window is not
blocked:

CPU0                              CPU1
freeze_super()
  sync_filesystem(sb)
                                  dquot_file_open()
                                    ... -> ext2_acquire_dquot()
                                      sb_start_intwrite(sb)
                                      ext2_quota_write()
                                        mark_buffer_dirty()
                                        mark_inode_dirty()
                                      sb_end_intwrite(sb)
  sb->s_writers.frozen =3D SB_FREEZE_FS
  sb_wait_write(sb, SB_FREEZE_FS)
  ext2_freeze(sb)                 <-- does not sync inodes or bdev

Unlike journaled filesystems, ext2_freeze() never calls sync_inodes_sb()
or sync_blockdev().  This leaves an inconsistent freeze snapshot and lets
background writeback write to the frozen block device; flushing them in
ext2_freeze() or taking SB_FREEZE_WRITE on writable open closes the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D9
