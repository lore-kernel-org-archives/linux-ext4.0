Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037283;
	b=rtOqgm3Nw/tAir5RxOYTfl0keY79JkyYS/AJcI9dxIP+B3LcRTc/v9PCiqwPveQBkI1m
	 +tnL+wQV3KiFCU/SOnY1aZ66vsj2BlwGy+Y675vr4cHDxt6Kgr9TVHvHVde63eKwGBZbJ
	 VY3kNB7Xdcizx3hQRDvAx7ncru1PHEyj9dHi9UuTXsKGfOkXJSBbLYohPEX+CDdtl0Qyj
	 i93Uqhhvvr5iAfLjXOfjABE0f4d6oLQcMfkCG+MASuC+bCtL13vWlzARvjja5vFTthyAA
	 dWNobOi10xf/xVksHSxgnHPEvxTVy5JbbqTyZthiy+eemfMqQyXQgMjzSTQoClSoNuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037283;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DUNdKHF/qaBKO/xt5sCeMLffGoUSJZPhDA3/3YiFmFc=;
	b=IWTchihAOeYPWz9VhfYPYQrPq34WKkBGq2AyqIAWaWFpVhck37/v1X7p5IJclLuj3rYZ
	 H0v09aCYHgEV7QgIwJi7QyPyq5YHSq+YEodIeOU3R4bpe2m/okRIPA6kCYY4j4qSTfW+Y
	 zm8zQlARhLdOG+nbwkO27m3fBHc6douLWzxSaHi+QKjvcdyTTPGM2mgHFuCa1Vm0HVIVG
	 GdzuqjtlrX82GzijYRvLUN8IP5pA/m7jF4tNhaPBPQzmAXlckx1kumSREd4JMd1jlCFC1
	 lFQM5dcJncmgX9DjKS3xJ5mQBGl3IoXYB7Ip905cMOZmvXXleaOnUTU/mLCkifAFaGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2jpExaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8A9606A320
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 11:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2jpExaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170291F000C1;
	Mon, 30 Nov 2026 11:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037283;
	bh=DUNdKHF/qaBKO/xt5sCeMLffGoUSJZPhDA3/3YiFmFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V2jpExaT4KVhI3vhi1FkNZU7ZzwCdYiF+Lvx5Hi9f36WTYP7MJ+LnwUA1//QrobYy
	 Wvv5VyddX3v7WQ3v5KrSXLnRk4Z6eBl+O2+Gi+GAs+yIzM1pvL7wYwpkPYI757l1a+
	 6eKs1A1ZiWhm0aHybt1gt0kmOVsXOXZN7jy3QY9ZRdRgFF6J8lV/aGdHzhXJJKHN9k
	 rswN3ZvYM6kEHYKpApy147nk7SUUQPBEnZ20vdKN2H4tKZhQGY8OGyD9IjBQFMvPZF
	 n4/k5iZYPF7uRqHSXBQxCUN9kUAWC2kQ6SSasd/MMjCjHMygAbzgnOXWkVH937/nKB
	 ktZs0LGc5C+Dg==
Message-ID: <sashiko-outbox-240927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: Add validity checks for the casefold feature
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Adam Davis" <eadavis@sina.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261130110526.116017-1-eadavis@sina.com>
References: <6b0ce1e1.8ccee5ca.1045fd.02b4.GAE@google.com>
 <20261130110526.116017-1-eadavis@sina.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 11:14:42 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ext4: build failure in ext4_validate_tune_sb_params() when
  !CONFIG_UNICODE
- [High] ext4: !sb->s_encoding check in ext4_validate_tune_sb_params()
  breaks casefold
--

commit b69d2db6559fe89244b924e5c930a3c0e5ee3784
Author: Edward Adam Davis <eadavis@sina.com>

ext4: Add validity checks for the casefold feature

This commit rejects setting EXT4_FEATURE_INCOMPAT_CASEFOLD in
ext4_validate_tune_sb_params() when sb->s_encoding is not initialized.

> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712c..48d30c5294908 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c
> @@ -1464,7 +1464,10 @@ static int ext4_validate_tune_sb_params(struct sup=
er_block *sb,
>  		    (params->clear_feature_incompat_mask &
>  		     ~EXT4_TUNE_CLEAR_INCOMPAT_SUPP) ||
>  		    (params->clear_feature_ro_compat_mask &
> -		     ~EXT4_TUNE_CLEAR_RO_COMPAT_SUPP))
> +		     ~EXT4_TUNE_CLEAR_RO_COMPAT_SUPP) ||
> +		    (params->set_feature_incompat_mask &
> +		     EXT4_FEATURE_INCOMPAT_CASEFOLD &&
> +		     !sb->s_encoding))
>  			return -EOPNOTSUPP;
> =20
>  		/*

[Severity: High]
Does accessing sb->s_encoding directly break the build when
CONFIG_UNICODE is disabled?  struct super_block only defines s_encoding
under #if IS_ENABLED(CONFIG_UNICODE), and CONFIG_EXT4_FS does not depend
on CONFIG_UNICODE.

[Severity: High]
Does requiring sb->s_encoding here make it impossible to ever enable
EXT4_FEATURE_INCOMPAT_CASEFOLD via EXT4_IOC_SET_TUNE_SB_PARAM?

At mount time, ext4_encoding_init() only populates sb->s_encoding if
EXT4_FEATURE_INCOMPAT_CASEFOLD is already set in the superblock:

fs/ext4/super.c:ext4_encoding_init() {
	if (!ext4_has_feature_casefold(sb) || sb->s_encoding)
		return 0;

When the feature is not yet set, sb->s_encoding is NULL and this check
returns -EOPNOTSUPP.  When the feature was already set at mount time,
ext4_validate_tune_sb_params() clears already-enabled features from
params->set_feature_incompat_mask right below, so the enabling_casefold
branch and the EXT4_TUNE_FL_ENCODING handling become unreachable dead
code (and test_validate_tune_sb_params() in fs/ext4/ioctl-test.c fails).

If EXT4_IOC_SET_TUNE_SB_PARAM is meant to write the feature to the
superblock for subsequent mounts without loading sb->s_encoding online,
should ext4_ioctl_setflags() check sb_has_encoding(sb) alongside
ext4_has_feature_casefold(sb) before allowing EXT4_CASEFOLD_FL to be set
on a directory?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130110526.1160=
17-1-eadavis@sina.com?part=3D1
