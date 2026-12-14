Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267653;
	b=gppDb7KBi/JrGRaeQZdFsGnEVX6BYn0OP1VNd9H1kaYa6RMHX6ho6LpqCtUY++UDOeYa
	 a/GyIE8vU/wfBDlYAyZS78FkYZvUrTDNyqRlVcqLm2kyotC3Xfl78JidsNzO/fmsoSMuc
	 LqojodKuBcf/HUm8OhPFaoInsyu4A23sPgIkYHX7Gcb/PYM1pfr5FKgSkw6gOsgKjg84c
	 mfwWvxdpeq4X4eak5mv5LgO+iFAF0HSZk/OKRJn/8YOqBUY4XtKMwPI/zmBPrLp4RwGpS
	 6Bp30ygTEDMhdGR5E6oQSHKjEBSdNVfASLT/60H4vvb0Y09prv+63cE2t4No1Nse2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+k2c7+eJqVqQuIjPZ4Lo6vJ4kVydWGmtXTvwi7QoVPQ=;
	b=vKI0FoJkoE3j4MNltp55Cb3Qpgh62OZHlsUmTtzRJHqqAUkveiwB3fhO/0XxhI/Xoijs
	 v2nUKIGILOC3m6PFpHBT6HaeAWVL66XB48tDdtY+BNqK7W4c6989TTMYOOC+cYhl3hfHO
	 hiBsituR61G1/89uZ0wa1wnVRGynq362fpobwSjHR7q7+gcl3Lir9jlFDoVRFwRcSHj7M
	 lDbXE9llIVduoIKK8mcMPJDzVZDpK1fIqDxcbD5x3B2qKU6ogyr6JXAxPB5B0Clu+kuZy
	 4fsae5od4CXvz/qfsPvGQNu0bxe55ApKwvK0UunCf8jLhjx402JvwoNEVPogyBVFMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbZmIr6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4866E606A32C;
	Mon, 14 Dec 2026 17:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbZmIr6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23B21F00936;
	Mon, 14 Dec 2026 17:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267652;
	bh=+k2c7+eJqVqQuIjPZ4Lo6vJ4kVydWGmtXTvwi7QoVPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LbZmIr6ksDifCaHi3QWPVKjuqTUDWS+AQqlZ/fmboQHxjM6OPUMQzYu8mL4schERW
	 aas0lwuBWRdk1zRZpWTN13H4VjGJYswiXYVIuh9KATe2Yg5uC0Xp+fWaJYYHNO1ors
	 w8u02z9gw8PYRp/ffguAUj44+K+J2BFoAE0LAWf+wAjMWo0Xd4Jp6+jxLZ+GmLVg2U
	 WTt5IXwwkbSPZCubhJUwWYdYfNBga6ssJwIIREcMT+vuEd6GLlBrYJqCUoYL5WjbBn
	 mQH5KRn5guSJWKxBkDbrxVcEEtAxwlNyiqWHhzcwzWlPWPIOPaaPyaiB1wLX/mCrXT
	 e2vZdWn5+9iPA==
Message-ID: <sashiko-outbox-269101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: linux-ext4@vger.kernel.org, ocfs2-devel@lists.linux.dev, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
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
Date: Mon, 14 Dec 2026 17:00:52 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 3, 4, and 6-8: no issues found.
- Patch 1 ("btrfs: don't report ranges in front of the fiemap range"): 1
  potential issue (1 Medium)
- Patch 2 ("ext4: continue EXT4_IOC_GET_ES_CACHE behind a gap in..."): 1
  potential issue (1 Medium)
- Patch 5 ("fs: copy fiemap extents to userspace after ->fiemap(..."): 6
  potential issues (4 Medium, 2 Low)
- Patch 9 ("selftests/filesystems: add fiemap tests"): 4 potential
  issues (2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, 5,
and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-fiema=
p-kbuf-v1-0-f7b64765130b@kernel.org
