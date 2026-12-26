Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798279644;
	b=BHKDlgL4xCfC439vhrZ6Ra6yTmCnMiDJScF8dbZcOZbxXcfuYzWgE+s/3kzS2X28NSLo
	 SFdNKzFMJlXaE1awN/MczQp7g8htKcX6fw3oExbLWA7QdV+LQLP6mRGVa6PBmE3J7r+OH
	 fzR7fJj3D1Aq+02uMl0+4+5nX2LMTvK9njCYazz9YeItHlclXggS0r4DHg/MWxeFhFvQW
	 F8oAR2qzGh/G9dAxjUeXwZVCK6Rj5WhHd4IpQWnKfoBim4M7YvZlFt8aggxhOkq7TzkT0
	 fatlA2bm6tPc9LFhCeofJyk+bnlW2ZAntR/I1IzXhyWIUNPjMGdxAHofuzPaz42IOHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tRELW3cbhUpwL5WzfiFGWwECdArItPUAxxYcTRjTmLs=;
	b=WlvUbG6rajhU3u7FLjTyc9K2gRiMwEIv9yNIsLhAJguvxD7hYtin45qrs46ohu13uaz5
	 L+KEAxp/jvJ1MntwxBZoPstY7wjGiu3lbvtVLQhfmmbCmLGA8uSU1TyOWuGBTYtAVYUpz
	 F09GYtEIk91Wc9slUdXqynU3Ezv6L+kfJZ1VDIhkAETiJIw1mlkKbZYO+0j/FmmnZwr9L
	 +GNNHqAZGHUKW4IbM/r4C6MoX56lJWxRdLiO6q/PgQbYxzayNSDvr6YjyYxR2EpFQla/A
	 /IuzGmEs+g1S0UzIi/I0qGw8zmHAKt43yRZn67LdMvo1zSO9s8il4qeenJB2lnKGTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5b6mrlf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F14606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 10:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5b6mrlf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCAD91F000D9;
	Sat, 26 Dec 2026 10:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798279643;
	bh=tRELW3cbhUpwL5WzfiFGWwECdArItPUAxxYcTRjTmLs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5b6mrlfJS7XuOx5XAAODD09PlTY18L4YhUPTUsHNv9oyGksrLZUg3e3aX4rPV5v2
	 JfhKHxR0I7y53W7swBYj+gwM23NexsPqE4Nc2BF3rNVuRM9HBexmMDTR0Cgb2iRsMV
	 wryuDlAMGY4HlPX0bM8j5MyscRk8G156df/MkcksIQVyB0WPO1L4VMditXzcCWcapv
	 sNfM5PwRUxTq1hvfyu/LpNQwNkLgJaqQzcW6apu8X0L7GCimeXnAGlgMC7Cn383gWt
	 cvLrEswTxRw+8lMD33BRnoI2i9zIR5464WOEk39i1lTJTbZXuQtgl+/ulks5tVZ5a6
	 Q0JkXo5atXZAw==
Message-ID: <sashiko-outbox-288811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reject verity for bs > ps cases
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qu Wenruo" <wqu@suse.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <29b055abc4bd52ea9b50b4944c6d04e92026575d.1798278712.git.wqu@suse.com>
References: <29b055abc4bd52ea9b50b4944c6d04e92026575d.1798278712.git.wqu@suse.com>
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
Date: Sat, 26 Dec 2026 10:07:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ext4: online verity enable bypasses bs > ps mount check
--

commit 0488300d1d66ca452ce2fc6a2a087e7284216ca3
Author: Qu Wenruo <wqu@suse.com>

ext4: reject verity for bs > ps cases

This commit rejects mounting ext4 filesystems with the verity feature
enabled when the block size is larger than the page size.

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..0ef2dbf192012 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -5220,6 +5220,17 @@ static int ext4_check_large_folio(struct super_blo=
ck *sb)
>  {
>  	const char *err_str =3D NULL;
> =20
> +	/*
> +	 * The fsverity core requires the Merkle tree pages to be order 0 to
> +	 * use the per-page PG_checked flag, but for bs > ps the page cache
> +	 * can only hold large folios.
> +	 */
> +	if (ext4_has_feature_verity(sb) && sb->s_blocksize > PAGE_SIZE) {
> +		ext4_msg(sb, KERN_ERR, "bs(%lu) > ps(%lu) unsupported for verity",
> +			 sb->s_blocksize, PAGE_SIZE);
> +		return -EINVAL;
> +	}

[Severity: High]
Can online verity enablement still bypass this mount-time check?

A bs > ps filesystem mounted without verity can still get
EXT4_FEATURE_RO_COMPAT_VERITY enabled via EXT4_IOC_SET_TUNE_SB_PARAM, as
ext4_validate_tune_sb_params() does not check sb->s_blocksize > PAGE_SIZE.
Once set, subsequent mounts fail with -EINVAL due to this new check.

On the live mount, FS_IOC_ENABLE_VERITY then enters
ext4_begin_enable_verity(), which also lacks a sb->s_blocksize > PAGE_SIZE
check.  Verity enablement succeeds and reading the file still triggers
VM_BUG_ON_PAGE(1 && PageCompound(page)) in is_hash_block_verified().

Should ext4_validate_tune_sb_params() and ext4_begin_enable_verity() also
reject sb->s_blocksize > PAGE_SIZE, similar to commit 0e341d1d29db ("ext4:
refuse encryption when block size > page size")?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/29b055abc4bd52ea9b5=
0b4944c6d04e92026575d.1798278712.git.wqu@suse.com?part=3D1
