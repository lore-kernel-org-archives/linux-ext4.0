Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467869;
	b=WmJ5C0oOdL7AooUc28YVSvoOqEa+Ccte5QxmVF2zpqaPrVwkYFPZaf2Rx0c/Vkxbteyh
	 Fo68OAHUTWA1/sQuFTf7EnauPTbDH2YQZIaQgxiq0KhPf/pY3mojWwNHKLgP9nCeck/Yb
	 LldvNpcoTn08fK/wiDfEQ2NTfTvyykBxiieLJmMHOeOtwABDe8Jri3Yal27fVypNPrQn0
	 uA5BzLrvQQu4LsMfnsVwv4/Y1+2uo58t2fCXgHHmseHJxu2GyAOnsW0qQnALJGu+Pwqg9
	 jqCZZjnJ05jZBIjVmfIuh8xNFaupzTN/wovvFUuaFz+nbGeDylFq7v1NXWSYB6VHVwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0t9zFFraSv4ssqqetN5h0eYBDBgdT3QwiTfAt0PGvKA=;
	b=LXbwUtz/LfPK/x6Bw8tH5oa+Eh4dOXjQhVUeK+VWqtrFf9BDAU2UJG/v3mKfLca9r1rZ
	 hMT+AejGo137mcWmw5vId/3eAkRGzXgVeExEy6Opz9qYkGLOwzpt3tAMxpSjX4e/SQLll
	 I6oqUOAgzDR38TBtLKwtRVSrmI1ZuPvrInoq2fYeFiaBqvQgqwbZYExdsgU5VltE+E9nx
	 b1U+SsDLaqCcCWmieIczGumZgXLCnzNa8MgG5FRLbJzyvP6kJwunRM6dq/dz6ulurHOFI
	 /HpKnqoE9QUheqhZWOOcNEqTYv+5QuUhg33QlP6t4gQaUFtjbdi2P3uOsNi804Bpe8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVZNRxFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019FC606A31F
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 14:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVZNRxFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78EAB1F000D9;
	Mon, 28 Dec 2026 14:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467868;
	bh=0t9zFFraSv4ssqqetN5h0eYBDBgdT3QwiTfAt0PGvKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PVZNRxFDxNZSfM2GWvnRfnqbSARMCXLVV65tpov/zVpBFpkCuJywWqnjBjHmd6+VR
	 87/llRE40FdNESfNKH+LvDk8y05mKE1OQXT5Xwlz1BUDLt1HmaAfK4GGArhH2LX4TV
	 zZ6Cf7wnuFNk1gCQClbuGpi1dkXE12Iw44Hd0xQC08SiiZ6TMxuRmHHOe4nAphO5qN
	 L4uY2Y8BN5iOM8BKYNsjHoVedP54wOQYmSbmVJk+0PSA6aFchIUjqoqiWOXfaE4YHk
	 v5gJu5ToEONNanB+AKYeQx0Ni/gLQ8pUqciZlQF6EubFsAiXz2PD6jRk4wguAVbeCg
	 RDT2R0uCkzLjg==
Message-ID: <sashiko-outbox-290527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: strip setgid bit for unprivileged GRPID creates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261228140616.3605700-1-shawnq1@163.com>
References: <20261228140616.3605700-1-shawnq1@163.com>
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
Date: Mon, 28 Dec 2026 14:24:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ext4: TOCTOU race on dir->i_gid in __ext4_new_inode() via
  ext4_tmpfile()
- [Medium] ext4: GRPID S_ISGID strip in __ext4_new_inode() breaks VFS
  mode ordering
- [Low] ext4: use S_ISGID and S_IXGRP instead of octal literals in
  __ext4_new_inode()
- [Low] ext4: magic octal mode bits and inaccurate dir rationale in
  __ext4_new_inode()
--

commit fda19bf5821e4c689eedd2a08eaed33f69db2ae0
Author: Shawn Shao <shawnq1@163.com>

ext4: strip setgid bit for unprivileged GRPID creates

This patch clears S_ISGID in __ext4_new_inode() when creating a new inode
under the GRPID mount option if both S_ISGID and S_IXGRP are requested and
the caller is neither in the parent directory's group nor CAP_FSETID
capable.

> Apply the same group-or-CAP_FSETID check used for setgid handling to the
> group inherited by the new inode.  Only clear S_ISGID when the requested
> mode also has S_IXGRP, as required for the setgid execution semantics.
> This leaves directory creation, privileged callers, and callers already
> in the inherited group unchanged.

[Severity: Low]
Is this explanation for directory creation accurate?  Directories normally
have S_IXGRP set (for example 0755), and __ext4_new_inode() does not guard
with !S_ISDIR(mode) like mode_strip_sgid() does.

VFS directory creation is only unaffected because vfs_mkdir() masks mode
with S_IRWXUGO | S_ISVTX before calling ext4_mkdir().

> diff --git a/fs/ext4/ialloc.c b/fs/ext4/ialloc.c
> index 3f24063d50e80..8c193c16d857e 100644
> --- a/fs/ext4/ialloc.c
> +++ b/fs/ext4/ialloc.c
> @@ -1053,6 +1053,11 @@ struct inode *__ext4_new_inode(const struct mnt_id=
map *idmap,
>  		i_uid_write(inode, owner[0]);
>  		i_gid_write(inode, owner[1]);
>  	} else if (test_opt(sb, GRPID)) {
> +		if ((mode & (02000 | 0010)) =3D=3D (02000 | 0010) &&

[Severity: Low]
Should this test (S_ISGID | S_IXGRP) instead of the raw octal constants
(02000 | 0010), matching mode &=3D ~S_ISGID below and mode_strip_sgid()?

> +		    !in_group_or_capable(idmap, dir,
> +					 i_gid_into_vfsgid(idmap, dir)))
> +			mode &=3D ~S_ISGID;

[Severity: Medium]
Does stripping S_ISGID here in __ext4_new_inode() break the ordering
established by commit 1639a49ccdce ("fs: move S_ISGID stripping into the
vfs_*() helpers")?

With noacl or CONFIG_EXT4_FS_POSIX_ACL=3Dn, SB_POSIXACL is clear, so
vfs_prepare_mode() strips current_umask() before ext4 runs.  With umask
0077 and mode 02755, S_IXGRP is cleared before __ext4_new_inode() checks
it, leaving S_ISGID set (02700) instead of stripping it (00700).

On open(O_CREAT), lookup_open() also calls may_o_create() ->
security_path_mknod() before ext4 runs, so tomoyo_path_mknod() evaluates
the mode with S_ISGID still set.

Handling GRPID in mode_strip_sgid() (for example via a superblock flag)
would keep S_ISGID stripping ahead of umask stripping and LSM checks.

> +
>  		inode->i_mode =3D mode;
>  		inode_fsuid_set(inode, idmap);
>  		inode->i_gid =3D dir->i_gid;

[Severity: Medium]
Can dir->i_gid change between the in_group_or_capable() check and the
inode->i_gid assignment on the O_TMPFILE path?

vfs_tmpfile() calls ext4_tmpfile() -> __ext4_new_inode() without holding
dir->i_rwsem, while a concurrent chgrp updates dir->i_gid in ext4_setattr()
under dir->i_rwsem:

CPU0                                CPU1
vfs_tmpfile() [no dir->i_rwsem]
  ext4_tmpfile()
    __ext4_new_inode()
      in_group_or_capable(..., A)
                                    ext4_setattr() [holds dir->i_rwsem]
                                      i_gid_update() -> dir->i_gid =3D B
      inode->i_mode =3D mode;
      inode->i_gid =3D dir->i_gid;    <-- S_ISGID|S_IXGRP owned by group B

Because dir->i_gid is read unlocked for the check (and again inside
capable_wrt_inode_uidgid() if needed) and re-read for the assignment, an
unprivileged caller can obtain a linkable S_ISGID | S_IXGRP tmpfile owned
by group B without belonging to it.

Capturing dir->i_gid once with READ_ONCE() and validating both group
membership and CAP_FSETID against that value would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228140616.3605=
700-1-shawnq1@163.com?part=3D1
