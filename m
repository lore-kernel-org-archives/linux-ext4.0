Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275898;
	b=CaDPXoCGDLPYQDzkJkJ25QKawsPI8rNcdC+SeQCJUabHLcbV6xX1+GF0Z1TEy8NeMFA6
	 MFDdW4E67KtzNcMDVwsDtD93WFvHzcSwy+mmYZwriJdtaagkn6vKCYV5n85CIWvpPZZoq
	 1BJ531UEGC8oZ5/XXnLOsUJvto8yzyzg4X1iICGTcS/B9+SC8/ss/T1izw5f+cDfsI655
	 ip9bGvhi6XFHfzPdNeK7drYtyTyuh3SnXtR2vwcTapCgCNsiNG8g76K84NQwsH96HQV+k
	 iI/WZimKWLIP0vaAOHdJVfOqvfG261OyW47/7GpovbMgxxdTpPc8sWJF4ZglfMkC5NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275898;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lYaTXQ+sFFPezNsrptpvUOfIMqeBE5yXoSICODaaJZE=;
	b=DCClv4EdFrDKdpei9NgMHLEpjsE7g+qn8zw/xWfW3Cv9s/I2mWHHTTF6mA0Gce5DwmeW
	 a++QUvNipbA2Mr4uxi7WaLTEoYEqGEBKV1UnF/To/VwT5SdbdgEcYcHPC1Kx1ysGw4n9C
	 uJSiAAJ4EUff7DHqwqY5OXyRxQvkBofoo/IeucxfjNh/GTEdB8qWfe4z6dYqbDqXXSSgc
	 p3NWJL9dDD/j7KJAWnLYwPGz5E9c+mr4dHBSf/sV4ct9lHgHf/p9ozluKVTKTMw/4c3Vm
	 umgNgRS9VG25gahUld8wYauT4qbIGB4zyMkum35Y/NmSkvTnqcSyidaQDGPcxbsP6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjGC801O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B10606A322
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 05:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjGC801O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E57181F000C1;
	Thu,  3 Dec 2026 05:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275898;
	bh=lYaTXQ+sFFPezNsrptpvUOfIMqeBE5yXoSICODaaJZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LjGC801OTZH2HY7Q6VllVUR8nN14IhEP2W6mp3SiOX5DKWokmiZr/oIaEGCV7VM/W
	 p/E/e64lQiYsU+pKWExzId6IVpETpf2xAkR1MEyRWUzmHEW6jhgz3Vm2zU07IrusIY
	 zky27hOaNLsXsBuw6Wosi11+6ZMauvzPL3QB6ApuO89XnOs81h51Ag2BfIw9yS4omp
	 R/H9/bUy5IOpldck2oEoQLZGgArfXAy42gDaeC59ipw3Cqq43eJPojYCRcG0djL2su
	 4rjvAurbkP/B8AtzYQKzFqU6JyZOhtZQ+ysMMWkbrZ//JMcvoJRlSMzurGmvtf+rFs
	 I25F2uSqNrL6w==
Message-ID: <sashiko-outbox-247200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: apply RLIMIT_FSIZE to FALLOC_FL_INSERT_RANGE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ding Feng" <dingf3ng@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261203052448.53714-1-dingf3ng@gmail.com>
References: <20261203052448.53714-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 05:31:36 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> ext4_insert_range() grows i_size by len but checks the new size only
> against s_maxbytes, so an insert can take a file past the caller's
> RLIMIT_FSIZE. On the same file, ftruncate() and an extending fallocate()
> fail with EFBIG and SIGXFSZ, and XFS refuses the insert.
>=20
> With a 4096-byte file and RLIMIT_FSIZE 4096, on v7.4-rc5 (x86_64, QEMU):
>=20
>   ext4  FALLOC_FL_INSERT_RANGE(0, 4096)  ->  0, size 8192
>   xfs   FALLOC_FL_INSERT_RANGE(0, 4096)  ->  EFBIG, size 4096
>=20
> The same gap in the SMB client was fixed as CVE-2026-98127 ("smb/client:
> validate new EOF for insert range").
>=20
> Check the new size with inode_newsize_ok(), which sends SIGXFSZ and
> returns -EFBIG when it exceeds RLIMIT_FSIZE.
>=20
> Fixes: 331573febb6a ("ext4: Add support FALLOC_FL_INSERT_RANGE for falloc=
ate")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203052448.5371=
4-1-dingf3ng@gmail.com?part=3D1
