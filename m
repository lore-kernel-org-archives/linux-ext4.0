Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650844;
	b=sTG0nnh+iQhkvoaJ6U4Xe+0BeWoXffdbCfj/IF0Xp3jQ20pZaAVlU0Jrm5s8rVbGatlW
	 oeojO9qaMn7krU454OJm0qW5hMxdCABeRGGqTDbVs8iWKILzawB50FKoFUkUUZpUP3tNn
	 uohC6gT5d140cIU4SD043rjIE6KpHzdYnrNsKJEPvmxdQSMxibiJlCjaE6WKdlCPHcFC2
	 YkZONM+2vpvI+++HaRUtvG4WbRX/b7fSEE/SVfymhrPvDYhGQQ3QlzNKAMYu5Icr/Uaxb
	 T5VkGkd+u23fIpztvtE4Y7msMjuqX1sjxrJpVJWnOzBoxmJzBovtf1uNrNLqBxjm10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dJ83gSo2vQPUuYdlA4QWc34jjASgF2FRRIdPbIHj45E=;
	b=zZYjWlSzETVT8/ne+HXmY4xuhCloQCcJ0CUBKmA7XZ/KEyMpZSupaDftYnZqQkT2jk/N
	 e90ehn/7E77RgUHthZ0gheXBu7NWbir3p/1qR+Gcc9HtMbhkNjY8oHszkm/1S6SeYZUhR
	 zwdS7Tro3HwxlxOBtBf1ofuM9HfWDub/oEkVF8uq8FtEG9kKCKgbH7ofM6a3YDZ/drFgA
	 loWBz9SjleJvjfbxbVDeQpVpUyY0+6QxZG7ck+oN/3MOfyHjUpM9rgJMol0zJkSy5eeqa
	 326OePrq+O+Sf8do3J2AWwRgbaBOKBgbWwKFlOQNWH7s7eWksEx5uEg0+Mgpsosyytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5n3IEv4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C4C606A32D
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 03:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5n3IEv4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023AF1F000D9;
	Sat, 19 Dec 2026 03:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797650844;
	bh=dJ83gSo2vQPUuYdlA4QWc34jjASgF2FRRIdPbIHj45E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I5n3IEv4zsKlNDFQLcOZ82/4pqugLCzBu9ynZyhiwgwhIBs/tCGzQc5tslmhEGcw5
	 aoCDjlOrpeu71ctQvH2KuWBXP0Ax7F/43fCUjaWzv+xd/YFfumTojdxY7//KQlJm2R
	 p8ol3MXEpPj+0bXfFPrE4dqooH+7kwYzGrUAPEqLsJN429HQBsPg51rSo96C0SUiHq
	 bd25YNlOZKqQRFEN2Ao4AE8dCdWxzqRpaCuqR/chs3cTm6ZR+tCDK9Z+E8KtDUDa7d
	 Qyjnvq6Ayazm04hbfw894UdDAMRjFnaIo3yoU+txM0nIYO+akMAUxyWlgzrvs2tq+X
	 cUbLaePaS7nuw==
Message-ID: <sashiko-outbox-278947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: sync pending zeroed EOF block before extending
 direct I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingbo Fan" <fanjingbo1@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261219031419.24008-1-fanjingbo1@gmail.com>
References: <20261219031419.24008-1-fanjingbo1@gmail.com>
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
Date: Sat, 19 Dec 2026 03:27:23 +0000

> In the iomap buffered I/O path, zeroing an unaligned EOF partial block
> (e.g., during truncate or fallocate) sets
> EXT4_STATE_DISKSIZE_GROW_PENDING so that ext4_update_inode_size() and
> ext4_update_i_disksize() defer advancing i_disksize until the zeroed
> EOF block has been written back.  Operations that create or shift
> written extents past i_disksize (such as collapse_range and
> insert_range) must therefore flush and wait for the pending zeroed EOF
> block first via ext4_iomap_sync_zeroed_eof().
>=20
> Extending direct I/O in ext4_dio_write_iter() currently misses this
> synchronization.  iomap_dio_rw() only writes back and waits on the DIO
> range [offset, end), so a pending zeroed EOF block outside that range
> is not awaited (even if writeback asynchronously submits it via
> ext4_iomap_wb_submit_zeroed_eof()).  The direct I/O mapping path in
> ext4_iomap_alloc() may allocate initialized extents beyond EOF, or
> [ ... ]
> journal handle is active, and IOCB_NOWAIT has already been rejected in
> ext4_dio_write_checks().
>=20
> Fixes: ee6539fc9eb0 ("ext4: defer i_disksize update while DISKSIZE_GROW_P=
ENDING is set")
> Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219031419.2400=
8-1-fanjingbo1@gmail.com?part=3D1
