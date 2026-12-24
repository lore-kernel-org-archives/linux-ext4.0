Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114527;
	b=XzyF/NR13ZFe0ERNcd6gEE0D9TkkYiKQCeuPAixQJg9Rh2raIMRvM0cwe4P9rAW59uZj
	 JynMfRW/X0H05Ek8QmVOHnoyTlUmgKmfqivePvqhFSAkkRbKl/h/ftHscMQKNEQAFdS2F
	 Lu1qh6apylDa0MMPhHgLoo9YISVBgxwpFRZnodvfzFGQwJNdF12/eHJ1o48NgYDBPR7j/
	 q95060bwkzPM0z2H6WPIov0rKU5yFI/QBl0wfKtKXSfdwJj69+PZm9TMm1pBSGZ3l/WmH
	 3dQvO0LV6UYFZL5i1MEBeT5+ZlAcRjzXQ77FRCltx9MmEcpjLxHsoBtHQFoOEqZ71fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IPpyInDgiTb72Ix/iHIo55+DZL34e95uFO7A88fqZrg=;
	b=OwZh7Kd3oIsGGv9soM/4E7U5QUr9H/8rwyYN06+HQHlUSAs3YXhNjVbAXnFVFHo+0gE5
	 FylqHReIyHgEgoRknvhcfvBd1EY/QoROOP/HuDQWhF9Yv1ZL04hXfbfJSDJ6jv1o7r4PR
	 uhXoZvFP5YN7TJ3QKhy4qAY9AtwbIBxR10upKzq/Ko4sjl40CkN0lC3h62bf7RcRz3xvX
	 Pi4DaIDbd15WfkcNFtRWNEBeclklrn+phIzERO7ZN67pDuwUjQjyhUBU9ocUzUMvGQ1bu
	 Mm50b0cyC+ELxPRvJJ5szJheYaQgoFlfvXyyKQNrLyg83RAfslSkx7wVsFdOQZey3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I+Hs/JGQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EAA606A31A;
	Thu, 24 Dec 2026 12:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+Hs/JGQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755521F000D9;
	Thu, 24 Dec 2026 12:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114527;
	bh=IPpyInDgiTb72Ix/iHIo55+DZL34e95uFO7A88fqZrg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I+Hs/JGQYnjcvJEoUMFSylxhkGPHP5F/Ybj7xQVfN1P2HnR4/X8Madr8KcjiklKIy
	 zSJQ+ofYI4cyM7jdiE2S+RLdnlU45LV33DuH5B1dd4JVG7GQ17PyPJfxvXNat5Ac2y
	 zVNaz/mXJR8LHMHCuL9fMiXwnypFzaWNcsZdIE/baKaJBCdqJNGX7IuJTclfSrQHNf
	 1JTTvLik8VDUdwYGTZX3/gZN85RQ3+dGBB04p/UKB5FZ7iKo89C2Bvv26jctSvkB0y
	 edk6TZKmuPvWtqzgyaan3Ga14tGi/D14nPxMaJTpqRiJc7NTaP2mbd9mNEuKkenSTR
	 LzVY8Yiq9Elbg==
Message-ID: <sashiko-outbox-287292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 11/12] quota: wait for thaw for Q_SYNC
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
In-Reply-To: <20261223115636.275396-12-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-12-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] quota: quotactl_fd(Q_SYNC) fails -EROFS on RO mounts and
  sleeps unkillably
- [Low] quota: quota_sync_one() skips SB_FREEZE_WRITE superblocks before
  sync
--

commit 11acb7aa87118acc1b1b3e7dd845865af5469113
Author: Ye Bin <yebin10@huawei.com>

quota: wait for thaw for Q_SYNC

This commit classifies Q_SYNC as a write command in quotactl_cmd_write()
so quotactl() and quotactl_fd() wait for frozen filesystems to thaw, and
skips frozen superblocks in quota_sync_one() for Q_SYNC without a device.

> diff --git a/fs/quota/quota.c b/fs/quota/quota.c
> index 791cb0f766d38..60c8476e5f688 100644
> --- a/fs/quota/quota.c
> +++ b/fs/quota/quota.c
> @@ -55,6 +55,13 @@ static void quota_sync_one(struct super_block *sb, voi=
d *arg)
>  {
>  	int type =3D *(int *)arg;
> =20
> +	/*
> +	 * A frozen filesystem was already synced before freezing and must not
> +	 * be written to.  There is no way to wait for thaw while iterating
> +	 * superblocks with s_umount held for reading.
> +	 */
> +	if (sb->s_writers.frozen !=3D SB_UNFROZEN)
> +		return;
>  	if (sb->s_qcop && sb->s_qcop->quota_sync &&
>  	    (sb->s_quota_types & (1 << type)))
>  		sb->s_qcop->quota_sync(sb, type);

[Severity: Low]
Can this skip syncing a superblock that has not been synced yet?

In freeze_super(), s_umount is dropped after setting SB_FREEZE_WRITE to
wait for active writers, before sync_filesystem() runs:

CPU0                              CPU1
freeze_super()
  sb->s_writers.frozen =3D SB_FREEZE_WRITE
  super_unlock_excl(sb)
  sb_wait_write(sb, SB_FREEZE_WRITE)
                                  quotactl(Q_SYNC, NULL)
                                    quota_sync_one()
                                      return;  <-- skips before sync
  __super_lock_excl(sb)
  ...
  sync_filesystem(sb)

During that window, quotactl(Q_SYNC, NULL) returns 0 before dirty dquots
are flushed, or without syncing at all if freeze_super() later fails and
rolls back to SB_UNFROZEN.  Since freeze_super() holds s_umount
exclusively through SB_FREEZE_PAGEFAULT and SB_FREEZE_FS until
SB_FREEZE_COMPLETE, checking sb->s_writers.frozen =3D=3D SB_FREEZE_COMPLETE
would only skip superblocks that have already synced and frozen.

> @@ -776,7 +783,6 @@ static int quotactl_cmd_write(int cmd)
>  	case Q_GETINFO:
>  	case Q_GETQUOTA:
>  	case Q_GETNEXTQUOTA:
> -	case Q_SYNC:
>  	case Q_XGETQSTAT:
>  	case Q_XGETQSTATV:
>  	case Q_XGETQUOTA:

[Severity: Medium]
Does removing Q_SYNC here cause quotactl_fd(Q_SYNC) to regress on
read-only mounts?

In quotactl_fd(), quotactl_cmd_write() gates mnt_want_write(), which
returns -EROFS for both MNT_READONLY bind mounts of read-write
filesystems and normal SB_RDONLY superblocks before do_quotactl() runs.
Previously, quotactl_fd(Q_SYNC) returned 0 on those mounts (and -ENOSYS
or -EINVAL on non-quota filesystems), matching quotactl(Q_SYNC, special)
and syncfs(2), which only return -EROFS for sb_emergency_ro().

Separately, on a frozen read-write filesystem (including filesystems
without quota support), quotactl_fd(Q_SYNC) now waits unkillably in
mnt_want_write() -> sb_start_write() instead of waiting killably as
quotactl_block() does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D11
