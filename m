Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323440;
	b=LYNfDDnyxOqNG5M6njPzXHQkTTkoZ4dcUA7pAbNV4mXEnM40/3pq0ymW2Y+qL9Gz57ld
	 J4ry79OTUy9HYknMPcY96Jp5uGkbO11iKDN/RRWV7zV/WBkRfLl3EAy4a6yaAyzMy2crz
	 zaIqKAO7OUXF69jo7R4/dRMfzrmu+FwcKDi/LEMaNH11xgAkRvGHvlI7r9YKPkCY1GURJ
	 cTKtdB6wkOS7JSCS9AoMVeOHsDqHhOjC0BwQ28wD+sYSmbXZATOFgLbyaWfhb/WedBrxU
	 ZznZnCw2n128IeCPPwKWGyaO7mOCXTV1O6+HTHriHuXdm8rX12W6izFX7VOMJ59Sjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kWkGcQXWmiQSi2nJ9iGbhfo1fOVemy3vAqGBFE37vjs=;
	b=4oOPdfqsEPao3mZvWicIKH804dTLv3sO4EaOMZjdA/jG/PGMtBbP3ZD7hjA5WppVnQJL
	 ixZu7hidaTRP4BwY7pBibaB/NeeBvjK9im9XNgsTHUg66wNmgEBNjmw50NA+LOEWKGJ8b
	 9VcY7mzPUShw8jl3nbNK7V0y9mV9phCfOIGAabtfcIeV49Vs/krmQPJAy4hXNMrAaYkaI
	 1OqC7CZcDA9n5P/L/S7zvqJzQcVKG1YKz89ypPrxUF4bndMjxg1RDCbPtR1F0y9iLhr3b
	 Gfr5BBp2sFz6XcQ4O0K+E416mBHBltvlKw45IgNVHveJY//Tuivb5Pg1a8KNxB6ckUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzzrYuKA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBC9606A31D;
	Tue, 15 Dec 2026 08:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzzrYuKA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED471F00936;
	Tue, 15 Dec 2026 08:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323440;
	bh=kWkGcQXWmiQSi2nJ9iGbhfo1fOVemy3vAqGBFE37vjs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RzzrYuKAdn6OGH2yL13MzvLf8ms8P2fIIWNUgKvZBGR2uzPMXcdZbG81FDzB7kpLi
	 IFWkPkqvtd5sUHStiauRGBbiADTuC+MGg0x7yFU7/cZ14gVril0jju0qFbn2HwMiIl
	 EbwfidQ7VuxqJcvWqr3GkV1YevrpinVEHfnqAG3dF++0zgUVb2pC7qLLr0cpGRZDUK
	 hVtFXMjdWB6/rbaGjlhDOxFcxuaYIQHRGz+lm8lP7M2q5X60HtVAnN7EW+yd2vHT0Q
	 XkvKR471ie0FlcsYIqj/rT85vJf/mym5M4qG1pkBDU8T7LBaxYjNP+kJma9K/CR0TZ
	 3lgrwTqrg2dJA==
Message-ID: <sashiko-outbox-270212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/9] filelock: reject changes to delegations pending
 unlock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261215081231.96219-5-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
 <20261215081231.96219-5-dennylin0707@gmail.com>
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
Date: Tue, 15 Dec 2026 08:30:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] filelock: global blocked_delegations bloom filter saturable
  by users
--

commit cb2fb7355b5d523d0b6ed866afdca680df0150c1
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: reject changes to delegations pending unlock

This commit rejects attempts in generic_add_lease() to modify an existing
FL_DELEG lease that has FL_UNLOCK_PENDING set, returning -EAGAIN so the
holder cannot repeatedly reset the lease break timer.

> diff --git a/fs/locks.c b/fs/locks.c
> index 640117dad3ca4..62d89d133ef77 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -2085,6 +2085,9 @@ generic_add_lease(struct file *filp, int arg, struc=
t file_lease **flp, void **pr
>  	}
> =20
>  	if (my_fl !=3D NULL) {
> +		if ((my_fl->c.flc_flags & FL_DELEG) &&
> +		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
> +			goto out;
>  		lease =3D my_fl;
>  		error =3D lease->fl_lmops->lm_change(lease, arg, &dispose);
>  		if (error)

[Severity: Medium]
Can an unprivileged local user saturate the global blocked_delegations
bloom filter and deny delegation grants system-wide?

Commits "filelock: move nfsd's delegation bloom filters into file
locking" and "filelock: block new delegations after a recalled one is
removed" share one global bitmap across all users, namespaces, and
nfsd, with lease_modify() calling block_delegations() on F_UNLCK.

An unprivileged user, even inside a user namespace on tmpfs, can create
a few hundred files, take F_SETDELEG(F_RDLCK), trigger a recall via
chmod(), and unlock with F_UNLCK.

Each recall sets three bits in blocked_delegations, saturating the
filter so delegation_blocked() in generic_add_lease() rejects nfsd and
F_SETDELEG grants system-wide for 30 to 60 seconds, or indefinitely if
repeated.

Commit "filelock: enlarge the shared delegation bloom filters" later in
this series grows each filter to 1024 bits, which only raises the count
to around 1,500-2,000 files.  Scoping the filter per superblock or user
namespace would avoid this cross-user interference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081231.9621=
9-1-dennylin0707@gmail.com?part=3D4
