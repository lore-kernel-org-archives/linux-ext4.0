Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114518;
	b=Vh5a+3Oi1q9F2CXhRVgtLJldFhNPDoKF1uzDnxWm6a78zpgsRGnXkXJiOI1aFGt1jlnw
	 AruR/wEcS+uGTbB/diQ9t2M0dLvxGw+apbdB+Zxsn3sQaFRhSsN3ygm4pOQqAquwU+dKn
	 nQJ5afiRt2FxzcZ9bIErjQbmdNHehzTjReOnkyro7hDm/ljbYgRMH9QHm1E4zJTlT/5fG
	 RKClpMhJse0H/7WRhwP3Un+SYthQXUfFrCVBP3vNGQgVK+RZbBdpKdbDOZgCDStnXU7iQ
	 gaAJCakxxTfoW5+TL2afG2e8Pn5uHb4+AcWSyWEjXfEUjdQqsBRVNaPKfliGPCvIQPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114518;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pc2LZoMkBoPW1QbBitatA0GHj/XH1126eC+ofViIRBs=;
	b=jkL4Sisss9ol82mbJlCtiunJVaCLFARnhXpfwR+zfu+P4fnqIejPseUW/0hEePbJ/HfN
	 7rqY2cugSPB+89fLQCkT2QyA5QFcAgDrik6FZ2fot140L07O2Tmd29sFsKeTPyCrVDAiC
	 1lJFAY2/rG6RoKWjokIeCggfpbleulggMpKBsa8dt1XkkGVVb51rvoYvqTesaCAAGdONZ
	 jldrIr3jG0xwYwURSD3mTKtpcTuHikwMveLXyzNcXJaH7kQPcN0KuwGLOkNiKpvRifqOZ
	 vlW68p3uMrZfepXpg5peD/yG26q5ZAQuim04wtBaoag//uF5VpCM49RkIbOGH5bsjmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iw/0DBCP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1354606A31A;
	Thu, 24 Dec 2026 12:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iw/0DBCP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36EF1F000DA;
	Thu, 24 Dec 2026 12:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114517;
	bh=Pc2LZoMkBoPW1QbBitatA0GHj/XH1126eC+ofViIRBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iw/0DBCPAsZkq+wCxoZTkmM19Td1seyt97us2udipi4ahF2Jp4y5Mamptth7EPYnI
	 n7O4REqGYmIkwqf/Pur6icfjg0FQ3H+1oVf9nYwe6raGvMGBROuLOMZmJ4WjwhfRJU
	 FQasq/Et2K6rIpvZooP+Cz0gptxMVeAwBgfWqZQPrOq6khyJkCfZD9QUXF0t8s+Iod
	 qeC7ZnxPXeVFLGOc5Udtjsw3PK1CHO9Jd0ix8KtsNp76gaz9YBQP3P/oXMYdGa5WFk
	 Wbdgf4Ki20wCoQahW8qlFqBegdRQ7BVEo2/dUSfMu0pBXOHU4XArdUSEPgjlGeGvPX
	 1ilsBWvrl9NYg==
Message-ID: <sashiko-outbox-287285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 04/12] f2fs: use read-only dquot lookup in
 f2fs_statfs_project()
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
In-Reply-To: <20261223115636.275396-5-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-5-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] f2fs: dqget_readonly() in f2fs_statfs_project() contends on
  quota_sem
- [Low] f2fs: missing Fixes trailer for f2fs_statfs_project() deadlock
  fix
--

commit 583650abe5b63fb744d39a1960fb95161f397bfb
Author: Ye Bin <yebin10@huawei.com>

> f2fs: use read-only dquot lookup in f2fs_statfs_project()
>
> Like ext4, f2fs_statfs() can be reached from ustat(2) with s_umount held
> for reading.  Instantiating a not-yet-cached project dquot via dqget()
> writes to the quota file and can deadlock with thaw_super().
>
> Use dqget_readonly() so statfs never instantiates dquots on disk and reads
> limits either from the quota file or from an already active cached dquot.
>
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
This fixes a freeze/thaw deadlock introduced when f2fs_statfs_project()
was added.  Should this include:

  Fixes: ddc34e328d06 ("f2fs: introduce f2fs_statfs_project")

> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 79214d4a54713..f7f278354e352 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -2230,7 +2230,12 @@ static int f2fs_statfs_project(struct super_block =
*sb,
>  	u64 curblock;
> =20
>  	qid =3D make_kqid_projid(projid);
> -	dquot =3D dqget(sb, qid);
> +	/*
> +	 * statfs() can run with s_umount held for reading (ustat(2)) and on a
> +	 * frozen filesystem, so it must not instantiate (and thus write to) the
> +	 * quota file.  Use a read-only dquot lookup instead.
> +	 */
> +	dquot =3D dqget_readonly(sb, qid);
>  	if (IS_ERR(dquot))
>  		return PTR_ERR(dquot);
>  	spin_lock(&dquot->dq_dqb_lock);

[Severity: High]
Can repeated statfs() calls on an inactive project dquot now contend on
sbi->quota_sem and cause checkpoints to set CP_QUOTA_NEED_FSCK_FLAG?

Previously, dqget() set DQ_ACTIVE_B on the first lookup so later statfs()
calls bypassed acquire_dquot().  With dqget_readonly(), dquot_acquire()
sets only DQ_READ_B while __dqget() still checks !dquot_active(dquot), so
every call re-enters f2fs_dquot_acquire() and takes sbi->quota_sem.

CPU0                                CPU1
statfs()                            f2fs_write_checkpoint()
  f2fs_statfs_project()               block_operations()
    dqget_readonly()                    f2fs_lock_all(sbi)
      f2fs_dquot_acquire(..., true)     __need_flush_quota(sbi)
        f2fs_down_read(&quota_sem)        f2fs_down_write_trylock(&quota_se=
m)
                                            <-- fails, retries quota flush

Because statfs() takes neither cp_rwsem nor sb_start_write(), an
unprivileged user looping statfs() on an FI_PROJ_INHERIT directory can
repeatedly fail the trylock in __need_flush_quota() and
__quota_flush_pending().

After DEFAULT_RETRY_QUOTA_FLUSH_COUNT (8) retries, block_operations() sets
SBI_QUOTA_SKIP_FLUSH, skips flushing dirty quota data, and do_checkpoint()
persists CP_QUOTA_NEED_FSCK_FLAG on disk, causing subsequent mounts to
refuse loading quotas until fsck.f2fs runs.

Every call on an inactive cached dquot also hits a slow path that
re-acquires dquot->dq_lock right after wait_on_dquot() and unconditionally
executes smp_mb__before_atomic() and set_bit(DQ_READ_B, &dquot->dq_flags).

Skipping sbi->quota_sem in f2fs_dquot_acquire() when readonly is true (as
ext4_acquire_dquot() does) and skipping acquire_dquot() in __dqget() when
readonly && test_bit(DQ_READ_B, &dquot->dq_flags) would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D4
