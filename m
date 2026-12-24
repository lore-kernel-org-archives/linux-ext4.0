Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083994;
	b=JzdT0m3k7MHL3n4nK0AKHQCxUIYRLd/q9PVGcF1t5m8viNbAHHP2/BoasEXaJgOWJhM6
	 egd4ZYxCjrx00xEUQHcz+EX/lMJ3nMm0VPUKfQoVpp+HyWu3oUNqzavDHAkrH//5IJuUm
	 E3mi9h8mROZ0U6phviNrcsJEkzLbzcnM/4VanAE9SA2ZJE4f0Lgbr6tbx/Nuz2Vf/EO9M
	 qaxBE7xOslFjKTRq+bVNk6cPa5QBwZVKJeMXdoOWfXu3C9nNGIYCCFhiB9pZ8301Jmrs9
	 MSgYUazp/nUrU3mH3/VdFQpkE+WuU7qjp7DIbIqNw6JKNjudZJwTtAINIxoG1aY763w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083994;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hj3ipMDyHF6NzKFWDoOcGz+T/6mkC7IgGOx/yRSLd1A=;
	b=d3U+3xxdFdDuTkm1kgpjLO7nn7CmwN2qmUtVw7laHoY/QYOnoA7FRkUhWDjLrutdPNz4
	 y/wHhFhlRF1j0KrRUhwo2F4mF06Qng8ZNM+swgm0p2NTlSoBFfvkOfKycUn3JSgkiOauQ
	 cY7hIMB9ZRYh3s82/hq5xomOz6stBGEg9Kp5r76lzz6C39EZsZ4DMpovYnvhLevx3DxrJ
	 H2LvnH22Hl283dcvNC2Cz9NZNRHrOlQAWdnGrMBxo3dNmWTGHuqOQvgzjFnXEgSxXQmm8
	 ipfiJXDOBxnfK+yg4pFffKVJngRzWnrx3ECKnEZrzMEYF2NSD8p47GYAbmDN4QwgqwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjGee+hy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D290606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 03:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjGee+hy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D090D1F000D9;
	Thu, 24 Dec 2026 03:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083994;
	bh=hj3ipMDyHF6NzKFWDoOcGz+T/6mkC7IgGOx/yRSLd1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XjGee+hyOVReBTiFvi6Ge1Es3BCOpfhjBy2j4OYI5eexDqwMJCqmeUL5rSxpQiniw
	 XuaGn51h50wvbcBL9D3Z+mKLdVUB6YINdwNoKQEX6Wu68wI62FOuFYtRwA/m+31FEb
	 z8uUylJojlm2crHkrP1xVqbn/8ShBHFM6Zl6mIs5B9iKERnHhxnJwnUWuw9ayHPWnc
	 SVYL26X0CXC+itIfDSYdD8B+VLFNsZuRwyXQrdxM5l8sWsBlCQYV36P4Sp9o3yRtRj
	 YT1RJWf4LICxfPlumNTbEH3NgC2dM6myySgRobWc2R9SLjrGIxY457rDoYQiGoYrKO
	 GJlR8Ay9Fbfow==
Message-ID: <sashiko-outbox-286834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] generic: test fsync after a freeze and thaw
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261224-fsync-after-thaw-v1-1-9453be44347b@samsung.com>
References: <20261224-fsync-after-thaw-v1-1-9453be44347b@samsung.com>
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
Date: Thu, 24 Dec 2026 03:46:33 +0000

> From: Daejun Park <daejun7.park@samsung.com>
>=20
> Freezing ext4 empties the journal. With -O fast_commit, data fsynced
> right after the thaw was then lost in a crash, because recovery ignored
> the fast commit. Commit 543341eba8f4 ("jbd2: don't start a fast commit
> while the journal is marked empty") fixed it.
>=20
> Check that data fsynced right after a thaw survives a shutdown.
>=20
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-fsync-afte=
r-thaw-v1-1-9453be44347b@samsung.com?part=3D1
