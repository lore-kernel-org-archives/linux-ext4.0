Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216782;
	b=b/ApYAVM6utcF1qz77a7BcEvbDvmzTBy5YiPml9JT6OV6XMCZrQ0iSC8MpW8eUIeBc0q
	 bwQmtQu4fCDOJJenFAjfVKSUfPhbaPuWeD36fc03K86sColF4PCsCWfnvkMQ+Ep5eZQQc
	 ryYwjMdjQQhrukS0yTZ89CfQwwyO2Rh6hMIAsP3aw6xItU5YMphowj7saJiNfgsAHx7qN
	 U3/idBXHqQxmle7Q862U8UyqZinPqEUmBu8zZEphqr7+gsa0lhLvJAVJ5VGgnQU9y6qf2
	 vrvDLIgBvvQ7wsrEpVDzeYKzK1BqzD2Mu66YuDQfoleoxzIxna8mLnB0XNSc6ec8s2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/59eebHtu8JMCi88cBog1D7i2PL5bRiwQQIWAwOBiUM=;
	b=0er/tOmC4vA0IJ7Qk0IdHvDAL6CM08+gWNl6DqPRNFR5mZZEOP8Xa7+yHO8hC3fuXKI/
	 G4t7HDX8ZXQTR00o28Tm1S2Q5TW+iyvsMtbMK1o/V2oV9+r2K6rLsarlJeSjTFiFUQmdl
	 FXsUkyzqmo95JjXDCOHA50irG1NIgA5BknIxdW5Eemp0SCbwRMK1Ilop7LNJgua0znJa1
	 9kBfa0AAazt3s9zh3d+blEtWED6Im0rE7faYRs6It3zyerQ1MvlcJykNv5l2T8JbCmU3b
	 HNPZfmviMwJt1F1neeOhE5h40htiqqTOVy9A4bommDeAQFXeBjwXU+dtQFzv7QR6pNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SN06LHFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2907B606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 02:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SN06LHFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93FCB1F01563;
	Mon, 14 Dec 2026 02:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216781;
	bh=/59eebHtu8JMCi88cBog1D7i2PL5bRiwQQIWAwOBiUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SN06LHFp+IglamDlQXmMhsdhmNVLQ+OPqrZ1mTCU13L4nC6gwebeomvQnCr1kQzxy
	 LdRybUQ5TdeEVwDC0WWevr/PJEGdFOZMx6pwS8ls7ITfdKgbTQ1ck/48DpIboaUWKW
	 ArJbnfajXNnqFETqhfx2OP37fpqAizeMOiYPZH/prly/oyoG9PwiZafnAlTeJG6g8P
	 fhmsJprdnyj9xK+5GhQzYnrJqFOufmDwvIHNPKbjjejJgWLS1Yse98EJRKYEyXXPP8
	 VFC6Zb222BRq10X4Yst8qeRt//HLifp82E6eLHtG3F9OvfBsnbF9k3ZZ7e/UOFwdyE
	 ADrDyJZUn+XSA==
Message-ID: <sashiko-outbox-267705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] blk-crypto: Use RCU and hlist_nulls for keyslot
 lookups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214022608.72385-2-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-2-ebiggers@kernel.org>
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
Date: Mon, 14 Dec 2026 02:53:01 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2 and 5: no issues found.
- Patch 1 ("blk-crypto: Use RCU and hlist_nulls for keyslot lookups"): 2
  potential issues (2 Medium)
- Patch 3 ("blk-crypto-fallback: Pass flags=3D0 to skcipher_reques..."): 1
  potential issue (1 Medium)
- Patch 4 ("blk-crypto-fallback: Selectively avoid the kworker f..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214022608.7238=
5-2-ebiggers@kernel.org
