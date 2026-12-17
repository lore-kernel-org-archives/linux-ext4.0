Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494989;
	b=t5oKiwKH1PBtD/43oPriDbQYUkwmMteQ0DUUs6RnUlYSOx6ew3NHg85m0O0y39vXfTPh
	 5ioCLbXCJzETQUXQrj9yH0WjqPUfMy+eIrXW8l9+jabUcW8JUEaU+u4pU43tgeyYBGnHp
	 DhZ9DjTFO96HHN2UyJoVzhTuytPC1g8/gWw3E+Njyoij+O1KUth3iw1T+B0/c09E7tNL8
	 GXFXlebmVLVoHp3wUOEZK5TWC704XT5XNLRJEPRRDZs4QH0l9qlpkfMAZjmDYXlzX4Skv
	 rYDLWbRdT9578rRPJssgP9+wpZKMG/SV7uFbJbFPdLmrvmWDtykIv3kmAdxOND8JEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OYoSnIYCBKtvykh3sMNkPTZuY3Em4GNKmEvB9Yeqqfc=;
	b=U+rg+d+m6966WbgHN8OKgjrI9lVQEoqmVddZRi4hrcUypoYJsTkSbUFLzI3o8TlzXOtt
	 61YEqPbBq6rpTBj1now+BqMN/B/CqMXccgZGEyQ9LMzWe54DsoDNQwyyL57o19iVK7L1t
	 ea1aSqWq0uwAXeiCOJ03ItpTXskbe40R+J5jI1tbJxw/N2Ce7f5c/N2MSD2tsjjYtyc4y
	 tDu9e8403zHiQtpfgt5EjoMZS4PG7/I0kNfjwrsH/YFKgl0LKCcAURmOoR88OidsNF5l7
	 rqV2/mc/chq1kR94atocN2WC1AndBfXxPl+LldBPxScTttlxPMyFNMX1ltQAuoPj7+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMCZFRQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6185F606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 08:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMCZFRQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6DF51F01564;
	Thu, 17 Dec 2026 08:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494988;
	bh=OYoSnIYCBKtvykh3sMNkPTZuY3Em4GNKmEvB9Yeqqfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FMCZFRQ5NtLXFf4y/xJT/AXZkIc+vkmvkyD0eeKJ7z5mT7g5QVJmQAM4CMEG1n6sB
	 X4gzNW8cSMBy/Ddb7RL7md2q8D7MAoOWdEWsw6KTc/1ihLE0Gfp6qOI+UzVkt0m9pE
	 6rqpUUWyBj8qN3LHilu19Z/PV2GJczE2hEbzH9fRjZljo632+IpmunccVip2XJuCBY
	 BHPsww8A1afr9JzCaO4g8Do1uPSfObXRdnoxdu8LpGyVzsmHDu21xX9GsUUMNzwKaN
	 b35eraqWT+IKxqaHAME3gs/WxZrRKsyiYjXuXrLcBdzWIq1Wk33HzFyNhBu9cITPTl
	 o4RQU7zxUe/kw==
Message-ID: <sashiko-outbox-274758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix use-after-free in
 ext4_seq_es_shrinker_info_show()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261217080126.862204-1-yifeichu24@gmail.com>
References: <20261217080126.862204-1-yifeichu24@gmail.com>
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
Date: Thu, 17 Dec 2026 08:09:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: missing Fixes trailer for commit eb68d0e2fc5a
--

commit bccaf805a040dd3bf31719078f8ec2574cfada99
Author: Yifei Chu <yifeichu24@gmail.com>

> ext4: fix use-after-free in ext4_seq_es_shrinker_info_show()
>
> ext4_seq_es_shrinker_info_show() records a pointer to the inode with the
> largest number of extent status objects while walking sbi->s_es_list
> under s_es_lock, but dereferences it after dropping the lock.  The inode
> can be evicted and freed in the meantime, resulting in a
> slab-use-after-free read.
>
> Sample the inode number and extent status counts under s_es_lock and
> print only the samples after dropping the lock.  Use the same sampled
> all-object count for both choosing the inode and printing it, and clamp
> the separately sampled reclaimable count to the all-object count.
>
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

[Severity: Low]
This fixes a use-after-free introduced when es_shrinker_info was added.
Should this include:

  Fixes: eb68d0e2fc5a ("ext4: track extent status tree shrinker delay stati=
ctics")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217080126.8622=
04-1-yifeichu24@gmail.com?part=3D1
