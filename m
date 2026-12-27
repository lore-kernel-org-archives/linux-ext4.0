Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382417;
	b=gBdv54El69NVgGzelv1zW9NPQZio4VdHYkVlIZoQOUBWo8SRs4JZ6E4btNs/0oV/1dzv
	 M2sOdmEiYn+PpI95JfQhn2JzT+rG8K7AKd8Oue9FgsrSEhBPtGqbZHjlxQESs75Gyorfy
	 riH0cJTVxMP/LsqXxraOCaJdmdd+LfNsXnrDoy+bMhM9YfM9lJZOkRgiMsoaRmxSr/HO2
	 W77pfPyeg1WIU+3fZkQ5uGt06v2Rexia/0bZ+XXgtBDp48h5dyYSmkzf/UYQZB++xXJtl
	 sKDE8hIuhvUpAAsbpA3XnJCt0VaabYRHqMJCo82r3xhRRX/2EOEgkXmMKDi/UDDp/dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382417;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=NQhjSEyt8Y/2w/OT4svkCpXAdgmo76jxKd2poiphdjc=;
	b=nl/ho9an9QdgVgArHxWnh7xP+sN7bPmyk2qrTUbWtdJLRmJ+RsgDppWwHDB1aldo2Pn/
	 8LF5/yLkPkr1tjfBOD+ATUUpg4aXjV8S+SFzXmcx5tPJN96kNeob1dU9ucvjmbqbAWFoT
	 Sr0fIrf0PS608jOGadQDyFDVxA/sf+4F0lXTQj6zGrRGmDESR2coG8hPHoxIC9uEYgcwQ
	 FqhCTlpiTepFVy1yxXaio2ocJXcSR+v7z3KgwhH3QK459iNCTDWltfflvjMPymqID7sWF
	 S7d4LfcL2V8YPH6REysc7sy+Niha4EBCAdfIixz7d10ci0mcyjpAebXJTrifwb/hG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=tOR1Byo0;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE41606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 14:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=tOR1Byo0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798382413; x=1798641613;
	bh=NQhjSEyt8Y/2w/OT4svkCpXAdgmo76jxKd2poiphdjc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=tOR1Byo0Bl+VkgiO7ANU3N8l0ybKJc4jt1YMoSb73GbdTJ3QT4QhukRtfMkNQfIDH
	 K6UG0pJwNIgnFi7Z043a3350tmKEFxBZVTYrvl1aMQIzIyXc1OLJND+jgY9SCVlDL8
	 wt3GasxRd5X68qmvMUTQXT26tcgGD3B6kBe7JjGitggDEoN057swq/GPKvfm4oTyIP
	 uRL3s8b67kbFBizgYdsMwKRSUAll/RvLNpn2IL7MlU04itGMSBQzJyjjX5HmsWe9XQ
	 G5o3hIo0FFJfrfOlFSZnXscRVuFvKaivVZxk8/4PFSqr2+da13GWla1+QT5eOv54Tu
	 O0fDvv0Z6KC6A==
Date: Sun, 27 Dec 2026 14:40:08 +0000
To: sashiko-reviews@lists.linux.dev
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, Jan Kara <jack@suse.cz>
Subject: Re: [PATCH 1/2] jbd2: drop an incomplete last transaction with async commit
Message-ID: <f-fM8keSeKx7rRbIfVxmnAfZ7Ph9-JQmoz9ugOLEdellmOFHDZcL5xkAUmX1wfCQ3wC5OWWdcKZZt8z26KhK-7dgeyjJJADCGiDjVD92bhQ=@raidlab.org>
In-Reply-To: <sashiko-outbox-288988@kernel.org>
References: <20261226132951.290114-1-mc@raidlab.org> <20261226132951.290114-2-mc@raidlab.org> <sashiko-outbox-288988@kernel.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 8c1334e53092003b01f5cae8c9bdcda22c7f2de1
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] jbd2: read or allocation failures in jbd2_trans_incomplete()
>   fail open
> - [Medium] jbd2: unbounded loop without header checks in
>   jbd2_trans_incomplete()
> - [Low] jbd2: jbd2_data_block_in_place() skips magic check on escaped
>   blocks
> - [Low] jbd2: missing inner loop break in jbd2_trans_incomplete() wastes
>   disk reads
> --

Sashiko is right on these, and its one comment on 2/2.

But its point about infinite loop is an issue that is pre-existing, and
I think that it should be taken care of elsewhere, not in this patch's
v2.

> > +again:
> > +=09while (!not_in_place && !jread(&bh, journal, next_log_block)) {
> > +=09=09cond_resched();
> > +=09=09next_log_block++;
> > +=09=09wrap(journal, next_log_block);
> > +
> > +=09=09header =3D (journal_header_t *)bh->b_data;
> > +=09=09if (header->h_blocktype =3D=3D cpu_to_be32(JBD2_DESCRIPTOR_BLOCK=
)) {
> > +=09=09=09nr =3D count_tags(journal, bh);
> > +=09=09} else if (header->h_blocktype =3D=3D cpu_to_be32(JBD2_REVOKE_BL=
OCK)) {
> > +=09=09=09nr =3D 0;
> > +=09=09} else {
> > +=09=09=09brelse(bh);
> > +=09=09=09break;
> > +=09=09}
>=20
> [Severity: Medium]
> Can this loop run forever on a crafted journal image?
>=20
> The loop has no stopping bound and checks only header->h_blocktype, not
> h_magic or h_sequence.
>=20
> With FAST_COMMIT (j_last < j_total_len), PASS_SCAN skips data blocks with
> a single wrap() after adding count_tags(), so a descriptor with more than
> j_last - j_first tags can land on a commit block in the fast-commit area.
> Wrapping per tag here then lands back on that descriptor and loops foreve=
r.
>=20
> Stopping the scan at head_block (or bounding the block count) and
> verifying h_magic and h_sequence would prevent walking past the
> transaction.

SCAN and REPLAY without this series would also hang in this case where
descriptor tags fill the whole log. The best way I see for handling this
is putting the check for this case in the first pass, which should take
care of all the other places where it could hang on such image.

Before I send a v2 that addresses Sashiko's points, do you have any
comments on v1 that I should also change in v2? Also, what about the
infinite loop? Is it worth fixing?

I will send v2 in ~2 weeks from now, in mid January.

Miroslav
