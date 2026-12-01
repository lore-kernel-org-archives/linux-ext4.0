Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090521;
	b=0UT+8b87lpqgbp9OrwljJmsqNAwpcbJMHoEbsAjq9OILJFIQmxcy+V65mLbH6OcMBasN
	 DzkguuNsyeom/odTwOYhyYtfmOcntQO8QWvzTDYYE067/DM662ymWxsd3Ce3XLK6sD2Nt
	 qgtajp8uok4eXcMfCUXRqUub2NFpNiCTa6Pz3m7vmLkX0h9DEzkB9l4N5Ieb/5ZROyufY
	 o1uD/gff50ghTu5ZSyjMUzzQYBC74Ds3Kb5n+bxvImf2AhOmsFyYuUcUDwf5NyS7h3NMK
	 CRb9Psu8QSVwaRCIp3+DMPTB+jh+ozsqfyLWJnpqw3u6d+217CA1nPknlIWVxueBqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090521;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=29oymFJFUNJcwB4Hb1zmTnIbwJrMd+X47Jn8qIP8tFw=;
	b=ePq/3qcgsb/uiqrSaDPeY6qrdiE7zdNFyiKmxuTuicTsMHWZH9xj2S/TPJ0qVLL+uRM+
	 vx14jYGckq6+x+WMT8YIoxgoXwtK3jj8Qkb3mZtVkiKcx775rQTONQh/fep5wiSRArNkJ
	 fEFXke0br3AANC2yZCUxFKdPZlbE1y10Ip0Uq51L0Jlbz8p7u3xJZwE6nF8atCHCi+hiU
	 rrwoprBR/2IbtX8xpHonxD0Df4oMeaKVDkBNJnEclre9Nu7BpjQM3r69oxEfFFUmZ002P
	 9D+mbSBPtN9CuB6IuxCUxrxdeDBJeypMVxDq7w1kevW8mONbVTzFOPuFjcZd81rciQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0vQvVAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26136606A31A
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 02:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0vQvVAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9A61F000C1;
	Tue,  1 Dec 2026 02:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796090520;
	bh=29oymFJFUNJcwB4Hb1zmTnIbwJrMd+X47Jn8qIP8tFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B0vQvVAUO17AL6K8h92KMM12NkA9YR1W7EqVLr2oCJwwrx4rjrCFG9/vPq7b2KWyY
	 tmcEzShikzxP13xt4WT8xKpBAP407d1BDoChMIaV8EhF2oLzcOkhMm+N5a6p48/jxj
	 A23v3dJYI4j9wdWT/lGK4VQ45qQCqWgN+mWYFQijjSpBX8Dv0RjOl1gOOgvxRfmMbt
	 sklNhwo1HOLpeUBJK8gjB8SNIn7BlleZkJ/H5ujjYBhFyCNiunIwperweqcdFJZ1lZ
	 9fhUJ1FByAh8pH3FqTZDeCjx7gkoxn+jHdh6DhxQeVOSwfp3aYR/+iFouc78gum5dX
	 2YhO6stH770vQ==
Message-ID: <sashiko-outbox-242353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] ext4: fix fast commit orphan inode replay and
 truncate range tracking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261201094725.1223999-1-maxing.lan@bytedance.com>
References: <20261201094725.1223999-1-maxing.lan@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 02:01:59 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201094725.1223=
999-1-maxing.lan@bytedance.com
