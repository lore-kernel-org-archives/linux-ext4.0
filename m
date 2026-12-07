Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639252;
	b=qwMx4NIT0S81mV3YLoXf3HlPmtv9blki+Tu385g2adLl7G8jN1nxD+icRJ9aVqu4Zp8e
	 xah+ntrRB3zYdGQBAq9J0KTWnjaS5iLwMQEjw/hUmNLM8DN8vaCCNn0YY48hXFIlwsHCv
	 2kvI8IgcVsqHEBbCiJtBENxRhcttpy0BneyAcnkBOsSFqqs6wnSJJh6z5t9K+Y//ChcTn
	 0rkazq197JsotdNp/88kSGZHJmWNO+ZsOvq1KmsNG5GuCTLYkS72woFcdFepe9WN0zYGB
	 1A6tbqZR7wD3FO50+FptwpzRP/3UexBm0G2pH7zOYPkXCOvK7mHaE3/QKSj0V5LgI4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Yr7v57MU8gB4mYsvqNZC/apZtFHywcsDjPmKo6zFkIU=;
	b=nvWMj6lskoVTtOebbYfm7TJcW1AShUOPoljg4GABWIePN/8X2n5ijjyZX1K3vJDOQWE4
	 0S0tr3CL9qikq0mQya5VaQy2K0Y3VnBFktfEWzVR/41Pw5RRyZ1shpkPI4pbbrIiH9Oyd
	 oxqmPdr9TMH7DfYoP2CGkrQ4wEiULgwLhB5G7NDSFP/XQBqyUOKm0op4hMMW/KOgvbkxk
	 Y1adi2rWw9ebDSyDlkK2iA3OXsT9K6jre8eGmE4cLUrEWHLsj+/I31gInftOH5KRYlX8/
	 r6m3173lXwv+uQ4C/RGY+Ae6JNFUViy9nT/ru0+1/cZscQhtVDt+eotB8BUOTcZyLxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSTECpSq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47573606A31D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 10:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSTECpSq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07D0D1F00936;
	Mon,  7 Dec 2026 10:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639252;
	bh=Yr7v57MU8gB4mYsvqNZC/apZtFHywcsDjPmKo6zFkIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YSTECpSqqqixEa3SjBBmsld7NqO9JVjCNHqDxpFFPsdAj5GWTnxFiPbQStjlPhNRL
	 uapnn3qJxYFh9dwssE9uA2SUk9o0KlWFpLEtrhl/KKuVwiu3mng6BMOn4ZdxGQtLpO
	 OeAMl2jZWEbKlg7uQBmLH5q4Dqw8BbJnoDG//hhmfZPP40b4E0BD6Vsad31W+1Yocv
	 kurboGe6mm966yKfFEOpAgZA5QycIkcP3tp/0nb4iSp6Eyd66BqfQCyP1UmZef9JGK
	 /dA0NonOvxAA79tL51zy2E0QsteX0dDxB4qYpKJiaGg8hb1l48NBnvbVKn0MIyw/dM
	 nv/AaKvRKtbyw==
Message-ID: <sashiko-outbox-253802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix fdatasync(2) after in-place overwrite of
 inline data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingxing Guo" <lingxing.guo@linux.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261207100902.702076-1-lingxing.guo@linux.dev>
References: <20261207100902.702076-1-lingxing.guo@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:27:31 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> For a file with inline data, a buffered write stores the new contents
> in the inode's raw buffer, which is journaled metadata;
> ext4_write_inline_data_end() clears the folio dirty flag and relies on
> mark_inode_dirty() to get the new contents into the running
> transaction.
>=20
> However, when the write only overwrites existing bytes and does not
> change i_size, ext4_do_update_inode() computes need_datasync =3D 0 and
> only advances i_sync_tid, leaving i_datasync_tid pointing at an older
> transaction that has already been committed.  fdatasync(2) then picks
> that stale tid as its commit target, jbd2_complete_transaction()
> considers the tid already committed and returns success immediately,
> while the transaction carrying the new inline data is still running.
> A crash in that window can revert the file to its old contents even
> though fdatasync(2) reported success.
> [ ... ]
> after applying this fix.
>=20
> Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207100902.7020=
76-1-lingxing.guo@linux.dev?part=3D1
