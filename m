Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663046;
	b=sDX6pkYKyaL1R20S4QfgRKlGnRc94zkTSmG63vBVFWFYEquiVyMoN7zw/3yRNCyuf4DA
	 UJyb4AfiDfqpGm1xbFlDFLOCSFwQsrQdgRu/BQHz/bA6+Fkhv3BGap9Iqcuq5wbKL3h5k
	 V+LT6KqCxsWzJx3CjMHaRpuu7UTwYVRs3Jce/95zr23SA1NJ842ReNUansym+uZXRThpu
	 dHANJa1BP64OTH3BEyorjc/gv+A+O1kHhYtd1yXeE8bnvfKvGX5uUXXDpCsClVSmSYZTI
	 DVCjlODsKbqA4pBh52AferD1IzQssl/md08b2y6ynLsISOefGinbMjlP/xrIyPxnf/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=slkIcNJPJA+Uf9ga12xApyN65idVWz0AeRD8W+ML+LQ=;
	b=YSY5t65A+KAzpfcJlwi0t5/zb/2qZOnf6m7IQVzwAudJCexwpdabmNAPrP3zX6B2Yv6c
	 f71dCXlLrLRSz2ovKeqnDio8iMBgsgsRGFyLLiJsAP91buXEdbL7f80u9KxhURVyZMoqy
	 yjIk+G6FHum5Ceu9bl+Jkzi5CzVYJXlW+0ETfMc/IvUGry43LAwOqcg7YED18Bw3MAG0B
	 w2Ff+19ZN8TsSH7Dg36q6wCdeNZT/CT2NjQBaClZsdmrtzMxg7DQ6DgOuJT/slJ0KmR9r
	 Hons4ExGx8oojNCEXox+CXXNy/xpHX70Bv7gxiceI+FcAYOZnDnhPBTq6qPP9mou3yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcHybvBX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A93606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 20:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcHybvBX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60AE1F000DA;
	Wed, 30 Dec 2026 20:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663045;
	bh=slkIcNJPJA+Uf9ga12xApyN65idVWz0AeRD8W+ML+LQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PcHybvBXlwQNd91/pWJw4BZLHMHAFTog+DLL+ZLp3m9qx4c43MkCZS905FbAfuEoo
	 UL40nvqrMKv0b5HyNv+CqkaQq3G0FHKV/UTjIuKFRErhMuFEJZFLacCVXpYU9CpZci
	 PEIw/GVc+YVQKiQdGqf7iDXDZSC+IxPMBwO9EHnw1h5dw8l5UjeWtj5Xrcc0PRz84r
	 9PEItsZkz8guI2RH3N+pxdd6yoaLy6gb6Z2fw6taV8GP5rdm/+wMf4X2v6fXm40bnc
	 26P4SO2r0OPyPUqUvAaZMNqwLdE6kIxW7AultVMlgclTnaaoijC2mA88VBhJY7gge7
	 f3kG2wqCwMtsA==
Message-ID: <sashiko-outbox-293297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ext4: skip s_writepages_rwsem when mapping has no
 dirty pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dom Huh" <domhuh@google.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261230202907.2066132-2-domhuh@google.com>
References: <20261230202907.2066132-1-domhuh@google.com>
 <20261230202907.2066132-2-domhuh@google.com>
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
Date: Wed, 30 Dec 2026 20:37:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: Fixes trailer cites 29bc9cea0e13 instead of the
  introducing commit
--

commit 02901115df4564992ff517e4cdc2c606e11077b5
Author: Dom Huh <domhuh@google.com>

> ext4: skip s_writepages_rwsem when mapping has no dirty pages
>
> ext4_writepages() acquires the per-filesystem s_writepages_rwsem for read
> before calling ext4_do_writepages(), which then returns early when
> !mapping->nrpages || !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY).
>
> When concurrent tasks toggle FS_EXTENT_FL via FS_IOC_SETFLAGS (or
> EXT4_IOC_MIGRATE), ext4_ind_migrate() and ext4_ext_migrate() take
> s_writepages_rwsem for write. Because writeback_sb_inodes() processes one
> inode at a time, a sync() flusher with many metadata-only dirty inodes
> repeatedly queues behind waiting writers and can stall for minutes.
>
> Check for a non-empty mapping with PAGECACHE_TAG_DIRTY before taking
> s_writepages_rwsem so metadata-only dirty inodes bypass the lock. This
> also avoids the per-inode synchronization overhead added in the following
> patch for no-op writepages calls. Keep the existing check inside
> ext4_do_writepages() for the journalled_more_data retry and
> ext4_normal_submit_inode_data_buffers().
>
> Note that ext4_writepages() tracepoints are no longer emitted for
> mappings with no dirty pages. On a 6.18.67 QEMU/KVM reproducer (8 vCPU,
> throttled ext4, 64 FS_EXTENT_FL flippers, 16 fdatasync writers), this
> alone drops sync() on 200k empty dirty inodes from >90s to 0.99s, while
> inodes with dirty pages still starve until extent migration is moved off
> s_writepages_rwsem in the next patch.
>
> Fixes: 29bc9cea0e13 ("ext4: move percpu_rwsem protection into ext4_writep=
ages()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dom Huh <domhuh@google.com>

[Severity: Low]
Does the Fixes tag cite the right commit?  Commit 29bc9cea0e13 ("ext4:
move percpu_rwsem protection into ext4_writepages()") only moved
s_writepages_rwsem out of ext4_do_writepages(), which already acquired it
before checking for dirty pages.

With Cc: stable@vger.kernel.org, citing that commit can cause stable
tooling to skip affected older branches.

Should this instead cite c8585c6fcaf2 ("ext4: fix races between changing
inode journal mode and ext4_writepages"), or cb85f4d23f79 ("ext4: fix race
between writepages and enabling EXT4_EXTENTS_FL")?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230202907.2066=
132-1-domhuh@google.com?part=3D1
