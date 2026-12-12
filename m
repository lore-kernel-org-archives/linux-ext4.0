Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081574;
	b=jTumxya+MjE283QhXFJRn2qOGFPY0FQP8fd2N0sqYK3+QcKIStchojupDjV1/CHZ4Cem
	 wr+Z9ip2SqBJNBYvXUKPmWj/vuYUOV5fYFGJkKzRLX5eqcSbo7XmQ7lr1LaMhLsgqdwFn
	 X565KiqMFz1zdAt4ZZP3JajHOzm9kgIdjNNEPFPwEy4mkMIUPC6S34lvhonXqIidg67OW
	 ZmUmC493k/Ik4JHUiBPmTpfHzI0kzI7j1tROZeJ4r/cQR15AtJc14SYAxkas/koceWS3I
	 8/o7lBa/SUWO3f5xd1nxSYh17ur8ObBev45FGklHNDVp5shfYkmZ9YfItzsUo3YN51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WWdsMxZnaPk3YthB+WWt/hhzJoJg7HKljg10vF85/x0=;
	b=cibrPGmmLE717JQpClQ/jFtWgVVPzK+e0T+wQ1MQ/4ez9kSusy7hTKtfsStl7UCpA/Rj
	 4s2cARnkJqQPzXE/hvEaDgBn0Io6yMxAg3RhybYZAdEEyLqE8LUhxFAEjMIM61nVXy/Cm
	 PaaWrm1ZOOWt0R/CuJsnGc3069GtTHUVsFkr5ZNm2fNJZ0VLvSyU0vlCuEM9ZZue5wzbn
	 WGD8uJRtIjtF8Zf6d7DoXiUVPDyg4TkcG+ZJ7yuB6bpotVCQDrFGB+h0MtQiIQilzJnBO
	 FyApAeOyCZbSkEvS2zPKGn+FZNdSZlt9mNdnDqL1LCzKzLnZQYQ3HgKKw/ZRIo2ZJAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atQZJoe9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399D7606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 13:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atQZJoe9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80111F00936;
	Sat, 12 Dec 2026 13:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797081573;
	bh=WWdsMxZnaPk3YthB+WWt/hhzJoJg7HKljg10vF85/x0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=atQZJoe9cgC5Wzeehmm2P2M5ylJUO7i7gF9b+ponM2dxvNYyUNWK3SBFGQz8RPHaS
	 QNGXUOSwEiWnCKPi5Bus/1mi4BXoRhhM5G301yXDS/3aWoswlnBSEiYbk/S+e1t3tK
	 eG2SwRf3SlenyoNoe9TpHaXSFqmcV3wObYjRi+gAumuhsFupMJkM4rCx6IDz2YNTvZ
	 V+DvDfz0xMXzubunfAJ3vOIfePWgXHY4KDCAQCvRsh6jtJBYzVErTuT8GjitAhRSH9
	 dtxtDChf98T5BK3ib39VBPXGz2Mdov16tBhVJ1hjYuTq+Er75Jg8OtRed6wPBM0ec7
	 Cf7uK/vCi3KpA==
Message-ID: <sashiko-outbox-265584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext2: don't trace the kiocb after direct I/O was queued
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zizhen Liu" <pointerliu@126.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261212130442.1494142-1-pointerliu@126.com>
References: <20261212130442.1494142-1-pointerliu@126.com>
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
Date: Sat, 12 Dec 2026 13:19:33 +0000

> ext2_dio_read_iter() and ext2_dio_write_iter() should not dereference iocb
> after iomap_dio_rw() has queued asynchronous direct I/O and returned
> -EIOCBQUEUED.
>=20
> Currently, ext2_dio_read_iter() and ext2_dio_write_iter() unconditionally
> call trace_ext2_dio_read_end(iocb, ...) and
> trace_ext2_dio_write_end(iocb, ...) even when ret =3D=3D -EIOCBQUEUED. On=
ce
> iomap_dio_rw() queues asynchronous I/O, the completion handler owns iocb
> and callers such as the LIO fileio backend may free the object embedding
> iocb inside ->ki_complete() before iomap_dio_rw() returns. When either end
> tracepoint is enabled, ext2_dio_class TP_fast_assign dereferences
> iocb->ki_filp, iocb->ki_pos, and iocb->ki_flags on freed slab memory,
> matching the bug class fixed in commit a63f17c4caca ("ext4: don't use
> the kiocb after a direct read was queued").
>=20
> Skip trace_ext2_dio_read_end() and trace_ext2_dio_write_end() when
> iomap_dio_rw() returns -EIOCBQUEUED.
>=20
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified in QEMU on mainline v7.4-rc=
6.
>=20
> Fixes: 6e335cd789be ("ext2: Add direct-io trace points")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212130442.1494=
142-1-pointerliu@126.com?part=3D1
