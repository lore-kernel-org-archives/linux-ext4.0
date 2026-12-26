Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323704;
	b=0jWvSk5gCVwbiT6pVwxhsLVDJnpuuK32ag1GzJDA6coam6NGjeCuvo05CcX9RFo0ybLS
	 BSSHqJtJA3Tz6KmP+19kinXdlxbtpD+A9/G5D8lCNCu4TTS8CTxMphs+IpzecL73xbxoO
	 ZJ8zleZmBRbGz3fzv2Urp8iKgErvdjj2sRG+/ZdPmwBMkNBzpMmeA/tKYGyy0/3bmVtFx
	 b8aaO9aCMionzVkytgp7QELXu0Psg8B9APbWnNg4Apoo7EDahk/SvQlFF/INxoGMg1jGL
	 iaYJbWzX+n3uaeCflayEUncRmcJf13mfq7lRqYA8M+aNkfmmqaGJTmbO9V5cppbzSNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Ny3/gryjCSPd99jbHOSaj9LBvpiKCbzuzot3oa2ndg=;
	b=BVv5j9zkX2wZPJpsD/YRIdo8P+7AjYolkIC+JU1TAfV+tTCv4wSOVTNrhXaUKd+Zo9Mh
	 Utyc6HvA68zi8bM8e/zN0V6Vw8Y2BxKqW6KPI2EPpS0AocdVX/li97mo1qarX09w3g/i4
	 os8GjwSWauuB84kRWlc/taNNV/y6fBsus4C1yz2FtjppELGl5rrUqtDeXsSw0aYngJx4+
	 WKu3Xb0QxiiHrfVOUWqOgx02YivFf6UIXgHMFJAgTzGQiKCKTGZXFIv2LFKJN9NZNwDKd
	 WQEh5UyVs6gKBgRSa7RLCEDvaj3W4H/3WuSiDDJiGrYgZUrIwbxTfEbQZkU6EDhsQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZzpr7me;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C01D606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 22:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZzpr7me
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2971F000D9;
	Sat, 26 Dec 2026 22:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798323703;
	bh=/Ny3/gryjCSPd99jbHOSaj9LBvpiKCbzuzot3oa2ndg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aZzpr7menTiz/JDtLD6MaMbgezRaBK3+pxgWqZE5RlBLnWSiiE7jNcqv3ocV2gSBw
	 gD6EU5JlNWyYO4S97gNljL6EoT7mE3r7+RonZkCE9xuU6kCD9CHITTfRsHJkUbEYfi
	 lJNCSIm+UUDTQiolX49u0S4NCunCCnBJIjTqkUlW83SOivgjBr3wNlvgGjypDurPsh
	 qBSpIqd5ZtkLASDOEP0XRTxy9YJIqTZBIdPuBfhJdc/3ElLEtq+n45eU1UNtLUWaQv
	 V/WEkJ48vUfMs+HC2Ju4CdzJT1L3HIUdC41Im9M6t0Im4NgmU1gB0jlcajIjdyQcyL
	 /B6iG7gW+c7sQ==
Message-ID: <sashiko-outbox-289280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ext4: reject verity for bs > ps cases
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qu Wenruo" <wqu@suse.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <5b6ce7862f16a7fe8abe744e12045ff2bd551579.1798322668.git.wqu@suse.com>
References: <5b6ce7862f16a7fe8abe744e12045ff2bd551579.1798322668.git.wqu@suse.com>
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
Date: Sat, 26 Dec 2026 22:21:43 +0000

> [BUG]
> With 16K block size and 4K page size, test case generic/572 crashes
> reliably:
>=20
>  EXT4-fs (dm-3): mounted filesystem af55a886-dab3-43e7-a35b-c4d63e50bb98 =
r/w with ordered data mode. Quota mode: none.
>  page: refcount:5 mapcount:0 mapping:0000000083f66a1a index:0x20 pfn:0x13=
c250
>  head: order:2 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
>  aops:ext4_da_aops [ext4] ino:1ff82 dentry name(?):"file.fsv"
>  flags: 0x17ffffc800086c(referenced|uptodate|lru|owner_2|head|node=3D0|zo=
ne=3D2|lastcpupid=3D0x1fffff)
>  page dumped because: VM_BUG_ON_PAGE(1 && PageCompound(page))
>  ------------[ cut here ]------------
>  kernel BUG at ./include/linux/page-flags.h:554!
>  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS unknown 02/02/2=
022
>  Workqueue: fsverity_read_queue verity_work [ext4]
>  RIP: 0010:fsverity_verify_pending_blocks+0x899/0x920
> [ ... ]
> This follows the same fix as btrfs, which still allows mounting an fs
> with VERITY feature, but only rejecting reading and enabling verity.
>=20
> Fixes: cab8cbcb923a ("ext4: enable block size larger than page size")
> Signed-off-by: Qu Wenruo <wqu@suse.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5b6ce7862f16a7fe8ab=
e744e12045ff2bd551579.1798322668.git.wqu@suse.com?part=3D1
