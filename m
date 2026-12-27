Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359863;
	b=xWwuiK4bAEIaEDcLO22836KllIsQ9b/BITCWu27KVjmr2VV5zz4RcQsTSqc0bB0FKpBc
	 DLJ2KwzHuYQBJcga86RuDXbe0mvGBnth7U8af90KwjzfNqin8IyWfxZNshD3GeT10FL3m
	 nQeYiHdup8UfQIySSkceE3axX2ov3s5vM21862WIAYM97trg4WOZOM1QpNdHMJsy6X5iJ
	 HbPVMfMvoUERK4yqZOTkmT6HixBFQch3M48zIl3TXRD/2byRAV86ABB2WCDO7TIkpcd/k
	 f7GlFMdfkg6e+h40rI3Nh98Tr9glVs1dow1VniHzLd2iWURLKXPSrdNn02qM1jsULhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=axEu/3dgxLhNI2nBtIGO7g+J1d7lMwezgRcbSakx3aM=;
	b=34z0vBjWPS4E4lJhHiiALPvWR5AY3j4Rsb9U/GnwJDOD8kXRDIUEbb9zgPdbv2iXCn0Z
	 WH/KLJ8EUlnakCwIkRkRBhH/Dei8q/QeZ3v0sMq1IZCcFLkm6wXwGBmoiupaNMEq/W8m8
	 NprkCZn/hqlWlBSBpPVsqtbR/Yk4X5AmIVT7L2tvNRbYdojds4CNhmIwjaH8zU/saYVib
	 hPR40/IkVh74Bjwnd0128oXaHHoltphON5+dzyITPec9tipmhH/kQpQVhJ4Tpdh7nwYEe
	 LgT89DFpZVDfgCYRX1yrUk9l52gjYCq3AnMTLvr9nplns8GN7M9Vl+vjpA3URX+Mwzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS2RWGWh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E784606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 08:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS2RWGWh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362311F000D9;
	Sun, 27 Dec 2026 08:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798359863;
	bh=axEu/3dgxLhNI2nBtIGO7g+J1d7lMwezgRcbSakx3aM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JS2RWGWh8hP+yhpd/Z+sHWv+kbfbHehuzVNgIe1FWVSa8hbGfhkd8p+Uki/nUlwQj
	 JPZAOGkPBeLM/D4MeZZhVb7q3ygQoakTxbyklfXE8hNBAm+9f/8Yr3jIp07ijyB4BT
	 55qXOPyfJGNW36VXab1SFfPm2WDRIIPJDzv0P7DzaNyPiOtm7/Vu+6Bd0mnWioueG5
	 ddUY4DFgzy0sixJFUOVPUNhgWcNDlSgBXxv3SnSxvDzvBZzCpCIYw0bKM0ZVbGZmju
	 9ST/HXKHb0gfSeHsAH34kKXWZI97wR6enI431GYnsHz57ypO0N6EjKJZCBnKe4Zbxw
	 AJ5O+ZKSFwFng==
Message-ID: <sashiko-outbox-289476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: validate htree root info before probing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261227081443.3016490-1-shawnq1@163.com>
References: <20261227081443.3016490-1-shawnq1@163.com>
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
Date: Sun, 27 Dec 2026 08:24:22 +0000

> dx_probe() uses root->info.info_length to locate the dx_entry
> array without first checking the root header. A short length can make
> entry updates overlap and overwrite the htree root fields during a split.
>=20
> Validate the reserved field and exact root-info length before calculating
> the entries pointer. Keep the existing ERR_BAD_DX_DIR result so lookup and
> readdir can fall back, and so insertion retains its existing linear
> fallback when metadata checksums are disabled.
>=20
> Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
> Cc: stable@vger.kernel.org
>=20
> Tested: build of fs/ext4/namei.o.
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227081443.3016=
490-1-shawnq1@163.com?part=3D1
