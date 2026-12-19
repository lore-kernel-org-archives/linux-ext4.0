Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655329;
	b=21Sc2xOpForfyPV4jolKOIp5se7owgfu1LqFLAKLciPbw9Ad7iX8/prYBIfDelFE69S3
	 6+gmH2OPEuWXTjBwPqoWl/wNMPseimsAZVGrinyEw1Fe3p1KTC6SvuoenRVk8gqqsx0cp
	 CATeXG+VFQcV6tWKyocEmZh7gNkcvDkzigkDhv07mssHD8FPIgf62ggP+A3/8U4MJOEHE
	 lVOeUoddcK3OqL1mJ9C3Y8TvMcN9ZAtZz3WPn/o06X2FauSJHUcGUT/L0DYBmp+T2z5oR
	 N0B6IjnQ+6W1kSSFnxG3FU2sC/gEsOCJy68Bpjthz82RUI3PmBhEtI3YHIkpXPwR3jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=27iFSmkHR+mqEVgANjzLHoBKcb89o+Zy8J2itXYuA38=;
	b=rNduAr1B8zY4N9aQoYcuoz8Px0Z666FPM7rh9a6VEJJ4jAnmksR7WUvbC4H6eaxCWb+l
	 DOtf84/U1QJTRraXnSgDSBglGPi/+UAKju3C+tmx1ABYisi2xR//u78iGB9NiqNdEalhl
	 E+LfFaSnQJ7wSukrxsDXw9FFdlXT2tibHlkpklmIS48dqW3zfWT8O8GvvSzy7MPfJ2/B4
	 vmgQniB26cWrWGc4td3l7S7ls77PMdF6+10jogyG3kE64Dh9xIraJnhokTBM66/LOuMNl
	 j6QnbN2V7fnCCTFpgUQx8b2BzKJ+mOWXmSHxWUdkugQMpW7aLqotukfjgVOqaZkNvTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAvux42f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810CE606A32D
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 04:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAvux42f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFDF51F000D9;
	Sat, 19 Dec 2026 04:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655329;
	bh=27iFSmkHR+mqEVgANjzLHoBKcb89o+Zy8J2itXYuA38=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TAvux42fEKMgRxAai5mySazONIbXELUDjVYMnYP20gNC75U5Zf2YTAXJR4exA5lSQ
	 R1XQtEkq6ytePW1Mi366qdnAR4iLCRcGMRMHxsCI8LQRJVK9QhyprxONwlydyv0qys
	 cp3WUT8w+xOLnWgKLWCDG4uW5mZAiYwkKBjLqy3xWfYs5MpGnUR2kQRaApuAu1tMe2
	 eYtJTGuL7g9MzczngdZWfaWq48Z4Mjf850CKLRy/J2vKZNxHZofLO5vCSUmRLmWwqi
	 KH9pS2kzYj5AkQognxirGkkGej+OBFpEaY7JacbPkbzYK4rOK5w7Qu6hkYDa7+RSqJ
	 NuryD6lQGT4EA==
Message-ID: <sashiko-outbox-278997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] ext4: clear dirty folios during writeback on
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261219042308.106000-1-sunjunchao@bytedance.com>
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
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
Date: Sat, 19 Dec 2026 04:42:08 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("ext4: clear dirty folios in ext4_writepages() on shu..."): 5
  potential issues (3 Medium, 2 Low)
- Patch 3 ("ext4: clear dirty folios in ext4_iomap_writepages()..."): 4
  potential issues (2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219042308.1060=
00-1-sunjunchao@bytedance.com
