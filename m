Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821280;
	b=CrOfmJMz4GyKC1lPxM4y1ronr9vEBPuTN0P68pctAT02YwGwpD37jZb2RY912W3BK91B
	 a2Dmywd1BDl8iXIeciWgYhy8ARLef0QWsyom20G4LmWzzshizmaTD70NKJ+4uCtMSoodE
	 Zf8PhUfVn+Beacr20Q30MojGiqqwciQcu+UyU7VrLga7p86h3SJxgXJbcha7tf4/MVcUn
	 qiVcVgJtPrRFmpa9KCM4pwbXHRU/6R53rVxclTf8dLXrLa9uK0K64RHuwcA4Hirgk4RJK
	 zBdHspOhJ1emluVYYfjY5TdFxIlQwawn1LO5u1iEnZDKz0pz6v60O52OV0L4oFqaltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rKDCKMPzaYz5m5kYBrhI+4V2Cpg2aP8KfAd1I3hvVrs=;
	b=rCJeXKv0XQdR+BcTtBOjHaASxUlcOWx77Y2nvFf0pGOR5J3AWAxFdw3tdNVeL+nolUYM
	 FEIjFYJCeZf7jRuITihfxjjg6BoPLgauXGcpYVaPG8iWRSoNPK29WGxI5EMEFhKW2lbJR
	 0TgcvPDRJ8QB+y6zbEPenhUw8veKPby2qlgioY38kpem+T3RyErLSB8rjy36toRyCzWm3
	 0g9zjTMnbpbIZ5CSNrOGZQmJolBTFvDZzECJe8Czk6wxMjTPCUYBG5vrOFB6M7fTO71dM
	 ApNPh2/MIkW/a72EqWXwMjS8Tw9/cCYkdwcisPKIlNRKUgNaKkEKP7aaVybi246Oc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bP6ZOO7C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9118C606A682
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 13:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bP6ZOO7C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4080D1F00936;
	Wed,  9 Dec 2026 13:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821280;
	bh=rKDCKMPzaYz5m5kYBrhI+4V2Cpg2aP8KfAd1I3hvVrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bP6ZOO7CcDgufCzru0EfsKkOtKLzv8I8rgX31sTKExsNk7JLAk1fVvhBFAVI2Hhx6
	 wy10HOCtK5o/g7RyFPCxgtF62D0SB2q7YlwetDF9AUF4VA8FcO9iAtZygIq20h5eeW
	 R+saJhih+GzQcV0a+AiiZHcGgJWgZ+T+hTHnEpcgjmAXfQgJGMZCAaPeLotuV2m2mr
	 QiOtMbcEEOKKwA+VuRD9mLqRBF7Ig/LRC6plTTNSItf5pzIGkL1uUhzkeWp1WWcX7j
	 XSsDbb6PbZE2SlTdOke2LEeEoruos1UFhGMU7xCXzi872F7MNi1zmOpCn11K0o2nyV
	 iBpMNVPK3rqFA==
Message-ID: <sashiko-outbox-258768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: avoid 32-bit truncation of writeback_index in
 ext4_do_writepages()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <tencent_637E0D4DA9C5EC14D1BD4097AD6242A81005@qq.com>
References: <tencent_637E0D4DA9C5EC14D1BD4097AD6242A81005@qq.com>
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
Date: Wed, 09 Dec 2026 13:01:19 +0000

> In ext4_do_writepages(), `writeback_index` has type pgoff_t (32-bit
> unsigned long on 32-bit architectures), while mpd->start_pos and
> mpd->end_pos are 64-bit loff_t byte offsets:
>=20
>     mpd->start_pos =3D writeback_index << PAGE_SHIFT;
>     ...
>     mpd->end_pos =3D (writeback_index << PAGE_SHIFT) - 1;
>=20
> On 32-bit kernels with 4 KiB pages, ext4 supports files up to 16 TiB
> (MAX_LFS_FILESIZE), so mapping->writeback_index can exceed 0xfffff
> (4 GiB). Shifting `writeback_index` left by PAGE_SHIFT without first
> casting to loff_t truncates the byte offset modulo 4 GiB, causing
> range_cyclic writeback to start at the wrong offset and wrap mpd->end_pos
> on the cycled pass (potentially skipping dirty ranges above 4 GiB).
>=20
> Note that ext4_iomap_wb_submit_zeroed_eof() in the same file already
> uses `(loff_t)mapping->writeback_index << PAGE_SHIFT`.
>=20
> Observed on QEMU ARM32 (multi_v7) with a mounted ext4 filesystem and a
> >4 GiB sparse file (writeback_index =3D 0x100010): range_cyclic
> ext4_do_writepages() computed mpd->start_pos =3D 0x10000 and
> mpd->end_pos =3D 0xffff instead of 0x100010000 and 0x10000ffff. With
> the loff_t cast, ARM32 produces exact 64-bit offsets matching ARM64.
>=20
> Cast `writeback_index` to loff_t before shifting by PAGE_SHIFT.
>=20
> Fixes: 1bfe6354e097 ("ext4: process folios writeback in bytes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_637E0D4DA9C=
5EC14D1BD4097AD6242A81005@qq.com?part=3D1
