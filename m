Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596175;
	b=RnVDxRae6UKPPUC88hP372pNP7H7BUoqbXjIoj9celgzjwg2fNl8HHIBUzsrMiK9Mdi7
	 fPux7tkBL2WkXaR1F/FizSJ85sgBP237YNm284fdhfacAvVr1g3o58hwBhmXFE47GW/G3
	 RoJO7TR/rCfm6GMWOHPz3XUI/bARRjxD5eUOqQbqwUIEAAaFz2sarxFH26FN6KZf8R8HI
	 mNSMozM1po5UWm1x5z60q0IPsi84Zehi+l11DDqTLlHjkVbnX0t5bJ7XgDFeNuHheSun5
	 QWB8MW7+eCMqFBmlvFAKOaGyff9+umqATPnaJctPpHKMWCAt8kv21js0dDyAIRNNlQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dd2cIlROGL/JvenwlwoPrbraq+/ceXUxU/hNQt8ubcc=;
	b=Mi/09/I7LGolSdj0OJiDfl/dnsjlftAoYe3vZKBo2f8BgcIi/aDk4SI444JcjOwD541j
	 p+5xINfW7QplJWd/sXrHxcsRCGAcl0I6EQX94zi7VSDvDvVmeVHwXlsng1HuOCvqZSEE4
	 rRoFe56jL+BPB2PChKkXmCGY8r2omr11TjAZWg04A4QWFI8j+f/7ipA2/4EiquQ+Kg3Lq
	 x+xC2PhaO6ALnnEDBGw3E5oC+yH74OSCamChiJIPyn8GqY8ty+frJRlStB/JTJKY3q+f2
	 eDjaIZylqoR36D351L/L1qLC4r6oxmJvcBl5jZjVwUxKa1vmuaNAU8BoBfOghmlLZWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxahySRe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81CA606A32E
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 12:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxahySRe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3859D1F000D9;
	Fri, 18 Dec 2026 12:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596175;
	bh=Dd2cIlROGL/JvenwlwoPrbraq+/ceXUxU/hNQt8ubcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZxahySReYKU4YKA/OZmfHr94eMpO7KlkJgJS/E7UeUerLotdUiyWOzJApclbvq1N0
	 wldbcxbTLjyUezQT/K17iA47DNaS4uAQefEFB8svBxFQ8wIuD9/3zTK4+nZeh7aTUf
	 IHi00XUcfXox7LzdpqRlHvCH3XK5RMplyZuidfP8XBKqNDjoMRLEGi8j1xQ/KlNn1T
	 DnTCfoCfyJIhRR38hqJvM8vTqv77V/GeFdHiYM7EA5VGoa4jmV07znruNa6aLaFNgo
	 YzNqHQbDvK0gHzL3e4lHsDPuIWCofww7KOcrdMxEOuyI+YyJcoJGBnW+6V04/13rC7
	 1+8/SNlsFL97A==
Message-ID: <sashiko-outbox-277572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ceph: return -EPERM on inconsistent encryption
 context in ceph_atomic_open()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chao Yu" <chao@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218120533.2866891-3-chao@kernel.org>
References: <20261218120533.2866891-3-chao@kernel.org>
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
Date: Fri, 18 Dec 2026 12:16:14 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218120533.2866=
891-3-chao@kernel.org
