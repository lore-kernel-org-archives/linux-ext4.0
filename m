Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114523;
	b=eXw682bxnOAHNl0oQWpSsrFndc4SqhTlanWE/trIkiGKXoLJU9SHV8tks/mcK46HuuB1
	 jTa7DJvVgJeBXrJEDOZhC8K+RxzaCFibBzwHj953oKFJXq2Fu9HoACCdRvNI+iysa0Wmu
	 i2xTz30eX88DO6cW0nSvz2FJ+WfIDdQX+02O4qR1rbAqCZMl1kTo/vi7eWHipaW1QoVlt
	 hvNPwFFbo+1U2jFsRAU2DKaChEMw8n3lKo4RXyWt82xApCJ1G16Jq/wGeOQ9zOlsXkDTt
	 y7+A+Ty92FttvYW9tqOgJwSDV5edZojn+JHlPKpXjVNvKJz4FybXIM9a1fU559ShfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3JTz2rVzGHVoGqGR/Aca4uXiAxCDLP0pVhE4lMEVN+o=;
	b=mxpXtr5yjfg6ACM8GEHStfYL1OJRrqvY0UtVNrpPjrZLVW5U8d1Ktjs8m08PFg2GhmtJ
	 euqnsJYs02MOGlkS7P0t02Cvqfi759X4298HutFVyjOnzEyr2DYWvbaxF5Pcar4WcPKX+
	 sLhupBD9rALib1ya3qnkKswBWNNh1RrHp7JiPiKBJG/DCjlU1nbQpeO8HZV7z3VLKwIX8
	 VgTDA13hVnLPUJRiGCIgi6oka3oE0okMaA59XOvHMLBgYj+bQ/AgZ8Ixdckb0pPlTOYfG
	 lUayd29+OmB8RRwAnPg7Bo3GwXZ/bfjm++jQUTb6G173P/dcBkn1cSxl8ZFyRxAUF2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzpYB57z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFCD606A31A;
	Thu, 24 Dec 2026 12:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzpYB57z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7F51F000DA;
	Thu, 24 Dec 2026 12:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114523;
	bh=3JTz2rVzGHVoGqGR/Aca4uXiAxCDLP0pVhE4lMEVN+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PzpYB57zrGh8a9vJLBb1TbqSyKxvUvZFQsxJXspSqLVdSI8hY1swbL+OgfhW/hUD8
	 +faN/eJXaq6LNxIz0G0QwpFlpdBLg9K86iMHE+OuG1NZ6MmnITWaJfLRPz+jHb3b8c
	 pEqTQfoX6Ta2D0AFJEhJCjSq9FMzDQ5+uGWtLioKoK9Ux0scXIvhpuA0t4GA2auM77
	 lOGFcL4kkHNu759E7+5RIJkoXggF90a3MkekgI6V22XoXhosoGM7lEiwRTMtlMRx8Z
	 QmEaK7KlF1r5MuNJQJst9l6QQAQx97lkuIxNBUPr4tZPkgmD1oG9ijd+lspWtzjckS
	 GoKZu/OD2mkYQ==
Message-ID: <sashiko-outbox-287289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 08/12] jfs: protect dquot acquisition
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
In-Reply-To: <20261223115636.275396-9-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-9-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] jfs: deadlock on Q_XGETQUOTA/Q_XGETNEXTQUOTA on frozen fs
  before patch 10
- [Medium] jfs: sb_start_intwrite() in jfs_acquire_dquot() inverts
  i_rwsem and rdwrlock
- [Low] jfs: Fixes trailer cites 907f4554e252 instead of 115ff50bade0
--

commit f1e35b32ca122ef7fe861eecd5f8e9caba553c44
Author: Ye Bin <yebin10@huawei.com>

> jfs: protect dquot acquisition against freezing
>
> Writable quota acquisition may need to extend the quota file.
> jfs_quota_write() calls jfs_get_block(..., create=3D1), which for a new
> quota entry enters extAlloc() -> txBeginAnon().  txBeginAnon() sleeps on
> log->syncwait while log_QUIESCE is set by jfs_freeze() until
> jfs_unfreeze() clears it, and the acquisition path already holds
> dquot->dq_lock and dqio_sem at that point.
>
> A read-only quota query on a frozen filesystem holds s_umount for reading
> and waits for dq_lock/dqio_sem, while thaw_super() needs s_umount for
> writing, so the blocked quota acquisition and thaw_super() deadlock.
>
> Protect non-read-only quota acquisition with sb_start_intwrite() before
> dquot_acquire() takes dq_lock, matching the freeze protection added to
> ext4.  If the filesystem is already frozen, the task now blocks before
> taking any quota locks; otherwise freeze_super() waits for the acquisition
> to finish before calling jfs_freeze() and setting log_QUIESCE.  Read-only
> lookups skip the protection as they do not write the quota file.
>
> Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility int=
o the filesystem")
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

907f4554e252 ("dquot: move dquot initialization responsibility into the
filesystem") only moved existing vfs_dq_init() calls into filesystem
methods.  The jfs_quota_write() path into extAlloc() -> txBeginAnon() was
introduced earlier, so this should be:

  Fixes: 115ff50bade0 ("JFS: Quota support broken, no quota_read and quota_=
write")

> diff --git a/fs/jfs/super.c b/fs/jfs/super.c
> index e7b43c2860a33..176b32ed66a0a 100644
> --- a/fs/jfs/super.c
> +++ b/fs/jfs/super.c

[ ... ]

> @@ -821,6 +824,36 @@ static struct dquot __rcu **jfs_get_dquots(struct in=
ode *inode)
>  	return JFS_IP(inode)->i_dquot;
>  }
> =20
> +static int jfs_acquire_dquot(struct dquot *dquot, bool readonly)
> +{
> +	int ret;
> +
> +	if (readonly)
> +		return dquot_acquire(dquot, true);
> +
> +	/*
> +	 * Quota acquisition may extend the quota file and start a JFS
> +	 * anonymous transaction in extAlloc().  Take freeze protection
> +	 * before dq_lock so we either finish before jfs_freeze() sets
> +	 * log_QUIESCE or block before holding any quota locks.
> +	 */
> +	sb_start_intwrite(dquot->dq_sb);
> +	ret =3D dquot_acquire(dquot, false);
> +	sb_end_intwrite(dquot->dq_sb);
> +	return ret;
> +}

[Severity: High]
Can this cause an ABBA deadlock between s_umount and SB_FREEZE_FS on a
frozen filesystem?

At this point in the series, dquot_get_dqblk() and dquot_get_next_dqblk()
still call dqget() with readonly set to false.  Because quotactl_cmd_write()
returns 0 for Q_XGETQUOTA and Q_XGETNEXTQUOTA, quotactl() holds s_umount for
reading without waiting for thaw and blocks in sb_start_intwrite():

CPU0                              CPU1
----                              ----
lock(&sb->s_umount)
                                  lock(sb_internal)
lock(sb_internal)
                                  lock(&sb->s_umount)

 *** DEADLOCK ***

CPU0: quotactl(Q_XGETQUOTA) -> dquot_get_dqblk() -> dqget() ->
      jfs_acquire_dquot() -> sb_start_intwrite()
CPU1: freeze_super() [holds sb_internal] ...
      thaw_super() -> super_lock(sb, SUPER_LOCK_EXCL)

An unprivileged user can trigger Q_XGETQUOTA for their own UID or GID on a
frozen JFS mount, wedging thaw_super() and any later s_umount lockers until
reboot.  This is also a regression for already-allocated on-disk dquots that
previously succeeded without calling commit_dqblk().

Later commit "quota: use read-only dquot lookup for quota queries" switches
these queries to dqget_readonly(), so ordering that patch before this one
would avoid breaking bisect and stable backports.

[Severity: Medium]
Does taking sb_start_intwrite() here invert lock ordering with both the
regular-file i_rwsem class and JFS_IP(inode)->rdwrlock under CONFIG_LOCKDEP?

Inside sb_start_intwrite(), jfs_quota_write() takes inode_lock() on the
quota inode (sharing &jfs_fs_type.i_mutex_key) and calls jfs_get_block()
under IWRITE_LOCK(ip, RDWRLOCK_NORMAL).  Meanwhile jfs_rename() calls
dquot_initialize(new_ip) while holding both locks on new_ip:

CPU0                              CPU1
----                              ----
lock(sb_internal)
                                  lock(&jfs_fs_type.i_mutex_key)
                                  lock(&jfs_ip->rdwrlock)
lock(&jfs_fs_type.i_mutex_key)
lock(&jfs_ip->rdwrlock)
                                  lock(sb_internal)

 *** DEADLOCK ***

CPU0: jfs_open() -> dquot_file_open() -> jfs_acquire_dquot() ->
      jfs_quota_write() -> inode_lock() -> jfs_get_block()
CPU1: vfs_rename() -> jfs_rename() -> IWRITE_LOCK(new_ip) ->
      dquot_initialize() -> jfs_acquire_dquot() -> sb_start_intwrite()

jfs_setattr() hits the same i_rwsem inversion via notify_change().  While
VFS holds SB_FREEZE_WRITE across these operations so this does not deadlock
at runtime, normal quota workloads will trigger lockdep circular locking
splats.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D8
