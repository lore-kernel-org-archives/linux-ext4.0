Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911167;
	b=CJgt+7cDb42Vl/GtGhLhDEsYaksQXGeHWX5PAMf43NVrANB6ImXdVoLz0IaJA0R/sPck
	 KaHNwlWlYM1A5jlCA1hBgGAH/0oo3hyVvDKP/SxwJVtiE6XL4py5wdLtzFECiOWz3S3O8
	 4W3tunrj1/t88ZSsnp2j1EmhKxieJAtvX5VrzjwU/Jgorx0vsRhsB1XEvJm4C/QO4Zxph
	 70tIRVF8PrdJj3nU9RqUEebRexlpY5nQTrzWUf0PrRDlO77JAMiRPIEF8jvEmZC6SX9nS
	 m0QJr1g13Q6BASDMKORHGi3I13aXYU/cS4kAUkMlgM0fMD3ED8FqnTAerv5VKOSGiXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hu39kT1l9jNIPP8lZv2hL991pQfrFkyJnZ+io41BViI=;
	b=nd26LIJ+9giW840GroFHTi0zER2AAzHeXFf3ULR8fSEnGe2Wzd1xHmT7LTv4Ank82jFl
	 yvg8oIhz4+VB+zvzsY4j47w9SPZBW1y2YyMNR+ZCLAvMNLeLtYBxfN2xBuOPitQl1LMAB
	 Iy7XwMVdEmOIIHQtm0M1nEqnCwwjiEFJTDmHdFSuiW2NYwMhTCsuXcahzwDoV/IUvA0L0
	 EvWXqupfhPc/dwNSZWoV8wcFl4WmbSSc204JPehQ5wo89b8hSikcHwR5IfGoGDc5SscuK
	 AwYiTQYS1YrOSS6pUYF4jxKNsGSemmcpGPOycagdlz804nw15OmnSHtj/INUwg/jyXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F84GLvmS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4C9606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F84GLvmS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 896D61F000D9;
	Tue, 22 Dec 2026 03:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911166;
	bh=Hu39kT1l9jNIPP8lZv2hL991pQfrFkyJnZ+io41BViI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F84GLvmS1R5Ceq7Da+uqeooW3j6+elKUEUEFQ9LM/2LrQjSYbDgE47vELy2QRz6XY
	 YQ/0zX67qw2dBKGvxjXLbjUZ/EifMSb7p2LaGUleMJkCNQZEXosJdAWrcGaze7FDjS
	 YJ9WCdmyyGPXCsYzcJBKue8ya6RBCdZw9ULRD6lesfoxBnoy4soAlrTwJLscwnOAp1
	 z8lSe53Sla9JAUDOqztYC/oWT6lSwnqLGs8lCgegsydDqM+47OM4gdKVj4PKg4e3xn
	 GdiUGr21kJdpehDmrm3KHSi8MTKacZpL3INYYlWK/44yLxjp07Kb4+cGCYxfUwSgn9
	 bthE/KD8GhGqQ==
Message-ID: <sashiko-outbox-283716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: bound online discard scan and keep WAS_TRIMMED in
 FITRIM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222113355.1448910-1-maxing.lan@bytedance.com>
References: <20261222113355.1448910-1-maxing.lan@bytedance.com>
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
Date: Tue, 22 Dec 2026 03:46:06 +0000

> Commit 68da4c44b994 ("ext4: fix inconsistent between segment fstrim and
> full fstrim") changed ext4_try_to_trim_range() to extend each free
> extent up to the end of the block group (last + 1) for segmented FITRIM.
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.
>=20
> EXT4_MB_GRP_WAS_TRIMMED also belongs only to FITRIM, which pairs it with
> s_last_trim_minblks; online discard does not maintain that state.
> Leaving the flag update inside ext4_try_to_trim_range() would even mark
> a group trimmed on a bounded scan ending at last - 1, where
> mb_find_next_bit() returns last without inspecting cluster last.
>=20
> Separate these two responsibilities: pass an explicit upper bound
> [ ... ]
> timing regression.
>=20
> Fixes: 68da4c44b994 ("ext4: fix inconsistent between segment fstrim and f=
ull fstrim")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xing Ma <maxing.lan@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222113355.1448=
910-1-maxing.lan@bytedance.com?part=3D1
