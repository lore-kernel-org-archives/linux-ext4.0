Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910941;
	b=5g8fSWkp3WVfjLlMDhNn0KtIXH4T/YemDZSdqxAQn/xyPfGlnkb99l/3MCRVC6AKxazt
	 QrL8+0EM8gLJHTnWTtRKEw4kdn63wwxuNnOFUyZDTbxwktUeg8AirvnrL7lN6d1m8wVS4
	 QF0oTHx56NjJESPEX3aweredu3MrssnuW27LM2V+In/lEBLp2W4e6SD10qtQVMkK3Rt++
	 jT6xqyuotQ+RmDOUsP9By17QTkB2KZMcmnHOVqftquXU0wbRVGLt5gKPxfJU4SqrWGqC4
	 Tk1En4IQQFUEBiiuLukk0TXMS2Eh2v4eoZjQ+AcL5t/2Cw5LPv5+jRJVrq9u62jJZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cFZRIFjmVIAfE7+w0sbqGpUKBOcEAc9SCZ5R2GpTHCk=;
	b=HrfXkycjNWaLUIciV59v8DcRatLGeM6mG423yFt1R8q0eyuQERjMa2wKkLe30lyCBNRt
	 oUW8L/aYEk/r3kuu8wu7A4t+uLW5r0jGI45IcZ/IEEGxJeo73hhqorKn0q/uqrWlGlRTz
	 d/RMt6QfFD0U+t1S+MC8GkSNxWl63quIcnfCtj9pzr7+7S0R4cH21ARbbmekKWgvdoIp4
	 B+n1oadUvKVulXUVKUKkV/XirFW9MiLiMT6EwJrIXbFgy+tMJWlhMdZkJwU461KgeWoXl
	 bXlsq1+z9sh3VieI1ZEn4Dw+C01bhzqGm099xWiNe+5dJ7kgLpvo8fLJh/ZyhG62Eeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVZiqe+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7767606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVZiqe+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CC21F000DB;
	Tue, 22 Dec 2026 03:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910941;
	bh=cFZRIFjmVIAfE7+w0sbqGpUKBOcEAc9SCZ5R2GpTHCk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lVZiqe+E7zwtqAgBUG06bEAQM0MrTNTu0VQQA78f39CvtlknXz5XXIybFg1RWS221
	 93PcYvjWDRck9zMD1MQS2NjPbmXBxfFLB0ncCmioroqirYMpdZxADlhFRRT7Jd/Mlt
	 vQeGAfbtEy0K5kkC5HOiyNjwIzF6h/+VXRDVKbrgxaZ0Okh53gz/armxadZ2f4kKEJ
	 diTPt/umjZLfFZ0KDgN/uLf9JqBBH2ilwN7CcI3uqiAKm+0K/UgF96FHBrZjj6EiMG
	 dF4JwfRG0JiN9GWonF+XxbDOu8WCfyOnqwhRStsksv5m5e2oFlscEjmDzQVWXXad4d
	 1G/lJCdYR6rmA==
Message-ID: <sashiko-outbox-283710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: respect vfs_cache_pressure in extent status
 shrinker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222113045.1416075-1-maxing.lan@bytedance.com>
References: <20261222113045.1416075-1-maxing.lan@bytedance.com>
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
Date: Tue, 22 Dec 2026 03:42:20 +0000

> super_cache_count() and other filesystem metadata shrinkers
> (dqcache_shrink_count(), gfs2_qd_shrink_count(),
> nfs_access_cache_count(), and nfs4_xattr_*_count()) scale their reported
> freeable counts via vfs_pressure_ratio() so vm.vfs_cache_pressure and
> vm.vfs_cache_pressure_denom govern metadata reclaim relative to page
> cache reclaim.
>=20
> ext4_es_count() currently returns the raw reclaimable count directly and
> ignores vm.vfs_cache_pressure. When an administrator lowers
> vm.vfs_cache_pressure to retain filesystem metadata across buffered-read
> churn, super_cache_count() retains ext4 inodes while ext4_es_shrinker
> keeps evicting their extent status mappings at the default rate. For
> fragmented files with external extent-tree blocks (depth >=3D 1),
> subsequent lookups miss in the extent status tree and must re-walk the
> extent tree (issuing synchronous 4 KiB leaf reads when the underlying
> [ ... ]
>   - Patched p=3D0: 0 ES reclaimed under anon pressure or drop_caches=3D2
>     (38.1 MiB pinned).
> - KUnit ext4_extents_status_test: 33/33 passed.
>=20
> Signed-off-by: Xing Ma <maxing.lan@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222113045.1416=
075-1-maxing.lan@bytedance.com?part=3D1
