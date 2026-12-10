Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918752;
	b=rh992O4aLB5yU72/PqD/JovOQfDLT2uEYrG3A9X8e/sF4BKNR7cup+fzBNanW8m29CDc
	 0f+SaSzya1LMepKwPfvVfWH4E6RjG4AZMzXRbi5SzLhZUyEDiraNTOVJdSHnlgEts4xvR
	 nNa8SMyLNKncEjl+9AR3i258E//BTp9NWGkidEsvd58p52IhW7zioIomE/wh/ddsLx+Wt
	 R+QMbNR3OoqeY6ssX1nVa/jbNe7TBSTUD2ZpELTgNR/qG7o6wiP5vTnJAM/5jVmh2gzdI
	 aLjttqTkOvvbz/uuzMBG/5pR83vYhrSQagL27w2gXkMGi0tPTemtl8o1oiCQbuxw05g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AJiKOZin7Yt2nMtrTdim4Ydt+EzGpaqfLy4a07taqjg=;
	b=YiVtEvI4BYCsPLNtpu3mXNROJrbsgvfbI0qM5nQO1cRL7ciy3a69ZhCkWlKWi1sNkZ5S
	 eR2K+ck2t8SRPF5L6DYjMmzf/Lqn4OJDJVFrQJcmyd8YQAMCDj8uKc2hnCY+Qf0jCZ69G
	 PgFL47Lpy9ODQ0L4YfTHltePEnepi6VosmosSfovJ6UwQLFjMgg0Rl3agsakXXt+YJuS3
	 9ttBI21Ob3xrMVZtT3BgDGbGFFx6w8roQqqe9KV0OyP1HZdDRRXKLTT/F/PmRdq687baO
	 AMcavTYyNUtZ2ejhXa0UqeKHzUFrshG1QhtBI5Xt0vGAEgOX68U0T6STLpPMDlT/QMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SScHeOhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD8C606A33C
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 16:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SScHeOhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9BFF1F0092B;
	Thu, 10 Dec 2026 16:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918751;
	bh=AJiKOZin7Yt2nMtrTdim4Ydt+EzGpaqfLy4a07taqjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SScHeOhnToFiSym8TTxZunzZvKDhNZvtCrD4WMfHaNbzC/gu5bT1ZjoDrD2e1ZyP9
	 S5vtthGKVdK/aG/95CB27XBK9eeXmdUUMpYdXL7j6tZLDGpqIKT/pDBVd9bDB1mjnx
	 waqXuF91MzT+4DSFCADa86gC1T3yf1utUSYkmjCjCJs1MJ3vGtDxIdV4Isal64VJ9+
	 iPwKKv0pCxADRrOhqCLhWgrka+fmo3WI9HnGCqTcc4KZv0yI3G7m6Wi6xQ+8Ir/CfY
	 /JBjlNl+uRURaGzvFholf3tbEJXN03wVgiumnxJu/eJmTfxVSaVDdaMC1/A1enYuhx
	 Kb3fGQ/UDxKkw==
Message-ID: <sashiko-outbox-261540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] iomap: don't call sb_init_dio_done_wq from the
 simple dio read path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Hellwig" <hch@lst.de>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261210154924.3831950-2-hch@lst.de>
References: <20261210154924.3831950-1-hch@lst.de>
 <20261210154924.3831950-2-hch@lst.de>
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
Date: Thu, 10 Dec 2026 16:05:51 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("iomap: don't use struct iomap_iter for simple dio reads"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210154924.3831=
950-2-hch@lst.de
