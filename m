Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606758;
	b=W7BW/Z1BXzgLgwBZfX1tv7zeeHXBpbsaWEzpSyetIlaW7fAMEVGvKqbLA+ze4l98sTg3
	 8sOSC9YxKLTGj0yWdXIN3LFq+PXRUT1oQ+VKsDjuQzaponqxfqwMvvXU1xIQbTRoyHeG+
	 d04NnDc2QpwdMROfSzx3v6Dr4AMD3nMOrY+do+LLo9RQ0AVIDMfIobauQJ9NJbgpV+FSO
	 h6cD4C3akb6X1rY75DSn37hO5PAvCkx7X4pnC1x5XVpvcX4nLn1A9ViBCmrq0lV1I9p4E
	 g/uZZ+vJ/SX6/U5vFqiLlIibctyAh9zOvD+gVCDqkUFO33Wd2+R4zLLVrTM1NofIHXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UP4WPJM6kNkdtkf+0SDfk7Osz6itHlO/iBRNtvFrSBE=;
	b=L7oCHCxM5MW9JeBmDMptliPKtoDTkiXCD8NbMeznq0w68inmf3NRGIL9egH0MmHr/AG4
	 on4G0q0YbKMq9k+BG/hwl7mp9XlUQpX2E0+HRYv+FsAhrIFel/mZWoNeTl2ji2U5jysTI
	 4zdr8D+PDJLKnJt7tKLr1eurXIHGHpSZlYlmtGmiIGMOymziNGsmdBuPOUH3RAYkBhLEK
	 IRDanqwP6pMZMvATUGwlOIwqaalIdS25M586tdmPVljEhg85SfVztc/YzbBS5i7fDyG8E
	 hFf3H3n3nrHDFKND8EiOSlf25jjpaj4afT7OGPn6ylG5C4lvwntJ8NKIqxX+Ia5VMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/SU3Kkh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F9C606A681
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 01:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/SU3Kkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 945E91F00A13;
	Mon,  7 Dec 2026 01:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796606757;
	bh=UP4WPJM6kNkdtkf+0SDfk7Osz6itHlO/iBRNtvFrSBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A/SU3KkhL7NmB3b+bb1VxGuCQ1wZUAkjQeK+itWVD5Vv7iDj7YZ5aJ4EbUVJdKzeQ
	 cPdXeDc/s1T3ZLMMrT2pRvaKWYh9wd3QaeZPpsd63TAxhCwDw8GSVe293pCzd5I5O+
	 OLMo+gMxCHoDGlpKwGC4V1FBbXLR77t8lRXr34Tzdbasv0dIlITDvJlahxC1ckiA82
	 kVvu7xPCTFmJ+os5KxUnaCOHC+9KWdQSWOBqFSqHWqWzIg/bOrZfd1dPdofHOVvYzz
	 P0LdNqjifY8dZnyuRGEA0oCY/v2uMrioHKWcD+4LQ9vrx9JXDKDEejFMr1iDmKdFN/
	 vWeCXqt2ICa6Q==
Message-ID: <sashiko-outbox-253087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] treewide: fix typo "accomodate"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiyu Zhou" <yiyu@yiyuzhou.io>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261207012226.3663099-1-yiyu@yiyuzhou.io>
References: <20261207012226.3663099-1-yiyu@yiyuzhou.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:25:57 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> Correct "accomodate", "accomodated" and "accomodation" to their proper
> spellings. scripts/spelling.txt already lists this typo for checkpatch.
>=20
> All changes are in comments. The copy of include/uapi/linux/elf.h under
> tools/ is left alone, as tools/include/uapi/README asks; the perf tools
> maintainers sync it separately.
> Signed-off-by: Yiyu Zhou <yiyu@yiyuzhou.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207012226.3663=
099-1-yiyu@yiyuzhou.io?part=3D1
