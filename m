Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544479;
	b=H5lEq5PI6QHIOGxXxCfbwNoGva+sGbfdidJoBBgnGLxOW85E80DHySNQ9dvUqShMka4+
	 krCCUKAFd6bNJ9XXB6m+CBG+VJCDn5FYKIPfIXkvrErM7KzWSnGIRCMJj/EM5J2y3npMo
	 5J2SJhdFajsAxCrHPzhGtlMSC6YM4hiaWwO3Rgm0Uo7zjoCC+R2/gpqAIlI7CSZQVNIHD
	 mLg9BB7tgcM2sbbit9n6z6VX8392Udl0Ru7lpSVSki4650GbI2/UgCGGZjE0Ph8JjxDyx
	 WNXZ3AWZ+KdrThqSFwgZ9udQTLUstPqYOgGR/EhP5JYM4dH+6nQAQVtEL2jwkv6JTPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NYSHbMqJ+RKG+Z8HU4EM2RHe3Dlro63pKNig3+OFZoI=;
	b=OeqLNvtAiJOavPs4IEf3pR6xkJ8kSMMTDcI10R5Hbr2oMkc8IBqidXXw5iBceWKTTQt6
	 f/09290lV+mqT8OP4RslL5VXUfh3ig7Hp5PEx+Dj7tW5yUyUMBV4J7PaS3vgdhBL6QZLT
	 BgNlzp1mGMCIGKihg+AFIrIL92TKqkqHmk/KekbW5MjTQDa6N2izhrquLxoe9W3+Q8mF0
	 a8ih5OFp3aLu15dPyV2pYrOY/E0U6TKZxC/ziCldrxLlTvNBmhluu4jGpXHImKp0T+8oY
	 j9YtWkNPrbowltKAilY92aSMLDvF6PsMTwK4G+/XTl45ndlDpm0Z9pP6zL/Lo5dVNqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RG063VFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A55606A31F
	for <linux-ext4@vger.kernel.org>; Tue, 29 Dec 2026 11:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RG063VFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC891F000D9;
	Tue, 29 Dec 2026 11:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544478;
	bh=NYSHbMqJ+RKG+Z8HU4EM2RHe3Dlro63pKNig3+OFZoI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RG063VFGni0EhnioXxmFX46HxZJW9x7AjHM4zrqmHT6fGsvQglb3slAEGLhuCydU7
	 WwD1dy5Tz569DYj9rTzC42rGO1QvOqOu+tXzLSEEUn+qZAqTugR4QKqPqJnCHJWmt1
	 wAnBYhwYrmomX2yYfN4jzkbYrywGRTAUX1aMbj8HJEnQTaqfIWu8TglaiN9rtRCdnw
	 k+jRRT34bJ0x01eiEh1Z5rVmUhBI/eqtxbHjBCi70nlwJ5GtoBLeuoX4SiH2/gLu46
	 /62zhlKJb8gpPptvn3eClzuJp4xxsEFQLGYj3NrIABt51R51p/deMDJJYRbE0pOy7d
	 rg++eVDvkdXVg==
Message-ID: <sashiko-outbox-291435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: relookup inline dirents after rename updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Y.f Chu" <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261229112336.3425054-1-yifeichu24@gmail.com>
References: <20261229112336.3425054-1-yifeichu24@gmail.com>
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
Date: Tue, 29 Dec 2026 11:41:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ext4: ext4_rename_delete() still reallocates on casefolded
  inline dirs
- [Low] ext4: duplicate ext4_fname_setup_filename() calls in inline
  rename paths
- [Low] ext4: dead force_reread logic left behind in ext4_rename()
--

commit 6dfe92197d86189bea0d8651268cc873a695e82f
Author: Y.f Chu <yifeichu24@gmail.com>

ext4: relookup inline dirents after rename updates

This commit prepares ext4_filename structures ahead of time and relooks up
inline directory entries after rename updates so that ibody xattr relocation
during inode dirtying cannot leave stale dirent pointers.

> diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
> index b2753daad49f4..3160c37361a67 100644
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

[Severity: Low]
Can ext4_rename() reuse the ext4_filename from the initial lookup instead of
calling ext4_fname_setup_filename() a second time?

ext4_find_entry() already prepares and frees the filename for both
old.dentry and new.dentry just above, and ext4_cross_rename() repeats the
same pattern.  On casefolded inline directories, each duplicate setup runs
an extra kmalloc() and utf8_casefold().

Calling ext4_fname_setup_filename() and __ext4_find_entry() directly for the
initial lookup and keeping the prepared filename until cleanup avoids that
redundant work.

[ ... ]

> @@ -3803,6 +3848,15 @@ static int ext4_rename(const struct mnt_idmap *idm=
ap, struct inode *old_dir,
>  		if (retval)
>  			goto end_rename;
>  	}
> +	if (old_fname_prepared && !(flags & RENAME_WHITEOUT)) {
> +		retval =3D ext4_relookup_entry(&old, &old_fname);
> +		if (retval) {
> +			ext4_std_error(old.dir->i_sb, retval);
> +			goto end_rename;
> +		}
> +		/* The source entry now points at the current directory data. */
> +		force_reread =3D 0;
> +	}

[Severity: Medium]
Does ext4_rename_delete() still perform a second lookup and allocate memory
after updating the destination entry on casefolded inline directories?

In a casefolded directory, ext4_lookup() splices the caller's dentry
directly, so old.dentry->d_name can differ in case or UTF-8 normalization
from the on-disk dirent.  Even after ext4_relookup_entry() refreshes old and
clears force_reread, ext4_rename_delete() still runs a raw byte comparison:

fs/ext4/namei.c:ext4_rename_delete() {
    ...
	if (le32_to_cpu(ent->de->inode) !=3D ent->inode->i_ino ||
	    ent->de->name_len !=3D ent->dentry->d_name.len ||
	    strncmp(ent->de->name, ent->dentry->d_name.name,
		    ent->de->name_len) ||
	    force_reread) {
		retval =3D ext4_find_delete_entry(handle, ent->dir,
						&ent->dentry->d_name);
    ...
}

When the on-disk name differs, this falls back to ext4_find_delete_entry()
-> ext4_fname_setup_ci_filename(), doing a post-update kmalloc().  If that
fails with -ENOMEM, ext4_rename_delete() only warns and ext4_rename()
returns 0, leaving both old and new dirents pointing to old.inode.

Passing the prepared old_fname into ext4_rename_delete(), or calling
ext4_delete_entry() directly after ext4_relookup_entry(), would avoid the
fallback lookup and allocation.

>  	if (force_reread)
>  		force_reread =3D !ext4_test_inode_flag(new.dir,
>  						     EXT4_INODE_INLINE_DATA);

[Severity: Low]
Is force_reread now completely dead in ext4_rename() and
ext4_rename_delete()?

force_reread is only set for same-directory inline_data renames.  On
non-whiteout inline renames, old_fname_prepared is true so
ext4_relookup_entry() unconditionally clears force_reread before this check;
on RENAME_WHITEOUT, ext4_rename_delete() is skipped altogether.

If old.inlined was false on a same-directory rename, ext4_has_inline_data()
was already false so the directory cannot convert from inline data during
the rename, leaving force_reread always 0 at ext4_rename_delete().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229112336.3425=
054-1-yifeichu24@gmail.com?part=3D1
