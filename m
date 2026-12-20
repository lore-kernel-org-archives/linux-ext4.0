Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757090;
	b=zQ5rYF1JDKmvkXrackNgaodovZkrQnDFYYrwDnCYMTeIkYRbkzRCcCP0mqno9Ye61ish
	 yJIkGNrEMaem5NMREVNp9O6lFSVJonYAf/wKY5cU0fX6a4Mrgz2DRSKbFGqJbbeGvXcVk
	 6jPzKuhM7oLPxpteunBqE9ojirCGK/w3MIh5CHOI3pd9TAvVukbG40F29q2Qxjh5xKvAv
	 90z2SkShLzX6+b3cCmnFazZXyzOJQxqNKNx25jxuuqbHwRe2/nCBAcKXErwUytCRa6K6O
	 S/Lv1WbCs+WORyvERF7a16oDPLUQZq7q00TStPfOwwn9Dk9kybfQ7LYHNMYu/DQ8uUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qVKQlRzsmQx6NK3cVxzCndHq5vCj4iuxL8NParGkNLY=;
	b=qSY4z++p05AhRPZkzaG/b4kEupHAVlKZEHRwCZIFzPALGrPbkhewIQd0WFYodVlkN6a4
	 GBbch9CP2g1cc/b6CuB+qJjHxlQXgFL4XFVBuIGkSfFo4/PvgIfFm0q2WAexdd4OdYbXy
	 t81HGRkfo+F+1VD8X3j2UoHCSStcmPMCaWIMLF9+mmkAZ7wVJSNve4whC+fbQhqGYnSIP
	 0o7F7BSo8wB0nyKKQvttMdasDx0YXRpOOzRY099wE1lc1+eX0zUbwdw+37XsuEeFsDT+s
	 NZUYaBs4Oac529lrymw5uf3bT692JVawaNogtAIUgoMYF/zK+FCJRUJMQJImNTEZS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsP34dEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D843C606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 08:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsP34dEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89CFC1F000D9;
	Sun, 20 Dec 2026 08:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757090;
	bh=qVKQlRzsmQx6NK3cVxzCndHq5vCj4iuxL8NParGkNLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fsP34dEF/jJNbjQJr2or2nUQRVmAmKuWmW3tYWkGDfrmatW7OOGyH06uTJ8FyZgpH
	 gDCEg3nccJl3LRUHjAKOhDICDDs+K61yj3p2CYgKX1tg34MV4oNQeFljJzKs/iBqML
	 y/wSiBltTak2MH5sK6khMbockieIZabWsSX+1Vll8vtijRiqOk9F4ee10YyM76bRPz
	 CIL46ElWs1n95QFOLOgsu7CZHZ+6lcNVn6bcVrg71w27qbQrT8MO+5d7+4hxdhPHlu
	 KpWgDjFo5Pjolb3OccIJJcmEfif4T7AHwsXi6IG7cQJEemhXpL8roVEEPlg/B9nNNN
	 noqwlmekvFm1Q==
Message-ID: <sashiko-outbox-280187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/14] ext4: only drop es cache if extent changed
 during split
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-2-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-2-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 08:58:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: ex_changed cleared after partial insert ENOMEM in
  ext4_split_extent_at()
--

commit 31606c5e83c1a98596d986bf610529c651c7ec30
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: only drop es cache if extent changed during split

This commit adds an ex_changed flag to ext4_split_extent_at() so that
ext4_es_remove_extent() is only called on error if the extent tree was
modified and not restored back to its original length.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index a8d0a0aa1d11a..7fb48bbece43f 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c

[ ... ]

> @@ -3319,13 +3322,15 @@ static struct ext4_ext_path *ext4_split_extent_at=
(handle_t *handle,
>  fix_extent_len:
>  	ex->ee_len =3D orig_ex.ee_len;
>  	err =3D ext4_ext_dirty(handle, inode, path + path->p_depth);
> +	if (!err)
> +		ex_changed =3D false;
>  out:
>  	if (err || insert_err) {
>  		ext4_free_ext_path(path);
>  		path =3D err ? ERR_PTR(err) : ERR_PTR(insert_err);
>  	}
>  out_path:
> -	if (IS_ERR(path))
> +	if (IS_ERR(path) && ex_changed)
>  		/* Remove all remaining potentially stale extents. */
>  		ext4_es_remove_extent(inode, ee_block, ee_len);
>  	ext4_ext_show_leaf(inode, path);

[Severity: Medium]
Can clearing ex_changed here skip ext4_es_remove_extent() even though
ext4_ext_insert_extent() already mutated the extent tree?

ext4_ext_insert_extent() increments eh->eh_entries and writes newex into
the leaf before calling ext4_ext_correct_indexes() and ext4_ext_dirty().
Neither error path rolls back that insertion.

On a root node (p_bh =3D=3D NULL), ext4_ext_dirty() can fail with -ENOMEM
via ext4_mark_inode_dirty() -> __ext4_get_inode_loc() ->
ext4_sb_getblk().  Because ext4_split_extent_at() treats -ENOMEM as a
transient error, it jumps to fix_extent_len and restores ex->ee_len.

Under errors=3Dcontinue, if that rollback ext4_ext_dirty() succeeds,
ex_changed is cleared and ext4_es_remove_extent() is skipped.  That
leaves the extent status cache populated and out of sync with the
overlapping extents now in the tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D2
