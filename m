Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911653;
	b=ILjiTjQ9GVQEEmFuNda2djuozQTN/yiJcaOPen6PvUvO4WNJ5pQrXkoAHgVldc5Rn7nZ
	 gM5JdxoaH+wFEJvVm35bEMuqHSE4uNnMU98ZBIYXBo0BqfZ58eejuK3E3K9gHK7F0rASK
	 yujJwsLXnExKdH8uDsEeT2VtxAejDCTALuCS+x0UrtiSi2Rahxf9X1xewRWyD1yn8gcVv
	 JxjUDWzTwTZviT9NISi9xjbwN91gAhpgSxdCaPxSbzX2Eg/gRcpRH0QBLqTM7a62p1RHz
	 /ujAd/Yk1PGjcn9Uk33/nnbWRmjH8aS27TcLy3gQdZl0eokqea4DYdu5I1/HOIx3rhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2xitf9DQBNX1Rb9T6PnWUg59/QygUP5R2H/WhsX5k6M=;
	b=0m3z7Gc06yX+o6hmFtUEZwHRA/VColPQIR8wGhS6FyDqRawRMEdzMdxwaBdFn0Kr4phY
	 91YR01ex6kfB4s9/m9Gfz41Pg0gpUanrYF/dURJvBpR0zj1u2143rqhVL5SBR6afPAPfL
	 kFOcrcf9JNNhGAETmKyePjUfwMbHCtRLIo5khmXJBA280QkUi8hbEwv8HmiPm8+OnhFoN
	 DZIMgM3fNtYRc8PhGA8lQDGzzFsZxxiiNH2d8NKIHQuyc1xBxrVFjQDHO2BXCh0GUV9fo
	 IiX3oIm4caZiAharsAFPjUgLqnPR34vuhfOWr6agLrV6ZIsQqoNrCK4GW/h3eHjK1rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE30mD7S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3CD606A337
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE30mD7S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E25E1F000D9;
	Tue, 22 Dec 2026 03:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911653;
	bh=2xitf9DQBNX1Rb9T6PnWUg59/QygUP5R2H/WhsX5k6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nE30mD7SVEMpYwh0jRX0UkJzo5wz0XYNMSXhdZVYuMStXvHm5/sLA9/qik6jt8T6K
	 dE027dLk7r649xtaiZR7JV4rU1sNjw77yeFMGUMjZup8Pv8k8JhT6GNZ7BELkbazNP
	 Jxj21asiBgJKXR94WeIPdXLApqAHYwzomPUvlv1lu0f805honhwNRdCotxdoZ25xhB
	 3FsEGH26dhZJo55pUhD0NWUqcgu4wjYTgnYliZoxzGcd+uRQi/SkmSCWNxm/fzKRfa
	 GLo5N0ngyJu/DQTxD5E/lPIIkv1V3xY7IA4HZ2nSn9zIdLbLR1bkDFYAF8XKN5lPwF
	 xYICre76JXZPg==
Message-ID: <sashiko-outbox-283731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] jbd2, ext4: fix fast commit tracking and
 eligibility races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222113706.1478467-1-maxing.lan@bytedance.com>
References: <20261222113706.1478467-1-maxing.lan@bytedance.com>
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
Date: Tue, 22 Dec 2026 03:54:12 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 4: no issues found.
- Patch 2 ("jbd2, ext4: track fast commit tids to preserve stagi..."): 1
  potential issue (1 Medium)
- Patch 3 ("jbd2, ext4: track fast commit ineligibility on jbd2..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222113706.1478=
467-1-maxing.lan@bytedance.com
