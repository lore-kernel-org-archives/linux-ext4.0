Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114522;
	b=MtQbe0Fwuh1NsgKOjYsajTm7SuW3lahaBAC3mO2XM6DEHzyiq5M4MrQ2XM1lqSXqd5D9
	 Du8YlBoSjlY9qFpV2WNhjJTf4CSAnG6A5lGUYbMGTL4hnBglouN6EgwqHBwuybHKoQTy9
	 rUZ2BoFnklA1ZsinvnneYHw7x9MsDwBgGN/Kfvudn+1rbzgSiLUxvOm0Nx3mbqxzK0u3n
	 QSWf3qwTNs7d6M+67pfuRDB6enKcMd5ziDjCmyzS/MNEa4dA/b5RFK17QqZ/Pv9lGv1pL
	 tbgH7ojk/8YSGxPOE2xOTEARYRwZ6TkVX5I3SaURmsVDOomAvnUkM1nivWyYS5glTlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hzf5i4Hsmk1zH+wNAmHo8RxycqqBBcUuPWzlxuw8M5I=;
	b=g0xMho5Y4nKrBhwGQqHLcJLUPTjnujOKw7XNtI3io4jHSUfYsWwp3XGZhQckAsPi3UGb
	 grIDEKI3uqN55F1GGNxSRn9kdHODiiaMDSkg0hi+d9nKpRp9ZNOCxJXeWuZFwP6ec+QrT
	 p9nS3KvZK80g2TkWrpk5mFMQ7g4veqbdGFMMPTAwoQL8VTbqZ3O6mN99OqN29iy8le1/k
	 AE8yuqWOspyeFt6ut5t6+OdX2yXnFHy1eMByRtnmiNYiXzf0h5nYXE6XsaPLg+qk7JHWo
	 Yn+rFHEWGy44YJtopJi33W1Rv05HjEbnHyjN9sEHRg9K0QCTh7zHsS0p1ClixTcVBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLjlw1OK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C57606A31A;
	Thu, 24 Dec 2026 12:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLjlw1OK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812DD1F000DA;
	Thu, 24 Dec 2026 12:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114521;
	bh=hzf5i4Hsmk1zH+wNAmHo8RxycqqBBcUuPWzlxuw8M5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LLjlw1OKHSjLg7rguVs9ou3xo8BuqaP9mALJR8SvgxTcAnrx5pkBvn/uln53hi7MD
	 AlAACDAgCk6QL731Mw++Kb424ZjYFOSSUFLcjcebc2aEx+BdpEapRofHKLNkvyWast
	 enDGhm9Ki6cLD2lZYzFsPF4J+bhsL3Dzr51xR/Pm617TFHlnNOAUk0ouvXEzGRlDJp
	 DZ229uUEiPHCmT7TH2X29AFTK+S7qzyzRl3VsC4WffKdgnvZf+ASW6mlAW5HofL+es
	 AaUjBjoMpcOLbuJ7pdyji3dKIV2LzjLdx4IB5PyXXATYaHN0csrRNWQQeive0avkVc
	 RCufQq/pRgu0w==
Message-ID: <sashiko-outbox-287288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 07/12] ocfs2: support read-only dquot
 lookup in ->acquire_dquot()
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
In-Reply-To: <20261223115636.275396-8-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-8-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:19 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ocfs2: racing readonly ocfs2_acquire_dquot() zeroes dq_off on
  active dquot
- [High] ocfs2: readonly ocfs2_acquire_dquot() returns positive status
  to mlog_errno()
- [High] ocfs2: stale DQ_FAKE_B from readonly lookup bypasses quota
  enforcement
- [High] ocfs2: missing memalloc_nofs_save() in ocfs2_acquire_dquot()
- [Medium] ocfs2: stale dq_use_count from readonly lookup leaks global
  quota entry
--

commit 540023bb1b0057030de77865261fbcf35182b41d
Author: Ye Bin <yebin10@huawei.com>

ocfs2: support read-only dquot lookup in ->acquire_dquot()

This commit implements the read-only lookup path in ocfs2_acquire_dquot()
by reading the global quota entry under shared locks without updating the
on-disk use count or instantiating local quota state, and resetting dq_off
before and after the read.

> diff --git a/fs/ocfs2/quota_global.c b/fs/ocfs2/quota_global.c
> index 3ac33ce14aebf..bcfacf42e795e 100644
> --- a/fs/ocfs2/quota_global.c
> +++ b/fs/ocfs2/quota_global.c

[ ... ]

> @@ -834,9 +836,34 @@ static int ocfs2_acquire_dquot(struct dquot *dquot, =
bool readonly)
> =20
>  	trace_ocfs2_acquire_dquot(from_kqid(&init_user_ns, dquot->dq_id),
>  				  type);
> -	if (readonly)
> -		return -EOPNOTSUPP;
>  	mutex_lock(&dquot->dq_lock);
> +	if (readonly) {

[Severity: High]
Can a racing read-only lookup clobber an active dquot and zero its dq_off?

In __dqget(), wait_on_dquot() drops dquot->dq_lock before testing
!dquot_active(dquot), so a normal dqget() and a concurrent dqget_readonly()
for the same inactive dquot can both enter ocfs2_acquire_dquot():

CPU0 (dqget)                      CPU1 (dqget_readonly)
__dqget()                         __dqget()
  wait_on_dquot(dquot)              wait_on_dquot(dquot)
  !dquot_active(dquot) -> true      !dquot_active(dquot) -> true
  ocfs2_acquire_dquot(..., false)   ocfs2_acquire_dquot(..., true)
    mutex_lock(&dquot->dq_lock)
    ... activates dquot, sets dq_off
    mutex_unlock(&dquot->dq_lock)
                                      mutex_lock(&dquot->dq_lock)
                                      dquot->dq_off =3D 0
                                      qtree_read_dquot(...)
                                      dquot->dq_off =3D 0  <-- clobbers act=
ive
                                      mutex_unlock(&dquot->dq_lock)

Because the read-only branch does not recheck dquot_active(dquot) after
taking dquot->dq_lock, it overwrites uncommitted local usage in
dquot->dq_dqb and leaves the active dquot with dq_off =3D=3D 0.

On the next __ocfs2_sync_dquot(), reading from offset 0 reads the global
quota file header as a dqblk, and qtree_write_dquot() then inserts a
duplicate quota entry under only a shared qinfo lock without preallocated
blocks, corrupting global quota accounting and tree metadata.

Checking if (dquot_active(dquot)) goto out; right after
mutex_lock(&dquot->dq_lock) avoids this race.

> +		status =3D ocfs2_lock_global_qf(info, 0);
> +		if (status < 0)
> +			goto out;
> +		status =3D ocfs2_qinfo_lock(info, 0);
> +		if (status < 0)
> +			goto out_global_ro;
> +		/*
> +		 * The global quota structure may have been deleted or relocated
> +		 * by another node while this dquot sat on the free list.  Drop
> +		 * the cached offset so qtree_read_dquot() searches for the entry
> +		 * again instead of trusting a stale offset.
> +		 */
> +		dquot->dq_off =3D 0;
> +		status =3D qtree_read_dquot(&info->dqi_gi, dquot);

[Severity: High]
Can qtree_read_dquot() self-deadlock on dquot->dq_lock during direct reclai=
m?

qtree_read_dquot() and find_tree_dqentry() allocate with GFP_KERNEL while
ocfs2_acquire_dquot() holds dquot->dq_lock, the global quota inode lock and
ip_alloc_sem, and the qinfo lock without a memalloc_nofs_save() scope:

ocfs2_acquire_dquot(..., true)
  mutex_lock(&dquot->dq_lock)
  ocfs2_lock_global_qf(info, 0)
  qtree_read_dquot()
    kmalloc(..., GFP_KERNEL)
      <direct reclaim>
        ocfs2_evict_inode() -> ocfs2_delete_inode()
          dquot_initialize() -> dqget()
            wait_on_dquot(dquot)
              mutex_lock(&dquot->dq_lock)  <-- self-deadlock

If reclaim evicts an unlinked or orphaned inode referencing the same
inactive dquot, wait_on_dquot() deadlocks on dquot->dq_lock; for a different
dquot, ocfs2_lock_global_qf() fails down_write_trylock(&ip_alloc_sem) with
-EBUSY and lockdep reports an fs_reclaim inversion.

Wrapping the dquot->dq_lock section in memalloc_nofs_save() and
memalloc_nofs_restore(), as generic dquot_acquire() does, prevents reclaim
reentrancy on both the read-only and normal paths.

> +		/*
> +		 * The dquot stays inactive, so ocfs2_release_dquot() will not
> +		 * clear the cached offset.  Reset it so a later normal acquire
> +		 * searches for the entry again instead of trusting a stale
> +		 * offset.
> +		 */
> +		dquot->dq_off =3D 0;

[Severity: High]
Does leaving DQ_FAKE_B set on the inactive dquot bypass later quota
enforcement?

When the entry is absent on disk, fails to read, or has zero limits,
qtree_read_dquot() sets DQ_FAKE_B in dquot->dq_flags.  The dquot stays
cached on free_dquots with DQ_FAKE_B set; if another cluster node then
configures non-zero limits, a later normal acquire loads those limits via
qtree_read_dquot(), which never clears DQ_FAKE_B when limits are non-zero.

With DQ_FAKE_B still set on an active dquot, dquot_add_space() and
dquot_add_inodes() skip all soft and hard quota limit checks, and
qtree_release_dquot() deletes the configured on-disk quota entry when the
last node releases it with zero usage.

Clearing DQ_FAKE_B before calling qtree_read_dquot() (or in
qtree_read_dquot() when non-zero limits are loaded) avoids carrying stale
DQ_FAKE_B state across lookups.

[Severity: Medium]
Can a stale OCFS2_DQUOT(dquot)->dq_use_count leak a global quota entry?

qtree_read_dquot() loads dqb_use_count into OCFS2_DQUOT(dquot)->dq_use_count
via ocfs2_global_disk2memdqb(), and the read-only path leaves it non-zero on
the cached dquot.  If another node deletes the entry before a normal acquire
here, qtree_read_dquot() zeroes dquot->dq_dqb but leaves dq_use_count stale.

The normal acquire path then increments the stale count and writes an
inflated dqb_use_count to the newly created entry, so its on-disk use count
never drops back to 0 on release and the global quota entry is permanently
leaked.

Resetting OCFS2_DQUOT(dquot)->dq_use_count =3D 0 before qtree_read_dquot()
avoids carrying the stale count over.

> +		ocfs2_qinfo_unlock(info, 0);
> +out_global_ro:
> +		ocfs2_unlock_global_qf(info, 0);
> +		goto out;
> +	}

[Severity: High]
Will jumping directly to out: log an error and return a positive byte count
on every successful read-only lookup?

On success, qtree_read_dquot() returns info->dqi_entry_size (88 bytes for
OCFS2) rather than 0.  Jumping straight to out: with that positive status
causes mlog_errno(status) to emit an unratelimited ML_ERROR printk and makes
ocfs2_acquire_dquot() return 88 instead of 0.

Because the dquot stays inactive, every repeated query re-enters this path
and floods the kernel log.  Clamping if (status > 0) status =3D 0; after
qtree_read_dquot() fixes both the return value and the log spam.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D7
