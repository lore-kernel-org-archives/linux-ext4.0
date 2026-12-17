Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495036;
	b=MDvEyDuAhCVI8ZxGGd4nDlrTI0bFet2iLkavV7oHVChQEmoFH3Cjae6yT6u9TzMuFIeI
	 9lNpH+DVGUPMWvhSrDr5aB4ptnT+iOsupspLEGkcp3qnsF07jOnNXo4Km96q9KD/Tzpwn
	 e4+ySCnnmL0QStRnwMhpWPMxdxlrmIPDavChDtwo8WvrX1mEpxw7YOMrfH71PaRZTsDB7
	 BrR6QO+4CMTbSWFUROF3r33686Oq5okwU2KHT6i/mYKs+5kJZs3/1A+XERAV0bBr6Ysog
	 NQHUTHVbI0H3/lH5HkGBw1otNK4aiFNzxkGDRhtl9BQmR7WDPOpNqlvwtXJVdQUp8EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R0G4u7M9Oyv69X8bM0cX9iYfEDQzYcB89LkVgypFCQQ=;
	b=1t2uP/ItzKWr8d6lABBxejhYmcW3hG7a0zsYYQ0n0XFEoI8CHCVVctN6sCG+i/F/KJ+l
	 cZY1T2ouvxlq0o9MzeDr2FahsCXasSLA0u/XyPVAZZNZiN4N0Ro+zVnbwKEGBwHlaJCCW
	 2N4IwiWfVBDLdB44yWZ2bEkbmbnP1q/sHNbpelssl61SSR4/g+NlcKq9kZx6Z3Sn92iWJ
	 Z4aNcprNXpZBtQTBW9IbrjY2AoJ1u8n0teoWNJHHncQ1QkLUcuhnBcceyp10/nwBnGHI+
	 iyLeZUox1h2CRCbH73advBAl+YLbS4Nr8RIwu8EUD7P/Flrkx/k8jaxY9xzg+kQ8Kaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0PJ1E8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3FA606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 08:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0PJ1E8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7971F00936;
	Thu, 17 Dec 2026 08:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797495036;
	bh=R0G4u7M9Oyv69X8bM0cX9iYfEDQzYcB89LkVgypFCQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M0PJ1E8m4rCp6hPuFuS09W2MB8sZluGAh+JCIO8RrPVPhEPZZa2AWgHaysAXg1TFX
	 4GyiiWX51J2P3bpqREQx7ZzqHzOsU6W/bV9o4CClWmyeqOsZy9Q8YEimWbtyDFYrmE
	 3hRt8DvrmIvNwL6pdQsCVUJkY0aK8kHrT2/PQicH3aA49uftINLgiX74qWUn7UkCqM
	 hHQ2LmqtDSTNTetzcA7cSvrpXPAGI2ivXR4rQPF6NY0iyjatTknaeEX+mtBmxNM0DR
	 WUsIpMBO4L0w/8adRk1d8iNnglXyVuNMWQWw8RsuSep6jgkbiEs6WyBrCtmK1VUgTB
	 jPx1mUEtHwL/Q==
Message-ID: <sashiko-outbox-274760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: clamp implied cluster allocations to the maximum
 extent length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261217080112.862012-1-yifeichu24@gmail.com>
References: <20261217080112.862012-1-yifeichu24@gmail.com>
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
Date: Thu, 17 Dec 2026 08:10:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ext4: duplicated extent-length clamping in ext4_ext_map_blocks()
- [Low] ext4: missing Fixes trailer for implied cluster allocation bug
--

commit 13918cb3996c6fe9c4b6db3c746654c453895298
Author: Yifei Chu <yifeichu24@gmail.com>

> ext4: clamp implied cluster allocations to the maximum extent length
>
> When a bigalloc filesystem has a cluster larger than the maximum extent
> length, the implied cluster allocation paths in ext4_ext_map_blocks()
> skip the extent length clamping done for normal allocations.
> get_implied_cluster_alloc() can return a mapping of up to s_cluster_ratio
> blocks, which is then stored in the 16-bit ee_len field.  This can hit
> BUG_ON() in ext4_ext_mark_unwritten() for unwritten allocations, or store
> a truncated length and a wrong unwritten bit on disk.
>
> Clamp ar.len at got_allocated_blocks so that both allocation paths respect
> the maximum initialized and unwritten extent lengths.
>
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

[Severity: Low]
This looks like a bug fix for implied cluster allocations in
ext4_ext_map_blocks().  Should this include:

  Fixes: 4d33b1ef1099 ("ext4: teach ext4_ext_map_blocks() about the bigallo=
c feature")

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c3..1f7ed15768bb2 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -4509,6 +4509,16 @@ int ext4_ext_map_blocks(handle_t *handle, struct i=
node *inode,
>  		ar.len =3D allocated;
> =20
>  got_allocated_blocks:
> +	/*
> +	 * The implied cluster allocation paths above bypass the extent length
> +	 * clamping.  A bigalloc cluster can be larger than the maximum extent
> +	 * length, so clamp here before the length is stored in ee_len.
> +	 */
> +	if (flags & EXT4_GET_BLOCKS_UNWRIT_EXT)
> +		ar.len =3D min_t(unsigned int, ar.len, EXT_UNWRITTEN_MAX_LEN);
> +	else
> +		ar.len =3D min_t(unsigned int, ar.len, EXT_INIT_MAX_LEN);

[Severity: Low]
Can the existing map->m_len clamp in ext4_ext_map_blocks() be moved above
the first get_implied_cluster_alloc() call instead of adding a second clamp
at got_allocated_blocks?

That would avoid duplicating the EXT_INIT_MAX_LEN and EXT_UNWRITTEN_MAX_LEN
checks on the normal allocation path.  It would also keep
trace_ext4_get_implied_cluster_alloc_exit() from logging an unclamped
map->m_len that differs from the extent actually inserted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217080112.8620=
12-1-yifeichu24@gmail.com?part=3D1
