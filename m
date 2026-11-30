Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025656;
	b=owVpDUkaWBPGDK3R4MpbEw1FcLbH4KcEmXjEV0Qkesbn189abEE+1D4xQT/svpC7QJJT
	 EYkrLVJxSTEoixXorsS4Ytx8fflHl15QghUYycnQ2MJAgO9Nk+XSpsabhsnT6xZwgHvBc
	 TnhfKBFWmCu5C6gXE8nhm//l+05sfL4XW2UJoFoy+2mWWkLib3F8jw18+zF2ZgKoFYIuE
	 6rYyoAaOvZP+MGwZ54LfprqaBfb3dfUsMzrAqiBXtj9f1qx0yg2trhFrAFuuzPndHZ5mz
	 yi3YV6A+c5kyCOIsnBrf/hlm+47brxpzp3PGMYvo0l8smadEYAKrk3476AKYVIB1hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4Q7cib0E+FlG+zceBkhXyShA9J5ngazErhUNc7ipXkA=;
	b=KSPQrC1Sv5MbCwJZ+k4nIRDoH4liWEOVqOYGOQeRSvncHl0/C4jcTfB94AZ+D7pj8vW+
	 GT/wyipidt6kemQCpbbQ33jnMEnozbw/ptm8Bf6xHtuOAH9iz0vo6ThTH2WL4DkqqQz88
	 HALr03CzyUSU/yAapLq3TarNLmCz+z15DuIAvrQTVo1Cy1+nH0uJDeIzlMHcT641ggR/l
	 +p+2tTU4t959X7ZRMjJ5uCPWv4ppPWwxlnogD0Vr61g18V1zCKhQEFygYrqNq3LxCxN7j
	 J5Eykz7ZA2rkcCQdkVHd8/HROtPS6ZPHKV+YTjN3knIGgeRFjCuiYsum/geSLPq7sNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fw/dqabC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394E3606A32A
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 08:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw/dqabC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BA211F00896;
	Mon, 30 Nov 2026 08:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796025655;
	bh=4Q7cib0E+FlG+zceBkhXyShA9J5ngazErhUNc7ipXkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fw/dqabCrHZJw78+LRJW/TYtxVNMNlj8GFMTt/NEQ1kcNRRMNkzqVPe4V8jKmEGb/
	 TwJ+vLr7+wYom/UaGVFrU/uX+5FbpUOmG8koKm/5aaXaUn3Lt/+yMknRWYLg5jnQoH
	 oaP71Iq/agc4xJSqR1vSBFrSX8Ny4cj5A1BcJMJWA+3Jp97umCxJnUuZ53WxTlUw0N
	 5+3rFcVTYwT+VtZRqbHDb35zM09jZvtA5JuobW5arZxC0krvDC3TGR/JjRuqsQTpxw
	 49m0kK4m+jrAdO00mI0EFbf/qbFqA8Pb8/pB45N42stckR1o6NqTXIHfGbJN3+QXA4
	 lGDK+oydZOKRw==
Message-ID: <sashiko-outbox-240646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] ext4: fix buffered writeback error handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261130073139.4183184-1-sunjunchao@bytedance.com>
References: <20261130073139.4183184-1-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 08:00:55 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("ext4: submit mapped buffers after fatal mapping errors"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130073139.4183=
184-1-sunjunchao@bytedance.com
