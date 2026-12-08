Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715965;
	b=wGf9O4vVpwkHVPMTeZQy0wXd8HVRsv4GIm5J71XaC8rwm8iitcUhxjkDUUZav5FMKypy
	 TssAGjpav6iHwLdmxCW3PR3WmH6BDEYpzzWFRI3XpV+RSxr1TrCWdfq6dyr0O35NTCzgl
	 fAaFepKR3te+wShJWTLK5QFbcNvDyPsta9zhYra6mE+owXPVU9lNHCVvqsAGuE9J7dHIu
	 R8xiATdAuieRD/B4VvvHuNKHRWd/YrdWxl/uBRAPgCopzuaJmnqSI2UTI5qcMRbk2K2J/
	 CbT+zU0r65175lX1LJwkXZEpvf7ZYq+XSh1Q6QQucdmE3iHVPxqfR4RkXB2wBBtbcQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6hY9+81oTC0Ux0KbRaHt+AfvIHrsM7X/7f9/sPUZBpw=;
	b=loiAIJHCaf5LpJtJEM5spaa5PD24Z6a/Qw+LCRXxWZr6FRI04eoIlcrGPxK8DGnUbDCN
	 +whAx/IgICUEO5qMuSxQG4VvRtPaoqZGnbj5nEYRmR5/Lk3bNeMQq8qicjdyTg6Otiypp
	 G4X9mX/QI8vOqWa25JJkySAHa7cgqxsAUIvMqkSFd45Hkh8b5AChnh5bif/Oc9uovGyIp
	 yLYHf9lNmy3fstDpM1HeXUh0N2RIeoc+GaBmIFilv9fZq7OyDg6gXercaaeKPp5mWB3MC
	 0qdhx/fEtFHQw5t8dVblVjRZQ/TC53zxiBdVcNx69ApV9unsOKoAyQ9l5CgoGbf0/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1EvyEuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453F9606A330
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1EvyEuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6D51F0092B;
	Tue,  8 Dec 2026 07:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715964;
	bh=6hY9+81oTC0Ux0KbRaHt+AfvIHrsM7X/7f9/sPUZBpw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X1EvyEuzNkNP2uvdGuv+Jciahn5WsiMhwCkLBEmU3U/nu0P7sYeWgs2VRX6zwLq88
	 bf5T0G0nRw70V3R9XATejoXMN+lvc1muAKvmnYQQNyQbgqPBdSDaGs4B6qqxkV/Ety
	 3IkSL8mCtdP+CWoAW/s/yW4qiubE49MkucTbLvGkOr2IfQsLstmORCu7i+XMye21p2
	 Sx2KD0AK8xH7k3YF+SkGiEtOu77JLpKWPA5SypTHYwO45wG/6enSIAPrVoTKtOWxT+
	 3961z9nn9NCT11ib/EoNA/Sv0rQqhVYbEqLdr8cVXrabs73a0fMoJUiyShgkPH6CCj
	 fnX+KIvyd1A1Q==
Message-ID: <sashiko-outbox-255938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: add missing REQ_META flags for metadata I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261208072710.684977-1-sunjunchao@bytedance.com>
References: <20261208072710.684977-1-sunjunchao@bytedance.com>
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
Date: Tue, 08 Dec 2026 07:46:04 +0000

> Several ext4 metadata I/O paths still submit reads or writes without
> REQ_META. Under a low cgroup I/O limit, blk-throttle can queue these
> requests and stall journal commits or filesystem-wide updates:
>=20
> - ext4_sb_breadahead_unmovable(): __ext4_get_inode_loc() locks
>   neighboring inode table buffers before submitting readahead. If
>   blk-throttle queues them, another task calling
>   ext4_reserve_inode_write() while holding a journal handle will block
>   on lock_buffer(), stalling journal commit.
>   ext4_read_block_bitmap_nowait() already uses REQ_META | REQ_RAHEAD
>   for bitmap prefetch.
> - ext4_get_branch(): reads indirect blocks under i_data_sem, or
>   directly while holding a journal handle on write/truncate paths,
>   leaving journal commit waiting on throttled reads.
> - ext4_get_bitmap(): reads new group bitmaps during online resize
>   while holding a journal handle from ext4_flex_group_add().
> - ext4_commit_super(): writes the primary superblock directly without
>   REQ_META if sbh was not dirtied through ext4_handle_dirty_metadata().
>   In ext4_freeze(), this runs under jbd2_journal_lock_updates(),
>   blocking all filesystem updates.
>=20
> Mark these I/Os with REQ_META so blk-throttle dispatches them promptly
> while still charging them to the issuing cgroup.
>=20
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208072710.6849=
77-1-sunjunchao@bytedance.com?part=3D1
