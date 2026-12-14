Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216364;
	b=HjB4FI/Sm+9267GOx1SzrE2qPiAyskkqjyzRTKZya1a7Vu4uNd2sUJefUjITdOr7xsjE
	 c60nx2b28Qi9lg+ERNtOzNLAJ4Z6zxDDPjEUzgBmImFNpYkrO7Pw1yEXn8J9c4nihgcrU
	 6Zm8ryqP1SLuDRwHcMtcw+emwRt/jb2ZcHWNMgV1bCCIkzPZLoUmzu3Yh+i20hN2MeTNZ
	 BWsm0FWJxURTMOKSWmWLEL4C5Q9CGWUbj5PLdicNPcIfmkq5lmJOYjh7TsKzdFTZAoGkt
	 JYoyaAllU748slOnv4RvTT1K9r3fwGdrr3PmiAlR78P4SiCQO3/ux/L3UyUzWYzU0Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nQhWoEI6U2bnpnH9gv7Tlz7MjCsRRi+4cWVWzfw51PI=;
	b=t9bPKn/rSLZPU/HbL+dR76CaCdeOVxmyIW1Qx0v7p0eGjMK+Gyfm7Df8y4xFxApo05Co
	 kLo+qTbP04mBc3l0+fs0Zfn7rQ/PUoa39O00DafafJGLade/q8QLegHyENzrbCTBaRObD
	 ln/TCl0l26+iJldAdZm1DVDPIHoEClMX0tM7vYORIEByvbsy4Bq3r3XH7IKpzYFOtJuDg
	 kdGDt2v0AFOWko8FmP7XRmGGo4PdPG/V8Ht0aC+jHGXio5wEAfA4IYoHT8qzWz54RqcB1
	 KOVrFeZJFwKVc8Bth9LZVVOxn694YZbd1c3mb4GD6xSFalb3024rZicCFO8dS29+4mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxysRSV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73ACC606A32E
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 02:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxysRSV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2336C1F00936;
	Mon, 14 Dec 2026 02:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216364;
	bh=nQhWoEI6U2bnpnH9gv7Tlz7MjCsRRi+4cWVWzfw51PI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GxysRSV5HOYJ2HjJkS6AWzUbbyeSVkX1QT2b0WItIHH5V24Iw0JSq1P16T827ZVBh
	 0PWogvq4s2E9Hwj8/Ddb8I4/Av6lpI3uhnYbc8JmqtDlQa+4QqhFmzJFqsyRqTtROy
	 Dc4iEJTrqBFGqnzKwyiyrS1mXmIZ0ABnkn6P1L69hkxnuk1Sy4BFX7a4dwPpxe7Sgc
	 wg1pZIx7nvrkVNpqgEX4PzQsEDAjO/MuLjuKnkr5BgmYbGYea20hJusN3T4a0ul+Iw
	 aVCHh1ZQVMclo1CcMWbNNO+GKMb37FyP4jG8F+iOFtASVVxn5rOQG2VYlRhkL+oi/Q
	 fHOUiP8eDnYYA==
Message-ID: <sashiko-outbox-267700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] blk-crypto: Avoid kworker overhead and optimize
 keyslot lookups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214022608.72385-1-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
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
Date: Mon, 14 Dec 2026 02:46:03 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2 and 5: no issues found.
- Patch 1 ("blk-crypto: Use RCU and hlist_nulls for keyslot lookups"): 2
  potential issues (2 Medium)
- Patch 3 ("blk-crypto-fallback: Pass flags=3D0 to skcipher_reques..."): 1
  potential issue (1 Medium)
- Patch 4 ("blk-crypto-fallback: Selectively avoid the kworker f..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214022608.7238=
5-1-ebiggers@kernel.org
