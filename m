Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703665;
	b=kuRLTjfVdr6dxNFrG2V5b/zRKmqaTQARioVqB8Dwn4gCsV7UxMeymAcIi/0SfYT0HcHb
	 q6voIDTT1DHIXsyIL1nAIf1+ug8v+fZ9t1gc9yVkxiIh0cniT7PowZ8wBo6REHopbtZD1
	 Hjn2ZFRoUVnRhr0HNOFL95sqjTJf1Gu2CIkkitpG0gFaTz3U4/gi1886gciv7lwDn+UfB
	 GVFbiNvON1314UESB0LIVjG0RRJNYkRzH2PeS0YxT6AQkXd6GcBaIzKYWD1XOpiNh9C6y
	 a778gAIMBjg5LQBVKiR2cpouuNd0u0lL9+BWWITd87ELDhBNKG30FsLDGh57rkGpuOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703665;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ti7m0osk2Zuh93GrjhF8pLsZSZMD//DsoMJFCNJ72lY=;
	b=Yzs0S/njGSMsQyNnJj5xsuNTAGlwbTSzkmynUZIP1yx5vLKkZQL7ppYo5DL5fdXpPkVZ
	 2+CuHwN0oKaS6TFZwg2VxN1Lth3WWD+g3H/Ek4kmgRLzr3HXq6+aX0Jhsy6YlisbEo8Te
	 ouELSmJo43DclY93QIR/DiesmHwHs2qwH2eLKvB/4BQidAaRUWn2TNBa4jVXHuCfb7xr7
	 eoub1Tbbk46CRvQfsLQRVeWQSmo7La+y5Iwjufevt8Oy3V5BLKkoQVyKyC88Dn+io5qK1
	 inxXwhMA+K5M7e6RicrnkWF2DXECfhy1G1vQbAfvBVKx/IyiQ4KhXspqm1e8cmpZ4HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpMwMgL4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBE3606A336
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 04:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpMwMgL4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0071F00A07;
	Tue,  8 Dec 2026 04:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703664;
	bh=ti7m0osk2Zuh93GrjhF8pLsZSZMD//DsoMJFCNJ72lY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LpMwMgL4PxJ6bf6Z1uWqLDtXJNfUE3L/TFs+EPvNuF8Yftd/NSbpIEuV3nTpIQHwA
	 G0F4fCBQxwNzVYELXIhc4fIeNUJsBQuVaYjWUngX2gpPu72UfPZc0G+fMfpHz9nv6r
	 GzcDbZejRWhn4ucNLzYcRUTijaO5tARwdlALwpXSJH6viYBO/ollwajJ3tB8xp5hNg
	 bH7USJ+OefqjuaQ8p1TbwDXZIA876OZSHFZC27OV5d1OQKw9jfBbusc9JsPWso7i3i
	 UKEYIOKoqHwdbCcZ/MMgSy/z/IqyrDzkAtekRBfs8y9FobGBZGlq29BLFQ+zd7pJdW
	 icGf4jFCxesTw==
Message-ID: <sashiko-outbox-255722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: clear DISKSIZE_GROW_PENDING on memory failure
 folio punch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Yi" <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261208032531.923720-1-yi.zhang@huaweicloud.com>
References: <20261208032531.923720-1-yi.zhang@huaweicloud.com>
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
Date: Tue, 08 Dec 2026 04:21:04 +0000

> From: Zhang Yi <yi.zhang@huawei.com>
>=20
> ext4_iomap_mark_disksize_pending() sets EXT4_STATE_DISKSIZE_GROW_PENDING
> for the zeroed EOF block which straddles i_disksize. The state is
> normally cleared when an ioend covering that block completes, or when
> the block is discarded through ext4_iomap_discard_folio(), truncate or
> unlink.
>=20
> A dirty folio containing the pending block can also be removed from the
> page cache without writeback by the memory failure handling
> (generic_error_remove_folio() -> truncate_inode_folio()), which does not
> go through any of these paths. The bit then stays set forever, since no
> ioend will ever cover the pending block and later writeback of data
> beyond it waits for the bit indefinitely, hanging umount in
> ext4_sync_fs().
> [ ... ]
>=20
> Reported-by: syzbot+dff60cf055441c35f817@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/linux-ext4/6b15c535.5bcce40b.3b9993.0091.=
GAE@google.com/
> Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or er=
ror")
> Signed-off-by: Zhang Yi <yi.zhang@huawei.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208032531.9237=
20-1-yi.zhang@huaweicloud.com?part=3D1
