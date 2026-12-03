Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300571;
	b=5gf9mrTGOyjynRyYk3JEeV9YRxGFGAlZrNK/bFIA0Rq5lXMfu16wS+tVNACqXAqyPPBs
	 xBZFIdleR+ncSM/2CZDj/D48dC1nWqevciBRDL/PDr/O0d3ZcsOytD09uUOak1s7JNhYL
	 TAUpxI/bBFh5HqjMEZ3uehk3+Cn9XIap0RRfjACincmYePdqpm9rmVa7PW14FNahhktbO
	 H/AXCpozeUr/JLxCwsGLyxzdlJmO+fEJkycevp5k6rflPSZ5uddnLizcccT+5QZOqT+GI
	 oPc8UWUAcvKkIoukrStQgdS5Jju+VjOk5IHbEyWnSe4wmTHtxBlQepykv6mAWBXxgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=q3PoRN27p3fmi8avUaT+D4Uvi/VRJFqYfo1X8Ze5wzg=;
	b=mh6lPa2x9jngUuANDir0Yv4/OTjqJ+cqMTWpxekgLve7Xbi09pUW6RNfxW2UEnutDdku
	 YSuUjmKeMACOIivoeRC6Oya8n1K8ML9pUJsArAKhtJ0/VQDhOmWqYbBMNHSqWEWPm/JwT
	 o4LBxloXj/hwBePyh30BjwRveR1hr4qJX3Bn9YGh0riRtqutVAf0gIUUYzfQNUgl1AnhV
	 avDXIsbgXH2t7N8xCEma64Qaq6DxHJSQDt3k8v/2zf62cWg5qBtS1AQAASWlrFVGdaZCi
	 tM3MfofHGjhDC10M8AfwX47RQ7w4f0cwsDFE7RwWK2RxLEqWimsK6yjQFqd3tNVJaKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO2fSu6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7BE606A332
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 12:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO2fSu6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E035E1F00893;
	Thu,  3 Dec 2026 12:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300571;
	bh=q3PoRN27p3fmi8avUaT+D4Uvi/VRJFqYfo1X8Ze5wzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lO2fSu6RtVEn4wOA2UUtvju/yJjP3KS8PgGhwFGzj+o3c/lv4A1sq0zL6QGveS7W+
	 ddtquZISBuDlvWI74MK/HXr3aGS3MrYJzF+2p/ri9t5SbMapC+XVyZBAyT76ZG9JYz
	 q62nTU4WHpoPLdoaV0IECL/mskRxVJEpRz0VBVidiaRTEv9xMrhGiZOslDeGz+xCGf
	 mJHaU2YcXG0b7oSlliHFmM231RhOSCDsHAA5nFWtyq3Dl4etSJNGeqJsinAZdCGksM
	 RKbbheVolnte4YjSqJHEgmcFm29w65ulp/2ac2VurpkgjhP/ylKWVWHPiUsFdzkEG2
	 Na326d2XsDLFw==
Message-ID: <sashiko-outbox-247712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ext4: punch hole beyond i_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ding Feng" <dingf3ng@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261203115201.48810-1-dingf3ng@gmail.com>
References: <20261203115201.48810-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:22:47 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203115201.4881=
0-1-dingf3ng@gmail.com
