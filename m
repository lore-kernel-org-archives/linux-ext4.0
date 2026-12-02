Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233754;
	b=Uqq4I4W/JwMdOt6GXhpQiVbprFDdIA4Lf7LCK2fkebyR4ZqbCnpL+kFz1MmIwOOVSAWp
	 nBsng7ueqCKnFEGjk/vWDWJYV885O3vAHtiZ/XK20mNIRdEoNEoLmZtNBtnut38ByiByZ
	 fUKtcJzGUKzI+z9avCf1s9L2OVGjIkL6sA1VhKtPyzi0Ca9X9HUdAyxz5Z82TzS3vg/OH
	 lGb3SHKi/fE8y7TE4imx8QufZ94Zh0IRvZiZocn4q/kbeaVlhg8yVLJst6TjWEq6ZRNAi
	 zyCneo4NoD9Nz3DiZZUxMBW1rz1epcQg/5GeOQ3iiNKwQsNheaJPGiAxJcFUqktFW6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hnfFYUJhbQa0sKU1zGjS43++tRfBMOyJsRo9Q6Rxy50=;
	b=MPOz62eSe1L7QmuFsuqdUDsvSj/VtAe/aPc1IP+uOh1NDhCezoa7cspZvX2BhqJuKl9F
	 kyHYHWNDC1cZSti62r5jKjXSLBH6zRuzmS3w+a1u8WAWDSwiQs0KWldeQ5A1PqUcGXKKS
	 56CNX3lKXd6yMs+2r0l8y0clbMkNjrXdcwkvCpkx+AiPoyw8N6Z5OXOUbzlE3WlGuUyQ3
	 D8AeTxJ5FlDnErVqiWVSXJI7w9TGTl+9t8F+5eE24RjZOXeZ64frl7CiKR1AFfggoupbi
	 ogmbEDmKxVvBx5+GsxVLUpZ0ZWdFdlQoBPlbu3ukypZKjtBO5Sac5gRPFU2lUMi7pJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCsQO8v3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FED2606A322
	for <linux-ext4@vger.kernel.org>; Wed,  2 Dec 2026 17:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCsQO8v3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1371C1F00925;
	Wed,  2 Dec 2026 17:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233754;
	bh=hnfFYUJhbQa0sKU1zGjS43++tRfBMOyJsRo9Q6Rxy50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dCsQO8v3DaLVqTK63f9EtUY/5RlqrY6t0g5F3kq7s8SPxkYHVgUbQaYIDpPtGjwfw
	 lgVl115C4u6MhxrnASM/MYXlmbUS/ZAZkQFkYS/BlQ7rkmoOcKy7GwA85ZVLXfohD+
	 rYPG9vtYYUMRAON1CkzfGu0dHPLYPjQorEqFwg8n9IDUSbcvO+1UUfTESzrEF5UcXQ
	 lENYY8DzJqZygdeQHbM/E2wyVareALhcuJLfKY51SiOtB7a7HICQ0WnU4sS/2biWRe
	 YLdiLDVtRLcXaVBQNPV8N/xXbm0AZOgZqY7NHOrkUxTP0Ro3c66JBvkP68dEEWnXhz
	 3o1Grs3/XliBQ==
Message-ID: <sashiko-outbox-246391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 00/23] fs-verity support for XFS with post EOF
 merkle tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>
Cc: tytso@mit.edu
In-Reply-To: <20261202165653.767961-1-aalbersh@kernel.org>
References: <20261202165653.767961-1-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:49:13 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 23-patch series:

- Patches 1-4, 6-12, 16, and 18-20: no issues found.
- Patch 5 ("iomap: use fsverity_is_building() to check for fsver..."): 1
  potential issue (1 Low)
- Patch 13 ("xfs: handle fsverity I/O in write/read path"): 1 potential
  issue (1 Medium)
- Patch 14 ("xfs: use read ioend for fsverity data verification"): 1
  potential issue (1 High)
- Patch 15 ("xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten exte..."):
  1 potential issue (1 Medium)
- Patch 17 ("xfs: add fs-verity support"): 8 potential issues (1 High, 5
  Medium, 2 Low)
- Patch 21 ("xfs: check and repair the verity inode flag state"): 9
  potential issues (1 High, 6 Medium, 2 Low)
- Patch 22 ("xfs: introduce health state for corrupted fsverity m..."):
  3 potential issues (3 Medium)
- Patch 23 ("xfs: enable ro-compat fs-verity flag"): 2 potential issues
  (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 5, 13-15,
17, and 21-23.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202165653.7679=
61-1-aalbersh@kernel.org
