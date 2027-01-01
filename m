Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822740;
	b=mU9mEn67IVBBeD9GPlkrdBMEfapkGW0JJR6S6ZW3vVc9obV1gVG0RXWypCFXFrqqwSjA
	 sgaK7NeJFvQDQ8XT1bc+CfnPvh1VYM/uz0ypMyR1zwNeWsFIcaUuTfGfpBDvwmbe2zyQm
	 wvwV0c3jHD4Sfu7d15gsDT1XmKFhWuJSqzB2A1S37HV5zjdhSHaeg2FDbLB6+mIPSwpnC
	 3yhhYiXr3wO/a4947/KBjH6wbZJno1wUELAwQsCDwVw+hCjPzQT9k7CreQvlMwOds3EuB
	 v3oQc1IH9Md43iFCMtqckymrXtg5zW1IDT/Sfi3XOu0OPs5BL9+/swWfOCmXn77PH0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ptsHKThU7EkJJjfLhkRvXnehb1qzPiLPUll68xFsLCw=;
	b=zDNNHs62jdJgLJ1mO4SlGiXtExvDHtIjqYAgnBe34ZS/UF4KHlUA6eewgyG7sDtR8Ov2
	 Mpu1ImB0YDP2RlPlGFYJEcPxmdLINThHpxOyp+OboGPPyvjpWZtIpfI6QSS64oefw9KAU
	 tFbwXTMnJ43Lqw/QssKeFAfBck6SL7tpqQXfpJsr7HUJdQ0JY+ovJyNbgCL5ibVBW3RVn
	 7+D0SvTr7Ules5qsq1XADHgAoG1HaIQUuw3a1syJrzoCoVPlwKiBcsdjj6oUvp/RVsjFG
	 XX2+HoByN0nWu873aoE1e6n5LhHji62b2qFC6xiQ3ZhoJSrX9W/0I4pHXc4RZZMoKAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVzymBWN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C32606A686
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 16:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVzymBWN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9F71F000D0;
	Fri,  1 Jan 2027 16:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798822740;
	bh=ptsHKThU7EkJJjfLhkRvXnehb1qzPiLPUll68xFsLCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JVzymBWNAU2t9BObavw2oi3ubXqhcN0XnfP6521fOJ+supWAHS0xPtRnH/Ca0Swp6
	 2KJbKVftz1ERflRPEYBGicAm4ltfOIpl87pROfCX5Lf1Z4lk3twmhUwntBragu1XGJ
	 YUeNkMjaf5JAN0aduwAXSu5RfGyVT+CpSNjez+v+BrP25nA0HFh/m0s48MN622BQmp
	 lYT0PNo3MpiS2A1XZYzfWgCrwMWpdhTvceOHY1tVeai5e0KnePtrhZ392oz1uD8fjI
	 kj9Pfcn7qsaMAgDDkJF1IhD5i0kONh30cEKw8AP+m2XXmU1IP7OSDOpLOLCszSUcPD
	 Whl3Y/daZVmNw==
Message-ID: <sashiko-outbox-294867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] ext4: stale data and lost mmap writes when a file
 grows past a mapped EOF folio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karim Al Houssam al Jobeily" <karimjobeily@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101164304.472307-1-karimjobeily@gmail.com>
References: <20270101164304.472307-1-karimjobeily@gmail.com>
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
Date: Fri, 01 Jan 2027 16:58:59 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ext4: fix stale data and lost mmap writes after dire..."): 3
  potential issues (2 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101164304.4723=
07-1-karimjobeily@gmail.com
