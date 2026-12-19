Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703828;
	b=QPx9kBEn4CrUFORC1hlU7IEr7ouDH1CpOohbwbU7vvT8iCZYxp2gOt9MiKNWW+oQYLpJ
	 WkpkyUESLanZKNxhn9sSNJS6E+y3q9PGNA+oVY6AXbGenajSGrKWXxb9BNAA97LAeLi8e
	 y7w6YGHzmZBPQIjFQMg1k0t7nTXiORXNP86DiHuYrHiaw7wZLFGiCBiZh4m1sKyKnUnth
	 DXHNZLE3eNrTWA+bF5YpeJBOMwA+x9vSISLuzQVAIXNSEcJZPQcyusoVkkWgyOJ7VOyOn
	 rECQ+D7LrbrDX8hVvr8GQG+bpnGPm/GqcBQZK6xyfPavGkqqj5HRxpopA2YJQAhaiFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pUbR7hyaPqZi/Fjf4NHCDdqEUCJYS408ASfdhqrT+Yw=;
	b=cSO6zDBI3VMewpaaO0azM94I8qpeKTE2Xp0ySSmrF2OB/bNwK099V4/KpzixEbinh2Uz
	 5lNZ/xxqpFrTPUjtMYHp5QIqXRkuEFTPpebUd/H87yR3zReO8T+7vwzwlCfxTMOLYvyNu
	 3Zh2YbTuRYFk13eWFG1pxDoRzPuZEp4s361I+ot1q9eNCdesT3RGXlU5Sl4d4UHhwDODL
	 E9ascTGEQxKTWf5ZxHGrMfOn9ZaFKxkwUTRaDbR0qSRE1+Nerslti6far2cZUIVduxWoe
	 qk6ROkqobEHKMe/K8AzUFqqR/4K6HVF2gzvd3jIV3ZUK4Au4Pb28yECanQpv6D/H5Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/C7BroW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8058A606A32F
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 18:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/C7BroW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5DF61F000D9;
	Sat, 19 Dec 2026 18:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703828;
	bh=pUbR7hyaPqZi/Fjf4NHCDdqEUCJYS408ASfdhqrT+Yw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b/C7BroWGe0CRLMVcvZUUw85TuJ3v+XZQMBulD9itNpgBDLAegrhtBXvB+R92rzdp
	 hKwb6Ltif5/cME56xBFlkGuDNPQcC/em6X+MJle8BiUgYYAxupWPM5JNYWABKePKg/
	 +swn81Lx9pKf8Q4yhxU7aN0wT8Gf1a8yRQDe533asv8m9/TEO/qjAcCGsCAwVe21gq
	 /KDAQaHZXloa/5jJcafyEB5Oq6Q90zKWdaZLnPBE+jTrpzGuMFr3OvC9EmIyy7KKFe
	 zWiHOisBgsyrI5pNiS2ZjjAoBtkcRbZO3YSfql6MXB6uXEWIi/lQ+P01hRPrnr+SsX
	 ds/a9/NkI0ovQ==
Message-ID: <sashiko-outbox-279754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, "Jan Kara" <jack@suse.cz>, "Ryusuke
 Konishi" <konishi.ryusuke@gmail.com>, "Christian Brauner" <brauner@kernel.org>, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Matthew Wilcox" <willy@infradead.org>
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261218180946.77-4-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-4-ndokutovich@gmail.com>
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
Date: Sat, 19 Dec 2026 18:10:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ext2: unsigned underflow in ext2_find_entry() when
  ext2_last_byte() returns 0
--

commit 7d7be77dc532d40ea6fb2d8b374a0dfde6e22552
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

ext2: fix 32-bit directory page offset arithmetic

This commit switches ext2_last_byte() to 64-bit loff_t arithmetic with a
zero clamp and updates ext2_readdir() to compute ctx->pos using
folio_pos(folio).

> diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
> index 5de32c221a83b..7bb97035a8959 100644
> --- a/fs/ext2/dir.c
> +++ b/fs/ext2/dir.c
> @@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *i=
node)
>  static unsigned
>  ext2_last_byte(struct inode *inode, unsigned long page_nr)
>  {
> -	unsigned last_byte =3D inode->i_size;
> +	loff_t last_byte =3D inode->i_size;
> =20
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	last_byte -=3D (loff_t)page_nr << PAGE_SHIFT;
> +	if (last_byte <=3D 0)
> +		return 0;
>  	if (last_byte > PAGE_SIZE)
>  		last_byte =3D PAGE_SIZE;
>  	return last_byte;

[Severity: High]
Can returning 0 here cause an unsigned underflow in ext2_find_entry()?

Previously, when inode->i_size dropped to 0 for page_nr >=3D 1, the unsigned
subtraction in ext2_last_byte() wrapped and clamped to PAGE_SIZE.  Returning
0 now causes the 32-bit unsigned subtraction ext2_last_byte(dir, n) - reclen
in ext2_find_entry() to underflow:

fs/ext2/dir.c:ext2_find_entry() {
    ...
	de =3D (ext2_dirent *) kaddr;
	kaddr +=3D ext2_last_byte(dir, n) - reclen;
	while ((char *) de <=3D kaddr) {
    ...
	folio_release_kmap(*foliop, kaddr);
    ...
}

This is reachable when reconnect_one() calls ext2_get_parent() without
holding inode_lock and races with ext2_rmdir() on a multi-page directory
starting at n >=3D 1:

CPU0                                 CPU1
reconnect_one()
  ext2_get_parent()
    ext2_find_entry()
      npages =3D dir_pages(dir)
      n =3D ei->i_dir_start_lookup
                                     ext2_rmdir()
                                       inode->i_size =3D 0
      ext2_last_byte(dir, n) -> 0
      kaddr +=3D 0U - reclen           <-- unsigned underflow

On 64-bit kernels, 0U - reclen zero-extends to roughly +4 GiB, so the scan
loop reads out-of-bounds kernel memory until hitting a zero rec_len,
matching adjacent memory, or faulting.

On 32-bit highmem kernels, kaddr wraps into the preceding virtual page and
folio_release_kmap() passes that address to kunmap_local_indexed(), leaking
the kmap slot and migrate_disable state or clearing the wrong fixmap entry.

ext2_empty_dir() uses the same kaddr +=3D ext2_last_byte(inode, i) -
EXT2_DIR_REC_LEN(1) pattern, though its current callers hold inode_lock.

Skipping the loop when ext2_last_byte(dir, n) < reclen and passing the
original kaddr to folio_release_kmap() would avoid the underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218180946.77-1=
-ndokutovich@gmail.com?part=3D3
