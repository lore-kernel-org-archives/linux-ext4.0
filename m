Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323599;
	b=lYOf//sZaU5OrmvV2yYMa+T0GGP16dxWr6HU1Q4uOhzTmNnzMvpyKYbYz5jj3i43z70g
	 GPPS87aVinivQ0wnReNAVrQU5iEDcbXQyHL4mhxUn2lUG8h1+MaweHPhjtswm2WdFCfh+
	 q6wmAk/3hjruoPc8pspggHfNTA5m8TGutABqOF0EesKHEOJI219LfXGu9q6jaLXrYfyUo
	 8li3GBgj3Di3qd/kbTavHStMn2Ke9g45WVSPLSecrugehg1WLZiW2urlBmqTE0A2XGZpM
	 H5LmDHWprVnrJ8U9tW1y4sN92uIpyq1WG2Ig/B2/ZcxBZjgPIEvLteI/bmWS7vkX0Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bVs7rtgh1M/PpaFMe9ffAkzETNQsJB24yHGrS7Svxgg=;
	b=M6hKPrQxOIZyb60GT7LXVcmIHCQoBDfF2HKkvRBbopKdHhqiCTtYpVL2MBAsmiIjR80b
	 QCe/ScgjmUws8Wmt52Uh37IsyGBhcDjzl8EmlfQfyxbKeFCjvbz+HOaqewHt49qfLqi2S
	 KCP3fnXTzSG9S7sZHaJ+kynerNq6Pqa9S79qY+1f834BQq7TGujmiKJd1aO0siZPju5LI
	 inWhUDtHQL+RVLqrU4bg7YMwCx+7pkLzlZ41syzrzrOtFJT1Ie5UgQe2QDJ4U8vUirYeH
	 cfITztf46jpETnbmrD3ovhM+xw0jdYIlAfBeP1eeMcUvUMKMzOuhiCnmbOR5eIIXwQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLSX8fE+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E885606A31D;
	Tue, 15 Dec 2026 08:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLSX8fE+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357AE1F00936;
	Tue, 15 Dec 2026 08:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323599;
	bh=bVs7rtgh1M/PpaFMe9ffAkzETNQsJB24yHGrS7Svxgg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PLSX8fE+N8839pHU5QjWbwD4/3/kPJAuZGrOFTzhUoq0j68vlc6195UI8My17JQe3
	 lmvJ3Df6GFkg4HumUkhtwTpGdNzy33zDtx5Cwp9/mNZl8APW5ReC2wh6rJ/xn3jl4n
	 e8o9gFGO1ftSTYegezHcvBhjx8pydnbSaSjf4Sc6zzRdBf7jn1JEVbJlfCHg2/m0ym
	 3fDwfU8qlR0ZjSdBzs90cWhCFlJbOukWRex5jXvNopwTIgp7Rb+hlIER5PMhnTUS6O
	 5ATI0iR6XYmUR1aX9SF6Fl2D/GaR50t4PRoTpEltZ7OLvukzdkM5gk+E0lmqshEUXf
	 G7DRXkRE/5pXg==
Message-ID: <sashiko-outbox-270215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 9/9] filelock: enlarge the shared delegation bloom
 filters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261215081231.96219-10-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
 <20261215081231.96219-10-dennylin0707@gmail.com>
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
Date: Tue, 15 Dec 2026 08:33:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] filelock: unprivileged saturation of global
  blocked_delegations filter
--

commit 782b4bd605bbd409a857365ea943c8dd90774fd6
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: enlarge the shared delegation bloom filters

This commit increases each bloom filter in blocked_delegations from 256 to
1024 bits and updates delegation_hash_blocked() and block_delegations() to
index them with three 10-bit slices of the 32-bit hash.

> diff --git a/fs/locks.c b/fs/locks.c
> index 6675aae2c1057..e9de9830368ad 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c

[ ... ]

> @@ -1511,7 +1511,7 @@ static struct bloom_pair {
>  	int	entries, old_entries;
>  	time64_t swap_time;
>  	int	new; /* index into 'set' */
> -	DECLARE_BITMAP(set[2], 256);
> +	DECLARE_BITMAP(set[2], 1024);
>  } blocked_delegations;

[Severity: Medium]
Can an unprivileged local user still saturate the global blocked_delegations
filter and deny delegations system-wide?

Because vfs_setlease() allows any file owner to acquire F_SETDELEG without
CAP_LEASE, breaking and unlocking owned delegations in lease_modify() inser=
ts
3 bits per recall into the single shared bitmap via block_delegations().
Even at 1024 bits, roughly 2,000-3,500 recalls saturate the active filter.

Once saturated, delegation_blocked() returns true for unrelated inodes acro=
ss
the system, causing generic_add_lease() and nfsd's __alloc_init_deleg() to
return -EAGAIN for all other users, containers, and remote NFSv4 clients for
30 to 60 seconds per burst, or indefinitely if repeated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081231.9621=
9-1-dennylin0707@gmail.com?part=3D9
