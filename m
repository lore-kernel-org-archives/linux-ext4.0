Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033176;
	b=yJZSaCS35y8qZdRRQvSgsXUcVs+YNf7TIVXMl84QI7O5WX11TZXQB0VNtR3y9/lif/9g
	 H/0iKSMM1PmUDiZZnG4V9jK/7oqO9FFTVoqNiamOPmQ+sqlaGajHd2h/OmlOgQeE/Toai
	 xQD+XYwVDj/ZqHi+od222Iia7ftXqaU8aSeoUjWw384F0gDtAOAUquQvmN2KM5xXwZLAr
	 1NPlACUnF+J5BIvEntRtfeWrUx5tVBILz4+K6WB+QYql0ut0Noha5UvbfDnUz9tMpRjWi
	 RTeupxz31bq9Dj2Nwbar8ZYxAAbD4RmBub9XkXTHyNoXQ1N46OFcN563cmb1Z/7/g/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8cnTJ9ugIAVVd9BMCYDf6c85gpiuoE35R3uBPC64fDw=;
	b=tial16ZvhgTG+ZMpc0MAulPKBMatuPMP5PMgmhnR14FXKRRPLL3WK5P907h/KCHVQ8Ei
	 Tdz74knLqUQGK4+P8USAynLalwE4tycIoaNTdQlEruuLDrra2OGZnXuBq6DTAllYWh/pb
	 /oUXjUEhDMShH/tmyi72SQI/5EkuziOGqLG+Z1CEcAdiDOFuPVXqAVpvbmqkGC5tWMrFZ
	 OwRBISkXEZYitVECCuBBdYSrAXAcISuGHahje/1uWwF+ajZ+7+MgwPWcVzIaKQQ9+c+lq
	 rL//AjadwTMiDehC6hKeuVMdknZ8nKbi5DL5gTE1urF7XmRqI5g7RNuNV8hZd6ebhVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajaN3jBJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2CB606A31A;
	Fri, 11 Dec 2026 23:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajaN3jBJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E398E1F01562;
	Fri, 11 Dec 2026 23:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033176;
	bh=8cnTJ9ugIAVVd9BMCYDf6c85gpiuoE35R3uBPC64fDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ajaN3jBJ49pRuL2eKh3euXwD05fokXR7CdPUfiyvaMUjrDoSej8LXADna6ReiuqE1
	 qI20dSK9/ak7vwGnpp2LsRas0FJLtgUEWKNvHyB6/DgKLbqNnKWQVGLVlYGWd4vaUB
	 YNMq0lD/G21MovVc/tgOjNSSG9gCm3bMAX3JUPaT6lJu0fMDtvZXO5FHO0r24i/1uC
	 4Mn3R6jraLF+l7Q6ZLYSNIVqOOsN7lmijJUFMmmrJ87GVtMUMMJBRxNkfbndb6Myh3
	 vrpntZlaivYnPusAyYvRiCqXlRUbrXt+0bcJ+HAB6eyBdl+bwrGYEXuOpgaHM7OaUc
	 Q5R6a94+uSSdg==
Message-ID: <sashiko-outbox-264754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v22 04/26] fs,fsverity: add I_VERITY_BUILDING inode
 state flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261211233232.76047-5-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-5-aalbersh@kernel.org>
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
Date: Fri, 11 Dec 2026 23:52:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fsverity: TOCTOU race in concurrent enable_verity() EBUSY
  check
- [Low] fsverity: contradictory EBUSY vs EEXIST docs in fsverity.rst
--

commit 7031f5f0a4023b315b25cc1b2eef77fa42189482
Author: Andrey Albershteyn <aalbersh@kernel.org>

fs,fsverity: add I_VERITY_BUILDING inode state flag

This commit adds an I_VERITY_BUILDING inode state flag managed in
enable_verity() to track in-progress Merkle tree construction, adds an
fsverity_is_building() helper, and rejects concurrent enables with -EBUSY.

> diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/files=
ystems/fsverity.rst
> index 0c6b58f66f38b..05dd7b5da14bb 100644
> --- a/Documentation/filesystems/fsverity.rst
> +++ b/Documentation/filesystems/fsverity.rst
> @@ -177,6 +177,7 @@ FS_IOC_ENABLE_VERITY can fail with the following erro=
rs:
>  - ``EACCES``: the process does not have write access to the file
>  - ``EBADF``: the file descriptor is not open for reading
>  - ``EBADMSG``: the builtin signature is malformed
> +- ``EBUSY``: this ioctl is already running on the file
>  - ``EEXIST``: the file already has verity enabled
>  - ``EFAULT``: the caller provided inaccessible memory
>  - ``EFBIG``: the file is too large to enable verity on

[Severity: Low]
Does this new EBUSY entry contradict the FS_IOC_ENABLE_VERITY description
just above it?

Commit "fsverity: Hold inode lock while building the Merkle tree" updated
that paragraph to say a concurrent FS_IOC_ENABLE_VERITY waits on the inode
lock and fails with EEXIST, while only older kernels fail immediately with
EBUSY.

> diff --git a/fs/verity/enable.c b/fs/verity/enable.c
> index 364a1d61bc7af..c30a5e14db8cb 100644
> --- a/fs/verity/enable.c
> +++ b/fs/verity/enable.c
> @@ -251,13 +251,19 @@ static int enable_verity(struct file *filp,
> =20
>  	trace_fsverity_enable(inode, &params);
> =20
> +	if (fsverity_is_building(inode)) {
> +		err =3D -EBUSY;
> +		goto out;
> +	}
> +
>  	/*
>  	 * Hold the inode lock continuously from ->begin_enable_verity() through
>  	 * ->end_enable_verity().  This serializes concurrent enables, and it
>  	 * excludes operations that deny_write_access() doesn't, i.e. ones that
>  	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
>  	 * It's also required because ->write_merkle_tree_block() may do
> -	 * buffered writes to the pagecache.
> +	 * buffered writes to the pagecache. Set I_VERITY_BUILDING inode runtime
> +	 * flag which will be cleared when enablement succeeded or rolled back.
>  	 */
>  	err =3D inode_lock_killable(inode);
>  	if (err)
> @@ -267,8 +273,13 @@ static int enable_verity(struct file *filp,
>  		goto out_unlock;
>  	}
>  	err =3D vops->begin_enable_verity(filp);
> -	if (err)
> +	if (!err) {
> +		spin_lock(&inode->i_lock);
> +		inode_state_set(inode, I_VERITY_BUILDING);
> +		spin_unlock(&inode->i_lock);
> +	} else {
>  		goto out_unlock;
> +	}

[Severity: Medium]
Can concurrent FS_IOC_ENABLE_VERITY calls race past the
fsverity_is_building() check?

fsverity_ioctl_enable() calls deny_write_access(), so multiple callers can
enter enable_verity() at once.  Since I_VERITY_BUILDING is only set after
inode_lock_killable() and the blocking vops->begin_enable_verity() return,
a second caller arriving in that window bypasses -EBUSY:

CPU0                                CPU1
enable_verity()
  fsverity_is_building() -> false
  inode_lock_killable()
  vops->begin_enable_verity()
    (blocks on fs prep)             enable_verity()
                                      fsverity_is_building() -> false
                                      inode_lock_killable()  <-- blocks
  inode_state_set(I_VERITY_BUILDING)
  build_merkle_tree()
  ...
  inode_unlock()
                                      IS_VERITY() -> true (-EEXIST)

The second caller blocks for the entire Merkle tree build and fails with
-EEXIST instead of returning -EBUSY immediately.  Either drop this check
to keep the wait-on-i_rwsem behavior from commit "fsverity: Hold inode
lock while building the Merkle tree", or test and set exclusion atomically.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233232.7604=
7-1-aalbersh@kernel.org?part=3D4
