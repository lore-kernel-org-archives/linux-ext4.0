Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430367;
	b=tpCrF1bRbmyXUHlIcr+ukU1FCszKX//jyKCA5aqZh5Ai4EeQiuWPrxzdX+DYmtUdw5ve
	 LK6G/vEAtrRA+FGUOZ51N3uoY1pelG4bcxQiqobomd6H3bhPuUjZOTLdaJy5/P/tirq8O
	 t5tyHhR9s7BoBU2JO314+TIEbwUMwlhHvz2VuCHbMIot53/ciVNr7Lilo/tTk61rq96VL
	 zPXZKMVrG2xC9Yukih4sgNX7NRtacQxHaq3KUSw12X3FeQzJhjgmYhfNbTykrshE0ycVh
	 2hMixrZOOy5GVkgmBCqN5cXT/DzD/wCGZsiojBSr/Z724H1m6/Dhez/lqeg6ek/LcYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5HVBk5Ocwv9F3JlgWGB09T2z2edXhxC8JNPtaKMCwvA=;
	b=cVciCqexuL3ptQPN6/yZUOcGda5tobOcvRYoeqwKWiQFJWvrpEqM9mhrP7/+8dh++xYf
	 OcvT43d5h+Q2p4RxYe8TOAszzMn93uHiuh0g2TxDAAqIqOLFsPFr60QE6Fn2f1qZeTDAK
	 +tuXMyNT2VL6kHn7aiaF2iAY9xCIUh3a9eLpLFt9LH2ocnOwTh/mQ902Xa9+n9Ru1cKOL
	 9kgnNYfBTnhvJOo7bhjJCcZe3rp+FREDFPNadg5Up1GUV3xLcDr5gArfVDEYNnqdR+P8w
	 122prhEhFTmzFEPgYPciF8P3mB7Bc5hhFnWG1nwcliDrngwCdUFhyfg2mhWK8ERuKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxlZK1gE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D53606A32E
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 14:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxlZK1gE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAC441F01569;
	Wed, 16 Dec 2026 14:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430367;
	bh=5HVBk5Ocwv9F3JlgWGB09T2z2edXhxC8JNPtaKMCwvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CxlZK1gEDGmdsLge3XhGgWuvmOiSjBr+u5zyg8F+XhXyq6CTbIq00OEjEqAukBCUW
	 BlIRE+ijmXFgBVNk4k1MiCbLdVZMXiGRdsTvTnoLBGAzo1rplEcM4aJNHWLjFrJa/1
	 TY4s+kdxw985zEydFyr587TvbBGXWl5NoAsigVJ6hoTarMGkAvVScWhXMlSYjxjdKb
	 sjCIATQ0i4S7ymtKTBJBn60NaLBvIB2X6d6LqqFoSon6wZaOqdFMzWMOuZm/3Zm8/C
	 leVIpOP80B8JfYg5hdI20dg/ZgjKS1YDVxmHDeihQW9lWpxlXb6+G9T/Cp6QlYN0AH
	 wM519piqplWrw==
Message-ID: <sashiko-outbox-273177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] ext4: A few smaller fsmap fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Kara" <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216135637.6455-1-jack@suse.cz>
References: <20261216135637.6455-1-jack@suse.cz>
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
Date: Wed, 16 Dec 2026 14:12:46 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("ext4: report metadata after the last free extent in..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216135637.6455=
-1-jack@suse.cz
