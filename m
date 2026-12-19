Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703829;
	b=1MMIGYSTKoWwgImU+lRzE36/quaxvzeB8gYatphnIaXc7I0GQKvwB0RlbYQiS4hgeeB2
	 5rgC15fnsQgHkUopm9Ns8DD6dT/XqsJNJk28ar5PgzbKLDZqVGms5JQ4WIvivj0ZYkgL9
	 81yepRrFH95qLw7Mpo7Nv0wUidFskgyu+KxycCT8d4W/nBNie7KmjBYjoFa+9E4WH9IDK
	 2oNPYCskwAfrwXS6axa4msyw0kvfRDM1t9Y8KBR1dUyIy9SMF0SmFqvgj5/bH22U8aheE
	 pttvuFVJH+sc/l4lWKeiHCSTjoONHKGOjRVQva0lGyzbk43TP1zeYCCFsjZVpgb/qww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dalHwAGS+uSWhbxVd56p5p6jQqgtHfMzjN3Dg20PQe4=;
	b=Yq0za3+D4HOn4HvYzbjGQwUqi0D/OoXj9sVDo+nzU/AWrPp2e7nfk19RFCfiu+Z8hRhc
	 3flfvL+V7LWShrMIVsqY2z+gL+X09RUUQERSLnr56341gDiPBvcQGYyFYdStFjlFYtFQA
	 pKZEMIHfCx6rFkb6BqrZtjgQdEKc4MinTHcPFAQPb43NVedQ51rGz4IpElaYPqWvbG2Og
	 9EdNFhAaCTUW/+BPAEs16fGULWNukYIkfzeM/KrW/AdXa7+5HMSJ89hYFh3ssfb2/irsU
	 LWRM4Qho0z9YqUTAUhRmbn30S4rrJLMJ0GAV0TveYJHTbfK41HLFSe61NjK01C7voMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNBz3913;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48677606A339
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 18:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNBz3913
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B55D1F000DA;
	Sat, 19 Dec 2026 18:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703829;
	bh=dalHwAGS+uSWhbxVd56p5p6jQqgtHfMzjN3Dg20PQe4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jNBz3913LDft/cO0mJSZZsVp7MkdXNQFuJqr0e7TT84SpG8v64/ai9H89Muac4/O6
	 eEbrMxvYErTJOe3rqdwVzoPgZc2Vlo0KY8KYjH2SMWoRuCdaQgUZBaSdjMxzC4drBm
	 2yPT3GhQguyHNlLUsJURgvoZ34bsuSE451Mz5zTrtXri1mW4RoA3Mo0QFuF/ZqOh+q
	 rIC402/dxS3AQgkAZf7Jc7MT/e1+Tt73hGUAruh/sg4OGsDFWOo7fDkuVIMz7Dv1JP
	 6fz0oG/YbTtL8JdfFlV+gOqI7r/4a/bk85U66s9b62LNKrwKBlBx6ywJelKSuL+6o+
	 HTIXDcYbpbyeQ==
Message-ID: <sashiko-outbox-279756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] qnx6: fix 32-bit directory page offset arithmetic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, "Jan Kara" <jack@suse.cz>, "Ryusuke
 Konishi" <konishi.ryusuke@gmail.com>, "Christian Brauner" <brauner@kernel.org>, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Matthew Wilcox" <willy@infradead.org>
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261218180946.77-6-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-6-ndokutovich@gmail.com>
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
Date: Sat, 19 Dec 2026 18:10:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] qnx6: signed 64-bit underflow in last_entry() for negative
  inode->i_size
--

commit c74506b7b70db7b7d48c87cce8a0188d04db0b53
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

qnx6: fix 32-bit directory page offset arithmetic

This commit switches last_entry() from unsigned long to loff_t with a
64-bit page offset and casts n to loff_t before shifting ctx->pos in
qnx6_readdir().

> diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
> index 56bbaffe4b444..165a41351d558 100644
> --- a/fs/qnx6/dir.c
> +++ b/fs/qnx6/dir.c
> @@ -38,8 +38,11 @@ static void *qnx6_get_folio(struct inode *dir, unsigne=
d long n,
> =20
>  static unsigned last_entry(struct inode *inode, unsigned long page_nr)
>  {
> -	unsigned long last_byte =3D inode->i_size;
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	loff_t last_byte =3D inode->i_size;
> +
> +	last_byte -=3D (loff_t)page_nr << PAGE_SHIFT;
> +	if (last_byte <=3D 0)
> +		return 0;
>  	if (last_byte > PAGE_SIZE)
>  		last_byte =3D PAGE_SIZE;
>  	return last_byte / QNX6_DIR_ENTRY_SIZE;

[Severity: Medium]
Can this subtraction underflow last_byte when inode->i_size is negative?

qnx6_iget() assigns the unsigned 64-bit on-disk di_size directly to
inode->i_size without rejecting negative values.  Unlike qnx6_readdir(),
qnx6_find_ino() does not check dir->i_size <=3D 0 before iterating up to
dir_pages(dir).

On a 64-bit kernel with di_size set to S64_MIN, iteration n =3D 1 gets a
zeroed hole folio from qnx6_get_folio() and computes S64_MIN - PAGE_SIZE
in last_entry().

That triggers signed 64-bit underflow, trapping under
CONFIG_UBSAN_SIGNED_WRAP, and wraps positive so last_byte <=3D 0 is
bypassed and last_entry() returns PAGE_SIZE / QNX6_DIR_ENTRY_SIZE
instead of 0.

Similarly, (loff_t)page_nr << PAGE_SHIFT can hit signed left-shift
overflow if page_nr reaches 1UL << (63 - PAGE_SHIFT).  Checking
inode->i_size <=3D 0 and bounding page_nr before shifting and subtracting
(or rejecting negative di_size in qnx6_iget()) would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218180946.77-1=
-ndokutovich@gmail.com?part=3D5
