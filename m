Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951696;
	b=W3oaEshWLjHZ79Ab5udMrDlI/iRbyLme+zkP1+hCj4/uDp+eX+eMW2JNIgOGYMyS3Jg0
	 BxXfjkv8iE/DEMvPYtzH8OImQ0dL4zWJb6MHQqgPlIuxWCT2krn5kC6vuYPyx2pfPeMKl
	 r5KVfe5X4sURZAmpwyF41hMFQuLipNyFRoRuU9pcS17A73HQ8DdLfTIemLxxfIs5wCrWV
	 4KLZz/2oiZho6OYtI6eFbfPmjYomFcnfZ+FBAD1QFwlq4QTy28GXMaTEAAD3nlhjOLDox
	 us7LcIQFotHRJWFJiHF7hJfvmra3XLv+oOapMCxeKjgHHZzvZoWRqcOooZT8D2LABEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ue4So+ELF/pmDQmMA5k9jich2w+R3hS+mXkHFbvkX/s=;
	b=E71aTtPxVNIuE5VILgoziFxGzrIaCbnYj654DN1RxiD5PWumXv0xXTCmlzTdGRCXofLy
	 oQdcK2UHcfswQZ+OOQQQ9SWxnqrbUcaOIl+3jhWRkYVuXidavLw4+Vln1PQC+a5q4pBQR
	 VZm5DBrn/EqZFhhQOGMw79Uca/1pquXa4VaQ4s0eM/I4sBABsX/KMAnkY87HGrbmwC0ux
	 10y1/eYxoup9RivwhT+cg9fa8o4mcERMMNWf5iAIp6KreLzpUdw9BN32ZNJMsSwdb7KKP
	 VwtbmGqa9oVwS29OSXQZCPvlmeCfgA5dRaoM/p2a8x14UT3OmZ9HEG0UnInUBsH9Osg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6qSkjJ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE024606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 01:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6qSkjJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DC1D1F0093B;
	Fri, 11 Dec 2026 01:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951696;
	bh=ue4So+ELF/pmDQmMA5k9jich2w+R3hS+mXkHFbvkX/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m6qSkjJ2zC6M7GgLLPo/nfNom04r2/tZDnnfRyh7+l9c0hXUpqk2w9BOGLL/BfrqX
	 yZRMzNZWBFI1B5ZIvzimPoLFQgbAc2QIG69lnWquJoaD6PScmqfqGVRCGz9Ek2WVgU
	 NceWVUE7Un7ryCcN19K33vcH/uhV/lzhQ3QK3z/NJ7I2rj/q42DAnDjN6bNGJKwzpj
	 aRdr6p/GDLBGJq3DlLviPx08NovIy4Zlaok0yS03fJHtC5EDRu3fLDTcREYhpV907x
	 oawfXqQMYUdo5b28UsdlyFjTy150mRdhWGTZU0Eodca+Q/PJC2pDCnEbPFGLWJNUNS
	 HFngSszAiu2Aw==
Message-ID: <sashiko-outbox-262292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reserve EXT4_BG_IOPS block group flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Artem Blagodarenko" <artem.blagodarenko@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261211011048.223247-1-artem.blagodarenko@gmail.com>
References: <20261211011048.223247-1-artem.blagodarenko@gmail.com>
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
Date: Fri, 11 Dec 2026 01:14:56 +0000

> Lustre ldiskfs supports hybrid devices, where part of the block device
> is fast storage (flash) and the rest is HDD. Lustre e2fsprogs marks the
> block groups in the fast region with bg_flags 0x0010 (mke2fs -E iops=3D),
> and the ldiskfs block allocator places metadata (directory, xattr and
> extent index blocks) in these groups. Filesystems with this flag have
> been in use since 2023.
>=20
> Reserve the value as EXT4_BG_IOPS, so that it is not used for another
> purpose, and add it to the block group flags documentation. ext4 does
> not set or check this flag, so there is no change in behaviour.
>=20
> Link: https://review.whamcloud.com/69716
> Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211011048.2232=
47-1-artem.blagodarenko@gmail.com?part=3D1
