Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494953;
	b=a8SaA3g7MzTeRMyBA0D3wcs8wYL70IK5RXSeMB39fMR5r9saxN6uRqktq43wuvf5MSwW
	 D7ySvtJsOMDKItTfzJvTRwy3m5F1M5myUMXxIHIQRM72AH7A7RenjiChooRxe3nFkZ+wR
	 EldT0493dwyBML3tiwme75bLH7Zrng2kK+NIsmMhoY3HgsYgoGQvVRxWkGBtt9sApTy1l
	 RednQzPBE8tuogR8LYD/1wSW/QDZ7A2WySRfkeb+DT0crtIZbFR3pDBPJKaZXayROubKn
	 KHFKbbgp4JFhE+icXMOzs3EzcDNUaG59wlVjN7Ew+vxXShgHKLSFB/sIU+dZIPuqEHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l8mkhzu3t2rmQMwiUBvfIWnFaYOdeAzt1p5N8+afRw4=;
	b=YGra4dY5zFqd3YLiNgDP4Tq84KF7ampnJ13/pkVE4K/Z3SHXmyMcnqobG+bhARpM1V8+
	 IUlUX7+r4vazDm/esQBnOilFPvwvAwF3kiMcpjYw9uhdlr7Fspaw1gBIkFYGR/VQoDy8+
	 SvhScO3FQjKQi19FPgdG5KqO6Z66ukNq+8JGaLwN8qiwZlMt4AZRR2wwSnEV/QAgK5nqn
	 7ou29YjAOmiHa2g+sDIT4fhE2vnh9BTeZcpap3X4JxZUYD791TCnY+DBFrk2Kv4hKpAfs
	 zzp/ZLhj4cqOZaa2/IUySZIHEekm9lOHiKwR1jNt8EJyxpTOL20OSHB+tM9C2CZ7HpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnZalWFF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68572606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 08:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnZalWFF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98491F00936;
	Thu, 17 Dec 2026 08:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494953;
	bh=l8mkhzu3t2rmQMwiUBvfIWnFaYOdeAzt1p5N8+afRw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZnZalWFF2QBfmM7ffTtnPi1VOu1N2P5pNThOngkyl2B3b8kL1JuzaCdgHT06WsYEw
	 9Vxu6T8LdG0Beph70/qRe/G2l/hmtt6QpX5CFOtRaGshO9IZOYIGbK+Q//ACYdoeOw
	 MEuU8MKs1aKM5dSNZX/YTafwU6Cke3BsKEhmMLEuzSeel1DdpSI2de4GiEIj4U2q81
	 5sBpQf0rvjH2KdVgg6XZwm/yYY8b7CxVUZEjx4ffjLWY9ubsCQPE/jP8VSNtfttwWy
	 faRpKTp5vfw4fgOjL7BlqBxKLoMvhq1M2R0Sfn28nDItKZfiqfHcDPDuZjjgpuSZYD
	 5CKm19KoHZ+eQ==
Message-ID: <sashiko-outbox-274757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reject changing delalloc during remount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261217080134.862264-1-yifeichu24@gmail.com>
References: <20261217080134.862264-1-yifeichu24@gmail.com>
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
Date: Thu, 17 Dec 2026 08:09:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: missing Fixes trailer for commit 3d2b15826282
--

commit c2fe6b3835527a2d6453054c0c61e92657b362dd
Author: Yifei Chu <yifeichu24@gmail.com>

> ext4: reject changing delalloc during remount
>
> ext4_inode_journal_mode() uses the current DELALLOC mount option, while
> the address_space operations are set when the inode is loaded, created,
> or chattr changes the journal flag.  Enabling delalloc on remount thus
> changes the data journalling mode of a cached inode with
> EXT4_INODE_JOURNAL_DATA without updating its aops.  A buffered write
> then reaches ext4_journalled_write_end() without having journaled the
> data buffers, which aborts the journal, and unlinking or truncating the
> inode can skip the revoke of previously journaled data blocks.  A
> failed remount can also expose the reverse mismatch after options are
> rolled back, and an evicted inode reloads in the new mode while old
> journal records are still outstanding.
>
> Reject changing DELALLOC on remount in either direction so the mount
> option cannot diverge from the installed address_space operations.
> Disabling delalloc was already rejected.
>
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

[Severity: Low]
This looks like a bug fix for the journal mode mismatch introduced when
ext4_inode_journal_mode() started depending on the delalloc mount option.
Should this include:

  Fixes: 3d2b15826282 ("ext4: ignore EXT4_INODE_JOURNAL_DATA flag with dela=
lloc")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217080134.8622=
64-1-yifeichu24@gmail.com?part=3D1
