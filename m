Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510115;
	b=m97W4G962xHeIQQdyD60dFTVZUIrsyGDMktwLg2dodt/QGrNtvDDkfaxyn1LOeqDCpcQ
	 KSoLuZw/hWNPd+/n+dck9y77Y64uTrpNjLLWJLG8VkEntbTLLbbQhkrKydvrQZCD27jhl
	 gub7MZeKiD5fCi8YKOHlBURlpUMFUuXj66lb6/f3sOpSmmzioFpTWEq+Bi3ftU9S8BzcM
	 pOoXvHGBbxuQ6bdUMAz4pvd6EpYTW/LoxTPBXlu3gtEX3A1fLsCsTBDOjkxyDulP7mVDB
	 2TSGRS2jtAgLkDm3tocZtaH8gzQt7ifNZKychcdeS3wYVHo5NSLxiSfgqjmNE7KePtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L0nlC1NwoVxUylQCcKpoO892+ok/xrY24n7Q0ANtvXw=;
	b=DT+gp+5NQ+BkN9Mpm3FkiV9WMC9Cq6cJxLkz7oNa1td2WoOMOCrHX83+KK8Ev6NKPoAl
	 7pghgDISranGYCi85voxhdPqlUrIj9ib9wJEZTAfW6xBBcOaRVJqzR8LBmXHcg2tTCq7P
	 Fvu/S3eSepAo8mwrY8yzbaA4rX37HXV4VMmgOuEPGzC8E395eSLVrEiajpdKZNBt8EAZs
	 MjBjU+hc+TVRy9s+Py8cXwZRsKdzRPshm0QNDU/6IkeQYiaj397SjUORX8lT4fVXWmYQL
	 Wn3P0ykUT116TbbxozRuzhKDB39ER3JCQTR38ZL97zCHW4Tox5hNySEDr6hRzQtlayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Om6gszbk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D3B606A32C
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 12:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Om6gszbk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582271F01565;
	Thu, 17 Dec 2026 12:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510115;
	bh=L0nlC1NwoVxUylQCcKpoO892+ok/xrY24n7Q0ANtvXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Om6gszbklWChWwxVsMROafDxPDyusmXt+Vrzp1DfFGjlGDBuiOnRAOvR2pFSpHVIR
	 Qy3A1tVOcS7GokBML0JYokMgAxA3s6CHjPefV14Ou41lheka0Ne0NFT8KtIR0qj5uo
	 5cs5j5FkKpvBqRXDzDAw6W3503HF4HC4qqBAyxCHb3uYKzGSKceLR/WAzPv86rPEav
	 3+R6E74XlbZK4Hgn4/BDB0F/Yx18y/S3yN7hdqrOFslchgtWa1f8D+TXqktwLs5lXX
	 IGN9yUKbP1BdG7HssJkH9w/+R8Xnx9jsxEEEyS5edRQj6t/ECrSOjKE1dyvDAkUhx3
	 08rbUJiQRqHwA==
Message-ID: <sashiko-outbox-275204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] ext4: A few smaller fsmap fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Kara" <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261217120514.3191-1-jack@suse.cz>
References: <20261217120514.3191-1-jack@suse.cz>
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
Date: Thu, 17 Dec 2026 12:21:54 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("ext4: report metadata after the last free extent in..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217120514.3191=
-1-jack@suse.cz
