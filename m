Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114514;
	b=Ccxj+gzFR7HnmG5EPV3HUrIio23SizSxT7IKo9q+OSVfpvP6TZCXllJgy5KmuGG9MDfV
	 rQB3Clw1MsS0EwqJihTBtrLIOALgNc8sb594mPb9Bdm9fZxBYQZAy45EM5Qy9QDOm8Ky9
	 EIW7W2gGrEvBZKxVjza7QtnlqC5pzq8utR9WUep7JgGAXZenRNrxawOWTvRPjNo4LACz2
	 JlhOMHMXrvHM1ranCO2f1LnODY/fuWSBI34Q9Wrvqa6wz0wBnL1/sV3yNYOpV6CGRbzic
	 ZfrrbXUBQAnBTmTgzM01wbybtVMrK+NK2aGkIGQgFfmzyHIFHugYqv6ALxZAKAV5HDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rVZu9cR7Z4UThaoSA1xQVTH2jxadNNDjGvGtPLP5kCI=;
	b=0jtKOh7LqZtOCsLURXwES1/Rdt+bDbl7GM3UAGXN0Mh3OaPaxiz9m18qQV8PkeRSaQPQ
	 hFXqHp23ORBWDPeFq9jOB8ZLpCIkrPnS0Nrp3R63164X0wdNfqqnS+4CwvrBjRmX7nZ7l
	 c3NJwwgseZ0B+DX14p92mJWHodWgQIArowD5tbhsuuNF7BzfyMJl34VT73OFICAdgEsug
	 ZFf5VYQe/N8VjXjsbtikr7jSh2fqtx7xz8drr4RHZyrodCkfYLRu1r34eyXnWM3fXGgta
	 ymCc/nhltpZM3ImsnUS1+XfRhwbgHHHP5XI52+xXp6EBVFiYOkMQmOrsxg3er3Tqo0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T1n/WZ2I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CB8606A31A;
	Thu, 24 Dec 2026 12:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1n/WZ2I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC0A1F000D9;
	Thu, 24 Dec 2026 12:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114513;
	bh=rVZu9cR7Z4UThaoSA1xQVTH2jxadNNDjGvGtPLP5kCI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T1n/WZ2Ijs2gpY3riHLnLAuAbjEpWvEMxBumsL5HGMwaMVu3cssB2gC7sUEpuHeQc
	 3t592LAGt1D+oQ8vz3NNouYD0E7hoN8HqmVbzODUbsV9txuL3Fp8QuikAvK4LiPZ6j
	 t9vtA6nKaKLNHDE/LbcRbxiIJyvmtN7ZOy4Mu4IUTvhckV/3xKtJM/zQRev1eLNX4I
	 AadiKcsi7QUXkw/vWrIfI9x6sv2tr8uYWWbHA9S1No5nOIxDT/nMcVIC2uMDzsB9HL
	 HDtSqwU3s33tCXwOhFQtKg5TCjWyva7cf3BeSRxzd1W16QD21jh7L+WdcyYOrNV7QC
	 uWJR25UpSVPWg==
Message-ID: <sashiko-outbox-287282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 01/12] quota: pass read-only flag to
 ->acquire_dquot()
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
In-Reply-To: <20261223115636.275396-2-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-2-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] f2fs: f2fs_dquot_acquire() holds quota_sem during read-only
  lookups
- [Low] quota: stale acquire_dquot prototype in
  Documentation/filesystems/locking.rst
- [Low] quota: dqget_readonly() bypasses fast path on already-read
  inactive dquots
--

commit 1fb8602e860f67d32d726db4d3de7f8369710df1
Author: Ye Bin <yebin10@huawei.com>

quota: pass read-only flag to ->acquire_dquot()

This commit adds a read-only flag to struct dquot_operations::acquire_dquot
and dquot_acquire(), introduces dqget_readonly() on top of a factored
__dqget() helper, and updates the ext4, f2fs, ocfs2, and shmem
implementations to match the new signature.

[Severity: Medium]
In fs/f2fs/super.c (f2fs_dquot_acquire(), around line 3728), should
sbi->quota_sem be skipped when readonly is true?

In f2fs, sbi->quota_sem is not a reader/writer exclusion lock between quota
readers and writers; its purpose is to signal in-flight quota updates to
checkpoint.  Both __need_flush_quota() (fs/f2fs/checkpoint.c, line 1509)
and __quota_flush_pending() (fs/f2fs/checkpoint.c, line 1538) call
f2fs_down_write_trylock(&sbi->quota_sem) and treat any active reader as a
pending quota modification.

When a read-only lookup holds sbi->quota_sem across disk I/O in
f2fs_quota_read() during a concurrent checkpoint (such as freeze_super()
running alongside statfs() on a project-quota directory):

CPU0                              CPU1
f2fs_dquot_acquire(dquot, true)
  f2fs_down_read(&sbi->quota_sem)
  dquot_acquire(dquot, true)
    f2fs_quota_read() (sleeps)    f2fs_write_checkpoint()
                                    block_operations()
                                      __need_flush_quota()
                                        down_write_trylock(quota_sem) -> fa=
lse
                                      f2fs_do_quota_sync() (returns fast)
                                      ... (8 retries) ...
                                      set SBI_QUOTA_SKIP_FLUSH  <-- triggers
                                    update_ckpt_flags()
                                      set CP_QUOTA_NEED_FSCK_FLAG

Because f2fs_do_quota_sync() also takes sbi->quota_sem for reading and
returns immediately when nothing is dirty, block_operations() can exhaust
DEFAULT_RETRY_QUOTA_FLUSH_COUNT (fs/f2fs/checkpoint.c, line 1565) while the
read is still in flight and persist CP_QUOTA_NEED_FSCK_FLAG into the
on-disk checkpoint (fs/f2fs/checkpoint.c, line 1722).  If a frozen snapshot
is mounted or the system crashes before a clean checkpoint clears it,
f2fs_quota_on_mount() (fs/f2fs/super.c, line 3383) and f2fs_enable_quotas()
(fs/f2fs/super.c, line 3466) refuse to load quotas until fsck.f2fs is run.

Like ext4_acquire_dquot(), f2fs_dquot_acquire() could return
dquot_acquire(dquot, true) directly when readonly is true without taking
sbi->quota_sem.

[Severity: Low]
In fs/quota/dquot.c (__dqget(), line 1033, and dquot_acquire(), line 490),
does checking only !dquot_active(dquot) cause repeated dqget_readonly()
calls on an already-read inactive dquot to bypass the fast path?

Because dquot_acquire(dquot, true) sets DQ_READ_B without setting
DQ_ACTIVE_B, every subsequent read-only lookup on that cached dquot still
calls into ->acquire_dquot().  Inside dquot_acquire(), it locks
dquot->dq_lock a second time after wait_on_dquot() and unconditionally
executes smp_mb__before_atomic() and set_bit(DQ_READ_B, &dquot->dq_flags)
outside the !test_bit(DQ_READ_B, &dquot->dq_flags) branch, dirtying the
dq_flags cacheline on each lookup.

Since DQ_READ_B is only set by dquot_acquire() (not by ocfs2 or shmem),
skipping ->acquire_dquot() in __dqget() when readonly && test_bit(DQ_READ_B,
&dquot->dq_flags) and moving set_bit(DQ_READ_B, ...) inside the
!test_bit(DQ_READ_B, ...) check would avoid this overhead without affecting
clustered filesystems.

[Severity: Low]
In include/linux/quota.h (struct dquot_operations, line 328), acquire_dquot
now takes a bool readonly parameter, but Documentation/filesystems/locking.=
rst
(dquot_operations, line 551) still lists the old single-argument prototype.
Should the locking documentation be updated to match?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D1
