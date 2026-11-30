Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061165;
	b=mnCrDTHnESTsv9wkhmquNnziMpgkAZSIJ/8e9+ANAaCH1Ld9DtNa9ShqCD61zs8XF/0g
	 34wL6O2kKjR8PspDJ39whnkNkwSNESLv9RisuClm/FdkLXdxQ+cJGD6rmpGpU9hx0LILC
	 EwMmxi2V4PlgtubZM7UpfB/mMFP1TgTYoj9mpn3uAirfGZMivR4vUq4DfsdjQPa62hkDF
	 pEba0yVV5CQZmU/LSqMJRvaE/2T2WcTEkhayyS6skBW7ytDSc8PLqEaIKWkevTGirh56z
	 c+Sy5dFNY9Ia0gtPz2+hMYk/fvLogDWy6WVJZQJ6WdKC80VRLyFdhGcQSSmnWiLSZXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ulf+kXRBRdKbm9ufy/w4zIJucSQ+BzCD58Tqfk67phM=;
	b=N55kwLgjt48QY8z9Jiqh1cVyOXX7FUXXNsEG8nwedP8Mq5EEaLSr/yuYnBCcISsmA+Va
	 jUeRDFotImsoXIIexSQAMO3AxUaEUHDksHNSL4zFIvcEALVNLiMHw0emNjxepGKJwNoiQ
	 rDA1eo2I8O3Wnuwfdgp/R98m7vVCcQHiRcUCUC5RdJYl3QAagUOeV2OTWu/TAkROLB4Al
	 tlzQBqZwU4kvVFzGdjhtR7jbP8aFVTYT1HGxuWuky+t5mywuvU7q3BFH6czkRqCVTndgk
	 Ie6y1nm54NtiGDQ9P40kuj3LOOP4XuhhWEfgfCKjt+IJiQVTDC3aUK/4f6+KZXi9MAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NE5xfKYH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C27606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 17:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NE5xfKYH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216791F0089F;
	Mon, 30 Nov 2026 17:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061165;
	bh=ulf+kXRBRdKbm9ufy/w4zIJucSQ+BzCD58Tqfk67phM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NE5xfKYH0ieFbUxSM0tpXWDPjJvKhHidM7Wgm2vy9BZwmizWpOAeoZGVZ7acbfrd0
	 Y3rW/90f/r4KdYtee7nXBkhlfVHMo1Z7h462qcF3Nh6bNLFeoPz0huDHfi4awmBm2D
	 Z7216MxfjV6ttliDGtcweB+UU4AAvqV6N28aP4Jhn/SkF0xTYH25G/TUbu2IcE/1rR
	 SVDznk/QJ0ub+F6s4r9l00GhOV7Ayu9H8UeRQFjkvZabf5JOnxMW69SE2MOeeMYzkx
	 /Jr1LtJGzmH2gKlXtebNe0Ka5MKcPPSHhOrc8fpquVeZYV72zTBAGcYQgNBSA7ce8J
	 A82RkJy/Oa7fA==
Message-ID: <sashiko-outbox-241750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] ext4: fix concurrent fast commit durability and
 tracking races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261201013742.1562967-1-maxing.lan@bytedance.com>
References: <20261201013742.1562967-1-maxing.lan@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 17:52:44 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201013742.1562=
967-1-maxing.lan@bytedance.com
