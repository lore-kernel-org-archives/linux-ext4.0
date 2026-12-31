Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686208;
	b=e9jObSJvUBMxDIg8jbJ/2coPDCC5O1gz8dQhoJaFvw1gqcPrVfqCR6QMMETObCDHoWIL
	 NZ6MSanW/e/QF/+SCb0s7CXYKNtLpwYJZmoqhEwCBsdpVdp8J8trMnYzeIA6Ept+qH8y7
	 3mMaKKCT0CKljKrkLrov1+FucxfjsdN/ETXAVZoKb5EpwlpNgObltEajViYmnoUM1H7+W
	 eys+Un1S+ZOCYlYqhotnBVyEOqzok0vXHCyUVgIrbhmMahVSFLuSI9nYQP1Zh9gNxIMmp
	 hj2d6n2zNwAcZFSsat7pPFelSsMtJDAE2N75rDf6zgLzD5QZ1llb7D5Wk9sqBtRv5lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686208;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YBNVvMTZrOzypoBVK6YCZNZGuCW7Q0h3wk+2od65PVc=;
	b=RgdJsYDdLBppuGkTKXyw4cInrEB9UzJGlJ1RliQixN1XbarMCC4OVoZt0GG0O/t4YZmR
	 gcZzKM8auOJIylXzRwTiYnHrg9ygZAknEfllvYUxUEypEW5iMXVvitCLriXU0gXyP03KG
	 xVL2dkyf7s8jfofKseYzkGRVl5rAObWxTL/Kfk/cFQwvkEIkfG10Kc8TNbDM2dCN8NMhI
	 pyoEX+fyn/wL347SM1FYr9xKqwONi1+jiCm3lXoSz8xaag+H5nOCc2EZ6aYSm+aHT+0m8
	 jE/pwlFZ2l7lX6Qrw+Hp8IL7wPzEAZASRu9bGDIEDmp2Yb7hlzCC+i6gEkiAMuKbmpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ej2F4HU/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FCF606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 03:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ej2F4HU/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9951F000DA;
	Thu, 31 Dec 2026 03:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798686207;
	bh=YBNVvMTZrOzypoBVK6YCZNZGuCW7Q0h3wk+2od65PVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ej2F4HU/q+N5ua2A1HQDt4cUQPy8XT08pIpTGA9w7z5GzCYNDMuR1TCai5ZFmPdUv
	 ZHaXwhcubCqjZorwkB5WKiO3saPiaCBDNwETiwJUvqS6TEb4TAQNeIScB83+a0J1yK
	 UJd/Nzf7WCOaaG0B1sCYsX323iSF6TDdoA0HR79uauZ8ucBDm2oNAI9TxtoJIFLyVv
	 YCbc3y+QaLbsvhZT70l3YEeXzhFD4vsSNXvRnshrHAD4SQ+mt8ejGsuz64oTllf/mP
	 Duyo7isp6nyMlG6PdEaFNv+B6HX/CWsDqUQW9Pwp/80oaB5618J/HrIjOsbFSHUtTP
	 RRZljZkGh6K/A==
Message-ID: <sashiko-outbox-293512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix fdatasync(2) after moving extents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261231024837.4017128-1-mc@raidlab.org>
References: <20261231024837.4017128-1-mc@raidlab.org>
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
Date: Thu, 31 Dec 2026 03:03:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: ext4_swap_extents() skips fsync tid update for inode2 on
  error
--

commit 8473b22bea3391d966f80c748efce4b23049f8ad
Author: Miroslav Cimerman <mc@raidlab.org>

ext4: fix fdatasync(2) after moving extents

This commit updates the fsync transaction tracking for both inodes in
ext4_swap_extents() after extents are swapped, so that fdatasync(2)
waits for the transaction to commit.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b65b0261ee5c3..b5f3709a1ea6b 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -6159,6 +6159,10 @@ ext4_swap_extents(handle_t *handle, struct inode *=
inode1,
>  	}
> =20
>  errout:
> +	if (replaced_count) {
> +		ext4_update_inode_fsync_trans(handle, inode1, 1);
> +		ext4_update_inode_fsync_trans(handle, inode2, 1);
> +	}
>  	ext4_free_ext_path(path1);
>  	ext4_free_ext_path(path2);
>  	return replaced_count;

[Severity: Low]
Can this skip updating the fsync transaction for inode2 if the second
ext4_ext_dirty() fails on the first iteration?

ext4_ext_dirty() dirties inode2 before inode1 and before replaced_count
is incremented.  When inode1 has a depth-0 extent tree, ext4_ext_dirty()
calls ext4_mark_inode_dirty() -> ext4_reserve_inode_write() ->
ext4_get_inode_loc().

If ext4_get_inode_loc() fails under errors=3Dcontinue, the journal handle
is not aborted and inode2's swapped extent stays in the live transaction.
Jumping to errout with replaced_count =3D=3D 0 leaves i_datasync_tid stale,
so a later fdatasync(2) on inode2 will not wait for that transaction.

Calling ext4_update_inode_fsync_trans() right after each ext4_ext_dirty()
succeeds would avoid this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231024837.4017=
128-1-mc@raidlab.org?part=3D1
