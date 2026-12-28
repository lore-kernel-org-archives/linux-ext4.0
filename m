Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467416;
	b=sifjSqLwyI01BzvfsCvLRzXVmC9wfXKU1d0r2oenKJBaUv/9Q/aEI1qrALK5f8iJFN1/
	 J6m5Ty082/sjHB9imjrAPw3kCm7k9Sesx9ShzW011VTmUQRQoH/JS48gu2Ya8u/pJEcvQ
	 FId0HYZKtP44LH3070gzBfSfHZ/OofU/ojQxOCKPOFwrBqPwNFqR/es566Q+oirdELFuk
	 p1wsf4p9GMfd9p9VPVQOhsLwrrbVaRYCcWMxRTDv5ZHtLldbDopnCYdU3H34+GaAns8in
	 TeXVWEOh4XebA47u8ttFD9ePhaz1IwenM+XGXanv50aBGhjHfdcMycDrOkACifayqhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V7NMNM11jp4L203t0KjD8zPcs7r1EHcyjJJIM7bH1Us=;
	b=mBSZE0SZ7Sb/hj99o/LJvY28q/ivw+7jkOj3N1pCAqObBuLqxJIOrBHECeOxGfIPPQye
	 XB0FOz+EIPnGR1WFETgYGALvlasXwW/P6JmVsjuoHHVKlLVtw6/ZpG1Aoq+5R0IKQE2TD
	 ROjnpDaj8wY5zJe+QPt94dD+fq9y8w5ld/VTzUaeu0Dt7TrEyz6TbWMdn9a46+wcjWLhB
	 YNL1XMAP36YgkCAiBgd9mtnNrfk30N97dOupQNSYU7lZHZdKL92vW72x4ND45u6yAmFmQ
	 wY6wKzU92Bm1I2znTj57m7fON5vtyFVpq5yJIGb4t4HYd5+nEdE2T7zzmpnBeKzOaBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2eKnxxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79251606A31F
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 14:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2eKnxxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34AD01F000DA;
	Mon, 28 Dec 2026 14:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467416;
	bh=V7NMNM11jp4L203t0KjD8zPcs7r1EHcyjJJIM7bH1Us=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A2eKnxxSxhWpRttN5B1DwtJGO9RTFq5zli/DqDtcGistz657DPhn57N8fDP05FGrK
	 J8I575hbmlNi6E9+OOFDJaSf65UfrlSfzWFrduztNznszqaKpjU6Co79rN0+z5Apt3
	 cdhsj6yTmFqE8F5AbOWNZgwASK7YJ+FU7ggHngP7b2ehcce8hcVQI/J+LeLhpwjLYX
	 q8OinqU8DzSSwEthKFpEGtUv8e5A94yhYIgJRqm1a/zhRJm81k7QcdMnbml9W2FXq8
	 qPvI4AymKKDpymOafUpD8FbbYBvg87MU34YOOrdL8slOtB6Sfn9Ic+6yr3UOOC1A/I
	 1pZU1PfEsgAQw==
Message-ID: <sashiko-outbox-290517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reject encryption of indexed casefolded
 directories
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261228140618.3605718-1-shawnq1@163.com>
References: <20261228140618.3605718-1-shawnq1@163.com>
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
Date: Mon, 28 Dec 2026 14:16:55 +0000

> An indexed casefolded directory can be created before encryption is
> enabled. Its htree may use a hash other than SIPHASH, while encrypted
> casefolded directory entries require SIPHASH. Later lookups or
> insertions then reject the existing htree as corrupt.
>=20
> Reject installing an encryption context on an indexed casefolded
> directory before converting inline data or storing the context.
> Unindexed casefolded directories can still be encrypted before indexing.
>=20
> Fixes: 471fbbea7ff7 ("ext4: handle casefolding with encryption")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228140618.3605=
718-1-shawnq1@163.com?part=3D1
