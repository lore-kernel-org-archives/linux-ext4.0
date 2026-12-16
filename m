Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430361;
	b=WcrSMhQcwVgo2HYwSQHuWdpqI+wQTPqQmbZYjQbGo4V4zj9yyVusPjTgtyCqYsfN2Cji
	 Tog+tk8uiNb24M8MwlYGrX3zJRC732ZxPYKG3duA8WTY4ATaG9TWRD9738EwghCHus25F
	 vz2wvvg6lhqqzvH9lqqRD7DCZLQSVdxmWsT0JdV4lCd527CNTQIhKM+I7KGivGvmXC+na
	 XWGGncFrDIuzet4Q7hMkKpqmewtSsrRFIF6/YAczVw5iN+DlIDezv1KPXolNGNF/Le9xi
	 sLPl3XzGcDCbSLYr0ET75rqAKn1sJm8xVVh/EXTH88evJ7iAdmD7xMM7tUS02t8RyAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NUs3vDIf9LQfKgnYV5meLMjZmYVodmkSHcbUCscGWgY=;
	b=x6ipPr/Z442iNzRkWYMlaZrKubXgmVDUzx0OGuiN7Tu6sVuqwg/KsvIxb4LOvp2/evXY
	 WkgKqbSYG8HSMCS/mjZNx0Ev5oemHC3zt7KIRn7KFocPPEyr0TEnoQjOZU2sWY25IoIUT
	 5RpiMoHY+hWfYCTwyRRU2T66Hh5SSe4jxhvRk1Lp+gly/Kg25Comz1Ns9AdWzWd7SxjhN
	 9p99qudahLp076/skA0x5RnSSN1z2FgDAWbOb8nN2W0mWOTKJIOdop3jBLHs3iidpDCzV
	 F25gCxjOakJv/Ta7VnCkaqcQFWmUUMwJlNkbQ6BLCvn/xAQ3rA26Nwp20sTbjSvr2zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcegpIEV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B51A606A339
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 14:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcegpIEV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 504011F01569;
	Wed, 16 Dec 2026 14:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430361;
	bh=NUs3vDIf9LQfKgnYV5meLMjZmYVodmkSHcbUCscGWgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mcegpIEVDAW+DnACzgHEtnzPzfs/Cf5B3Y1QY87+qS7jD7XzhTy//olFN61xThOi8
	 7I24Iv6xbTh+Z0QTU7PvAE2lEeXn1G7cAbYQNlrH25+dwBYsh4eXZfUlMwKxDRutEM
	 TDnuGck70omKgH7AWx23JRcG37Y5Gccapw0MtSO9HPG1onlIvIF7ACdWK7lW/0yHct
	 ZdokMiquJDpjdMVYl1T+lIWFoUITRM04FfAH0/SNfAm8paSg++cEdbY1Rknukd8fve
	 dOqHr3O3KTcG+OEF98EBIgKi5Xriyud+hJFil5HaqUoa5hfY7m665+NNOB6ErmqJzY
	 on7IQzQhTRKfg==
Message-ID: <sashiko-outbox-273176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ext4: report metadata after the last free extent in
 GETFSMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Kara" <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216140030.266691-5-jack@suse.cz>
References: <20261216135637.6455-1-jack@suse.cz>
 <20261216140030.266691-5-jack@suse.cz>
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
Date: Wed, 16 Dec 2026 14:12:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: ext4_getfsmap_meta_helper() still skips earlier-group
  fixed metadata
--

commit cc0de830775b33a9b692064cb862efbfd2df181b
Author: Jan Kara <jack@suse.cz>

ext4: report metadata after the last free extent in GETFSMAP

This commit adds a loop after the block group scan in
ext4_getfsmap_datadev() to report any remaining fixed metadata extents in
the queried range.

> diff --git a/fs/ext4/fsmap.c b/fs/ext4/fsmap.c
> index 40bdb7736ad57..749e8380e123d 100644
> --- a/fs/ext4/fsmap.c
> +++ b/fs/ext4/fsmap.c

[ ... ]

> @@ -618,6 +619,22 @@ static int ext4_getfsmap_datadev(struct super_block =
*sb,
>  			goto err;
>  	}
> =20
> +	/*
> +	 * Report remaining fixed metadata in the range. The callbacks above
> +	 * process only metadata in front of a free extent or overlapping used
> +	 * blocks at the beginning of a block group.
> +	 */
> +	list_for_each_entry(p, &info->gfi_meta_list, fmr_list) {
> +		if (p->fmr_physical > end_fsb)
> +			break;
> +		/* Already reported or before the start of the range? */
> +		if (ext4_fsmap_next_pblk(p) <=3D info->gfi_next_fsblk)
> +			continue;
> +		error =3D ext4_getfsmap_helper(sb, info, p);
> +		if (error)
> +			goto err;
> +	}

[Severity: Medium]
Can fixed metadata after the last free extent in a block group still be
missed on multi-group queries?

When a group ends with fixed metadata after its last free extent, those
entries stay on info->gfi_meta_list.  If a later queried group starts with
used blocks containing metadata (such as a backup superblock),
ext4_getfsmap_meta_helper() is called with fs_start at that later group:

fs/ext4/fsmap.c:ext4_getfsmap_meta_helper() {
    ...
	if (p->fmr_physical <=3D fs_end &&
	    p->fmr_physical + p->fmr_length > fs_start) {
    ...
}

Because of the p->fmr_physical + p->fmr_length > fs_start check, the
earlier group's metadata is skipped.  Emitting the later group's metadata
then reports the skipped blocks as EXT4_FMR_OWN_UNKNOWN and advances
info->gfi_next_fsblk past them, so the new post-loop skips them too.

Dropping the p->fmr_physical + p->fmr_length > fs_start check in
ext4_getfsmap_meta_helper() and relying on the existing
info->gfi_next_fsblk filter would flush earlier-group metadata first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216135637.6455=
-1-jack@suse.cz?part=3D2
