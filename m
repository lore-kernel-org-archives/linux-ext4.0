Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114526;
	b=Ayam2lKAmCTM5i6KrfYsJplWR/05xT79ViAmzkIipX/iEDNeXF+Ra8ttT4vZmb3UtNXc
	 Fz2Z/0mFEl1omR0fdmvmDzxLbi139hY1AcCA3GS2Js/mYEuQNQCYAA/BvXTb0wNI7ai4L
	 nlpOpLCZj+qTXFqxqvoI5ZUq5U08Zmm0+9v/eWFl0IprMbJZnxVd5WCr0oXNYncvpqxKB
	 7HAVo97+d7/kgFNX8h/w1bgGG7ulfsmtHBsNDna78QP0IOsl0aqzvEX9+fCcW8/bILVBX
	 x82dSAANf/oQPIugj618qHiB/Plow2oyUY+2LW32Y28ORpM2VQ5omStQ3VhInw/lG6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8rydh+8Mk8/dAbmlXK+NoR0MnmORBlMgZd6HXQ1SfX0=;
	b=Ryt+3dfKKfnXfwTWKF22vY7eSr4aEmZEp9lPD04ocMZtXEybPMDov1Zcgva33gMsZFW1
	 rFo/M1cSmAfMya1TFB34TNRb1TSKxPWZVEKztPw3qWkUASk8hVbJBlFfHzQN/5JIA5MVz
	 Izrmjm55IuEgQVP1V/QPy8h52FyFUL3ypfBYwzPa0rF1rYgDietR/LMgU/pHOiai5tnnq
	 FqJD7pLKpzDRfdRNvEG1gzTLNBkfs+UKWdt/zb3mYYEcDfiUdBw0iDFhh/jPpNhg1Svcb
	 D4jn3UX5uKzLR72PE7FEZBvWNSoeaObuY/0rH5VRhWE1Z2Xwxoa4YSPP/UwLxZLnT6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JagDZrSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222AB606A31A;
	Thu, 24 Dec 2026 12:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JagDZrSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0686E1F000D9;
	Thu, 24 Dec 2026 12:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114526;
	bh=8rydh+8Mk8/dAbmlXK+NoR0MnmORBlMgZd6HXQ1SfX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JagDZrSwfRoK2068NKp6ZT+Oz5tCJKxVd6ldKTPYYnbLZLqVhnxrh/gvSMCKfKYE5
	 sAdG3ZjNyxuz6yJSR1AovX7fWfpUqI+UvvHz7vA1o9D2P9DOGkBhKa+6oqhoPaooSr
	 bk9AkA7WJFDbzk1wmEjJ5s6s/zJYXuJXCmYY84livodPXeUmNW+WFTgPGfet1glxv+
	 b5VEmuw/EErVf1PPRLP01+bTtLET0Ti7Xo3Wxqr2+hvcExaxT7g+aH/5k+tD+XtgtJ
	 hRp4ouMV2OuQkCw60TH1LjHIgDhWPPiJuwj4GBVgd+1ohPQ0GvcKxte19iOB1T2HOZ
	 vyenXt/bCZjsQ==
Message-ID: <sashiko-outbox-287291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 10/12] quota: use read-only dquot lookup
 for quota queries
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
In-Reply-To: <20261223115636.275396-11-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-11-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] ocfs2: ocfs2_acquire_dquot() readonly race zeroes dq_off on
  active dquot
- [High] ocfs2: readonly quota queries trigger ip_alloc_sem EBUSY and
  worker spin
- [Medium] ocfs2: qtree_read_dquot() byte count triggers ML_ERROR on
  readonly query
- [Medium] shmem: readonly quota queries take exclusive dqio_sem write
  lock
- [Medium] quota: readonly queries re-enter acquire_dquot() causing f2fs
  CP retries
--

commit 812bee58fb3582dbe3cbd2013a23d275171f9f72
Author: Ye Bin <yebin10@huawei.com>

quota: use read-only dquot lookup for quota queries

This commit switches dquot_get_dqblk() and dquot_get_next_dqblk() from
dqget() to dqget_readonly(), and classifies Q_GETQUOTA and Q_GETNEXTQUOTA
as read-only commands in quotactl_cmd_write().

> diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
> index 9be4206c9271a..6c59839243052 100644
> --- a/fs/quota/dquot.c
> +++ b/fs/quota/dquot.c
> @@ -2705,7 +2705,12 @@ int dquot_get_dqblk(struct super_block *sb, struct=
 kqid qid,
>  {
>  	struct dquot *dquot;
> =20
> -	dquot =3D dqget(sb, qid);
> +	/*
> +	 * Queries are read-only operations and may be issued while the
> +	 * filesystem is frozen and s_umount is held for reading (quotactl
> +	 * holds it), so they must not instantiate the dquot on disk.
> +	 */
> +	dquot =3D dqget_readonly(sb, qid);
>  	if (IS_ERR(dquot))
>  		return PTR_ERR(dquot);
>  	do_get_dqblk(dquot, di);

[Severity: Critical]
Can switching dquot_get_dqblk() to dqget_readonly() let an unprivileged
Q_GETQUOTA race with a writable dqget() and corrupt the OCFS2 global quota
file?

__dqget() drops dq_lock before testing !dquot_active(dquot), and
ocfs2_acquire_dquot() does not recheck dquot_active(dquot) after taking
dq_lock:

CPU0 (dqget)                      CPU1 (dqget_readonly)
__dqget()                         __dqget()
  !dquot_active(dquot)              !dquot_active(dquot)
  ocfs2_acquire_dquot(..., false)   ocfs2_acquire_dquot(..., true)
    mutex_lock(&dquot->dq_lock)       mutex_lock(&dquot->dq_lock)
    ... set dq_off, DQ_ACTIVE_B
    mutex_unlock(&dquot->dq_lock)
                                      /* no dquot_active() recheck */
                                      dquot->dq_off =3D 0;
                                      qtree_read_dquot(..., dquot);
                                      dquot->dq_off =3D 0;
                                        <-- zeroes live dq_off

That overwrites live dq_dqb and dq_use_count and leaves dq_off zeroed on
an active dquot.  On the next sync or release, __ocfs2_sync_dquot() reads
byte offset 0 (the global quota header) instead of a dqblk entry and calls
qtree_write_dquot() with dq_off =3D=3D 0, corrupting the on-disk quota tree.

Rechecking dquot_active(dquot) under dq_lock in ocfs2_acquire_dquot()
would prevent this.

[Severity: High]
Does looping Q_GETQUOTA on an inactive OCFS2 dquot cause concurrent quota
operations to fail with -EBUSY and spin quota_release_workfn()?

Because dqget_readonly() leaves DQ_ACTIVE_B clear, every query re-enters
ocfs2_acquire_dquot(..., true) -> ocfs2_lock_global_qf(info, 0), holding
down_read(&ip_alloc_sem) across qtree_read_dquot() I/O.  Meanwhile,
ocfs2_lock_global_qf(info, 1) uses down_write_trylock(&ip_alloc_sem) and
fails immediately with -EBUSY.

An unprivileged user querying their own inactive UID can therefore fail
other users' file creations and quota syncs with -EBUSY.  When
ocfs2_release_dquot() hits -EBUSY, it leaves DQ_ACTIVE_B set, so
quota_release_workfn() spins via goto restart retrying the same dquot.

[Severity: Medium]
Will ocfs2_acquire_dquot() log an unratelimited ML_ERROR ("status =3D 88")
on every readonly query of an existing inactive OCFS2 dquot?

On success, qtree_read_dquot() returns info->dqi_entry_size (88) instead
of 0.  The readonly branch of ocfs2_acquire_dquot() leaves that positive
value in status and jumps to out:, where if (status) mlog_errno(status)
logs it as an error.

Because DQ_ACTIVE_B remains unset, routine quota queries such as repquota
or repeated unprivileged Q_GETQUOTA calls flood the kernel log.

[Severity: Medium]
Does leaving DQ_ACTIVE_B clear in dqget_readonly() cause every query of an
inactive tmpfs dquot to take the exclusive dqopt->dqio_sem write lock?

Previously dqget() activated the dquot so repeated queries bypassed
shmem_acquire_dquot().  Now every query re-enters shmem_acquire_dquot()
and unconditionally calls down_write(&dqopt->dqio_sem) to walk the
rb-tree even though the readonly path only reads.

This serializes quota queries across the entire tmpfs superblock and
stalls shmem_get_next_id() and dquot acquire/release paths.  Taking
down_read(&dqopt->dqio_sem) on the readonly path would avoid this.

[Severity: Medium]
Can repeated readonly queries on an already-read inactive dquot trigger
spurious f2fs checkpoint retries?

Because __dqget() only checks !dquot_active(dquot) and dquot_acquire()
leaves DQ_ACTIVE_B clear for readonly lookups, every query re-enters
f2fs_dquot_acquire() and takes f2fs_down_read(&sbi->quota_sem).

During a checkpoint, __need_flush_quota() and __quota_flush_pending()
call f2fs_down_write_trylock(&sbi->quota_sem), so read contention forces
block_operations() to unlock, run spurious quota/inode syncs, and retry.

Across ext2, ext4, f2fs, and jfs, re-entering dquot_acquire(..., true)
when DQ_READ_B is already set also re-acquires dq_lock and runs
smp_mb__before_atomic() plus set_bit(DQ_READ_B, &dquot->dq_flags),
serializing concurrent readers and bouncing the dq_flags cacheline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D10
