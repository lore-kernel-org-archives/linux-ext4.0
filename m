Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905707;
	b=wGI/XwvFbmfiWqgLYhrtGMqjqi+iMJx/p34//QhOcZNFR+h3ZFZ6GV6mdXcX4C7lF18G
	 y5bNM8Ll55PRSHJ6WVKYRqyReGowpvL+tVVfaZpHrCLEZEHcO0AYEjOhS5kiL4Q2i2m3h
	 TDbLhgQDu3v8KjOoyk4GVqJ7dHkZqEKo2aHKo+/G8y/1Pdi8InlYwltisYxIZLaZVshBc
	 +rRlx0wm6+azwUZ1wNXPBemOmZCiIwpEdeXfkChc4T9ScyRL3n5Aew1oDJw1K2n3sQ9go
	 lqV8TvNP7XXh+OkpYScuYHlfnrj2blYm8xc1FY947CZCDm+lojLN+t0untBwPIfayvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5RjPy3gqOxfi6LVjcEh/kZ/rgyBolOmseUokSv6j/So=;
	b=XnNdGWsZQi3TLicadUiB/6ktaNM95vWXDfYJ0EKfgJn/mLhlR9C+Rf37RMPEKLeeY/bf
	 jfisadRTDMzNDD9QNJOctq4dgH9sdwwYzymtefcav0bVvecgTF0bFhDY31PmQrRs1iTD5
	 hz3uNE9oOcwDmHQprst8NdRghxYkChGISVVYZXNBMMEJxksS9Ziy6sn4zkd18spswbGvN
	 PWkc412gyx4ocHj/P31kZKxol8MYkvYAbdCKuwGFA25w2dSkBwHJirOkHr8RqIPCf0wOr
	 PP01NCDDVkN7TLYafin/9hzxdiNVfcLlWCnQYZGSTpbadm4KGRdVFU8SVAlZiyD4Yzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ioemeyv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352F6606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 12:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ioemeyv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6B9C1F0092B;
	Thu, 10 Dec 2026 12:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905707;
	bh=5RjPy3gqOxfi6LVjcEh/kZ/rgyBolOmseUokSv6j/So=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ioemeyv2xWNCpMxhcZsj+3pFeGe4HLQGAeiLkEIlFcLU9ywA6zH9NlNuRbIMGJ/Pg
	 A0DtVfjTIEkXIjBla4AAiF8DayxD5zJWug4uMQI+ZGqXSY8IYuogQRH2Wa3pSdYPKa
	 2fRW0wDf2Q3Z9cbTqj4lIGE82k06N+BqyCXxBFcrvgf/lv6VVKGPA1xp83P/FAhVqm
	 IhFi/ioSkUZU/dfDqFJYYqjMkjGnbxWMV9TsLgf4ATOXsbQCjUwhLgFroSFn/YZYCt
	 C+fOyPFYjKHLNlT0ru3FlUXhUCrADeeaY+39txxugW80aXU1p6uj6oEFhq3otmoJFN
	 X6sYkC8jJAHOg==
Message-ID: <sashiko-outbox-261034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ext4: don't lose the split error when restoring
 the extent length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Chu" <yifeichu24@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261210121228.584946-2-yifeichu24@gmail.com>
References: <20261210121228.584946-1-yifeichu24@gmail.com>
 <20261210121228.584946-2-yifeichu24@gmail.com>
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
Date: Thu, 10 Dec 2026 12:28:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: ext4_split_extent_at() drops fatal restore_err when err
  is transient
--

commit ef6e59f018f0c348264d75cdffa798a10e756ea5
Author: Yifei Chu <yifeichu24@gmail.com>

ext4: don't lose the split error when restoring the extent length

This commit stores the return value of the length-restoring ext4_ext_dirty()
call in ext4_split_extent_at() in a separate variable so a successful resto=
re
does not overwrite the error from the failed split.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 125f628e738ab..3ac3a296d08c5 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c

[ ... ]

> @@ -3289,7 +3289,16 @@ static struct ext4_ext_path *ext4_split_extent_at(=
handle_t *handle,
> =20
>  fix_extent_len:
>  	ex->ee_len =3D orig_ex.ee_len;
> -	err =3D ext4_ext_dirty(handle, inode, path + path->p_depth);
> +	/*
> +	 * Restoring the length is best effort, but the failure that made us
> +	 * restore it must not be lost: if this write-back succeeds while a
> +	 * previous error is pending, a valid path would be returned although
> +	 * the extent is back at its original length, and the caller would go
> +	 * on and convert or zeroout a range it never prepared.
> +	 */
> +	restore_err =3D ext4_ext_dirty(handle, inode, path + path->p_depth);
> +	if (!err)
> +		err =3D restore_err;

[Severity: Medium]
Can this drop a fatal restore_err such as -EROFS or -EIO when the first
ext4_ext_dirty() failed with -ENOSPC or -ENOMEM?

If the first ext4_ext_dirty() fails with -ENOSPC on handle credit exhaustio=
n,
__ext4_handle_dirty_metadata() aborts the journal and sets
EXT4_FLAGS_EMERGENCY_RO while returning -ENOSPC.  The restore
ext4_ext_dirty() then returns -EROFS, which is dropped because err is set.

Returning -ENOSPC instead of -EROFS lets ext4_split_extent() enter the
zeroout fallback path, where ext4_split_extent_zeroout() ->
ext4_issue_zeroout() issues blkdev_issue_zeroout() directly to sb->s_bdev
on an emergency read-only filesystem.

Checking if (restore_err) instead of if (!err) would preserve the initial
split error when the restore succeeds while still propagating a fatal
restore_err, matching the insert_err path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210121228.5849=
46-1-yifeichu24@gmail.com?part=3D1
