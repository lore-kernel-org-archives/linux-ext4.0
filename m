Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648757;
	b=fmOCmlzvL3C39pgMoSSGUpuNX/aDESjk4p399t3d6Lm3pN4g0fzEv9hJd4NIqmg4ZHKP
	 EIL2xPNhWVP3UXGvUAIKL5g3dIVRy3Qx81JTqBn2vb4ZbWFdJf8GtouN4l/iA44xNsr7y
	 Sd3ON5146chaGPLF1oF5iYDdxKM/HjLznrD4VnFXTWNeD2a757M39OAc6t4SAZ2YYP/+H
	 TywUY9MmAA2OLvYp5aW4PSzrZtqA+vcXsFFaG3CT6yF3OKXO7BJLPDFOsITrevGdPUXlL
	 6/7TW1PJiDVZaqDiG6e2FZtQQAnm2PFKC70NWE6Di7PdBwgkPUTsRoeabtQEZaznh9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MDZnKMdJ1CIWRZ7Cs4pGvhWCFiXaeQSMiPmkz9IeXZ8=;
	b=nbX9np6tAuvQ/vf8ElyzqFvfZIEnpzGhH8lWjN9rwj61zPUlBSR/3acix8uJyeSL2IgP
	 PPKKnvQtRVXGZWaGFP3FK9Ygf2xsKtcIV4JSfHTscWHTCiH53Ua5aH3mSxuHM61mIJaHX
	 VgwI+f2XFjc83BPOnMw8Uazx4ULFkJ/ZbTnP2/nXEiSIAtW8znQKeXg1XN3xGg+rUfWfs
	 PWVnsQ4ZUSXk3c3Sy2XTXTAXSQWOjXgUaA9leHGr5UEOynBfT83Ox7ypfJmsWLgXlhTfa
	 6vcbnKoAA+qNUDd8DlcgcuRe5+ZLK5gGCxD+k1x7S0suiPOK4PdEbY7yf7HOmnROAuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKq62v5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47FE606A31F
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 13:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKq62v5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597E01F0093B;
	Mon,  7 Dec 2026 13:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648756;
	bh=MDZnKMdJ1CIWRZ7Cs4pGvhWCFiXaeQSMiPmkz9IeXZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PKq62v5rediOPKC4GviBBzrd1EKPLBWH5eh6nLsdr49qJFUxtR30K4dIW+Fd5+tfa
	 5VH20jT3dicjXRZqg0TDTtvoYLZNh6wa1ebuOTOLo3m75PMpVBDE06mxsK3/H8Uzv/
	 LorbtB3S6pP7DwMD9NPRMBYMEW2Z3gLd27kxAbpSHXarE81LYy+SbmRvm2//WQSJPR
	 0duANu0flBF40vSmapFKywm983SMAnZlJYfdAQbwmWgdFgeLWwHTVBd5FanFRf8Zfi
	 /jDOuftUyfpUFrMcQeAaUz/4Hic4e6kf0fw/8PW8KGWaN9s1gYVt/gfvXD0lB/n25v
	 mLKl2ReCpsArw==
Message-ID: <sashiko-outbox-254091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix mount failure after fast commit of inline
 data conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingxing Guo" <lingxing.guo@linux.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261207123453.915681-1-lingxing.guo@linux.dev>
References: <20261207123453.915681-1-lingxing.guo@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:05:55 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> When an inline data inode is converted to block-based storage,
> ext4_destroy_inline_data_nolock() removes the inline data and clears
> EXT4_INODE_INLINE_DATA. Some conversion paths then allocate data blocks
> within the same transaction, causing ext4_fc_track_range() to record
> the new block mappings. Its inline data check cannot prevent this,
> because the inline flag has already been cleared. The removal of the
> system.data xattr also bypasses the fast commit ineligibility mark in
> ext4_xattr_set_handle(), since the conversion calls
> ext4_xattr_ibody_set() directly.
>=20
> If that conversion transaction is only fast committed before a crash,
> recovery replays the ADD_RANGE record against the on-disk inode, which
> is still in inline form. ext4_fc_replay_add_range() has no inline
> check (unlike ext4_fc_replay_inode()), so it calls ext4_map_blocks()
> on the inline inode, which misinterprets the inline data as block
> [ ... ]
> tracking behavior.
>=20
> Fixes: 8016e29f4362e ("ext4: fast commit recovery path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207123453.9156=
81-1-lingxing.guo@linux.dev?part=3D1
