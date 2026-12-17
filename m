Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510115;
	b=v0EHMLEBW8jpaD7JJoeq3rxgxevxQAsK5QGngI+2R6+BL8II737RlAU5cNxAFPf5JNPd
	 TVgiUXk8ZIW/ykLI0f2dgD2tyI2DWuFnX3Go9b71tbst+Uib1qi0A+E5VYq3xuhrL6IwR
	 JXNSH1SdfCFW3y+ISBELolewrKIR6Z+47HHrV+KVMPfd0AYyw0yYKBljbTzbu4+wAtoVJ
	 R2ZaJms9Z0yyNoBZ6crYYxpcaTE9Am2X0Jxi6Wfk6AR6zOQCskWa7nlzjRxagMJrKJWsh
	 fsL5HcPEacVTnMI9aR4ZDaYyhzFuwDD/onOY35bx63qIpplsDXAw6oP6uD6oL0ELTSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QKqo5LgZh/Tua7M0qLm203iHVa33Hxty8nex+A02+oM=;
	b=ELbcEjqIANGaRvPubw4hkKL7bb8kY5DBWpp4y0rxpyNzJvZyJ+5FsulFY8miIncxz6CP
	 M2qlFkwVY8P+yHs0KvZSNeDqkN6pjTfWPiK9xjb+GW0W3chBYUKym0Nzhv7CjE/i/v/7v
	 tcQoRx9Y3cng1jlBM4qg6L35OsG6i25JXC4RBsJmJdwa/vBudxpLv4N3ztaox1TxXrw90
	 k8TcOHsxGVzUPf9USobZwL2pcS4SoHMqMEdP7peyj56J1T6S9gw7mewfha66Gs1I/cqId
	 P9W26iKEZV85MkbItDJgF1F5lYQMx2G14hJOTMncMgibUalTVpkVLHWvv5IydNWrNeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V20UEpfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492CA606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 12:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V20UEpfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64471F01564;
	Thu, 17 Dec 2026 12:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510114;
	bh=QKqo5LgZh/Tua7M0qLm203iHVa33Hxty8nex+A02+oM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V20UEpfF9u59yGi1z302ksMc4Q/w1J1Y1jp/tAI16gt8wmMFGJIqAaGzKxk5qJnbB
	 h5gTB2OSCz/SDTZA9DcRoBImss39G5qejbk96ZjRHBntf9atYarYfETM95scE9gG6M
	 6jYz+EtR7CccExBRVklMRHKwSoo7viQ/FM0UsaG7Z9kahXLQs00H762ri59V0HT8K4
	 JxB/+Tl0KjOkvL5tIeMeCqz6Y0tPi2nHEXXKQxyHS1gUUe9g7owZ24TDnFiI7bIVZZ
	 WG+oKA08GWvRUZUyzPOz0jkKi4FVSupGVw1FbjG7pwcKVqBTJ+66/jIQIKkoLbPq+V
	 kckGTD6AdBBEA==
Message-ID: <sashiko-outbox-275203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] ext4: report metadata after the last free extent
 in GETFSMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Kara" <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261217120718.361322-5-jack@suse.cz>
References: <20261217120514.3191-1-jack@suse.cz>
 <20261217120718.361322-5-jack@suse.cz>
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
Date: Thu, 17 Dec 2026 12:21:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: emit metadata covered by gfi_lastfree out of order in
  GETFSMAP
--

commit fb7049f5cc0340fba75749a38e549528373775ea
Author: Jan Kara <jack@suse.cz>

ext4: report metadata after the last free extent in GETFSMAP

This commit adds a post-group loop in ext4_getfsmap_datadev() to report fix=
ed
metadata extents remaining in a block group after its free extents have been
processed, flushing any buffered gfi_lastfree extent first.

> diff --git a/fs/ext4/fsmap.c b/fs/ext4/fsmap.c
> index 40bdb7736ad57..4af106d8053b5 100644
> --- a/fs/ext4/fsmap.c
> +++ b/fs/ext4/fsmap.c

[ ... ]

> @@ -603,6 +605,36 @@ static int ext4_getfsmap_datadev(struct super_block =
*sb,
>  		if (error)
>  			goto err;
> =20
> +		/*
> +		 * Report remaining fixed metadata for the group. The callbacks
> +		 * above process only metadata in front of a free extent or
> +		 * overlapping used blocks at the beginning of a block group.
> +		 */
> +		group_end =3D min(end_fsb,
> +			ext4_group_first_block_no(sb, info->gfi_agno + 1) - 1);
> +		list_for_each_entry(p, &info->gfi_meta_list, fmr_list) {
> +			if (p->fmr_physical > group_end)
> +				break;
> +			/* Already reported or before the start of the range? */
> +			if (ext4_fsmap_next_pblk(p) <=3D info->gfi_next_fsblk)
> +				continue;
> +			/*
> +			 * We can still hold a free extent that started in some
> +			 * previous group. Emit it first to keep records
> +			 * ordered.
> +			 */
> +			if (info->gfi_lastfree.fmr_owner) {
> +				error =3D ext4_getfsmap_helper(sb, info,
> +							&info->gfi_lastfree);
> +				if (error)
> +					goto err;
> +				info->gfi_lastfree.fmr_owner =3D 0;
> +			}
> +			error =3D ext4_getfsmap_helper(sb, info, p);
> +			if (error)
> +				goto err;
> +		}

[Severity: Low]
Can this emit a fixed metadata extent p out of order after
info->gfi_lastfree?

ext4_getfsmap_datadev_helper() buffers a group-ending free extent in
info->gfi_lastfree without advancing info->gfi_next_fsblk.  On a corrupted
flex_bg image where ext4_valid_block_bitmap() skips verifying fixed metadata
bits, a fixed metadata extent p can fall within info->gfi_lastfree.

Because the skip check runs before info->gfi_lastfree is flushed, p is not
skipped.  Flushing info->gfi_lastfree advances info->gfi_next_fsblk past p,
and ext4_getfsmap_helper() then formats p unconditionally, emitting
overlapping, backwards-ordered records and breaking cross-group coalescing.

Skipping p when info->gfi_lastfree.fmr_owner is set and
ext4_fsmap_next_pblk(p) <=3D ext4_fsmap_next_pblk(&info->gfi_lastfree) would
avoid both the out-of-order record and the premature flush.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217120514.3191=
-1-jack@suse.cz?part=3D2
