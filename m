Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434802;
	b=Tr92o8VfXaKQoqhzyfknbnTmAfG3Opv5wVkYoRbfN/fxX1OpxK1bSyLHs9DvLumdCaBD
	 jybnwYpdk5U52CF7ShKlH8aHiAx7O0eMLICgRl8CsXv3r++QVrOg0WJ28cGlCXX4IYZN4
	 pR7tW9+46ZYdZ4MCqrWmd/SE9KCYHGzavouIonqIcw0SGNvvioVOBzrWN3ALZ+yqn/1+A
	 VytG1ZEhHxyYIWyg+Et5pxWdOr+o9Qsd3vOLS3JXCdYkIM+9WkqIuPLGPrzzQjTBy/eP4
	 8hS4HouavIaBxN9bSgY7zW6U0UFPAkLiX1UjaHBCL/OY9R1orIE4SiDz0zf27NbnrZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434802;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3DmFXipc/VZkC8nWIYEZlv9gpZ8iqulAdNiMlaswqbs=;
	b=asGKc+bawV33ewsmRwRo+fWsXtcOEkha40dWngJfurzPdQq83CiFgGJUKGBUCM3lAIt8
	 HhO06WzWAYYGCrXCleuPtcO7Hqj4thdkLqtJzynVNaZ1Gq323FCGjlrT9nYxSeqP3I+k2
	 VJ4ULO0fmhqAJATDpWHD7wfzsLuyl4l9gKXqz1sRl62fSt1ZiSp7tNV2TTtymKC/1BO4n
	 +ibgbOL0Y2AhAcCiB/1ayqGSQ3YcnesEGl6Jt6eSiDq5JNvq/wlhfCutJkFatPQwgWmr4
	 Y8VC7GxrpRkNlwkNcKSQamDj/1wp9PAx1g/mPmiNUcyG/4y9UFReIRXcxQfrdeVieJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oa692Gsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133D8606A320;
	Wed, 16 Dec 2026 15:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oa692Gsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861941F01562;
	Wed, 16 Dec 2026 15:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434801;
	bh=3DmFXipc/VZkC8nWIYEZlv9gpZ8iqulAdNiMlaswqbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oa692GslQ6+hZPrGZic+ifmj/fKc3JDqRN7alAqjYkj9jpsM7hNXRqE8BbzWTtIKE
	 Yd9NZGvdVGhmll5/BVg96YK1ueb/mOEEZEivlFBDiVqjcEwsLEIlDioobOuSqphZql
	 ez9jiX9K35WU/2iOe1IwtXP+s9TdNHdJVm7LFl/WJhj+vKtjzmrW5Qi5APgWpjacE7
	 z7KdXkkTwY8N4Bc7MtU9FPCJw7NxfH9EjalRYdZVCxzrLbVcxfQSPdWBrQ2SufNq2a
	 W/7ua6j3n8Ti7HfPOpCshPlzIUK2yTDsZQRR/Rxhu0iyI3kEnyjFOivHda0eHthEaw
	 sNsMt6Z+wVNdg==
Message-ID: <sashiko-outbox-273318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 08/10] ext4: use inode_set_generation() for
 EXT4_IOC_SETVERSION
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261216150730.96063-9-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
 <20261216150730.96063-9-dennylin0707@gmail.com>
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
Date: Wed, 16 Dec 2026 15:26:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: swap_inode_boot_loader() bypasses
  inode_set_generation()
- [Medium] ext4: EXT4_IOC_SETVERSION can saturate delegation bloom
  filter
--

commit 0680f4334d40b2ff811bab18f456dd75fcc9414a
Author: Hungyu Lin <dennylin0707@gmail.com>

ext4: use inode_set_generation() for EXT4_IOC_SETVERSION

This commit updates EXT4_IOC_SETVERSION to set i_generation through
inode_set_generation() instead of assigning inode->i_generation directly.

> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712c..86870fbcd2165 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c

[ ... ]

> @@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigne=
d int cmd, unsigned long arg)
>  		if (err =3D=3D 0) {
>  			inode_set_ctime_current(inode);
>  			inode_inc_iversion(inode);
> -			inode->i_generation =3D generation;
> +			inode_set_generation(inode, generation);
>  			err =3D ext4_mark_iloc_dirty(handle, inode, &iloc);
>  		}
>  		ext4_journal_stop(handle);

[Severity: Medium]
Should swap_inode_boot_loader() in fs/ext4/ioctl.c also use
inode_set_generation()?

EXT4_IOC_SWAP_BOOT calls swap_inode_boot_loader(), which already holds
both i_rwsem locks via lock_two_nondirectories() and assigns
inode->i_generation and inode_bl->i_generation directly.  Unlike
EXT4_IOC_SETVERSION, it is also permitted when metadata_csum is enabled.

Bypassing inode_set_generation() leaves fl->fl_deleg_hash stale on any
active or breaking FL_DELEG lease, so a recall unlock in lease_modify()
blocks the pre-swap hash instead of the new one, and fails to carry over
an existing blocked_delegations entry across the swap.

[Severity: Medium]
Can an unprivileged file owner saturate the delegation bloom filter by
looping EXT4_IOC_SETVERSION on a single file?

Once a file on an ext4 mount without metadata_csum has a blocked entry
(for example after an F_SETDELEG recall), each EXT4_IOC_SETVERSION with
a new generation hits inode_set_generation() and calls
block_delegations() to set three new bits with no per-inode cap.

At this commit, a few hundred ioctls fill the host-global 256-bit filter
and cause NFSv4 and F_SETDELEG delegation grants to fail with -EAGAIN.

Even after commit "filelock: enlarge the shared delegation bloom
filters" and commit "filelock: keep the delegation bloom filters per
superblock", one owned file can still keep the superblock's 1024-bit
filter saturated, denying delegations to other users on that mount.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216150730.9606=
3-1-dennylin0707@gmail.com?part=3D8
