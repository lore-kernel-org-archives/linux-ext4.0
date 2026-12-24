Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152779;
	b=u/FtsbhKusomsaFk6qYtbwMPCy+Jscf01axz2GfQQHu56J6xEYybeepvuRypr2BuVrno
	 nuXkBV3DMyY6W/k/evtY9owddmNkF+JBxIGJSGlIpKOGH7iE9F3kk1elaGyb5gI+7CFCL
	 j2XfxWx7fPScuMlA51Ed70ymcYCefwKfELA5zZyPbHl5Y6tOdL+p/2mQ9WUvUMnt7OPpR
	 1QYiw35Ax6Z3fDVGTnTx2fzKqq+bb6eDVR9fsmXKI7zneZ5+kb2T3FDSqgaLk6y6n64F4
	 szPnEaO9FzQMePd7CpmgAVQdEwdZhQN2ymG5dDweqG/eazatWsoOYQohpt2rafENG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4iIheudlu13N2nQiY+5SqUe4Gp/0NKAuhwLefvccA7A=;
	b=ZqstI4Uq9EMyNrEee7cq3QfdWilddODLMSjIrxwol+GsCQSZuTu7PRm+fwpZAXd+W7wa
	 IZyeWZUPA3B5q8sS+0whANYySrsZIab439d8LPM/RC9k5XjRwrqh59l89v7NaW4sJMwqC
	 bF28U4i1onH8LOvcZKS4Ly+zMnM2aIT1tlBCAiw7ePafxFdh58qGS0csYFJz8HgHnA8ac
	 2PotjtSPkTRa7nbKrHommYllVlWJbbuGFTOgpFHLQp50VNyQQcSiRQXWXv//3aWcJ0Oz4
	 VudHxRNrbrQwWXd5oGnNoKcsyySbuKQrqSx5eiYNHt0PqfoZKSNkCzyFC3c8sKTL6Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mscwUZei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2500D606A324
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 22:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mscwUZei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C361F000D9;
	Thu, 24 Dec 2026 22:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152779;
	bh=4iIheudlu13N2nQiY+5SqUe4Gp/0NKAuhwLefvccA7A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mscwUZeiTwvmZzLoXW1rr3FH6zzf0uVPQg4sS4ytrLqn/UybAVVppOglW27pLCpy7
	 /1XH00pd3zPwge87xASRjr/gBZAj/OZEOcJaWdUwdShIgT/jCvByLg5mtc82n23qbQ
	 P/aVyWosoY1mzpvWQBiapkESR1Dxkh53OT4q3GzBKzkwAU+eX+d7HfITyk4PYX0GW9
	 A6EbX0SHc7xqW72oMT/V9TjUhSKw2K3CB0da1CDAhUuVuJv53c8215DPHP99dxg1pD
	 /8ibyK5ZR/l0IIp6LQVGv4fvoP4u8Vmk/Qn3E+NwK95bQrbHWmblfVn0lSukHOp4HX
	 3TJ/hs2WSH9+g==
Message-ID: <sashiko-outbox-287738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/10] fs: fix 32-bit truncation of directory page
 offsets and count
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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
Date: Thu, 24 Dec 2026 22:52:58 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 3 and 5-10: no issues found.
- Patch 1 ("ufs: fix 32-bit truncation of directory page offsets"): 1
  potential issue (1 Medium)
- Patch 2 ("ufs: reject directory growth beyond max file size"): 1
  potential issue (1 Medium)
- Patch 4 ("nilfs2: reject directory growth beyond max file size"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223225121.304-=
1-ndokutovich@gmail.com
