Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757549;
	b=i92xL0MWIqWXYHwRGwTxvZ1hAWhYGTBqMv7qX4Svd/YQSoGI2DAbdsiDU5evyOglPlfv
	 72zONtqTc37MnaLNXFTRaUe4VunfbpCyByr0yTnF+rrNZZ5GNIqroYCAK3WUSNAugYTI0
	 yRnzAkOqjQweraH1qR3jKJSZ50tS0aZeBYVWIdT7vZ6LdoFpg6p0iD/4YfkR0njhpCOJK
	 ZJrgo5gMKqECmaNf+VLjtQYS8b0yZ/4gHT84Ae4TRFeM5xi8EzjDT93W+Im46AOAQLlUG
	 5iTwE4CqWFbovdphINBPdgwyxzo3fNYF5AcSzGAyyVkGRdGbi6qYrCS65r1DkLPRWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rrKuZCKcoiqWIt135bUvtA63nbh+7cdSoB/AX+he19k=;
	b=O1KoWTkj8RXz+kI6vnyBuAGy5RQBg2ZPxbhfxeTLL9bpRZu0MLQHqaNcxW1ST9KNEGHb
	 dD+kUV4ZHH6mwXQqHYEFug9LUob/JnKgzv1NyBzmY+dIfap/t8q+NfzVJQwRut1SqyRaw
	 1SPrFxoo6Z3bTj/xNxMeJmLbzHiRGQPTe5X+XQI1Fnqez2GKUINnn3N/RaerfuIDbM5wy
	 PPwlyM9RSa1ZD+1+0bdBQ2DmfJe2nWG9FfNU/WIDd9sz2Tsa6U3Zw7D91frFQuZ9ADaFG
	 tWhkRRtoLzihbTwgHZdW8uTbzQin8Oo3UkkN4S/gJgu80lV/iFTzkdr4lC1ISfqMWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GarXGgQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A3D606A325
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GarXGgQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279151F000DA;
	Sun, 20 Dec 2026 09:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757549;
	bh=rrKuZCKcoiqWIt135bUvtA63nbh+7cdSoB/AX+he19k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GarXGgQCyGfV/fzXcCtf4MpEISVZvZU6thfKaV6faJMWyXJSBO0qR1p84WR2JEC0R
	 0TyMrDVo1V5q9EFBuj0jdQo7U0dGQC8AlWuRr2SJvChi1rv4BfHYvkPPP/y76+qdkV
	 q44BiUx2CIz8OEPuxBBZ9b8RJ9E+R4YuZrj5PVyM3P74O+InSfhJwptM9QlvEPju8R
	 vhjPQ++wQ4E1kmmPe1wBT4cDNyTK8Z0yWs7bGcBlVe+Mzi91iskrg8N7K5k+QesuxJ
	 ABtL2l76Rw9Sg6KH0BTW2TkJmUJToyQ72ogNjLRCOHANT90zu4KEy96m4JyW8dEaZV
	 7KdiwywdLjYgg==
Message-ID: <sashiko-outbox-280196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/14] ext4: add tracepoints for extent split and
 convert
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-12-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-12-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:05:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ext4: ext4_es_cache_extent_conflict records raw sentinel pblk
  values
- [Low] ext4: inaccurate trace_ext4_extent_split() emission in
  ext4_split_extent()
--

commit a18509590f3ab80c6b67389148a0a644095ca36f
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: add tracepoints for extent split and convert

This commit adds tracepoints to track extent splitting, conversion,
zeroout fallback, and extent status cache conflicts.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index d0c5f5463bcf9..b7bdbc9385b52 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c

[ ... ]

> @@ -3538,6 +3549,9 @@ static struct ext4_ext_path *ext4_split_extent(hand=
le_t *handle,
>  			goto try_zeroout;
>  	}
> =20
> +	trace_ext4_extent_split(inode, map, ee_block, ee_len, flags,
> +				unwritten);
> +
>  	goto success;
> =20
>  try_zeroout:

[Severity: Low]
Can trace_ext4_extent_split() fire when no split actually happened, and be
skipped when a partial split did?

Callers of ext4_split_convert_extents() pass an unclamped map->m_len when
converting across multiple extents.  When map->m_lblk =3D=3D ee_block and
map->m_len > ee_len, the fast path misses and ext4_split_extent_at() exits
early on split =3D=3D ee_block, yet trace_ext4_extent_split() still fires.

Conversely, when map lies strictly inside the extent and the first
ext4_split_extent_at() succeeds while the second fails, jumping to
try_zeroout skips trace_ext4_extent_split() even though the extent was
already split on disk.

[ ... ]

> diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
> index fb18fdcb30034..20f1bf7b5ae28 100644
> --- a/include/trace/events/ext4.h
> +++ b/include/trace/events/ext4.h
> @@ -2273,6 +2273,50 @@ DEFINE_EVENT(ext4__es_extent, ext4_es_cache_extent,
>  	TP_ARGS(inode, es)
>  );
> =20
> +TRACE_EVENT(ext4_es_cache_extent_conflict,
> +	TP_PROTO(struct inode *inode, ext4_lblk_t lblk, ext4_lblk_t len,
> +		 ext4_fsblk_t pblk, unsigned int status,
> +		 struct extent_status *conflict_es),

[ ... ]

> +	TP_fast_assign(
> +		__entry->dev		=3D inode->i_sb->s_dev;
> +		__entry->ino		=3D inode->i_ino;
> +		__entry->lblk		=3D lblk;
> +		__entry->len		=3D len;
> +		__entry->pblk		=3D pblk;
> +		__entry->status		=3D status;
> +		__entry->conflict_lblk	=3D conflict_es->es_lblk;
> +		__entry->conflict_len	=3D conflict_es->es_len;
> +		__entry->conflict_pblk	=3D ext4_es_pblock(conflict_es);
> +		__entry->conflict_status =3D ext4_es_status(conflict_es);
> +	),

[Severity: Low]
Should ext4_es_cache_extent_conflict use ext4_es_show_pblock() instead of
recording raw pblk and ext4_es_pblock(conflict_es)?

Callers such as ext4_cache_extents() pass ~0 as pblk for holes, and cached
hole or delayed entries in conflict_es have ext4_es_pblock() equal to
~ES_MASK, emitting raw sentinel values instead of 0.  All other ext4_es_*
tracepoints normalize unmapped extents with ext4_es_show_pblock().

Since ext4_es_cache_extent() already populates newes with
ext4_es_store_pblock_status(), passing &newes and &chkes and using
ext4_es_show_pblock() on both would keep the trace output consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D12
