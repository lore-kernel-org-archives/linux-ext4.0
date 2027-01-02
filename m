Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907019;
	b=QjnbelZRODW3JtNQzuEC2L6dklEmnKIt+yxQI84pfH+IxWCL9bSbNzQv0fR3WepGim7i
	 2e3UFWM0hVPOXh2R+EU4lDhqwLrnSrNhk+42Ac00Tnl0k5koU/wswv2a/Ohy159+H3bjD
	 KNrRO1gZ8c4MP4yk3ZFU1HNre7GLTdjmngXNm+zZM03tBv5ci6edKEWe2aZMmj4kqsn7l
	 jg6qAR74nIjwA6go/UfFZePPSFXN+qriS8/qICfJE9Pf83WD3IRjW7cGsOOoS85727gh/
	 T+6rPiwLZd6oGFdhQ2pJzT1Z8RFaTLZdMs/iVYlVtdXEeETAzvNMvSOzI6z1AC/zFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nUhWibs/PcZj+Go4OvX6UXltt20s1tOaZEY3datIRlU=;
	b=oddxvU9NvkXQWrTCFEkHZNiXKj1rqkY4bfdlBVob847CKYBV4KYcCIpBc0CLM1dumEg6
	 6LrrcNfxLlHzIhWxdIJvRfe7rSApzrGpsZTisx8tYQbqdFd/649C4Exbtb5P60cusKpWS
	 ck6QgUz3UhSknJwooCGlahS1vv4pLZu3oFli/aTvBSIcA12laI4394R99BbAbKNUuzyCZ
	 vYIEx4eg7W5TwKN2LjniD6/dt8RtdaJC1G0P1zyyr1uLM3dhKjDzvuMqayuivydKCAe46
	 xnLYNMgeEQzrUme5CApGRGK1MSIkd6Bs4W4Lrk8qIy6D3JuCANSSJ+ugZMLxCtBklCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCWlz9a4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39A3606A31F
	for <linux-ext4@vger.kernel.org>; Sat,  2 Jan 2027 16:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCWlz9a4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C371F000C4;
	Sat,  2 Jan 2027 16:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907018;
	bh=nUhWibs/PcZj+Go4OvX6UXltt20s1tOaZEY3datIRlU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jCWlz9a4BgJwB4pnv95nMn/IeUYqlMl7+oYPcpg0JO1x2t/hyGmZpgKCuZ7f3EzRI
	 cKfMIChTNIPoXTP3omURy0NoobJs4pL5jm9mUmDWSWS2XhGjcDkQaPkkGaSecuE29O
	 Mnutzqlv50Ty5JdzYHCt/6nAeeNXHjgBjPy5Lk5uCmhwThBfprNM8e7wu7KIOsfXqm
	 rjLDhaiW03s9BW9YLlqcWPnEYWcbRul0avCAVbzdMkiLg+KbYFgmI0TZkGOJRUGEkh
	 cnssvi3Yg5BoMpPRxs20hBpehO/MzF1ZX7IZ76AGyal9edNp4JBnVY94pihCi1LKRX
	 Ia0rgT729Hjtw==
Message-ID: <sashiko-outbox-295632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: reject casefold changes on encrypted indexed
 directories
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261231052805.59d533c85f53486d@163.com>
References: <20261228140618.3605718-1-shawnq1@163.com>
 <20261229002849.GO2550@sol> <20261231052805.59d533c85f53486d@163.com>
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
Date: Sat, 02 Jan 2027 16:23:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: wrong errno precedence in ext4_ioctl_setflags() for
  casefold changes
--

commit 5419729fa511db662f53ff7384e88fbc028d3984
Author: Shawn Shao <shawnq1@163.com>

ext4: reject casefold changes on encrypted indexed directories

This commit rejects setting an encryption policy on an indexed casefolded
directory and rejects toggling EXT4_CASEFOLD_FL on an encrypted indexed
directory, since the existing htree hash format cannot be safely converted.

> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712c..9b95bea1ba2cd 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c
> @@ -629,6 +629,17 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  		migrate =3D 1;
> =20
>  	if ((flags ^ oldflags) & EXT4_CASEFOLD_FL) {
> +		/*
> +		 * Changing EXT4_CASEFOLD_FL changes the hash used by an encrypted
> +		 * directory's htree.  Even an empty index cannot be reinterpreted
> +		 * safely, so reject both enabling and clearing the flag.
> +		 */
> +		if (IS_ENCRYPTED(inode) &&
> +		    ext4_test_inode_flag(inode, EXT4_INODE_INDEX)) {
> +			err =3D -EINVAL;
> +			goto flags_out;
> +		}
> +
>  		if (!ext4_has_feature_casefold(sb)) {
>  			err =3D -EOPNOTSUPP;
>  			goto flags_out;

[Severity: Medium]
Should this check go after the feature, directory, and emptiness checks
below?

Placing it first changes the errno returned when toggling EXT4_CASEFOLD_FL
on a non-empty encrypted indexed directory (or on a filesystem without the
casefold feature) from -ENOTEMPTY or -EOPNOTSUPP to -EINVAL.  This also
diverges from fscrypt_ioctl_set_policy(), which validates S_ISDIR() and
empty_dir() before ext4_set_context() returns -EINVAL.

Moving the check after !ext4_empty_dir(inode) preserves the existing error
precedence while still rejecting empty encrypted indexed directories.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231052805.59d5=
33c85f53486d@163.com?part=3D1
