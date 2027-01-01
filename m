Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823466;
	b=AsglGA53S3A/I9GViOEDxqrLM7plmUdvYGwsn2hJQMvrLBTbPTGtlbJwMWQVijjOH+We
	 9hB2hFFqp2PeIoM6Q+zqCCl174bG0IOjN09OdGCsRqLGaXK7qFLEaRx4AqyHc8bDprv4s
	 c0ZI8ktqXauAo+8s3PH55FD5n0L7LjiiPpepqxQ4Pm1er76YHkYkHWK7EcdfWMjsJL0NN
	 rHbRTlq4/xlM81eUqTve4jJwRAvXYuVZDSR2N7U/9XWIyjrUerye7wtJNDF4RKnqv05mS
	 J/9JP1hq2MwqTf9JhhZsuf4KirZWTubShGnNfMu6IoHoujAwxt7O5yZlNEbjs1hpedg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZN+26grbIaK/6EYT1A1F9eey9xCiC22j59lqlwNjQ5o=;
	b=uN0tDB9YRvGYNvQAEKESarcWlqq4aDZAsnSRfNDDOFs8wUDdJ7Y5qmwc6MJ2sIhHe7VR
	 ex/oI9a5KoXYpiYEaKRiSF9KHy21WdOL7MYlP45VKBG0e4CaM3AgTE56mC4Gnf0DMZRNf
	 kUQ6SunnP7DQcewj0nCS6Jor8Lvv3r9YvWEl7W+UKLwjOcdxVoj1B0mBIeR3i6LBkMZAe
	 WUPGXzyCsoV1Zq2mrW3gHyOdAN9x4YEz49fsTzFIyt+bpMn1h2B/LSJ68wLsC2mpSp52w
	 e49NAg6aCcq+xE6R7bWJ84hlxALTMMaELtvE3L/IvPGpKZGDdxyw4F+IpTFQuO5srFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fazmMg/6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CD8606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 17:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fazmMg/6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 805621F000C4;
	Fri,  1 Jan 2027 17:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798823466;
	bh=ZN+26grbIaK/6EYT1A1F9eey9xCiC22j59lqlwNjQ5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fazmMg/6INhX5YvcwQOAX58sq7BqerWN4U+bCbGSahT2j0znvzUmqE/Y61Xc9HCC+
	 db9ElMlHac5x/BmllYDB8r5rEXx2JCX/y29B4sM88zvRQpq/05nLzDUYg9Y8R2Lh6Y
	 sRAwKsLBazPJZ7TsWeHVp/iIixBj6PF9Von/jjRlm7Q2zgLFvVAMa+Y8YmVepwKWPl
	 v3tKKmjG1sfGzl9iKL8r1vFNqct93U3sx9gZnFRCwG64D+eTDmdfXJSMve3SxGFHX9
	 zsuRXAWlAwUP+zSsrKgkMANot3VR5tqY5DU0pW3frbMqh99P5a/kF33ZFNgJzkd7yu
	 i2J9nbGBZq3BA==
Message-ID: <sashiko-outbox-294876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: don't invalidate folios when delayed allocation
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darko Tominac" <darko@embeddedsolutions.hr>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101165056.1470493-1-darko@embeddedsolutions.hr>
References: <20270101165056.1470493-1-darko@embeddedsolutions.hr>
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
Date: Fri, 01 Jan 2027 17:11:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: mpage_discard_folio() leaves mpd->start_pos at last
  discarded folio
--

commit 7c294c9953ea1eccb4f3830511ad065f0e523c90
Author: Darko Tominac <darko@embeddedsolutions.hr>

ext4: don't invalidate folios when delayed allocation fails

When delayed block allocation fails during writeback, this commit replaces
folio invalidation in mpage_release_unused_pages() with a new
mpage_discard_folio() helper that clears buffer state to look like holes
and calls mpage_submit_folio() to clean the folio while keeping it uptodate.

Link: https://lore.kernel.org/linux-ext4/20261203090009.16730-1-zhujia.zj@b=
ytedance.com/ [1]
Link: https://lore.kernel.org/linux-ext4/20251205133739.GA19558@macsyma.lan=
/ [2]

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index e15b4b001e57d..2a9c3a6e3fa82 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -1888,6 +1888,30 @@ struct mpage_da_data {
>  	unsigned int journalled_more_data:1;
>  };
> =20
> +static void mpage_submit_folio(struct mpage_da_data *mpd, struct folio *=
folio);
> +
> +/*
> + * Blocks for the folio cannot be allocated and we give up on writing it=
. Make
> + * its buffers look like holes so that there is nothing to submit and wr=
iteback
> + * only cleans the folio. Do not invalidate the folio: it may have other=
 users,
> + * who have it mapped or hold a reference from GUP and can dirty it agai=
n.
> + */
> +static void mpage_discard_folio(struct mpage_da_data *mpd, struct folio =
*folio)
> +{
> +	struct buffer_head *head =3D folio_buffers(folio);
> +	struct buffer_head *bh =3D head;
> +
> +	do {
> +		clear_buffer_mapped(bh);
> +		clear_buffer_new(bh);
> +		clear_buffer_delay(bh);
> +		clear_buffer_unwritten(bh);
> +	} while ((bh =3D bh->b_this_page) !=3D head);
> +
> +	mpd->start_pos =3D folio_pos(folio);
> +	mpage_submit_folio(mpd, folio);
> +}

[Severity: Low]
Should mpage_discard_folio() leave mpd->start_pos pointing at the last
discarded folio?

This assignment satisfies WARN_ON_ONCE(folio_pos(folio) !=3D mpd->start_pos)
in mpage_submit_folio(), but mpd->start_pos is never restored or advanced
past the folio.

When mpage_release_unused_pages() discards multiple folios,
ext4_do_writepages() then logs the mutated mpd->start_pos in
trace_ext4_da_write_folios_end(), misreporting the failed range, and uses
it to update mapping->writeback_index.

Saving and restoring mpd->start_pos across the discard loop (or advancing
it past each discarded folio) would keep it consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101165056.1470=
493-1-darko@embeddedsolutions.hr?part=3D1
