Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056549;
	b=HD3f1fgrydVwVAWW8uJeOHtNvy+x5Yp88HhS+zdV6tLo6GwC0ybFLHpRlvfs4iF8YUmh
	 5ZncUd5IRZeVovB2VKGnNLaE5VBn2YiCMKXOakrWnM3a3HGK+6of5HGIYTOy9tmIiw6IA
	 YXhVqcCU/eVu6t/OMT9c/S/DhTV6dFGBdrT2R49sqvst3otjcyJu3yW5z1e7PLjuy1hM1
	 hbeQ+ThhVTodzoXFrcMvDVgchxtUSV76DKt/eebFGAl0Cgr64YjDrq0ntiCh59+YLetVk
	 2wVDat2kL+X5Gjn71RgWk5OOZ0n21Uc3AUAW3LRiJEFFB/rRq/25OtR4nBFLxJNFvzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056549;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mSXthTQLYl5DQJbL6m7BjQDEHw4QpDaTv5Yj/MfJ898=;
	b=WK9Jwdhe67o5QQ7920cyoMKBko+hgiuUF6B+RvD1Gf3sL1aRzhZm+/mtqC2uh2V2qpw2
	 FY9cNmPnGcGdWU9nv7nyyJ1y8X/I35gUMDZE+CHNgAambLmTMIvYu3XgYP5RaW9vr486R
	 kSKj000KjsCa4IG3OIJ8jCk1nFQNo+nKBqEQlbrw7EE90tnSnHiDbCn6xPjEoGpDI6rZz
	 q0pqyUY6Y/vXX2pUlSGOqYmEw5ZFDLxIxvEwszspaFRCETpkzNZY8G7lQ4liTBVkJvTCX
	 KuvrM3Qb8okFsQDgKkKljuiEP0dkk2Y9iiwWQX7GFegrYkWXcfTarylMARl0NLNW2/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSp8Qxqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7AD606A31A;
	Wed, 23 Dec 2026 20:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSp8Qxqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0083B1F000D9;
	Wed, 23 Dec 2026 20:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056548;
	bh=mSXthTQLYl5DQJbL6m7BjQDEHw4QpDaTv5Yj/MfJ898=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mSp8Qxqk/x40yjqMGlYRtH4ijWWLbLE9eFWCBbOS+gXAqiZkwsdpE0r4Ne2NL2IWt
	 IcF+/FqHExfpylI/K+rKPdvciG++NZ8c+NloM2OlVBO3nU+Cerx0E2PFx/HWxq4T/L
	 3mLWThFxYVehsYULS8kscrh9hriHx81siGYL6luFEHtcECmnYgST0g23c5RAayh1ad
	 Zhy//rpAFjm54O1sREXSlvMZ5+VPRDFVMpV0SiE2aHVzJUvpC6Ps2+hNIPgNpHj06y
	 zANOq6xlMreuiFt08DY/LaaTzJEvQGzwIjh91/Ma5HeluwGterrOMoU45icMeSTgad
	 I8In2/aKNQzgw==
Date: Wed, 23 Dec 2026 12:09:06 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev, jack@suse.cz, tytso@mit.edu,
	adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com,
	viro@zeniv.linux.org.uk, brauner@kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] fs: verify holes in block_read_full_folio
Message-ID: <20261223200906.GD6642@quark>
References: <20261223070317.727984-1-shawnq1@163.com>
 <20261223070326.728018-1-shawnq1@163.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223070326.728018-1-shawnq1@163.com>

On Wed, Dec 23, 2026 at 07:03:26AM +0000, Shawn Shao wrote:
> block_read_full_folio() zeroes unmapped buffers and marks them uptodate
> without checking their contents against an fs-verity Merkle tree. A later
> read can therefore return a hole whose zeroes do not match the authenticated
> file data.
> 
> For an fs-verity inode whose folio begins before EOF, obtain the verity info
> and verify each in-file hole buffer after zeroing it. Leave holes beyond EOF
> unverified, and preserve the existing error handling for failed block maps.
> 
> Fixes: 4fa512ce7051 ("fs/buffer.c: support fsverity in block_read_full_folio()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Reviewed-by: Eric Biggers <ebiggers@kernel.org>

- Eric
