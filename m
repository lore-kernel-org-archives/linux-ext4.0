Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000997;
	b=DlVcvILDQBH5wXp95mqQp8/DCn+3vgzDKrWZewlojRKCfceMvxULXFw1OaeIPTAQhHyc
	 SqDLnwivu3DjVIy5KIopWpSfhKYS6YOkvMjtujIii4Wb9HgIoLp5rpSUmugwzlE1saKd5
	 DG5tF17flxqkdt7Sr4PRxplSgB4ZsqdFzRGPlKd8Xynlsgvedgcn2ZxetqFN2fyiudOtc
	 RAJVKVrdjPey+oIR9GgUUfJ5EUkXXlEnfoLJ1gUniMCiIz8skqerEbzeDTTkw51whjNxu
	 Y2cTsYyIPRu/p2XUgiG8BFy0C/V634bf5X1PRzDVsAVOxkidoGXoF8HulNgcahXiZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QLy3rTz2YsAc62cBa0boK6t2HqsS5aZqT9707TY3m8U=;
	b=gBbx5yIY9y97BENWHfJSLEBPVEi0kqsIe/3EnEMMYmO3sTnJQnZ6n19hdjtc6vWiWJEe
	 FpBc5qkQCQHgrLQb5BDmz2BaoGdj5grN8JPcUGm0VhBqN58cNw/8ZBya3MaexTXWsK2NN
	 O/m15Siat5uT7uBxN+W3+rvu6kBlnCuO/mLmWxPMCFyAny24eKlcwjHj1PpbaY5yn1erV
	 hlZ/PbNWlA7edI/6cHPxFSts1BrmdHxArQLdM/Wn+My3H/Rj400mqQstmy9lJYbvvVRpo
	 0tfc8lQU3hgQVKF7s8lKm7W4X6CfioJdQ7NyXGV8WBdAbe71YhctAe1Tyh9h6+S4M6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jg3OWxBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D00606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 14:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jg3OWxBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E86661F01562;
	Fri, 11 Dec 2026 14:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000997;
	bh=QLy3rTz2YsAc62cBa0boK6t2HqsS5aZqT9707TY3m8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jg3OWxBRPgxyO8fdihX2xvLXUHAkJQpzv3CSH+Hgj7tay2JT8BphvAeK6vhJCF5b1
	 GO5NUGNmotarWXnzZq/aSvTRO2TQ9kSYQqsjkrpGDjLuf53BphNrWgqGIqxY6yVfaP
	 mHzisXSayLLxGS8sVf774YDE9MkqvlVouAEscR5YFESHZ2oey75BiQ2ceB1AyaQapQ
	 wCqLGfPBUsg6WF/mfSUqAtJXDvt54HPkpIZhiQ8346ubcMpuw27H0itN4UIgfvqQ9y
	 kBZS3Fl/+ZSRk9dT43vrJNAfXnjjdSa4ZMjdvQcaVAuP38r9MM9sbAfjuy9nkNPD5R
	 AI70m6XnLj0gg==
Message-ID: <sashiko-outbox-263749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] ext4: keep the split failure and cover it with
 kunit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261211142010.720179-1-yifeichu24@gmail.com>
References: <20261211142010.720179-1-yifeichu24@gmail.com>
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
Date: Fri, 11 Dec 2026 14:56:35 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("ext4: kunit: test a failed ext4_ext_dirty() while sp..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211142010.7201=
79-1-yifeichu24@gmail.com
