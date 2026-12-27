Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360120;
	b=n9ZIvo2VbbdBAM8aUvTrc89O1u/gSbxj9+1KfKFuJL9Dx/2v1J3TcexHjAVnaCC2+H+d
	 VVgARNicwrn84AUe/9OABtvvapC7AWF/4s5dmFINKVRgH67mZAjBYSDEvD6qREiqIK+Tk
	 4NdQN1Zm8wXImueT8iIke23OiJPhROwjPQejezsIauz8oZdhkjbV9LdP1SEjAfe+J17gC
	 qnuB5p81b694EdJIQp4kmApi6CU8msxh5Klchh1tCvpVtvi92BXNeXVZhfeqbOEnvwTDP
	 QhZCnTc/JSzpg0vR78TWxW+JnqecuC31B6FAHO+V980bJdmuA+Mv1AI5PQclUpnFPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aDDWKrkt+O46E3qRMM0pVtsmcgjiYoQJwG05CAqwYKM=;
	b=EJGQvaPoC+qwg3b4hi0DEwngrFQoNBo9M/fByieffoBGDCduE3psuOCMmqOp/dqLiZ5C
	 tUp9rQbXV8dtvjkaq7thOn3Ok6MYzFs/BFW0OIjfGdik9QfFailOT3jpejk2WwOyewZvo
	 1KSsqBKOpoqE8J6C9iF0q46OJJbSiaUinTdyqm7HbMc778HjY1YTGFxU408bWfWAUJ7X7
	 eRaBllODeoGkZTCjN+niX7+NLZWM3C7BeSEZgwNcmQDWsveQQiCV9b/x6m5r16VjrMq/S
	 XNO2t9QKnHS77BkOJXqtob+u2TUugXd5CaYTwnTEZHSXM3fK4PM9S+XWlZvYLGDFjgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNShErUa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180D7606A322;
	Sun, 27 Dec 2026 08:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNShErUa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C6F1F000D9;
	Sun, 27 Dec 2026 08:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798360119;
	bh=aDDWKrkt+O46E3qRMM0pVtsmcgjiYoQJwG05CAqwYKM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MNShErUaH1pvQSktGqn25vjfnW2Z/KpHirDod+FuDHMSC2ihSy1p1dwTzaaNKFmeZ
	 Ivx9NJJ5gw1gon3GXtW5un7LakrSOoUQCf3IiGu2JB7rtch/LxZlMgkT2QSJSr/Wd7
	 5hyHrOA/tOByvIu1ohLxwXvdrvG7O5C4tHkqv3PAVErii490yp9dmWHq6bjuLp2LzO
	 MeRXp1vlGLG05iwPoKHw0KkJaoXZ6Z1mRCT1ROqRmrep/DrOMD9gRk088WpaJpRMvb
	 HCAimYDAjg7UqSQQHOGErHs0wzcL2I+cLk5yHsBfNuVuzvHWSiPtoXn1R5t0DQkGAT
	 wWoPFps/6XYfw==
Message-ID: <sashiko-outbox-289483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xattr: enforce special inode rules for local handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, ntfs@lists.linux.dev, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261227081450.3016605-1-shawnq1@163.com>
References: <20261227081450.3016605-1-shawnq1@163.com>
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
Date: Sun, 27 Dec 2026 08:28:39 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ntfs: catch-all handler flag blocks CAP_SYS_ADMIN WSL EAs on
  special inodes
- [High] ovl: ovl_copy_xattr() fails copy-up of special inodes with
  -EPERM
- [High] xattr: unconditional -EPERM on special inodes breaks owner/root
  writes
- [Medium] ovl: catch-all ovl_other_xattr_handler flag breaks errno and
  remote layers
- [Medium] btrfs: handler flag breaks btrfs.compression no-op on special
  inodes
--

commit 393ad80a0bce4881d93e5462c861c356d874b531
Author: Shawn Shao <shawnq1@163.com>

xattr: enforce special inode rules for local handlers

This commit adds XATTR_HANDLER_RESTRICT_SPECIAL_INODE to struct xattr_handl=
er
and applies the user.* special-inode and sticky-directory ownership checks =
to
MAY_WRITE accesses on marked handlers in xattr_permission().  It sets the f=
lag
on the btrfs, ext4 hurd, hfsplus osx, jfs os2, ntfs, ntfs3, and overlayfs
catch-all handlers.

> diff --git a/fs/btrfs/xattr.c b/fs/btrfs/xattr.c
> index 1a71a1472c27a..c71c2c4c3ddbb 100644
> --- a/fs/btrfs/xattr.c
> +++ b/fs/btrfs/xattr.c
> @@ -477,6 +477,7 @@ static const struct xattr_handler btrfs_btrfs_xattr_h=
andler =3D {
>  	.prefix =3D XATTR_BTRFS_PREFIX,
>  	.get =3D btrfs_xattr_handler_get,
>  	.set =3D btrfs_xattr_handler_set_prop,
> +	.vfs_flags =3D XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
>  };
> =20
>  const struct xattr_handler * const btrfs_xattr_handlers[] =3D {

[Severity: Medium]
Does marking btrfs_btrfs_xattr_handler break btrfs.compression on special
inodes?

btrfs_xattr_handler_set_prop() calls prop_compression_ignore(), which treats
setting or removing btrfs.compression on symlinks, FIFOs, and device nodes =
as
a no-op returning 0.  With XATTR_HANDLER_RESTRICT_SPECIAL_INODE set,
xattr_permission() now fails those writes with -EPERM before the handler ru=
ns,
even for the owner or root, breaking recursive property operations over
directory trees containing special inodes.

Unknown btrfs.* property names on special inodes also change from -EINVAL
(from btrfs_validate_prop()) to -EPERM, contradicting the commit message cl=
aim
that unknown names retain their existing dispatch errors.

[ ... ]

> diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
> index 68397b2a4e43e..a2729bbce04b4 100644
> --- a/fs/ntfs/ea.c
> +++ b/fs/ntfs/ea.c
> @@ -1000,6 +1000,7 @@ static const struct xattr_handler ntfs_other_xattr_=
handler =3D {
>  	.prefix	=3D "",
>  	.get	=3D ntfs_getxattr,
>  	.set	=3D ntfs_setxattr,
> +	.vfs_flags =3D XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
>  	.list	=3D ntfs_xattr_user_list,
>  };
> =20
> diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
> index 7a138e7d0be72..82145d199f655 100644
> --- a/fs/ntfs3/xattr.c
> +++ b/fs/ntfs3/xattr.c
> @@ -1077,6 +1077,7 @@ static const struct xattr_handler ntfs_other_xattr_=
handler =3D {
>  	.prefix	=3D "",
>  	.get	=3D ntfs_getxattr,
>  	.set	=3D ntfs_setxattr,
> +	.vfs_flags =3D XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
>  	.list	=3D ntfs_xattr_user_list,
>  };

[Severity: High]
Does marking the catch-all ntfs_other_xattr_handler in both ntfs and ntfs3
block CAP_SYS_ADMIN writes to WSL metadata EAs on special inodes?

Both drivers allow CAP_SYS_ADMIN callers to write and remove $LXUID, $LXGID,
$LXMOD, and $LXDEV in ntfs_setxattr(), and $LXDEV is used specifically on
character and block device nodes (for example in ntfs_save_wsl_perm()).
Because those names do not start with security., system., or trusted.,
xattr_permission() now rejects writes and removals on device nodes, FIFOs, =
and
symlinks with -EPERM before ntfs_setxattr() is reached, even for root.

> diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
> index acc54f6138ef5..4cfe7a5eb1aa6 100644
> --- a/fs/overlayfs/xattrs.c
> +++ b/fs/overlayfs/xattrs.c
> @@ -241,6 +241,7 @@ static const struct xattr_handler ovl_other_xattr_han=
dler =3D {
>  	.prefix	=3D "", /* catch all */
>  	.get =3D ovl_other_xattr_get,
>  	.set =3D ovl_other_xattr_set,
> +	.vfs_flags =3D XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
>  };

[Severity: Medium]
Does setting XATTR_HANDLER_RESTRICT_SPECIAL_INODE on the catch-all
ovl_other_xattr_handler break error codes and remote underlying layers?

Because ovl_other_xattr_handler uses .prefix =3D "", xattr_resolve_name()
matches every attribute name outside security.*, system.*, trusted.*, user.=
*,
and overlay's own prefix.  On special inodes and unowned sticky directories=
 or
sockets, xattr_permission() now returns -EPERM before reaching
ovl_other_xattr_set(), even for root on symlinks, FIFOs, and device nodes.

This changes unknown attribute names on those inodes from -EOPNOTSUPP (or
-ENODATA on lower-only removexattr) to -EPERM and unconditionally blocks
writes to unrestricted or server-mediated underlying namespaces (such as FU=
SE,
NFS, or SMB layers), contradicting the commit message claims about
server-mediated handlers and unknown names.

> diff --git a/fs/xattr.c b/fs/xattr.c
> index 0acea1ad77a94..66c80af64dc2c 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c

[ ... ]

> @@ -152,11 +162,14 @@ xattr_permission(const struct mnt_idmap *idmap, str=
uct inode *inode,
>  	}
> =20
>  	/*
> -	 * In the user.* namespace, only regular files, directories, and
> -	 * sockets can have extended attributes. For sticky directories and
> -	 * sockets, only the owner and privileged users can write attributes.
> +	 * In the user.* namespace, and in namespaces whose handlers request
> +	 * these checks, only regular files, directories, and sockets can have
> +	 * extended attributes. For sticky directories and sockets, only the
> +	 * owner and privileged users can write attributes.
>  	 */
> -	if (!strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN)) {
> +	if (!strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN) ||
> +	    ((mask & MAY_WRITE) &&
> +	     xattr_handler_restrict_special_inode(inode, name))) {
>  		switch (inode->i_mode & S_IFMT) {
>  		case S_IFREG:
>  			break;

[Severity: High]
Can this break OverlayFS copy-up of lower special inodes carrying restricted
xattrs?

When ovl_copy_up_workdir() copies up a lower symlink, FIFO, or device node,
ovl_copy_xattr() reads its xattrs via vfs_getxattr() (which still succeeds
because the new check only runs on MAY_WRITE) and writes them onto the new
upper special inode via ovl_do_setxattr() -> vfs_setxattr().

If the upper filesystem maps an existing xattr (such as ext4 gnu.*, JFS os2=
.*,
HFS+ osx.*, or NTFS/NTFS3 WSL EAs) to a marked handler, xattr_permission()
returns -EPERM even under mounter credentials.  Since ovl_copy_xattr() only
ignores -EOPNOTSUPP, copy-up aborts with -EPERM on any metadata change such=
 as
chmod, chown, or rename.

[Severity: High]
Should xattr_permission() unconditionally reject MAY_WRITE on symlinks, FIF=
Os,
and device nodes even for root and the inode owner?

In the user.* switch, the default branch returns -EPERM on MAY_WRITE without
checking inode_owner_or_capable() or CAP_SYS_ADMIN.  Applying that branch to
the newly marked handlers blocks legitimate owner and root writes and remov=
als
on special inodes across ext4 (gnu.*), HFS+ (osx.*), JFS (os2.*), btrfs
(btrfs.*), and NTFS/NTFS3.

Because MAY_READ is left unrestricted, pre-existing attributes in these
namespaces on special inodes remain visible via listxattr() and getxattr() =
but
can no longer be modified or removed via removexattr(), even by root.  The
updated comment above the check also states that only regular files,
directories, and sockets can have extended attributes in these namespaces,
which does not match the write-only guard.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227081450.3016=
605-1-shawnq1@163.com?part=3D1
