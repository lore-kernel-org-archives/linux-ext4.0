Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304776;
	b=OuOhwAduXO+HaMSz/t6Ywj6LORcUtu5y5J2o1KDLnYnqaaiWEkRWCS3egviedEO+aKHM
	 YTDB6PKDnPGr37ZlRvlaUgj3+I7biHFkBdGG7+1OIkWdTUSSCDCM6cKl3+iT1uNc0cpPy
	 N95hhLP7tR9Py8QfozxWKxrEzmJtZH7Y3UBZTCkCSngbwAa6Gy2XL6GLH+4sFker/T1S7
	 nX/hnmfDVvXdGfld5Vdw/KXFuMfqk+9jWe/i+b2LrUN1Jw6PkH6W3q7hdi5Pd6tbZakeB
	 vz/uBsnj3+hxh/fax/H1dAyqyRNSUwxmctKv/NziY7GNEV98tkUpL8lEl5tlVI0T7Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9GymMo3fe7Rg7i/xF8pO/sYOISY2d4Lp8HbUGFcWj4Q=;
	b=NVL33swnb6hYHTMn7TUH7M2ZOV8Qwc2M2rfsC+ksfoBo+1ld7kMNTNxFwb5uvzqYDcYR
	 MevKBxr6GHYwZi2JmUx/NJo91w0vgXyBVFkuRm+zPg6yRYsnxpi8uIzK9rHtCIre/vZMg
	 9Md5TbfCZDFzQagSNH6cZaLFStCnZ0j16JEaBOjkw8as63fLZ0e1iAVPjRSZE1YEuItIN
	 BDv3uAzTQVww4Y9tESddGHiyh+/MfYGNZZryctDYGRRy6aJBO3QMUiCMFjAMkjUP6HAGV
	 +B0cUl8VqgcEXjOCVg4lhedkgRWa1ylFfhInsZ+5dnLW4baWerAu8OQGysFGyi+GwmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCZZCtd1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14660606A338
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 13:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCZZCtd1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4EB1F00896;
	Thu,  3 Dec 2026 13:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304775;
	bh=9GymMo3fe7Rg7i/xF8pO/sYOISY2d4Lp8HbUGFcWj4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SCZZCtd1aaB/7liRjFkB1lF9wyzdbyTNvwZiUL3IyvSSs9xF9JcBsxCRSIn8raXwy
	 dbsyRx3ERngNdb2YqxzzmVGjFreTI3re3DPVHH5k3tk0W2GOLpmR+Fr/Vplf8ojcv6
	 u01dL2Hnbn1dmbpZbfd0gsQFfXbhEWg/WLLPEGQhvazdI2U9x+Mvqkwdd3M/4IFPQu
	 V7kbJQOXbhhqFNVZCQslepTMEBPcqeln808zGswmJiVCzW7KzqXaApFU19BzlrxPuz
	 wKE3X0j/G0pyNPadBTXSDL8X5hanYGIxho6IDxjlTo/DstPbzbL3/x4xs65tuohzh6
	 g+xCq/11EdIEA==
Message-ID: <sashiko-outbox-247863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] ext4: punch hole beyond i_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ding Feng" <dingf3ng@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261203130608.64892-1-dingf3ng@gmail.com>
References: <20261203130608.64892-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:32:54 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ext4: punch hole beyond i_size"): 1 potential issue (1
  Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203130608.6489=
2-1-dingf3ng@gmail.com
