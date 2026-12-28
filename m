Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467763;
	b=sd40umIqmbWAkW2ut84LtcMOJqaFqEL02x7UoxIQwwJeSzoxbC77xw3Y5lK3EU8nnL5z
	 2P1uNxrUVN5VsmL7amsNO65MHTMtCHVMB2kKx78HNVhVsdhNK/aULoEx2jPckwekWNTEp
	 CHDi5FVDeuZZ4YWp2b5u3hnEVD7Rac+UqUtrIv8C9IxPJCp3blBRxnmKN3dXYRI0vJBX0
	 j0ub9oBGBEGkNGqTfQaqZt8SrHsynNntfBzuv87Dg16jvVW+wC0qwhFUlR7G3NsmEAj3N
	 o5jDzlctE1uAqWy+rbVA+/pP5FTmTNPOp3DZ1nZq9gQZ8fZ4CyiLvLc+JHM+AaWC4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467763;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DH1ajuajgA3ztgn6mhseCIPsh36cHamLGfhtSeuywaA=;
	b=YpeROHcp6myDmoZrpJX1LIZl8aTTnswq3rOpz6f6rrc7CWCfGI8GrmdAnvElFj1VlmY1
	 S7lm+S2yfsqDsMQtWoc4ndCo0+jWWgbCBQbmH6fptyA2VTaFb4Jq9STDiWaiTlfMl54tP
	 /3NGC4L+5DZJAGcgJ+dZ9IreKIfsruWj2Jzy9OQfRIeF3hBQlWe83RtIPn/Lum0Og7Izl
	 c3quA3hA9iRaqFvCXoTiarDtnZX8yYw5+v5q2U1cJjMaY8vsgDgJL04In72tPqBL6aNKj
	 gQUOpcl+3/3x3QNwGsGk9NWED97BoTIOkveSMD3IsY+8tAN4z7yXakZORrEjl78rqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imVWLguP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B73D606A31F
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 14:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imVWLguP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982641F000D9;
	Mon, 28 Dec 2026 14:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467762;
	bh=DH1ajuajgA3ztgn6mhseCIPsh36cHamLGfhtSeuywaA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=imVWLguPs5CQoDiFAWKsJS8HyFNBTMGAMTnJVo14Wn18i2uw/4y/Ufh9/PNafZV8j
	 nmwj81N6BFlsGLWr80X54TrEW84vcqfRjCxmywpDWObq8nUDzOw3No1QHMf0tCkaP3
	 VfxLqSOn0AjjEn+xb2Wz22sSEmKR415xn6GyS9viinPYy6SY/Jhgr/Tp6TJOfK4HIk
	 axNp87MgLqIje1ldXea52ic1D+cYd0o9A9dSmhS5L5+yNiVAaPXmFuKMohbbjGLnv+
	 ChRmMzSXFibpxNFGDrJhq1ubkdcxgP89ki+59as2I5Qun35h3lBjXef4acaNnjDQVw
	 8+EyGBTrJ1KcQ==
Message-ID: <sashiko-outbox-290525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: avoid evicting an unlinked reserved inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261228140615.3605677-1-shawnq1@163.com>
References: <20261228140615.3605677-1-shawnq1@163.com>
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
Date: Mon, 28 Dec 2026 14:22:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: make_bad_inode() on live inode in
  ext4_protect_reserved_inode()
--

commit f73e28a15d6d3475fbec3ee91884d73c6239dbf8
Author: Shawn Shao <shawnq1@163.com>

ext4: avoid evicting an unlinked reserved inode

This patch checks for a zero link count in ext4_protect_reserved_inode()
and calls make_bad_inode() before iput() so that an unlinked reserved
inode is not evicted.

> diff --git a/fs/ext4/block_validity.c b/fs/ext4/block_validity.c
> index 34468932e461d..ab79561e65c5e 100644
> --- a/fs/ext4/block_validity.c
> +++ b/fs/ext4/block_validity.c
> @@ -164,6 +164,12 @@ static int ext4_protect_reserved_inode(struct super_=
block *sb,
>  	inode =3D ext4_iget(sb, ino, EXT4_IGET_SPECIAL);
>  	if (IS_ERR(inode))
>  		return PTR_ERR(inode);
> +	if (!inode->i_nlink) {
> +		make_bad_inode(inode);
> +		iput(inode);
> +		ext4_msg(sb, KERN_ERR, "reserved inode %u is deleted", ino);
> +		return -EFSCORRUPTED;
> +	}

[Severity: Medium]
Can make_bad_inode() be called safely here on an already-cached live
inode?

Unlike ext4_open_inode_journal(), ext4_protect_reserved_inode() also runs
on a live filesystem via __ext4_remount() -> ext4_setup_system_zone()
when enabling block_validity.

Because is_special_ino() omits s_journal_inum, a non-special journal
inode on a noblock_validity mount can be opened, populated in the page
cache, and unlinked while still open, causing ext4_iget() to return that
live cached inode with i_nlink =3D=3D 0.

Calling make_bad_inode() on that inode makes ext4_evict_inode() jump to
no_delete: on final iput(), skipping truncate_inode_pages_final() and
ext4_orphan_del().  This hits BUG_ON(inode->i_data.nrpages) in
clear_inode() and leaves the freed inode on sbi->s_orphan (use-after-free).

If s_journal_inum is EXT4_BOOT_LOADER_INO, this also races with
swap_inode_boot_loader(), mutating i_mode, i_op, and i_fop without
locking and unhashing the inode while i_rwsem is held.

Could this be handled inside __ext4_iget() via iget_failed() while I_NEW
is still held, instead of calling make_bad_inode() on a published inode?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228140615.3605=
677-1-shawnq1@163.com?part=3D1
