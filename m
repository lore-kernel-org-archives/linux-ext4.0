Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910406;
	b=ABrTRvbh9f0KjBJ3lnJbvfjCUd9Qhs8eDmfKgBi26M3bQcyfkh/Fw+b7vMHVXdbKTbl9
	 mh5X1BTRmD/bMSeIiDGpFd7Rz0YCu+hgW173hBH5bnG9tM7bKibd1AO/c8YaxmkJCyBnA
	 J7aqSSpRg1Uov+vCQ28WvMsm9FmE7SEhlLiL45b00FdTrNTqPrlOPlc5sjX/NNS1oHEXF
	 I5Dp3g8LzNNeb0FLNjqKOMgzrGsMnj0lxfSs1yuVI80ScncP+iSg0Z8RtNHjZPkPVY4iP
	 DwKV3GwSFF1gIz5aUM4+0IrzZACvmjSj5RbEOMUUeAns0Sb6+jY8XZQnXDpY8HunugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pJ0NtrlvlrYwVEKyNTRVYW7BD0qqhuECJ8p3UfYrGc8=;
	b=FaNLKiL3V5nxHuSqmKJVaHV5m1uYsikm2e3SwqpSO4dZeFOeqLzYrwb3vcs2h7el9/fj
	 rs8hPXcmPjZVGTZEwsTrWFHvF43VGJ+9caIQMC/HGf7lXJ1STx85JBOtTcbaVUhrxIJqe
	 VbX78sAGP8B3hCG6ASth9AvyZX8y0Nwa0pRWA1xRjAtY6h/oC1EuKmnleDqwsbsBbtU8h
	 DG/Tll5gYhrlTzbh2jZb0wqLvbdGG/2MDueh+N9n/JDkG+buV+kNnPFAlPKtcS29QLXG2
	 FOE1OaoRCvBY7qy9F9NclWNuMwpuyfEZDqlNtFn4Hm1aU6LTvap9G+XZbu/0kjcKFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcOQRSmV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34ACC606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcOQRSmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86DEA1F000D9;
	Tue, 22 Dec 2026 03:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910405;
	bh=pJ0NtrlvlrYwVEKyNTRVYW7BD0qqhuECJ8p3UfYrGc8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WcOQRSmV4lzxl+4kz/zUqoF4EI2iWfjbo1Pl6I72XmEMJgiFPEHIzp+QZt9tzr1HQ
	 zTyP35KJnsdsWCXkGo8yq/z+Mj8VZ1vBNh6OAwVIsuZwoe42MPkxJW/2YV1/GYkYAm
	 C4H5I63OIfKpzHKrREFYH0B3AKa57/TgRbBEElanVblXPoBiSHO+AphM6hCkVbYPDx
	 bhnoEs4bAb2VLSkO5ugFdF1qC2/E6Ok+s0MPT5aAZFFFHsfHzKvs0Y0KsDs0dawShQ
	 KHt9DBys2LuytMe8AAFBrHFO3tq0rqJpFH1DJQD+qexf9qCkR9nb8NPaPKNdafaMdU
	 QrkcdMY7I4OZg==
Message-ID: <sashiko-outbox-283701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: preserve cache_es unless reclaimed during shrink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222112741.1386496-1-maxing.lan@bytedance.com>
References: <20261222112741.1386496-1-maxing.lan@bytedance.com>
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
Date: Tue, 22 Dec 2026 03:33:25 +0000

> es_reclaim_extents() unconditionally clears ei->i_es_tree.cache_es at
> the end of each inode scan, even when nr_shrunk is 0 (for example, all
> scanned extents were still marked REFERENCED) or when the reclaimed
> extents did not include tree->cache_es.
>=20
> Because ext4_es_lookup_extent() does not update tree->cache_es on an
> rb-tree hit (unlike __es_insert_extent() and __es_find_extent_range()),
> clearing tree->cache_es when the cached extent survives forces
> subsequent ext4_es_lookup_extent() calls targeting that extent to walk
> the rb-tree instead of skipping the tree search via cache_es, until a
> later insert or range-find repopulates it.
>=20
> Clear tree->cache_es inside es_do_reclaim_extents() right before
> rb_erase() and ext4_es_free_extent(), and only when it matches the
> extent being freed.  Because es_do_reclaim_extents() is the sole shrink
> reclaim path under the ei->i_es_lock write lock held by __es_shrink(),
> this avoids unnecessary invalidation without allowing tree->cache_es to
> dangle.
>=20
> Add a KUnit test verifying that cache_es is preserved when the cached
> extent is scanned while REFERENCED (nr_shrunk =3D=3D 0) and when an
> unrelated extent is reclaimed, and is cleared when the cached extent
> itself is reclaimed on wrap-around while another shrinkable extent
> remains in the tree.
>=20
> Signed-off-by: Xing Ma <maxing.lan@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222112741.1386=
496-1-maxing.lan@bytedance.com?part=3D1
