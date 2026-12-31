Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700932;
	b=30WayFYfSKiMG8bVuUDaXilVOzjdTBfvAfggKFv0Xd6QoydvNatpjc75PrYAqVmzkAvx
	 +gS2sMD+hyLyfIfd9enw1YKV9y+5sBbchiCh1aCq8rwTWg5WqAhW8AIOpSgk/X2H2x/gj
	 NdPZ95FF0hfKu4JQg8w8H7FGK/NKu4Kw2supE06CoB4avZ3wt8lfUiTJjayNKSQfCWMjI
	 TeS1f1Mbgo2UAAIS+pWDJwEGcj78CmRbabkOklAxTGNuN7RytHIIMxLFxHFrAjDPOyiic
	 3jzn34/xzUuK1oulsVBtOmId1wXZ7QQxKyPHFy4rp5gPPk7ydh4i2LztLOssXp/WcWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yJcAgSmxchDahkugW7Pvk3yW1YJewdUf7OSGdPKsbG8=;
	b=xrgXUviMwVAWXhRMTQbyKeNPenYVDNoBrdxzj1adCF1c+oEQLmIw4njzF0Y7s+9QFFFQ
	 wmWA5+4uFZCGPXjKshowPXKkKp0kCZR5PygYCPQPMCWOSt5zIm4dfaODProNcBOepwPz8
	 sfJYtfUkcqYzYZhxj09EeqbFEW3RTQ5HY4OAj9yuanXvuSPUbCDymdUVGOi9oKLdaWBVx
	 Y+3CaPtpG2TIi4Nx/oTUXCLNfrAXNJXBuAcdGR7/5+whnklg7eTAK+i+5IbE0htXGmgpN
	 9xwcNNRuxiNUvhPVluqxHBhj0tGt3Mu1RViJ8ILDMLJgL2LQLjJb3oXbV8w3WLWKztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9DmmaL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0EE606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 07:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9DmmaL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8FF1F000DA;
	Thu, 31 Dec 2026 07:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798700932;
	bh=yJcAgSmxchDahkugW7Pvk3yW1YJewdUf7OSGdPKsbG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A9DmmaL3kXcZFgCRwbF7YZjWoDnSMgxZzOwPU3UZexDMeQU2KbsU5TCPIepaL7Eoc
	 S04s/zfsZBe8OVaYW/gwmlDsN+b1Wbw4YbWWMem0pEEhe9ER4q11l1dmBNfHT+g44R
	 WyMhFrNDGx+NrBJH68jpfK311nGlYTUTjVtDvuL30aZhMasK7u8EGvcgbruD1tGwSk
	 AUFoyoo5D8pGg/y54wR/lZggX/O1gLyGUwalbc6Y0/ZL54CwZ/yDA1a5tRIoh8bob5
	 Jtzl60iktARxS3X8e8shpYC8XnzdxfZqIQhUKSpPa0Ex5YxPbGdBqH0p+1Nx6ZN0yU
	 4qCxtpIjkynyQ==
Message-ID: <sashiko-outbox-293657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: make fdatasync commit the first link of a tmpfile
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmad AG" <ahmadag1001@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261231065741.1100641-1-ahmadag1001@gmail.com>
References: <20261231065741.1100641-1-ahmadag1001@gmail.com>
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
Date: Thu, 31 Dec 2026 07:08:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ext4: fast_commit drops first link of O_TMPFILE and leaks inode
--

commit e8ed7010e3f844c6f0b1abcb61658860aeb794d0
Author: Ahmad AG <ahmadag1001@gmail.com>

ext4: make fdatasync commit the first link of a tmpfile

This commit updates i_datasync_tid when linking an O_TMPFILE inode for
the first time in __ext4_link(), so that fdatasync() waits for the
transaction that removes the inode from the orphan list and adds its
directory entry.

> diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
> index b2753daad49f4..855a61c58b7a3 100644
> --- a/fs/ext4/namei.c
> +++ b/fs/ext4/namei.c
> @@ -3335,8 +3335,14 @@ int __ext4_link(struct inode *dir, struct inode *i=
node,
>  		/* this can happen only for tmpfile being
>  		 * linked the first time
>  		 */
> -		if (inode->i_nlink =3D=3D 1)
> +		if (inode->i_nlink =3D=3D 1) {
>  			ext4_orphan_del(handle, inode);
> +			/*
> +			 * Until this transaction commits, a crash deletes the
> +			 * inode and its data, so fdatasync() must wait for it.
> +			 */
> +			ext4_update_inode_fsync_trans(handle, inode, 1);
> +		}
>  		if (dentry)
>  			ext4_fc_track_link(handle, inode, dentry);
>  	} else {

[Severity: High]
Does fdatasync() still lose the file and leak the inode when fast_commit
is enabled?

When inode->i_nlink =3D=3D 1, __ext4_link() updates i_datasync_tid and trac=
ks
EXT4_FC_TAG_LINK without marking the transaction fast-commit ineligible.
On fdatasync(), ext4_fc_perform_commit() then runs a fast commit, writing
EXT4_FC_TAG_LINK before EXT4_FC_TAG_INODE without logging orphan removal.

On mount after a crash before the next full journal commit,
ext4_fc_replay_link() calls ext4_iget() before EXT4_ORPHAN_FS is set.
Because the on-disk inode still has i_nlink =3D=3D 0, __ext4_iget() returns
-ESTALE and ext4_fc_replay_link() silently returns 0, dropping the link.

ext4_fc_replay_inode() then writes the inode with i_links_count =3D=3D 1, so
ext4_orphan_cleanup() later removes it from orphan tracking without
deleting it.  The file is lost and an unreachable inode with
i_links_count =3D=3D 1 is leaked on disk.

Calling ext4_fc_mark_ineligible() when inode->i_nlink =3D=3D 1 would force
fdatasync() to fall back to a full journal commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231065741.1100=
641-1-ahmadag1001@gmail.com?part=3D1
