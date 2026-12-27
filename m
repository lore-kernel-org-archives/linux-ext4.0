Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798362658;
	b=xZ1ORIh6T1vIWp62XrO+kDZytN0baq1xs4R6aYbvruIGwfWVNGaR1xPFoPvB1OrHfsc7
	 vVLeq2JRHYpX5pPevcfkyQ6O2mJn9YI+uB8cDv6JZsyQsAeV6EQYwBLfryRsQ9HqFCOA4
	 U12+SpWMHW9IwiqRTSQeNnWVTIMmhnSMRstoKvlPTrU5cGJV8EOjZb129czGOy6aleMvB
	 PaicFHvgGkZgEwPUd3DlInT1gHs+X0RjaeBFsbdG+Vf4rtxd0REYVl1St2QrBCC4WDiKz
	 rw0DOF8ZZN9WVdT+qnNtDckD0QszRCzC/79TUrNdHUIaFMb9MjYT/UqjSqAPaFwuwHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vaXqsxyHnEWD+g7AvH1jsDOkj0pwyViC6INJllGMNbU=;
	b=DmRvUHgUt7jzT2beD/WtR6DZ3Fi4KniB0QngKAXSewfhajANN4LFkTdpeg1JlHUx6ciz
	 qw+6N5sHuJ0xVS9ZpDhWBKgdc0MVL9hUGwb6Xvk3VzNkwcxBSg91TR8Xp5VIHs132Fo35
	 tMj5khIx9EifMQFH1pubHvefdFmvTAFs2jc1NPd23OlSNNsZMaWaNS9Fl7sgS05/WaYqu
	 kWvSuLuPf4h8xn88nnOwOHTCwC8TskJ2WmuXBu8wWBjUZKq+5VzCAV2jsqfAx7RPuXnK5
	 3o/edoqveH9j6U44gtIvh305cTxGvOgT2PKCyO6Oy/BPXa/tOAXEvV2YSTennsCfb5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3hIlYDm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF581606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 09:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3hIlYDm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3D61F000D9;
	Sun, 27 Dec 2026 09:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798362658;
	bh=vaXqsxyHnEWD+g7AvH1jsDOkj0pwyViC6INJllGMNbU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U3hIlYDmdkyMQ+QPgD29imIDiRSXdMQQcvROpP5SQtWixvK6Xyqbj6l6g2PlYsh/C
	 CjIKsxqfbSkaThbAtjImt0zZZBJbz0tpQxedgtSwCp7KJruDHlnktIe2y8np3y9m1C
	 f22P7LE0GCftyui/5SpjdaYjP/ExEbzb3AA7dztUt2A2JOI4IPeHqJY+IiMAXBIjpl
	 BIpCt+/QLUTwOh4P5wrQEVgGyQKdCD2cUAbNUwzF7zNqinwR+02qfnOyNSFaJIrnq9
	 78g788kljRKT7r6XbmEwQf1LAlAuvWEubYjcinkbWTQB/B7YPIHTeKeRqcEGL0ol90
	 fAHyT68qtjkHQ==
Message-ID: <sashiko-outbox-289505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: relookup inline dirents after rename updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Y.f Chu" <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261227085331.3001686-1-yifeichu24@gmail.com>
References: <20261227085331.3001686-1-yifeichu24@gmail.com>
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
Date: Sun, 27 Dec 2026 09:10:57 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ext4: ext4_cross_rename() skips old.de relookup after partial
  xattr move
- [Medium] ext4: TOCTOU race on s_want_extra_isize in
  ext4_cross_rename()
- [Medium] ext4: ext4_rename_delete() still reallocates and rescans
  casefolded entries
- [Medium] ext4: partial rename commit and inode leak on
  ext4_relookup_entry() error
- [Medium] ext4: unconditional filename setup and relookup overhead on
  inline renames
--

commit 793bb7ff7fe069254d9298d8e76d38cbe1ed39ad
Author: Y.f Chu <yifeichu24@gmail.com>

ext4: relookup inline dirents after rename updates

This commit prepares ext4 filenames ahead of time in ext4_rename() and
ext4_cross_rename(), and uses them to relookup inline directory entries
after updates that may shift ibody xattrs.

> diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
> index b2753daad49f4..c1b1c8ff7e560 100644
> --- a/fs/ext4/namei.c
> +++ b/fs/ext4/namei.c

[ ... ]

> @@ -3732,6 +3755,23 @@ static int ext4_rename(const struct mnt_idmap *idm=
ap, struct inode *old_dir,
>  			new.bh =3D NULL;
>  		}
>  	}
> +	if (old.inlined && ((flags & RENAME_WHITEOUT) ||
> +			    old.dir =3D=3D new.dir)) {
> +		retval =3D ext4_fname_setup_filename(old.dir,
> +						   &old.dentry->d_name, 1,
> +						   &old_fname);
> +		if (retval)
> +			goto release_bh;
> +		old_fname_prepared =3D true;
> +		if ((flags & RENAME_WHITEOUT) && old.dir =3D=3D new.dir && new.bh) {
> +			retval =3D ext4_fname_setup_filename(new.dir,
> +							   &new.dentry->d_name, 1,
> +							   &new_fname);
> +			if (retval)
> +				goto release_bh;
> +			new_fname_prepared =3D true;
> +		}
> +	}
>  	if (new.inode && !test_opt(new.dir->i_sb, NO_AUTO_DA_ALLOC))
>  		ext4_alloc_da_blocks(old.inode);

[Severity: Medium]
Does ext4_rename() need to unconditionally re-setup these filenames and
relookup inline entries on every same-directory inline rename and
RENAME_WHITEOUT?

ext4_find_entry() already prepared and freed the same filenames just above,
and in the common steady state i_extra_isize >=3D s_want_extra_isize so no
ibody xattr relocation happens.  On casefolded inline directories this adds
an extra kmalloc() and utf8_casefold() per rename (even for successful
RENAME_WHITEOUT where old_fname is unused), and the unconditional
ext4_relookup_entry() calls below add an extra ext4_get_inode_loc(),
xattr_sem read-lock cycle, and inline directory scan on every syscall.
Unconditionally clearing force_reread after relooking up old also defeats
the existing force_reread fast path and leaves the following
if (force_reread) check dead code.

[ ... ]

> @@ -3803,6 +3848,13 @@ static int ext4_rename(const struct mnt_idmap *idm=
ap, struct inode *old_dir,
>  		if (retval)
>  			goto end_rename;
>  	}
> +	if (old_fname_prepared && !(flags & RENAME_WHITEOUT)) {
> +		retval =3D ext4_relookup_entry(&old, &old_fname);
> +		if (retval)
> +			goto end_rename;
> +		/* The source entry now points at the current directory data. */
> +		force_reread =3D 0;
> +	}
>  	if (force_reread)
>  		force_reread =3D !ext4_test_inode_flag(new.dir,
>  						     EXT4_INODE_INLINE_DATA);

[Severity: Medium]
Does clearing force_reread actually prevent ext4_rename_delete() from doing
a second lookup and post-update memory allocation on casefolded inline
directories?

ext4_rename_delete() checks ent->de->name_len and strncmp() against
ent->dentry->d_name byte-for-byte.  When a casefolded dentry name differs
in case or UTF-8 normalization from the on-disk dirent, that check still
fails and falls back to ext4_find_delete_entry() -> ext4_find_entry() ->
ext4_fname_setup_ci_filename(), which calls kmalloc(EXT4_NAME_LEN, GFP_NOFS)
after the destination entry has already been modified.  If that allocation
fails with -ENOMEM, ext4_rename_delete() only logs a warning and leaves
both old and new dirents pointing to old.inode.  Passing old_fname into
ext4_rename_delete() (or skipping the raw byte comparison after a fresh
relookup) would avoid this fallback.

[Severity: Medium]
Can an ext4_relookup_entry() failure here commit a half-completed rename
and leak new.inode?

By this point ext4_add_entry() or ext4_setent(&new) has already updated the
destination entry in the running journal handle.  Jumping straight to
end_rename on an error from ext4_relookup_entry() stops and commits the
transaction without calling ext4_std_error(), rolling back the destination,
deleting the source entry, or updating new.inode's link count and orphan
list.  That leaves old.inode doubly linked and permanently leaks an
overwritten new.inode on disk while the caller skips d_move().

[ ... ]

> @@ -3966,6 +4026,17 @@ static int ext4_cross_rename(struct inode *old_dir=
, struct dentry *old_dentry,
>  	if (!new.bh || le32_to_cpu(new.de->inode) !=3D new.inode->i_ino)
>  		goto end_rename;
> =20
> +	if (old.dir =3D=3D new.dir && old.inlined &&
> +	    EXT4_I(old.dir)->i_extra_isize <
> +			EXT4_SB(old.dir->i_sb)->s_want_extra_isize) {
> +		retval =3D ext4_fname_setup_filename(old.dir,
> +						   &old.dentry->d_name, 1,
> +						   &old_fname);
> +		if (retval)
> +			goto end_rename;
> +		old_fname_prepared =3D true;
> +	}
> +
>  	handle =3D ext4_journal_start(old.dir, EXT4_HT_DIR,
>  		(2 * EXT4_DATA_TRANS_BLOCKS(old.dir->i_sb) +
>  		 2 * EXT4_INDEX_EXTRA_TRANS_BLOCKS + 2));

[Severity: Medium]
Can a concurrent remount with debug_want_extra_isize race with this
unlocked check of s_want_extra_isize and cause ext4_cross_rename() to skip
relooking up old.de?

CPU0                              CPU1
ext4_cross_rename()
  reads s_want_extra_isize
  old_fname_prepared =3D false
                                  ext4_reconfigure()
                                    ext4_apply_options()
                                      raises s_want_extra_isize
  ext4_setent(handle, &new, ...)
    __ext4_mark_inode_dirty()
      expands i_extra_isize
      (moves system.data)
  skips ext4_relookup_entry()
  ext4_setent(handle, &old, ...)  <-- writes via stale old.de

ext4_reconfigure() updates s_want_extra_isize under s_umount and
s_writepages_rwsem, neither of which ext4_cross_rename() holds.  When
ext4_setent(&new) then expands i_extra_isize and shifts system.data,
ext4_setent(&old) writes through the stale old.de pointer and corrupts the
inline directory.  Preparing old_fname unconditionally when
old.dir =3D=3D new.dir && old.inlined avoids this race.

> @@ -4003,9 +4074,17 @@ static int ext4_cross_rename(struct inode *old_dir=
, struct dentry *old_dentry,
>  	}
> =20
>  	new_file_type =3D new.de->file_type;
> +	if (old_fname_prepared)
> +		old_extra_isize =3D EXT4_I(old.dir)->i_extra_isize;
>  	retval =3D ext4_setent(handle, &new, old.inode->i_ino, old.de->file_typ=
e);
>  	if (retval)
>  		goto end_rename;
> +	if (old_fname_prepared &&
> +	    EXT4_I(old.dir)->i_extra_isize !=3D old_extra_isize) {
> +		retval =3D ext4_relookup_entry(&old, &old_fname);
> +		if (retval)
> +			goto end_rename;
> +	}
> =20
>  	retval =3D ext4_setent(handle, &old, new.inode->i_ino, new_file_type);
>  	if (retval)

[Severity: High]
Can ext4_setent(handle, &new, ...) shift system.data without changing
EXT4_I(old.dir)->i_extra_isize, causing ext4_relookup_entry() to be
skipped?

ext4_setent() calls ext4_mark_inode_dirty() ->
ext4_try_to_expand_extra_isize() -> ext4_expand_extra_isize_ea().  When
ibody free space is insufficient, ext4_xattr_make_inode_space() moves
movable ibody xattrs out one by one via ext4_xattr_move_to_block() ->
ext4_xattr_set_entry(), which memmoves system.data (and old.de) inside the
inode buffer and zeroes its old bytes.  If a later iteration returns
-ENOSPC because only system.data remains, ext4_expand_extra_isize_ea()
exits without updating i_extra_isize, and __ext4_mark_inode_dirty() ignores
the error and still dirties the inode.

ext4_cross_rename() then sees i_extra_isize =3D=3D old_extra_isize, skips
ext4_relookup_entry(&old, &old_fname), and writes new.inode->i_ino through
the stale old.de pointer, silently corrupting the inline directory and
leaking new.inode.  Relooking up old unconditionally whenever
old_fname_prepared is true avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227085331.3001=
686-1-yifeichu24@gmail.com?part=3D1
