Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062198;
	b=x69f//AZp7DbdYB19UY6QEmrkV+Q7VjvrBRTyOzD/m6DHli/Mal5xCWsiD3situt8pqC
	 Kd7o40M+L6cM5BA+kMC4JSWlhIT/Q/cqWJGVFl9Zegm5qN8PzScRn+40llq7ewN/4zL3F
	 tvRd0mmPI5sIbDmIgqxc2cQ36igYOm5+TJCJcSCsKAV3iiReH4OFiW808lShZTb0d57rI
	 /ryZonh2stMvm7saFB3JUSvTqi7Xs1p2pv6dL6mM8nCh5Ejp94DVJLrDxdfUMzNAlClST
	 yIv2v05Knga3wy8GXBVD/tdwF6aE+oAp+WhRgjFBBeq/95KoPO0YbsOn2eutnWvTr3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VrR7y6+14lRLWlA8VO6wAB1ITvRrHLEELnns5Sri8HU=;
	b=JMv1gZEmhtpmSs/XHlhM1juBq7s4YpzY8TEBKpPVqVcQq+Wbup9e8oGK+uXpVWiz75WQ
	 jZvEiqLRfmHmLlrQxTn+1AuPhTGs9E7G8X/Eug4J7e3Vp6+a+hzEXO6ZKiWV4iPjAqOS2
	 hEqpco+YpzqzWMfugvt2EbcyKDh9zWRLs1a6Tx5kmU83mdgbClAKtS3WOfj55s9GzS+Jx
	 3C513Rbr7l15mvbVRfh7dApAvpn05yjeB92QaC56AvIwsf48Vt7AW75CilALXRVPws/4C
	 YQYACIdGRf9FvXqsKE3KWF02+FFRSyD8QloYVnme7s1dwlqPE7VhRaHTx1JyT3rU67A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GZzFB/xt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16036606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 07:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZzFB/xt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C32551F01562;
	Sat, 12 Dec 2026 07:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797062197;
	bh=VrR7y6+14lRLWlA8VO6wAB1ITvRrHLEELnns5Sri8HU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GZzFB/xt7tlH1L/hrtWoZ4PZGnfqJk1kRU6dOMgUvtpdxehy5LOEwL/976jTEbOIX
	 TpDaZNjHkfKZA2S6tfTF7tQHgg1K8wQGNmifT+g7tWMXqddT+//61vg0UqHEbT58Wb
	 ndatM4HYiiGT7JXWjooAvzzBn1O5gRaiwpeaByCNBtPezJdM6Ew7K8N5xx/6UtIKxK
	 s75bu9LN/EtjLKmhcmeqvcPQ30yjvsR0yZH06dXLFoTm7+qUbHKLf/zOlH+0k+XbBW
	 oekVY6bZeIQfe8HYZnerD2ycosJ1v1DLIe6LzkCC65YO6M/C5Po3z+gxlaWWFpMOkV
	 PlvGKZ9z/BnmQ==
Message-ID: <sashiko-outbox-265185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] generic: punch a hole past EOF over preallocated
 blocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ding Feng" <dingf3ng@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261212075112.90119-1-dingf3ng@gmail.com>
References: <20261212075112.90119-1-dingf3ng@gmail.com>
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
Date: Sat, 12 Dec 2026 07:56:37 +0000

> Blocks that fallocate(FALLOC_FL_KEEP_SIZE) allocates past EOF should be
> freed by a later FALLOC_FL_PUNCH_HOLE over them; fallocate(2) says whole
> blocks in the range are removed. XFS and tmpfs do so. ext4 returns
> early for a hole that starts at or past i_size and leaves them allocated.
>=20
> Write one block, preallocate 16 blocks with KEEP_SIZE, punch the 15
> blocks past EOF, and check with fiemap that no extent is left there, and
> that the size and the data below EOF are unchanged.
>=20
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212075112.9011=
9-1-dingf3ng@gmail.com?part=3D1
