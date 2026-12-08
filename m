Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700373;
	b=S9IhRPegAjqmCMEIsFa26QdJhF10WHQ7vsSg1dtDeh1r/DPmiL6E1Qx1WU22/NT+x0Ka
	 38T1fct7vb9HBUPEwkuBJc5dOlUKSG50zDrlKAox4eg0849Mo1HccBhcZUvKrtDpVJLzi
	 BPC489EeqtxgYWGhDXkYHenTXVRHZETNYev6HX9hzaR8dCxE5aLE8Br24MTPujGoyXjAU
	 WyQTLjCVTc5okLKx38CJopWgj/hx0RheW3OB9uR9qr7tN8y3wieS70UBiBOthcOoTIP4H
	 72rIuOhsddsKgsmvWw6Md0qeVlW1BGT8eVJ7PRikOJ6b1XilpIkRD5eYjIe+zr69Rsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4DItl+ICwtsd51Wpp0ekZXncvJaF5MZYkb/rGy2C630=;
	b=IWNJOAC0j8/C1HN+TH48e+aV7MAtLy603oqNc0sFXyfxCfWK+DQCwodue3IP7oSNlfOC
	 FmvWy57TWLkzXrb4XDMDKs5HoID43JEUDltilDE751e9JG3Rf4nelQF9bJpMTiGg2phwy
	 zmWAUOUfzhAer5pRk7iOw1EK5TjxYBSE1hhgDnY8avOvQBaN0SmQM/DyC747HFfREBRUd
	 jQs2sRmdQt91mQKZRAGPdLeugczGhByWuC8xrFIIS7o3cPR8/+VaXzC4NcL68izO4/aj4
	 mS7+xuHO6cSK7xnxp920QYVVnVLcS63RtFlMwdRwrx+TaQhZLtY2qrhGG8pNaduhwBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsGoDOow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3AC606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 03:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsGoDOow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5ED21F0092B;
	Tue,  8 Dec 2026 03:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796700373;
	bh=4DItl+ICwtsd51Wpp0ekZXncvJaF5MZYkb/rGy2C630=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DsGoDOowI1qZNGnTGBpP8+DyK5Fo1ylv8bMGEKHDEwZ6zIijVFvb1fKBH2Pkn5AJc
	 tpOVvE5p+Q0qxE5+9tR56JUvTlfaC2rLECP3fsj9A4SPb2Dltb3ekZwxMZYTaLwYFq
	 jRcSVEILr0/v6y/CUZdArku3t8+06DsZgelPHGcWTXMA8cMi+w7jx32tOYXEEStPtk
	 5ct0Gmlg0X1Oj5UJ0UbW/TpJXssmYaXASSqpYPMx/Z9uTIrn3Z7tj24PIAN6tLRHCg
	 FhyT+URare2M+vhydhikipFG2cMO4tJjfx3OQDDtLNseTgKkFX04JRBwCAJynSi0ps
	 ngDCCzw8usbyw==
Message-ID: <sashiko-outbox-255694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 0/2] iomap, ext4: don't report a truncate's
 -EINTR as a filesystem error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261207-b4-ext4-eintr-v2-0-5131ab55a302@northecho.dev>
References: <20261207-b4-ext4-eintr-v2-0-5131ab55a302@northecho.dev>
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
Date: Tue, 08 Dec 2026 03:26:11 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-ext4-ei=
ntr-v2-0-5131ab55a302@northecho.dev
