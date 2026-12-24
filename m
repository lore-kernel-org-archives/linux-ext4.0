Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114519;
	b=vVYyOYmTm9NOQKJOYnBEKIMZBFXZqPuKSRHxcaDjBRLul4Mn56d+dBESwiwOFbBgJciD
	 rO/jB6HOeLA6DJhW5ytVpmDp0llRYf4XN18OIDYFHIqS5VZ0fXnwsJ4BOZN8O74pPzZza
	 ZPfg83id2zqRkHYotASYQQy6kORkABsy7NBu51FdJlm0Dt42a0DzaeTOpMjtI4MQdoBwM
	 yxwu2V/NFSREPKgxBGwBM1fgEleAjpjEAuL0gPCxRqDwiYRW5SzLUzfaZ9SkEsIL+1wwG
	 yr0XSu/Axr9nVwJHfQc/+54ZdZLsmzw3UqY0xxdONfwgshjxUZbwpIpZB6tu5DbQCbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lo3hR6e88PrFJkEkdCL3fitR1RAxc3Y3/WWDC94qW70=;
	b=zI13n3+xfbEPvxqXswtpMP3HFzOgP+ZoXoGnOZm3eJ+TtR7zyjQs1lti4T4/SlR37fOW
	 SOCNG2ctNoI5NPzowGvRExahHslzQ6mht0tm2GJJ8WGm76mPL791UR9ikocr/QIad+sFm
	 vZ6MdmLPNG55WoNi0X0+Udzh8ojfW2UUk2FQpviYqrPK8jzLk0Ln1qnFSoKLd/ndgJxUF
	 eq6usZKSJKDlSayNSIeib+PWXNnf671r5h83a3xJ5dMJrbb4mbq4ETYHEucPiqhGlYTcs
	 GlBqBfeMuRiQVaHqIYCktHzZV2ExUx3ms00onqw+w/+5uasqOOV0qFUHAljjSxouFMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U7H/x81N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDB5606A31F;
	Thu, 24 Dec 2026 12:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7H/x81N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B891F000D9;
	Thu, 24 Dec 2026 12:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114519;
	bh=lo3hR6e88PrFJkEkdCL3fitR1RAxc3Y3/WWDC94qW70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U7H/x81N2H7MsJ+ZXxaBEFVCXYcvR1Slu5CMAlGRCKV7xv7IEyyEi3XfekO9enXhm
	 4R0th7nMpWk6EBwrHBr2jkSxCagnfoGUvUXU/LybyJLd04+7/RurmQDE8m6v0mj5fm
	 KVPFiM5atXG2DFQTgHNHYyTf7ceBISRVwlelDZZBYE9L5b+wHst1wdCmsBd6ptIWxQ
	 lVtJ9bHTXrqcqM0/6otoqS6b4Xl3EJ0wCSB6ddMkNM05+7F8rGtJQc1Rm9qMLqXgJt
	 U85RDJrbsQJ91CRmK+JIlrtV3qLCKCDisgAKf+YFHCmPoopHbKYjNf/AbyujL5yidr
	 3kphONc0cpJUg==
Message-ID: <sashiko-outbox-287286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 05/12] f2fs: protect dquot acquisition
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
In-Reply-To: <20261223115636.275396-6-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-6-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:17 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] f2fs: shrinker deadlock via f2fs_delete_inode() calling
  f2fs_dquot_acquire()
- [High] f2fs: recursive sb_start_intwrite() via f2fs_truncate() in
  drop/delete inode
- [High] f2fs: unconditional sb_start_intwrite() in f2fs_dquot_acquire()
  deadlocks
- [Medium] f2fs: Q_XGETQUOTA deadlock before patch 10 in
  f2fs_dquot_acquire()
- [Medium] f2fs: cp_rwsem vs SB_FREEZE_FS lock inversion in setattr and
  setproject
- [Low] f2fs: f2fs_quota_read() sets SBI_QUOTA_NEED_REPAIR on readonly
  lookup errors
- [Low] f2fs: Fixes tag cites 2010 commit predating f2fs quota support
--

commit 6940034ea32c9b64d2cde3588ca11854e7220958
Author: Ye Bin <yebin10@huawei.com>

> f2fs: protect dquot acquisition against freezing
>
> Writable open reaches dquot_initialize() through dquot_file_open() without
> holding any superblock write (freeze) protection.  Quota acquisition may
> write the quota file through f2fs_quota_write(), which can dirty quota
> file pages after the filesystem reached SB_FREEZE_COMPLETE and violate
> the freeze snapshot.
>
> Take sb_start_intwrite() around the writable acquisition in
> f2fs_dquot_acquire() before taking quota_sem and dquot->dq_lock, matching
> the freeze protection used by other write operations.  Read-only lookups
> do not write the quota file and skip the protection.  Also do not mark the
> quota file as needing repair when a read-only lookup fails, since such a
> lookup cannot modify the quota file.
>
> Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility int=
o the filesystem")
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  907f4554e252 ("dquot: move
dquot initialization responsibility into the filesystem") is from 2010,
before f2fs existed in the kernel.

Quota support and the dquot_file_open() call in f2fs were added in
0abd675e97e6 ("f2fs: support plain user/group quota"), and
f2fs_dquot_acquire() itself was added in af033b2aa8a8 ("f2fs: guarantee
journalled quota data by checkpoint").  The Fixes tag should cite one of
those instead.

> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index f7f278354e352..7afc0f0238103 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -3730,11 +3730,20 @@ static int f2fs_dquot_acquire(struct dquot *dquot=
, bool readonly)
>  	struct f2fs_sb_info *sbi =3D F2FS_SB(dquot->dq_sb);
>  	int ret;
> =20
> +	/*
> +	 * Writable open can reach quota acquisition without freeze
> +	 * protection.  Take it before quota_sem and dq_lock so writing the
> +	 * quota file cannot race with freezing.
> +	 */
> +	if (!readonly)
> +		sb_start_intwrite(dquot->dq_sb);

[Severity: High]
Can calling sb_start_intwrite() unconditionally here reintroduce the
shrinker vs thaw_super() deadlock during inode eviction?

Commit ba900534f807 ("f2fs: don't get FREEZE lock in f2fs_evict_inode in
frozen fs") guarded sb_start_intwrite() in f2fs_delete_inode() with
SBI_IS_FREEZING, but f2fs_delete_inode() calls f2fs_dquot_initialize()
before that check:

fs/f2fs/inode.c:f2fs_delete_inode() {
    ...
	if (f2fs_dquot_initialize(inode))
		set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);
    ...
	if (!is_sbi_flag_set(sbi, SBI_IS_FREEZING)) {
		sb_start_intwrite(inode->i_sb);
		freeze_protected =3D true;
	}
    ...
}

When memory reclaim evicts an unlinked inode that needs dquot
initialization on a frozen filesystem, super_cache_scan() holds
sb->s_umount for read while f2fs_dquot_acquire() blocks on SB_FREEZE_FS:

CPU0                              CPU1
----                              ----
lock(&sb->s_writers[SB_FREEZE_FS])
                                  lock(&sb->s_umount)
lock(&sb->s_umount)
                                  lock(&sb->s_writers[SB_FREEZE_FS])

 *** DEADLOCK ***

CPU0: freeze_super() ... thaw_super() -> super_lock(sb, SUPER_LOCK_EXCL)
CPU1: super_cache_scan() -> ... -> f2fs_delete_inode() ->
      f2fs_dquot_initialize() -> f2fs_dquot_acquire()

This permanently wedges the frozen filesystem and hangs reclaim and thaw.

[Severity: High]
Can this recurse on SB_FREEZE_FS and self-deadlock when called from
f2fs_drop_inode() or f2fs_delete_inode()?

f2fs_drop_inode() acquires sb_start_intwrite() and then calls
f2fs_truncate(), which calls f2fs_dquot_initialize() ->
f2fs_dquot_acquire() -> sb_start_intwrite().  f2fs_delete_inode() hits the
same nesting via f2fs_truncate() if its earlier f2fs_dquot_initialize()
fails.

Because SB_FREEZE_FS is a non-recursive percpu_rw_semaphore, lockdep flags
this immediately and a concurrent freeze_super() turns it into a permanent
self-deadlock:

CPU0                              CPU1
f2fs_drop_inode()
  sb_start_intwrite()
                                  freeze_super()
                                    sb_wait_write(..., SB_FREEZE_FS)
  f2fs_truncate()
    f2fs_dquot_initialize()
      f2fs_dquot_acquire()
        sb_start_intwrite()  <-- deadlocks waiting for CPU1

[Severity: High]
Should freeze protection be taken at the unprotected open entry point
(dquot_file_open() or f2fs_file_open() with SB_FREEZE_WRITE) instead of
inside the low-level f2fs_dquot_acquire() callback?

Aside from the eviction, recursion, and lock-ordering regressions above,
using SB_FREEZE_FS here races with freeze_super() because freeze_super()
runs sync_filesystem() before waiting on SB_FREEZE_FS:

CPU0                              CPU1
freeze_super()
  sync_filesystem(sb)
                                  dquot_file_open()
                                    f2fs_dquot_acquire()
                                      sb_start_intwrite()
                                      f2fs_quota_write()
                                        set SBI_IS_DIRTY
                                      sb_end_intwrite()
  sb_wait_write(..., SB_FREEZE_FS)
  f2fs_freeze()
    is_sbi_flag_set(SBI_IS_DIRTY)  <-- returns -EINVAL

Taking SB_FREEZE_WRITE in the open path drains writable opens before
sync_filesystem() and avoids both this -EINVAL freeze failure and the
f2fs_dquot_acquire() locking regressions.

[Severity: Medium]
Does taking sb_start_intwrite() here introduce an unprivileged ABBA
deadlock with thaw_super() via Q_XGETQUOTA at this point in the series?

quotactl_cmd_write() returns 0 for Q_XGETQUOTA and Q_XGETNEXTQUOTA, so
quotactl_fd() takes down_read_killable(&sb->s_umount) without
mnt_want_write().  At this commit, dquot_get_dqblk() still calls dqget()
with readonly=3Dfalse, so an unprivileged user querying their own quota on a
frozen filesystem blocks uninterruptibly on SB_FREEZE_FS while holding
sb->s_umount:

CPU0                              CPU1
----                              ----
lock(&sb->s_writers[SB_FREEZE_FS])
                                  lock(&sb->s_umount)
lock(&sb->s_umount)
                                  lock(&sb->s_writers[SB_FREEZE_FS])

 *** DEADLOCK ***

CPU0: freeze_super() ... thaw_super() -> super_lock(sb, SUPER_LOCK_EXCL)
CPU1: quotactl_fd() -> do_quotactl() -> dquot_get_dqblk() -> dqget() ->
      f2fs_dquot_acquire()

This is resolved later in the series by commit "quota: use read-only dquot
lookup for quota queries", so ordering this patch after that commit would
preserve bisectability.

[Severity: Medium]
Does this invert the lock order between sbi->cp_rwsem and SB_FREEZE_FS in
f2fs_setattr() and f2fs_ioc_setproject()?

Both f2fs_setattr() (via dquot_transfer()) and f2fs_ioc_setproject() (via
f2fs_transfer_project_quota()) hold f2fs_lock_op() (sbi->cp_rwsem read)
across dqget() -> f2fs_dquot_acquire() -> sb_start_intwrite(), while
f2fs_freeze() and f2fs_delete_inode() take SB_FREEZE_FS before cp_rwsem:

CPU0                              CPU1
----                              ----
lock(&sbi->cp_rwsem)
                                  lock(&sb->s_writers[SB_FREEZE_FS])
lock(&sb->s_writers[SB_FREEZE_FS])
                                  lock(&sbi->cp_rwsem)

 *** DEADLOCK ***

CPU0: f2fs_setattr() -> f2fs_lock_op() -> dquot_transfer() ->
      f2fs_dquot_acquire() -> sb_start_intwrite()
CPU1: freeze_super() -> f2fs_freeze() -> f2fs_flush_ckpt_thread() ->
      f2fs_write_checkpoint() -> f2fs_lock_all()

Even though VFS callers of setattr hold SB_FREEZE_WRITE, this triggers a
deterministic lockdep circular locking dependency splat when transferring
an inode to an uncached quota ID.

>  	f2fs_down_read(&sbi->quota_sem);
>  	ret =3D dquot_acquire(dquot, readonly);
> -	if (ret < 0)
> +	if (ret < 0 && !readonly)
>  		set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);

[Severity: Low]
Is checking !readonly here sufficient to avoid setting
SBI_QUOTA_NEED_REPAIR on failed read-only quota lookups?

dquot_acquire(dquot, true) reads the quota file through f2fs_quota_read(),
which still unconditionally sets SBI_QUOTA_NEED_REPAIR on any non-ENOMEM
folio read error:

fs/f2fs/super.c:f2fs_quota_read() {
    ...
		if (IS_ERR(folio)) {
			if (PTR_ERR(folio) =3D=3D -ENOMEM) {
				memalloc_retry_wait(GFP_NOFS);
				goto repeat;
			}
			set_sbi_flag(F2FS_SB(sb), SBI_QUOTA_NEED_REPAIR);
			return PTR_ERR(folio);
		}
    ...
}

A read-only lookup that hits an I/O error will therefore still mark the
quota file as needing repair and cause later checkpoints to skip quota
flushing and set CP_QUOTA_NEED_FSCK_FLAG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D5
