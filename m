Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114515;
	b=Ji+sIf62D/2X88Hsom1ZNO7CaQcTKn0SikdALORjLWsFT4/6Vx9VTOOFZkvEmrbNnHgd
	 GXwT+7U505L5M8RZmGWqHuDxOro5aFOjPx+k059wrKrYb3W+JpZ1jFiFv/6dGE+dHY3gL
	 0lzpbXZj8x0Q2/IEqdIeq5Qn3UzIF3w2y+F430hcGVoIBOmZZHDPDayUbqv7RN7nilc9G
	 G4Ti9GYEHgFWd7Rp0o1LJTiPuVwFrqHoQfpazdeIaj6JFZf8sts5TQSgU6vi2Ny42ao5I
	 /QPa1mNVJXihX5qu3YGbSTSH/ZObmV85YRyfpYep/n/ojjzb0AMTBn4xMjX86zlpTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WEu62PiRDrPCcDleBcK3hB9ghQ5XlThHMH9OO9nQQXQ=;
	b=CcXILLtX4VaE8iAi1Lis3Rd/7cNQ6pPJyjHRDiXbYJgLiAt0/wB6dszCTNxkaC3t16L/
	 78K14I4pqjlLdSilKQ8bCrnvpw47knASHKXUtQTsF/lYxT++2M7lr/5SWQxIhoRN0tFXZ
	 khzKV5gTILfGOS2wpmYfZPAfpYGRJQDW3nDHJHME5in77xM5il+aEd8/IXysFJRYmY6p+
	 yJB+3k8Ew3RJkxlwZGz/xYlLzjtBnzxpgGxVIFgaJ9JV+r1TwT4eYYdUU2052LhvaLqVp
	 R9i+tPoz96RB/yPqDZvkKWLOz2D9E/UUydm6klWSyjyIa4yZr95SogFFLWzv4xaL+9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ut2Nl6q/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9B0606A31A;
	Thu, 24 Dec 2026 12:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut2Nl6q/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD39E1F000DA;
	Thu, 24 Dec 2026 12:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114514;
	bh=WEu62PiRDrPCcDleBcK3hB9ghQ5XlThHMH9OO9nQQXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ut2Nl6q/T41azwztmX3zjsLxqKNrjNmO10BDgsLMIVV2IpCihBD9BaAREbTkFGRWi
	 NvOO/kJdojNCcE/ICjRlhOeqfKriSpL+luk3edKfgjluW9kTmmYkHezB77kbIuadd/
	 0CYxgz927J1TEICmEq7EdibNfR2/63uX7emmdM3bR7iuqTSdPpziANR09sX6s+cbXt
	 1ALlvt5fSiHi6OS7DRf8icmJsbD+aVyvznRbua81MMa4Ae7tp2W5CtV/PyEqt2V1dQ
	 j05Yj1x1yoCnWgZKs2kQR7G0bSG9qeJfRnaXF4s4o4iteS7mJFPSsGsTjG9sS/82it
	 VrFUDbOZsUhkQ==
Message-ID: <sashiko-outbox-287283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 02/12] shmem: support read-only dquot
 lookup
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
In-Reply-To: <20261223115636.275396-3-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-3-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: shmem_acquire_dquot() takes write lock and skips
  DQ_READ_B on readonly path
--

commit 55c825888df0979ef64c474648980222192234eb
Author: Ye Bin <yebin10@huawei.com>

shmem: support read-only dquot lookup

This commit avoids allocating an rb-tree entry and skips setting
DQ_ACTIVE_B during read-only dquot lookups in shmem_acquire_dquot(),
returning the mount default limits instead.  It also factors the default
limit lookup into a shared shmem_default_limits() helper.

> diff --git a/mm/shmem_quota.c b/mm/shmem_quota.c
> index 63f0e797a12d8..d6e967cf7261d 100644
> --- a/mm/shmem_quota.c
> +++ b/mm/shmem_quota.c

[ ... ]

> @@ -230,9 +252,11 @@ static int shmem_acquire_dquot(struct dquot *dquot, =
bool readonly)
>  		set_bit(DQ_FAKE_B, &dquot->dq_flags);
>  	spin_unlock(&dquot->dq_dqb_lock);
> =20
> -	/* Make sure flags update is visible after dquot has been filled */
> -	smp_mb__before_atomic();
> -	set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
> +	if (!readonly) {
> +		/* Make sure flags update is visible after dquot has been filled */
> +		smp_mb__before_atomic();
> +		set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
> +	}
>  out_unlock:
>  	up_write(&dqopt->dqio_sem);
>  	mutex_unlock(&dquot->dq_lock);

[Severity: Medium]
Can shmem_acquire_dquot() use down_read(&dqopt->dqio_sem) and cache the
loaded limits with DQ_READ_B when readonly is true?

Because readonly lookups leave DQ_ACTIVE_B clear, every repeated
dqget_readonly() hit on an inactive cached dquot re-enters
shmem_acquire_dquot() via __dqget() and takes the exclusive
dqopt->dqio_sem write lock even though the rb-tree is never modified.

Unlike generic dquot_acquire(), shmem_acquire_dquot() does not test or
set DQ_READ_B to skip re-reading cached inactive dquots.  Concurrent
Q_GETQUOTA queries on a mount will therefore serialize on dqopt->dqio_sem,
blocking other readonly lookups, shmem_get_next_id(), and dquot releases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D2
