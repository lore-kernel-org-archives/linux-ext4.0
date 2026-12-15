Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324036;
	b=hpp5wr5Qe0ny3yfGRM9y+mburoTyuZeO4s7G/Dkd9cdKx1XDnQCXVdHJ/M0EeLN36fOw
	 a5B9/ofxvJhpf3Owi/leAgHBWp63yRv8r+3Vpm7uzkJk/vOzAMMYmpRUfbFQALdkE9AQC
	 JoE13eOHfJvresoJiwzmLHNY5YiJF03W5x/4Rwwl8PKpfKAev11H+EdcrbwdMQthBwytT
	 uEPejjNDYMN2EUmfpEgDG0T4QAe+tgJjYzWjW/3pVlQCKzIdwrjnlNdmGmN+z9v/Shsad
	 Gj0rc5wZfZ14zCL0lEKXIVu/o2Cu0tdLLd8WzKgIO8Vw7M6H6A5c9124RiFaPLj2tPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0mHoRzFv6JVtvd8SnpnbLrUM7jK0Wr3UOY/Ownk3lfI=;
	b=M+ql7V7CvEPIJXr8Zkx+7+q3B0yZAM8flvpkO8x7w24kvEfXmXelhwsTqfTPe5XLDCp7
	 6rKJrn4AA17pwVY/gS0CFlGyNpYi8SiP7Iv3qKvsykDlp1Mo8v8027gNgeNMeBS7JHKD7
	 A8fu3XPAxSeev6CnT1pnRA5m8xIyCJQYdj3aT6EEPxXNkG3dMGiaB9zQ6hYIlx2eKOQ6o
	 vdVc8WiGEBlLapRO/16cBisPHCaNdCU0swv37KGY7QnQkp8LpopebiAeE/cwJ4OEDSTdn
	 iAWOTjaUJWFTqLDD7HpajvEZTjvKQo9ENYduhJl/4Skv3IfNh9zsw2YRjDHM81D5cTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJqcYhnx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBE6606A31D
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 08:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJqcYhnx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81D8E1F00936;
	Tue, 15 Dec 2026 08:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324035;
	bh=0mHoRzFv6JVtvd8SnpnbLrUM7jK0Wr3UOY/Ownk3lfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lJqcYhnxaiVRD6bIMONCtxwoSHxWDWpCN1BHI3n++sdKFEdTrZjOy7/W94mDBpzd3
	 437AT5S1MX8/akA94FhFcy1TiT5ebfJvAt4/c/mR1uFh7UgqwJZl5gHHRidRPpjkaZ
	 gSeH+H2YnEAyJeI78Y5Zmapi5UYrAIUVk7p09U2ZfPqOYpkKxjWJnCwfDXR0u60aCX
	 huWSkJe5j5S4qEdYQGdQ440T6g0XEA2WWW/InbGZciKRI5j5r+WDOzuaAAdOV0qpRJ
	 LYn0s7b00EpZhlxejPMiqkljkhCMWrtXlOpZ31hGl+ew5mvJDXM7LM/itettejEAm3
	 PgAyvi+Co3cWA==
Message-ID: <sashiko-outbox-270230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/9] filelock: share nfsd's delegation recall filter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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
Date: Tue, 15 Dec 2026 08:40:35 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 2 and 5: no issues found.
- Patch 1 ("filelock: move nfsd's delegation bloom filters into..."): 2
  potential issues (2 Low)
- Patch 3 ("filelock: block new delegations after a recalled one..."): 5
  potential issues (1 High, 3 Medium, 1 Low)
- Patch 4 ("filelock: reject changes to delegations pending unlock"): 1
  potential issue (1 Medium)
- Patch 6 ("filelock: add inode_set_generation() helper"): 5 potential
  issues (1 High, 3 Medium, 1 Low)
- Patch 7 ("ext2: use inode_set_generation() for EXT2_IOC_SETVER..."): 4
  potential issues (1 High, 2 Medium, 1 Low)
- Patch 8 ("ext4: use inode_set_generation() for EXT4_IOC_SETVER..."): 3
  potential issues (3 Medium)
- Patch 9 ("filelock: enlarge the shared delegation bloom filters"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3, 4,
and 6-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081231.9621=
9-1-dennylin0707@gmail.com
